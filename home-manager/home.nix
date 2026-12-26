{ config, lib, pkgs, username, ... }:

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
    ghq
    ripgrep
    codex
    claude-code
    opencode
    herdr
    ghostty-bin
    aerospace
    raycast
    _1password-cli
    colima
    docker-client
    docker-credential-helpers
  ];

  # 1Password refuses to launch from ~/Applications/Home Manager Apps.
  home.activation.install1Password = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    (
      src="${pkgs._1password-gui}/Applications/1Password.app"
      dest="/Applications/1Password.app"
      if [[ ! -e "$dest" && ! -L "$dest" ]]; then
        run /usr/bin/ditto "$src" "$dest"
      elif ! /usr/bin/cmp -s "$src/Contents/Info.plist" "$dest/Contents/Info.plist"; then
        echo "Existing 1Password differs from the Nix package. Leaving $dest unchanged." >&2
      fi
    )
  '';

  home.file = {
    ".aerospace.toml".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/aerospace.toml";
    ".config/ghostty/config.ghostty".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/ghostty-config";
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

  xdg.configFile."mise/config.toml".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/mise-config.toml";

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
