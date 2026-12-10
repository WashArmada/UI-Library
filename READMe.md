# Shell UI Library Docs

### Windows
```lua
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/WashArmada/UI-Library/refs/heads/main/Core/Functions.lua"))()

local Window = Library:Window({
    title = "My UI", -- window title
    description = "My description", -- window description
    theme = "Indigo", -- UI theme
    keybind = Enum.KeyCode.RightShift -- open/close key
})
```

### Tabs
```lua
local Tab = Window:Tab("Main", "rbxassetid://123456") -- tab name and icon
```

### Sections
```lua
local Section = Tab:Section({
    title = "Main Section", -- section title
    description = "Main options" -- section description
})
```

### Paragraphs
```lua
Tab:Paragraph({
    title = "Information", -- paragraph title
    description = "Some information here" -- paragraph text
})
```

### Buttons
```lua
Tab:Button({
    title = "Click Me", -- button title
    description = "Click to run", -- button description
    callback = function()
        print("Clicked") -- runs when clicked
    end
})
```

### Toggles
```lua
Tab:Toggle({
    title = "Enabled", -- toggle title
    default = false, -- starting state
    callback = function(value)
        print(value) -- returns true or false
    end
})
```

### Sliders
```lua
Tab:Slider({
    title = "Walk Speed", -- slider title
    range = {0, 100}, -- minimum and maximum
    increment = 1, -- step amount
    default = 16, -- starting value
    suffix = " WS", -- text after value
    callback = function(value)
        print(value) -- selected number
    end
})
```

### Dropdowns
```lua
Tab:Dropdown({
    title = "Select", -- dropdown title
    options = {"Option 1", "Option 2"}, -- available options
    default = "Option 1", -- starting option
    callback = function(value)
        print(value) -- selected option
    end
})
```

### Inputs
```lua
Tab:Input({
    title = "Username", -- input title
    placeholder = "Enter username", -- placeholder text
    callback = function(value)
        print(value) -- entered text
    end
})
```

### Keybinds
```lua
Tab:Keybind({
    title = "Fly Key", -- keybind title
    default = Enum.KeyCode.E, -- starting key
    callback = function(key)
        print(key) -- pressed key
    end
})
```

### Color Pickers
```lua
Tab:ColorPicker({
    title = "UI Color", -- picker title
    default = Color3.fromRGB(255, 0, 0), -- starting color
    callback = function(color)
        print(color) -- selected color
    end
})
```

### Notifications
```lua
Library:Notify({
    title = "Notice", -- notification title
    description = "Something happened", -- notification text
    duration = 5, -- seconds before closing
    actions = {
        {
            title = "Okay", -- action button text
            callback = function()
                print("Okay pressed")
            end
        }
    }
})
```

### Updating Elements
```lua
Section:Set("New Title", "New Description") -- update section
Paragraph:Set({title = "New Title", description = "New Text"}) -- update paragraph
Button:Set("New Title", "New Description") -- update button
Toggle:Set(true) -- change toggle state
Slider:Set(50) -- change slider value
Dropdown:Set("Option 2") -- change selected option
Dropdown:Refresh({"A", "B", "C"}) -- replace dropdown options
Input:Set("New Text") -- change input text
Keybind:Set(Enum.KeyCode.F) -- change keybind
ColorPicker:Set(Color3.fromRGB(0, 255, 0)) -- change color
```
