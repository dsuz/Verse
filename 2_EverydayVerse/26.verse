damageable := interface:
    TakeDamage(Damage:int):void
    Dummy():void

monster := class(damageable):
    var Hp:int = 50

    TakeDamage<override>(Damage:int):void =
        set Hp -= Damage
    
    Dummy<override>():void =
        X := 1 + 1

player_character := class(damageable):    
    var Hp:int = 50

    TakeDamage<override>(Damage:int):void =
        if (HalfDamage := Floor[Damage * 0.5f64]):
            set Hp -= HalfDamage
    
    Dummy<override>():void =
        X := 1 + 1

dummy := class:
    Hp:int = 1
        
ApplyDamage(Target:damageable, Damage:int):void =
    Target.TakeDamage(Damage)

Main(Args:[]string, Env:[string]string)<suspends>:void =
    Monster := monster{}
    ApplyDamage(Monster, 10)
    Print("{Monster.Hp}")
    Player := player_character{}
    ApplyDamage(Player, 10)
    Print("{Player.Hp}")
    Dummy := dummy{}
    # ApplyDamage(Dummy, 10)