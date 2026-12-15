{ ... }:

{
  imports = [
    ./ingress.nix
    ./apps.nix
    ./glance.nix
    ./vaultwarden.nix
    ./jellyfin.nix
    ./romm.nix
    ./invidious.nix
    ./cameras.nix
    # ./minecraft-server.nix
  ];
}
