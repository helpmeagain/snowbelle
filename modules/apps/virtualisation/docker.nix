{
  flake.modules.nixos.base = { pkgs, ... }: {
    virtualisation = {
      docker.enable = true;
    };
    users.extraGroups.docker.members = [ "help" ];
  };

  flake.modules.homeManager.base = { pkgs, ... }: {
    dotfiles.packages = with pkgs; [
      distrobox
    ];
  };
}
