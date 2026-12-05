# Value に含まれる値がすべて正の整数 => 成功, ひとつでも0以下の値が含まれる => 失敗
AllPositive(Values:[]int)<decides><transacts>:void =
    for (Value : Values). Value > 0 # Value が0以下の時に失敗する

AnyNegative(Values:[]int)<decides><transacts>:void =
    not (for (Value : Values) { Value >= 0 } <# Value が0未満の時に失敗する #>)

Main(Args:[]string, Env:[string]string)<suspends>:void =
    DataArray := array{array{3, 1, 4}, array{3, 0, 4}, array{3, -1, 4}}

    for (Data : DataArray):
        var Message:string = "["
        
        for (I -> Elem : Data):
            if (I = 0):
                set Message += "{Elem}"
            else:
                set Message += ", {Elem}"

        set Message += "] "
        set Message += "すべて正 "
        set Message += if (AllPositive[Data]) { "はい" } else { "いいえ" }
        set Message += " / 負を含む "
        set Message += if (AnyNegative[Data]) { "はい" } else { "いいえ" }
        Print(Message)
