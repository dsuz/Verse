# Text が回文かどうか判定する。
# 回文の場合は成功、そうでない場合は失敗する。
# Text が 0 文字の場合は「回文ではない」と判定する。
# Text が 1 文字の場合は「回文である」と判定する。
IsPalindrome(Text: string)<decides><transacts>: void =
    Len := Text.Length
    Len > 0 # 0 文字は回文ではないと判定する
    HalfLen := Floor(Len / 2)

    for(I := 0..HalfLen - 1):
        Text[I] = Text[Len - 1 - I]

Main(Args: []string, Env: [string]string)<suspends>: void =
    TextList: []string = array:
        "aa"
        "level"
        "verse"
        "noon"
        "a"
        "" # これを array{} で書こうとしてもこのスタイルに変えられる

    for(Text: TextList):
        Message := "{Text}: " + if(IsPalindrome[Text]). "回文です" else "回文ではありません"
        Print(Message)
