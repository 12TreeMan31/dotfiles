# dotfiles
My dotfiles using nix flake and home-manager!

DE: sway
Term: kitty
Font: Firacode

## Running
I have multiple computers all with slightly different configureations, but my main config is on `stickpad`. In order to apply its configuration run:

```bash
home-manager switch --flake .#stickpad
```

Also you need to bring your own fonts becuase I used pacman for those
