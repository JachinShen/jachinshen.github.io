{
  description = "JachinShen's Jekyll blog local preview environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      supportedSystems = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
      forAllSystems = nixpkgs.lib.genAttrs supportedSystems;
    in {
      devShells = forAllSystems (system:
        let
          pkgs = import nixpkgs { inherit system; };
        in {
          default = pkgs.mkShell {
            packages = with pkgs; [
              ruby
              bundler
              jekyll
              pkg-config
              gcc
              gnumake
              zlib
              libxml2
              libxslt
              libffi
              openssl
            ];

            BUNDLE_PATH = ".vendor/bundle";

            shellHook = ''
              echo "Jekyll blog dev shell ready ($(ruby --version))"
              echo "  bundle install"
              echo "  bundle exec jekyll serve --livereload"
            '';
          };
        });
    };
}
