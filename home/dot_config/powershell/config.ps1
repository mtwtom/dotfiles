$OutputEncoding = [System.Text.UTF8Encoding]::new()
[Console]::InputEncoding = [System.Text.UTF8Encoding]::new()
[Console]::OutputEncoding = [System.Text.UTF8Encoding]::new()

# プロンプト: ホームディレクトリを ~ で表示し、入力は次の行から行う
# OSC 133（シェル統合）でプロンプトの始まり (A) と入力の始まり (B) を端末に知らせる。
# WezTerm のコピーモードの [ ] z や Alt+[ Alt+] はこの印を頼りに動く。
# 印は対応している端末（WezTerm、Windows Terminal）でだけ出す。
# 単独のコンソールウィンドウ (conhost) では ]133;A のような文字として見えることがあるため。
$global:__UseOsc133 = ($env:TERM_PROGRAM -eq 'WezTerm') -or [bool]$env:WT_SESSION

function prompt {
    $path = $PWD.Path -replace ('^' + [regex]::Escape($HOME) + '(?=\\|$)'), '~'
    if ($global:__UseOsc133) {
        $esc = [char]27
        "$esc]133;A$esc\PS $path`n> $esc]133;B$esc\"
    } else {
        "PS $path`n> "
    }
}

# 入力を確定したら、コマンドの出力の始まり (OSC 133 C) を知らせる。
# これがないと入力ゾーンが出力の終わりまで続いてしまう。
# . $PROFILE で読み直したときにラッパー自身を「元の関数」として保存すると無限に呼び合うので、保存は 1 回だけにする。
if ($global:__UseOsc133 -and -not $global:__OriginalPSConsoleHostReadLine -and (Get-Command PSConsoleHostReadLine -ErrorAction SilentlyContinue)) {
    $global:__OriginalPSConsoleHostReadLine = $function:PSConsoleHostReadLine
    function global:PSConsoleHostReadLine {
        $line = $global:__OriginalPSConsoleHostReadLine.Invoke()
        [Console]::Write("$([char]27)]133;C$([char]27)\")
        $line
    }
}

# 2行プロンプトをPSReadLineの再描画で崩さないための指定
Set-PSReadLineOption -ExtraPromptLineCount 1

# eza: テーマ (theme.yml) を ~/.config/eza から読ませる
$env:EZA_CONFIG_DIR = "$HOME\.config\eza"

# yazi: ファイル種別の判定に Git for Windows 付属の file.exe を使う
$yaziFile = "$env:USERPROFILE\scoop\apps\git\current\usr\bin\file.exe"
if (Test-Path $yaziFile) { $env:YAZI_FILE_ONE = $yaziFile }

# zoxide: z / zi でディレクトリ移動（promptの定義より後で読み込む）
if (Get-Command zoxide -ErrorAction SilentlyContinue) {
    Invoke-Expression (& { (zoxide init powershell | Out-String) })
}
