{ pkgs, crossposter, ... }:
{
  bot-crossposter = pkgs.callPackage (import ../mk-systemd-unit.nix {
    pname = "bot-crossposter";
    package = crossposter.packages.bot-crossposter;
    serviceTemplateFile = ./bot-crossposter.service.in;
  }) { };

  rc-wolfgirl-dev = pkgs.callPackage (import ../mk-systemd-unit.nix {
    pname = "rc-wolfgirl-dev";
    package = crossposter.packages.rc-crossposter;
    serviceTemplateFile = ./rc-wolfgirl-dev.service.in;
  }) { };
}
