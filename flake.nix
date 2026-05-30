{
  description = "Krust - Rust TUI Markdown Editor with File Tree — migrated";

  # To activate:
  #   cp flake.nix flake.nix.bak && cp flake.nix.proposed flake.nix
  #   nix flake update config
  # To revert:
  #   cp flake.nix.bak flake.nix && rm flake.nix.bak
  #
  # krust has effectively no shared libs (pure ratatui TUI). The config
  # input is included for nixpkgs pin alignment only.

  inputs = {
    config.url = "github:jaycee1285/config";
    nixpkgs.follows = "config/nixpkgs";
    flake-utils.url = "github:numtide/flake-utils";
    rust-overlay = {
      url = "github:oxalica/rust-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, config, flake-utils, rust-overlay }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        overlays = [ (import rust-overlay) ];
        pkgs = import nixpkgs { inherit system overlays; };
        libs = config.lib.runtimeLibs pkgs;
        rustToolchain = pkgs.rust-bin.stable.latest.default;
        filteredSrc = pkgs.lib.cleanSourceWith {
          src = self;
          filter = path: type:
            let base = builtins.baseNameOf path; in
              !(base == ".git"
                || base == "result"
                || base == "target"
                || pkgs.lib.hasSuffix ".tar.xz" base
                || pkgs.lib.hasSuffix ".tar.gz" base);
        };
      in
      {
        libs.declared = {
          categories = [ "cli" ];
          local = [];
        };

        packages.default = pkgs.rustPlatform.buildRustPackage {
          pname = "krust";
          version = "0.1.0";
          src = filteredSrc;
          cargoHash = "sha256-qgHdt9blRM6DzpRYjrgWcCHHU7nnm4oO2xNF7ZInqK4=";
          buildInputs = libs.cli;
        };

        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            rustToolchain rust-analyzer cargo-watch git
          ];
          buildInputs = libs.cli;
        };
      });
}
