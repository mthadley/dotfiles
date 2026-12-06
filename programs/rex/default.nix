{ pkgs, lib, ... }:

{
  xdg.configFile."rex/init.lua".source = ./init.lua;

  # Rex doesn't read these from `init.lua` yet. The Mac app keeps them in its
  # user defaults, under key names that aren't documented and so may change
  # between releases.
  targets.darwin.defaults = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
    "com.superlogical.rex" = {
      # Settings > Terminal > Typography.
      "Workspace.terminalFontName" = "Monaco";
      "Workspace.terminalFontPointSize" = 14.0;

      # Active pane
      "Workspace.showsActivePaneBorder" = true;
      "Workspace.activePaneBorderColor" = "green";
      "Workspace.activePaneBorderOpacity" = 0.33;
      "Workspace.inactivePaneContentOpacity" = 1.0;
      "Workspace.inactivePaneSurfaceOpacity" = 1.0;

      # Tab bar layout
      "Workspace.tabBarEdge" = "bottom";
      "Workspace.tabStyle" = "horizontal";

      "Workspace.paneDensity" = "comfortable";
      "Workspace.interfaceStyle" = "useTheme";
    };
  };
}
