{pkgs, ...}: {
  xdg.portal = {
    enable = true;

    extraPortals = with pkgs; [
      luciole
      xdg-desktop-portal-umbriel
      xdg-desktop-portal-gtk
    ];

    configPackages = [pkgs.xdg-desktop-portal-umbriel];
  };
}
