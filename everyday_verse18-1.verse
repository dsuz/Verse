using {/Verse.org/Simulation}

Log(Message:string)<suspends>:void =
    Print("{GetSimulationElapsedTime()}: {Message}")

WaitForClear()<suspends>:string = 
    Sleep(8.0)
    "Clear"

WaitForTimeout()<suspends>:string = 
    Sleep(6.0)
    "Timeout"

BackgroundNotice(Second:int)<suspends>:void =
    Log("Background: started")
    for (I := 1..Second):
        Sleep(1.0)
        Log("Background: {I} sec")

Sub()<suspends>:void =
    spawn{BackgroundNotice(8)}
    Result := race:
        WaitForClear()
        WaitForTimeout()
    Log("Result: {Result}")

Main(Args:[]string, Env:[string]string)<suspends>:void =
    Sub()
    Sleep(10.0)
