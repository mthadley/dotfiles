{ pkgs, ... }:

{
  # Ideally we'd be using `programs.stylua` but it conflicts with
  # `conform.nvim` where they both add a `--search-parent-directories`
  # flag which causes an error.
  home.packages = with pkgs; [ stylua ];

  xdg.configFile."stylua/.stylua.toml".text = ''
    call_parentheses = "Input"
  '';
}
