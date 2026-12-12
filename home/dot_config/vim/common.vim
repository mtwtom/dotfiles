" Vim と Neovim で意味が同じ設定だけを置く。
" 片方でしか使わない設定は vimrc または nvim/init.lua に書く。
scriptencoding utf-8

runtime keymap/keymap.vim
" :Gtags を定義する。autoload/ にあるが、autoload 関数を持たないので明示的に読み込む。
runtime autoload/gtags.vim

set relativenumber

" ファイルを上書きする前にバックアップを作ることを無効化
set nowritebackup
set nobackup


" vimの矩形選択で文字がなくても右へ進める
set virtualedit=block

" 挿入モードでバックスペースで削除できるようにする
set backspace=indent,eol,start

" 全角文字専用の設定
""set ambiwidth=double
" wildmenuオプションを有効(vimバーからファイルを選択できる)
set wildmenu
"-------------------------------------------------------------------
"　検索
"-------------------------------------------------------------------
" 検索するときに大文字小文字を区別しない
set ignorecase

" ただし検索語に大文字が含まれていれば区別する（ignorecase と組み合わせて使う）
set smartcase

" 検索がファイル末尾まで進んだら、ファイル先頭から再び検索
set wrapscan

" インクリメンタル検索(検索ワードの最初の文字を入力した時点で検索が開始)
set incsearch

" 検索結果をハイライト表示
set hlsearch

"-------------------------------------------------------------------
" 編集設定
"-------------------------------------------------------------------

" 新しい行を挿入したとき、新しい行のインデントを現在行と同じくする
set autoindent

" エラーメッセージの表示時にビープを鳴らさない
set noerrorbells

" Windowsでパスの区切り文字をスラッシュで扱う
set shellslash

" 対応する括弧やブレースを表示
set showmatch matchtime=1

" インデント方法の変更
set cinoptions+=:0

" ウィンドウの右下にまだ実行していない入力中のコマンドを表示
set showcmd

" カーソルがある画面上の行をursorLineで強調する。
set cursorline
augroup CursorLineOnlyActiveWindow
	autocmd!
	autocmd VimEnter,WinEnter,BufWinEnter * setlocal cursorline
	autocmd WinLeave * setlocal nocursorline
augroup END

" 省略されずに表示
set display=lastline

" タブ文字をで表示し、行末に$で表示(nolistで非表示)
set list

" 行末のスペースを可視化
set listchars=tab:^\ ,trail:~

" コマンド欄の履歴を10000件保存する
set history=10000

" 入力モードでtabキー押下時に半角スペースを挿入
"set expandtab

" 入力モードでtabキー押下時に半角スペースを挿入しない
set noexpandtab

" インデント幅
set shiftwidth=4

" tabキー押下時に挿入される文字幅を指定
set softtabstop=4

" ファイル内にあるタブ文字の表示幅
set tabstop=4

" 対応する括弧を強調表示
set showmatch

" 開業時に入力された行の末尾に合わせて次の行のインデントを増減する
set smartindent

" スワップファイルを作成しない
set noswapfile

" 検索にマッチした行以外を折りたたむ(フォールドする)機能
set nofoldenable

" タイトルを表示
set title

" 行番号の表示
set number

" 行の自動改行禁止
set textwidth=0

" コマンドの一部を画面の最下行に表示する。
" 行の折り返し表示しない。
set nowrap

" 行の折り返し表示をする。
"set wrap

"" カーソル位置のカラムの背景色を変える
""set cursorcolumn

" auto comment off
augroup auto_comment_off
        autocmd!
        autocmd BufEnter * setlocal formatoptions-=r
        autocmd BufEnter * setlocal formatoptions-=o
augroup END

" HTML/XML閉じタグ自動補完
augroup MyXML
        autocmd!
        autocmd Filetype xml inoremap <buffer> </ </<C-x><C-o>
        autocmd Filetype html inoremap <buffer> </ </<C-x><C-o>
augroup END

" grepで自動的にquickfix-windowを開く
augroup grep_cwindow
	autocmd!
	autocmd QuickFixCmdPost *grep* cwindow
augroup END

"---------------------------------------------------------------
" 永続的Undoを有効にする"
"---------------------------------------------------------------
" Neovim は既定の undodir (stdpath('state')/undo) を自動で作るので、Vim だけ場所を決める。
" Vim は undodir が無いと黙って保存しないので、先に作っておく。
if has('persistent_undo')
  if !has('nvim')
    set undodir=~/.vim/undo
    if !isdirectory(expand(&undodir))
      call mkdir(expand(&undodir), 'p')
    endif
  endif
  set undofile
endif
"call submode#enter_with('bufmove', 'n', '', 's>', '<C-w>>')
"call submode#enter_with('bufmove', 'n', '', 's<', '<C-w><')
"call submode#enter_with('bufmove', 'n', '', 's+', '<C-w>+')
"call submode#enter_with('bufmove', 'n', '', 's-', '<C-w>-')
"call submode#map('bufmove', 'n', '', '>', '<C-w>>')
"call submode#map('bufmove', 'n', '', '<', '<C-w><')
"call submode#map('bufmove', 'n', '', '+', '<C-w>+')
"call submode#map('bufmove', 'n', '', '-', '<C-w>-')

