{
  pkgs,
  lib,
  ...
}:

{
  wayland.windowManager.sway.config = {
    keybindings = lib.mkOptionDefault {
      "Super_L" = "nop";
      "Super_R" = "nop";

      "Mod4+Return" = "exec ghostty";
      "Mod4+l" = "exec librewolf";

      # Volume
      "Mod4+x" = "exec ${pkgs.wireplumber}/bin/wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+";
      "Mod4+z" = "exec ${pkgs.wireplumber}/bin/wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-";
      "Mod4+c" = "exec ${pkgs.wireplumber}/bin/wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
      "XF86AudioRaiseVolume" =
        "exec ${pkgs.wireplumber}/bin/wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+";
      "XF86AudioLowerVolume" = "exec ${pkgs.wireplumber}/bin/wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-";
      "XF86AudioMute" = "exec ${pkgs.wireplumber}/bin/wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
      "XF86AudioMicMute" = "exec ${pkgs.wireplumber}/bin/wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle";

      # Media Controls
      "Mod4+backslash" = "exec ${pkgs.playerctl}/bin/playerctl previous";
      "Mod4+a" = "exec ${pkgs.playerctl}/bin/playerctl next";

      # Zoom
      "Mod4+o" = "exec wooz --invert-scroll";

      # Turn focused tab into floating bottom half window.
      "Mod4+Shift+Down" = "floating enable, resize set 100 ppt 50 ppt, move position 0 ppt 50 ppt";

      # Override default floating toggle to also set a standard floating size.
      "Mod4+Shift+space" = lib.mkForce "floating toggle, resize set 1100 px 700 px, move position center";

      # Clipboard history
      "Mod4+v" =
        "exec ${pkgs.bash}/bin/bash -lc '${pkgs.cliphist}/bin/cliphist list | ${pkgs.fuzzel}/bin/fuzzel --dmenu --with-nth 2 --prompt \"Clipboard: \" | ${pkgs.cliphist}/bin/cliphist decode | ${pkgs.wl-clipboard}/bin/wl-copy'";
      "Mod4+Shift+BackSpace" = "exec ${pkgs.cliphist}/bin/cliphist wipe";

      # Screenshots
      "Print" =
        "exec selection=$(slurp) && grim -g \"$selection\" - | tee ~/Pictures/Screenshots/$(date +%Y-%m-%d_%H-%M-%S).png | wl-copy";
    };
  };
}
