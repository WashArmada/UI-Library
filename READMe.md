# Docs for Shell Usage
### Windows: 
```lua
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/WashArmada/UI-Library/refs/heads/main/Core/Functions.lua"))() --loads the external library
local Window = Library:Window({
    title = "Washiez Cheat Hub", -- title
    description = "Made by care and precision.", -- your desc
    theme = "Indigo", -- theme
    keybind = Enum.KeyCode.U --  to open or close
})
```
### Tabs: 
```lua
local Tab = Window:Tab("Name", "rbxassetid://IconIdHere") -- ur icon needs to be sum like rbxassetid://210837402
```

### Buttons: 
```lua
local Button = Tab:Button({
  title = "whatever name you need for the button",
  callback = function()
     -- ur code when clicking the button
  end
})
```

### Paragraph: 
```lua
local Button = Tab:Paragraph({
  title = "the title DUH",
  text = "idk put ur text here"
})
```
