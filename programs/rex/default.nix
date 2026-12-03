{ pkgs, lib, ... }:

{
  xdg.configFile."rex/init.lua".source = ./init.lua;

  # Rex doesn't read its terminal font from `init.lua` yet. The Mac app
  # keeps it (Settings > Terminal > Typography) in its user defaults, under
  # key names that aren't documented and so may change between releases.
  # These match the font from my iTerm2 profile.
  targets.darwin.defaults = lib.mkIf pkgs.stdenv.isDarwin {
    "com.superlogical.rex" = {
      "Workspace.terminalFontName" = "Monaco";
      "Workspace.terminalFontPointSize" = 14.0;
    };
  };
}
