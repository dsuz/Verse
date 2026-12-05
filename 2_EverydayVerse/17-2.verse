using { /Verse.org/Simulation }

WaitAndPrint(Second:float, TaskName:string)<suspends>:void =
    Print("{GetSimulationElapsedTime()}: {TaskName} started")
    Sleep(Second)
    Print("{GetSimulationElapsedTime()}: {TaskName} finished")

Main(Args:[]string, Env:[string]string)<suspends>:void =
    race:
        block:
            WaitAndPrint(2.0, "A")
            WaitAndPrint(3.0, "B")  # この処理は完了しない
        WaitAndPrint(4.0, "C")
    WaitAndPrint(0.0, "All")
