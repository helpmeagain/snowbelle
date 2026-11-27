{
  flake.modules.homeManager.games = { pkgs, ... }: {
    dotfiles.packages = with pkgs; [
      protonup-qt
    ];
  };
}
