$CONFIG = "$env:USERPROFILE\.config"
$ONEDRIVE = "$env:USERPROFILE\OneDrive"
$VIMRC = "$env:USERPROFILE\.config\vim"
$WEZTERM = "$env:USERPROFILE\.config\wezterm"

Set-Alias -Name g -Value git
Set-Alias -Name v -Value vim
# nv is a built-in alias of New-Variable. Windows PowerShell 5.1 defines it as AllScope,
# which Set-Alias -Force cannot overwrite, so remove it first.
Remove-Item Alias:nv -Force -ErrorAction SilentlyContinue
Set-Alias -Name nv -Value nvim
Set-Alias -Name ai -Value claude

# ls is a built-in alias of Get-ChildItem, and aliases win over functions, so remove it first.
Remove-Item Alias:ls -Force -ErrorAction SilentlyContinue
function ls { eza -la --icons @args }
Remove-Item Alias:tree -Force -ErrorAction SilentlyContinue
function tree { eza --tree --level=2 --icons @args }

function ..  { Set-Location .. }
function ... { Set-Location ../.. }
function .... { Set-Location ../../.. }
function vf { vim (fzf) }
function nvf { nvim (fzf) }
function wslu { wsl -d ubuntu }

# yazi を起動し、終了時にそのディレクトリへ移動する
function y {
	$tmp = (New-TemporaryFile).FullName
	yazi @args --cwd-file="$tmp"
	$cwd = Get-Content -Path $tmp -Encoding UTF8
	if (-not [String]::IsNullOrEmpty($cwd) -and $cwd -ne $PWD.Path) {
		Set-Location -LiteralPath (Resolve-Path -LiteralPath $cwd).Path
	}
	Remove-Item -Path $tmp
}

# gtags と ctags のタグファイルを作り直す（順番に実行する）
function tags {
	Remove-Item GPATH, GRTAGS, GTAGS, tags -ErrorAction SilentlyContinue
	gtags -v
	ctags -R
}

# =============================================================
# ghq + fzf
# =============================================================
# ghq管理リポジトリへ移動してlsを実行(Ctrl + g)
function Invoke-GhqFzfCd {
	$path = ghq list -p | fzf
	if (-not $path) { return }

	$cmd = "Set-Location -LiteralPath '$path'; Get-ChildItem -Force"

	[Microsoft.PowerShell.PSConsoleReadLine]::RevertLine()
	[Microsoft.PowerShell.PSConsoleReadLine]::Insert($cmd)
	[Microsoft.PowerShell.PSConsoleReadLine]::AcceptLine()
}

Set-PsReadLineKeyHandler -Chord 'Ctrl+g' -ScriptBlock {
	Invoke-GhqFzfCd
}

# 履歴をfzfで検索して入力行に入れる(Ctrl+r)
# 実行はせず入力行に置くので、編集してから Enter で実行でき、実行したコマンドは履歴にも残る。
function Invoke-HistoryFzf {
	$hist = (Get-PSReadLineOption).HistorySavePath
	if (-not (Test-Path $hist)) { return }

	$cmd = Get-Content $hist | fzf --tac
	if (-not $cmd) { return }

	[Microsoft.PowerShell.PSConsoleReadLine]::RevertLine()
	[Microsoft.PowerShell.PSConsoleReadLine]::Insert($cmd)
}

Set-PSReadLineKeyHandler -Chord 'Ctrl+r' -ScriptBlock {
	Invoke-HistoryFzf
}

# fzf でサブディレクトリを選んで移動する（fd.exe と名前がぶつからないよう fcd）
function fcd {
	$dir = Get-ChildItem -Directory -Recurse -ErrorAction SilentlyContinue |
			Select-Object -ExpandProperty FullName |
			fzf

	if($dir) {
		Set-Location $dir
	}
}

