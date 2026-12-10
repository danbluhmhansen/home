{
  flake.modules.homeManager.matter-server = {
    config,
    lib,
    ...
  }: {
    # Podman does not create the source of a bind mount that does not exist,
    # so the storage directory is created here.
    home.activation.matterServerData = lib.hm.dag.entryAfter ["writeBoundary"] ''
      run mkdir -p "$HOME/srv/matter-server"
    '';

    # The Matter server that the Home Assistant Matter integration talks to.
    # It runs on the host network so that it can commission Thread devices
    # through border routers on the LAN, and it is reached by Home Assistant
    # at ws://localhost:5580/ws.
    services.podman.containers.matter-server = {
      image = "ghcr.io/home-assistant-libs/python-matter-server:stable";
      environment = {
        TZ = "Europe/Copenhagen";
      };
      network = ["host"];
      volumes = ["${config.home.homeDirectory}/srv/matter-server:/data"];
      autoUpdate = "registry";
      labels = {
        "traefik.enable" = "false";
      };
    };
  };
}
