local UI=ImperialUI
local demo
concommand.Add("imperial_ui_demo",function()
    if IsValid(demo) then demo:Remove() end
    demo=UI.Frame("Imperial UI | Component showcase",UI.Scale(600),UI.Scale(450))
    local card=vgui.Create("ImperialCard",demo)
    card:Dock(FILL)
    local label=vgui.Create("ImperialLabel",card)
    label:SetText("Reusable components for Garry's Mod") label:SetTall(UI.Scale(32)) label:Dock(TOP)
    local bar=vgui.Create("ImperialProgress",card)
    bar:Dock(TOP) bar:DockMargin(0,8,0,14) bar:SetValue(0.35)
    local function button(text,variant,action)
        local b=vgui.Create("ImperialButton",card)
        b:Dock(TOP) b:DockMargin(0,0,0,8) b:SetText(text) b:SetVariant(variant) b.DoClick=action
        return b
    end
    button("Change progress","primary",function() bar:SetValue((bar:GetValue()+0.2)%1.01) end):SetTooltip("Demonstrates animated progress")
    button("Toggle light / dark theme","secondary",function() UI.SetTheme(UI.ActiveTheme=="dark" and "light" or "dark") end)
    button("Show notification","secondary",function() UI.Notify("Imperial UI is ready.","success") end)
    button("Open confirmation","danger",function() UI.Confirm("Confirm action","This is a demonstration. No game data will be changed.",function() UI.Notify("Confirmed","success") end) end)
end)
