{ pkgs, ... }:

{
  hardware = {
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
  };

  services = {
    avahi = {
      enable = true;
      nssmdns4 = false;
      settings.publish = {
        publish-addresses = true;
        disable-publishing = false;
      };
      openFirewall = true;
    };

    printing = {
      enable = true;
      drivers = with pkgs; [
        cups-brother-dcp1610wlpr
        cups-filters
      ];
    };
  };
}
