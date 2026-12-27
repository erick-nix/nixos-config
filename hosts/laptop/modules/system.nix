# Core system settings: bootloader, kernel, locale, user, nix options

{ pkgs, ... }:

{
  hardware = {
    # Disable Bluetooth at boot
    bluetooth = {
      powerOnBoot = false;
    };
  };

  boot = {
    loader.grub = {
      device = "nodev";
      gfxmodeEfi = "1024x768";
      gfxmodeBios = "1024x768";
    };

    # Enable sensors
    kernelModules = [
      "coretemp"
      "k10temp"
    ];

    # Supported filesystems
    supportedFilesystems = [ "btrfs" ];
  };

  console = {
    font = "ter-v22n";
    packages = with pkgs; [
      terminus_font
    ];
  };

  swapDevices = [
    { device = "/swap/swapfile"; }
  ];

  system = {
    # DO NOT change this after install — keeps compatibility with old data
    stateVersion = "26.05";
  };
}
