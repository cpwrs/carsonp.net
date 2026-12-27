{pkgs, ...}: let
  domain = "hs.carsonp.net";
  address = "[::1]";
  port = 8004;
in {
  services.headscale = {
    enable = true;
    inherit port;
    inherit address;

    settings = {
      server_url = "https://${domain}";
      dns = {
        magic_dns = true;
        base_domain = "tailnet.carsonp.net";
        override_local_dns = false;
      };
    };
  };

  environment.systemPackages = [pkgs.headscale];

  services.nginx.virtualHosts.${domain} = {
    useACMEHost = "carsonp.net";
    forceSSL = true;
    locations."/" = {
      proxyPass = "http://${address}:${toString port}";
      proxyWebsockets = true;
      recommendedProxySettings = true;
    };
  };
}
