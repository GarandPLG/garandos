{
  inputs,
  pkgs,
  ...
}: {
  programs.noctalia = {
    enable = true;
    package = pkgs.noctalia;
    checkConfig = true;
  };

  imports = [
    inputs.noctalia.homeModules.default
    ./settings
  ];
}
