UpdateScore(CurrentScore : int, BasePoints : int, Multiplier : int) : int =
    var Bonus:int = BasePoints * Multiplier
    #set CurrentScore += Bonus
    #CurrentScore
    CurrentScore + Bonus

CalculateCriticalDamage(Damage : float, Multiplier : float) : float =
    Damage * Multiplier

StackLoot(Start : int, Gain1 : int, Gain2 : int) : int =
    var Total:int = Start
    set Total += Gain1
    set Total += Gain2
    Total

ApplyDamage(Health : int, Damage : int) : int =
    var RemainingHealth:int = Health
    set RemainingHealth -= Damage
    RemainingHealth

CalculateStartHealth(BaseHealth : int) : int =
    Return := BaseHealth + 10
    Return

Main(Args:[]string, Env:[string]string)<suspends>:void =
    Print("{UpdateScore(10, 2, 3)}")
    Print("{CalculateCriticalDamage(3.0, 5.1)}")
    Print("{StackLoot(10, 1, 3)}")
    Print("{ApplyDamage(10, 1)}")
    Print("{CalculateStartHealth(10)}")