{
  inputs,
  pkgs,
  ...
}: {
  # Easy Anti-Cheat v2: CachyOS-signed kernel + systemd-boot. System-wide, not a specialisation:
  # with Secure Boot on, the signed systemd-boot can't load an unsigned nixpkgs kernel.
  # Kernel changes need `nixos-rebuild boot` + reboot (switch is inhibited).
  imports = [
    inputs.cachyos.nixosModules.cachyos-eac
    inputs.cachyos.nixosModules.epic-eac
  ];
  nixpkgs.overlays = [inputs.cachyos.overlays.pinned];
  cachyos-eac.enable = true;
  services.epic-eac.enable = true;

  programs = {
    steam = {
      enable = true;

      remotePlay.openFirewall = true;

      gamescopeSession.enable = true;

      extraCompatPackages = [pkgs.proton-ge-bin];
    };

    gamescope = {
      enable = true;
      capSysNice = true;
      args = [
        "--rt"
        "--expose-wayland"
      ];
    };
  };

  environment.systemPackages = [
    pkgs.dualsensectl
    pkgs.heroic
  ];
}
