_: {
  /*
  Container & Packaging
  */
  docker.enable = false; # Docker: container runtime and management
  virtualbox.enable = false; # VirtualBox: PC emulator
  virualization.enable = false; # GUI application for managing local and remote virtual machines through libvirt
  flatpak = {
    enable = false; # Flatpak: universal packaging system for Linux
    packages = {
      sober.enable = false; # Roblox client
      warehouse.enable = false; # Flatpak manager
      flatseal.enable = false; # Flatpak permissions manager
      upscaler.enable = false; # Upscaler: Upscale and enhance images
      arduino.enable = false; # Arduino: Open-source electronics prototyping platform
    };
  };

  /*
  Networking
  */
  tailscale.enable = false; # Tailscale: secure network for remote access

  /*
  Calendar & Contacts
  */
  calendar.enable = false; # GNOME Calendar: calendar and contacts application

  /*
  Gaming
  */
  gamemode.enable = false; # GameMode: optimizes system performance for gaming
  gamescope.enable = false; # Gamescope: micro‑compositor for games
  steam.enable = false; # Steam: platform for buying and playing games
  vice.enable = false; # Vice: Instant-replay game clipping for Linux

  /*
  Media & Graphics
  */
  affinity.enable = false; # Affinity: professional graphics suite

  /*
  Utilities / Misc
  */
  ventoy.enable = false; # Ventoy: New Bootable USB Solution with GUI support

  packages = {
    /*
    Web browsers
    */
    appImages.helium.enable = true; # Helium: Better ungoogled-chromium

    /*
    Container & Packaging
    */
    distrobox.enable = false; # Distrobox: containerized development environments
    bottles.enable = false; # Bottles: Easy-to-use wineprefix manager

    /*
    Gaming
    */
    spaceCadetPinball.enable = false; # SpaceCadet Pinball: classic pinball game
    ttySolitaire.enable = false; # TTY Solitaire: terminal‑based solitaire game
    kmines.enable = false; # KMines: KMines is the classic Minesweeper game

    /*
    Development Tools
    */
    exercism.enable = false; # Exercism: coding practice platform

    /*
    Communication & Collaboration
    */
    mattermost.enable = false; # Mattermost: open‑source Slack alternative
    slack.enable = false; # Slack: team communication and collaboration tool
    tutanota.enable = false; # Tutanota: secure email client
    signal.enable = false; # Signal: secure messaging app
    teams.enable = false; # Teams-for-linux: Unofficial Microsoft Teams client for Linux
    notify.enable = false; # notify-client: Ntfy client application to receive everyday's notifications
    fluxer.enable = false; # Fluxer: Discord alternative

    /*
    Productivity / Knowledge Management
    */
    iotas.enable = false; # Iotas: lightweight notes manager
    tasktimer.enable = false; # Tasktimer: ...

    /*
    Media & Graphics
    */
    gimp.enable = false; # GIMP: GNU Image Manipulation Program
    kdenlive.enable = false; # Kdenlive: video editing software
    appImages.losslesscut.enable = false; # Losslesscut: Swiss army knife of lossless video/audio editing
    yt-dlp.enable = true; # yt-dlp: ...
    appImages.sonora.enable = false; # Sonora: A native, familiar music streaming client

    /*
    Utilities / Misc
    */
    eddieAirVPN.enable = false; # Eddie AirVPN: VPN client
    gnomeCalculator.enable = false; # gnomeCalculator: simple calculator
    simpleScan.enable = false; # simple-scan: Simple scanning utility

    /*
    Terminal Fun
    */
    cmatrix.enable = false; # Cmatrix: ...
    fc.enable = false; # Fortune + Cowsay: ...
    sl.enable = false; # sl: ...
  };
}
