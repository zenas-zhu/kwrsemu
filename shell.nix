let
pkgs = import <nixpkgs> {};
in
pkgs.mkShell {
	packages = [

		# C compilers
		pkgs.pkgsCross.riscv32-embedded.buildPackages.gcc
		pkgs.pkgsCross.riscv32.buildPackages.gcc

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
