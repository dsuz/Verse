using { /Verse.org/Simulation }

WaitAndPrint(Second:float, TaskName:string)<suspends>:void =
    Print("{GetSimulationElapsedTime()}: {TaskName} started")
    Sleep(Second)
    Print("{GetSimulationElapsedTime()}: {TaskName} finished")

Main(Args:[]string, Env:[string]string)<suspends>:void =
    sync:
        block:
            WaitAndPrint(2.0, "A")
            WaitAndPrint(3.0, "B")
            WaitAndPrint(4.0, "C")
        WaitAndPrint(5.0, "D")
    WaitAndPrint(0.0, "All")
