{ pkgs, lib, ... }:

{
  # Karabiner-Elements only reads this file. Since it's a read-only link
  # into the nix store, changes made in Karabiner's own settings window
  # can't be saved: edit `karabiner.json` here instead.
  xdg.configFile."karabiner/karabiner.json" = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
    source = ./karabiner.json;
  };
}
