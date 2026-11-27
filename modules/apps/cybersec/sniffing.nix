{
  flake.modules.nixos.cybersec = { pkgs, ... }: {
    programs.wireshark = {
      enable = true;
    };
    users.users.help.extraGroups = [ "wireshark" ];
  };

  flake.modules.homeManager.cybersec = { pkgs, ... }: {
    dotfiles.packages = with pkgs; [
      tcpdump
    ];
  };
}
