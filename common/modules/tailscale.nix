{
  hostname,
  lib,
  ...
}:

let
  isServer = hostname == "server";
in

{
  services.tailscale = {
    enable = true;
    openFirewall = true;

    useRoutingFeatures = if isServer then "both" else "client";

    extraSetFlags =
      (
        if isServer then
          [
            "--advertise-routes=192.168.1.0/24"
            "--advertise-exit-node"
          ]
        else
          [ ]
      )
      ++ [
        "--accept-routes"
      ];

    extraUpFlags = lib.optionals (!isServer) [
      "--exit-node=server"
      "--exit-node-allow-lan-access"
    ];
  };

  systemd.services.tailscaled.serviceConfig.TimeoutStopSec = "2s";
}
