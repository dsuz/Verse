CalculatePrice(UnitPrice: int, ?Quantity: int = 1, ?Discunt: int = 0, ?Shipping: int = 500): int =
    UnitPrice * Quantity - Discunt + Shipping

Main(Args: []string, Env: [string]string)<suspends>: void =
    Print("{CalculatePrice(5000)}")
    # Print("{CalculatePrice(500, 3, 1, 3)}") # コンパイル エラー
    Print("{CalculatePrice(500, ?Quantity := 3)}")
