{ inputs, config, ... }:

{
  imports = [
    inputs.noctalia-greeter.nixosModules.default
    inputs.niri.nixosModules.niri
  ];

  nix.settings = {
    extra-substituters = [ "https://noctalia.cachix.org" ];

    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
  };
  
  programs = {
    noctalia-greeter = {
      enable = true;
      greeter-args = "--session niri";

      settings = {
        keyboard = {
          layout = "gb";
        };
        output = {
          name = "DP-1";
        };
      };
    };

    niri.enable = true;
  };

  # ensure user-level .desktop files visible to greeter
  environment.profiles = [
    "${config.services.displayManager.sessionData.desktops}"
  ];

  # ensure all required services:
  networking.networkmanager.enable = true;
  hardware.bluetooth.enable = true;
  services.tuned.enable = true;
  services.upower.enable = true;

  # noctalia installed with homemanager
}
