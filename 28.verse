FindIndex(Values:[]int, Target:int)<decides><transacts>:int =
    Matches := for (Index -> Value : Values, Value = Target):
        Index
    Matches[0]

Main(Args:[]string, Env:[string]string)<suspends>:void =
    Arr := array{4, 8, 15, 16, 23, 42}
    Targets := array{15, 42, 7}

    for (Item : Targets):
        if (Index := FindIndex[Arr, Item]):
            Print("{Item} は {Index} 番目にあります")
        else:
            Print("{Item} は見つかりません")
