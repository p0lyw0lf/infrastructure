{ pkgs, ... }@inp:
let
  dirs = [
    ./crossposter
    ./girl-technology
    ./podman-compose
  ];
in
pkgs.lib.attrsets.mergeAttrsList (map (dir: import dir inp) dirs)
