{
  inputs,
  pkgs,
  ...
}: {
  # Sets XCURSOR_THEME/XCURSOR_SIZE for the session, which Hyprland inherits.
  home.pointerCursor = {
    enable = true;
    name = "Adwaita";
    package = pkgs.adwaita-icon-theme;
    size = 24;
  };

  services.dunst.enable = true;

  home.packages = [
    inputs.awww.packages.${pkgs.stdenv.hostPlatform.system}.awww
    pkgs.libnotify
    pkgs.lxqt.lxqt-policykit
    pkgs.networkmanagerapplet
    pkgs.pavucontrol
    pkgs.wl-clipboard
  ];
}
