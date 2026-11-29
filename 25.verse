# このようなインスタンスが複数作れる仕様は不自然だが、map の扱いをシンプルにするためクラスとして定義する
address_book := class:
    Ids:[string]int = map{"Alice" => 1, "Bob" => 2}
    Emails:[int]string = map{1 => "alice@example.com"}

    GetEmail(Name:string)<decides><transacts>:string =
        var Id:int = 0
        var Email:string = ""
        if (Y := Ids[Name]):
            set Id = X
            if (Y := Emails[Id]):
                set Email = Y
        else:
            false?
        Email
        
Main(Args:[]string, Env:[string]string)<suspends>:void =
    Names := array{"Alice", "Bob", "Carol"}
    AddressBook := address_book{}

    for (Name : Names):
        if (Email := AddressBook.GetEmail[Name]):
            if (Email.Length > 0):
                Print("{Name} のメールアドレスは {Email} です")
            else:
                Print("メールアドレスが登録されていません")
        else:
            Print("名前が登録されていません")
    