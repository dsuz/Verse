AverageDamage(A : int, B : int, C : int)<decides><transacts>:int =
    Floor((A + B + C) / 3)

ComboBonus(Combo : int) : int =
    Combo * 5

DamageWithCombo(BaseDamage : int, Combo : int) : int =
    BaseDamage + ComboBonus(Combo)

IsLevelHighEnough(Level:int, RequiredLevel:int)<decides><transacts>:void =
    RequiredLevel <= Level

AddDamage(A : int, B : int):int =
    A + B

Main(Args:[]string, Env:[string]string)<suspends>:void =
    if (Avg := AverageDamage[1, 1, 3]):
        Print("{Avg}")
    Print("{DamageWithCombo(10, 5)}")
    if (IsLevelHighEnough[10, 4]). Print("Qualified")
    else. Print("Disualified")
    Print("{AddDamage(10, 5)}")
