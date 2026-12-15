# System services: graphical interface, printing, sound, networking, Docker, Snapper, etc.

{
  pkgs,
  ...
}:

{
  services = {
    openssh = {
      enable = true;

      settings = {
        PasswordAuthentication = false;
        KbdInteractiveAuthentication = false;
        PubkeyAuthentication = true;
        PermitRootLogin = "no";
      };
    };

    fwupd.enable = true;

    flatpak = {
      enable = true;
    };

    printing = {
      enable = true;
      drivers = with pkgs; [
        cups-brother-dcp1610wlpr
        cups-filters
      ];
    };

    pipewire = {
      enable = true;
      pulse.enable = true;
      alsa.enable = true;
    };

    avahi = {
      enable = true;
      nssmdns4 = false;
      settings.publish = {
        publish-addresses = true;
        disable-publishing = false;
      };
      openFirewall = true;
    };

    # Used systemd-resolved to avoid DNS conflicts, especially with VPNs
    resolved = {
      enable = true;
      settings.Resolve.DNSSEC = "false";
    };
  };
}
