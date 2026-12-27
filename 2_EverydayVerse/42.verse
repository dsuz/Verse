CalculateDamage(BaseDamage:int, ?Multiplier:int = 1, ?Bonus:int = 0):int =
    BaseDamage * Multiplier + Bonus

Dummy(P1:int, ?P2:int):int =
    P1

Main(Args:[]string, Env:[string]string)<suspends>:void =
    var Damage:int = 0;
    set Damage = CalculateDamage(10, ?Multiplier := 2, ?Bonus := 5)
    Print("{Damage}")
    set Damage = CalculateDamage(10, ?Bonus := 5)
    Print("{Damage}")
    set Damage = CalculateDamage(10)
    Print("{Damage}")
    X := Dummy(1)   # 確認事項
