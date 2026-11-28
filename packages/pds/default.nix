{ pkgs, ... }:
{
  pds = pkgs.callPackage (import ../mk-podman-systemd-unix.nix {
    inherit pkgs;
    pname = "pds";
    description = "Bluesky PDS run via Podman";
    composeFile = ./docker-compose.yaml;
  }) { };
}
