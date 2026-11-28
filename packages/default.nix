{ pkgs, ... }@inp:
let
  dirs = [
    ./girl-technology
    ./podman-compose
  ];
in
pkgs.lib.attrsets.mergeAttrsList (map (dir: import dir inp) dirs)
