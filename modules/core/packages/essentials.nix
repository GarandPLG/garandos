{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    cine
    loupe
    decibels
    gedit
    switcheroo
    pavucontrol
    playerctl
    cmatrix
    cowsay
    sl
    fortune
    yt-dlp
    pdfium
    xdg-utils
    gcc
    vulkan-tools
    xauth
    # File management
    trash-cli
    file-roller
    unrar
    unzip
    p7zip
    # System monitoring & info
    inxi
    lm_sensors
    lshw
    pciutils
    usbutils
    mesa-demos
    nix-output-monitor
    nvd
    onefetch
    # Disk utilities
    duf
    dysk
    ncdu
    smartmontools
    # Network & system utilities
    ripgrep
    wget
    socat
    ookla-speedtest
    brightnessctl
    killall
    dex
    ffmpeg
    # Desktop environment
    networkmanagerapplet
    nwg-displays
    waypaper
    # Development utilities
    pkg-config
    appimage-run
    libnotify
    v4l-utils
    tasktimer
    # Language dicts for Iotas
    hunspell
    hunspellDicts.pl_PL
    hunspellDicts.en_US
    # Noctalia Shell Dependencies
    matugen
    app2unit
    gpu-screen-recorder
    # Wayland utilities
    awww
    grim
    slurp
    wl-clipboard
    swappy
    ydotool
  ];
}
