{
  flake.modules.homeManager.cybersec = { pkgs, ... }: {
    dotfiles.packages = with pkgs; [
      genymotion
      android-tools
      apktool
      dex2jar
      frida-tools
    ];
  };
}
