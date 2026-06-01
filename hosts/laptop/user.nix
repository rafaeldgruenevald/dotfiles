{config, pkgs, inputs, ...}:

{
  users.users.rafaeldg = {
    isNormalUser = true;
    description = "Rafael Delazeri Gruenevald";

    extraGroups = [
      "networkmanager"
      "syncthing"
      "libvirtd"
      "dialout"
      "wheel"
      "uucp"
      "tty"
    ];
  };
}
