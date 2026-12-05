# このようなインスタンスが複数作れる仕様は不自然だが、map の扱いをシンプルにするためクラスとして定義する
address_book := class:
    Ids:[string]int = map{"Alice" => 1, "Bob" => 2}
    Emails:[int]string = map{1 => "alice@example.com"}

    GetEmail(Name:string)<decides><transacts>:?string =
        Id := Ids[Name] # ここで失敗すると failure
        option{Emails[Id]}  # 上の行なしで option{Emails[Ids[Name]]} を返すように書くと、失敗しても空が返ってしまう
        
Main(Args:[]string, Env:[string]string)<suspends>:void =
    Names := array{"Alice", "Bob", "Carol"}
    AddressBook := address_book{}

    for (Name : Names):
        if (MaybeEmail := AddressBook.GetEmail[Name]):
            if (Email := MaybeEmail?):
                Print("{Name} のメールアドレスは {Email} です")
            else:
                Print("{Name} のメールアドレスは登録されていません")
        else:
            Print("{Name} は名前が登録されていません")
    