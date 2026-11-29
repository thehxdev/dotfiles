{ pkgs, ... }: {
  users.users.hx.extraGroups = [
    "libvirtd"
    "kvm"
    "qemu-libvirtd"
  ];

  programs.virt-manager.enable = true;

  environment.systemPackages = with pkgs; [
    distrobox

    # Required for VirtManager/QEMU shared directories.
    # https://discourse.nixos.org/t/virt-manager-cannot-find-virtiofsd/26752
    virtiofsd
  ];

  environment.etc."distrobox/distrobox.conf".text = ''
    container_additional_volumes="/nix/store:/nix/store:ro /run/current-system/sw/bin:/binix:ro"
  '';

  virtualisation = {
    podman = {
      enable = true;
      dockerCompat = true;
    };
    libvirtd.enable = true;
    spiceUSBRedirection.enable = true;
  };
}
