{ inputs, ... }:
{
  flake.modules.homeManager.hyprland =
    {
      lib,
      pkgs,
      ...
    }:

    {
      imports = [ inputs.self.modules.homeManager.nemo ];
      xdg.configFile."hypr" = {
        source = ./conf;
        recursive = true;
      };

      home.packages = with pkgs; [
        loupe
        papers
        yaru-theme
        bibata-cursors
        adw-gtk3
      ];

      dconf.settings."org/gnome/desktop/interface".icon-theme = "Yaru-purple-dark";
      home.activation.kdeIconTheme = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
        run ${pkgs.kdePackages.kconfig}/bin/kwriteconfig6 --file kdeglobals --group Icons --key Theme Yaru-purple-dark
      '';

      xdg.mimeApps = {
        enable = true;
        defaultApplications =
          lib.genAttrs [
            "image/png"
            "image/jpeg"
            "image/gif"
            "image/webp"
            "image/avif"
            "image/heif"
            "image/bmp"
            "image/tiff"
            "image/svg+xml"
            "image/x-icon"
          ] (_: "org.gnome.Loupe.desktop")
          // lib.genAttrs [
            "application/pdf"
            "application/epub+zip"
            "image/vnd.djvu"
          ] (_: "org.gnome.Papers.desktop")
          // {
            "inode/directory" = "nemo.desktop";
          };
      };

      xdg.dataFile =
        lib.genAttrs
          [
            "applications/systemsettings.desktop"
            "applications/kdesystemsettings.desktop"
          ]
          (_: {
            text = "[Desktop Entry]\nType=Application\nName=System Settings\nHidden=true\n";
          });

      xdg.configFile."noctalia/control-center.toml".text = ''
        [widget.control-center]
        custom_image = "${pkgs.nixos-icons}/share/icons/hicolor/128x128/apps/nix-snowflake.png"
        custom_image_colorize = true
        scale = 1.10
      '';
    };
}
