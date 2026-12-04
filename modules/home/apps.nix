{
  inputs,
  pkgs,
  ...
}: {
  programs.obs-studio = {
    enable = true;

    plugins = [
      pkgs.obs-studio-plugins.obs-pipewire-audio-capture
      pkgs.obs-studio-plugins.obs-vaapi
    ];
  };

  programs.anki = {
    enable = true;
    language = "en_US";
  };

  home.packages = [
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    pkgs.google-chrome
    pkgs.firefox

    # Temporary: remove once nixos-unstable has the fix for nixpkgs #587050
    (pkgs.discord-canary.override {
      unwrappedDiscord = pkgs.discord-canary.unwrappedDiscord.overrideAttrs (old: {
        postInstall =
          (old.postInstall or "")
          + ''
            sed -i "1s|{|{\"disableUpdater\": true, \"localModulesRoot\": \"$out/opt/DiscordCanary/modules\",|" \
              $out/opt/DiscordCanary/resources/build_info.json
          '';
      });
    })
    pkgs.element-desktop
    pkgs.zoom-us
    pkgs.slack

    pkgs.spotify
    pkgs.obsidian
    pkgs.thunar
    pkgs.thunderbird
    pkgs.easyeffects
    pkgs.vlc
    pkgs.foot

    pkgs.lunar-client
    pkgs.osu-lazer
  ];
}
