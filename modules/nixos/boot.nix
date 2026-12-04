_: {
  boot.loader = {
    systemd-boot = {
      enable = true;
      configurationLimit = 10;
    };
    efi.canTouchEfiVariables = true;
    # Menu still shows; hold any key to stop the countdown.
    timeout = 1;
  };

  # No swap otherwise: compressed RAM swap absorbs build/game memory spikes before OOM.
  zramSwap.enable = true;
}
