{
  flake.modules.homeManager.base = { pkgs, lib, ... }: {
    dotfiles.packages = with pkgs; [
      bitwarden-desktop
      ente-auth
    ];

    programs.keepassxc = {
      enable = lib.mkDefault true;
      #    settings = {
      #      Browser = {
      #        Enabled = true;
      #      };
      #    };
    };
  };
}
