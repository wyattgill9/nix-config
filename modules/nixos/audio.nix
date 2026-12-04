_: {
  services.pulseaudio.enable = false;

  # PipeWire/WirePlumber request realtime scheduling through RTKit.
  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  hardware.alsa.enablePersistence = true;
}
