{ 
  ... 
}:
{
  networking = {
    networkmanager = { 
      enable = true;
      dns = "systemd-resolved";
    };

    nameservers = [
      "1.1.1.1"
      "8.8.8.8"
    ];

    firewall.enable = true;
  };

  services.resolved.enable = true;
  systemd.services.NetworkManager-wait-online.enable = false;

  services.avahi = {
    enable = true;
    nssmdns4 = true;
  };
}