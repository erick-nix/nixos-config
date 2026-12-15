{ config, pkgs, ... }:

let
  nasFile = ../../secrets/hosts/common/nas.yaml;
in

{
  sops.secrets."nas/smb-secrets".sopsFile = nasFile;

  environment.systemPackages = [ pkgs.cifs-utils ];

  fileSystems."/mnt/nas" = {
    device = "//Seagate-D2.local/seaketu/";
    fsType = "cifs";
    options = [
      "noauto"
      "x-systemd.automount"
      "x-systemd.idle-timeout=60"
      "x-systemd.mount-timeout=10s"
      "nofail"
      "_netdev"
      "soft"
      "echo_interval=10"
      "x-gvfs-hide"

      "credentials=${config.sops.secrets."nas/smb-secrets".path}"
      "uid=1000"
      "gid=100"
      "file_mode=0660"
      "dir_mode=0770"
      "noperm"
    ];
  };

  systemd.automounts = [
    {
      where = "/mnt/nas";
      wantedBy = [ "multi-user.target" ];
      automountConfig.TimeoutIdleSec = "600";
    }
  ];
}
