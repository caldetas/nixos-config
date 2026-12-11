#
#  Services
#
#  flake.nix
#   ├─ ./hosts
#   │   └─ configuration.nix
#   └─ ./modules
#       └─ ./services
#           └─ default.nix *
#               └─ ...
#

[
  ./vaultwarden.nix
  ./gnupg.nix
  ./gradient-deploy.nix
  ./immich.nix
  ./mailcow.nix
  ./nginx.nix
  ./nix.nix
  ./seafile.nix
  ./server.nix
  ./sops.nix
  ./vpsfreectl.nix
]

