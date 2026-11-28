units:
{ pkgs, ... }:
pkgs.stdenvNoCC.mkDerivation {
  pname = "systemd-units";
  version = "0.1.0";

  buildInputs = units;

  src = null;
  dontUnpack = true;

  installPhase = ''
    runHook preInstall

    mkdir $out
    ${builtins.concatStringsSep "\n" (map (unit: "cp ${unit}/*.service $out") units)}

    runHook postInstall
  '';
}