"virtualモードの時にスターで選択位置のコードを検索するようにする"
xnoremap * :<C-u>call <SID>VSetSearch()<CR>/<C-R>=@/<CR><CR>
xnoremap # :<C-u>call <SID>VSetSearch()<CR>?<C-R>=@/<CR><CR>
function! s:VSetSearch()
  let temp = @s
  norm! gv"sy
  let @/ = '\V' . substitute(escape(@s, '/\'), '\n', '\\n', 'g')
  let @s = temp
endfunction

" コマンド欄モードでTabキーによるファイル名補完を有効にする
set wildmenu wildmode=list:longest,full

" マウスの入力を受け付ける"
set mouse=a

" 行頭行末の左右移動で行を跨ぐ"
set whichwrap=b,s,h,l,<,>,[,]

" カーソルが何行目の何列目に置かれているかを表示する"
set ruler

"---------------------------------------------------------------
" ctag
"---------------------------------------------------------------
set tags=./tags;,tags;

"===================================================================
" PlantUML
"===================================================================
" -----------------------------
" PlantUMLでPNG/SVG生成キーバインド
" -----------------------------
augroup plantuml_keymap
  autocmd!
  autocmd FileType plantuml nnoremap <buffer> <F1> :PumlPng<CR>
  autocmd FileType plantuml nnoremap <buffer> <F2> :PumlSvg<CR>
augroup END

" -----------------------------
" PlantUML :make → 生成 → 自動で開く（Windows向け）
" -----------------------------
augroup plantuml_make_open
  autocmd!
  autocmd FileType plantuml command! -buffer PumlPng call s:PlantUmlMakeAndOpen('png')
  autocmd FileType plantuml command! -buffer PumlSvg call s:PlantUmlMakeAndOpen('svg')
augroup END

" 既定アプリで開く（Windows cmd.exe 用・shellescape 不使用）
function! s:OpenWithDefaultApp(path) abort
  " / → \ に変換
  let l:winpath = tr(a:path, '/', '\')
  if !filereadable(l:winpath)
    echohl ErrorMsg
    echom '[PlantUML] 出力ファイルが見つかりません: ' . l:winpath
    echohl None
    return
  endif
  " ★重要★ shellescape() は使わない
  " cmd.exe の start は "" をタイトルとして要求する
  execute 'silent! !cmd.exe /c start "" "' . l:winpath . '"'
endfunction

" make で生成してから、生成物を開く
function! s:PlantUmlMakeAndOpen(ext) abort

  " 1) 形式で makeprg を切替（PlantUML CLIの形式指定: -tsvg など）[3](https://dev.classmethod.jp/articles/shuntaka-asciidoc-denops-hono/)
  if a:ext ==# 'svg'
    execute 'setlocal makeprg=plantuml\ -tsvg\ %'
  else
    execute 'setlocal makeprg=plantuml\ %'
  endif

  " 2) 生成（:make は makeprg を実行する）[2](https://qiita.com/taketin/items/5cc7ff13b32492d9e2ad)
  silent make

  " 3) エラーがあれば quickfix を開いて終了（開かない）
  if len(getqflist()) > 0
    copen
    echohl ErrorMsg | echom '[PlantUML] 生成エラーのため画像は開きません（quickfix参照）' | echohl None
    return
  endif

  " 4) 出力ファイル（同じフォルダ・同名）
  let l:out = expand('%:p:r') . '.' . a:ext

  " 5) 既定アプリで開く
  call s:OpenWithDefaultApp(l:out)
endfunction

"===================================================================
" Marp export key bindings
"===================================================================
function! s:MarpExport(opts, ext) abort
  update
  " shellslash が有効だと shellescape() が単一引用符を使い、cmd.exe では
  " パスとして解釈されない。shellslash は Windows 版にしかない。
  let l:has_ssl = exists('+shellslash')
  if l:has_ssl
    let l:ssl = &shellslash
    set noshellslash
  endif
  try
    let l:src = shellescape(expand('%:p'))
    let l:dst = shellescape(expand('%:p:r') . a:ext)
  finally
    if l:has_ssl
      let &shellslash = l:ssl
    endif
  endtry
  silent execute '!marp ' . a:opts . ' ' . l:src . ' -o ' . l:dst
  let l:status = v:shell_error
  " Vim は :silent ! の後に画面の再描画が必要
  redraw!
  if l:status != 0
    echohl ErrorMsg
    echomsg 'marp failed: exit ' . l:status
    echohl None
  endif
endfunction

"PDF出力: <Leader> m p"
nnoremap <silent> <leader>mp :<C-u>call <SID>MarpExport('--pdf', '.pdf')<CR>

"PPTX出力: <Leader> m x"
nnoremap <silent> <leader>mx :<C-u>call <SID>MarpExport('--pptx', '.pptx')<CR>

"HTML出力: <Leader> m h"
nnoremap <silent> <leader>mh :<C-u>call <SID>MarpExport('', '.html')<CR>
