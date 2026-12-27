CalculateStats(Level:int):tuple(int, int, int) =
    (100 + Level * 20, 10 + Level * 5, 5 + Level * 3)

Main(Args:[]string, Env:[string]string)<suspends>:void =
    Stats := CalculateStats(5)
    Print("MaxHP: {Stats(0)}, ATK: {Stats(1)}, DEF: {Stats(2)}")
    # Print("{Stats(3)}") # 確認事項
