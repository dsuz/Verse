item_database := class:
    Items:[int]string = map{0 => "sword", 1 => "armor", 2 => "shield", 3 => "potion"}

    FindItem(Id:int):?string =
        var Result:?string = false
        if (Tmp := Items[Id]):
            set Result = option{Tmp}
        Result
    
    # 発展問題
    FindItemWithFailureSystem(Id:int)<decides><transacts>:string =
        Items[Id]

Main(Args:[]string, Env:[string]string)<suspends>:void =
    ItemDb := item_database{}
    
    var Id:int = 1
    var MaybeName:?string = ItemDb.FindItem(Id)
    if (Name:= MaybeName?):
        Print("ID: {Id} のアイテムは {Name} です。")
    else:
        Print(("ID: {Id} のアイテムはありません。"))
    
    set Id = 100
    set MaybeName = ItemDb.FindItem(Id)
    if (Name := MaybeName?):
        Print("ID: {Id} のアイテムは {Name} です。")
    else:
        Print(("ID: {Id} のアイテムはありません。"))
        
    # 発展問題
    set Id = 3
    if (Name := ItemDb.FindItemWithFailureSystem[Id]):
        Print("ID: {Id} のアイテムは {Name} です。")
    else:
        Print(("ID: {Id} のアイテムはありません。"))

    set Id = 20
    if (Name := ItemDb.FindItemWithFailureSystem[Id]):
        Print("ID: {Id} のアイテムは {Name} です。")
    else:
        Print(("ID: {Id} のアイテムはありません。"))