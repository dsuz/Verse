character_stats := struct:
    MaxHp: int = 0
    Attack: int = 0
    Defense: int = 0

CalculateStats(Level: int): character_stats =
    character_stats:
        MaxHp := 100 + Level * 20
        Attack := 10 + Level * 5
        Defense := 5 + Level * 3
    # character_stats {MaxHp := 100 + Level * 20, Attack := 10 + Level * 5, Defense := 5 + Level * 3} # こう書くこともできる

Main(Args: []string, Env: [string]string)<suspends>: void =
    Stats := CalculateStats(5)
    Print("MaxHP: {Stats.MaxHp}, ATK: {Stats.Attack}, DEF: {Stats.Defense}")
# set Stats.MaxHp = 500
