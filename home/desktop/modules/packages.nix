{
  pkgs,
  inputs,
  ...
}:

{
  home.packages = with pkgs; [
    inputs.metrolist.packages.${pkgs.stdenv.hostPlatform.system}.default
    gimp
    inkscape
    tor-browser
    proton-vpn
    chromium
    handbrake
  ];
}
