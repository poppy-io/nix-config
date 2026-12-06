{inputs, ...}:
{
  nixpkgs.overlays = [
    #(import ./flameshot.nix)
    (import ./libdisplay-info-compat.nix)
    inputs.niri.overlays.niri
  ];
}
