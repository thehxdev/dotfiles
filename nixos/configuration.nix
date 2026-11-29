{ ... }: {
  imports = [
    ./hardware-configuration.nix
    ./nix-alien.nix

    ./modules/desktop.nix
    ./modules/development.nix
    ./modules/hardware.nix
    ./modules/packages.nix
    ./modules/shell.nix
    ./modules/system.nix
    ./modules/virtualisation.nix
  ];

  networking.hostName = "nixos";
  time.timeZone = "Asia/Tehran";

  users.users.hx = {
    isNormalUser = true;
    home = "/home/hx";
    extraGroups = [
      "wheel"
      "video"
      "audio"
      "networkmanager"
    ];
  };

  system.stateVersion = "26.05";
}
