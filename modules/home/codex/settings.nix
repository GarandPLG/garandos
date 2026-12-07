_: {
  programs.codex.settings = {
    features.multi_agent_v2 = true;
    agents = {
      max_threads = 3;
      max_depth = 1;
    };
    mcp_servers.astro-docs = {
      command = "nix shell nixpkgs#bun -c bunx";
      args = ["-y" "mcp-remote" "https://mcp.docs.astro.build/mcp"];
    };
  };
}
