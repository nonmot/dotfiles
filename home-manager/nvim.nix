{ config, pkgs, ... }:

{
  programs.neovim = {
    enable = true;
    package = pkgs.neovim-unwrapped;
    # Avoid wrapping Neovim with legacy remote-plugin hosts.
    withPython3 = false;
    withRuby = false;
    # Keep the repository's init.lua as the main configuration.
    sideloadInitLua = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
  };

  home.file.".config/nvim" = {
    source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/nvim";
  };
}
