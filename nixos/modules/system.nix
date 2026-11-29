{ ... }: {
  nix = {
    settings.experimental-features = [ "nix-command" "flakes" ];
    extraOptions = ''
      keep-outputs = true
      keep-derivations = true
    '';
  };

  nixpkgs.config.allowUnfree = true;

  boot.loader = {
    systemd-boot.enable = true;
    efi.canTouchEfiVariables = true;
  };

  zramSwap = {
    enable = true;
    algorithm = "zstd";
  };

  networking = {
    enableIPv6 = true;
    networkmanager = {
      enable = true;
      dns = "default";
    };
    firewall.enable = false;
    resolvconf.enable = false;
  };

  i18n.defaultLocale = "en_US.UTF-8";

  console = {
    enable = true;
    font = "Lat2-Terminus16";
    useXkbConfig = true;
  };

  documentation = {
    man.enable = true;
    nixos.enable = false;
    dev.enable = true;
  };

  services = {
    journald.extraConfig = ''
      SystemMaxUse=25M
      SystemMaxFileSize=10M
    '';

    acpid.enable = true;
    gvfs.enable = true;
  };

  security = {
    rtkit.enable = true;
    polkit.enable = true;
  };
}
