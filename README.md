# dotfiles
My dotfiles using nix flake and home-manager!

- DE: sway
- Term: kitty
- Font: Firacode + nerd fonts 

## Running
I have multiple computers all with slightly different configureations, but my main config is on `stickpad`. In order to apply its configuration run:

```bash
home-manager switch --flake .#stickpad
```

Also, not everything is installed with nix, mainly fonts which is through pacman. 
I also simlink my dotfiles outside of the nix store, so there might be problems on other machines.
