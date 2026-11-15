{
  buildGoModule,
  buildPackages,
  callPackage,
  fetchurl,
}:

let
  mkGoDerivation = callPackage ./generic.nix { };
in
mkGoDerivation (finalAttrs: {
  version = "1.25.14";
  src = fetchurl {
    url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
    hash = "sha256-noP0T1/ClzeIYbThbMaqEUvordeZP7POssUSOAqk1YI=";
  };
  inherit buildGoModule;
  bootstrap = (buildPackages.callPackage ./1.23.nix { });
  bootstrapOnly = true;
})
