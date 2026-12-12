damageable := interface:
    TakeDamage(Damage:int):void

movable := interface:
    Move(Distance:float):void

combatant := interface(damageable, movable):
    Attack():void

monster := class(damageable, movable):
    var Hp:int = 100
    var Position:float = 0.0

    TakeDamage<override>(Damage:int):void =
        set Hp -= Damage
    
    Move<override>(Distance:float):void =
        set Position += Distance

    GetStatusString():string =
        "HP: {Hp}, Pos: {Position}"

boss_monster := class(monster):
    var Bonus:int = 100

hero := class(combatant):
    var Hp:int = 256
    var Position:float = 0.0
    var Charge:int = 0

    TakeDamage<override>(Damage:int):void =
        set Hp -= Damage
    
    Move<override>(Distance:float):void =
        set Position += Distance
    
    Attack<override>():void =
        set Charge += 10

    GetStatusString():string =
        "HP: {Hp}, Pos: {Position}, Charge: {Charge}"

ApplyDamage(Target:damageable, Damage:int):void =
    Target.TakeDamage(Damage)

MoveObject(Target:movable, Distance:float):void = 
    Target.Move(Distance)

CheckTarget(Target:damageable)<suspends>:void =
    if (Monster := monster[Target]):
        Print("This is a monster")
    else:
        Print("Not a monster")

Test(Target:damageable)<suspends>:void =
    if (Monster := monster[Target]):
        Print("Target is a monster")
        if (Movable := movable[Monster]):
            Print("Target is movable")
    else:
        Print("Target is NOT a monster")

Main(Args:[]string, Env:[string]string)<suspends>:void =
    Monster := monster{}
    Print(Monster.GetStatusString())
    ApplyDamage(Monster, 10)
    MoveObject(Monster, 6.2)
    Print(Monster.GetStatusString())

    # 発展問題
    Hero := hero{}
    Print(Hero.GetStatusString())
    ApplyDamage(Hero, 20)
    MoveObject(Hero, 4.8)
    Hero.Attack()
    Print(Hero.GetStatusString())

    # 追加実験
    Test(Monster)

