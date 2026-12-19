{
  pkgs,
  shell,
  ...
}: {
  programs = {
    nano.enable = true;

    umbriel = {
      enable = true;
      package = pkgs.umbriel;
      portalPackage = pkgs.xdg-desktop-portal-umbriel;
    };

    xwayland = {
      enable = true;
      package = pkgs.xwayland;
    };

    fish.enable =
      if shell == "fish"
      then true
      else false;

    dconf.enable = true;

    seahorse.enable = true;

    fuse.userAllowOther = true;

    mtr.enable = true;

    gnupg.agent = {
      enable = true;
      enableSSHSupport = true;
    };

    solaar.enable = false;

    nix-ld = {
      enable = true;
      # libraries = with pkgs; [
      #   biome
      # ];
    };
  };
}
