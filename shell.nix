let
pkgs = import <nixpkgs> {};
in
pkgs.mkShell {
	packages = [

		# kernel config and build
		pkgs.bc
		pkgs.bison
		pkgs.curl
		pkgs.flex

		# kernel menuconfig
		pkgs.ncurses
		pkgs.pkg-config

		# emulate
		pkgs.qemu

	];
}
