" Mtwtheme: Vim 用のカラースキーム。
" Neovim の mtwnight（~/.config/nvim/colors/mtwnight.lua）と同じ色にしている。色を変えるときは両方を直す。
"
" 端末では 256 色の番号（ctermfg / ctermbg）で表示する。0〜15 の実際の色は端末の設定で決まる。
" GVim 用の guifg / guibg には、WezTerm の標準パレットで表示されるのと同じ色を書いている。
"
"   番号  色        名前
"   0     #000000   black
"   1     #cc5555   darkred
"   2     #55cc55   darkgreen
"   4     #5455cb   darkblue
"   5     #cc55cc   darkmagenta
"   6     #7acaca   darkcyan
"   7     #cccccc   lightgray
"   9     #ff5555   red
"   11    #ffff55   yellow
"   12    #5555ff   blue
"   13    #ff55ff   magenta
"   14    #55ffff   cyan
"   15    #ffffff   white
"   81    #5fd7ff
"   121   #87ffaf
"   130   #af5f00   brown
"   159   #afffff
"   224   #ffd7d7
"   242   #6c6c6c   darkgray
"   248   #a8a8a8

set background=dark
hi clear
if exists('syntax_on')
	syntax reset
endif
let g:colors_name = 'Mtwtheme'

" 端末では背景を透過し、文字色も端末の設定に任せる。GVim では WezTerm の背景色・文字色に合わせる。
hi Normal ctermfg=NONE ctermbg=NONE guifg=#b2b2b2 guibg=#060618

"-------------------------------------------------------------------
"　画面の部品
"-------------------------------------------------------------------
hi StatusLine term=bold cterm=bold,reverse ctermfg=0 ctermbg=2 gui=bold,reverse guifg=#000000 guibg=#55cc55
hi StatusLineNC term=bold cterm=reverse ctermfg=0 ctermbg=242 gui=reverse guifg=#000000 guibg=#6c6c6c
hi StatusLineTerm term=bold,reverse cterm=bold ctermfg=0 ctermbg=121 gui=bold guifg=#000000 guibg=#87ffaf
hi StatusLineTermNC term=reverse ctermfg=0 ctermbg=121 guifg=#000000 guibg=#87ffaf
hi VertSplit term=bold cterm=reverse ctermfg=242 ctermbg=242 gui=reverse guifg=#6c6c6c guibg=#6c6c6c
hi Title term=bold ctermfg=0 ctermbg=2 guifg=#000000 guibg=#55cc55
hi TabLine term=bold cterm=underline ctermfg=0 ctermbg=242 gui=underline guifg=#000000 guibg=#6c6c6c
hi TabLineSel term=bold cterm=bold ctermfg=0 ctermbg=2 gui=bold guifg=#000000 guibg=#55cc55
" reverse で文字色と背景色が入れ替わるので、背景は Normal の文字色になる。
hi TabLineFill term=bold cterm=reverse ctermbg=0 gui=reverse guibg=#000000
hi LineNr term=underline ctermfg=242 guifg=#6c6c6c
hi CursorColumn term=bold ctermfg=0 ctermbg=242 guifg=#000000 guibg=#6c6c6c
hi CursorLine term=underline cterm=underline ctermfg=0 ctermbg=12 gui=underline guifg=#000000 guibg=#5555ff
hi CursorLineNr term=bold cterm=underline ctermfg=0 ctermbg=2 gui=underline guifg=#000000 guibg=#55cc55
hi ColorColumn term=reverse ctermbg=1 guibg=#cc5555
hi SignColumn term=standout ctermfg=14 ctermbg=242 guifg=#55ffff guibg=#6c6c6c
hi FoldColumn term=standout ctermfg=14 ctermbg=242 guifg=#55ffff guibg=#6c6c6c
hi Folded term=standout ctermfg=14 ctermbg=242 guifg=#55ffff guibg=#6c6c6c
hi Conceal ctermfg=7 ctermbg=242 guifg=#cccccc guibg=#6c6c6c
hi NonText term=bold ctermfg=12 guifg=#5555ff
hi EndOfBuffer term=bold ctermfg=12 guifg=#5555ff
hi SpecialKey term=bold ctermfg=81 guifg=#5fd7ff
hi Directory term=bold ctermfg=159 guifg=#afffff
hi MatchParen term=reverse ctermbg=6 guibg=#7acaca
hi Visual term=reverse ctermfg=0 ctermbg=130 guifg=#000000 guibg=#af5f00
hi VisualNOS term=bold,underline cterm=bold,underline gui=bold,underline
hi Search term=reverse ctermfg=0 ctermbg=130 guifg=#000000 guibg=#af5f00
hi CurSearch term=reverse ctermfg=0 ctermbg=130 guifg=#000000 guibg=#af5f00
hi IncSearch term=reverse cterm=reverse gui=reverse
hi QuickFixLine term=reverse ctermfg=0 ctermbg=130 guifg=#000000 guibg=#af5f00
hi WildMenu term=standout ctermfg=0 ctermbg=11 guifg=#000000 guibg=#ffff55
hi Pmenu ctermfg=0 ctermbg=13 guifg=#000000 guibg=#ff55ff
hi PmenuSel ctermfg=242 ctermbg=0 guifg=#6c6c6c guibg=#000000
hi PmenuSbar ctermbg=248 guibg=#a8a8a8
hi PmenuThumb ctermbg=15 guibg=#ffffff
hi ToolbarLine term=underline ctermbg=242 guibg=#6c6c6c
hi ToolbarButton cterm=bold ctermfg=0 ctermbg=7 gui=bold guifg=#000000 guibg=#cccccc

