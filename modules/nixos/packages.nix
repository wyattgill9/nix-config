{pkgs, ...}: {
  environment.systemPackages = [
    pkgs.bind
    pkgs.curl
    pkgs.ethtool
    pkgs.git
    pkgs.perf
  ];
}
