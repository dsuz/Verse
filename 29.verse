Category(Age:int)<decides><transacts>:string =
    0 <= Age <= 120
    
    if (0 <= Age <= 12):
        "子ども"
    else if (13 <= Age <= 64):
        "大人"
    else:   # else if (65 <= Age <= 120): と書いてはダメ
        "シニア"

Main(Args:[]string, Env:[string]string)<suspends>:void =
    Ages:[string]int = map{"Alice" => 8, "Bob" => 35, "Carol" => 70, "Eve" => 150}
    Names := array{"Alice", "Bob", "Carol", "Dave", "Eve"}

    for (Name : Names, Result := Category[Ages[Name]] or "不明"):
        Print("{Name}: {Result}")
