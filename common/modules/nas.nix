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
    options =
      let
        automount_opts = "x-systemd.automount,x-systemd.idle-timeout=60,x-systemd.device-timeout=5s,x-systemd.mount-timeout=5s,x-gvfs-show,user,users";
      in
      [
        "${automount_opts},credentials=${
          config.sops.secrets."nas/smb-secrets".path
        },uid=1000,gid=100,file_mode=0660,dir_mode=0770"
        "nofail"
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
