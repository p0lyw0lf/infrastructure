{
  pkgs,
  ...
}:
let
  lib = pkgs.lib;
  fs = lib.fileset;

  baseNameRemoveSuffix = suffix: path: lib.strings.removeSuffix suffix (baseNameOf path);

  dockerComposeFiles = fs.toList (fs.fileFilter (file: file.hasExt "docker-compose.yaml") ./.);
  secretEnvFiles = fs.toList (fs.fileFilter (file: file.hasExt "secret.env") ./.);
  secretEnvMap = builtins.listToAttrs (
    map (
      path:
      let
        name = baseNameRemoveSuffix ".secret.env" path;
      in
      {
        inherit name;
        value = path;
      }
    ) secretEnvFiles
  );

  podman-compose = pkgs.podman-compose;
  podman = pkgs.podman;

  dockerComposeUnit =
    name: path:
    let
      secretEnv =
        if builtins.hasAttr name secretEnvMap then secretEnvMap.${name} else ./z-empty-secret.env;
    in

    import ../mk-systemd-unit.nix {
      pname = name;

      package = podman-compose;
      serviceTemplateFile = ./z-podman-compose.service.in;

      subst = {
        inherit

          secretEnv
          ;
        description = "${name} run via Podman Compose";
        composeFile = path;

        podman-compose = "${podman-compose}/bin/podman-compose --podman-path ${podman}/bin/podman";
        withSecretEnv = ../../with_secret_env.sh;
      };
    };

  dockerComposeMap = builtins.listToAttrs (
    map (
      path:
      let
        name = baseNameRemoveSuffix ".docker-compose.yaml" path;
      in
      {
        inherit name;
        value = pkgs.callPackage (dockerComposeUnit name path) { };
      }
    ) dockerComposeFiles
  );
in
dockerComposeMap
