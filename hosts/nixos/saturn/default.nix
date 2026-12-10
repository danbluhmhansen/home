{
  inputs,
  config,
  ...
}: let
  specialArgs = {inherit inputs;};

  # Data directories for the containers in modules/containers/streaming.nix.
  dataDirs = map (dir: "/srv/external-data/${dir}") [
    "jellyfin"
    "seerr"
    "sonarr"
    "radarr"
    "bazarr"
    "prowlarr"
    "cleanuparr"
    "qbittorrent"
    "tvshows"
    "movies"
    "foundry"
    "downloads"
    "attic"
  ];
in {
  flake.nixosConfigurations.saturn = inputs.nixpkgs.lib.nixosSystem {
    inherit specialArgs;
    modules =
      [
        inputs.home-manager.nixosModules.home-manager
        inputs.nur.modules.nixos.default
        inputs.disko.nixosModules.default
        ({
          pkgs,
          lib,
          ...
        }: {
          networking.hostName = "saturn";
          users.users.dan.linger = true;
          networking.firewall.allowedTCPPorts = [80 443];

          backup.enable = true;

          # Boot-unlock is declared in ./_disks.nix via disko.
          #
          # systemd-tmpfiles refuses to create anything below an automount
          # point, so the data directories are created here instead. The
          # directories the containers mount are listed in dataDirs above.
          systemd.services."external-data-directories" = {
            description = "Create the data directories on the external disk";
            wantedBy = ["multi-user.target"];
            before = ["user@1000.service"];
            serviceConfig = {
              Type = "oneshot";
              RemainAfterExit = true;
              ExecStart = "${pkgs.writeShellScript "external-data-directories" ''
                set -eu

                if ${pkgs.util-linux}/bin/mountpoint -q /srv/external-data; then
                  for dir in ${lib.concatStringsSep " " dataDirs}; do
                    case "$dir" in
                      /srv/external-data/attic)
                        ${pkgs.coreutils}/bin/install -d -o atticd -g atticd -m 0750 "$dir"
                        ;;
                      /srv/external-data/seerr)
                        # Seerr runs as uid 1000 (node) in a rootless
                        # container, which is host uid 100999 with dan's
                        # subuid range (100000 + 1000 - 1). The directory must
                        # be writable by it, or Seerr cannot write its
                        # settings file and crash-loops.
                        ${pkgs.coreutils}/bin/install -d -o 100999 -g 100999 -m 0755 "$dir"
                        ;;
                      *)
                        ${pkgs.coreutils}/bin/install -d -o dan -g users -m 0755 "$dir"
                        ;;
                    esac
                  done
                else
                  echo "external disk is not mounted" >&2
                fi
              ''}";
            };
          };

          home-manager = {
            extraSpecialArgs = specialArgs;
            users.dan = {
              imports = with config.flake.modules.homeManager; [
                saturn

                eza
                git
                gpg
                helix
                starship
                yazi
                zellij

                actual
                authelia
                cv
                forgejo
                foundryvtt
                glance
                homeassistant
                immich
                lldap
                matter-server
                metube
                oxicloud
                postgres
                redis
                sparkyfitness
                streaming
                traefik
                vaultwarden
                wishlist
              ];
            };
          };
        })
        ./_disks.nix
        ./_hardware.nix
      ]
      ++ (with config.flake.modules.nixos; [
        core
        boot
        network
        fonts
        dan
        dan-sops

        nushell

        openssh
        plugdev
        mdns-reflector
        podman
        sonoff-dongle

        backup
        attic
      ]);
  };
}
