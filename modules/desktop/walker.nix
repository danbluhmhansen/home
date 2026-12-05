{
  flake.modules.homeManager.walker = {
    services.elephant.enable = true;
    services.walker = {
      enable = true;
      systemd.enable = true;
    };

    xdg.configFile."elephant/menus/power.toml".text = ''
      name = "power"
      name_pretty = "Power Menu"
      icon = "system-shutdown"

      [[entries]]
      text = "Lock"
      actions = { default = "loginctl lock-session" }
      icon = "system-lock-screen"

      [[entries]]
      text = "Logout"
      actions = { default = "niri msg action quit" }
      icon = "system-log-out"

      [[entries]]
      text = "Suspend"
      actions = { default = "systemctl suspend" }
      icon = "system-suspend"

      [[entries]]
      text = "Reboot"
      actions = { default = "systemctl reboot" }
      icon = "system-reboot"

      [[entries]]
      text = "Shutdown"
      actions = { default = "systemctl poweroff" }
      icon = "system-shutdown"
    '';
  };
}
