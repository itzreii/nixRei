{ config, lib, pkgs, ... }:
{
  networking = {
    hostName = "think";
    networkmanager.enable = true;
     # nameservers = [ "1.1.1.1" "1.0.0.1" ];
     # TODO: Extender la configuracion de esta cosa
  };
}
