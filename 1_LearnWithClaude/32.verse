int_stack := class:
    var Items:[]int = array{}

    Push(X:int):int_stack =
        set Items = Items + array{X}
        Self

    Pop()<decides><transacts>:int =
        Result := Peek[]
        Sliced := Items.Slice[0, Items.Length - 1] # 第2引数は exclusive
        set Items = Sliced
        Result
    
    Peek()<decides><transacts>:int =
        LastIndex := Items.Length - 1
        Items[LastIndex]

Main(Args:[]string, Env:[string]string)<suspends>:void =
    Stack:int_stack = int_stack{}
    Stack.Push(1).Push(2).Push(3)
    
    if(Item := Stack.Peek[]):
        Print("Peek: {Item}")
    else:
        Print("Peek: 空です")

    for(I := 0..3):    # I を定義しなくて済む方法はわからなかった。for (0..3): や for (_ := 0..3): と書くと、コンパイルエラーになる
        if(Item := Stack.Pop[]):
            Print("Pop: {Item}")
        else:
            Print("Pop: 空です")
    
    if(Item := Stack.Peek[]):
        Print("Peek: {Item}")
    else:
        Print("Peek: 空です")
