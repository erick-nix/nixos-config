# Core system settings: bootloader, kernel, locale, user, nix options

{
  config,
  ...
}:

{
  powerManagement.cpuFreqGovernor = "performance";

  # Swap
  swapDevices = [
    { device = "/swap/swapfile"; }
  ];

  services.xserver.videoDrivers = [ "nvidia" ];
  hardware = {
    nvidia = {
      open = true;
      modesetting.enable = true;
      powerManagement.enable = false;
    };

    # Used for scanning with the printer
    sane = {
      enable = true;
      brscan4 = {
        enable = true;
        netDevices = {
          home = {
            model = "DCP-1610NW";
            ip = "192.168.1.5";
          };
        };
      };
    };

    graphics = {
      enable = true;
      enable32Bit = true;
    };
  };

  nix.settings = {
    # CUDA
    substituters = [ "https://cache.nixos-cuda.org" ];
    trusted-public-keys = [ "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M=" ];
  };

  boot = {
    loader.grub.device = "nodev";

    # Enable sensors
    kernelModules = [
      "coretemp"
      "k10temp"
      "nct6775"
      "v4l2loopback"
    ];

    # Supported filesystems
    supportedFilesystems = [ "btrfs" ];

    extraModulePackages = with config.boot.kernelPackages; [
      v4l2loopback
    ];

    extraModprobeConfig = ''
      options v4l2loopback devices=1 video_nr=1 card_label="OBS Cam" exclusive_caps=1
    '';
  };

  system = {
    autoUpgrade = {
      enable = true;
      dates = "weekly";
      operation = "boot";

      flake = "/etc/nixos";
      flags = [
        "--recreate-lock-file"
        "--commit-lock-file"
      ];
    };

    # DO NOT change this after install — keeps compatibility with old data
    stateVersion = "25.05";
  };
}
