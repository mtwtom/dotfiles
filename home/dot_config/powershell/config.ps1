$OutputEncoding = [System.Text.UTF8Encoding]::new()
[Console]::InputEncoding = [System.Text.UTF8Encoding]::new()
[Console]::OutputEncoding = [System.Text.UTF8Encoding]::new()

# プロンプト: ホームディレクトリを ~ で表示し、入力は次の行から行う
function prompt {
    $path = $PWD.Path -replace ('^' + [regex]::Escape($HOME) + '(?=\\|$)'), '~'
    "PS $path`n> "
}

# 2行プロンプトをPSReadLineの再描画で崩さないための指定
Set-PSReadLineOption -ExtraPromptLineCount 1

# eza: テーマ (theme.yml) を ~/.config/eza から読ませる
$env:EZA_CONFIG_DIR = "$HOME\.config\eza"

# zoxide: z / zi でディレクトリ移動（promptの定義より後で読み込む）
if (Get-Command zoxide -ErrorAction SilentlyContinue) {
    Invoke-Expression (& { (zoxide init powershell | Out-String) })
}
