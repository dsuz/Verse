Main(Args: []string, Env: [string]string)<suspends>: void =
    var Coins: int = 100
    var HasSpace: logic = false
    PotionCost := 30
    var HasInventorySpace: logic = false

    if:
        Coins >= PotionCost, HasInventorySpace?
        set Coins -= PotionCost
    then:
        Print("Potion purchased")
    else:
        Print("Purchase failed")

    Print("Coins: {Coins}")
