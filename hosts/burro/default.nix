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

  dconf.enable = lib.mkForce false;


  # Disable physical Wi-Fi management
  networking.wireless.enable = lib.mkForce false;

  # Disable WPA Supplicant
  systemd.services.wpa_supplicant.enable = lib.mkForce false;

  home-manager.users.${vars.user}.dconf.enable = lib.mkForce false;
}