{pkgs, ...}: {
  programs.helix = {
    enable = true;
    defaultEditor = true;
  };

  home = {
    packages = [
      pkgs.markdown-oxide
    ];

    file.".config/helix" = {
      source = ./.;
      recursive = true;
    };
  };
}
