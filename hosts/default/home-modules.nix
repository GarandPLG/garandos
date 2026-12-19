_: {
  /*
  Development editors and IDEs
  */
  vscodium.enable = false; # VSCodium: a free and open-source "demicrosofted" VSCode
  zed-editor = {
    enable = false; # Zed Editor: a modern, high‑performance code editor
    remote-server.enable = false; # Remote Server: enable remote editing capabilities
  };
  opencode.enable = false; # OpenCode: terminal coding agent
  codex.enable = false; # Codex: Lightweight coding agent that runs in your terminal
  ollama.enable = false; # Ollama: Local Llms
  dbeaver.enable = false; # dbeaver: Universal SQL Client for developers, DBA and analysts

  /*
  Web browsers
  */
  librewolf.enable = false; # Librewolf: a privacy-focused Firefox fork
  ungoogled-chromium.enable = false; # Ungoogled Chromium: a privacy-focused Chromium fork

  /*
  System utilities
  */
  btop.enable = true; # Btop: a resource monitor for the terminal
  easyeffects.enable = false; # EasyEffects: Audio effects for PipeWire applications
  cava.enable = false; # Cava: terminal audio visualizer
  fastfetch.enable = true; # Fastfetch: a fast system information tool

  /*
  Communication and synchronization
  */
  kdeconnect.enable = false; # KDE Connect: integrate your phone and desktop
  nextcloud-client.enable = false; # Nextcloud Client: sync files with a Nextcloud server
  vesktop.enable = false; # Vesktop: a community‑driven Discord client

  /*
  Gaming
  */
  lutris.enable = false; # Lutris: an open gaming platform
  mangohud.enable = false; # MangoHud: Vulkan and OpenGL overlay for monitoring FPS, temperatures, CPU/GPU load and more
  prismlauncher.enable = false; # Prism Launcher: Minecraft modded launcher

  /*
  Media recording and streaming
  */
  obs-studio.enable = false; # OBS Studio: streaming and recording software

  /*
  Office suite
  */
  onlyoffice.enable = false; # OnlyOffice: an office suite compatible with Microsoft formats

  /*
  Learning tools
  */
  anki.enable = false; # Anki: spaced‑repetition flashcard program

  /*
  Productivity / Knowledge Management
  */
  obsidian = {
    enable = false; # Obsidian: Powerful knowledge base that works on top of a local folder of plain text Markdown files
    vaults = {
      "BoM".enable = false; # Blood of Mages: ttrpg session
    };
  };

  /*
  XDG desktop entries (PWA)
  */
  xdgDesktopEntries = {
    enable = false; # Enable XDG desktop entries
    entries = {
      messenger.enable = false; # Messenger: Facebook Messenger
      mastodon.enable = false; # Mastodon: a decentralized social network
      garandcloud.enable = false; # GarandCloud: my Nextcloud instance
      chatgpt.enable = false; # ChatGPT: a large language model
      claude.enable = false; # Claude: a large language model
      glance.enable = false; # Glance: my home server dashboard
      jellyfinClient.enable = false; # Jellyfin: My Jellyfin
      openWebUI.enable = false; # Open WebUI: Comprehensive suite for LLMs with a user-friendly WebUI
      dockhand.enable = false; # Dockhand: Docker admin dashboard
    };
  };
}
