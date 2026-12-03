{
  flake.modules.homeManager.base = { pkgs, ... }: {
    programs.claude-code = {
      enable = false;
    };
  };
}
