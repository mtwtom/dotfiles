# dotfiles

[chezmoi](https://www.chezmoi.io/) で管理している dotfiles。

## 構成

- `home/` — chezmoi のソース（`.chezmoiroot` で指定）。`~` に配置される。
- `extras/` — 手動で導入するもの（AutoHotKey、BetterTouchTool、VS Code テーマ）。

## セットアップ

```sh
ghq get mtwtom/dotfiles
chezmoi init --source ~/ghq/github.com/mtwtom/dotfiles
chezmoi diff
chezmoi apply
```

`mode = "symlink"` なので、配置されたファイルはこのリポジトリへのシンボリックリンクになる。
既存ファイルの編集はそのまま反映される。新しいファイルを追加したときは `home/` 以下に作って `chezmoi apply` する。

Windows では `%LOCALAPPDATA%\nvim` も `~/.config/nvim` へのリンクとして配置するので、`XDG_CONFIG_HOME` を設定しなくても Neovim は同じ設定を読む。
