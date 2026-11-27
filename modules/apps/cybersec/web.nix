{
  flake.modules.homeManager.cybersec = { pkgs, ... }: {
    dotfiles.packages = with pkgs; [
      burpsuite
      ffuf
      mitmproxy
      sqlmap
    ];
  };
}
