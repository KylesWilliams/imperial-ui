-- Test pure theme helpers outside GMod with tiny mocks.
Color=function(r,g,b,a) return {r=r,g=g,b=b,a=a or 255} end
ScrH=function() return 900 end
dofile("lua/imperial_ui/sh_theme.lua")
local UI=ImperialUI
assert(UI.Scale(20)==20)
assert(UI.Clamp01(-2)==0 and UI.Clamp01(2)==1)
assert(UI.SetTheme("light") and UI.GetTheme()==UI.Themes.light)
assert(not UI.SetTheme("missing") and UI.ActiveTheme=="light")
local mixed=UI.Mix(Color(0,0,0),Color(100,100,100),0.5)
assert(mixed.r==50 and mixed.g==50 and mixed.a==255)
print("Imperial UI theme tests passed")
