{
  networking.hostName = "phuckpad";
  networking.wireless.iwd = {
    enable = true;
    settings = {
      General = {
        AddressRandomization = "network";
      };
    };
  };

  networking.networkmanager = {
    enable = true;
    wifi.backend = "iwd";
  };

  networking.nftables.enable = true;
}
