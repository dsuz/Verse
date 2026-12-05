openable := interface:
    Open()<suspends>:void =
        Print("Something opened")   # デフォルトの実装
    Close()<suspends>:void
    # DummyMethod():void # 抽象メソッドをオーバーライドしないとコンパイルエラーになる

door := class(openable):
    Open<override>()<suspends>:void =
        Print("Door opened")
    
    Close<override>()<suspends>:void =
        Print("Door closed")

chest := class(openable):
    Open<override>()<suspends>:void =
        Print("Chest opened")
    
    Close<override>()<suspends>:void =
        Print("Chest closed")

# このクラスでは Open を override しない
dummy := class(openable):
    Close<override>()<suspends>:void =
        Print("Dummy closed")

Main(Args:[]string, Env:[string]string)<suspends>:void =
    Door := door{}
    Chest := chest{}
    # Openable := openable{} # interface のインスタンスは作れない
    Dummy := dummy{}
    Objects:[]openable = array{Door, Chest, Dummy} # interface を型としてその実装クラスを扱える

    for (Obj : Objects):
        Obj.Open()
        Obj.Close()
