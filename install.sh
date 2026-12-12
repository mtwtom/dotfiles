#!/bin/bash
# 新しい macOS / Linux の PC の初期セットアップ: Homebrew → git, chezmoi → dotfiles をクローン → chezmoi apply。
# CLI ツール本体は chezmoi apply のときに入る（home/.chezmoiscripts）。
#
#   bash -c "$(curl -fsSL https://raw.githubusercontent.com/mtwtom/dotfiles/main/install.sh)"
set -euo pipefail

repo=https://github.com/mtwtom/dotfiles.git
dotfiles="$HOME/ghq/github.com/mtwtom/dotfiles"

info() { printf '==> %s\n' "$*"; }

load_brew() {
  for brew in /opt/homebrew/bin/brew /usr/local/bin/brew /home/linuxbrew/.linuxbrew/bin/brew; do
    if [ -x "$brew" ]; then
      eval "$("$brew" shellenv)"
      return 0
    fi
  done
  return 1
}

# 1. Homebrew の前提パッケージ（Linux）
if [ "$(uname -s)" = Linux ]; then
  if command -v apt-get >/dev/null 2>&1; then
    info "Homebrew の前提パッケージを入れる（apt）"
    sudo apt-get update
    sudo apt-get install -y build-essential procps curl file git
  elif command -v dnf >/dev/null 2>&1; then
    info "Homebrew の前提パッケージを入れる（dnf）"
    sudo dnf group install -y development-tools
    sudo dnf install -y procps-ng curl file git
  else
    echo "apt / dnf がないので、Homebrew の前提パッケージは手動で入れる:" >&2
    echo "https://docs.brew.sh/Homebrew-on-Linux#requirements" >&2
  fi
fi

# 2. Homebrew
if ! command -v brew >/dev/null 2>&1 && ! load_brew; then
  info "Homebrew を入れる"
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  load_brew
fi

# 3. git と chezmoi
command -v git >/dev/null 2>&1 || brew install git
command -v chezmoi >/dev/null 2>&1 || brew install chezmoi

# 4. クローン（場所は home/.chezmoi.toml.tmpl で固定している）
if [ ! -d "$dotfiles" ]; then
  info "$repo をクローンする"
  git clone "$repo" "$dotfiles"
fi

# 5. 設定ファイルを生成し、パッケージを入れてファイルを配置する
info "chezmoi init --apply"
chezmoi init --apply --source "$dotfiles"

cat <<EOF

完了。zsh では配置した ~/.zshrc が brew を PATH に通す。
zsh 以外のシェルを使う場合は、その設定に次の行を追加する:
  eval "\$($(command -v brew) shellenv)"
EOF
