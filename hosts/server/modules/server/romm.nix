{
  domain,
  ...
}:

{
  services = {
    caddy = {
      virtualHosts = {
        "romm.${domain}".extraConfig = ''
          reverse_proxy 127.0.0.1:8036
        '';
      };
    };

    romm = {
      enable = true;
      nginx.virtualHost = "romm.${domain}";
    };

    nginx.virtualHosts."romm.${domain}".listen = [
      {
        addr = "0.0.0.0";
        port = 8036;
      }
    ];
  };
}
