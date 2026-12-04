# nx

NixOS config for my desktop (`nixos-unstable`, single host: `zen`).

AMD desktop — Hyprland, Ghostty, Helix, Fish, Git.

```sh
nh os switch   # flake path comes from programs.nh.flake (~/nx)

sudo nixos-rebuild switch --flake ~/nx#zen
```
