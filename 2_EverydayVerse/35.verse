character := class:
    Name: string = "Character"
    MaxHp: int = 100

    GetName(): string =
        Self.Name

    GetHp(): int =
        MaxHp

    GetCharacter(): character =
        Self

warrior := class(character):
    MaxHp<override>: int = 200

mage := class(character):
    MaxMp: int = 50

    GetMp(): int =
        MaxMp

Main(Args: []string, Env: [string]string)<suspends>: void =
    Warrior: character = warrior{Name := "Warrior"}
    Mage: character = mage{Name := "Mage"}
    Party: []character = array{Warrior, Mage}

    for(Member: Party):
        Name := Member.GetCharacter().GetName()
        Print(Name)
        if(Name = "Mage"):
            # Print(Member.GetMp()) # これはできない。なぜなら character 型だから。
            if(CastedToMage := mage[Member]):
                Print("{CastedToMage.GetMp()}") # これで呼べる
