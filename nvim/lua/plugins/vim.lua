-- vimrc の vim-plug で使っているプラグイン。
-- x-motemen/ghq は Vim プラグインではなく CLI ツールなので含めない。
-- preservim/nerdtree は Neovim では Explorer を使うので含めない。
return {
  { "junegunn/fzf", lazy = false },
  { "aklt/plantuml-syntax", lazy = false },
}
