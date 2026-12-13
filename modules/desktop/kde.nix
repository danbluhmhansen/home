{
  flake.modules.nixos.kde = {pkgs, ...}: {
    services.desktopManager.plasma6.enable = true;
    services.displayManager.plasma-login-manager.enable = true;
    programs.kde-pim.enable = false;
    environment.plasma6.excludePackages = with pkgs.kdePackages; [
      elisa
      gwenview
      kate
      konsole
      krdp
      ktexteditor
      okular
      plasma-browser-integration
      qrca
    ];
  };
}
