ImperialUI = ImperialUI or {}
local UI = ImperialUI
UI.Version = "0.3.0"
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

-- Truncate only at complete UTF-8 character boundaries. Invalid byte sequences
-- terminate the valid prefix rather than reaching the renderer.
function UI.UTF8Prefix(value, limit)
    local text=tostring(value)
    local max=math.max(0,math.min(#text,math.floor(tonumber(limit) or #text)))
    local i,last=1,0
    while i<=max do
        local b=text:byte(i)
        local n
        if b<128 then n=1
        elseif b>=194 and b<=223 then n=2
        elseif b>=224 and b<=239 then n=3
        elseif b>=240 and b<=244 then n=4
        else break end
        if i+n-1>max then break end
        local valid=true
        for j=i+1,i+n-1 do
            local c=text:byte(j)
            if c<128 or c>191 then valid=false break end
        end
        local second=text:byte(i+1)
        if n>=3 and ((b==224 and second<160) or (b==237 and second>159) or
            (b==240 and second<144) or (b==244 and second>143)) then valid=false end
        if not valid then break end
        last=i+n-1
        i=last+1
    end
    return text:sub(1,last)
end

function UI.UTF8DropLast(text)
    if #text==0 then return text end
    local i=#text
    while i>1 do
        local b=text:byte(i)
        if b<128 or b>191 then break end
        i=i-1
    end
    return text:sub(1,i-1)
end
