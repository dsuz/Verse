CompletionPercent(Unlocked : []logic) : int =
    # Pourcentage de succes debloques (0 si la liste est vide)
    var Count:int = 0
    for (Flg : Unlocked):
        if (Flg = true):
            set Count += 1
    if (Result := Floor(100 * Count / Unlocked.Length)):    # Quotient がコンパイルエラーになったのでやむなく Floor を使った → Floor もなかった！？
        Result
    else:
        0

RankFor(Percent : int) : string =
    # 100 Platinum, 75+ Gold, 50+ Silver, 25+ Bronze, sinon None
    if (Percent = 100):
        "Platinum"
    else if (Percent >= 75):
        "Gold"
    else if (Percent >= 50):
        "Silver"
    else if (Percent >= 25):
        "Bronze"
    else:
        "None"

AchievementRank(Unlocked : []logic) : string =
    RankFor(CompletionPercent(Unlocked))

Main(Args:[]string, Env:[string]string)<suspends>:void =
    Ex1 := array{true, true, true, false}
    Print(AchievementRank(Ex1))
    Ex2 := array{true, false, false, false}
    Print(AchievementRank(Ex2))

    