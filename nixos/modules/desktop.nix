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
    kwrite               # lightweight text editor

    # Internet & communication
    akregator            # RSS feed reader
    kaddressbook         # contact manager
    kdeconnect-kde       # KDE Connect phone integration
    kget                 # download manager
    kio-gdrive           # Google Drive integration
    kmail                # email client
    konqueror            # web browser / file manager
    kontact              # personal information suite
    konversation         # IRC client
    korganizer           # calendar application
    krdc                 # remote desktop client
    krfb                 # desktop sharing server
    ktorrent             # BitTorrent client

    # Multimedia & graphics
    juk                  # music player
    k3b                  # optical disc burning
    kamoso               # webcam application
    kdenlive             # video editor
    kmix                 # audio mixer
    kolourpaint          # simple paint program
    krita                # digital painting application

    # Utilities & system tools
    kcharselect          # character map
    kcolorchooser        # color picker
    kdebugsettings       # KDE debug logging configuration
    khelpcenter          # KDE help/documentation viewer
    kmousetool           # mouse click assist tool
    kmouth               # speech synthesizer frontend
    kompare              # diff viewer
    krusader             # dual-pane file manager
    kteatime             # tea timer
    ktimer               # countdown timer
    skanlite             # scanner application
    sweeper              # system cache cleaner
    umbrello             # UML diagram editor

    # Plasma addons & extras
    kdeplasma-addons     # extra Plasma widgets and add-ons
    plasma-browser-integration # browser integration for Plasma
    plasma-vault         # encrypted storage vault manager

    # Education & science
    kbruch               # fractions practice
    kgeography           # geography quiz
    khangman             # hangman game
    kig                  # interactive geometry tool
    kiten                # Japanese dictionary
    klettres             # French learning tool
    kmplot               # mathematical function plotter
    kstars               # astronomy/planetarium application
    ktouch               # typing tutor
    kturtle              # programming tutor
    kwordquiz            # flashcard trainer
    marble               # virtual globe
    parley               # vocabulary trainer
    step                 # physics simulator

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
    kdiamond             # match-three puzzle game
    kfourinline          # connect-four game
    kgoldrunner          # platform game
    killbots             # robot avoidance game
    kiriki               # dice game
    kjumpingcube         # dice-based board game
    klickety             # SameGame puzzle
    klines               # color-line puzzle game
    kmahjongg            # mahjongg solitaire
    kmines               # minesweeper
    knavalbattle         # battleship game
    knetwalk             # network wiring puzzle
    kolf                 # miniature golf game
    kollision            # ball collision game
    konquest             # space strategy game
    kpat                 # solitaire card games
    kreversi             # reversi/othello game
    kshisen              # mahjongg-style tile game
    ksirk                # Risk-style strategy game
    ksnakeduel           # snake game
    kspaceduel           # space duel game
    ksquares             # dots-and-boxes game
    ksudoku              # sudoku game
    ktuberling           # potato head game
    kubrick              # Rubik's cube game
    lskat                # skat card game
    palapeli             # jigsaw puzzle game
    picmi                # nonogram puzzle game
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
