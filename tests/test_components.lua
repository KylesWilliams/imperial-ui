-- Verify class registration and context-menu behavior without claiming VGUI rendering.
Color=function(r,g,b,a) return {r=r,g=g,b=b,a=a or 255} end
ScrH=function() return 900 end
surface={CreateFont=function() end}
hook={Add=function() end}
local classes={}
vgui={Register=function(name,methods,base) classes[name]={methods=methods,base=base} end}
local options={}
DermaMenu=function()
    return {
        AddOption=function(_,label,action)
            local o={label=label,action=action,enabled=true}
            function o:SetIcon(icon) self.icon=icon end
            function o:SetEnabled(enabled) self.enabled=enabled end
            options[#options+1]=o
            return o
        end,
        Open=function(self) self.opened=true end
    }
end
dofile("lua/imperial_ui/sh_theme.lua")
dofile("lua/imperial_ui/cl_components.lua")
local expected={
    ImperialCheckbox="DCheckBoxLabel", ImperialSlider="DNumSlider",
    ImperialTabs="DPropertySheet", ImperialDataTable="DListView",
    ImperialTextInput="DTextEntry", ImperialSelect="DComboBox"
}
for name,base in pairs(expected) do assert(classes[name].base==base) end
local count=0
local menu=ImperialUI.ContextMenu({
    {label="First",action=function() count=count+1 end},
    {label="Second",action=function() count=count+10 end,disabled=true}
})
assert(menu.opened and #options==2 and not options[2].enabled)
options[1].action()
assert(count==1)
assert(not pcall(function() ImperialUI.ContextMenu({{label="Invalid"}}) end))
print("Mocked component registration and menu tests passed")
