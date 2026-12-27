Main(Args:[]string, Env:[string]string)<suspends>:void =
    Numbers: []int = array{15, 30, 10, 45, 5, 25}

    for (N : Numbers, N > 20):
        Print("{N * 2}")

    Print("-----")

    for (N : Numbers, Value := N * 2 > 40):
        Print("{Value}")