{config, ...}: let
  usrmodules = ./. + "../../../../modules/user";
in {
  home.username = "puppy";
  home.homeDirectory = "/home/puppy";

  nixpkgs.config.allowUnfree = true;

  imports = map (x: "${usrmodules}" + x) [
    "/shell"
    "/wm"
    "/editor"
    "/browser"
    "/terminal"
    "/music"
    "/images"
    "/i18n"

    "/numlock.nix"
    "/git.nix"
    "/stylix.nix"
    "/yazi.nix"
    "/discord.nix"
    "/bsky.nix"
    "/nautilus.nix"
    "/protonplus.nix"
  ];

  programs = {
    home-manager.enable = true;
  };

  home = {
    sessionVariables = {
      GNUPGHOME = "${config.xdg.dataHome}/gnupg";
      XDG_CONFIG_HOME = config.xdg.configHome;
      XDG_CACHE_HOME = config.xdg.cacheHome;
      XDG_DATA_HOME = config.xdg.dataHome;
      XDG_STATE_HOME = config.xdg.stateHome;
      LD_LIBRARY_PATH = "/run/opengl-driver/lib:/run/opengl-driver-32/lib"; # should be done automatically but make explicit just in case
    };
  };

  xdg.mimeApps.enable = true;

  systemd.user.startServices = true;
}
