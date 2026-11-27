{
  flake.modules.homeManager.base = { pkgs, ... }: {
    dotfiles.packages = with pkgs; [
      veracrypt
      cryptomator
      kdePackages.kleopatra
    ];
  };
}
