$CONFIG = "$env:USERPROFILE\.config"
$ONEDRIVE = "$env:USERPROFILE\OneDrive"
$VIMRC = "$env:USERPROFILE\.config\vim"
$WEZTERM = "$env:USERPROFILE\.config\wezterm"

Set-Alias -Name g -Value git
Set-Alias -Name v -Value vim
# nv is a built-in read-only alias of New-Variable, so -Force is required
Set-Alias -Name nv -Value nvim -Force
Set-Alias -Name ai -Value claude

function ..  { Set-Location .. }
function ... { Set-Location ../.. }
function .... { Set-Location ../../.. }
function vf { vim (fzf) }
function nvf { nvim (fzf) }
function wslu { wsl -d ubuntu }
function tags { rm GPATH | rm GRTAGS |rm GTAGS | rm tags | gtags -v | ctags -R }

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

# 履歴をfzfで検索して実行(Ctrl+r)
function Invoke-HistoryFzf {
	$hist = (Get-PSReadLineOption).HistorySavePath
	if (Test-Path $hist) {
		$cmd = Get-Content $hist | fzf --tac
		if ($cmd) { Invoke-Expression $cmd }
	}
}

Set-PSReadLineKeyHandler -Chord 'Ctrl+r' -ScriptBlock {
	Invoke-HistoryFzf
}

function fd {
	$dir = Get-ChildItem -Directory -Recurse -ErrorAction SilentlyContinue |
			Select-Object -ExpandProperty FullName |
			fzf

	if($dir) {
		Set-Location $dir
	}
}

