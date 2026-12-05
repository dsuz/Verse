using { /Verse.org/Simulation }

WaitAndPrint(Second:float, Message:string)<suspends>:void =
    Sleep(Second)
    Print(Message)

WaitAndReturn(Second:float, Name:string)<suspends>:string =
    Print("{Name} started")
    Sleep(Second)
    Print("{Name} finished")
    Name

Main(Args:[]string, Env:[string]string)<suspends>:void =
    Print("Start branch test")

    branch:
        WaitAndPrint(4.0, "Branch finished")
    
    Print("Main continues")
    Sleep(2.0)
    Print("Main comes here #1")
    Sleep(4.0)  # 追加問題1: 待ちを4秒追加して計6秒待つ
    Print("Main comes here #2")

    Print("Start spawn test")   # 追加問題2
    spawn{WaitAndPrint(4.0, "Spawn A finished")}
    spawn{WaitAndPrint(4.0, "Spawn B finished")}
    Sleep(2.0)
    Print("Main comes here #3")

    Print("Start branch test 2") # 発展問題

    branch:
        WaitAndPrint(5.0, "Branch (5sec) finished")
        WaitAndPrint(3.0, "Branch (3sec) finished")
        WaitAndPrint(7.0, "Branch (7sec) finished")
    
    Sleep(16.0)
    Print("Main comes here #4")
