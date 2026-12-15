{ ... }:

{
  imports = [
    ./filesystems.nix
    ./networking.nix
    ./programs.nix
    ./services.nix
    ./system.nix
    # ./vfio.nix
  ];
}
