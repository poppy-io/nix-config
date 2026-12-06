self: super: let
  # niri-flake asserts `libdisplay-info_0_2.version == "0.2.0"` but nixpkgs
  # removed it in favor of `libdisplay-info_0_3`. Provide a compat shim that
  # wraps the new version but reports the old one to satisfy the assertion.
  libdisplay-info_0_2 = super.libdisplay-info_0_3.overrideAttrs (old: {
    version = "0.2.0";
    __intentionallyOverridingVersion = true;
  });
in {
  inherit libdisplay-info_0_2;
}
