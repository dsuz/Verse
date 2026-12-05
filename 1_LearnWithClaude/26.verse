Main(Args:[]string, Env:[string]string)<suspends>:void =
    Prices:[string]int = map{"apple" => 120, "banana" => 80}    # ここに載っていない品目は 100 円
    Basket := array{"apple", "cherry", "banana", "apple"}
    var Total:int = 0

    for (Item : Basket):
        Price := Prices[Item] or 100
            set Total += Price
    
    Print("合計金額は {Total} です。")
