_: {
  home.file = {
    "Pictures/Wallpapers" = {
      source = ../../wallpapers;
      recursive = true;
    };
    ".face.icon".source = ./hyprland/face.jpg;
    ".config/face.jpg".source = ./hyprland/face.jpg;
  };
  imports = [
    ./bash
    ./chromium
    ./codex
    ./fastfetch
    ./fish
    ./kitty
    ./librewolf
    ./luciole
    ./noctalia
    ./obsidian
    ./opencode
    ./scripts
    ./umbriel
    ./vscodium
    ./xdg
    ./zed
    ./anki.nix
    ./bat.nix
    ./btop.nix
    ./cargo.nix
    ./cava.nix
    ./dbeaver.nix
    ./easyeffects.nix
    ./eza.nix
    ./fzf.nix
    ./gh.nix
    ./git.nix
    ./gtk.nix
    ./kdeConnect.nix
    ./lutris.nix
    ./mangohud.nix
    ./nextcloud.nix
    ./nix-search-tv.nix
    ./nixgl.nix
    ./nixpkgs.nix
    ./obs-studio.nix
    ./ollama.nix
    ./onlyoffice.nix
    ./prismlauncher.nix
    ./qt.nix
    ./skills.nix
    ./ssh.nix
    ./starship.nix
    ./stylix.nix
    ./swappy.nix
    ./tealdeer.nix
    ./vesktop.nix
    ./virtmanager.nix
    ./zoxide.nix
  ];
}
