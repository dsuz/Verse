player := class<unique>:
    # player := class:
    Name: string

Main(Args: []string, Env: [string]string)<suspends>: void =
    Player1: player = player{Name := "A"}
    Player2: player = player{Name := "A"} # unique の有無と名前が同じことは関係ない
    ScoreMap: [player]int = map{Player1 => 100, Player2 => 200}

    for(Key -> Value: ScoreMap):
        Print("Name: {Key.Name}, Score: {Value}")
