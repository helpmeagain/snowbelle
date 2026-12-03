{
  flake.modules.nixos.base = { pkgs, ... }: {
    virtualisation = {
      vmware.host.enable = false;
    };
  };
}
