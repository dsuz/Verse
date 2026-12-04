using { /Verse.org/Simulation }

WaitAndPrint(Second:float, TaskName:string)<suspends>:void =
    Print("{GetSimulationElapsedTime()}: {TaskName} started")
    Sleep(Second)
    Print("{GetSimulationElapsedTime()}: {TaskName} finished")

Sub()<suspends>:void =
    branch:
        sync:
            WaitAndPrint(2.0, "A")
            WaitAndPrint(5.0, "B")
            WaitAndPrint(7.0, "C")
    WaitAndPrint(3.0, "Sub")

Main(Args:[]string, Env:[string]string)<suspends>:void =
    Sub()
    WaitAndPrint(4.1, "Main")
