{
  config,
  username,
  ...
}: {
  # nh owns GC (`nh clean all`: every profile plus stale direnv/result roots).
  programs.nh = {
    enable = true;
    flake = "${config.users.users.${username}.home}/nx";
    clean = {
      enable = true;
      extraArgs = "--keep-since 30d --keep 3";
    };
  };

  nix = {
    channel.enable = false;
    nixPath = [];
    # Dedupe in a weekly pass instead of hashing on every store write.
    optimise.automatic = true;

    settings = {
      use-xdg-base-directories = true;
      warn-dirty = false;
      http-connections = 50;
      log-lines = 50;
      fallback = true;
      flake-registry = "";

      # cache.nixos.org and its key are NixOS defaults.
      substituters = [
        "https://cache.numtide.com"
        "https://hyprland.cachix.org"
      ];
      trusted-public-keys = [
        "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g="
        "hyprland.cachix.org-1:a7pgxzMc7ab0ec7j5I5AhQbQoeL3Tcgwvw3e7CPlYPM="
      ];

      trusted-users = ["@wheel"];

      experimental-features = [
        "nix-command"
        "flakes"
        "dynamic-derivations"
        "ca-derivations"
      ];
    };
  };
}
