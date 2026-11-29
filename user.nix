{ config, lib, pkgs, ... }:
{
  users.users.rei = {
    isNormalUser = true;
    description = "Rei";
    extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.
    packages = with pkgs; [
      tree
    ];
  };
}
