_: let
  settings = [
    "^(gnome-disks|wihotspot(-gui)?|[Rr]ofi|file-roller|org[.]gnome[.]FileRoller)$"
    "^(nm-applet|nm-connection-editor|nwg-look|qt5ct|qt6ct|[Yy]ad|nwg-displays|xdg-desktop-portal-gtk)$"
    "^(pavucontrol|org[.]pulseaudio[.]pavucontrol|com[.]saivert[.]pwvucontrol)$"
  ];
  calculator = "^org[.]gnome[.]Calculator$";
  pip = "^Picture-in-Picture$";

  translucent = match: focused: unfocused: [
    {
      inherit match;
      blur = true;
      opacity = focused;
    }
    {
      match = match // {is_focused = false;};
      opacity = unfocused;
    }
  ];
in {
  programs.umbriel.settings = {
    window_rule =
      [
        {
          match.app_id = settings;
          default_floating = true;
          default_floating_size = {
            width = 0.7;
            height = 0.7;
          };
        }
        {
          match.app_id = calculator;
          default_floating = true;
          default_floating_size_px = {
            width = 360;
            height = 616;
          };
        }
        {
          match.title = "^(Open Files|Add Folder to Workspace)$";
          default_floating = true;
          default_floating_size = {
            width = 0.7;
            height = 0.6;
          };
        }
        {
          match.title = "^(Authentication Required|War in Tunnels|wants to save)$";
          default_floating = true;
        }
        {
          match.app_id = "^([Ww]aypaper|galculator)$";
          default_floating = true;
        }
        {
          match = {
            app_id = "^[Tt]hunar$";
            title = "^(?!.*[Tt]hunar).+$";
          };
          default_floating = true;
        }
        {
          match = {
            app_id = "^(codium|codium-url-handler|VSCodium)$";
            title = "^(?!.*(codium|VSCodium)).+$";
          };
          default_floating = true;
        }
        {
          match = {
            app_id = "^com[.]heroicgameslauncher[.]hgl$";
            title = "^(?!Heroic Games Launcher$).+$";
          };
          default_floating = true;
        }
        {
          match = {
            app_id = "^[Ss]team$";
            title = "^(?![Ss]team$).+$";
          };
          default_floating = true;
        }
        {
          match.app_id = "^(affinity[.]exe|dev[.]zed[.]Zed|mpv|com-cburch-logisim-Main)$";
          match.is_dialog = false;
          default_floating = false;
        }
        {
          match.title = pip;
          default_floating = true;
          default_pinned = true;
          default_position = {
            anchor = "top_right";
            x = 24;
            y = 40;
          };
        }
        {
          match.app_id = "^resolve$";
          blur = false;
          blur_client_requests = false;
        }
        {
          match.app_id = "^(gamescope|steam_app_[0-9]+|tf_linux64|Minecraft[*].*)$";
          default_fullscreen = true;
          blur = false;
          blur_client_requests = false;
        }
      ]
      ++ translucent {
        app_id =
          settings
          ++ [
            "^(com[.]mitchellh[.]ghostty|org[.]wezfurlong[.]wezterm|Alacritty|kitty|kitty-dropterm)$"
            "^(gedit|org[.]gnome[.]TextEditor|mousepad)$"
          ];
      }
      0.8
      0.7
      ++ translucent {
        app_id = [
          "^(VSCode|code|code-url-handler|codium|codium-url-handler|VSCodium|VSCodium-url-handler|dev[.]zed[.]Zed)$"
          "^([Tt]hunar|org[.]gnome[.]Nautilus|[Pp]cmanfm-qt|dev[.]noctalia[.]luciole|luciole|seahorse)$"
          calculator
        ];
      }
      0.9
      0.8
      ++ translucent {app_id = "^([Dd]iscord|[Ww]ebCord|[Vv]esktop|[Ff]erdium|[Ss]ignal|[Ss]lack|[Tt]eams-for-linux)$";} 0.94 0.86
      ++ translucent {app_id = "^([Ss]team|com[.]heroicgameslauncher[.]hgl|org[.]prismlauncher[.]PrismLauncher)$";} 0.85 0.75
      ++ translucent {title = "^[Ll]utris$";} 0.85 0.75
      ++ translucent {title = pip;} 0.95 0.75;

    layer_rule = [
      {
        match.namespace = "^noctalia-(background-.*|bar-.*|panel|attached-panel|notification|overview-launcher)$";
        blur = true;
        blur_popups = true;
        blur_ignore_alpha = 0.5;
      }
    ];
  };
}
