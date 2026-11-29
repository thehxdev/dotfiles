# https://github.com/thiagokokada/nix-alien
{ ... }:

let
  nixAlienPkgs = import (builtins.fetchTarball "https://github.com/thiagokokada/nix-alien/tarball/master") { };
in
{
  imports = [ ./modules/nix-ld.nix ];

  environment.systemPackages = [ nixAlienPkgs.nix-alien ];
}
