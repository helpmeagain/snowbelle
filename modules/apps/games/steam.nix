{
  flake.modules.nixos.games = { pkgs, ... }: {
    programs.steam = {
      enable = true;
    };
  };
}
