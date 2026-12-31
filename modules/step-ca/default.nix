# Private certificate authority for the .reef TLD, serving ACME.
{
  config,
  lib,
  ...
}:
let
  caName = "ca.reef";
  port = 8443;
  directory = "https://${caName}:${toString port}/acme/acme/directory";

  reefHosts = builtins.filter (lib.hasSuffix ".reef") (
    map (proxy: proxy.url) config.modules.nginx.proxies
  );
in
{
  imports = [
    ../nginx
    ../reef-ca # the ACME client has to trust the CA too
  ];

  config = {
    # The root key is deliberately not deployed, see secrets/step-ca/root.key.age
    age.secrets."step-ca/intermediate.key" = {
      file = ../../secrets/step-ca/intermediate.key.age;
      owner = "step-ca";
      group = "step-ca";
    };

    services.step-ca = {
      enable = true;
      address = "0.0.0.0";
      inherit port;
      settings = {
        root = "${../reef-ca/root.crt}";
        crt = "${./intermediate.crt}";
        key = config.age.secrets."step-ca/intermediate.key".path;
        dnsNames = [ caName ];
        db = {
          type = "badgerv2";
          dataSource = "/var/lib/step-ca/db";
        };
        authority.provisioners = [
          {
            type = "ACME";
            name = "acme";
            claims = {
              defaultTLSCertDuration = "2160h"; # 90 days
              maxTLSCertDuration = "2160h";
            };
          }
        ];
        tls.minVersion = 1.2;
      };
    };

    # only reachable over netbird
    networking.firewall.interfaces.reef0.allowedTCPPorts = [ port ];

    # issuing for our own vhosts shouldn't depend on netbird DNS being up
    networking.hosts."127.0.0.1" = [ caName ] ++ reefHosts;

    # addSSL instead of forceSSL, so clients without the root can keep using http
    services.nginx.virtualHosts = lib.genAttrs reefHosts (_: {
      addSSL = true;
      enableACME = lib.mkForce true;
    });

    security.acme.certs = lib.genAttrs reefHosts (_: {
      server = directory;
    });

    systemd.services = lib.listToAttrs (
      map (host: {
        name = "acme-order-renew-${host}";
        value = {
          wants = [ "step-ca.service" ];
          after = [ "step-ca.service" ];
        };
      }) reefHosts
    );
  };
}
