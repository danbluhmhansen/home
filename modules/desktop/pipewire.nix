{
  flake.modules.nixos.pipewire = {
    security.rtkit.enable = true;
    services = {
      pipewire.enable = true;
      pipewire.alsa.enable = true;
      pipewire.pulse.enable = true;
    };
  };
}
