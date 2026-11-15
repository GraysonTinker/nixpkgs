{
  stdenv,
  buildGo126Module,
  callPackage,
  fetchurl,
  buildPackages,
}:

let
  mkGoDerivation = callPackage ./generic.nix { };

  # gccgo needs implementations per-OS but otherwise supports all arches GCC does
  sourceBootstrapSupported = stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isBSD;
in
mkGoDerivation (finalAttrs: {
  version = "1.26.11";
  src = fetchurl {
    url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
    hash = "sha256-1EEBsP8n7SpMda1GwXucdDWSCeLrLKfJ32y0/baOGWk=";
  };
  patches = [
    # This patch is never used in tree, and very rarely out-of-tree. The one exception is in
    # gomod2nix. ref. https://github.com/NixOS/nixpkgs/pull/109127 (patchfile in PR has more context)
    ./go_no_vendor_checks-1.26.patch
  ];
  buildGoModule = buildGo126Module;
  bootstrap = buildPackages.callPackage (if sourceBootstrapSupported then ./1.25.nix else ./bootstrap124.nix) { };
})
