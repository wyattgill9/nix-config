{pkgs, ...}: let
  # ponytail: dev-only credentials in the store, same reasoning as rpc_secret below.
  keyId = "GK6b04830ca7b6f5f88a28617d";
  secret = "a0d4da74cc2578c4270e30ce73066ec09131d5fa3a457d5ca99ce3870f31e87e";
  bucket = "walgit-test";
in {
  # Single-node S3 on loopback for testing walgit2 (tests/e2e.sh phase 2:
  # WALGIT_TEST_S3_ENDPOINT=http://127.0.0.1:3900).
  services.garage = {
    enable = true;
    package = pkgs.garage_2;
    settings = {
      replication_factor = 1;
      rpc_bind_addr = "127.0.0.1:3901";
      # ponytail: secret is in the store and /etc; fine while RPC is loopback-only
      # on a single-user box. Move to rpc_secret_file if this ever listens elsewhere.
      rpc_secret = "fb3a3eadf7ea2a0e92a7d2383bd9482fcbdc4895853a2ee3750d76f87083fddd";
      s3_api = {
        api_bind_addr = "127.0.0.1:3900";
        s3_region = "us-east-1"; # walgit's default region
      };
    };
  };

  # Idempotent: layout, key and bucket for walgit. In the walgit shell:
  #   AWS_ACCESS_KEY_ID=<keyId> AWS_SECRET_ACCESS_KEY=<secret>
  systemd.services.garage-bootstrap = {
    after = ["garage.service"];
    requires = ["garage.service"];
    wantedBy = ["multi-user.target"];
    path = [pkgs.garage_2 pkgs.jq];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
    };
    script = ''
      until garage status >/dev/null 2>&1; do sleep 1; done
      if [ "$(garage json-api GetClusterLayout | jq .version)" = 0 ]; then
        garage layout assign -z dc1 -c 10G "$(garage node id -q | cut -d@ -f1)"
        garage layout apply --version 1
      fi
      garage key info ${keyId} >/dev/null 2>&1 || garage key import --yes -n walgit-dev ${keyId} ${secret}
      garage bucket info ${bucket} >/dev/null 2>&1 || garage bucket create ${bucket}
      garage bucket allow --read --write --owner ${bucket} --key ${keyId}
    '';
  };
}
