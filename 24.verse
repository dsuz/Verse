# Grade だと名前が重複してしまうので名前を GradeX とした
GradeX(Score:int)<decides><transacts>:string =
    Score >= 0, Score <= 100

    if (Score >= 80). "A"
    else if(Score >= 60). "B"
    else. "C"

Main(Args:[]string, Env:[string]string)<suspends>:void =
    Scores := array{95, 70, 30, 120, -5}

    for (Score : Scores):
        if (Grade := GradeX[Score]):
            Print("{Score} 点は {Grade} です")
        else:
            Print("不正な点数")