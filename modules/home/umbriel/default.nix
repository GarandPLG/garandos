{inputs, ...}: {
  programs.umbriel = {
    enable = true;
    package = null;
  };

  imports = [
    inputs.umbriel.homeModules.default
    ./settings
  ];
}
