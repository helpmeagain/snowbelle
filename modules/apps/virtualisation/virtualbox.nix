{
  flake.modules.nixos.base = { pkgs, ... }: {
    virtualisation = {
      virtualbox.host.enable = true;
    };
    users.extraGroups.vboxusers.members = [ "help" ];
  };
}
