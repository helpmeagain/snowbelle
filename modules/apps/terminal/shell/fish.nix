{
  flake.modules.homeManager.base =
    {
      config,
      lib,
      pkgs,
      ...
    }:

    {
      programs.fish = {
        enable = lib.mkDefault true;
        shellAbbrs = {
          # Nix/snowbelle
          nix-gc = "nix-collect-garbage -d && sudo nix-collect-garbage -d";
          nix-switch = "sudo nixos-rebuild switch --flake $HOME/Projetos/Repositórios/snowbelle/";
          hm-switch = "home-manager switch --flake $HOME/Projetos/Repositórios/snowbelle";
          fl-update = "nix flake update --flake $HOME/Projetos/Repositórios/snowbelle";

          # Utils
          debian = "distrobox enter debian";
        };

        functions.mkcd = {
          description = "Create directory and enter it";
          body = ''
            mkdir -p "$argv[1]" && cd "$argv[1]"
          '';
        };

        interactiveShellInit = ''
          set -g fish_greeting

          function toggle-autosuggestion
            if test "$fish_autosuggestion_enabled" = 0
              set -g fish_autosuggestion_enabled 1
              commandline -f kill-whole-line yank repaint
            else
              set -g fish_autosuggestion_enabled 0
              commandline -f suppress-autosuggestion repaint
            end
          end
          bind \x1c toggle-autosuggestion

          if not set -q TMUX; and status is-interactive; and type -q tmux
            if test -n "$VSCODE_INJECTION"; or test "$TERM_PROGRAM" = vscode
              set tmux_session vscode
            else
              set tmux_session main
            end

            set tmux_marker "$HOME/.tmux-manual-detach"
            rm -f $tmux_marker

            if tmux has-session -t $tmux_session 2>/dev/null
              if test "$tmux_session" = main; and test "$PWD" != "$HOME"
                set tmux_window_id (tmux new-window -Pt $tmux_session -c "$PWD" -F '#{window_id}')
                tmux attach-session -t "$tmux_session:$tmux_window_id"
              else
                tmux attach-session -t $tmux_session
              end
            else
              tmux new-session -s $tmux_session -c "$PWD"
            end

            if test -e $tmux_marker
              rm -f $tmux_marker
            else
              exec true
            end
          end
        '';
      };
    };
}
