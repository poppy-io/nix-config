{pkgs, ...}: {
  home.packages = [ pkgs.xwayland-satellite ];
  
  programs.niri = {
    settings = {
      prefer-no-csd = true;

      environment = {
        #GTK_IM_MODULE = "fcitx";
        QT_IM_MODULE = "fcitx";
        NIXOS_OZONE_WL = "1";
      };
      
      input = {
        keyboard = {
          numlock = true;
          xkb = {
            layout = "gb";
          };
        };

        warp-mouse-to-focus.enable = true;
        focus-follows-mouse = { enable = true; max-scroll-amount = "20%"; };
      };

      outputs = {
        "DP-1" = {
          position = { x = 0; y = 0; };
          focus-at-startup = true;
        };
        
        "HDMI-1" = {
          position = { x = 2560; y = 180; };
        };
      };

      window-rules = [
        {
          geometry-corner-radius = { bottom-left=20.; bottom-right=20.; top-left=20.; top-right=20.; };
          clip-to-geometry = true;
        }
      ];

      spawn-at-startup = [ { sh = "noctalia"; } { sh = "vesktop --enable-features=UseOzonePlatform --ozone-platform=wayland --enable-wayland-ime"; } { sh = "fcitx5 -d --replace"; } ];
      
      binds = {
        "Mod+Shift+Slash".action.show-hotkey-overlay = [];
        
        "Mod+T".action.spawn = "ghostty";

        # navigation
        "Mod+H".action.focus-column-left = [];
        "Mod+J".action.focus-window-down = [];
        "Mod+K".action.focus-window-up = [];
        "Mod+L".action.focus-column-right = [];
        "Mod+U".action.focus-workspace-down = [];
        "Mod+I".action.focus-workspace-up = [];

        "Mod+Shift+H".action.move-column-left = [];
        "Mod+Shift+J".action.move-window-down = [];
        "Mod+Shift+K".action.move-window-up = [];
        "Mod+Shift+L".action.move-column-right = [];
        "Mod+Shift+U".action.move-column-to-workspace-down = [];
        "Mod+Shift+I".action.move-column-to-workspace-up = [];

        
        "Mod+Ctrl+H".action.focus-monitor-left = [];
        "Mod+Ctrl+J".action.focus-monitor-down = [];
        "Mod+Ctrl+K".action.focus-monitor-up = [];
        "Mod+Ctrl+L".action.focus-monitor-right = [];
        "Mod+Ctrl+U".action.move-workspace-down = [];
        "Mod+Ctrl+I".action.move-workspace-up = [];

        
        "Mod+Ctrl+Shift+H".action.move-column-to-monitor-left = [];
        "Mod+Ctrl+Shift+J".action.move-column-to-monitor-down = [];
        "Mod+Ctrl+Shift+K".action.move-column-to-monitor-up = [];
        "Mod+Ctrl+Shift+L".action.move-column-to-monitor-right = [];
        #"Mod+Ctrl+Shift+U".action. = [];
        #"Mod+Ctrl+Shift+I".action. = [];
        
        "Mod+Home".action.focus-column-first = [];
        "Mod+End".action.focus-column-last = [];
        "Mod+Shift+Home".action.move-column-to-first = [];
        "Mod+Shift+End".action.move-column-to-last = [];

        "Mod+O" = { action.toggle-overview = []; repeat = false; };
        "Mod+Q" = { action.close-window = []; repeat = false; };

        "Mod+R".action.switch-preset-column-width = [];
        "Mod+Shift+R".action.switch-preset-column-width-back = [];
        "Mod+Ctrl+Shift+R".action.switch-preset-window-height = [];
        "Mod+Ctrl+R".action.reset-window-height = [];

        "Mod+Minus".action.set-column-width = [ "-10%" ];
        "Mod+Equal".action.set-column-width = [ "+10%" ];
        "Mod+Shift+Minus".action.set-window-height = [ "-10%" ];
        "Mod+Shift+Equal".action.set-window-height = [ "+10%" ];
        
        "Mod+F".action.maximize-column = [];
        "Mod+Shift+F".action.fullscreen-window = [];
        "Mod+Ctrl+F".action.expand-column-to-available-width = [];
        #"Mod+M".action.maximize-window-to-edges = []; missing?
        "Mod+C".action.center-column = [];
        "Mod+Ctrl+C".action.center-visible-columns = [];
        
        "Mod+W".action.toggle-column-tabbed-display = [];
        "Mod+V".action.toggle-window-floating = [];
        "Mod+Shift+V".action.switch-focus-between-floating-and-tiling = [];
        
        "Mod+Shift+E".action.quit = [];

        # noctalia binds
        "Mod+D".action.spawn-sh = "noctalia msg panel-toggle launcher";
        "Mod+S".action.spawn-sh = "noctalia msg panel-toggle control-center";
        "Mod+Comma".action.spawn-sh = "noctalia msg settings-toggle";
        "Alt+Tab".action.spawn-sh = "noctalia msg window-switcher";

        "Print".action.screenshot = [];

        # XF86 binds
        "XF86AudioRaiseVolume".action.spawn-sh = "noctalia msg volume-up";
        "XF86AudioLowerVolume".action.spawn-sh = "noctalia msg volume-down"; 
        "XF86AudioMute".action.spawn-sh = "noctalia msg volume-mute"; 
        "XF86MonBrightnessUp".action.spawn-sh = "noctalia msg brightness-up";
        "XF86MonBrightnessDown".action.spawn-sh = "noctalia msg brightness-down";

        "Mod+BracketLeft".action.consume-or-expel-window-left = [];
        "Mod+BracketRight".action.consume-or-expel-window-right = [];
        "Mod+Shift+Comma".action.consume-window-into-column = [];
        "Mod+Shift+Period".action.expel-window-from-column = [];
      };
    };
  };

  xdg.enable = true;
}
