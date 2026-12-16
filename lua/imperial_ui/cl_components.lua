local UI = ImperialUI
local function fonts()
    surface.CreateFont("ImperialUI.Body", {font="Roboto", size=UI.Scale(17), weight=500, extended=true})
    surface.CreateFont("ImperialUI.Title", {font="Roboto", size=UI.Scale(23), weight=700, extended=true})
end
fonts()
hook.Add("OnScreenSizeChanged", "ImperialUI.Fonts", fonts)

local BUTTON = {}
function BUTTON:Init()
    self:SetText("Button")
    self:SetFont("ImperialUI.Body")
    self:SetTall(UI.Scale(42))
    self.Variant = "primary"
    self.Hover = 0
end
function BUTTON:SetVariant(value)
    self.Variant = (value == "secondary" or value == "danger") and value or "primary"
end
function BUTTON:UpdateColours()
    local t = UI.GetTheme()
    self:SetTextColor(not self:IsEnabled() and t.muted or (self.Variant == "primary" and t.accentText or t.text))
end
function BUTTON:Paint(w,h)
    local t = UI.GetTheme()
    local base = self.Variant == "primary" and t.accent or t.panel
    if not self:IsEnabled() then base = t.border end
    local target = self:IsEnabled() and self:IsHovered() and 1 or 0
    self.Hover = Lerp(math.min(FrameTime()*12,1), self.Hover, target)
    draw.RoundedBox(7,0,0,w,h,self.Variant == "danger" and t.danger or t.border)
    draw.RoundedBox(6,1,1,w-2,h-2,UI.Mix(base,t.text,self.Hover*0.10))
    self:UpdateColours()
end
vgui.Register("ImperialButton", BUTTON, "DButton")

local CARD = {}
function CARD:Init() self:DockPadding(12,12,12,12) end
function CARD:Paint(w,h)
    local t = UI.GetTheme()
    draw.RoundedBox(9,0,0,w,h,t.border)
    draw.RoundedBox(8,1,1,w-2,h-2,t.panel)
end
vgui.Register("ImperialCard", CARD, "DPanel")

local PROGRESS = {}
function PROGRESS:Init() self.Value=0 self.Display=0 self:SetTall(UI.Scale(16)) end
function PROGRESS:SetValue(value) self.Value=UI.Clamp01(value) end
function PROGRESS:GetValue() return self.Value end
function PROGRESS:Paint(w,h)
    local t=UI.GetTheme()
    self.Display=Lerp(math.min(FrameTime()*10,1),self.Display,self.Value)
    draw.RoundedBox(6,0,0,w,h,t.border)
    local fill=math.floor(w*self.Display)
    if fill>0 then draw.RoundedBox(math.min(6,fill/2,h/2),0,0,fill,h,t.accent) end
end
vgui.Register("ImperialProgress", PROGRESS, "DPanel")

local LABEL={}
function LABEL:Init() self:SetFont("ImperialUI.Body") self:SetText("") end
function LABEL:UpdateColours() self:SetTextColor(UI.GetTheme().text) end
function LABEL:Think() self:UpdateColours() end
vgui.Register("ImperialLabel", LABEL, "DLabel")

-- Native controls retain the engine's keyboard and mouse behavior.
local ENTRY = {}
function ENTRY:Init()
    self:SetFont("ImperialUI.Body")
    self:SetTall(UI.Scale(38))
    self:SetUpdateOnType(true)
end
function ENTRY:Paint(w,h)
    local t=UI.GetTheme()
    draw.RoundedBox(6,0,0,w,h,self:HasFocus() and t.accent or t.border)
    draw.RoundedBox(5,1,1,w-2,h-2,t.panel)
    self:DrawTextEntryText(t.text,t.accent,t.text)
end
vgui.Register("ImperialTextInput",ENTRY,"DTextEntry")

local SELECT = {}
function SELECT:Init()
    self:SetFont("ImperialUI.Body")
    self:SetTall(UI.Scale(38))
    self:SetSortItems(false)
    self:SetValue("Select an option")
end
function SELECT:Paint(w,h)
    local t=UI.GetTheme()
    self:SetTextColor(t.text)
    draw.RoundedBox(6,0,0,w,h,self:IsHovered() and t.accent or t.border)
    draw.RoundedBox(5,1,1,w-2,h-2,t.panel)
end
vgui.Register("ImperialSelect",SELECT,"DComboBox")

