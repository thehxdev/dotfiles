{ ... }: {
  boot.kernelParams = [
    # Work around amdgpu driver crashes and freezes at the cost of higher power use.
    # https://bbs.archlinux.org/viewtopic.php?pid=2239072#p2239072
    "amdgpu.runpm=0"
    "amdgpu.dcdebugmask=0x10"
  ];

  hardware = {
    bluetooth = {
      enable = true;
      powerOnBoot = true;
      settings = {
        General = {
          Enable = "Source,Sink,Media,Socket";
        };
      };
    };

    graphics.enable = true;

    nvidia = {
      open = true;
      branch = "production";
      modesetting.enable = true;
      powerManagement.enable = false;
      prime = {
        offload = {
          enable = true;
          enableOffloadCmd = true;
        };
        nvidiaBusId = "PCI:01:0:0";
        amdgpuBusId = "PCI:65:0:0";
      };
    };
  };

  services.xserver = {
    enable = true;
    videoDrivers = [
      "amdgpu"
      "nvidia"
    ];
  };
}
