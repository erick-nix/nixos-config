{ inputs, ... }:

let
  username = "erick-nix";
  homeDir = "/home/${username}";
in

{
  flake.nixosConfigurations.desktop = inputs.nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";

    specialArgs = { inherit inputs username homeDir; };

    modules = [
      ../../common
      ../../common/modules/desktop-sway.nix
      ../../common/modules/nas.nix
      ../../common/modules/printer.nix
      ../../common/modules/calendar.nix
      ../../common/modules/ddcutil.nix
      ../../common/modules/work.nix
      ../../common/modules/themes.nix
      ../../common/modules/discord.nix
      ../../common/modules/syncthing.nix
      ./configuration.nix
    ];
  };
}
