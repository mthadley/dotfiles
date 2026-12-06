{
  programs.nushell = {
    enable = true;
    configFile.source = ./config.nu;
    loadSessionVariables = true;

    settings = {
      show_banner = false;
      edit_mode = "vi";
    };
  };
}
