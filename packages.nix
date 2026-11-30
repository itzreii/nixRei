{ config, lib, pkgs, ... }:
{
  nixpkgs.config.allowUnfree = true;
  environment.systemPackages = with pkgs; [
    wget
    htop
    fastfetch
    haruna
    libreoffice-qt
    zed-editor
    python3
    nil
    nixd
    aria2
    unrar
    opencode
    gh
    kdePackages.ksshaskpass
  ];

  services.xserver.excludePackages = [ pkgs.xterm ];

  programs = {
    git.enable = true;
    # firefox.enable = true;
    kde-pim.enable = false;
    direnv.enable = true;
    direnv.nix-direnv = true;
  };

  services.flatpak.enable = true;

  fonts.packages = with pkgs; [
    nerd-fonts.ubuntu-mono
    nerd-fonts._0xproto
    nerd-fonts.googlesanscode
    nerd-fonts.jetbrains-mono
    noto-fonts-cjk-sans
  ];
}
