{ pkgs, ... }:

{
  home.packages = with pkgs; [
    kdiskmark
    qdiskinfo
    simple-scan
    video-downloader
    pwvucontrol
    switcheroo
    audacity
    onlyoffice-desktopeditors
    papers
    refine
    upscayl
    resources
    vlc
    handbrake
    cascadia-code
    adwaita-fonts
    nerd-fonts.arimo

    # Nix
    nh
    nix-output-monitor

    # Terminal
    s-tui
    ncdu
    vim
    fastfetch
    tree
    btop
    bluetui
    nmap
    imv
    openssl
    usbutils
    exiftool
    smartmontools
    e2fsprogs
    strace

    ## Extractors
    unzip
    unrar-free
    p7zip

    ## Downloaders
    yt-dlp
    aria2
    wget
  ];
}
