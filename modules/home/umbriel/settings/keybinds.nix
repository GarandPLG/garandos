{
  pkgs,
  username,
  ...
}: let
  desktopEntriesPath = "/home/${username}/.local/state/home-manager/gcroots/current-home/home-path/share/applications/";
in {
  programs.umbriel.settings.keybinds = {
    # Main
    "Mod+Return" = "spawn kitty";
    "Mod+Escape" = "spawn noctalia msg session lock";

    "Mod+A" = "spawn anki";
    "Mod+B" = "spawn kitty btop";
    "Mod+C" = "spawn kitty codex";
    "Mod+D" = "spawn vesktop";
    "Mod+E" = "spawn noctalia msg panel-toggle launcher '/emo '";
    "Mod+G" = "spawn dex ${desktopEntriesPath}/chatgpt.desktop"; # switch to desktop app
    "Mod+H" = "spawn helium";
    "Mod+J" = "spawn dex ${desktopEntriesPath}/jellyfinClient.desktop";
    "Mod+K" = "spawn gnome-calculator";
    "Mod+M" = "spawn dex ${desktopEntriesPath}/messenger.desktop";
    "Mod+N" = "spawn dex ${desktopEntriesPath}/garandcloud.desktop";
    "Mod+P" = "spawn noctalia msg plugin oldirtty/color_picker:service all pick";
    "Mod+S" = "spawn steam";
    "Mod+T" = "spawn tutanota-desktop";
    "Mod+V" = "spawn vice-app";
    "Mod+Z" = "spawn zeditor";

    # Shift
    "Mod+Shift+Return" = "spawn noctalia msg panel-toggle launcher";
    "Mod+Shift+Escape" = "spawn noctalia msg panel-toggle session";

    "Mod+Shift+A" = "spawn affinity-v3";
    "Mod+Shift+C" = "spawn noctalia msg power-cycle";
    "Mod+Shift+D" = "spawn onlyoffice-desktopeditors";
    "Mod+Shift+E" = "spawn easyeffects";
    "Mod+Shift+G" = "spawn gimp";
    "Mod+Shift+K" = {
      action = "cheatsheet-toggle";
      repeat = false;
    };
    "Mod+Shift+M" = "spawn finamp";
    "Mod+Shift+N" = "spawn ${pkgs.nextcloud-client}/bin/nextcloud";
    "Mod+Shift+P" = "spawn pavucontrol";
    "Mod+Shift+S" = "spawn noctalia msg screenshot-region";
    "Mod+Shift+T" = "spawn gedit";
    "Mod+Shift+V" = "spawn noctalia msg panel-toggle clipboard";

    # Alt
    "Mod+Alt+Return" = "spawn luciole";

    "Mod+Alt+C" = "spawn kdeconnect-app";
    "Mod+Alt+D" = "spawn dex ${desktopEntriesPath}/dockhand.desktop";
    "Mod+Alt+E" = "spawn eddie-ui";
    "Mod+Alt+G" = "spawn dex ${desktopEntriesPath}/glance.desktop";
    "Mod+Alt+K" = "spawn kdenlive";
    "Mod+Alt+M" = "spawn dex ${desktopEntriesPath}/mastodon.desktop";
    "Mod+Alt+O" = "spawn dex ${desktopEntriesPath}/openWebUI.desktop";
    "Mod+Alt+S" = "spawn signal-desktop";

    # Ctrl
    "Mod+Ctrl+O" = "spawn obs";
    "Mod+Ctrl+M" = "spawn mattermost-desktop";
    "Mod+Ctrl+S" = "spawn kitty ssh hp-t640-homeserver";
    "Mod+Ctrl+H" = "spawn kitty ssh hp-t640-homeserver-headscale";

    # Window Management
    "Mod+F" = "window-toggle-fullscreen";
    "Mod+O" = {
      action = "overview-toggle";
      repeat = false;
    };
    "Mod+Shift+O" = {
      action = "overview-toggle spread";
      repeat = false;
    };
    "Mod+Q" = {
      action = "window-close";
      repeat = false;
    };
    "Mod+Shift+I" = {
      action = "layout-toggle-split";
      repeat = false;
    };

    # Window Focus
    "Mod+Left" = "window-focus-left";
    "Mod+Down" = "window-focus-down";
    "Mod+Up" = "window-focus-up";
    "Mod+Right" = "window-focus-right";

    # Window Movement
    "Mod+Shift+Left" = "column-move-left";
    "Mod+Shift+Down" = "window-move-down";
    "Mod+Shift+Up" = "window-move-up";
    "Mod+Shift+Right" = "column-move-right";

    # Window Swap
    "Mod+Alt+Left" = "window-swap-left";
    "Mod+Alt+Down" = "window-swap-down";
    "Mod+Alt+Up" = "window-swap-up";
    "Mod+Alt+Right" = "window-swap-right";

    # Workspaces Switch
    "Mod+1" = "workspace-switch --index 1";
    "Mod+2" = "workspace-switch --index 2";
    "Mod+3" = "workspace-switch --index 3";
    "Mod+4" = "workspace-switch --index 4";
    "Mod+5" = "workspace-switch --index 5";
    "Mod+6" = "workspace-switch --index 6";
    "Mod+7" = "workspace-switch --index 7";
    "Mod+8" = "workspace-switch --index 8";
    "Mod+9" = "workspace-switch --index 9";
    "Mod+0" = "workspace-switch --index 10";

    # Workspaces Swap
    "Mod+Shift+1" = "window-move-to-workspace --index 1";
    "Mod+Shift+2" = "window-move-to-workspace --index 2";
    "Mod+Shift+3" = "window-move-to-workspace --index 3";
    "Mod+Shift+4" = "window-move-to-workspace --index 4";
    "Mod+Shift+5" = "window-move-to-workspace --index 5";
    "Mod+Shift+6" = "window-move-to-workspace --index 6";
    "Mod+Shift+7" = "window-move-to-workspace --index 7";
    "Mod+Shift+8" = "window-move-to-workspace --index 8";
    "Mod+Shift+9" = "window-move-to-workspace --index 9";
    "Mod+Shift+0" = "window-move-to-workspace --index 10";

    # System Media and Controls
    "XF86AudioRaiseVolume" = {
      action = "spawn noctalia msg volume-up";
      allow_when_locked = true;
    };
    "XF86AudioLowerVolume" = {
      action = "spawn noctalia msg volume-down";
      allow_when_locked = true;
    };
    "XF86AudioMute" = {
      action = "spawn noctalia msg volume-mute";
      allow_when_locked = true;
      repeat = false;
    };
    "XF86AudioMicMute" = {
      action = "spawn noctalia msg mic-mute";
      allow_when_locked = true;
      repeat = false;
    };
    "XF86AudioPlay" = {
      action = "spawn noctalia msg media toggle";
      allow_when_locked = true;
      repeat = false;
    };
    "XF86AudioNext" = {
      action = "spawn noctalia msg media next";
      allow_when_locked = true;
    };
    "XF86AudioPrev" = {
      action = "spawn noctalia msg media previous";
      allow_when_locked = true;
    };
    "XF86MonBrightnessUp" = {
      action = "spawn noctalia msg brightness-up";
      allow_when_locked = true;
    };
    "XF86MonBrightnessDown" = {
      action = "spawn noctalia msg brightness-down";
      allow_when_locked = true;
    };

    # Mouse
    "Mod+WheelUp" = "workspace-previous";
    "Mod+WheelDown" = "workspace-next";
    "Mod+MouseMiddle" = {
      action = "window-toggle-floating";
      repeat = false;
    };
  };
}
