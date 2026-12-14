monster := class:
    Name: string = "Monster"
    var Hp<public>: int = 100
    var Ex<private>: int = 5
    var Gold<protected>: int = 10

    AddExp(Point: int): void =
        set Self.Ex += Point

    GetStatusString(): string =
        "[{Name}] HP: {Hp}, Ex: {Ex}, Gold: {Gold}"

InstantiateMonster<constructor>(InName: string, InHp: int, InGold: int) := monster: # 関数名や引数名がなんでもよいか試している
    Name := InName
    Hp := InHp
    # Gold := InGold # これは protected だからダメ コンストラクタはクラスの外側という扱いのようだ

InstantiateMonster<constructor>(InName: string, InHp: int) := monster:
    Name := InName
    Hp := InHp

RebirthMonster<constructor>(In: monster, InHp: int) := monster: # 関数名がなんでもよいか試している
    Name := In.Name
    Hp := InHp

Main(Args: []string, Env: [string]string)<suspends>: void =
    var Monsters: []monster = array{InstantiateMonster("Goblin", 50), InstantiateMonster("Dragon", 1000)}

    for(Monster: Monsters):
        Print(Monster.GetStatusString())

    if(Goblin := Monsters[0]):
        Rebirth := RebirthMonster(Goblin, 250)
        if(set Monsters[0] = Rebirth):

    for(Monster: Monsters):
        Print(Monster.GetStatusString())
