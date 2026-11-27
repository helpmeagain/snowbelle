{
  flake.modules.homeManager.cybersec = { pkgs, ... }: {
    dotfiles.packages = with pkgs; [
      nmap
    ];
  };
}
