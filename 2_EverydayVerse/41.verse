Main(Args:[]string, Env:[string]string)<suspends>:void =
    Numbers := array{3, 8, 12, 15, 21, 30}
    Results := for (N : Numbers, Mod[N, 3] = 0). N * N

    for (N : Results). Print("{N}")
    Print("要素数は {Results.Length} 個") # 追加問題


