{inputs, ...}: {
  flake.modules.nixos.podman = {
    home-manager.sharedModules = [inputs.self.modules.homeManager.podman];
    boot.kernel.sysctl = {"net.ipv4.ip_unprivileged_port_start" = 0;};
    systemd.targets.network-online.wantedBy = ["multi-user.target"];
    virtualisation.containers.enable = true;
    virtualisation.containers.storage.settings.storage = {
      driver = "btrfs";
      # No runroot/graphroot here: those are the rootful defaults
      # (/run/containers/storage and /var/lib/containers/storage), and pinning
      # them in the system configuration breaks rootless Podman 6.x, which
      # now refuses to start when it cannot stat the rootful runroot.
      options.overlay.mountopt = "nodev,metacopy=on";
    };
    virtualisation.oci-containers.backend = "podman";
    virtualisation.podman.enable = true;
    virtualisation.podman = {
      autoPrune.enable = true;
      dockerCompat = true;
      defaultNetwork.settings.dns_enabled = true;
    };
  };

  flake.modules.darwin.podman = {homebrew.brews = ["podman"];};

  flake.modules.homeManager.podman = {pkgs, ...}: {
    home.packages = with pkgs; [podman-tui systemctl-tui];
    services.podman.enable = true;
  };

  flake.modules.homeManager.podman-mars = {pkgs, ...}: {
    xdg.configFile."systemd/user/podman-user-wait-network-online.service.d/override.conf".text = ''
      [Service]
      ExecStart=
      ExecStart=${pkgs.coreutils}/bin/true
    '';
  };
}
