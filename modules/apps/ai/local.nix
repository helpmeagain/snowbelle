{
  flake.modules.nixos.localai = { pkgs, ... }: {
    services.ollama = {
      enable = false;
      package = pkgs.ollama-vulkan;
    };
  };
}
