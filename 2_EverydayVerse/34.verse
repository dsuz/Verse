character := class<abstract>:
    MaxHp:int = 10
    MaxMp:int = 10
    GetDamage():int = 10

    GetStatusString():string =
        "Max HP: {Self.MaxHp}, Max MP: {Self.MaxMp}"

warrior := class(character):
    MaxHp<override>:int = 100
    MaxMp<override>:int = 5
    GetDamage<override>():int = 30

mage := class(character):
    MaxHp<override>:int = 10
    MaxMp<override>:int = 200
    GetDamage<override>():int = 5

boss := class<final>(character):
    MaxHp<override>:int = 200
    MaxMp<override>:int = 450
    GetDamage<override>():int = 100

# last_boss := class(boss):

Main(Args:[]string, Env:[string]string)<suspends>:void =
    Party:[]character = array{mage{}, warrior{}, boss{}}

    for (Member : Party):
        Print(Member.GetStatusString())
