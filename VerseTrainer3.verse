ItemAtIndex(Items : []string, Index : int) : string =
    if (Item := Items[Index]):
        Item
    else:
        "empty"

Main(Args:[]string, Env:[string]string)<suspends>:void =
    Arr1 := array{"A", "B", "C"}
    Print("{ItemAtIndex(Arr1, 2)}")
    Arr2:[]string = array{}
    Print("{ItemAtIndex(Arr2, 2)}")