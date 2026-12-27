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

    pipewire = {
      enable = true;
      pulse.enable = true;
      alsa.enable = true;
    };

    # Used systemd-resolved to avoid DNS conflicts, especially with VPNs
    resolved = {
      enable = true;
      settings.Resolve.DNSSEC = "false";
    };
  };
}
