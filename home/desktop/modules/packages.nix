{
  pkgs,
  ...
}:

{
  home.packages = with pkgs; [
    gimp
    inkscape
    tor-browser
    proton-vpn
    chromium
    handbrake
    pear-desktop
  ];
}
