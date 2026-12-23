{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    cine
    loupe
    decibels
    gedit
    switcheroo
    pavucontrol
    playerctl
    gcc
    vulkan-tools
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
    nvd
    # Disk utilities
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
    ffmpeg
    # Desktop environment
    networkmanagerapplet
    # Development utilities
    pkg-config
    appimage-run
    libnotify
    v4l-utils
    app2unit
    # Wayland utilities
    grim
    slurp
    wl-clipboard
  ];
}
