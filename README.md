# dotfiles

[chezmoi](https://www.chezmoi.io/) で管理している dotfiles。

## 構成

- `home/` — chezmoi のソース（`.chezmoiroot` で指定）。`~` に配置される。
- `install.ps1` / `install.sh` — 新しい PC で最初に 1 回だけ実行するブートストラップスクリプト（「セットアップ」を参照）。

## セットアップ

### 1. ブートストラップスクリプトを実行する

パッケージマネージャー・git・chezmoi を入れ、このリポジトリをクローンして `chezmoi init --apply` まで行う。
CLI ツールは `chezmoi apply` のときに `home/.chezmoiscripts/` のスクリプトが入れる（一覧は `home/.chezmoidata/packages.yaml`）。

| OS | パッケージマネージャー | コマンド |
| --- | --- | --- |
| Windows | scoop | `irm https://raw.githubusercontent.com/mtwtom/dotfiles/main/install.ps1 \| iex` |
| macOS / Linux | Homebrew | `bash -c "$(curl -fsSL https://raw.githubusercontent.com/mtwtom/dotfiles/main/install.sh)"` |

- Windows では管理者ではない PowerShell で実行する（scoop は既定で管理者での実行を拒否する）。先に下の「2.」で開発者モードを ON にしておく。
- Linux では Homebrew の前提パッケージを apt / dnf で入れるので sudo のパスワードを聞かれる。WezTerm とフォントは Linux では入らないので、ディストリビューションのパッケージなどで入れる。

ツールの追加・削除は「[CLI ツールの管理](#cli-ツールの管理)」を参照。

### 2. シンボリックリンクを作れるようにする（Windows）

`mode = "symlink"` なので、配置されるファイルはこのリポジトリへのシンボリックリンクになる。
Windows の既定では一般ユーザーがシンボリックリンクを作れないので、次のどちらかを行う。

- 設定 → システム → 開発者向け → 開発者モード を ON にする（推奨）
- 管理者権限の PowerShell で `chezmoi apply` を実行する

### 3. 手動でクローンして適用する場合

ブートストラップスクリプトを使わない場合は、scoop / Homebrew で git と chezmoi を入れてから次を実行する。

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
- macOS / Linux では `~/.zshrc` を配置する（brew の PATH、プロンプト、エイリアスなど）。zsh がログインシェルでなければ `chsh -s "$(command -v zsh)"` で切り替える。PC ごとの設定は管理外の `~/.zshrc.local` に書く。
- `nvim` を起動すると LazyVim がプラグインをインストールする。
- VS Code テーマ（`home/dot_vscode/extensions/theme-members/`）は `~/.vscode/extensions/theme-members/` に配置される。VS Code を再起動し、配色テーマの一覧から `TN_Theme` を選ぶ。

## 運用

配置されたファイルはリポジトリへのシンボリックリンクなので、既存ファイルの編集はそのまま反映される。
新しいファイルを追加したときは `home/` 以下に作って `chezmoi apply` する。
他の PC の変更を取り込むときは、このリポジトリで `git pull` してから `chezmoi apply` する（追加されたファイルを配置するため）。

Windows では `%LOCALAPPDATA%\nvim` も `~/.config/nvim` へのリンクとして配置するので、`XDG_CONFIG_HOME` を設定しなくても Neovim は同じ設定を読む。

### Git の設定

`home/dot_gitconfig.tmpl` を `~/.gitconfig` として配置する（テンプレートなのでシンボリックリンクではなくコピー）。

- `user.name` / `user.email` は公開リポジトリに書かず、初回の `chezmoi init` で入力する。値は `~/.config/chezmoi/chezmoi.toml` の `[data]` に保存され、2 回目以降は聞かれない。変えるときはそのファイルを直して `chezmoi apply` する。
- `git config --global` で変えた内容は `chezmoi apply` で元に戻るので、全 PC 共通の設定はテンプレートに書く。
- `gh auth setup-git` や Git Credential Manager の初期設定など、ツールも `~/.gitconfig` に直接書き込む。次の `chezmoi apply` で「書き換えられているが上書きしてよいか」と聞かれたら、上書きする前に `chezmoi diff` で差分を見て、ツールが書き足した設定を `~/.gitconfig.local`（PC ごと）かテンプレート（全 PC 共通）へ移す。そのまま上書きするとその設定は消える。
- `~/ghq/github.com/mtwtom/` 以下のリポジトリでは、`agentfiles` の Git フックを使う（`includeIf`）。読み込む `~/.config/agentfiles/hooks.gitconfig` は `agentfiles` の `scripts/install.sh` / `install.ps1` が作る。このファイルがない PC では何も起きない。
- 全リポジトリ共通で無視するファイル（`.DS_Store` など）は `home/dot_config/git/ignore` に書く。`~/.config/git/ignore` に配置され、git が既定で読む。
- PC ごとの設定は管理外の `~/.gitconfig.local` に書く（`~/.gitconfig` の最後で読み込む）。会社のリポジトリだけメールアドレスを変える例:

  ```ini
  # ~/.gitconfig.local
  [includeIf "gitdir:~/ghq/github.com/<会社の org>/"]
  	path = ~/.gitconfig.work
  ```

  ```ini
  # ~/.gitconfig.work
  [user]
  	email = <会社のメールアドレス>
  ```

### PowerToys Keyboard Manager（Windows）

`home/AppData/Local/Microsoft/PowerToys/Keyboard Manager/` の 2 ファイルを `%LOCALAPPDATA%\Microsoft\PowerToys\Keyboard Manager\` に配置する。

- `default.json.tmpl` — Keyboard Manager のエンジンが読むリマップ設定
- `editorSettings.json.tmpl` — 設定画面（エディタ）が読み書きする設定。`default.json.tmpl` と同じリマップを書いておかないと、設定画面で保存したときに古い内容で上書きされる

各リマップの意味を chezmoi テンプレートのコメント（`{{/* */}}`）で書いてある。JSON はコメントを書けないので、テンプレートにして配置時にコメントを取り除いている。
テンプレートはシンボリックリンクではなくコピーとして配置されるので、リマップを変えるときは次のどちらかにする。

- 2 つのテンプレートを直して `chezmoi apply` する。`editorSettings.json.tmpl` に足すエントリの ID は、`[guid]::NewGuid()` などで作った一意な値にする。
- 設定画面で変えてから、`chezmoi diff` で出た差分を 2 つのテンプレートに手で写す。写さずに `chezmoi apply` すると、設定画面での変更がテンプレートの内容に戻る。

新しい PC では PowerToys を入れてから `chezmoi apply` し、反映されなければ PowerToys を再起動する。

### BetterTouchTool（macOS）

`home/private_dot_btt_autoload_preset.json` を `~/.btt_autoload_preset.json` に配置する（`private_` を付けて、シンボリックリンクではなくコピーにしている）。
BetterTouchTool は起動時にこのファイルを見るが、**取り込むのは同じプリセットがまだないときだけ**（6.339 で確認）。

- 新しい PC: 配置してから BetterTouchTool を起動すると取り込まれる。空の `Default` プリセットも別に作られるので、設定画面で空のほうを削除する。
- すでに設定がある PC: `chezmoi apply` だけでは反映されない。BetterTouchTool を起動した状態で次を実行すると、`Default` プリセットがファイルの内容に置き換わる。書き出していない変更は消える。

  ```sh
  cp ~/.btt_autoload_preset.json /tmp/Default.bttpreset
  osascript -e 'tell application "BetterTouchTool" to import_preset "/tmp/Default.bttpreset"'
  ```

- 設定画面で変えた内容はこのファイルに書き戻されない。次のコマンドで書き出し、差分を確認してから `chezmoi apply` してコミットする。

  ```sh
  osascript -e 'tell application "BetterTouchTool" to export_preset "Default" outputPath "/tmp/btt-export.json" compress false includeSettings false'
  # 説明（BTTGestureNotes）を各項目の先頭に移して保存する
  /usr/bin/python3 - /tmp/btt-export.json ~/ghq/github.com/mtwtom/dotfiles/home/private_dot_btt_autoload_preset.json <<'EOF'
  import json, sys
  key = "BTTGestureNotes"
  notes_first = lambda o: {key: o[key], **o} if key in o else o
  with open(sys.argv[1], encoding="utf-8") as f:
      data = json.load(f, object_hook=notes_first)
  with open(sys.argv[2], "w", encoding="utf-8") as f:
      f.write(json.dumps(data, ensure_ascii=False, indent=2) + "\n")
  EOF
  ```

- 各項目の説明は `BTTGestureNotes`（設定画面のメモ欄）に書く。JSON にはコメントを書けないが、メモは書き出しても残る。書き出すと項目の途中に入るので、上のコマンドで先頭に移している（順番は動作に影響しない）。
- 書き出すと、設定を変えていなくても `BTTPresetUUID` と項目の並び順が変わることがある。
- 公開リポジトリなので、コミットする前にスクリプトや定型文に個人情報が入っていないか確認する。ライセンスファイルや `~/Library/Application Support/BetterTouchTool/` は管理しない。
- 起動回数などの状態が混ざるので、アプリ全体の設定は含めない（`includeSettings false`）。

## CLI ツールの管理

インストールする CLI ツールは `home/.chezmoidata/packages.yaml` の 1 ファイルで管理する。
パッケージマネージャーは Windows が scoop、macOS / Linux が Homebrew。

```
dotfiles/
├── install.ps1 / install.sh          … 新しい PC で最初の 1 回だけ実行（git と chezmoi だけ入れる）
└── home/
    ├── .chezmoidata/
    │   └── packages.yaml             … インストールするものの一覧（ここだけ編集する）
    └── .chezmoiscripts/
        ├── run_onchange_before_install-packages-windows.ps1.tmpl  … 一覧を読んで scoop で入れる
        └── run_onchange_before_install-packages-unix.sh.tmpl      … 一覧を読んで brew で入れる
```

- `.chezmoidata/` と `.chezmoiscripts/` は chezmoi の特別なディレクトリで、`~` には配置されない。
- スクリプトは `run_onchange_` なので、描画結果（= パッケージ一覧）が変わったときだけ `chezmoi apply` で再実行される。
- 入っていないツールごとに `Install <名前>? [y/N]` と聞かれる。`y` でインストール、`n` か Enter でスキップして次のツールに進む。すでに入っているツールは聞かれない。
- スキップしたツールは、次に一覧が変わるまで聞かれない（chezmoi はスクリプトが実行済みだと記録するため）。後から入れたいときは `scoop install <名前>` / `brew install <名前>` で直接入れるか、`chezmoi state delete-bucket --bucket=entryState` で記録を消して `chezmoi apply` する。
- ターミナルがない環境（パイプ経由など）で実行したときは、何も入れずにスキップする。
- 各スクリプトは対象外の OS では空になり、実行されない。

### packages.yaml の書き方

| キー | 対象 OS | 書くもの |
| --- | --- | --- |
| `common` | すべて | scoop と Homebrew でパッケージ名が同じもの（git、neovim、eza など） |
| `scoop.buckets` | Windows | 追加する scoop の bucket（extras、nerd-fonts など） |
| `scoop.apps` | Windows | Windows だけで使うもの、または scoop での名前が違うもの（nodejs など）。bucket を明示するときは `bucket/app` と書く |
| `brew.formulae` | macOS / Linux | Homebrew での名前が違うもの（node、marp-cli など） |
| `brew.casks` | macOS のみ | GUI アプリやフォント（Linux の Homebrew では cask は使えない） |

### ツールを追加する

1. パッケージ名を調べる（`scoop search <名前>` / `brew search <名前>`）。
2. `packages.yaml` に追加する。
   - 両方で同じ名前なら `common` に書く。
   - 名前が違う、または片方の OS だけで使うなら、`scoop.apps` / `brew.formulae` / `brew.casks` にそれぞれ書く。
   - scoop で main 以外の bucket が必要なら、`scoop.buckets` にも追加する。
3. `chezmoi apply` を実行し、追加したツールの確認に `y` と答えてインストールする。
4. コミットして push する。他の PC では `git pull` してから `chezmoi apply` すると同じツールが入る。

### ツールを削除する

`packages.yaml` から消してもアンインストールはされない（`scoop uninstall <名前>` / `brew uninstall <名前>` で手動で消す）。
一覧から消しておくと、新しい PC には入らなくなる。

### 注意

- Windows で scoop 以外（winget など）で同じツールを入れていると、二重にインストールされる。scoop に統一する。
- `.ps1` のスクリプトは ASCII のみで書く（Windows PowerShell 5.1 は BOM なしのファイルを ANSI コードページで読むため）。日本語のコメントがある `home/dot_config/powershell/` の `.ps1` は BOM 付きの UTF-8 で保存する（BOM がないと 5.1 では構文エラーになり、プロファイルが読み込まれない）。CI の PSScriptAnalyzer が BOM のない `.ps1` を検出する。
- `home/.chezmoi.toml.tmpl` を変更したら `chezmoi init` を実行し直す（`.ps1` を実行する PowerShell の設定もここにある）。

## ライセンス

[MIT](LICENSE)。ただし他のプロジェクトから取り込んだファイル・元にしたファイルはそれぞれのライセンスに従う（一覧は [NOTICE](NOTICE)）。
