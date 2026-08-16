{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    tias-nixpkgs.url = "github:Tias-dev/tias-nixpkgs/master";
    flake-parts.url = "github:hercules-ci/flake-parts";
  };

  outputs = {flake-parts, ...} @ inputs:
    flake-parts.lib.mkFlake {inherit inputs;} {
      systems = ["x86_64-linux"];
      perSystem = {
        pkgs,
        inputs',
        ...
      }: let
        userver = inputs'.tias-nixpkgs.packages.userver.override {
          withPostgresql = true;
          withRedis = true;
          withGrpc = true;
        };
      in {
        packages.backend = pkgs.callPackage ./backend {inherit userver;};
      };
    };
}
