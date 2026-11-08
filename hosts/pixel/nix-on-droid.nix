{ config, lib, pkgs, ... }:

{
  # Simply install just the packages
  environment.packages = with pkgs; [
    # User-facing stuff that you really really want to have
    micro # or some other editor, e.g. nano or neovim

    # Some common stuff that people expect to have
    #procps
    #killall
    #diffutils
    #findutils
    #utillinux
    #tzdata
    #hostname
    #man
    #gnugrep
    #gnupg
    #gnused
    #gnutar
    #bzip2
    #gzip
    #xz
    #zip
    #unzip
  ];

  # Backup etc files instead of failing to activate generation if a file already exists in /etc
  environment.etcBackupExtension = ".bak";

  # Read the changelog before changing this value
  system.stateVersion = "24.05";

  # Set up nix for flakes
  nix.extraOptions = ''
    experimental-features = nix-command flakes
  '';

  # stylix = {
    # enable = true;
  # };

  # Set your time zone
  time.timeZone = "Europe/Moscow";

  # home-manager.useGlobalPkgs = true;
  home-manager.config = {
    # home.username = "mono";
    # home.homeDirectory = "/data/data/com.termux.nix/files/home";
    home.stateVersion = "24.11";
    # home.sessionPath = [ "$HOME/config/scripts" ];

    imports = [
      # ../../modules/home/mono.nix
      ../../modules/home/cli.nix
      # ../../modules/home/nix-tools.nix
      ../../modules/home/fish.nix
      ../../modules/home/micro.nix
      # ../../modules/home/stylix.nix
    ];
  };
}
