container(t:subtype(comparable)) := class:
    Items:[]t = array{}

    Add(NewElement:t):container(t) =
        container(t){
            Items := Items + array{NewElement}
        }

    GetFirst()<decides><transacts>:t =
        Items[0]

    Count():int =
        Items.Length
    
    Get(Index:int)<decides><transacts>:t =
        Items[Index]

Echo(t:type, V:t):t =
    V

Main(Args:[]string, Env:[string]string)<suspends>:void =
    Print("{Echo(int, 1)}")
    Print("{Echo(string, "ABC")}")
    Print("{Echo(float, 1.5)}")

    # 発展問題
    var IntList:container(int) = container(int) {}
    set IntList = IntList.Add(6).Add(8).Add(1).Add(0).Add(5).Add(3)
    Print("{IntList.Count()}")
    if (Item := IntList.Get[1]):
        Print("{Item}")
    
    var StrList:container(string) = container(string) {}
    set StrList = StrList.Add("abc").Add("xyz").Add("def").Add("pqr")
    Print("{StrList.Count()}")
    if (Item := StrList.Get[1]):
        Print(Item)
