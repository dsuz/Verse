armor := class:
    Name: string
    Defense: int
    Weight: float

    GetStatusString(): string =
        "Name: {Name}, Defense: {Defense}, Weight: {Weight}"

MakeArmor<constructor>(Level: int)<transacts> := armor:
    Name := "Armor"
    Defense := Level * 10
    Weight := 5.0

MakeLightArmor<constructor>(Level: int)<transacts> := armor:
    Name := "Light Armor"
    Weight := 2.0
    MakeArmor<constructor>(Level)

MakeHeavyArmor<constructor>(Level: int)<transacts> := armor:
    Name := "Heavy Armor"
    Weight := 10.0
    MakeArmor<constructor>(Level)

Main(Args: []string, Env: [string]string)<suspends>: void =
    Armor := MakeArmor(5)
    Print(Armor.GetStatusString())
    LightArmor := MakeLightArmor(5)
    Print(LightArmor.GetStatusString())
    HeavyArmor := MakeHeavyArmor(5)
    Print(HeavyArmor.GetStatusString())