-- Native DermaMenu; callbacks stay in the client realm.
function UI.ContextMenu(items)
    assert(type(items)=="table" and #items<=50,"expected up to 50 menu entries")
    for _,item in ipairs(items) do
        assert(type(item)=="table" and type(item.label)=="string" and
            type(item.action)=="function","invalid menu entry")
    end
    local menu=DermaMenu()
    for _,item in ipairs(items) do
        local action=item.action
        local option=menu:AddOption(item.label,function() action() end)
        if item.icon then option:SetIcon(item.icon) end
        if item.disabled then option:SetEnabled(false) end
    end
    menu:Open()
    return menu
end

-- Native controls for common settings and data-driven panels.
local CHECK={}
function CHECK:Init()
    self:SetFont("ImperialUI.Body")
    self:SetText("Option")
    self:SetTall(UI.Scale(32))
end
function CHECK:Think()
    self:SetTextColor(UI.GetTheme().text)
end
vgui.Register("ImperialCheckbox",CHECK,"DCheckBoxLabel")

local SLIDER={}
function SLIDER:Init()
    self:SetTall(UI.Scale(46))
    self:SetMinMax(0,100)
    self:SetDecimals(0)
    self:SetText("Value")
    self:SetValue(50)
end
function SLIDER:Think()
    if IsValid(self.Label) then self.Label:SetTextColor(UI.GetTheme().text) end
end
vgui.Register("ImperialSlider",SLIDER,"DNumSlider")

local TABS={}
function TABS:Init()
    self:SetFadeTime(0.12)
end
function TABS:Paint(w,h)
    local t=UI.GetTheme()
    draw.RoundedBox(8,0,0,w,h,t.panel)
end
vgui.Register("ImperialTabs",TABS,"DPropertySheet")

local DATA={}
function DATA:Init()
    self:SetMultiSelect(false)
    self:SetDataHeight(UI.Scale(28))
end
function DATA:Paint(w,h)
    draw.RoundedBox(6,0,0,w,h,UI.GetTheme().panel)
end
vgui.Register("ImperialDataTable",DATA,"DListView")

function UI.Frame(title,width,height)
    local frame=vgui.Create("DFrame")
    frame:SetSize(math.min(width or UI.Scale(600),ScrW()-16),math.min(height or UI.Scale(420),ScrH()-16))
    frame:Center()
    frame:SetTitle("")
    frame:ShowCloseButton(false)
    frame:DockPadding(16,UI.Scale(58),16,16)
    frame.Paint=function(_,w,h)
        local t=UI.GetTheme()
        draw.RoundedBox(10,0,0,w,h,t.background)
        draw.SimpleText(tostring(title),"ImperialUI.Title",16,UI.Scale(29),t.text,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
    end
    local close=vgui.Create("ImperialButton",frame)
    close:SetText("X")
    close:SetVariant("secondary")
    close:SetSize(UI.Scale(36),UI.Scale(32))
    close:SetPos(frame:GetWide()-UI.Scale(46),UI.Scale(12))
    close.DoClick=function() frame:Close() end
    frame:MakePopup()
    return frame
end

function UI.Confirm(title,message,onConfirm)
    local frame=UI.Frame(title,UI.Scale(440),UI.Scale(250))
    frame:SetKeyboardInputEnabled(true)
    frame:DoModal()
    local controls=vgui.Create("DPanel",frame)
    controls:SetPaintBackground(false)
    controls:Dock(BOTTOM)
    controls:SetTall(UI.Scale(44))
    local yes=vgui.Create("ImperialButton",controls)
    yes:Dock(RIGHT) yes:SetWide(UI.Scale(110)) yes:SetText("Confirm")
    local resolved=false
    yes.DoClick=function()
        if resolved then return end
        resolved=true
        frame:Close()
        if onConfirm then onConfirm() end
    end
    local no=vgui.Create("ImperialButton",controls)
    no:Dock(RIGHT) no:DockMargin(0,0,8,0) no:SetWide(UI.Scale(90))
    no:SetVariant("secondary") no:SetText("Cancel") no.DoClick=function() resolved=true frame:Close() end
    local label=vgui.Create("ImperialLabel",frame)
    label:Dock(FILL) label:SetWrap(true) label:SetContentAlignment(7) label:SetText(tostring(message))
    return frame
end

-- Client-only notification queue, bounded in size and lifetime.
UI.Toasts = UI.Toasts or {}
function UI.Notify(message,kind,duration)
    local raw=tostring(message)
    local text=UI.UTF8Prefix(raw,120)
    text=text:gsub("[\r\n]", " ")
    if #UI.Toasts >= 5 then table.remove(UI.Toasts,1) end
    UI.Toasts[#UI.Toasts+1]={text=text,kind=kind,expires=RealTime()+math.Clamp(tonumber(duration) or 4,1,15)}
end
hook.Add("HUDPaint","ImperialUI.Toasts",function()
    local t=UI.GetTheme()
    for i=#UI.Toasts,1,-1 do if UI.Toasts[i].expires<=RealTime() then table.remove(UI.Toasts,i) end end
    for i,item in ipairs(UI.Toasts) do
        local w,h=math.min(UI.Scale(370),ScrW()-20),UI.Scale(42)
        local x,y=ScrW()-w-10,ScrH()-i*(h+8)-20
        local color=(item.kind == "success" and t.success) or (item.kind == "danger" and t.danger) or t.accent
        if not IsColor(color) then color=t.accent end
        draw.RoundedBox(7,x,y,w,h,t.panel)
        draw.RoundedBox(3,x,y,4,h,color)
        surface.SetFont("ImperialUI.Body")
        local text=item.text
        -- Fit text to toast width without cutting UTF-8 bytes mid-character.
        while #text>0 and surface.GetTextSize(text)>w-22 do text=UI.UTF8DropLast(text) end
        draw.SimpleText(text,"ImperialUI.Body",x+12,y+h/2,t.text,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
    end
end)
