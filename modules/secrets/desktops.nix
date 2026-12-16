#
#  Secrets for hosts with gui
#
{ sops-nix, host, lib, vars, config, ... }:
{

  config = lib.mkIf
    (
      !config.server.enable
    )
    {
      #destops
      sops.secrets."vpsfreectl/haveapi-client" = { owner = vars.user; sopsFile = ./../../secrets/desktops.yaml; };
    };
}
