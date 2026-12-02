{
  lib,
  pkgs,
  ...
}:
{
  environment.systemPackages = with pkgs; [
    gnome-network-displays
  ];

  # Local network service discovery
  services.avahi = {
    # Ensure mDNS discovery is active for Chromecast devices
    enable = lib.mkDefault true;
    # Allow standard apps to resolve `.local` hostnames over IPv4
    nssmdns4 = lib.mkDefault true;
  };

  # Core idea: PC starts internal HTTP server,
  # and the TV initiates an inbound connection to pull the video/audio stream.
  # Open Chromecast discovery and dynamic HTTP streaming ports
  networking.firewall = {
    allowedUDPPorts = [
      # mDNS (Multicast DNS): receives device discovery broadcasts from the TV
      5353
    ];
    allowedTCPPorts = [
      # Chromecast HTTP control: device info, receiver status, local web UI
      8008
      # Chromecast TLS control: encrypted session setup, app launch, heartbeats
      8009
    ];
    allowedTCPPortRanges = [
      {
        # Linux ephemeral (dynamic) port range
        # GNOME Network Displays binds its internal HTTP server
        # to a random high port in this range and sends that URL
        # to the TV to fetch the stream
        from = 32768;
        to = 65535;
      }
    ];

    # extraInputRules = ''
    #   # Allow Chromecast control and dynamic HTTP streaming from private LAN subnets only
    #   ip saddr { 192.168.0.0/16, 10.0.0.0/8, 172.16.0.0/12 } tcp dport { 8008, 8009, 32768-65535 } accept
    # '';
  };
}
