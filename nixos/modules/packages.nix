{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    # Terminal
    ghostty

    # CLI tools
    fzf
    ripgrep
    fd
    eza
    aria2
    jq
    htop
    tree-sitter

    # Archives
    unzip
    zip
    lz4

    # Multimedia
    ffmpeg
    mpv

    # Development
    llvmPackages.clang
    gcc
    gdb
    gnumake
    fossil

    # System utilities
    file
    binutils
    usbutils
    openssl
  ];
}
