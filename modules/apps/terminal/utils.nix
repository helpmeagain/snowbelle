{
  flake.modules.homeManager.base = { pkgs, ... }: {
    dotfiles.packages = with pkgs; [
      fastfetch
      wl-clipboard
      yt-dlp
      wget
    ];
  };
}
