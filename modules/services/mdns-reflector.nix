{
  flake.modules.nixos.mdns-reflector = {pkgs, ...}: let
    # The Apple Thread border routers in the house. Their mDNS records are
    # fetched from them with unicast queries and re-broadcast as multicast,
    # because the router does not deliver multicast sent by wireless stations
    # to the wired (or other wireless) stations on the LAN.
    #
    # Kitchen (192.168.8.107) and Living Room (192.168.8.185) are HomePod
    # Minis forming the "MyHome13" Thread network.
    script = pkgs.writeText "mdns-reflector.py" ''
      import random
      import socket
      import struct
      import time

      TARGETS = [
          ("192.168.8.107", "Kitchen"),
          ("192.168.8.185", "Living Room"),
      ]
      INTERVAL = 4.0
      QUERY_TIMEOUT = 1.5


      def encode_name(name):
          out = b""
          for part in name.rstrip(".").split("."):
              out += bytes([len(part)]) + part.encode()
          return out + b"\x00"


      def build_query(qname, qtype):
          return (
              struct.pack(">HHHHHH", 0, 0, 1, 0, 0, 0)
              + encode_name(qname)
              + struct.pack(">HH", qtype, 0x8001)
          )


      def query_and_forward(target_ip, instance, qtype, senders, unicast_target):
          # instance names with spaces are a single DNS label
          if qtype == 12:  # PTR for the service type itself
              qname = "_meshcop._udp.local."
          else:
              qname = instance + "._meshcop._udp.local."
          sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
          sock.settimeout(QUERY_TIMEOUT)
          try:
              sock.sendto(build_query(qname, qtype), (target_ip, 5353))
              data, _addr = sock.recvfrom(65535)
          except OSError:
              return False
          finally:
              sock.close()
          # Deliver the response to the local mDNS listeners. Multicast
          # generated on the physical interface is not looped back to local
          # sockets on this machine, so the response is also sent as unicast
          # to this machine's own address. Several zeroconf instances (Home
          # Assistant, the Matter server) share port 5353 with SO_REUSEPORT
          # and the kernel load-balances unicast datagrams between them by
          # flow, consistently for a given sender port. Packets are therefore
          # spread over a pool of sender sockets chosen at random: each
          # sender is a different flow, so Home Assistant receives a share of
          # every record type over successive cycles. (A round-robin counter
          # would assign each record type to the same flow every cycle.)
          for dest in ("224.0.0.251", unicast_target):
              sender = random.choice(senders)
              try:
                  sender.sendto(data, (dest, 5353))
              except OSError:
                  pass
          return True


      def main():
          # Pool of sender sockets with ephemeral ports, see
          # query_and_forward for why there are several.
          local_ip = "127.0.0.1"
          try:
              probe = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
              probe.connect(("192.168.8.1", 53))
              local_ip = probe.getsockname()[0]
              probe.close()
          except OSError:
              pass
          senders = []
          for _ in range(8):
              s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM, socket.IPPROTO_UDP)
              s.setsockopt(socket.IPPROTO_IP, socket.IP_MULTICAST_TTL, 1)
              s.setsockopt(socket.IPPROTO_IP, socket.IP_MULTICAST_IF, socket.inet_aton(local_ip))
              senders.append(s)
          print("mdns-reflector starting", flush=True)
          failures = 0
          while True:
              ok = 0
              for ip, instance in TARGETS:
                  for qtype in (33, 16, 12):  # SRV, TXT, PTR
                      if query_and_forward(ip, instance, qtype, senders, local_ip):
                          ok += 1
              total = len(TARGETS) * 3
              if ok < total:
                  failures += 1
                  if failures == 1 or failures % 15 == 0:
                      print(f"reflector: {ok}/{total} queries answered", flush=True)
              else:
                  failures = 0
              time.sleep(INTERVAL)


      if __name__ == "__main__":
          main()
    '';
  in {
    # mDNS needs inbound UDP 5353, otherwise the firewall drops the
    # re-broadcast records (and any other mDNS) before Home Assistant's
    # zeroconf listener can see them.
    networking.firewall.allowedUDPPorts = [5353];

    systemd.services.mdns-reflector = {
      description = "Re-broadcast Apple Thread border router mDNS records received via unicast queries";
      wantedBy = ["multi-user.target"];
      after = ["network-online.target"];
      wants = ["network-online.target"];
      serviceConfig = {
        ExecStart = "${pkgs.python3}/bin/python3 ${script}";
        Restart = "always";
        RestartSec = 5;
      };
    };
  };
}
