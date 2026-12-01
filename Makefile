update:
	nix flake update

stickpad:
	home-manager switch --flake .#stickpad

install:
	sudo cp scripts/passmanager.sh /usr/bin/passmanager
