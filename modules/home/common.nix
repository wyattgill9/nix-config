{
  inputs,
  pkgs,
  ...
}: let
  inherit (pkgs.stdenv.hostPlatform) system;
  hypr = inputs.hyprnix.packages.${system};
in {
  # Sets XCURSOR_THEME/XCURSOR_SIZE for the session, which Hyprland inherits.
  home.pointerCursor = {
    enable = true;
    name = "Adwaita";
    package = pkgs.adwaita-icon-theme;
    size = 24;
  };

  services.dunst.enable = true;

  # These run as user services under hyprland-session.target, not exec-once.
  services.hyprpaper = {
    enable = true;
    package = hypr.hyprpaper;
    settings.wallpaper = [
      {
        monitor = "";
        path = "${../../wallpapers/nix-snowflake.png}";
      }
    ];
  };

  services.hyprpolkitagent = {
    enable = true;
    package = hypr.hyprpolkitagent;
  };

  services.hyprlauncher = {
    enable = true;
    package = hypr.hyprlauncher;
  };

  home.packages = [
    hypr.hyprpwcenter
    inputs.hyprscreenshot.packages.${system}.hyprscreenshot
    pkgs.libnotify
    pkgs.networkmanagerapplet
    pkgs.wl-clipboard
  ];
}
