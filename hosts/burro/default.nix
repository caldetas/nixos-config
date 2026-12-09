#
# NixOS WSL configuration for burro
#

{ pkgs, config, lib, unstable, inputs, vars, host, ... }:

{
  imports = [
    ../configuration-server.nix
    ../../modules/desktops/virtualisation/docker.nix
  ];

  # WSL configuration
  wsl.enable = true;
  wsl.defaultUser = vars.user;

  # Hostname
  networking.hostName = "burro";

  # Existing server configuration
  server.enable = true;
}