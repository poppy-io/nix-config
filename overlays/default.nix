{inputs, ...}:
{
  nixpkgs.overlays = [
    #(import ./flameshot.nix)
    inputs.niri.overlays.niri
  ];
}
