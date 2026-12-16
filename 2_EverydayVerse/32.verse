character := class:
    GetDamage():int = 10

warrior := class(character):
    GetDamage<override>():int = 30

mage := class(character):
    GetDamage<override>():int = 5

Main(Args:[]string, Env:[string]string)<suspends>:void =
    Party:[]character = array{mage{}, warrior{}}

    for (Member : Party):
        Print("{Member.GetDamage()}")
