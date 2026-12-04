{hostName, ...}: {
  networking = {
    inherit hostName;

    networkmanager = {
      enable = true;
      ensureProfiles.profiles.eno1-static = {
        connection = {
          id = "eno1-static";
          type = "ethernet";
          interface-name = "eno1";
        };
        ipv4 = {
          method = "manual";
          address1 = "192.168.86.25/24,192.168.86.1";
          dns = "192.168.86.1;1.1.1.1;8.8.8.8;";
        };
        ipv6.method = "auto";
      };
    };

    firewall.enable = true;
  };

  # Installs mosh and opens its UDP 60000-61000.
  programs.mosh.enable = true;

  services.tailscale = {
    enable = true;
    extraSetFlags = ["--accept-dns=false"];
    extraUpFlags = ["--accept-dns=false"];
  };
}
