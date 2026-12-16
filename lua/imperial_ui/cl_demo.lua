local UI=ImperialUI
local demo
concommand.Add("imperial_ui_demo",function()
    if IsValid(demo) then demo:Remove() end
    demo=UI.Frame("Imperial UI | Component showcase",UI.Scale(600),UI.Scale(450))
    local scroll=vgui.Create("DScrollPanel",demo)
    scroll:Dock(FILL)
    local card=vgui.Create("ImperialCard",scroll)
    card:Dock(TOP)
    card:SetTall(UI.Scale(470))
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
    local entry=vgui.Create("ImperialTextInput",card)
    entry:Dock(TOP) entry:DockMargin(0,0,0,8)
    entry:SetText("Example text")
    local select=vgui.Create("ImperialSelect",card)
    select:Dock(TOP) select:DockMargin(0,0,0,8)
    select:AddChoice("Dark theme","dark")
    select:AddChoice("Light theme","light")
    select.OnSelect=function(_,_,_,value) UI.SetTheme(value) end
    button("Open context menu","secondary",function()
        UI.ContextMenu({
            {label="Show entered text",action=function() UI.Notify(entry:GetValue()) end},
            {label="Reset progress",action=function() bar:SetValue(0) end}
        })
    end)
end)

-- Separate showcase so smaller resolutions do not require a dense form.
concommand.Add("imperial_ui_controls",function()
    local frame=UI.Frame("Imperial UI | Settings and data",UI.Scale(620),UI.Scale(460))
    local tabs=vgui.Create("ImperialTabs",frame)
    tabs:Dock(FILL)
    local settings=vgui.Create("ImperialCard",tabs)
    local check=vgui.Create("ImperialCheckbox",settings)
    check:Dock(TOP) check:SetText("Show notifications") check:SetValue(1)
    local slider=vgui.Create("ImperialSlider",settings)
    slider:Dock(TOP) slider:SetText("Example value")
    local progress=vgui.Create("ImperialProgress",settings)
    progress:Dock(TOP) progress:SetValue(0.5)
    slider.OnValueChanged=function(_,value) progress:SetValue(value/100) end
    local button=vgui.Create("ImperialButton",settings)
    button:Dock(TOP) button:SetText("Apply")
    button.DoClick=function()
        if check:GetChecked() then UI.Notify("Settings applied","success") end
    end
    tabs:AddSheet("Settings",settings)
    local data=vgui.Create("ImperialDataTable",tabs)
    data:AddColumn("Component")
    data:AddColumn("Status")
    data:AddLine("Slider","Available")
    data:AddLine("Checkbox","Available")
    data:AddLine("Tabs","Available")
    tabs:AddSheet("Data",data)
end)