"-------------------------------------------------------------------
"　メッセージ
"-------------------------------------------------------------------
hi ErrorMsg term=standout ctermfg=15 ctermbg=1 guifg=#ffffff guibg=#cc5555
hi WarningMsg term=standout ctermfg=224 guifg=#ffd7d7
hi MoreMsg term=bold ctermfg=121 guifg=#87ffaf
hi ModeMsg term=bold cterm=bold gui=bold
hi Question term=standout ctermfg=121 guifg=#87ffaf

"-------------------------------------------------------------------
"　差分・スペルチェック
"-------------------------------------------------------------------
hi DiffAdd term=bold ctermbg=4 guibg=#5455cb
hi DiffChange term=bold ctermbg=5 guibg=#cc55cc
hi DiffDelete term=bold ctermfg=12 ctermbg=6 guifg=#5555ff guibg=#7acaca
hi DiffText term=reverse cterm=bold ctermbg=9 gui=bold guibg=#ff5555
hi SpellBad term=reverse ctermbg=9 gui=undercurl guisp=#ff5555
hi SpellCap term=reverse ctermbg=12 gui=undercurl guisp=#5555ff
hi SpellRare term=reverse ctermbg=13 gui=undercurl guisp=#ff55ff
hi SpellLocal term=underline ctermbg=14 gui=undercurl guisp=#55ffff

"-------------------------------------------------------------------
"　構文
"-------------------------------------------------------------------
hi Comment term=bold ctermfg=2 guifg=#55cc55
" Rust の /// などのドキュメントコメントも、ほかのコメントと同じ色にする。
hi! link SpecialComment Comment
hi Constant term=underline ctermfg=13 guifg=#ff55ff
hi String ctermfg=130 guifg=#af5f00
hi Character ctermfg=130 guifg=#af5f00
hi Number ctermfg=130 guifg=#af5f00
hi Boolean ctermfg=130 guifg=#af5f00
hi Float ctermfg=130 guifg=#af5f00
hi Identifier term=underline cterm=bold ctermfg=14 gui=bold guifg=#55ffff
hi! link Function Identifier
hi Statement term=bold ctermfg=14 guifg=#55ffff
hi Conditional ctermfg=14 guifg=#55ffff
hi Repeat ctermfg=14 guifg=#55ffff
hi Label ctermfg=14 guifg=#55ffff
hi Operator ctermfg=14 guifg=#55ffff
hi! link Keyword Statement
hi! link Exception Statement
hi PreProc term=underline ctermfg=4 guifg=#5455cb
hi! link Include PreProc
hi! link Define PreProc
hi! link Macro PreProc
hi! link PreCondit PreProc
hi Type term=underline ctermfg=121 guifg=#87ffaf
hi StorageClass ctermfg=14 guifg=#55ffff
hi Structure ctermfg=14 guifg=#55ffff
hi! link Typedef Type
hi Special term=bold ctermfg=224 guifg=#ffd7d7
hi! link SpecialChar Special
hi! link Tag Special
hi! link Delimiter Special
hi! link Debug Special
hi Underlined term=underline cterm=underline ctermfg=81 gui=underline guifg=#5fd7ff
hi Ignore ctermfg=0 guifg=#000000
hi Error term=reverse ctermfg=15 ctermbg=9 guifg=#ffffff guibg=#ff5555
hi Todo term=standout ctermfg=0 ctermbg=11 guifg=#000000 guibg=#ffff55

" C の int や char などの組み込み型
hi cType ctermfg=12 guifg=#5555ff
