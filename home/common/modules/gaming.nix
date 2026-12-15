{
  pkgs,
  lib,
  hostname,
  pkgsUnstable,
  ...
}:

lib.mkIf (hostname == "laptop" || hostname == "desktop") {
  programs = {
    mangohud = {
      enable = true;
    };

    lutris = {
      enable = true;
      extraPackages = with pkgs; [
        mangohud
        winetricks
        gamescope
        gamemode
        umu-launcher
      ];
    };
  };

  home.packages = with pkgs; [
    pkgsUnstable.sgdboop
    vkbasalt
    lgogdownloader
    innoextract
    # Simple tool for input event debugging
    evtest

    (prismlauncher.override {
      additionalPrograms = [ ffmpeg ];
      jdks = [
        zulu
        zulu25
      ];
    })

    (pkgsUnstable.heroic.override {
      extraPkgs =
        pkgs': with pkgs'; [
          gamescope
          gamemode
          mangohud
        ];
    })
  ];
}
