# dotfiles
My dotfiles using nix flakes and home-manager on arch!

Over time this repo has turned into a lot more than just dotfiles. It also contains a significant amount of system configuration, so some parts of my rice wont work.
You can find those configurations in `system/` which is a mirror of `/etc/`. You may also notice that sway does not control things like volume and brightness. The 
reason for that is because I use my other project [skeybindd](https://github.com/12TreeMan31/skeybindd) for those things.

- DE: sway
- Term: kitty
- Font: firacode + nerd fonts
- Bar: waybar
- Editor: neovim

## Running
I have multiple computers all with slightly different configureations, but my main config is on `stickpad`. In order to apply its configuration run:

```bash
home-manager switch --flake .#stickpad
```

Also, not everything is installed with nix, mainly fonts which is through pacman. 
I also simlink my dotfiles outside of the nix store, so there might be problems on other machines.
