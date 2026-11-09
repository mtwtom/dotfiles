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

$OutputEncoding = [System.Text.UTF8Encoding]::new()
[Console]::InputEncoding = [System.Text.UTF8Encoding]::new()
[Console]::OutputEncoding = [System.Text.UTF8Encoding]::new()

function vf {
	vim (fzf)
}
function nvf {
	nvim (fzf)
}
