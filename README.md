# dotfiles

[chezmoi](https://www.chezmoi.io/) で管理している dotfiles。

## 構成

- `home/` — chezmoi のソース（`.chezmoiroot` で指定）。`~` に配置される。
- `extras/` — 手動で導入するもの（AutoHotKey、BetterTouchTool、VS Code テーマ）。

## セットアップ

### 1. 前提ツールを入れる

```powershell
winget install twpayne.chezmoi Git.Git
# 設定ファイルが前提にしているツール（必要なものだけ）
winget install eza-community.eza ajeetdsouza.zoxide Neovim.Neovim wez.wezterm
```

WezTerm のアイコン表示には Symbols Nerd Font Mono も入れておく。

### 2. シンボリックリンクを作れるようにする（Windows）

`mode = "symlink"` なので、配置されるファイルはこのリポジトリへのシンボリックリンクになる。
Windows の既定では一般ユーザーがシンボリックリンクを作れないので、次のどちらかを行う。

- 設定 → システム → 開発者向け → 開発者モード を ON にする（推奨）
- 管理者権限の PowerShell で `chezmoi apply` を実行する

### 3. クローンして適用する

```sh
ghq get mtwtom/dotfiles
chezmoi init --source ~/ghq/github.com/mtwtom/dotfiles
chezmoi diff
chezmoi apply
```

- `home/.chezmoi.toml.tmpl` でソースの場所を `~/ghq/github.com/mtwtom/dotfiles` に固定しているので、必ずこの場所にクローンする。
- 配置先に既存のファイル（PowerShell プロファイルや `_vimrc` など）があると上書きしてよいか聞かれるので、中身を確認してから答える。
- PowerShell プロファイルは `~/OneDrive/document/` 以下に配置する。OneDrive のドキュメントフォルダ名が PC によって違う場合は読み込まれないので、`$PROFILE` のパスと合っているか確認する。

### 4. 確認

- PowerShell を開き直し、プロンプト・eza・zoxide が効いているか確認する。
- `nvim` を起動すると LazyVim がプラグインをインストールする。
- `extras/` 以下は chezmoi の管理外なので、必要に応じて手動で導入する。

## 運用

配置されたファイルはリポジトリへのシンボリックリンクなので、既存ファイルの編集はそのまま反映される。
新しいファイルを追加したときは `home/` 以下に作って `chezmoi apply` する。
他の PC の変更を取り込むときは、このリポジトリで `git pull` してから `chezmoi apply` する（追加されたファイルを配置するため）。

Windows では `%LOCALAPPDATA%\nvim` も `~/.config/nvim` へのリンクとして配置するので、`XDG_CONFIG_HOME` を設定しなくても Neovim は同じ設定を読む。
