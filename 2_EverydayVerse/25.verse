monster_status := struct:
    # Name:string = "" # 発展課題のために Name は monster の方に移動した
    Health:int = 100
    AttackPower:int = 10
    Defense:int = 5

monster := class:
    Name:string = "Monster"
    Status:monster_status = monster_status{}

    To_String():string :=
        "Name:{Name} HP:{Status.Health} ATK:{Status.AttackPower} DEF:{Status.Defense}"

Main(Args:[]string, Env:[string]string)<suspends>:void =
    var Status1:monster_status = monster_status{Health := 30, AttackPower := 30}
    Status2 := monster_status{AttackPower := 1, Defense := 400}
    
    for (S : array{Status1, Status2}):
        Print("HP:{S.Health} ATK:{S.AttackPower} DEF:{S.Defense}")

    Bat:monster = monster{Name := "Bat", Status := Status1}
    Golem:monster = monster{Name := "Golem", Status := Status2}
    Print(Bat.To_String())
    Print(Golem.To_String())