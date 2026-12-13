monster := class:
    var Hp<public>:int = 100
    var Ex<private>:int = 5
    var Gold<protected>:int = 10

    AddExp(Point:int):void =
        set Self.Ex += Point
    
    GetStatusString():string =
        "HP: {Hp}, Ex: {Ex}, Gold: {Gold}"

boss_monster := class(monster):
    DoubleGold():void =
        set Gold*= 2

    # これはコンパイルエラーになる（Ex が private だから）
    #DoubleExp():void =
    #    set Ex *= 2


Main(Args:[]string, Env:[string]string)<suspends>:void =
    Monster:monster = monster{}
    Monster.AddExp(25)
    Print(Monster.GetStatusString())
    Boss:boss_monster = boss_monster{}
    Boss.DoubleGold()
    Print(Boss.GetStatusString())
