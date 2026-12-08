monster := class<unique>:
    var Name:string = "Monster"
    Health:int = 100
    AttackPower:int = 10

    GetDamage():int =
        AttackPower

comparable_container(t:subtype(comparable)) := class:
    var Items:[]t = array{}

    RemoveFirst(ToRemove:t)<decides><transacts>:comparable_container(t) =
        var IsRemoved:logic = false
        var NewItems:[]t = array{}

        for (Item : Items):
            if (Item = ToRemove, IsRemoved = false):
                set IsRemoved = true
            else:
                set NewItems += array{Item}
        
        # set Items = NewItems # 元のコンテナは変えない
        IsRemoved?
        comparable_container(t){Items := NewItems}

GetArrayString(Arr:[]int):string = 
    var Msg:string = ""
    for (I -> Item : Arr):
        if (I > 0):
            set Msg += ", "
        set Msg += "{Item}"
    Msg

Main(Args:[]string, Env:[string]string)<suspends>:void =
    MyContainer:comparable_container(int) := comparable_container(int){
        Items := array{1, 2, 1, 5, 6, 7, 5, 7, 6, 2}
    }
    
    # 成功するパターン
    if (RemovedContainer := MyContainer.RemoveFirst[5]):
        Print("Before: " + GetArrayString(MyContainer.Items))
        Print("After:  " + GetArrayString(RemovedContainer.Items))
    else:
        Print("Fail")

    # 失敗するパターン
    if (RemovedContainer := MyContainer.RemoveFirst[3]):
        Print("Before: " + GetArrayString(MyContainer.Items))
        Print("After: " + GetArrayString(RemovedContainer.Items))
    else:
        Print("Fail")
    
    # 発展問題
    Goblin:monster = monster{Name := "Goblin"}
    Slime:monster = monster{Name := "Slime"}

    Monsters:comparable_container(monster) := comparable_container(monster) {
        Items := array{Goblin, Slime, Slime, Goblin}
    }
    
    if (RemovedContainer := Monsters.RemoveFirst[Goblin]):
        Print("Success")
    else:
        Print("Fail")
