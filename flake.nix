{
  description = "A Haskell project.";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs";
    flake-utils.url = "github:numtide/flake-utils";
    passveil.url = "github:doma-engineering/passveil";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
      passveil,
      ...
    }:
    flake-utils.lib.eachSystem [ "x86_64-linux" "aarch64-linux" "aarch64-darwin" "x86_64-darwin" ] (
      system:
      let
        pkgs = import nixpkgs {
          inherit system;
          config = {
            allowUnfree = true;
          };
        };
        lib = pkgs.lib;
        hsPkgs = pkgs.haskellPackages;

      in
      {
        devShells.default = pkgs.mkShell {
          buildInputs =
            with pkgs;
            [
              # Haskell toolchain (for Literate Haskell)
              hsPkgs.ghc
              hsPkgs.cabal-install
              hsPkgs.haskell-language-server
              hsPkgs.hlint
              hsPkgs.ghcid
              hsPkgs.fourmolu
              hsPkgs.hoogle
              hsPkgs.cabal-gild
              pandoc
              poppler_utils
              # lhs2tex # broken in nixpkgs 20251024

              # Essential tools
              pkg-config
              openssl.dev
              openssl
              curl
              git
              jq
              watch
              tree
              dnsutils

              # Script development tools
              shellcheck
              shfmt

              # Act for CI/CD
              act
              # act -W .github/workflows/extension-ci.yaml --container-architecture linux/arm64 -P ubuntu-latest
            ]
            ++ lib.optionals (lib.hasAttr system passveil.packages) [
              passveil.packages.${system}.passveil
              darcs
              gnupg
            ];
        };
      }
    );
}
