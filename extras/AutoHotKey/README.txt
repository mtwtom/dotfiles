□Auto Hot Key エディタを変更する方法

1.レジストリエディタを開きます。スタートメニューの[ファイル名を指定して実行]をクリックし、regeditと入力して、Enterキーを押します。
2.フォルダHKEY_CLASSES_ROOT \ AutoHotkeyScript \ Shell \ Edit \ Commandまでスクロールします。
3.右ペインの（デフォルト）をダブルクリックします。
4.c：\ windows \ system32 \ notepad.exeをお好みのエディターに変更します。。PsPadを使用しています："c：\ Program Files \ PSPad editor \ PSPad.exe" "％1"（すべての引用符が含まれています）。「％1％が」 Windowsは、編集したいファイル名でそれを置き換えるため、重要です。
