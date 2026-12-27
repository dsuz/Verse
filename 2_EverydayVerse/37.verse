Hp: int = 80
HasShield: logic = true
HasKey := false
IsUnlocked := true
IsDead := false
IsStunned: logic = false
HasPotion: logic = false

Main(Args: []string, Env: [string]string)<suspends>: void =
    if(Hp > 0, not IsStunned?, HasShield?or HasPotion?): # HasShield? or -> HasShield?or は Verse Format によりフォーマットされた
        Print("Can fight")

    if(not(HasShield?or HasPotion?)):
        Print("No protection")
