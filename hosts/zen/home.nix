_: {
  imports = [
    ../../modules/home
  ];

  home = {
    stateVersion = "24.05";
    preferXdgDirectories = true;
  };

  systemd.user.startServices = "sd-switch";

  xdg = {
    enable = true;
    userDirs = {
      enable = true;
      setSessionVariables = false;
    };
  };

  home.sessionVariables = {
    GTK_IM_MODULE = "";

    QT_IM_MODULE = "fcitx";
    XMODIFIERS = "@im=fcitx";

    # Fall back to XWayland for apps without a Wayland backend.
    QT_QPA_PLATFORM = "wayland;xcb";
    GDK_BACKEND = "wayland,x11";
  };
}
