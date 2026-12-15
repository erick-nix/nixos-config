{
  lib,
  pkgs,
  username,
  hostname,
  ...
}:

let
  swayConfig = pkgs.writeText "greetd-sway-config" ''
    # `-l` activates layer-shell mode. Notice that `swaymsg exit` will run after gtkgreet.
    exec "${pkgs.gtkgreet}/bin/gtkgreet -l -s ${pkgs.gnome-themes-extra}/share/themes/Adwaita-dark/gtk-3.0/gtk.css; swaymsg exit"
    bindsym Mod4+shift+e exec swaynag \
      -t warning \
      -m 'What do you want to do?' \
      -b 'Poweroff' 'systemctl poweroff' \
      -b 'Reboot' 'systemctl reboot'
  '';
in

{
  environment.sessionVariables = {
    GTK_IM_MODULE = "simple";
  };

  services = {
    greetd = {
      enable = true;
      settings = {
        default_session = {
          command = "${pkgs.sway}/bin/sway --config ${swayConfig}";
        };
      };
    };

    # Low battery notifications (used for poweralertd)
    upower = {
      enable = true;
      percentageLow = 20;
    };

    # Mount, trash, and other functionalities
    gvfs.enable = true;

    # Backend for mounting disks from file managers
    udisks2.enable = true;

    # Thumbnail support for images
    tumbler.enable = true;

    # Enables Gnome Keyring to store secrets for applications.
    gnome.gnome-keyring.enable = true;

    # Suspend on laptop lid close
    logind.settings.Login = lib.mkIf (hostname == "laptop") {
      HandleLidSwitch = "suspend";
      HandleLidSwitchExternalPower = "suspend";
    };
  };

  environment.etc."greetd/environments".text = ''
    sway
    bash
    zsh
  '';

  xdg.portal = {
    enable = true;
    config.common.default = "gtk";
    wlr.enable = true;

    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  };

  systemd.user.services.xdg-desktop-portal-wlr = {
    path = [
      pkgs.fuzzel
    ];
  };

  # Import sway module from home-manager
  home-manager.users.${username}.imports = [
    (
      { ... }:
      {
        _module.args.hostname = hostname;
        imports = [ ../../home/common/modules/sway ];
      }
    )
  ];
}
