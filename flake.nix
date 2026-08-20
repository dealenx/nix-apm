{
  description = "Microsoft APM (Agent Package Manager)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        version = "0.28.0";

        platform = {
          x86_64-linux = "linux-x86_64";
          aarch64-linux = "linux-arm64";
          x86_64-darwin = "darwin-x86_64";
          aarch64-darwin = "darwin-arm64";
        }.${system};

        sha256 = {
          x86_64-linux  = "7edab3baba96658a20120fc8f3012e3223da7924937a8cbf169bf9805853b8d7";
          aarch64-linux = "0b3a644d6073106d1a06623e0baa0c4d75a5ae5ffe55c30eed927bba48600119";
          x86_64-darwin = "a8397925d45edc3dd666ec80c634f09eb9e5030328288aa0b0ca13c31608f0e0";
          aarch64-darwin = "9676a6e7bf2bcb3966538a7130faea14ba030baa45f678597cc3fa15c902cb0a";
        }.${system};
      in
      {
        packages.default = pkgs.stdenv.mkDerivation {
          pname = "apm";
          inherit version;

          src = pkgs.fetchurl {
            url = "https://github.com/microsoft/apm/releases/download/v${version}/apm-${platform}.tar.gz";
            inherit sha256;
          };

          sourceRoot = ".";

          nativeBuildInputs = pkgs.lib.optionals pkgs.stdenv.isLinux [
            pkgs.autoPatchelfHook
          ];

          buildInputs = pkgs.lib.optionals pkgs.stdenv.isLinux [
            pkgs.stdenv.cc.cc.lib   # glibc/libstdc++
            pkgs.zlib
            pkgs.bzip2
            pkgs.xz
            pkgs.sqlite
            pkgs.openssl
            pkgs.libffi
            pkgs.readline
            pkgs.libuuid
          ];

          installPhase = ''
            runHook preInstall
            # PyInstaller onedir binary: `apm` needs its `_internal/` sibling.
            mkdir -p $out/bin
            cp -r apm-*/. $out/bin/
            chmod +x $out/bin/apm
            runHook postInstall
          '';

          doCheck = false;
          # `strip` in fixupPhase removes the section where PyInstaller embeds
          # its PKG archive (breaks macOS; harmless elsewhere).
          dontStrip = true;
          meta = with pkgs.lib; {
            description = "Microsoft Agent Package Manager";
            homepage = "https://github.com/microsoft/apm";
            license = licenses.mit;
            platforms = [ system ];
          };
        };
      });
}
