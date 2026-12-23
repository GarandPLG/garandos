{
  pkgs,
  lib,
  config,
  ...
}: let
  mkPackage = name: pkgsOrList: {
    options.packages.${name}.enable = lib.mkEnableOption name;
    config.environment.systemPackages =
      lib.mkIf config.packages.${name}.enable
      (lib.toList pkgsOrList);
  };

  packages = with pkgs; {
    eddieAirVPN = eddie;
    gnomeCalculator = gnome-calculator;
    iotas = [
      iotas
      hunspell
      hunspellDicts.pl_PL
      hunspellDicts.en_US
    ];
    mattermost = mattermost-desktop;
    slack = slack;
    fluxer = fluxer-bin;
    tutanota = tutanota-desktop;
    exercism = exercism;
    spaceCadetPinball = space-cadet-pinball;
    ttySolitaire = tty-solitaire;
    gimp = gimp;
    kdenlive = pkgs.kdePackages.kdenlive.overrideAttrs (old: {
      qtWrapperArgs =
        (old.qtWrapperArgs or [])
        ++ [
          "--prefix"
          "PATH"
          ":"
          "${pkgs.python313}/bin"
          "--prefix"
          "LD_LIBRARY_PATH"
          ":"
          "${pkgs.stdenv.cc.cc.lib}/lib:${pkgs.zlib}/lib:/run/opengl-driver/lib"
          "--set"
          "TRITON_LIBCUDA_PATH"
          "/run/opengl-driver/lib"
        ];
    });
    distrobox = [
      distrobox
      pkgs.boxbuddy
    ];
    signal = signal-desktop;
    bottles = bottles;
    teams = teams-for-linux;
    notify = notify-client;
    kmines = kdePackages.kmines;
    simpleScan = simple-scan.overrideAttrs (old: {
      postFixup =
        (old.postFixup or "")
        + ''
          wrapProgram $out/bin/simple-scan \
            --prefix LD_LIBRARY_PATH : "/etc/sane-libs"
        '';
    });
    cmatrix = cmatrix;
    fc = [
      fortune
      cowsay
    ];
    sl = sl;
    tasktimer = tasktimer;
    yt-dlp = yt-dlp;
  };
in {
  imports = builtins.attrValues (builtins.mapAttrs mkPackage packages);
}
