weapon_type := enum:
    Sword
    Axe
    Bow
    Staff

GetBaseDamage(Type: weapon_type): int =
    case(Type):
        weapon_type.Sword => 30
        weapon_type.Axe => 45
        weapon_type.Bow => 25
        weapon_type.Staff => 20
    #_ => 0

Dummy(P: int): string =
    case(P):
        0 => "X"
        1 => "Y"
        _ => "Z"

Main(Args: []string, Env: [string]string)<suspends>: void =
    Weapons := array:
        weapon_type.Sword
        weapon_type.Axe
        weapon_type.Bow
        weapon_type.Staff

    for(Weapon: Weapons):
        Print("{GetBaseDamage(Weapon)}")
