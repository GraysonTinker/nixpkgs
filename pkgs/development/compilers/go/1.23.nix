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
  version = "1.23.12";
  src = fetchurl {
    url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
    hash = "sha256-4czpN5ok6JVxSkEsfd0VfSYU2e2+g6hESbbhhAtPEiY=";
  };
  inherit buildGoModule;
  bootstrap = (buildPackages.callPackage ./1.21.nix { });
  bootstrapOnly = true;
})
