{config, pkgs, inputs, ...}:

{
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  /*
    extraModprobeConfig = ''
      options snd-intel-dspcfg dsp_driver=1
      options snd-hda-intel model=alc256-samsung-headphone
    '';
  */
}
