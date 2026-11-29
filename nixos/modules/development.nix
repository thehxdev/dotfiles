{ pkgs, ... }: {
  programs = {
    appimage = {
      enable = true;
      binfmt = true;
      # Keep the AppImage runtime closure minimal.
      package = pkgs.appimage-run.override {
        extraPkgs = _: [ ];
      };
    };

    git = {
      enable = true;
      config.init.defaultBranch = "master";
    };

    neovim = {
      enable = true;
      defaultEditor = true;
    };

    mtr.enable = true;

    gnupg.agent = {
      enable = true;
      enableSSHSupport = true;
    };
  };

  services.emacs.enable = false;
}
