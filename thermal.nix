{ config, lib, pkgs, ... }:
{

  services.thermald.enable = true;

  services.thinkfan = {
    enable = true;
    sensors = [
      {
        type = "tpacpi";
        query = "/proc/acpi/ibm/thermal";
      }
    ];
    fans = [
      {
        type = "tpacpi";
        query = "/proc/acpi/ibm/fan";
      }
    ];
    levels = [
      [
       0 
       0
       42
      ]
      [
       2
       38
       52
      ]
      [
       4
       47
       62
      ]
      [
       5
       57
       72
      ]
      [
       7
       67
       255
      ]
    ];
  };

  boot.kernelModules = [ "thinkpad_acpi" ];
  boot.extraModprobeConfig = ''
    options thinkpad_acpi fan_control=1
  '';
}
