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

-- Resolution clamps, unknown themes and color interpolation boundaries.
ScrH=function() return 300 end
assert(UI.Scale(20)==15)
ScrH=function() return 3000 end
assert(UI.Scale(20)==30)
assert(UI.Clamp01("0.25")==0.25 and UI.Clamp01("invalid")==0)
local a,b=Color(10,20,30,40),Color(50,60,70,80)
local lo,hi=UI.Mix(a,b,-1),UI.Mix(a,b,2)
assert(lo.r==10 and lo.a==40 and hi.r==50 and hi.a==80)
assert(UI.SetTheme("dark") and UI.GetTheme()==UI.Themes.dark)
UI.ActiveTheme="unknown"
assert(UI.GetTheme()==UI.Themes.dark)
UI.ActiveTheme="dark"
print("Imperial UI edge-case tests passed")

local turkish="Aş"
assert(UI.UTF8Prefix(turkish,1)=="A")
assert(UI.UTF8Prefix(turkish,2)=="A")
assert(UI.UTF8Prefix(turkish,3)==turkish)
assert(UI.UTF8DropLast(turkish)=="A")
assert(UI.UTF8Prefix("A"..string.char(255),10)=="A")
assert(UI.UTF8Prefix("A"..string.char(224,128,128),10)=="A")
assert(UI.UTF8Prefix("😀",3)=="")
assert(UI.UTF8Prefix("😀",4)=="😀")
assert(UI.UTF8DropLast("😀")=="")
print("UTF-8 text helpers passed")
