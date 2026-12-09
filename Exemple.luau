local Shell = loadstring(game:HttpGet("https://raw.githubusercontent.com/WashArmada/UI-Library/refs/heads/main/Core/Functions.lua"))() -- this loads the library
local Window = Shell:Window({
    title = "Washiez Hub", -- ur title
    description = "Made with care and precision.", -- subtitle
    theme = "Amethyst" -- put ur theme here (adding theme names soon)
})

local user = Window:Tab("User", "rbxassetid://37192984") -- the args are Window:Tab("TabNameHere", "rbxassetid://iconId")
local button = user:Button({
    title = "See Script Identity",
    callback = function() -- use callback or Callback to make a script for the button
       printidentity() -- between the function() and end, its the code
    end
})
