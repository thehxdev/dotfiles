{ pkgs, ... }: {
  services = {
    displayManager.sddm = {
      enable = true;
      wayland.enable = false;
    };

    desktopManager.plasma6.enable = true;

    pipewire = {
      enable = true;
      audio.enable = true;
      alsa.enable = true;
      pulse.enable = true;
    };

    libinput = {
      enable = true;
      touchpad = {
        naturalScrolling = true;
        tapping = true;
      };
    };

    flatpak.enable = true;
  };

  programs.firefox.enable = true;

  environment.plasma6.excludePackages = with pkgs.kdePackages; [
    yakuake
    discover
    cantor
    dragon
    elisa
    kalm
    kalzium
    kate
    kbackup

    # Games
    bovo
    bomber
    granatier
    kanagram
    kapman
    katomic
    kblackbox
    kblocks
    kbounce
    kbreakout
  ];

  fonts = {
    enableDefaultPackages = true;
    packages = with pkgs; [
      vazir-fonts
      noto-fonts
      noto-fonts-cjk-sans
      noto-fonts-cjk-serif
      noto-fonts-color-emoji
      font-awesome
      nerd-fonts.iosevka
    ];
    fontconfig = {
      defaultFonts = {
        sansSerif = [ "Noto Sans" "Vazirmatn" ];
        serif = [ "Noto Serif" "Vazirmatn" ];
        monospace = [ "Iosevka Nerd Font Mono" ];
      };
    };
  };
}
