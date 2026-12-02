let
  rev = builtins.getEnv "NIXPKGS_REV";
  nixpkgs = builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/${rev}.tar.gz";
  pkgs = import nixpkgs { };
  libressl = pkgs.pkgsCross.ppc32.libressl;
in
assert libressl.version == "4.4.1";
libressl.overrideAttrs (old: {
  # LibreSSL Portable commit 8cad0b3.
  patches = (old.patches or [ ]) ++ [ ./repro-1473.patch ];
})
