{
  buildGoModule,
  callPackage,
  buildPackages,
  fetchurl,
  gccgo,
}:

let
  mkGoDerivation = callPackage ./generic.nix { };
in
mkGoDerivation (finalAttrs: {
  version = "1.21.13";
  src = fetchurl {
    url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
    hash = "sha256-cfsxYGod5I0SnVkehxemPgxVZf+6CaJOqfiZoTIUw00=";
  };
  inherit buildGoModule;
  # While using distpack everywhere, gccgo is only option
  bootstrap = gccgo;
  bootstrapOnly = true;
})
