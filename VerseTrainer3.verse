ItemPrice(Catalog : [string]int, Name : string) : int =
    var Price:int = -1
    if (Value := Catalog[Name]):
        set Price = Value
    Price

ItemAtIndex(Items : []string, Index : int) : string =
    if (Item := Items[Index]):
        Item
    else:
        "empty"

Main(Args:[]string, Env:[string]string)<suspends>:void =
    Catalog := map{"Banana" => 100, "Apple" => 158}
    Print("{ItemPrice(Catalog, "Banana")}")
    Print("{ItemPrice(Catalog, "Orange")}")

    Arr1 := array{"A", "B", "C"}
    Print("{ItemAtIndex(Arr1, 2)}")
    Arr2:[]string = array{}
    Print("{ItemAtIndex(Arr2, 2)}")