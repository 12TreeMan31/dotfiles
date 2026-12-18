# dotfiles
My dotfiles using nix flakes and home-manager on arch!

Over time this repo has turned into a lot more than just dotfiles. It also contains a significant amount of system configuration, so some parts of my rice wont work. You can find those configurations in `system/` which is a mirror of `/etc/`. 

You may also notice that sway does not control things like volume and brightness. The reason for that is because I use my other project [skeybindd](https://github.com/12TreeMan31/skeybindd) for those things.
- DE: sway
- Term: kitty
- Font: firacode + nerd fonts
- Bar: waybar
- Editor: neovim

## Running
**Note**: Not everything is installed with nix, mainly fonts which is through pacman. Dotfiles are also simlinked outside of the nix store, and may cause issues on other systems idk.

Once you have nix running on your system you can then run my config with:
```bash
nix run github:nix-community/home-manager -- switch --flake .#stickpad
```

From that point on you can then run the simpler command.

I have multiple computers all with slightly different configureations, but my main config is on `stickpad`. In order to apply its configuration run:
```bash
home-manager switch --flake .#stickpad
```

You can also check out the makefile for other commands I use.

## Screenshots
rmpc
![rmpc](./assets/2026-12-04_12-32-37.png)

Using yazi as the xdg file picker
![yazi](assets/2026-12-04_12-32-55.png)
