# FHS sandbox so the prebuilt Blood toolchain runs on NixOS.
# Build: nix-build blood-env.nix -o .blood-env   Use: ./dev blood test
{ pkgs ? import <nixpkgs> { } }:
pkgs.buildFHSEnv {
  name = "blood-env";
  targetPkgs = p: with p; [
    clang_19 lld llvmPackages_19.bintools glibc glibc.dev zlib stdenv.cc.cc.lib
    curl git typst gnutar gzip coreutils gnugrep gawk findutils
  ];
  runScript = "bash";
}
