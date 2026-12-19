{ pkgs, ... }:

{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
  };

  environment.systemPackages = with pkgs; [
    gcc
    tree-sitter
    nixd
    nixfmt
  ];
}
