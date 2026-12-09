#
#  Specific system configuration settings for server
#


{ pkgs, config, lib, unstable, inputs, vars, host, ... }:

{
  imports =
    [
      # Include the results of the hardware scan.
      ../configuration-server.nix
      ../../modules/desktops/virtualisation/docker.nix
    ]
  ;
  server.enable = true;
  boot.loader.grub.enable = true;
  boot.loader.grub.devices = [ "/dev/sda" ];
}






