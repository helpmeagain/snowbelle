# Máquina que não roda NixOS: só a configuração de usuário.
{
  hosts.pochacco = {
    desktop = "gnome";
    nixos = false;
  };

  flake.modules.homeManager."host/pochacco" =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        teams-for-linux
      ];
      dotfiles.excludePackages = with pkgs; [
        qbittorrent
        proton-vpn
        bitwarden-desktop
        ente-auth
      ];
      programs.librewolf.enable = false;
      programs.firefox.enable = true;
    };
}
