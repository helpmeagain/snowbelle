{
  flake.modules.homeManager.base = { pkgs, ... }: {
    dotfiles.packages = with pkgs; [
      proton-vpn
    ];
  };
}
