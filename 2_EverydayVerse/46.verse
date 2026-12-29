weapon := class:
    Name: string
    Damage: int
    Weight: float

    GetStatusString(): string =
        "Name: {Name}, Damage: {Damage}, Weight: {Weight}"

MakeSword<constructor>(Level: int)<transacts> := weapon:
    Name := "Sword"
    Damage := Level * 10
    Weight := 2.0

MakeAxe<constructor>(Level: int)<transacts> := weapon:
    Name := "Axe"
    Damage := Level * 15
    Weight := 4.0

Main(Args: []string, Env: [string]string)<suspends>: void =
    Axe := MakeAxe(5)
    Print(Axe.GetStatusString())
    Sword := MakeSword(5)
    Print(Sword.GetStatusString())
