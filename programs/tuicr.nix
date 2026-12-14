{ pkgs, ... }:

{
  programs.tuicr = {
    enable = true;

    # The v0.31.0 flake is missing `aws-lc`, which was fixed upstream right
    # after the tag. Drop this override once the input is bumped past it.
    package = pkgs.tuicr.overrideAttrs (old: {
      buildInputs = old.buildInputs ++ [ pkgs.aws-lc ];
    });

    settings = {
      comment_vim = true;
      leader = ",";
      theme = "nord-dark";
    };
  };
}
