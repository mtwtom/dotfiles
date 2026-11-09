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
