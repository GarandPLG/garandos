_: {
  xdg = {
    enable = true;
    mime.enable = true;
    mimeApps = {
      enable = true;
      defaultApplications = {
        "inode/directory" = ["dev.noctalia.luciole.desktop"];
      };
    };
    configFile."mimeapps.list".force = true;
  };

  imports = [
    ./desktop-entries.nix
    ./portal.nix
  ];
}
