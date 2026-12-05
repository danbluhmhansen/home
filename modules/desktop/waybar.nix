{
  flake.modules.homeManager.waybar = {
    programs.waybar = {
      enable = true;
      systemd.enable = true;
      systemd.targets = ["niri.service"];
      settings = {
        mainBar = {
          layer = "top";
          position = "top";
          spacing = 8;
          modules-left = ["niri/window" "privacy"];
          modules-center = ["niri/workspaces"];
          modules-right = [
            "tray"
            "mpd"
            "idle_inhibitor"
            "pulseaudio"
            "power-profiles-daemon"
            "temperature"
            "niri/language"
            "clock"
          ];
          "niri/workspaces" = {
            format = "{icon}";
            format-icons = {
              default = "";
              active = "";
              focused = "";
              urgent = "";
              empty = "";
            };
          };
          idle_inhibitor = {
            format = "{icon}";
            format-icons = {
              activated = "";
              deactivated = "";
            };
          };
          pulseaudio = {
            scroll-step = 1;
            format = "{volume}% {icon}";
            format-bluetooth = "{volume}% {icon}";
            format-muted = " {format_source}";
            format-source = "{volume}% ";
            format-source-muted = "";
            format-icons = {
              headphone = "";
              hands-free = "";
              headset = "";
              phone = "";
              portable = "";
              car = "";
              default = ["" "" ""];
            };
            on-click = "pactl set-sink-mute @DEFAULT_SINK@ toggle";
            on-click-right = "pavucontrol";
          };
          temperature = {
            critical-threshold = 80;
            format = "{temperatureC}°C {icon}";
            format-icons = ["" "" ""];
            hwmon-path = "/sys/devices/pci0000:00/0000:00:18.3/hwmon/hwmon1/temp1_input";
          };
          "power-profiles-daemon" = {
            format = "{icon}";
            tooltip = true;
            format-icons = {
              default = "";
              performance = "";
              balanced = "";
              power-saver = "";
            };
          };
          clock = {
            format = "{:%H:%M}";
            format-alt = "{:%Y-%m-%d}";
            tooltip-format = "<big>{:%Y %B}</big>\n<tt><small>{calendar}</small></tt>";
          };
          tray = {
            icon-size = 16;
            spacing = 10;
          };
        };
      };
      style = ''
        @define-color rosewater #f5e0dc;
        @define-color flamingo #f2cdcd;
        @define-color pink #f5c2e7;
        @define-color mauve #cba6f7;
        @define-color red #f38ba8;
        @define-color maroon #eba0ac;
        @define-color peach #fab387;
        @define-color yellow #f9e2af;
        @define-color green #a6e3a1;
        @define-color teal #94e2d5;
        @define-color sky #89dceb;
        @define-color sapphire #74c7ec;
        @define-color blue #89b4fa;
        @define-color lavender #b4befe;
        @define-color text #cdd6f4;
        @define-color subtext1 #bac2de;
        @define-color subtext0 #a6adc8;
        @define-color overlay2 #9399b2;
        @define-color overlay1 #7f849c;
        @define-color overlay0 #6c7086;
        @define-color surface2 #585b70;
        @define-color surface1 #45475a;
        @define-color surface0 #313244;
        @define-color base #1e1e2e;
        @define-color mantle #181825;
        @define-color crust #11111b;

        * {
          font-family: FontAwesome, Roboto, Helvetica, Arial, sans-serif;
          font-size: 13px;
        }

        window#waybar {
          background-color: transparent;
          color: @text;
        }

        .modules-left,
        .modules-center,
        .modules-right {
          background-color: alpha(@base, 0.85);
          border-radius: 14px;
          margin: 6px 4px;
          padding: 0 6px;
        }

        #workspaces,
        #window,
        #privacy,
        #mpd,
        #idle_inhibitor,
        #pulseaudio,
        #power-profiles-daemon,
        #temperature,
        #language,
        #tray,
        #clock {
          padding: 0 10px;
          margin: 4px 2px;
          border-radius: 10px;
          background-color: @surface0;
        }

        #workspaces {
          background-color: transparent;
          padding: 0 4px;
        }

        #workspaces button {
          padding: 0 3px;
          background: transparent;
          color: @overlay1;
          font-size: 9px;
          transition: color 150ms ease;
        }

        #workspaces button:hover {
          color: @text;
          background: transparent;
          box-shadow: none;
        }

        #workspaces button.active,
        #workspaces button.focused {
          color: @mauve;
        }

        #workspaces button.urgent {
          color: @red;
        }

        #workspaces button.empty {
          color: @surface2;
        }

        /* Idle inhibitor & volume need a touch more right padding */
        #idle_inhibitor,
        #pulseaudio {
          padding-right: 16px;
        }

        #idle_inhibitor.activated {
          color: @green;
        }

        #idle_inhibitor.deactivated {
          color: @overlay1;
        }

        #pulseaudio.muted {
          color: @red;
        }

        #temperature.critical {
          color: @red;
        }

        #power-profiles-daemon.performance {
          color: @red;
        }

        #power-profiles-daemon.balanced {
          color: @blue;
        }

        #power-profiles-daemon.power-saver {
          color: @green;
        }

        #clock {
          color: @lavender;
          font-weight: bold;
        }

        #window {
          color: @subtext1;
        }

        #tray {
          background-color: transparent;
        }

        #tray > .passive {
          -gtk-icon-effect: dim;
        }

        #tray > .needs-attention {
          -gtk-icon-effect: highlight;
          background-color: @red;
        }

        #privacy {
          padding: 0;
        }

        #privacy-item {
          padding: 0 5px;
          color: @text;
        }

        #privacy-item.screenshare {
          background-color: @peach;
          color: @base;
        }

        #privacy-item.audio-in {
          background-color: @green;
          color: @base;
        }

        #privacy-item.audio-out {
          background-color: @blue;
          color: @base;
        }

        #mpd {
          color: @teal;
        }

        #mpd.disconnected {
          color: @red;
        }

        #mpd.stopped {
          color: @overlay1;
        }

        #mpd.paused {
          color: @yellow;
        }
      '';
    };
  };
}
