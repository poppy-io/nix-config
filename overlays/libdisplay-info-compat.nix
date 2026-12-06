self: super: let
  # niri-flake requires libdisplay-info 0.2.x while nixpkgs now ships 0.3.
  # Override the Nix version attribute AND patch the .pc file on disk so that
  # both the assertion check AND pkg-config (used by the Rust build) see
  # version 0.2.0. Without the sed, meson generates a .pc declaring 0.3.0 from
  # the actual source, and cargo's libdisplay-info-sys rejects it.
  libdisplay-info_0_2 = super.libdisplay-info.overrideAttrs (old: {
    version = "0.2.0";
    __intentionallyOverridingVersion = true;
    postInstall = (old.postInstall or "") + ''
      sed -i "$out/lib/pkgconfig/libdisplay-info.pc" \
        -e 's/^Version:.*/Version: 0.2.0/'
    '';
  });
in {
  inherit libdisplay-info_0_2;
}
