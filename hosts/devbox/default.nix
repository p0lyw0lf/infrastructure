inp:
let
  units = import ../../packages inp;
in
{
  inherit units;
  systemd-user = import ../mk-systemd-unit-collection.nix (with units; [
    bot-crossposter
    freshrss
    girl-technology
    pds
    rc-wolfgirl-dev
    syncthing
  ]) inp;
}
