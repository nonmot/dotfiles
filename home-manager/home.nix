{ config, pkgs, username, ... }:

{
  home.username = username;
  home.homeDirectory = "/Users/${username}";

  home.stateVersion = "25.11"; # Please read the comment before changing.

  home.packages = with pkgs; [
    cmake
    tree
    marp-cli
    pre-commit
    terraform
    gh
    ripgrep
    codex
    claude-code
    opencode
    herdr
    colima
    docker-client
    docker-credential-helpers
  ];

  home.file = {
    ".config/gh/config.yml".source = ./gh/config.yml;
    ".claude/settings.json".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/home-manager/claude/settings.json";
    ".claude/keybindings.json".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/home-manager/claude/keybindings.json";
  };

  xdg.configFile."starship.toml".source = ./starship/starship.toml;
  xdg.configFile."herdr/config.toml".source = ./herdr/config.toml;

  programs.home-manager.enable = true;

  programs.git.enable = true;

  programs.delta = {
    enable = true;
    enableGitIntegration = true;
  };

  programs.starship = {
    enable = true;
  };

  programs.tmux = {
    enable = true;
    extraConfig = builtins.readFile ../tmux.conf;
  };

  programs.fzf = {
    enable = true;
  };

  programs.zoxide = {
    enable = true;
  };

  programs.yazi = {
    enable = true;
    shellWrapperName = "yy";
  };

  programs.lazygit = {
    enable = true;
  };

  programs.mise = {
    enable = true;
  };

  programs.btop = {
    enable = true;
  };

  home.sessionVariables = {
    PNPM_HOME = "${config.home.homeDirectory}/Library/pnpm";
  };

  home.sessionPath = [
    "${config.home.homeDirectory}/Library/pnpm"
  ];
}
