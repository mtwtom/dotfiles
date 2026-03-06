" モード中に素早く<C-j>と入力した場合はESCとみなす "
noremap <C-j> <Esc>
inoremap <C-j> <Esc>

" Escの2回押しでハイライト消去
nnoremap <Esc><Esc> :nohlsearch<CR><ESC>

" Normalモード時にsを入力しても何もしない "
nnoremap s <Nop>
nnoremap H <Nop>
nnoremap J <Nop>
nnoremap K <Nop>
nnoremap L <Nop>

" 下のWindowにカーソルを移動 "
nnoremap sj <C-w>j

" 上のWindowにカーソルを移動 "
nnoremap sk <C-w>k

" 右のWindowにカーソルを移動 "
nnoremap sl <C-w>l

" 左のWindowにカーソルを移動 "
nnoremap sh <C-w>h
nnoremap sJ <C-w>J
nnoremap sK <C-w>K
nnoremap sL <C-w>L
nnoremap sH <C-w>H

" 右のタブに移動 "
nnoremap sn gt

" 左のタブに移動 "
nnoremap sp gT
nnoremap sr <C-w>r
nnoremap s= <C-w>=
nnoremap sw <C-w>w
nnoremap so <C-w>_<C-w>|
nnoremap sO <C-w>=
nnoremap sN :<C-u>bn<CR>
nnoremap sP :<C-u>bp<CR>

" 新しいタブを作成 "
nnoremap st :<C-u>tabnew<CR>
"nnoremap sT :<C-u>Unite tab<CR>

" Windowを横に分割 "
nnoremap ss :<C-u>sp<CR>

" Windowを縦に分割 "
nnoremap sv :<C-u>vs<CR>

" Windowを閉じる"
nnoremap sq :<C-u>q<CR>
nnoremap sQ :<C-u>bd<CR>
nnoremap sb :<C-u>Unite buffer_tab -buffer-name=file<CR>
nnoremap sB :<C-u>Unite buffer -buffer-name=file<CR>
nnoremap <C-z> :<C-u>undo<CR>

" 数字のインクリメントとデクリメントを分かりやすく"
nnoremap + <C-a>
nnoremap - <C-x>

" Shift + 矢印でウィンドウサイズを変更"
nnoremap <S-Left> <C-w><<CR>
nnoremap <S-Right> <C-w>><CR>
nnoremap <S-Up> <C-w>-<CR>
nnoremap <S-Down> <C-w>+<CR>
nnoremap H <C-w><<CR>
nnoremap L <C-w>><CR>
nnoremap K <C-w>-<CR>
nnoremap J <C-w>+<CR>

" C言語の括弧とクォーテーションの自動補完
inoremap { {}<LEFT>
inoremap [ []<LEFT>
inoremap ( ()<LEFT>
inoremap " ""<LEFT>
inoremap ' ''<LEFT>
inoremap < <><LEFT>

"---------------------------------------------------------------
" insert mode like emace
"---------------------------------------------------------------
""inoremap <C-p> <Up>
""inoremap <C-n> <Down>
inoremap <C-b> <left>
inoremap <C-f> <right>
inoremap <C-a> <Home>
inoremap <C-e> <End>
inoremap <C-d> <Del>
inoremap <C-h> <BS>

"---------------------------------------------------------------
" GNU GLOBAL(gtags)
"---------------------------------------------------------------
" Ctrl-q 検索結果Windowを閉じる "
nnoremap <C-q> <C-w><C-w><C-w>q

" Ctrl-g ソースコードの grep "
nnoremap <C-g> :Gtags -g

" Ctrl-l このファイルの関数一覧 "
nnoremap <C-l> :Gtags -f %<CR>

" Ctrl-j カーソル以下の定義元を探す "
nnoremap <C-j> :Gtags <C-r><C-w><CR>

" Ctrl-k カーソル以下の使用箇所を探す "
nnoremap <C-k> :Gtags -r <C-r><C-w><CR>

" Ctrl-n 次の検索結果へジャンプする "
nnoremap <C-n> :cn<CR>

" Ctrl-p 前の検索結果へジャンプする "
nnoremap <C-p> :cp<CR>

nnoremap <C-e> :NERDTreeToggle<CR>
