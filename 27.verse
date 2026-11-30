Main(Args:[]string, Env:[string]string)<suspends>:void =
    Values:[]?int = array{option{3}, false, option{5}, false, option{2}}
    var Total:int = 0
    var Count:int = 0

    for (MaybeN : Values, N := MaybeN?):
        set Total += N
        set Count += 1

    Print("合計は {Total} で、値が入っていたのは {Count} 個です")
    Print("値が入っていた個数を数えるには {(for (MaybeN: Values, MaybeN?){}).Length} でもできます")