# PSScriptAnalyzer の設定。CI（.github/workflows/lint.yml）で使う。
# 除外するのは、対話用のスクリプトやプロファイルとして意図的に使っているものだけ。
@{
    Severity     = @('Error', 'Warning')
    ExcludeRules = @(
        # インストールの進み具合を画面に出すため
        'PSAvoidUsingWriteHost'
        # zoxide init と scoop のインストーラーの実行に必要
        'PSAvoidUsingInvokeExpression'
        # PSConsoleHostReadLine をラップして OSC 133 を出すのに必要
        'PSAvoidGlobalVars'
        # aliases.ps1 の $CONFIG などはシェルで手で使う変数
        'PSUseDeclaredVarsMoreThanAssignments'
        # pwsh 用のファイルは .gitattributes で BOM なし UTF-8 (LF) にそろえている
        'PSUseBOMForUnicodeEncodedFile'
        # 関数名の複数形（Install-Packages など）は許す
        'PSUseSingularNouns'
    )
}
