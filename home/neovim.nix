{ pkgs, ... }:

{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
  };

  xdg.configFile."nvim".source = ./nvim;

  home.packages = with pkgs; [
    # LSPs
    nil # Nix
    lua-language-server # Lua
    bash-language-server # Bash

    # Formatters & Linters
    nixfmt
    stylua
    shfmt

    tree-sitter
  ];
}
