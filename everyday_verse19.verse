monster := class:
    var Name:string = "Monster"
    Health:int = 100
    AttackPower:int = 10

    GetDamage():int =
        AttackPower

elite_monster := class(monster):
    BonusDamage:int = 20
    Health<override>:int = 500

    GetDamage<override>():int =
        AttackPower + BonusDamage

boss_monster := class(monster):
    Health<override>:int = 2000

    GetDamage<override>():int =
        AttackPower * 2

Main(Args:[]string, Env:[string]string)<suspends>:void =
    Elite := elite_monster{Name := "Elite"}
    Print("{Elite.Name}: HP={Elite.Health}, Damage={Elite.GetDamage()}, Bonus={Elite.BonusDamage}")
    Monster:monster = Elite
    Print("{Monster.Name}: HP={Monster.Health}, Damage={Monster.GetDamage()}")
    set Elite.Name = "Goblin"
    Print("{Monster.Name}: HP={Monster.Health}, Damage={Monster.GetDamage()}")
    Print("{Elite.Name}: HP={Elite.Health}, Damage={Elite.GetDamage()}, Bonus={Elite.BonusDamage}")