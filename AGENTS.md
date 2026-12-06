# Repository Guidelines

## リポジトリ構成

Apple Silicon の macOS（`aarch64-darwin`）向け dotfiles を管理します。`flake.nix` は `mnonaka` と `nonakamotoya` の Home Manager 構成を定義し、`flake.lock` は依存関係を固定します。共通パッケージとプログラム設定は `home-manager/home.nix` に置き、Fish・Neovim・アカウント固有の Podman 設定は個別モジュールに分けます。

`nvim/lua/core/` は基本設定とキーマップ、`nvim/lua/plugins/` はプラグイン定義、`nvim/after/ftplugin/` はファイルタイプ別設定です。ルートには Fish・tmux・Ghostty・AeroSpace の設定があります。`Brewfile` と `mise-config.toml` は追加アプリや開発ツールの定義です。専用のテスト・アセットディレクトリはありません。

## ツールのインストール方針

ツールの導入は **Nix を第一優先**とします。まず nixpkgs のパッケージと対象環境への対応を確認し、継続利用するものは適切な Home Manager モジュールに追加します。Nix で導入できない場合は、その理由と代替案（Homebrew など）をユーザーに提示し、方針を確認してから導入してください。

## ビルド・検証・設定の反映

リポジトリのルートで実行します。

- `nix build .#homeConfigurations.mnonaka.activationPackage --no-link`: 設定を反映せずに Home Manager 構成をビルド・検証します。
- `home-manager switch --flake .#mnonaka`: 構成をビルドし、ホームディレクトリへ反映します。`nonakamotoya` は該当アカウントでのみ指定します。
- `pre-commit run --all-files`: StyLua フックを実行します。Lua ファイルが整形される場合があります。
- `stylua --check nvim`: StyLua が利用可能な場合に Lua の書式を確認します。
- `fish -n config.fish`: Fish の構文を確認します。

## コーディング規約

Nix と Fish は周囲に合わせてスペース 2 個でインデントします。Lua は `stylua.toml` に従いタブを使用し、幅は 2 とします。pre-commit では StyLua 2.1.0 を使用します。プラグイン定義は `nvim/lua/plugins/` に内容が分かる小文字のファイル名で配置してください。共通設定とアカウント固有設定を分けてください。

## テスト方針

自動テストのフレームワークやカバレッジ基準はありません。変更対象の Home Manager 構成をビルドし、関連する書式・構文チェックを実施します。変更したシェル関数、エディタのキーマップ、アプリ設定は実際の動作も確認し、実行した検証を報告してください。

## コミットとプルリクエスト

履歴に合わせて Conventional Commits を使用します。例: `feat(nix): install Docker credential helpers`、`fix(nvim): correct plugin loading`。

コミットは目的ごとの適切な粒度に分け、独立して確認・取り消しできる単位にしてください。無関係な変更や既存のユーザー変更を混在させないでください。PR には変更内容、影響する構成、検証結果を記載し、関連 Issue があればリンクします。見た目の変更には必要に応じてスクリーンショットを添付します。

## 設定管理とエージェント向け注意事項

認証情報をコミットしないでください。マシン固有の Fish 設定は任意読み込みの `~/.config/fish/local.fish` に置けます。Neovim と Claude の設定は作業ツリーへのシンボリックリンクを使用するため、編集が直接反映されます。

Herdr 内で Codex を起動・再開するときは、ユーザーが別途指定しない限り `--no-daemon` を付けます。

- 直接起動: `codex --no-daemon`
- 再開: `codex resume --no-daemon <session-id>`
- Herdr 経由: `herdr agent start <name> --kind codex --pane <pane-id> -- --no-daemon`（ほかの Codex 引数も `--` の後に指定）

配置変更前に、継承した `HERDR_*` とライブのペイン情報を、この会話に対応するセッション情報などと照合してください。`HERDR_ENV=1`、`herdr pane current --current` の成功、作業ディレクトリ、UI フォーカスだけでは特定しません。不一致があれば確認済みの明示的なペイン・タブ・ワークスペース ID を使い、特定できなければ配置先をユーザーに確認します。`--no-daemon` で再開した場合も実行環境の ID を再確認してください。
