#
#  These are the different profiles that can be used when building NixOS.
#
#  flake.nix
#   └─ ./hosts
#       ├─ default.nix *
#       ├─ configuration.nix
#       └─ ./<host>.nix
#           └─ default.nix
#

{ lib, inputs, nixpkgs, nixpkgs-stable, nixpkgs-unstable, home-manager, vars, gradient, ... }:

let
  system = "x86_64-linux";

  pkgs = import nixpkgs {
    inherit system;
    config.allowUnfree = true;
  };

  unstable = import nixpkgs-unstable {
    inherit system;
    config.allowUnfree = true;
  };
  stable = import nixpkgs-stable {
    inherit system;
    config.allowUnfree = true;
  };

  makeHost = name: folder: monitors: extraModules:
    lib.nixosSystem {
      inherit system;
      specialArgs = {
        inherit inputs system unstable stable vars gradient;
        host = {
          hostName = name;
        };
      };
      modules = [
        ./${folder}
        ./configuration.nix
        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.users.${vars.user}.imports = [ ];
        }
      ] ++ extraModules;
    };

in
{
  #  vm = makeHost "vm" "vm"
  #    {
  #      main = "Virtual-1";
  #      second = "";
  #      third = "";
  #    } [ ];

  nixcz-ci = makeHost "nixcz-ci" "nixcz-ci"
    { } [ ];


  libelula = makeHost "libelula" "libelula"
    { } [ ];

  onsite-gnome = makeHost "onsite-gnome" "onsite-gnome"
    { } [ ];


  nixcz = makeHost "nixcz" "nixcz"
    { } [ ];

  pad = makeHost "pad" "pad"
    { } [ ];
}
