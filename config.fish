fish_add_path /usr/local/bin
fish_add_path /opt/homebrew/bin
fish_add_path /opt/homebrew/sbin
fish_add_path /Applications/Obsidian.app/Contents/MacOS
fish_add_path /nix/var/nix/profiles/default/bin
fish_add_path $HOME/.nix-profile/bin

# 環境固有の設定を読み込む
if test -f ~/.config/fish/local.fish
  source ~/.config/fish/local.fish
end

set -gx EDITOR nvim
set -gx VISUAL nvim
set -x TERM xterm-256color

function today_weekly_note
  echo "nvim Weekly/"(date +%G/W%V)".md"
end

abbr vim "nvim"
abbr lg "lazygit"
abbr y "yazi"
abbr ghe "GH_HOST=github.ibm.com gh"
abbr tdn --function today_weekly_note
abbr -a ffg 'set -l repo (ghq list --full-path | fzf --reverse); and test -n "$repo"; and cd -- "$repo"'
