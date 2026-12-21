" ダーク系のカラースキームを使う
set background=dark

filetype plugin indent on
syntax enable

hi Normal ctermbg=NONE guibg=NONE
hi StatusLine term=bold ctermfg=black ctermbg=darkgreen
hi StatusLineNC term=bold ctermfg=black ctermbg=darkgray
hi VertSplit term=bold ctermfg=darkgray ctermbg=darkgray
hi Title term=bold ctermfg=black ctermbg=darkgreen
hi TabLine term=bold ctermfg=black ctermbg=darkgray
hi TabLineSel term=bold ctermfg=black ctermbg=darkgreen
hi TabLineFill term=bold ctermbg=black
hi Comment ctermfg=darkgreen
" Rust の /// などのドキュメントコメントも、ほかのコメントと同じ色にする。
hi! link SpecialComment Comment
hi LineNr ctermfg=darkgray
hi CursorColumn term=bold ctermfg=black ctermbg=darkgray
hi CursorLine ctermfg=black ctermbg=blue
hi CursorLineNr ctermfg=black ctermbg=darkgreen
hi Conditional ctermfg=cyan
hi Repeat ctermfg=cyan
hi Label ctermfg=cyan
hi Operator ctermfg=cyan
hi String ctermfg=brown
hi Character ctermfg=brown
hi Number ctermfg=brown
hi Boolean ctermfg=brown
hi Float ctermfg=brown
hi PreProc ctermfg=darkblue
hi cType ctermfg=blue
hi Visual ctermfg=black ctermbg=brown

hi StorageClass ctermfg=cyan
hi Statement ctermfg=cyan
hi Structure ctermfg=cyan

hi Search ctermbg=brown
hi Search ctermfg=black

