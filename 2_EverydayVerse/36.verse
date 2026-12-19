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
    AttackPower: int = 25

mage := class(character):
    MagicPower: int = 40

Main(Args: []string, Env: [string]string)<suspends>: void =
    Warrior: character = warrior{Name := "Warrior"}
    Mage: character = mage{Name := "Mage"}
    Party: []character = array{Warrior, Mage}

    for(Member: Party):
        if(CastedToWarrior := warrior[Member]):
            Print("Name: {Member.GetName()}, AttackPower: {CastedToWarrior.AttackPower}")

        if(CastedToMage := mage[Member]):
            Print("Name: {Member.GetName()}, MagicPower: {CastedToMage.MagicPower}")
