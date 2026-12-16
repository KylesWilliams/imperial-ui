ImperialUI = ImperialUI or {}
local UI = ImperialUI
UI.Version = "0.1.0"
UI.Themes = {
    dark = {background=Color(18,22,29), panel=Color(28,34,44), border=Color(53,63,78),
        text=Color(236,240,246), muted=Color(159,172,190), accent=Color(77,135,215),
        accentText=Color(10,17,29), danger=Color(231,103,107), success=Color(91,190,146)},
    light = {background=Color(236,240,246), panel=Color(255,255,255), border=Color(190,201,216),
        text=Color(26,34,47), muted=Color(77,91,110), accent=Color(35,94,179),
        accentText=Color(255,255,255), danger=Color(178,46,54), success=Color(27,130,82)}
}
UI.ActiveTheme = UI.ActiveTheme or "dark"
function UI.SetTheme(name)
    if not UI.Themes[name] then return false end
    UI.ActiveTheme = name
    return true
end
function UI.GetTheme() return UI.Themes[UI.ActiveTheme] or UI.Themes.dark end
function UI.Scale(n) return math.floor(n * math.max(0.75, math.min(1.5, ScrH() / 900)) + 0.5) end
function UI.Clamp01(value) return math.max(0, math.min(1, tonumber(value) or 0)) end
function UI.Mix(a,b,t)
    t = UI.Clamp01(t)
    return Color(a.r+(b.r-a.r)*t, a.g+(b.g-a.g)*t, a.b+(b.b-a.b)*t, a.a+(b.a-a.a)*t)
end
