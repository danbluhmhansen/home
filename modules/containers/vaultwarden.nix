{
  flake.modules.homeManager.vaultwarden = {config, ...}: {
    sops.secrets.vaultwarden = {};

    services.podman.containers.vaultwarden = {
      image = "docker.io/vaultwarden/server:latest";
      environment = {
        DOMAIN = "https://vault.920301.xyz";
        SIGNUPS_ALLOWED = "false";
      };
      environmentFile = [config.sops.secrets.vaultwarden.path];
      network = ["traefik" "postgres"];
      volumes = ["${config.home.homeDirectory}/srv/vaultwarden:/data"];
      autoUpdate = "registry";
      labels = {
        "traefik.docker.network" = "traefik";
        "traefik.http.routers.vaultwarden.rule" = ''Host(`vault.920301.xyz`)'';
        "traefik.http.services.vaultwarden.loadbalancer.server.port" = "80";
        "glance.name" = "Vaultwarden";
        "glance.icon" = "si:vaultwarden";
        "glance.url" = "https://vault.920301.xyz";
        "glance.description" = "'Unofficial Bitwarden compatible server'";
      };
    };
  };
}
