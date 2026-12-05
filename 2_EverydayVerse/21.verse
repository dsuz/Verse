monster := class:
    var Name:string = "Monster"
    Health:int = 100
    AttackPower:int = 10

    GetDamage():int =
        AttackPower

container(t:type) := class:
    Items:[]t = array{}

    Add(NewElement:t):container(t) =
        container(t){Items := Items + array{NewElement}}

    GetFirst()<decides><transacts>:t =
        Items[0]

Main(Args:[]string, Env:[string]string)<suspends>:void =
    var IntContaier:container(int) = container(int){}

    if (Element := IntContaier.GetFirst[]):
        Print("{Element}")
    else:
        Print("空です")

    set IntContaier = IntContaier.Add(5).Add(8).Add(2).Add(7)
    
    if (Element := IntContaier.GetFirst[]):
        Print("{Element}")
    else:
        Print("空です")

    # 発展問題
    var MonsterContainer:container(monster) = container(monster){}
    Goblin := monster{Name := "Goblin"}
    Dragon := monster{Name := "Dragon"}
    Slime := monster{Name := "Slime"}
    set MonsterContainer = MonsterContainer.Add(Goblin).Add(Dragon).Add(Slime)

    if (Monster := MonsterContainer.GetFirst[]):
        Print(Monster.Name)
    else:
        Print("空です")
        