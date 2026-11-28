{
  pkgs,
  pname,
  description,
  secretEnv ? ./empty-secret.env,
  composeFile,
  subst ? { },
  environment ? { },
}:
let
  podman-compose = pkgs.podman-compose;
  podman = pkgs.podman;
in
import ./mk-systemd-unit.nix {
  inherit pname environment;

  package = podman-compose;
  serviceTemplateFile = ./podman-compose.service.in;

  subst = subst // {
    inherit
      description
      secretEnv
      composeFile
      ;

    podman-compose = "${podman-compose}/bin/podman-compose --podman-path ${podman}/bin/podman";
    withSecretEnv = ../with_secret_env.sh;
  };
}
