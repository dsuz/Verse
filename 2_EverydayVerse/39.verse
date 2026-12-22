Main(Args: []string, Env: [string]string)<suspends>: void =
    Numbers: []int = array{15, 30, 10}

    if:
        A := Numbers[0]
        B := Numbers[1]
        C := Numbers[2]
        A > B, B < C
    then:
        Print("Condition matched")
    else:
        Print("Condition failed")
