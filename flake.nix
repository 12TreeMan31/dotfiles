{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { nixpkgs, home-manager, ... }:
    let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    in
    {
      homeConfigurations = {
        archwood = home-manager.lib.homeManagerConfiguration {
          inherit pkgs;

          modules = [
            ./archwood.nix
            ./desktop.nix
            ./modules/dotfiles.nix
          ];
        };

        stickpad = home-manager.lib.homeManagerConfiguration {
          inherit pkgs;

          modules = [
            ./stickpad.nix
            ./desktop.nix
            ./modules/email.nix
            ./modules/music.nix
            ./modules/dotfiles.nix
          ];
        };

        treepad = home-manager.lib.homeManagerConfiguration {
          inherit pkgs;

          modules = [
            ./treepad.nix
            ./desktop.nix
            ./modules/email.nix
            ./modules/music.nix
            ./modules/dotfiles.nix
          ];
        };
      };
    };
}
