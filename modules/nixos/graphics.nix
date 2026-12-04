{pkgs, ...}: {
  # radeonsi in mesa already provides VA-API and VDPAU natively.
  hardware.graphics = {
    enable = true;
    extraPackages = [pkgs.mesa.opencl];
  };
}
