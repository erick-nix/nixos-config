{ pkgs, ... }:

{
  services = {
    xserver = {
      xkb = {
        layout = "br";
        variant = "abnt2";
      };
    };

    samba = {
      enable = true;
      openFirewall = true;
      settings = {
        global = {
          "workgroup" = "WORKGROUP";
          "server string" = "smbnix";
          "netbios name" = "smbnix";
          "map to guest" = "Bad User";
          "security" = "user";

          "server min protocol" = "NT1";
          "client min protocol" = "NT1";
          "ntlm auth" = "yes";
          "lanman auth" = "no";

          "hosts allow" = "192.168.1. 100.64.0.0/10 127.0.0.1 localhost";
          "hosts deny" = "0.0.0.0/0";
        };

        server = {
          "path" = "/srv/samba";
          "browseable" = "yes";
          "read only" = "no";
          "guest ok" = "yes";
          "guest only" = "yes";
          "force user" = "erick-nix";
          "create mask" = "0664";
          "directory mask" = "0775";
          "acl allow execute always" = "yes";
        };
      };
    };

    # Prevent automatic suspension
    displayManager.gdm.autoSuspend = false;

    desktopManager.gnome = {
      extraGSettingsOverridePackages = with pkgs; [
        gnome-settings-daemon
      ];

      extraGSettingsOverrides = ''
        [org.gnome.settings-daemon.plugins.power]
        sleep-inactive-ac-type='nothing'
        sleep-inactive-battery-type='nothing'
      '';
    };

    logind = {
      settings = {
        Login = {
          KillUserProcesses = true;
          KillOnlyUsers = [
            "eduardo"
            "monica"
            "erick-nix"
          ];
          IdleAction = "lock";
          IdleActionSec = "30min";
          HandleLidSwitch = "ignore";
          HandleLidSwitchDocked = "ignore";
        };
      };
    };
  };
}
