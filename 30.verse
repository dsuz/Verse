Main(Args:[]string, Env:[string]string)<suspends>:void =
    UserSettings:[string]string = map{"language" => "ja", "theme" => "dark"}
    DefaultSettings:[string]string = map{"language" => "en", "fontsize" => "12"}
    Keys := array{"language", "theme", "fontsize", "volume"}

    for (Key : Keys, Setting := UserSettings[Key] or DefaultSettings[Key] or "未設定"):
        Print("{Key}: {Setting}")

