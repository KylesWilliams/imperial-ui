# Imperial UI

[![CI](https://github.com/KylesWilliams/imperial-ui/actions/workflows/lua.yml/badge.svg?branch=main)](https://github.com/KylesWilliams/imperial-ui/actions/workflows/lua.yml)

**Development preview · v0.4.0 · MIT · Garry's Mod / GLua**

A lightweight, dependency-free client-side VGUI component library for building consistent game interfaces. It provides a common theme and reusable widgets rather than forcing developers to rewrite paint functions for every panel.

## Installation

Copy the repository into `garrysmod/addons/imperial-ui/` and restart the game/server. Open the client console and run `imperial_ui_demo` to see the component showcase.

## Components

| API | Description |
|---|---|
| ImperialButton | Animated hover, primary/secondary/danger variants, native tooltips |
| ImperialCard | Rounded theme-aware container |
| ImperialProgress | Animated progress with values 0–1 |
| ImperialLabel | Theme-aware text |
| ImperialUI.Frame(title,w,h) | Styled popup frame |
| ImperialUI.Confirm(title,message,callback) | Modal confirmation |
| ImperialUI.Notify(message,kind,duration) | Bounded local HUD toast queue |
| ImperialUI.SetTheme(name) | Switch dark/light themes |
| ImperialUI.Scale(n) | Bounded resolution scaling helper |

## Example

```lua
local UI = ImperialUI
local frame = UI.Frame("My addon", 500, 300)
local card = vgui.Create("ImperialCard", frame)
card:Dock(FILL)
local button = vgui.Create("ImperialButton", card)
button:Dock(TOP)
button:SetText("Hello")
button.DoClick = function() UI.Notify("Hello from my addon!", "success", 4) end
```

Use standard VGUI docking and layout methods. The library does not send network messages and does not require Imperial Core. UI callbacks are client-side; your server must independently validate any game-state changes requested by your own addon.

## Tests and limitations

Run `lua5.1 tests/test_theme.lua` for pure theme helpers with mocks. GMod rendering, keyboard accessibility, different screen resolutions, and multiplayer behavior have not yet been verified in-game. This is a development preview, not a production-tested framework. The demo uses native tooltips and text buttons; no external font or artwork is bundled.

Independent community project; not affiliated with Facepunch. No Imperial Medieval server code is included.

## Imperial Open Source

Companion standalone projects:
- [imperial-model-tools](https://github.com/KylesWilliams/imperial-model-tools)
- [imperial-devkit](https://github.com/KylesWilliams/imperial-devkit)

See [TESTING.md](TESTING.md) for verified CI results and outstanding engine acceptance tests. These libraries do not require or include the private Imperial game server.

## Form controls and context menus

Create `ImperialTextInput` (extends DTextEntry) and `ImperialSelect` (extends DComboBox) with `vgui.Create`. Use their native APIs, including `GetValue`, `AddChoice` and `OnSelect`. `ImperialUI.ContextMenu({{label="Example",action=function() print("clicked") end}})` opens a native DermaMenu; an optional `disabled` flag and `icon` are supported. These controls are in the expanded scrollable demo. Runtime rendering and keyboard behavior still require a real GMod client.

## Settings and data controls

`ImperialCheckbox`, `ImperialSlider`, `ImperialTabs` and `ImperialDataTable` wrap native DCheckBoxLabel, DNumSlider, DPropertySheet and DListView. Use native methods such as SetChecked/GetChecked, SetMinMax, OnValueChanged, AddSheet, AddColumn and AddLine. Run `imperial_ui_controls` in the client console for a second interactive showcase. Native subcontrols may retain engine-default styling; in-game rendering and event behavior remain unverified.

## HUD widgets and custom palettes

Register a complete palette using `ImperialUI.RegisterTheme(name,palette)` with the same color keys as the built-in dark theme. Colors are copied on registration. Select it with SetTheme. Register an opt-in client progress widget:

```lua
ImperialUI.RegisterHUD("example",{anchor="top_right",width=240,height=72},function()
    return {label="Example progress",value=0.65}
end)
```

Providers run at most four times per second per widget, must return a short label and finite normalized value, and can return nil to hide. Remove with RemoveHUD(id). Up to 32 widgets; anchors are independent and widgets sharing an anchor may overlap. The library does not replace the game's default HUD. Toggle a local health example with `imperial_ui_hud_demo`. Layout math is tested; actual game rendering and performance are unverified.
