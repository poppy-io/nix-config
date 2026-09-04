{config, ...}: {
  services.greetd = {
    enable = true;
    settings = {
      default_session.command = let
        hmSessions = "${config.services.displayManager.sessionData.desktops}/share";
      in 
        "env XDG_DATA_DIRS=${hmSessions}:$XDG_DATA_DIRS noctalia-greeter-session";
    };
  };
}
