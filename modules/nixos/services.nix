{
  inputs,
  pkgs,
  ...
}: let
  hypr = inputs.hyprnix.packages.${pkgs.stdenv.hostPlatform.system};
in {
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  services = {
    printing.enable = true;

    blueman.enable = true;

    flatpak.enable = true;

    displayManager.ly.enable = true;

    # graphical-desktop turns this on by default; it drags in ~700 MB of
    # mbrola voices and nothing here (no orca) uses TTS.
    speechd.enable = false;

    # Secret Service for libsecret apps (Element, Slack, Chrome). The module wires
    # pam.services.login, which ly substacks, so it unlocks with the login password.
    gnome.gnome-keyring.enable = true;

    keyd = {
      enable = true;
      keyboards.default = {
        ids = ["*"];
        settings.main.capslock = "esc";
      };
    };
  };

  programs = {
    appimage = {
      enable = true;
      binfmt = true;
    };

    fish.enable = true;

    hyprland = {
      enable = true;
      package = hypr.hyprland;
      portalPackage = hypr.xdg-desktop-portal-hyprland;
    };

    nix-ld.enable = true;
  };

  # TZDIR reaches graphical sessions here; the tzdata module only
  # sets it via environment.variables, which Hyprland/Steam never source.
  environment.sessionVariables.TZDIR = "/etc/zoneinfo";
}
