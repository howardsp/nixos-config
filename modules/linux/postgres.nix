# modules/linux/postgres.nix — PostgreSQL, opt-in per host
#
# Enable with `features.postgres.enable = true;`. Grants the desktop user
# SUPERUSER. Listens on localhost only (NixOS default).
{ config, lib, username, ... }:
{
  options.features.postgres.enable =
    lib.mkEnableOption "PostgreSQL" // { default = false; };

  config = lib.mkIf config.features.postgres.enable {
    services.postgresql = {
      enable = true;
      ensureDatabases = [ "paperclip" ];
      ensureUsers = [
        {
          name = username;
          ensureClauses = {
            login = true;
            superuser = true;
          };
        }
      ];
    };
  };
}
