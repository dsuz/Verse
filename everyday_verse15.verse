using { /Verse.org/Simulation }

WaitAndReturn(Second:float, Name:string)<suspends>:string =
    Print("{Name} started")
    Sleep(Second)
    Print("{Name} finished")
    Name

Main(Args:[]string, Env:[string]string)<suspends>:void =
    Print("--- 基本問題 ---")
    Print("Start rush")

    Winner := rush:
        WaitAndReturn(3.0, "Goblin")
        WaitAndReturn(5.0, "Dragon")
        WaitAndReturn(2.0, "Slime")
    
    Print("Winner: {Winner}")
    Sleep(10.0)
    Print("--- 追加問題 ---")
    Print("Start sync")
    Data := sync:
        WaitAndReturn(3.0, "Goblin")
        WaitAndReturn(5.0, "Dragon")
        WaitAndReturn(2.0, "Slime")
    
    Array:[]string = Data
    Print("sync finished")
    for (Name : Array):
        Print(Name)
    
    Print("Start race")
    X := race:
        WaitAndReturn(3.0, "Goblin")
        WaitAndReturn(5.0, "Dragon")
        WaitAndReturn(2.0, "Slime")
    Print("race finished")
    Print("Winner: {X}")
    Sleep(10.0)

