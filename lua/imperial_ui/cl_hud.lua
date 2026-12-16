local UI=ImperialUI
local widgets={}
local count=0
local anchors={top_left=true,top_right=true,bottom_left=true,bottom_right=true,center=true}
function UI.RegisterHUD(id,options,provider)
    assert(type(id)=="string" and #id<=48 and id:match("^[a-z][a-z0-9_]*$"),"invalid HUD identifier")
    assert(type(options)=="table" and type(provider)=="function","options and provider required")
    assert(not widgets[id] and count<32,"duplicate HUD or capacity reached")
    local anchor=options.anchor or "bottom_left"
    assert(anchors[anchor],"invalid anchor")
    local width,height=options.width or 240,options.height or 72
    assert(type(width)=="number" and width>=100 and width<=800 and type(height)=="number" and height>=48 and height<=200,"invalid HUD size")
    local margin=options.margin or 16
    assert(type(margin)=="number" and margin>=0 and margin<=500,"invalid HUD margin")
    widgets[id]={anchor=anchor,width=width,height=height,margin=margin,provider=provider,nextUpdate=0}
    count=count+1
end
function UI.RemoveHUD(id)
    if not widgets[id] then return false end
    widgets[id]=nil
    count=count-1
    return true
end
hook.Add("HUDPaint","ImperialUI.Widgets",function()
    local now=RealTime()
    for id,widget in pairs(widgets) do
        if now>=widget.nextUpdate then
            widget.nextUpdate=now+0.25
            local ok,data=pcall(widget.provider)
            widget.data=nil
            if ok and type(data)=="table" and type(data.label)=="string" and type(data.value)=="number" and data.value==data.value and math.abs(data.value)<math.huge then
                widget.data={label=UI.UTF8Prefix(data.label,96),value=UI.Clamp01(data.value)}
            end
        end
        local data=widget.data
        if data then
            local x,y,w,h=UI.AnchorRect(ScrW(),ScrH(),UI.Scale(widget.width),UI.Scale(widget.height),widget.anchor,UI.Scale(widget.margin))
            if w>=80 and h>=40 then
                local t=UI.GetTheme()
                draw.RoundedBox(8,x,y,w,h,t.panel)
                local text=data.label
                surface.SetFont("ImperialUI.Body")
                while #text>0 and surface.GetTextSize(text)>w-24 do text=UI.UTF8DropLast(text) end
                draw.SimpleText(text,"ImperialUI.Body",x+12,y+10,t.text,TEXT_ALIGN_LEFT,TEXT_ALIGN_TOP)
                draw.RoundedBox(3,x+12,y+h-16,w-24,6,t.border)
                local fill=math.floor((w-24)*data.value)
                if fill>0 then draw.RoundedBox(3,x+12,y+h-16,fill,6,t.accent) end
            end
        end
    end
end)
concommand.Add("imperial_ui_hud_demo",function()
    if UI.RemoveHUD("demo_health") then return end
    UI.RegisterHUD("demo_health",{anchor="bottom_left"},function()
        local ply=LocalPlayer()
        if not IsValid(ply) then return nil end
        return {label="Health: "..ply:Health(),value=ply:Health()/math.max(1,ply:GetMaxHealth())}
    end)
end)
