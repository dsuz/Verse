item_database := class:
    Items:[int]string = map{0 => "sword", 1 => "armor", 2 => "shield"}

    FindItem(Id:int):?string =
        Result:?string = false
        if (Result = Items[Id]) {}
        Result

Main(Args:[]string, Env:[string]string)<suspends>:void =
    ItemDb := item_database{}
    MaybeName := ItemDb.FindItem(1)

    if (Name:= MaybeName?):
        Print("option{Name}")