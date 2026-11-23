{pkgs, ...}: {
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
    localNetworkGameTransfers.openFirewall = true;
    package = pkgs.steam.override {
      extraEnv = {
        GTK_IM_MODULE = "xim";
        XMODIFIERS = "@im=fcitx";
        SDL_IM_MODULE = "fcitx";
      };
    #  withPrimus = true;
    #  withJava = true;
    #  extraPkgs = pkgs: [ bumblebee glxinfo ];
    };
    gamescopeSession.enable = true;


  };
  programs.gamemode.enable = true;
}
