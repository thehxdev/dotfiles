# DotFiles

My configuration files for my [NixOS](https://nixos.org) setup.


## NixOS config

The `nixos/` directory contains a modular NixOS configuration. Copy the whole tree so all local imports resolve:

```bash
# Back up the current configuration
sudo cp -a /etc/nixos /etc/nixos.bak

# Download the repository and install the configuration tree
git clone https://github.com/thehxdev/dotfiles.git
sudo cp -a dotfiles/nixos/. /etc/nixos/
sudo nixos-rebuild switch
```

`hardware-configuration.nix` is generated on the target machine and is intentionally not tracked. Keep the existing `/etc/nixos/hardware-configuration.nix`; the copy command above leaves it untouched because the repository does not contain that file.
