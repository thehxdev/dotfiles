{ pkgs, ... }: {
  users.defaultUserShell = pkgs.zsh;

  programs = {
    zsh = {
      enable = true;
      enableBashCompletion = true;
      histSize = 20000;

      syntaxHighlighting.enable = true;
      ohMyZsh = {
        enable = true;
        plugins = [ "git" ];
        theme = "robbyrussell";
      };
    };

    tmux = {
      enable = true;
      historyLimit = 20000;
      baseIndex = 1;
      keyMode = "emacs";
      plugins = with pkgs.tmuxPlugins; [ yank ];
      extraConfig = ''
        set -g allow-passthrough on
        set -ga update-environment TERM
        set -ga update-environment TERM_PROGRAM
        set -s escape-time 0
        set -sa terminal-features ",xterm-*:RGB"
        set-option -g renumber-windows on
        bind-key -T copy-mode-vi v send-keys -X begin-selection
        bind-key -T copy-mode-vi y send-keys -X copy-selection-and-cancel
      '';
    };
  };

  environment = {
    shellAliases = {
      la   = "eza -lha --group-directories-first";
      ll   = "eza -lh --group-directories-first";
      nv   = "nvim";
      tm   = "tmux";
      ip   = "ip -c=auto";
      gitc = "git clone --recurse-submodules --remote-submodules --shallow-submodules -j4";
      blt  = "bluetoothctl";
    };

    variables = {
      EDITOR = "nvim";
      MANPAGER = "nvim +Man!";
    };
  };
}
