{

  boot.tmp.cleanOnBoot = true;
  preservation = {
    enable = true;

    preserveAt."/persistent" = {
      directories = [
        "/etc/nixos"
        "/var/lib/bluetooth"
        "/var/lib/systemd/timers"
        "etc/NetworkManager/system-connections"
	"/tmp"
        {
          directory = "/var/lib/nixos";
          inInitrd = true;
        }
      ];

      files = [
        {
          file = "/etc/machine-id";
          inInitrd = true;
        }
      ];

      # Preserve user files
      users.mridula= {
        directories = [
          ".ssh"
          ".mozilla"
	  "Documents"
        ];
      
        files = [
         ".local/state/wireplumber"
        ];
      };

    };
  };
}

