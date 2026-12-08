item_database := class:
    Items:[int]string = map{
        1 => "Potion",
        2 => "Sword",
        3 => "Shield",
        4 => "Armor"
    }

    FindItem(Id:int):?string =
        # 変数を使わずに if 式の結果を直接返す書き方
        if (Tmp := Items[Id]):
            option{Tmp}
        else:
            false
    
    # 発展問題
    FindItemWithFailureSystem(Id:int)<decides><transacts>:string =
        Items[Id]

PrintMaybeName(MaybeName:?string)<suspends>:void =
    if (Name := MaybeName?):
        Print("アイテムは {Name} です。")
    else:
        Print(("アイテムはありません。"))        

Main(Args:[]string, Env:[string]string)<suspends>:void =
    ItemDb := item_database{}

    var Id:int = 1
    Print("ID: {Id} のアイテムを探します")
    var MaybeName:?string = ItemDb.FindItem(Id)
    PrintMaybeName(MaybeName)

    set Id = 5
    Print("ID: {Id} のアイテムを探します")
    set MaybeName = ItemDb.FindItem(Id)
    PrintMaybeName(MaybeName)