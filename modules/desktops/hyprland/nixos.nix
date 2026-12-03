{
  flake.modules.nixos.hyprland =
    { pkgs, ... }:

    {
      programs.hyprland = {
        enable = true;
        package = pkgs.unstable.hyprland;
        portalPackage = pkgs.unstable.xdg-desktop-portal-hyprland;
      };

      services.upower.enable = true;
      services.power-profiles-daemon.enable = true;

      programs.dconf.enable = true;
      services.udisks2.enable = true;
      services.gvfs.enable = true;

      qt = {
        enable = true;
        platformTheme = "kde";
        style = "breeze";
      };

      services.displayManager.noctalia-greeter = {
        enable = true;
        passwordlessSyncUsers = [ "help" ];
        settings = {
          cursor.size = 24;
          keyboard.layout = "br";
          appearance.hide_logo = true;
          #appearance.scheme = "Tokyo-Night";
        };
        cursorTheme = {
          package = pkgs.bibata-cursors;
          name = "Bibata-Modern-Classic";
        };
      };
    };
}
