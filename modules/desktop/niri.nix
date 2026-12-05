{inputs, ...}: {
  flake.modules.nixos.niri = {pkgs, ...}: {
    home-manager.sharedModules = [inputs.self.modules.homeManager.niri];
    environment.systemPackages = with pkgs; [
      libnotify
      wayland-utils
      wl-clipboard
      accountsservice
      adw-gtk3
      catppuccin-cursors.mochaDark
      catppuccin-cursors.latteLight
      kdePackages.breeze-icons
    ];
    programs.niri.enable = true;
    hardware.i2c.enable = true;
    xdg.icons.fallbackCursorThemes = ["catppuccin-mocha-dark-cursors"];
  };

  flake.modules.homeManager.niri = {
    wayland.windowManager.niri = {
      enable = true;

      settings = {
        input = {
          keyboard.xkb = {
            layout = "us,dk";
            options = "grp:alt_space_toggle";
          };
        };

        layout = {
          center-focused-column = "on-overflow";
          preset-column-widths._children = [
            {proportion = 0.312500;}
            {proportion = 0.333333;}
            {proportion = 0.375000;}
            {proportion = 0.500000;}
            {proportion = 0.666667;}
          ];
          default-column-width.proportion = 0.333333;
          gaps = 8;
          background-color = "#1e1e2e";
          focus-ring = {
            width = 2;
            active-color = "#89dceb";
          };
        };

        hotkey-overlay = {
          skip-at-startup = {};
          hide-not-bound = {};
        };

        prefer-no-csd = {};

        output = {
          _args = ["DP-3"];
          mode = "3440x1440@239.989";
          variable-refresh-rate._props.on-demand = true;
          layout.always-center-single-column = {};
        };

        binds = {
          "Ctrl+XF86AudioLowerVolume" = {
            _props.allow-when-locked = true;
            spawn = ["wpctl" "set-volume" "@DEFAULT_AUDIO_SINK@" "3%-"];
          };
          "Ctrl+XF86AudioRaiseVolume" = {
            _props.allow-when-locked = true;
            spawn = ["wpctl" "set-volume" "@DEFAULT_AUDIO_SINK@" "3%+"];
          };
          "Mod+E" = {
            _props.hotkey-overlay-title = "Lock Screen";
            spawn = ["loginctl" "lock-session"];
          };
          "Mod+X" = {
            _props.hotkey-overlay-title = "Power Menu";
            spawn = ["walker" "-m" "menus:power"];
          };
          "Mod+N" = {
            _props.hotkey-overlay-title = "Dismiss Notification";
            spawn = ["makoctl" "dismiss"];
          };
          "Mod+Space" = {
            _props.hotkey-overlay-title = "Application Launcher";
            spawn = ["walker"];
          };
          "Mod+V" = {
            _props.hotkey-overlay-title = "Clipboard";
            spawn = ["walker" "-m" "clipboard"];
          };
          "XF86AudioLowerVolume" = {
            _props.allow-when-locked = true;
            spawn = ["wpctl" "set-volume" "@DEFAULT_AUDIO_SINK@" "5%-"];
          };
          "XF86AudioMicMute" = {
            _props.allow-when-locked = true;
            spawn = ["wpctl" "set-mute" "@DEFAULT_AUDIO_SOURCE@" "toggle"];
          };
          "XF86AudioMute" = {
            _props.allow-when-locked = true;
            spawn = ["wpctl" "set-mute" "@DEFAULT_AUDIO_SINK@" "toggle"];
          };
          "XF86AudioNext" = {
            _props.allow-when-locked = true;
            spawn = ["playerctl" "next"];
          };
          "XF86AudioPause" = {
            _props.allow-when-locked = true;
            spawn = ["playerctl" "play-pause"];
          };
          "XF86AudioPlay" = {
            _props.allow-when-locked = true;
            spawn = ["playerctl" "play-pause"];
          };
          "XF86AudioPrev" = {
            _props.allow-when-locked = true;
            spawn = ["playerctl" "previous"];
          };
          "XF86AudioRaiseVolume" = {
            _props.allow-when-locked = true;
            spawn = ["wpctl" "set-volume" "@DEFAULT_AUDIO_SINK@" "5%+"];
          };
          "XF86MonBrightnessDown" = {
            _props.allow-when-locked = true;
            spawn = ["brightnessctl" "set" "5%-"];
          };
          "XF86MonBrightnessUp" = {
            _props.allow-when-locked = true;
            spawn = ["brightnessctl" "set" "5%+"];
          };

          "Mod+1" = {focus-workspace = 1;};
          "Mod+2" = {focus-workspace = 2;};
          "Mod+3" = {focus-workspace = 3;};
          "Mod+4" = {focus-workspace = 4;};
          "Mod+5" = {focus-workspace = 5;};
          "Mod+6" = {focus-workspace = 6;};
          "Mod+7" = {focus-workspace = 7;};
          "Mod+8" = {focus-workspace = 8;};
          "Mod+9" = {focus-workspace = 9;};

          "Mod+Ctrl+Down" = {move-column-to-workspace-down = {};};
          "Mod+Ctrl+I" = {move-column-to-workspace-up = {};};
          "Mod+Ctrl+U" = {move-column-to-workspace-down = {};};
          "Mod+Ctrl+Up" = {move-column-to-workspace-up = {};};
          "Mod+Ctrl+WheelScrollDown" = {
            _props.cooldown-ms = 150;
            move-column-to-workspace-down = {};
          };
          "Mod+Ctrl+WheelScrollUp" = {
            _props.cooldown-ms = 150;
            move-column-to-workspace-up = {};
          };

          "Mod+I" = {focus-workspace-up = {};};
          "Mod+J" = {focus-window-or-workspace-down = {};};
          "Mod+K" = {focus-window-or-workspace-up = {};};
          "Mod+Page_Down" = {focus-workspace-down = {};};
          "Mod+Page_Up" = {focus-workspace-up = {};};

          "Mod+Shift+1" = {move-column-to-workspace = 1;};
          "Mod+Shift+2" = {move-column-to-workspace = 2;};
          "Mod+Shift+3" = {move-column-to-workspace = 3;};
          "Mod+Shift+4" = {move-column-to-workspace = 4;};
          "Mod+Shift+5" = {move-column-to-workspace = 5;};
          "Mod+Shift+6" = {move-column-to-workspace = 6;};
          "Mod+Shift+7" = {move-column-to-workspace = 7;};
          "Mod+Shift+8" = {move-column-to-workspace = 8;};
          "Mod+Shift+9" = {move-column-to-workspace = 9;};

          "Mod+Shift+Down" = {move-window-down-or-to-workspace-down = {};};
          "Mod+Shift+I" = {move-workspace-up = {};};
          "Mod+Shift+J" = {move-window-down-or-to-workspace-down = {};};
          "Mod+Shift+K" = {move-window-up-or-to-workspace-up = {};};
          "Mod+Shift+Page_Down" = {move-workspace-down = {};};
          "Mod+Shift+Page_Up" = {move-workspace-up = {};};
          "Mod+Shift+U" = {move-workspace-down = {};};
          "Mod+Shift+Up" = {move-window-up-or-to-workspace-up = {};};

          "Mod+U" = {focus-workspace-down = {};};
          "Mod+WheelScrollDown" = {
            _props.cooldown-ms = 150;
            focus-workspace-down = {};
          };
          "Mod+WheelScrollUp" = {
            _props.cooldown-ms = 150;
            focus-workspace-up = {};
          };

          "Alt+Print" = {screenshot-window = {};};
          "Alt+XF86Launch1" = {screenshot-window = {};};

          "Mod+BracketLeft" = {consume-or-expel-window-left = {};};
          "Mod+BracketRight" = {consume-or-expel-window-right = {};};
          "Mod+C" = {center-column = {};};
          "Mod+Ctrl+C" = {center-visible-columns = {};};
          "Mod+Ctrl+End" = {move-column-to-last = {};};
          "Mod+Ctrl+F" = {expand-column-to-available-width = {};};
          "Mod+Ctrl+H" = {focus-monitor-left = {};};
          "Mod+Ctrl+Home" = {move-column-to-first = {};};
          "Mod+Ctrl+J" = {focus-monitor-down = {};};
          "Mod+Ctrl+K" = {focus-monitor-up = {};};
          "Mod+Ctrl+L" = {focus-monitor-right = {};};
          "Mod+Ctrl+Left" = {focus-monitor-left = {};};
          "Mod+Ctrl+R" = {reset-window-height = {};};
          "Mod+Ctrl+Right" = {focus-monitor-right = {};};
          "Mod+Ctrl+Shift+WheelScrollDown" = {move-column-right = {};};
          "Mod+Ctrl+Shift+WheelScrollUp" = {move-column-left = {};};
          "Mod+Ctrl+WheelScrollLeft" = {move-column-left = {};};
          "Mod+Ctrl+WheelScrollRight" = {move-column-right = {};};

          "Mod+Down" = {focus-window-down = {};};
          "Mod+End" = {focus-column-last = {};};
          "Mod+Equal" = {set-column-width = "+10%";};
          "Mod+F" = {maximize-column = {};};
          "Mod+H" = {focus-column-left = {};};
          "Mod+Home" = {focus-column-first = {};};
          "Mod+L" = {focus-column-right = {};};
          "Mod+Left" = {focus-column-left = {};};
          "Mod+Minus" = {set-column-width = "-10%";};
          "Mod+Period" = {expel-window-from-column = {};};
          "Mod+R" = {switch-preset-column-width = {};};
          "Mod+Right" = {focus-column-right = {};};

          "Mod+Shift+Ctrl+Down" = {move-column-to-monitor-down = {};};
          "Mod+Shift+Ctrl+H" = {move-column-to-monitor-left = {};};
          "Mod+Shift+Ctrl+J" = {move-column-to-monitor-down = {};};
          "Mod+Shift+Ctrl+K" = {move-column-to-monitor-up = {};};
          "Mod+Shift+Ctrl+L" = {move-column-to-monitor-right = {};};
          "Mod+Shift+Ctrl+Left" = {move-column-to-monitor-left = {};};
          "Mod+Shift+Ctrl+Right" = {move-column-to-monitor-right = {};};
          "Mod+Shift+Ctrl+Up" = {move-column-to-monitor-up = {};};

          "Mod+Shift+Equal" = {set-window-height = "+10%";};
          "Mod+Shift+F" = {fullscreen-window = {};};
          "Mod+Shift+H" = {move-column-left = {};};
          "Mod+Shift+L" = {move-column-right = {};};
          "Mod+Shift+Left" = {move-column-left = {};};
          "Mod+Shift+Minus" = {set-window-height = "-10%";};
          "Mod+Shift+R" = {switch-preset-column-width-back = {};};
          "Mod+Shift+Right" = {move-column-right = {};};
          "Mod+Shift+T" = {toggle-window-floating = {};};
          "Mod+Shift+V" = {switch-focus-between-floating-and-tiling = {};};
          "Mod+Shift+WheelScrollDown" = {focus-column-right = {};};
          "Mod+Shift+WheelScrollUp" = {focus-column-left = {};};

          "Mod+T" = {toggle-column-tabbed-display = {};};
          "Mod+Up" = {focus-window-up = {};};
          "Mod+W" = {
            _props.repeat = false;
            close-window = {};
          };
          "Mod+WheelScrollLeft" = {focus-column-left = {};};
          "Mod+WheelScrollRight" = {focus-column-right = {};};
          "Mod+Shift+P" = {power-off-monitors = {};};

          "Ctrl+Print" = {screenshot-screen = {};};
          "Ctrl+XF86Launch1" = {screenshot-screen = {};};
          "Print" = {screenshot = {};};
          "XF86Launch1" = {screenshot = {};};

          "Mod+Shift+E" = {quit = {};};
          "Mod+Q" = {
            _props.hotkey-overlay-title = "Open Terminal";
            spawn = ["ghostty"];
          };
          "Mod+D" = {
            _props.repeat = false;
            toggle-overview = {};
          };
          "Mod+Escape" = {
            _props.allow-inhibiting = false;
            toggle-keyboard-shortcuts-inhibit = {};
          };
          "Mod+Shift+Slash" = {show-hotkey-overlay = {};};
          "Mod+Tab" = {
            _props.repeat = false;
            toggle-overview = {};
          };
        };

        _children = [
          {
            window-rule = {
              match._props.app-id = ''^org\.gnome\.'';
              draw-border-with-background = false;
              geometry-corner-radius = 12;
              clip-to-geometry = true;
            };
          }
          {
            window-rule = {
              _children = [
                {match._props.app-id = ''^gnome-control-center$'';}
                {match._props.app-id = ''^pavucontrol$'';}
                {match._props.app-id = ''^nm-connection-editor$'';}
              ];
              default-column-width.proportion = 0.5;
              open-floating = false;
            };
          }
          {
            window-rule = {
              _children = [
                {match._props.app-id = ''^gnome-calculator$'';}
                {match._props.app-id = ''^galculator$'';}
                {match._props.app-id = ''^blueman-manager$'';}
                {match._props.app-id = ''^org\.gnome\.Nautilus$'';}
                {match._props.app-id = ''^xdg-desktop-portal$'';}
              ];
              open-floating = true;
            };
          }
          {
            window-rule = {
              match._props.app-id = ''^steam$'';
              match._props.title = ''^notificationtoasts_\d+_desktop$'';
              default-floating-position._props = {
                x = 10;
                y = 10;
                relative-to = "bottom-right";
              };
              open-focused = false;
            };
          }
          {
            window-rule = {
              _children = [
                {
                  match._props.app-id = "firefox$";
                  match._props.title = ''^Picture-in-Picture$'';
                }
                {match._props.app-id = "zoom";}
              ];
              open-floating = true;
            };
          }

          {
            window-rule = {
              match._props.app-id = ''^steam_app_\\d+$'';
              open-fullscreen = true;
            };
          }
          {
            window-rule = {
              match._props.app-id = ''^deadcells$'';
              open-fullscreen = true;
            };
          }
        ];
      };
    };
  };
}
