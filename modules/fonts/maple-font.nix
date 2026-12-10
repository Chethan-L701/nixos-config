{ pkgs, ... }:
pkgs.stdenv.mkDerivation {
  pname = "maple-font";
  version = "0.8.4";
  src = pkgs.fetchurl {
    url = "https://github.com/subframe7536/maple-font/releases/download/v8.0-beta.4/MapleMono-NF-unhinted.zip";
    # hash = lib.fakeHash;
    hash = "sha256-T4RogutdevslXtnEmhJ3IOgFfAmez10KNrcvxFt5b3E=";
  };

  sourceRoot = ".";
  dontConfigure = true;
  dontBuild = true;

  nativeBuildInputs = [
    pkgs.unzip
  ];

  installPhase = ''
    runHook preInstall
    install -Dm644 *.ttf -t $out/share/fonts/truetype/
    runHook postInstall
  '';
}
