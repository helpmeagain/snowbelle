{
  flake.modules.homeManager.base =
    {
      config,
      lib,
      pkgs,
      ...
    }:

    {
      programs.bash = {
        enable = lib.mkDefault true;

        shellAliases = {
          nix-gc = "nix-collect-garbage -d && sudo nix-collect-garbage -d";
          nix-switch = "sudo nixos-rebuild switch --flake $HOME/Projetos/Repositórios/snowbelle";
          hm-switch = "home-manager switch --flake $HOME/Projetos/Repositórios/snowbelle";
          fl-update = "nix flake update --flake $HOME/Projetos/Repositórios/snowbelle";
          debian = "distrobox enter debian";
        };
      };
    };
}
