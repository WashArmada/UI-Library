local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer

local Library = {}
Library.__index = Library

local Themes = {
    Charcoal = Color3.fromRGB(30, 30, 30),
    Amber = Color3.fromRGB(255, 175, 0),
    Ice = Color3.fromRGB(135, 196, 247),
    Indigo = Color3.fromRGB(86, 0, 250),
    Sunny = Color3.fromRGB(237, 255, 0),
    GrannyApple = Color3.fromRGB(191, 255, 0),
    Obsidian = Color3.fromRGB(20, 22, 28),
    Midnight = Color3.fromRGB(25, 30, 45),
    Titanium = Color3.fromRGB(100, 110, 125),
    Steel = Color3.fromRGB(85, 100, 120),
    Arctic = Color3.fromRGB(175, 220, 245),
    Glacier = Color3.fromRGB(120, 190, 220),
    Azure = Color3.fromRGB(45, 130, 220),
    Cobalt = Color3.fromRGB(40, 85, 190),
    Sapphire = Color3.fromRGB(35, 65, 145),
    Royal = Color3.fromRGB(75, 65, 200),
    Amethyst = Color3.fromRGB(145, 105, 210),
    Lavender = Color3.fromRGB(185, 165, 230),
    Orchid = Color3.fromRGB(195, 115, 200),
    Mauve = Color3.fromRGB(160, 115, 150),
    Rose = Color3.fromRGB(220, 115, 145),
    Blush = Color3.fromRGB(235, 155, 165),
    Coral = Color3.fromRGB(240, 120, 100),
    Terracotta = Color3.fromRGB(180, 95, 75),
    Copper = Color3.fromRGB(175, 110, 75),
    Bronze = Color3.fromRGB(155, 115, 70),
    Champagne = Color3.fromRGB(220, 195, 155),
    Sandstone = Color3.fromRGB(190, 165, 130),
    Mocha = Color3.fromRGB(115, 85, 70),
    Espresso = Color3.fromRGB(65, 48, 42),
    Walnut = Color3.fromRGB(90, 65, 50),
    Olive = Color3.fromRGB(115, 125, 65),
    Matcha = Color3.fromRGB(145, 165, 110),
    Sage = Color3.fromRGB(155, 175, 150),
    Emerald = Color3.fromRGB(35, 145, 100),
    Jade = Color3.fromRGB(50, 165, 135),
    Teal = Color3.fromRGB(35, 145, 145),
    Aquamarine = Color3.fromRGB(100, 205, 190),
    Forest = Color3.fromRGB(35, 90, 65),
    Pine = Color3.fromRGB(40, 75, 65),
    Moss = Color3.fromRGB(105, 125, 85),
    Citrus = Color3.fromRGB(190, 210, 65),
    Marigold = Color3.fromRGB(220, 165, 55),
    Saffron = Color3.fromRGB(225, 175, 65),
    Tangerine = Color3.fromRGB(235, 130, 55),
    Papaya = Color3.fromRGB(245, 155, 105),
    Salmon = Color3.fromRGB(220, 125, 115),
    Crimson = Color3.fromRGB(165, 40, 60),
    Burgundy = Color3.fromRGB(105, 35, 55),
    Garnet = Color3.fromRGB(125, 35, 50),
    Fuchsia = Color3.fromRGB(205, 65, 155),
    Neon = Color3.fromRGB(0, 230, 190),
    Cyber = Color3.fromRGB(45, 190, 255),
    Electric = Color3.fromRGB(115, 85, 255),
    Plasma = Color3.fromRGB(185, 65, 255),
    Laser = Color3.fromRGB(100, 255, 210),
    TitaniumBlue = Color3.fromRGB(90, 135, 165),
    Denim = Color3.fromRGB(65, 105, 155),
    Slate = Color3.fromRGB(90, 105, 120),
    Graphite = Color3.fromRGB(50, 55, 65),
    Concrete = Color3.fromRGB(125, 130, 135),
    Pearl = Color3.fromRGB(225, 225, 215),
    Ivory = Color3.fromRGB(240, 235, 215),
    Porcelain = Color3.fromRGB(225, 235, 240),
    Onyx = Color3.fromRGB(15, 15, 18),
    Shadow = Color3.fromRGB(40, 42, 50),
    Storm = Color3.fromRGB(65, 75, 90),
    Dusk = Color3.fromRGB(85, 75, 110),
    Twilight = Color3.fromRGB(75, 65, 120),
    Horizon = Color3.fromRGB(100, 155, 190),
    Coastal = Color3.fromRGB(85, 175, 190),
    Lagoon = Color3.fromRGB(35, 155, 170),
    Atlantis = Color3.fromRGB(30, 110, 155),
    Vintage = Color3.fromRGB(160, 135, 105),
    Desert = Color3.fromRGB(195, 155, 105),
    Canyon = Color3.fromRGB(165, 95, 70),
    Redwood = Color3.fromRGB(120, 65, 55),
    Carbon = Color3.fromRGB(35, 38, 42),
    Mercury = Color3.fromRGB(170, 180, 190),
    TitaniumWhite = Color3.fromRGB(215, 225, 235),
    Celestial = Color3.fromRGB(125, 155, 220),
    Cosmos = Color3.fromRGB(65, 55, 115),
    Nebula = Color3.fromRGB(125, 75, 155),
    Aurora = Color3.fromRGB(85, 195, 155),
    Sterling = Color3.fromRGB(155, 165, 175),
    Pistachio = Color3.fromRGB(175, 195, 125),
    Eucalyptus = Color3.fromRGB(39, 138, 91),
    LagoonBlue = Color3.fromRGB(55, 145, 175),
    ArcticBlue = Color3.fromRGB(145, 205, 225),
    Sunset = Color3.fromRGB(225, 105, 95),
    Ember = Color3.fromRGB(195, 85, 55),
    Honey = Color3.fromRGB(200, 155, 65),
    Vanilla = Color3.fromRGB(230, 215, 175),
    Driftwood = Color3.fromRGB(155, 140, 120),
}

local function BuildPalette(accent)
    local darkBase = Color3.fromRGB(14, 14, 16)
    local lightBase = Color3.fromRGB(255, 255, 255)
    return {
        Accent = accent,
        MainBg = darkBase:Lerp(accent, 0.14),
        SideBarBg = darkBase:Lerp(accent, 0.08),
        ElementBg = darkBase:Lerp(accent, 0.10),
        ElementHover = darkBase:Lerp(accent, 0.22),
        InputBg = darkBase:Lerp(accent, 0.16),
        Border = darkBase:Lerp(accent, 0.32),
        Divider = darkBase:Lerp(accent, 0.28),
        TextPrimary = lightBase:Lerp(accent, 0.06),
        TextSecondary = lightBase:Lerp(accent, 0.25),
    }
end

local function GetOption(options, keys, default)
    if not options then
        return default
    end
    if type(keys) == "table" then
        for _, k in ipairs(keys) do
            if options[k] ~= nil then
                return options[k]
            end
        end
    elseif options[keys] ~= nil then
        return options[keys]
    end
    return default
end

local function MakeDraggable(frame)
    local dragToggle = false
    local dragSpeed = 0.25
    local dragStart = nil
    local startPos = nil

    local function updateInput(input)
        local delta = input.Position - dragStart
        local position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
        TweenService:Create(frame, TweenInfo.new(dragSpeed), { Position = position }):Play()
    end

    frame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragToggle = true
            dragStart = input.Position
            startPos = frame.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragToggle = false
                end
            end)
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch then
            if dragToggle then
                updateInput(input)
            end
        end
    end)
end

function Library:Window(options)
    options = options or {}
    local Title = GetOption(options, { "title", "Title", "Name" }, "Shell")
    local Description = GetOption(options, { "description", "Description", "Subtitle" }, "by The Aequalis Team")
    local FooterText = GetOption(options, { "footer", "Footer" }, "add @hashsotuff on Discord for support")
    local VersionText = GetOption(options, { "version", "Version" }, "4.25.1")
    local BuildText = GetOption(options, { "build", "Build" }, "Public")
    local ThemeArg = GetOption(options, { "theme", "Theme" }, "Plasma")
    local ToggleKey = GetOption(options, { "keybind", "Keybind", "ToggleKey" }, Enum.KeyCode.RightShift)

    local RawAccent = (typeof(ThemeArg) == "Color3" and ThemeArg) or Themes[ThemeArg] or Themes.Plasma
    local Palette = BuildPalette(RawAccent)
    local Theme = {
        Accent = Palette.Accent,
        Secondary = Palette.InputBg,
        Element = Palette.ElementBg,
        Hover = Palette.ElementHover,
        Stroke = Palette.Border,
        Main = Palette.MainBg,
        Sidebar = Palette.SideBarBg,
        Text = Palette.TextPrimary,
        MutedText = Palette.TextSecondary,
    }
    local ThemeBindings = {}

    local function BindTheme(instance, property, shadeKey)
        instance[property] = Palette[shadeKey]
        table.insert(ThemeBindings, { Instance = instance, Property = property, Shade = shadeKey })
    end

    local existingGui = CoreGui:FindFirstChild("UI_Library")
    if existingGui then
        existingGui:Destroy()
    end

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "UI_Library"
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.ResetOnSpawn = false
    ScreenGui.Parent = CoreGui

    local MainCanvas = Instance.new("Frame", ScreenGui)
    MainCanvas.Name = "Main"
    MainCanvas.AnchorPoint = Vector2.new(0.5, 0.5)
    MainCanvas.BackgroundTransparency = 0.12
    MainCanvas.BorderSizePixel = 0
    MainCanvas.ClipsDescendants = true
    MainCanvas.Position = UDim2.new(0.5, 0, 0.5, 0)
    MainCanvas.Size = UDim2.new(0, 514, 0, 339)
    BindTheme(MainCanvas, "BackgroundColor3", "MainBg")

    local MainScale = Instance.new("UIScale", MainCanvas)
    MainScale.Scale = 1

    local MainCorner = Instance.new("UICorner", MainCanvas)

    local MainStroke = Instance.new("UIStroke", MainCanvas)
    MainStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    MainStroke.Thickness = 1.25
    BindTheme(MainStroke, "Color", "Border")

    local BackgroundImage = Instance.new("ImageLabel", MainCanvas)
    BackgroundImage.Name = "Background"
    BackgroundImage.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    BackgroundImage.BackgroundTransparency = 0.65
    BackgroundImage.BorderSizePixel = 0
    BackgroundImage.Image = "rbxassetid://17364211900"
    BackgroundImage.ImageTransparency = 0.82
    BackgroundImage.ScaleType = Enum.ScaleType.Crop
    BackgroundImage.Size = UDim2.new(1, 0, 1, 0)
    BackgroundImage.ZIndex = 0
    BindTheme(BackgroundImage, "ImageColor3", "Accent")

    local BackgroundCorner = Instance.new("UICorner", BackgroundImage)

    local BackgroundGradient = Instance.new("UIGradient", BackgroundImage)
    BackgroundGradient.Rotation = 45
    BackgroundGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0.000, 0),
        NumberSequenceKeypoint.new(0.188, 0.53125),
        NumberSequenceKeypoint.new(0.487, 0),
        NumberSequenceKeypoint.new(0.705, 0.70625),
        NumberSequenceKeypoint.new(1.000, 0),
    })

    local TopTitleLabel = Instance.new("TextLabel", MainCanvas)
    TopTitleLabel.Name = "Title"
    TopTitleLabel.BackgroundTransparency = 1
    TopTitleLabel.BorderSizePixel = 0
    TopTitleLabel.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
    TopTitleLabel.Position = UDim2.new(0, 66, 0, 0)
    TopTitleLabel.RichText = true
    TopTitleLabel.Size = UDim2.new(0, 437, 0, 31)
    TopTitleLabel.Text = string.format("<b>%s</b> <font color='rgb(135, 135, 145)'>  %s</font>", Title, Description)
    TopTitleLabel.TextSize = 14
    TopTitleLabel.TextXAlignment = Enum.TextXAlignment.Left
    BindTheme(TopTitleLabel, "TextColor3", "TextPrimary")

    local TopDivider = Instance.new("Frame", MainCanvas)
    TopDivider.Name = "TopDivider"
    TopDivider.AnchorPoint = Vector2.new(0.5, 0.5)
    TopDivider.BorderSizePixel = 0
    TopDivider.Position = UDim2.new(0.555, 0, 0, 32)
    TopDivider.Size = UDim2.new(0, 460, 0, 1)
    BindTheme(TopDivider, "BackgroundColor3", "Divider")

    local ProfileImage = Instance.new("ImageLabel", MainCanvas)
    ProfileImage.Name = "Profile"
    ProfileImage.AnchorPoint = Vector2.new(1, 0)
    ProfileImage.BackgroundTransparency = 1
    ProfileImage.BorderSizePixel = 0
    ProfileImage.ClipsDescendants = true
    ProfileImage.Image = "rbxassetid://76226523669996"
    ProfileImage.Position = UDim2.new(1, -10, 0, 5)
    ProfileImage.ScaleType = Enum.ScaleType.Fit
    ProfileImage.Size = UDim2.new(0, 20, 0, 20)
    task.spawn(function()
        if LocalPlayer then
            local content, isReady = Players:GetUserThumbnailAsync(
                LocalPlayer.UserId,
                Enum.ThumbnailType.HeadShot,
                Enum.ThumbnailSize.Size100x100
            )
            if isReady then
                ProfileImage.Image = content
            end
        end
    end)
    local ProfileCorner = Instance.new("UICorner", ProfileImage)
    ProfileCorner.CornerRadius = UDim.new(1, 0)
    local ProfileStroke = Instance.new("UIStroke", ProfileImage)
    ProfileStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    ProfileStroke.Thickness = 1.25
    BindTheme(ProfileStroke, "Color", "Border")
    local BottomDivider = Instance.new("Frame", MainCanvas)
    BottomDivider.Name = "BottomDivider"
    BottomDivider.AnchorPoint = Vector2.new(0.5, 0.5)
    BottomDivider.BorderSizePixel = 0
    BottomDivider.Position = UDim2.new(0.555, 0, 0, 310)
    BottomDivider.Size = UDim2.new(0, 460, 0, 1)
    BindTheme(BottomDivider, "BackgroundColor3", "Divider")
    local BottomTitleLabel = Instance.new("TextLabel", MainCanvas)
    BottomTitleLabel.Name = "AtBottomTitle"
    BottomTitleLabel.BackgroundTransparency = 1
    BottomTitleLabel.BorderSizePixel = 0
    BottomTitleLabel.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
    BottomTitleLabel.Position = UDim2.new(0.13, 0, -0.00974, 310)
    BottomTitleLabel.RichText = true
    BottomTitleLabel.Size = UDim2.new(0, 437, 0, 34)
    BottomTitleLabel.Text = FooterText
    BottomTitleLabel.TextSize = 14
    BottomTitleLabel.TextXAlignment = Enum.TextXAlignment.Left
    BindTheme(BottomTitleLabel, "TextColor3", "TextSecondary")
    local BuildBadge = Instance.new("Frame", MainCanvas)
    BuildBadge.Name = "Build"
    BuildBadge.AutomaticSize = Enum.AutomaticSize.X
    BuildBadge.BackgroundTransparency = 0.85
    BuildBadge.BorderSizePixel = 0
    BuildBadge.Position = UDim2.new(0, 397, 0, 315)
    BuildBadge.Size = UDim2.new(0, 50, 0, 19)
    BuildBadge.ZIndex = 2
    BindTheme(BuildBadge, "BackgroundColor3", "Accent")
    local BuildCorner = Instance.new("UICorner", BuildBadge)
    BuildCorner.CornerRadius = UDim.new(0, 3)
    local BuildLabel = Instance.new("TextLabel", BuildBadge)
    BuildLabel.Name = "ChannelType"
    BuildLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    BuildLabel.AutomaticSize = Enum.AutomaticSize.X
    BuildLabel.BackgroundTransparency = 1
    BuildLabel.BorderSizePixel = 0
    BuildLabel.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
    BuildLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
    BuildLabel.Size = UDim2.new(1, 0, 1, 0)
    BuildLabel.Text = BuildText
    BuildLabel.TextSize = 10
    BuildLabel.ZIndex = 2
    BindTheme(BuildLabel, "TextColor3", "Accent")
    local VersionBadge = Instance.new("Frame", MainCanvas)
    VersionBadge.Name = "Version"
    VersionBadge.AutomaticSize = Enum.AutomaticSize.X
    VersionBadge.BackgroundTransparency = 0.85
    VersionBadge.BorderSizePixel = 0
    VersionBadge.Position = UDim2.new(0, 456, 0, 315)
    VersionBadge.Size = UDim2.new(0, 49, 0, 19)
    VersionBadge.ZIndex = 2
    BindTheme(VersionBadge, "BackgroundColor3", "ElementBg")
    local VersionCorner = Instance.new("UICorner", VersionBadge)
    VersionCorner.CornerRadius = UDim.new(0, 3)
    local VersionLabel = Instance.new("TextLabel", VersionBadge)
    VersionLabel.Name = "ChannelType"
    VersionLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    VersionLabel.AutomaticSize = Enum.AutomaticSize.X
    VersionLabel.BackgroundTransparency = 1
    VersionLabel.BorderSizePixel = 0
    VersionLabel.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
    VersionLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
    VersionLabel.Size = UDim2.new(1, 0, 1, 0)
    VersionLabel.Text = VersionText
    VersionLabel.TextSize = 10
    VersionLabel.ZIndex = 2
    BindTheme(VersionLabel, "TextColor3", "TextSecondary")
    local SideBar = Instance.new("Frame", MainCanvas)
    SideBar.Name = "SideBar"
    SideBar.BackgroundTransparency = 0.35
    SideBar.BorderSizePixel = 0
    SideBar.ClipsDescendants = true
    SideBar.Position = UDim2.new(0, 0, 0, 0)
    SideBar.Size = UDim2.new(0, 55, 1, 0)
    BindTheme(SideBar, "BackgroundColor3", "SideBarBg")
    local SideBarStroke = Instance.new("UIStroke", SideBar)
    SideBarStroke.Thickness = 1.25
    BindTheme(SideBarStroke, "Color", "Border")
    local SideBarLogo = Instance.new("ImageLabel", SideBar)
    SideBarLogo.Name = "Icon"
    SideBarLogo.BackgroundTransparency = 1
    SideBarLogo.BorderSizePixel = 0
    SideBarLogo.Image = "rbxassetid://125864262583458"
    SideBarLogo.Position = UDim2.new(0, -2, 0, -5)
    SideBarLogo.Size = UDim2.new(0, 57, 0, 63)
    local SideBarNameText = Instance.new("TextLabel", SideBar)
    SideBarNameText.Name = "NameText"
    SideBarNameText.BackgroundTransparency = 1
    SideBarNameText.BorderSizePixel = 0
    SideBarNameText.ClipsDescendants = true
    SideBarNameText.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
    SideBarNameText.Position = UDim2.new(0, 55, 0, 12)
    SideBarNameText.RichText = true
    SideBarNameText.Size = UDim2.new(0, 86, 0, 30)
    SideBarNameText.Text = Title
    SideBarNameText.TextSize = 14
    SideBarNameText.TextXAlignment = Enum.TextXAlignment.Left
    BindTheme(SideBarNameText, "TextColor3", "TextPrimary")
    local SideBarDivider = Instance.new("Frame", SideBar)
    SideBarDivider.Name = "Divider"
    SideBarDivider.BorderSizePixel = 0
    SideBarDivider.Position = UDim2.new(0, 0, 0.165, 0)
    SideBarDivider.Size = UDim2.new(0, 58, 0, 1)
    BindTheme(SideBarDivider, "BackgroundColor3", "Divider")
    local SideBarButtons = Instance.new("ScrollingFrame", SideBar)
    SideBarButtons.Name = "Buttons"
    SideBarButtons.AutomaticCanvasSize = Enum.AutomaticSize.Y
    SideBarButtons.BackgroundTransparency = 1
    SideBarButtons.BorderSizePixel = 0
    SideBarButtons.CanvasSize = UDim2.new(0, 0, 0, 0)
    SideBarButtons.Position = UDim2.new(0, 0, 0.18289, 0)
    SideBarButtons.ScrollBarThickness = 0
    SideBarButtons.Selectable = false
    SideBarButtons.Size = UDim2.new(1, 0, 0, 216)
    local SideBarButtonsPadding = Instance.new("UIPadding", SideBarButtons)
    SideBarButtonsPadding.PaddingLeft = UDim.new(0, 12)
    local SideBarButtonsLayout = Instance.new("UIListLayout", SideBarButtons)
    SideBarButtonsLayout.Padding = UDim.new(0, 15)
    SideBarButtonsLayout.SortOrder = Enum.SortOrder.LayoutOrder
    local SideBarButtonTemplate = Instance.new("TextButton")
    SideBarButtonTemplate.Name = "TabButton"
    SideBarButtonTemplate.Active = false
    SideBarButtonTemplate.BorderSizePixel = 0
    SideBarButtonTemplate.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
    SideBarButtonTemplate.RichText = true
    SideBarButtonTemplate.Selectable = false
    SideBarButtonTemplate.Size = UDim2.new(0, 30, 0, 30)
    SideBarButtonTemplate.TextTransparency = 1
    SideBarButtonTemplate.BackgroundColor3 = Color3.fromRGB(43, 43, 43)
    local SideBarBtnCorner = Instance.new("UICorner", SideBarButtonTemplate)
    SideBarBtnCorner.CornerRadius = UDim.new(0, 5)
    local SideBarBtnLabel = Instance.new("TextLabel", SideBarButtonTemplate)
    SideBarBtnLabel.Name = "Title"
    SideBarBtnLabel.BackgroundTransparency = 1
    SideBarBtnLabel.BorderSizePixel = 0
    SideBarBtnLabel.ClipsDescendants = true
    SideBarBtnLabel.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
    SideBarBtnLabel.Position = UDim2.new(0, 44, 0, 0)
    SideBarBtnLabel.Size = UDim2.new(0, 86, 0, 30)
    SideBarBtnLabel.Text = "Tab"
    SideBarBtnLabel.TextSize = 14
    SideBarBtnLabel.TextXAlignment = Enum.TextXAlignment.Left
    local SideBarBtnIcon = Instance.new("ImageLabel", SideBarButtonTemplate)
    SideBarBtnIcon.Name = "Icon"
    SideBarBtnIcon.AnchorPoint = Vector2.new(0.5, 0.5)
    SideBarBtnIcon.BackgroundTransparency = 1
    SideBarBtnIcon.BorderSizePixel = 0
    SideBarBtnIcon.Image = "rbxassetid://11432831839"
    SideBarBtnIcon.Position = UDim2.new(0.5, 0, 0.5, 0)
    SideBarBtnIcon.Size = UDim2.new(0, 23, 0, 23)
    local MinimizeText = Instance.new("TextLabel", SideBar)
    MinimizeText.Name = "MinimizeText"
    MinimizeText.BackgroundTransparency = 1
    MinimizeText.BorderSizePixel = 0
    MinimizeText.ClipsDescendants = true
    MinimizeText.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
    MinimizeText.Position = UDim2.new(0, 55, 0, 296)
    MinimizeText.RichText = true
    MinimizeText.Size = UDim2.new(0, 86, 0, 30)
    MinimizeText.Text = "Close"
    MinimizeText.TextSize = 14
    MinimizeText.TextXAlignment = Enum.TextXAlignment.Left
    BindTheme(MinimizeText, "TextColor3", "TextPrimary")
    local MinimizeButton = Instance.new("TextButton", SideBar)
    MinimizeButton.Name = "Minimize"
    MinimizeButton.Active = true
    MinimizeButton.AnchorPoint = Vector2.new(0.5, 1)
    MinimizeButton.BackgroundTransparency = 1
    MinimizeButton.BorderSizePixel = 0
    MinimizeButton.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
    MinimizeButton.Position = UDim2.new(0, 27, 0, 326)
    MinimizeButton.RichText = true
    MinimizeButton.Selectable = false
    MinimizeButton.Size = UDim2.new(0, 30, 0, 30)
    MinimizeButton.TextTransparency = 1
    BindTheme(MinimizeButton, "BackgroundColor3", "ElementBg")
    local MinimizeCorner = Instance.new("UICorner", MinimizeButton)
    MinimizeCorner.CornerRadius = UDim.new(0, 5)
    local MinimizeIcon = Instance.new("ImageLabel", MinimizeButton)
    MinimizeIcon.Name = "Icon"
    MinimizeIcon.AnchorPoint = Vector2.new(0.5, 0.5)
    MinimizeIcon.BackgroundTransparency = 1
    MinimizeIcon.BorderSizePixel = 0
    MinimizeIcon.Image = "rbxassetid://126724641906192"
    MinimizeIcon.Position = UDim2.new(0, 15, 0, 15)
    MinimizeIcon.Size = UDim2.new(0, 23, 0, 23)
    BindTheme(MinimizeIcon, "ImageColor3", "TextPrimary")
    local ReopenButton = Instance.new("ImageButton")
    ReopenButton.Name = "Reopen"
    ReopenButton.AnchorPoint = Vector2.new(0.5, 0.5)
    ReopenButton.BackgroundColor3 = Palette.MainBg
    ReopenButton.BackgroundTransparency = 0.12
    ReopenButton.BorderSizePixel = 0
    ReopenButton.Image = "rbxassetid://74009200286959"
    ReopenButton.Position = UDim2.new(0.5, 0, 0.5, 0)
    ReopenButton.Size = UDim2.new(0, 44, 0, 44)
    ReopenButton.Visible = false
    ReopenButton.ZIndex = 50
    ReopenButton.Parent = ScreenGui
    local ReopenScale = Instance.new("UIScale", ReopenButton)
    ReopenScale.Scale = 1
    local ReopenCorner = Instance.new("UICorner", ReopenButton)
    ReopenCorner.CornerRadius = UDim.new(0, 8)
    local ReopenStroke = Instance.new("UIStroke", ReopenButton)
    ReopenStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    ReopenStroke.Thickness = 1.25
    BindTheme(ReopenStroke, "Color", "Border")
    MakeDraggable(ReopenButton)
    local TabContainer = Instance.new("Frame", MainCanvas)
    TabContainer.Name = "TabContainer"
    TabContainer.BackgroundTransparency = 1
    TabContainer.BorderSizePixel = 0
    TabContainer.ClipsDescendants = true
    TabContainer.Position = UDim2.new(0.12062, 0, 0.10065, 0)
    TabContainer.Size = UDim2.new(0.87438, 0, 0.81661, 0)
    local TabSizeConstraint = Instance.new("UISizeConstraint", TabContainer)
    TabSizeConstraint.MaxSize = Vector2.new(800, 600)
    TabSizeConstraint.MinSize = Vector2.new(200, 150)
    local TabPageLayout = Instance.new("UIPageLayout", TabContainer)
    TabPageLayout.EasingStyle = Enum.EasingStyle.Quint
    TabPageLayout.FillDirection = Enum.FillDirection.Vertical
    TabPageLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    TabPageLayout.SortOrder = Enum.SortOrder.LayoutOrder
    TabPageLayout.TweenTime = 0.25
    TabPageLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    local TabPageTemplate = Instance.new("ScrollingFrame")
    TabPageTemplate.Name = "TabPage"
    TabPageTemplate.Active = true
    TabPageTemplate.AnchorPoint = Vector2.new(0.5, 0.5)
    TabPageTemplate.AutomaticCanvasSize = Enum.AutomaticSize.Y
    TabPageTemplate.BackgroundTransparency = 1
    TabPageTemplate.BorderSizePixel = 0
    TabPageTemplate.CanvasSize = UDim2.new(0, 0, 0, 0)
    TabPageTemplate.Position = UDim2.new(0.5, 0, 0.51985, 0)
    TabPageTemplate.ScrollBarImageTransparency = 0.25
    TabPageTemplate.ScrollBarThickness = 2
    TabPageTemplate.Size = UDim2.new(1, 0, 1, 0)
    local TabPageLayoutList = Instance.new("UIListLayout", TabPageTemplate)
    TabPageLayoutList.HorizontalAlignment = Enum.HorizontalAlignment.Center
    TabPageLayoutList.Padding = UDim.new(0, 6)
    TabPageLayoutList.SortOrder = Enum.SortOrder.LayoutOrder
    local TabPagePadding = Instance.new("UIPadding", TabPageTemplate)
    TabPagePadding.PaddingBottom = UDim.new(0, 8)
    TabPagePadding.PaddingLeft = UDim.new(0, 5)
    TabPagePadding.PaddingRight = UDim.new(0, 5)
    TabPagePadding.PaddingTop = UDim.new(0, 8)
    local DividerTemplate = Instance.new("Frame")
    DividerTemplate.Name = "Divider"
    DividerTemplate.BorderSizePixel = 0
    DividerTemplate.Size = UDim2.new(1, -10, 0, 1)
    local SectionTemplate = Instance.new("Frame")
    SectionTemplate.Name = "SectionTitle"
    SectionTemplate.BackgroundTransparency = 1
    SectionTemplate.BorderSizePixel = 0
    SectionTemplate.Size = UDim2.new(1, -10, 0, 18)
    local SectionTitleLabel = Instance.new("TextLabel", SectionTemplate)
    SectionTitleLabel.Name = "Title"
    SectionTitleLabel.BackgroundTransparency = 1
    SectionTitleLabel.BorderSizePixel = 0
    SectionTitleLabel.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
    SectionTitleLabel.Position = UDim2.new(0, 2, 0, 2)
    SectionTitleLabel.Size = UDim2.new(1, -4, 0, 14)
    SectionTitleLabel.Text = "Section"
    SectionTitleLabel.TextScaled = true
    SectionTitleLabel.TextSize = 13
    SectionTitleLabel.TextWrapped = true
    SectionTitleLabel.TextXAlignment = Enum.TextXAlignment.Left
    local SectionTitleConstraint = Instance.new("UITextSizeConstraint", SectionTitleLabel)
    SectionTitleConstraint.MaxTextSize = 13
    local ButtonTemplate = Instance.new("Frame")
    ButtonTemplate.Name = "Button"
    ButtonTemplate.BackgroundTransparency = 0.25
    ButtonTemplate.BorderSizePixel = 0
    ButtonTemplate.Size = UDim2.new(1, -10, 0, 44)
    local ButtonCorner = Instance.new("UICorner", ButtonTemplate)
    ButtonCorner.CornerRadius = UDim.new(0, 4)
    local ButtonStroke = Instance.new("UIStroke", ButtonTemplate)
    ButtonStroke.Name = "UIStroke"
    local ButtonIcon = Instance.new("ImageLabel", ButtonTemplate)
    ButtonIcon.Name = "Icon"
    ButtonIcon.AnchorPoint = Vector2.new(1, 0.5)
    ButtonIcon.BackgroundTransparency = 1
    ButtonIcon.BorderSizePixel = 0
    ButtonIcon.Image = "rbxassetid://11432848110"
    ButtonIcon.ImageTransparency = 0.4
    ButtonIcon.Position = UDim2.new(0.975, 0, 0.5, 0)
    ButtonIcon.ScaleType = Enum.ScaleType.Fit
    ButtonIcon.Size = UDim2.new(0, 20, 0, 20)
    local ButtonInteract = Instance.new("TextButton", ButtonTemplate)
    ButtonInteract.Name = "Interact"
    ButtonInteract.AnchorPoint = Vector2.new(0.5, 0.5)
    ButtonInteract.BackgroundTransparency = 1
    ButtonInteract.BorderSizePixel = 0
    ButtonInteract.Position = UDim2.new(0.5, 0, 0.5, 0)
    ButtonInteract.Size = UDim2.new(1, 0, 1, 0)
    ButtonInteract.Text = ""
    ButtonInteract.TextTransparency = 1
    ButtonInteract.ZIndex = 5
    local ButtonTitle = Instance.new("TextLabel", ButtonTemplate)
    ButtonTitle.Name = "Title"
    ButtonTitle.BackgroundTransparency = 1
    ButtonTitle.BorderSizePixel = 0
    ButtonTitle.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
    ButtonTitle.Position = UDim2.new(0, 12, 0, 6)
    ButtonTitle.Size = UDim2.new(0.82, 0, 0, 15)
    ButtonTitle.Text = "Button"
    ButtonTitle.TextSize = 14
    ButtonTitle.TextXAlignment = Enum.TextXAlignment.Left
    local ButtonDesc = Instance.new("TextLabel", ButtonTemplate)
    ButtonDesc.Name = "Description"
    ButtonDesc.BackgroundTransparency = 1
    ButtonDesc.BorderSizePixel = 0
    ButtonDesc.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
    ButtonDesc.Position = UDim2.new(0, 12, 0, 22)
    ButtonDesc.Size = UDim2.new(0.82, 0, 0, 14)
    ButtonDesc.Text = ""
    ButtonDesc.TextSize = 12
    ButtonDesc.TextXAlignment = Enum.TextXAlignment.Left
    local ToggleTemplate = Instance.new("Frame")
    ToggleTemplate.Name = "Toggle"
    ToggleTemplate.BackgroundTransparency = 0.25
    ToggleTemplate.BorderSizePixel = 0
    ToggleTemplate.Size = UDim2.new(1, -10, 0, 44)
    local ToggleCorner = Instance.new("UICorner", ToggleTemplate)
    ToggleCorner.CornerRadius = UDim.new(0, 4)
    local ToggleStroke = Instance.new("UIStroke", ToggleTemplate)
    ToggleStroke.Name = "UIStroke"
    local ToggleInteract = Instance.new("TextButton", ToggleTemplate)
    ToggleInteract.Name = "Interact"
    ToggleInteract.AnchorPoint = Vector2.new(0.5, 0.5)
    ToggleInteract.BackgroundTransparency = 1
    ToggleInteract.BorderSizePixel = 0
    ToggleInteract.Position = UDim2.new(0.5, 0, 0.5, 0)
    ToggleInteract.Size = UDim2.new(1, 0, 1, 0)
    ToggleInteract.Text = ""
    ToggleInteract.TextTransparency = 1
    ToggleInteract.ZIndex = 5
    local ToggleSwitch = Instance.new("Frame", ToggleTemplate)
    ToggleSwitch.Name = "Switch"
    ToggleSwitch.AnchorPoint = Vector2.new(1, 0.5)
    ToggleSwitch.BorderSizePixel = 0
    ToggleSwitch.Position = UDim2.new(0.975, 0, 0.5, 0)
    ToggleSwitch.Size = UDim2.new(0, 40, 0, 20)
    local ToggleSwitchCorner = Instance.new("UICorner", ToggleSwitch)
    ToggleSwitchCorner.CornerRadius = UDim.new(0, 15)
    local ToggleSwitchStroke = Instance.new("UIStroke", ToggleSwitch)
    ToggleSwitchStroke.Name = "UIStroke"
    local ToggleIndicator = Instance.new("Frame", ToggleSwitch)
    ToggleIndicator.Name = "Indicator"
    ToggleIndicator.AnchorPoint = Vector2.new(0, 0.5)
    ToggleIndicator.BorderSizePixel = 0
    ToggleIndicator.Position = UDim2.new(0.08, 0, 0.5, 0)
    ToggleIndicator.Size = UDim2.new(0, 14, 0, 14)
    local ToggleIndicatorCorner = Instance.new("UICorner", ToggleIndicator)
    ToggleIndicatorCorner.CornerRadius = UDim.new(1, 0)
    local ToggleTitle = Instance.new("TextLabel", ToggleTemplate)
    ToggleTitle.Name = "Title"
    ToggleTitle.BackgroundTransparency = 1
    ToggleTitle.BorderSizePixel = 0
    ToggleTitle.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
    ToggleTitle.Position = UDim2.new(0, 12, 0, 6)
    ToggleTitle.Size = UDim2.new(0.75, 0, 0, 15)
    ToggleTitle.Text = "Toggle"
    ToggleTitle.TextSize = 14
    ToggleTitle.TextXAlignment = Enum.TextXAlignment.Left
    local ToggleDesc = Instance.new("TextLabel", ToggleTemplate)
    ToggleDesc.Name = "Description"
    ToggleDesc.BackgroundTransparency = 1
    ToggleDesc.BorderSizePixel = 0
    ToggleDesc.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
    ToggleDesc.Position = UDim2.new(0, 12, 0, 22)
    ToggleDesc.Size = UDim2.new(0.75, 0, 0, 14)
    ToggleDesc.Text = ""
    ToggleDesc.TextSize = 12
    ToggleDesc.TextXAlignment = Enum.TextXAlignment.Left
    local RadioTemplate = Instance.new("Frame")
    RadioTemplate.Name = "Toggle_Radio"
    RadioTemplate.BackgroundTransparency = 0.25
    RadioTemplate.BorderSizePixel = 0
    RadioTemplate.Size = UDim2.new(1, -10, 0, 44)
    local RadioCorner = Instance.new("UICorner", RadioTemplate)
    RadioCorner.CornerRadius = UDim.new(0, 4)
    local RadioStroke = Instance.new("UIStroke", RadioTemplate)
    RadioStroke.Name = "UIStroke"
    local RadioInteract = Instance.new("TextButton", RadioTemplate)
    RadioInteract.Name = "Interact"
    RadioInteract.AnchorPoint = Vector2.new(0.5, 0.5)
    RadioInteract.BackgroundTransparency = 1
    RadioInteract.BorderSizePixel = 0
    RadioInteract.Position = UDim2.new(0.5, 0, 0.5, 0)
    RadioInteract.Size = UDim2.new(1, 0, 1, 0)
    RadioInteract.Text = ""
    RadioInteract.TextTransparency = 1
    RadioInteract.ZIndex = 5
    local RadioSwitch = Instance.new("Frame", RadioTemplate)
    RadioSwitch.Name = "Switch"
    RadioSwitch.AnchorPoint = Vector2.new(1, 0.5)
    RadioSwitch.BorderSizePixel = 0
    RadioSwitch.Position = UDim2.new(0.975, 0, 0.5, 0)
    RadioSwitch.Size = UDim2.new(0, 22, 0, 22)
    local RadioSwitchCorner = Instance.new("UICorner", RadioSwitch)
    RadioSwitchCorner.CornerRadius = UDim.new(1, 0)
    local RadioSwitchStroke = Instance.new("UIStroke", RadioSwitch)
    RadioSwitchStroke.Name = "UIStroke"
    local RadioIndicator = Instance.new("Frame", RadioSwitch)
    RadioIndicator.Name = "Indicator"
    RadioIndicator.AnchorPoint = Vector2.new(0.5, 0.5)
    RadioIndicator.BorderSizePixel = 0
    RadioIndicator.Position = UDim2.new(0.5, 0, 0.5, 0)
    RadioIndicator.Size = UDim2.new(0, 0, 0, 0)
    local RadioIndicatorCorner = Instance.new("UICorner", RadioIndicator)
    RadioIndicatorCorner.CornerRadius = UDim.new(1, 0)
    local RadioTitle = Instance.new("TextLabel", RadioTemplate)
    RadioTitle.Name = "Title"
    RadioTitle.BackgroundTransparency = 1
    RadioTitle.BorderSizePixel = 0
    RadioTitle.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
    RadioTitle.Position = UDim2.new(0, 12, 0, 6)
    RadioTitle.Size = UDim2.new(0.75, 0, 0, 15)
    RadioTitle.Text = "Radio"
    RadioTitle.TextSize = 14
    RadioTitle.TextXAlignment = Enum.TextXAlignment.Left
    local RadioDesc = Instance.new("TextLabel", RadioTemplate)
    RadioDesc.Name = "Description"
    RadioDesc.BackgroundTransparency = 1
    RadioDesc.BorderSizePixel = 0
    RadioDesc.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
    RadioDesc.Position = UDim2.new(0, 12, 0, 22)
    RadioDesc.Size = UDim2.new(0.75, 0, 0, 14)
    RadioDesc.Text = ""
    RadioDesc.TextSize = 12
    RadioDesc.TextXAlignment = Enum.TextXAlignment.Left
    local SliderTemplate = Instance.new("Frame")
    SliderTemplate.Name = "Slider"
    SliderTemplate.BackgroundTransparency = 0.25
    SliderTemplate.BorderSizePixel = 0
    SliderTemplate.Size = UDim2.new(1, -10, 0, 52)
    local SliderCorner = Instance.new("UICorner", SliderTemplate)
    SliderCorner.CornerRadius = UDim.new(0, 4)
    local SliderStroke = Instance.new("UIStroke", SliderTemplate)
    SliderStroke.Name = "UIStroke"
    local SliderTitle = Instance.new("TextLabel", SliderTemplate)
    SliderTitle.Name = "Title"
    SliderTitle.BackgroundTransparency = 1
    SliderTitle.BorderSizePixel = 0
    SliderTitle.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
    SliderTitle.Position = UDim2.new(0, 12, 0, 6)
    SliderTitle.Size = UDim2.new(0.65, 0, 0, 15)
    SliderTitle.Text = "Slider"
    SliderTitle.TextSize = 14
    SliderTitle.TextXAlignment = Enum.TextXAlignment.Left
    local SliderDesc = Instance.new("TextLabel", SliderTemplate)
    SliderDesc.Name = "Description"
    SliderDesc.BackgroundTransparency = 1
    SliderDesc.BorderSizePixel = 0
    SliderDesc.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
    SliderDesc.Position = UDim2.new(0, 12, 0, 21)
    SliderDesc.Size = UDim2.new(0.65, 0, 0, 13)
    SliderDesc.Text = ""
    SliderDesc.TextSize = 11
    SliderDesc.TextXAlignment = Enum.TextXAlignment.Left
    local SliderInfo = Instance.new("TextLabel", SliderTemplate)
    SliderInfo.Name = "Information"
    SliderInfo.AnchorPoint = Vector2.new(1, 0)
    SliderInfo.BackgroundTransparency = 1
    SliderInfo.BorderSizePixel = 0
    SliderInfo.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
    SliderInfo.Position = UDim2.new(0.975, 0, 0, 6)
    SliderInfo.Size = UDim2.new(0.25, 0, 0, 15)
    SliderInfo.Text = "50"
    SliderInfo.TextSize = 13
    SliderInfo.TextXAlignment = Enum.TextXAlignment.Right
    local SliderTrack = Instance.new("Frame", SliderTemplate)
    SliderTrack.Name = "Main"
    SliderTrack.AnchorPoint = Vector2.new(0.5, 1)
    SliderTrack.BackgroundTransparency = 0.78
    SliderTrack.BorderSizePixel = 0
    SliderTrack.Position = UDim2.new(0.5, 0, 1, -8)
    SliderTrack.Size = UDim2.new(1, -24, 0, 8)
    local SliderTrackCorner = Instance.new("UICorner", SliderTrack)
    SliderTrackCorner.CornerRadius = UDim.new(0, 6)
    local SliderProgress = Instance.new("Frame", SliderTrack)
    SliderProgress.Name = "Progress"
    SliderProgress.BorderSizePixel = 0
    SliderProgress.Size = UDim2.new(0.5, 0, 1, 0)
    local SliderProgressCorner = Instance.new("UICorner", SliderProgress)
    SliderProgressCorner.CornerRadius = UDim.new(0, 6)
    local SliderInteract = Instance.new("TextButton", SliderTrack)
    SliderInteract.Name = "Interact"
    SliderInteract.BackgroundTransparency = 1
    SliderInteract.BorderSizePixel = 0
    SliderInteract.Position = UDim2.new(0, 0, -0.6, 0)
    SliderInteract.Size = UDim2.new(1, 0, 2.2, 0)
    SliderInteract.Text = ""
    SliderInteract.TextTransparency = 1
    SliderInteract.ZIndex = 10
    local InputTemplate = Instance.new("Frame")
    InputTemplate.Name = "Input"
    InputTemplate.BackgroundTransparency = 0.25
    InputTemplate.BorderSizePixel = 0
    InputTemplate.Size = UDim2.new(1, -10, 0, 44)
    local InputCorner = Instance.new("UICorner", InputTemplate)
    InputCorner.CornerRadius = UDim.new(0, 4)
    local InputStroke = Instance.new("UIStroke", InputTemplate)
    InputStroke.Name = "UIStroke"
    local InputFrame = Instance.new("Frame", InputTemplate)
    InputFrame.Name = "InputFrame"
    InputFrame.AnchorPoint = Vector2.new(1, 0.5)
    InputFrame.BorderSizePixel = 0
    InputFrame.Position = UDim2.new(0.975, 0, 0.5, 0)
    InputFrame.Size = UDim2.new(0, 110, 0, 26)
    local InputFrameStroke = Instance.new("UIStroke", InputFrame)
    InputFrameStroke.Name = "UIStroke"
    local InputFrameCorner = Instance.new("UICorner", InputFrame)
    InputFrameCorner.CornerRadius = UDim.new(0, 5)
    local InputBox = Instance.new("TextBox", InputFrame)
    InputBox.Name = "InputBox"
    InputBox.AnchorPoint = Vector2.new(0.5, 0.5)
    InputBox.BackgroundTransparency = 1
    InputBox.BorderSizePixel = 0
    InputBox.ClearTextOnFocus = false
    InputBox.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
    InputBox.PlaceholderText = "Type..."
    InputBox.Position = UDim2.new(0.5, 0, 0.5, 0)
    InputBox.Size = UDim2.new(0.88, 0, 0.8, 0)
    InputBox.Text = ""
    InputBox.TextSize = 13
    InputBox.TextWrapped = true
    local InputTitle = Instance.new("TextLabel", InputTemplate)
    InputTitle.Name = "Title"
    InputTitle.BackgroundTransparency = 1
    InputTitle.BorderSizePixel = 0
    InputTitle.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
    InputTitle.Position = UDim2.new(0, 12, 0, 6)
    InputTitle.Size = UDim2.new(0.62, 0, 0, 15)
    InputTitle.Text = "Input"
    InputTitle.TextSize = 14
    InputTitle.TextXAlignment = Enum.TextXAlignment.Left
    local InputDesc = Instance.new("TextLabel", InputTemplate)
    InputDesc.Name = "Description"
    InputDesc.BackgroundTransparency = 1
    InputDesc.BorderSizePixel = 0
    InputDesc.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
    InputDesc.Position = UDim2.new(0, 12, 0, 22)
    InputDesc.Size = UDim2.new(0.62, 0, 0, 14)
    InputDesc.Text = ""
    InputDesc.TextSize = 12
    InputDesc.TextXAlignment = Enum.TextXAlignment.Left
    local KeybindTemplate = Instance.new("Frame")
    KeybindTemplate.Name = "Keybind"
    KeybindTemplate.BackgroundTransparency = 0.25
    KeybindTemplate.BorderSizePixel = 0
    KeybindTemplate.Size = UDim2.new(1, -10, 0, 44)
    local KeybindCorner = Instance.new("UICorner", KeybindTemplate)
    KeybindCorner.CornerRadius = UDim.new(0, 4)
    local KeybindStroke = Instance.new("UIStroke", KeybindTemplate)
    KeybindStroke.Name = "UIStroke"
    local KeybindFrame = Instance.new("Frame", KeybindTemplate)
    KeybindFrame.Name = "KeybindFrame"
    KeybindFrame.AnchorPoint = Vector2.new(1, 0.5)
    KeybindFrame.AutomaticSize = Enum.AutomaticSize.X
    KeybindFrame.BorderSizePixel = 0
    KeybindFrame.Position = UDim2.new(0.975, 0, 0.5, 0)
    KeybindFrame.Size = UDim2.new(0, 42, 0, 26)
    local KeybindFramePadding = Instance.new("UIPadding", KeybindFrame)
    KeybindFramePadding.PaddingLeft = UDim.new(0, 8)
    KeybindFramePadding.PaddingRight = UDim.new(0, 8)
    local KeybindFrameStroke = Instance.new("UIStroke", KeybindFrame)
    KeybindFrameStroke.Name = "UIStroke"
    local KeybindFrameCorner = Instance.new("UICorner", KeybindFrame)
    KeybindFrameCorner.CornerRadius = UDim.new(0, 5)
    local KeybindBox = Instance.new("TextButton", KeybindFrame)
    KeybindBox.Name = "KeybindBox"
    KeybindBox.AnchorPoint = Vector2.new(0.5, 0.5)
    KeybindBox.AutomaticSize = Enum.AutomaticSize.X
    KeybindBox.BackgroundTransparency = 1
    KeybindBox.BorderSizePixel = 0
    KeybindBox.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
    KeybindBox.Position = UDim2.new(0.5, 0, 0.5, 0)
    KeybindBox.Size = UDim2.new(0, 26, 1, 0)
    KeybindBox.Text = "None"
    KeybindBox.TextSize = 13
    local KeybindTitle = Instance.new("TextLabel", KeybindTemplate)
    KeybindTitle.Name = "Title"
    KeybindTitle.BackgroundTransparency = 1
    KeybindTitle.BorderSizePixel = 0
    KeybindTitle.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
    KeybindTitle.Position = UDim2.new(0, 12, 0, 6)
    KeybindTitle.Size = UDim2.new(0.7, 0, 0, 15)
    KeybindTitle.Text = "Keybind"
    KeybindTitle.TextSize = 14
    KeybindTitle.TextXAlignment = Enum.TextXAlignment.Left
    local KeybindDesc = Instance.new("TextLabel", KeybindTemplate)
    KeybindDesc.Name = "Description"
    KeybindDesc.BackgroundTransparency = 1
    KeybindDesc.BorderSizePixel = 0
    KeybindDesc.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
    KeybindDesc.Position = UDim2.new(0, 12, 0, 22)
    KeybindDesc.Size = UDim2.new(0.7, 0, 0, 14)
    KeybindDesc.Text = ""
    KeybindDesc.TextSize = 12
    KeybindDesc.TextXAlignment = Enum.TextXAlignment.Left
    local ParagraphTemplate = Instance.new("Frame")
    ParagraphTemplate.Name = "Paragraph"
    ParagraphTemplate.AutomaticSize = Enum.AutomaticSize.Y
    ParagraphTemplate.BackgroundTransparency = 0.25
    ParagraphTemplate.BorderSizePixel = 0
    ParagraphTemplate.Size = UDim2.new(1, -10, 0, 54)
    local ParagraphPadding = Instance.new("UIPadding", ParagraphTemplate)
    ParagraphPadding.PaddingBottom = UDim.new(0, 10)
    ParagraphPadding.PaddingLeft = UDim.new(0, 12)
    ParagraphPadding.PaddingRight = UDim.new(0, 12)
    ParagraphPadding.PaddingTop = UDim.new(0, 10)
    local ParagraphCorner = Instance.new("UICorner", ParagraphTemplate)
    ParagraphCorner.CornerRadius = UDim.new(0, 4)
    local ParagraphStroke = Instance.new("UIStroke", ParagraphTemplate)
    ParagraphStroke.Name = "UIStroke"
    local ParagraphTitle = Instance.new("TextLabel", ParagraphTemplate)
    ParagraphTitle.Name = "Title"
    ParagraphTitle.BackgroundTransparency = 1
    ParagraphTitle.BorderSizePixel = 0
    ParagraphTitle.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
    ParagraphTitle.Size = UDim2.new(0.9, 0, 0, 16)
    ParagraphTitle.Text = "Paragraph"
    ParagraphTitle.TextSize = 14
    ParagraphTitle.TextXAlignment = Enum.TextXAlignment.Left
    local ParagraphIndicator = Instance.new("ImageLabel", ParagraphTemplate)
    ParagraphIndicator.Name = "ElementIndicator"
    ParagraphIndicator.AnchorPoint = Vector2.new(1, 0)
    ParagraphIndicator.BackgroundTransparency = 1
    ParagraphIndicator.BorderSizePixel = 0
    ParagraphIndicator.Image = "rbxassetid://12974281519"
    ParagraphIndicator.ImageTransparency = 0.5
    ParagraphIndicator.Position = UDim2.new(1, 0, 0, 0)
    ParagraphIndicator.ScaleType = Enum.ScaleType.Fit
    ParagraphIndicator.Size = UDim2.new(0, 18, 0, 18)
    local ParagraphContent = Instance.new("TextLabel", ParagraphTemplate)
    ParagraphContent.Name = "Content"
    ParagraphContent.AutomaticSize = Enum.AutomaticSize.Y
    ParagraphContent.BackgroundTransparency = 1
    ParagraphContent.BorderSizePixel = 0
    ParagraphContent.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
    ParagraphContent.Position = UDim2.new(0, 0, 0, 22)
    ParagraphContent.Size = UDim2.new(1, 0, 0, 16)
    ParagraphContent.Text = ""
    ParagraphContent.TextSize = 13
    ParagraphContent.TextWrapped = true
    ParagraphContent.TextXAlignment = Enum.TextXAlignment.Left
    ParagraphContent.TextYAlignment = Enum.TextYAlignment.Top
    local DropdownTemplate = Instance.new("Frame")
    DropdownTemplate.Name = "Dropdown"
    DropdownTemplate.BackgroundTransparency = 0.25
    DropdownTemplate.BorderSizePixel = 0
    DropdownTemplate.ClipsDescendants = true
    DropdownTemplate.Size = UDim2.new(1, -10, 0, 44)
    local DropdownCorner = Instance.new("UICorner", DropdownTemplate)
    DropdownCorner.CornerRadius = UDim.new(0, 4)
    local DropdownStroke = Instance.new("UIStroke", DropdownTemplate)
    DropdownStroke.Name = "UIStroke"
    local DropdownTitle = Instance.new("TextLabel", DropdownTemplate)
    DropdownTitle.Name = "Title"
    DropdownTitle.BackgroundTransparency = 1
    DropdownTitle.BorderSizePixel = 0
    DropdownTitle.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
    DropdownTitle.Position = UDim2.new(0, 12, 0, 6)
    DropdownTitle.Size = UDim2.new(0.55, 0, 0, 15)
    DropdownTitle.Text = "Dropdown"
    DropdownTitle.TextSize = 14
    DropdownTitle.TextXAlignment = Enum.TextXAlignment.Left
    DropdownTitle.ZIndex = 3
    local DropdownDesc = Instance.new("TextLabel", DropdownTemplate)
    DropdownDesc.Name = "Description"
    DropdownDesc.BackgroundTransparency = 1
    DropdownDesc.BorderSizePixel = 0
    DropdownDesc.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
    DropdownDesc.Position = UDim2.new(0, 12, 0, 22)
    DropdownDesc.Size = UDim2.new(0.55, 0, 0, 14)
    DropdownDesc.Text = ""
    DropdownDesc.TextSize = 12
    DropdownDesc.TextXAlignment = Enum.TextXAlignment.Left
    DropdownDesc.ZIndex = 3
    local DropdownSelected = Instance.new("TextLabel", DropdownTemplate)
    DropdownSelected.Name = "Selected"
    DropdownSelected.AnchorPoint = Vector2.new(1, 0.5)
    DropdownSelected.BackgroundTransparency = 1
    DropdownSelected.BorderSizePixel = 0
    DropdownSelected.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
    DropdownSelected.Position = UDim2.new(1, -36, 0, 22)
    DropdownSelected.Size = UDim2.new(0.32, 0, 0, 16)
    DropdownSelected.Text = "None"
    DropdownSelected.TextSize = 13
    DropdownSelected.TextTruncate = Enum.TextTruncate.AtEnd
    DropdownSelected.TextXAlignment = Enum.TextXAlignment.Right
    DropdownSelected.ZIndex = 3
    local DropdownArrow = Instance.new("ImageLabel", DropdownTemplate)
    DropdownArrow.Name = "Toggle"
    DropdownArrow.AnchorPoint = Vector2.new(1, 0.5)
    DropdownArrow.BackgroundTransparency = 1
    DropdownArrow.BorderSizePixel = 0
    DropdownArrow.Image = "rbxassetid://3926305904"
    DropdownArrow.ImageRectOffset = Vector2.new(564, 284)
    DropdownArrow.ImageRectSize = Vector2.new(36, 36)
    DropdownArrow.Position = UDim2.new(1, -10, 0, 22)
    DropdownArrow.Size = UDim2.new(0, 22, 0, 22)
    DropdownArrow.ZIndex = 3
    local DropdownHeaderInteract = Instance.new("TextButton", DropdownTemplate)
    DropdownHeaderInteract.Name = "Interact"
    DropdownHeaderInteract.BackgroundTransparency = 1
    DropdownHeaderInteract.BorderSizePixel = 0
    DropdownHeaderInteract.Size = UDim2.new(1, 0, 0, 44)
    DropdownHeaderInteract.Text = ""
    DropdownHeaderInteract.TextTransparency = 1
    DropdownHeaderInteract.ZIndex = 5
    local DropdownList = Instance.new("ScrollingFrame", DropdownTemplate)
    DropdownList.Name = "List"
    DropdownList.Active = true
    DropdownList.AutomaticCanvasSize = Enum.AutomaticSize.Y
    DropdownList.BackgroundTransparency = 1
    DropdownList.BorderSizePixel = 0
    DropdownList.CanvasSize = UDim2.new(0, 0, 0, 0)
    DropdownList.Position = UDim2.new(0, 0, 0, 46)
    DropdownList.ScrollBarImageTransparency = 0.6
    DropdownList.ScrollBarThickness = 2
    DropdownList.Size = UDim2.new(1, 0, 0, 128)
    local DropdownListLayout = Instance.new("UIListLayout", DropdownList)
    DropdownListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    DropdownListLayout.Padding = UDim.new(0, 5)
    DropdownListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    local DropdownListPadding = Instance.new("UIPadding", DropdownList)
    DropdownListPadding.PaddingBottom = UDim.new(0, 4)
    DropdownListPadding.PaddingTop = UDim.new(0, 2)
    local DropdownOptionTemplate = Instance.new("Frame")
    DropdownOptionTemplate.Name = "Option"
    DropdownOptionTemplate.BorderSizePixel = 0
    DropdownOptionTemplate.Size = UDim2.new(1, -20, 0, 30)
    local DropdownOptionCorner = Instance.new("UICorner", DropdownOptionTemplate)
    DropdownOptionCorner.CornerRadius = UDim.new(0, 5)
    local DropdownOptionStroke = Instance.new("UIStroke", DropdownOptionTemplate)
    DropdownOptionStroke.Name = "UIStroke"
    local DropdownOptionTitle = Instance.new("TextLabel", DropdownOptionTemplate)
    DropdownOptionTitle.Name = "Title"
    DropdownOptionTitle.AnchorPoint = Vector2.new(0, 0.5)
    DropdownOptionTitle.BackgroundTransparency = 1
    DropdownOptionTitle.BorderSizePixel = 0
    DropdownOptionTitle.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
    DropdownOptionTitle.Position = UDim2.new(0, 10, 0.5, 0)
    DropdownOptionTitle.Size = UDim2.new(1, -20, 0, 14)
    DropdownOptionTitle.Text = "Option"
    DropdownOptionTitle.TextSize = 13
    DropdownOptionTitle.TextXAlignment = Enum.TextXAlignment.Left
    local DropdownOptionInteract = Instance.new("TextButton", DropdownOptionTemplate)
    DropdownOptionInteract.Name = "Interact"
    DropdownOptionInteract.BackgroundTransparency = 1
    DropdownOptionInteract.BorderSizePixel = 0
    DropdownOptionInteract.Size = UDim2.new(1, 0, 1, 0)
    DropdownOptionInteract.Text = ""
    DropdownOptionInteract.TextTransparency = 1
    DropdownOptionInteract.ZIndex = 5
    local NotificationsOverlay = Instance.new("Frame", MainCanvas)
    NotificationsOverlay.Name = "Notifications"
    NotificationsOverlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    NotificationsOverlay.BackgroundTransparency = 0.25
    NotificationsOverlay.BorderSizePixel = 0
    NotificationsOverlay.Size = UDim2.new(1, 0, 1, 0)
    NotificationsOverlay.Visible = false
    NotificationsOverlay.ZIndex = 99
    local NotificationsCorner = Instance.new("UICorner", NotificationsOverlay)
    local NotificationsStroke = Instance.new("UIStroke", NotificationsOverlay)
    NotificationsStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    NotificationsStroke.Color = Theme.Stroke
    NotificationsStroke.Thickness = 1.25

    local NotificationCard = Instance.new("Frame", NotificationsOverlay)
    NotificationCard.Name = "Card"
    NotificationCard.AnchorPoint = Vector2.new(0.5, 0.5)
    NotificationCard.BackgroundColor3 = Theme.Secondary
    NotificationCard.BackgroundTransparency = 0.25
    NotificationCard.BorderSizePixel = 0
    NotificationCard.Position = UDim2.new(0.5, 0, 0.5, 0)
    NotificationCard.Size = UDim2.new(0, 288, 0, 166)

    local NotificationCardCorner = Instance.new("UICorner", NotificationCard)

    local NotificationCardStroke = Instance.new("UIStroke", NotificationCard)
    NotificationCardStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    NotificationCardStroke.Color = Theme.Stroke
    NotificationCardStroke.Thickness = 1.25

    local NotificationTitle = Instance.new("TextLabel", NotificationCard)
    NotificationTitle.Name = "Title"
    NotificationTitle.AnchorPoint = Vector2.new(0.5, 0.5)
    NotificationTitle.BackgroundTransparency = 1
    NotificationTitle.BorderSizePixel = 0
    NotificationTitle.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
    NotificationTitle.Position = UDim2.new(0, 144, 0, 27)
    NotificationTitle.RichText = true
    NotificationTitle.Size = UDim2.new(0, 238, 0, 15)
    NotificationTitle.Text = "Notification"
    NotificationTitle.TextColor3 = Color3.fromRGB(240, 240, 240)
    NotificationTitle.TextScaled = true
    NotificationTitle.TextSize = 14
    NotificationTitle.TextWrapped = true
    NotificationTitle.ZIndex = 105

    local NotificationDesc = Instance.new("TextLabel", NotificationCard)
    NotificationDesc.Name = "Description"
    NotificationDesc.AnchorPoint = Vector2.new(0.5, 0.5)
    NotificationDesc.BackgroundTransparency = 1
    NotificationDesc.BorderSizePixel = 0
    NotificationDesc.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
    NotificationDesc.Position = UDim2.new(0, 144, 0, 78)
    NotificationDesc.RichText = true
    NotificationDesc.Size = UDim2.new(0, 244, 0, 70)
    NotificationDesc.Text = ""
    NotificationDesc.TextColor3 = Color3.fromRGB(200, 200, 200)
    NotificationDesc.TextSize = 14
    NotificationDesc.TextTransparency = 0.2
    NotificationDesc.TextWrapped = true
    NotificationDesc.TextYAlignment = Enum.TextYAlignment.Top
    NotificationDesc.ZIndex = 105

    local NotificationDuration = Instance.new("TextLabel", NotificationCard)
    NotificationDuration.Name = "Duration"
    NotificationDuration.AnchorPoint = Vector2.new(0.5, 0.5)
    NotificationDuration.BackgroundTransparency = 1
    NotificationDuration.BorderSizePixel = 0
    NotificationDuration.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
    NotificationDuration.Position = UDim2.new(0, 270, 0, 17)
    NotificationDuration.RichText = true
    NotificationDuration.Size = UDim2.new(0, 21, 0, 15)
    NotificationDuration.Text = "5"
    NotificationDuration.TextColor3 = Color3.fromRGB(240, 240, 240)
    NotificationDuration.TextSize = 14
    NotificationDuration.TextWrapped = true
    NotificationDuration.ZIndex = 105

    local NotificationActions = Instance.new("ScrollingFrame", NotificationCard)
    NotificationActions.Name = "Actions"
    NotificationActions.Active = true
    NotificationActions.AutomaticCanvasSize = Enum.AutomaticSize.X
    NotificationActions.BackgroundTransparency = 1
    NotificationActions.BorderSizePixel = 0
    NotificationActions.CanvasSize = UDim2.new(0, 0, 0, 0)
    NotificationActions.Position = UDim2.new(0.02969, 0, 0.76378, 0)
    NotificationActions.ScrollBarThickness = 0
    NotificationActions.ScrollingDirection = Enum.ScrollingDirection.X
    NotificationActions.Size = UDim2.new(0, 268, 0, 22)
    NotificationActions.ZIndex = 105

    local NotificationActionsLayout = Instance.new("UIListLayout", NotificationActions)
    NotificationActionsLayout.FillDirection = Enum.FillDirection.Horizontal
    NotificationActionsLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    NotificationActionsLayout.Padding = UDim.new(0, 5)
    NotificationActionsLayout.SortOrder = Enum.SortOrder.LayoutOrder

    local NotificationActionBtnTemplate = Instance.new("TextButton")
    NotificationActionBtnTemplate.Name = "ActionButton"
    NotificationActionBtnTemplate.AutoButtonColor = false
    NotificationActionBtnTemplate.BackgroundColor3 = Theme.Accent
    NotificationActionBtnTemplate.BackgroundTransparency = 0.15
    NotificationActionBtnTemplate.BorderSizePixel = 0
    NotificationActionBtnTemplate.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
    NotificationActionBtnTemplate.RichText = true
    NotificationActionBtnTemplate.Size = UDim2.new(0, 80, 1, 0)
    NotificationActionBtnTemplate.Text = "Confirm"
    NotificationActionBtnTemplate.TextColor3 = Color3.fromRGB(255, 255, 255)
    NotificationActionBtnTemplate.TextSize = 14
    NotificationActionBtnTemplate.TextWrapped = true
    NotificationActionBtnTemplate.ZIndex = 106

    local ActionBtnCorner = Instance.new("UICorner", NotificationActionBtnTemplate)
    ActionBtnCorner.CornerRadius = UDim.new(0, 6)

    local function CreateBaseElement(titleText, descText, height)
        local hasDesc = descText and descText ~= ""
        local finalHeight = hasDesc and (height + 16) or height

        local Holder = Instance.new("Frame")
        Holder.Name = titleText
        Holder.BackgroundColor3 = Theme.Element
        Holder.BackgroundTransparency = 0.35
        Holder.BorderSizePixel = 0
        Holder.Size = UDim2.new(1, 0, 0, finalHeight)

        local Corner = Instance.new("UICorner", Holder)
        Corner.CornerRadius = UDim.new(0, 4)

        local Stroke = Instance.new("UIStroke", Holder)
        Stroke.Color = Theme.Stroke

        local TitleLabel = Instance.new("TextLabel", Holder)
        TitleLabel.Name = "Title"
        TitleLabel.BackgroundTransparency = 1
        TitleLabel.BorderSizePixel = 0
        TitleLabel.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
        TitleLabel.Position = hasDesc and UDim2.new(0, 12, 0, 6) or UDim2.new(0, 12, 0.5, -8)
        TitleLabel.RichText = true
        TitleLabel.Size = UDim2.new(0.65, 0, 0, 16)
        TitleLabel.Text = titleText
        TitleLabel.TextColor3 = Color3.fromRGB(240, 240, 240)
        TitleLabel.TextSize = 14
        TitleLabel.TextXAlignment = Enum.TextXAlignment.Left

        local DescLabel = Instance.new("TextLabel", Holder)
        DescLabel.Name = "Description"
        DescLabel.BackgroundTransparency = 1
        DescLabel.BorderSizePixel = 0
        DescLabel.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
        DescLabel.Position = UDim2.new(0, 12, 0, 24)
        DescLabel.RichText = true
        DescLabel.Size = UDim2.new(0.65, 0, 0, 14)
        DescLabel.Text = descText or ""
        DescLabel.TextColor3 = Color3.fromRGB(165, 165, 165)
        DescLabel.TextSize = 12
        DescLabel.TextXAlignment = Enum.TextXAlignment.Left
        DescLabel.Visible = hasDesc

        return Holder, TitleLabel, DescLabel, Stroke
    end

    MakeDraggable(MainCanvas)

    local minimized = false
    local windowAnimating = false
    local WindowTweenInfo = TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

    local function SetMinimized(hidden)
        if minimized == hidden or windowAnimating then
            return
        end
        minimized = hidden
        windowAnimating = true
        if hidden then
            local outTween = TweenService:Create(MainScale, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.In), { Scale = 0.85 })
            outTween:Play()
            outTween.Completed:Wait()
            MainCanvas.Visible = false
            MainScale.Scale = 1
            ReopenScale.Scale = 0.4
            ReopenButton.Visible = true
            TweenService:Create(ReopenScale, WindowTweenInfo, { Scale = 1 }):Play()
        else
            local outTween = TweenService:Create(ReopenScale, TweenInfo.new(0.12, Enum.EasingStyle.Quint, Enum.EasingDirection.In), { Scale = 0.4 })
            outTween:Play()
            outTween.Completed:Wait()
            ReopenButton.Visible = false
            ReopenScale.Scale = 1
            MainScale.Scale = 0.85
            MainCanvas.Visible = true
            TweenService:Create(MainScale, WindowTweenInfo, { Scale = 1 }):Play()
        end
        windowAnimating = false
    end

    MinimizeButton.MouseButton1Click:Connect(function()
        SetMinimized(true)
    end)

    ReopenButton.MouseButton1Click:Connect(function()
        SetMinimized(false)
    end)

    UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if not gameProcessed and input.KeyCode == ToggleKey then
            SetMinimized(not minimized)
        end
    end)

    local WindowObj = {}
    local FirstTabCreated = false

    function WindowObj:Tab(tabName, iconId)
        tabName = tabName or "Tab"

        local TabButton = SideBarButtonTemplate:Clone()
        TabButton.Name = tabName
        TabButton.Title.Text = tabName
        if iconId then
            TabButton.Icon.Image = typeof(iconId) == "number" and ("rbxassetid://" .. tostring(iconId)) or tostring(iconId)
        end
        TabButton.Parent = SideBarButtons

        local TabPage = TabPageTemplate:Clone()
        TabPage.Name = tabName
        TabPage.Parent = TabContainer

        if not FirstTabCreated then
            FirstTabCreated = true
            TabButton.BackgroundColor3 = Theme.Accent
            TabButton.Icon.ImageColor3 = Color3.fromRGB(20, 20, 20)
            TabPageLayout:JumpTo(TabPage)
        end

        TabButton.MouseButton1Click:Connect(function()
            TabPageLayout:JumpTo(TabPage)
            for _, other in ipairs(SideBarButtons:GetChildren()) do
                if other:IsA("TextButton") and other ~= TabButton then
                    TweenService:Create(other, TweenInfo.new(0.2), { BackgroundColor3 = Color3.fromRGB(43, 43, 43) }):Play()
                    TweenService:Create(other.Icon, TweenInfo.new(0.2), { ImageColor3 = Color3.fromRGB(255, 255, 255) }):Play()
                end
            end
            TweenService:Create(TabButton, TweenInfo.new(0.25, Enum.EasingStyle.Quint), { BackgroundColor3 = Theme.Accent }):Play()
            TweenService:Create(TabButton.Icon, TweenInfo.new(0.25), { ImageColor3 = Color3.fromRGB(20, 20, 20) }):Play()
        end)

        local TabObj = {}

        function TabObj:Section(secOptions)
            secOptions = type(secOptions) == "string" and { title = secOptions } or (secOptions or {})
            local TitleText = GetOption(secOptions, { "title", "Title", "Name" }, "Section")
            local DescText = GetOption(secOptions, { "description", "Description", "Content" }, "")
            local hasDesc = DescText ~= ""

            local SecFrame = Instance.new("Frame", TabPage)
            SecFrame.Name = TitleText
            SecFrame.BackgroundTransparency = 1
            SecFrame.BorderSizePixel = 0
            SecFrame.Size = UDim2.new(1, 0, 0, hasDesc and 36 or 22)

            local SecTitle = Instance.new("TextLabel", SecFrame)
            SecTitle.BackgroundTransparency = 1
            SecTitle.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
            SecTitle.Position = UDim2.new(0, 4, 0, 2)
            SecTitle.RichText = true
            SecTitle.Size = UDim2.new(1, -8, 0, 16)
            SecTitle.Text = TitleText
            SecTitle.TextColor3 = Theme.Accent
            SecTitle.TextSize = 13
            SecTitle.TextXAlignment = Enum.TextXAlignment.Left

            local SecDesc = Instance.new("TextLabel", SecFrame)
            SecDesc.BackgroundTransparency = 1
            SecDesc.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
            SecDesc.Position = UDim2.new(0, 4, 0, 18)
            SecDesc.RichText = true
            SecDesc.Size = UDim2.new(1, -8, 0, 14)
            SecDesc.Text = DescText
            SecDesc.TextColor3 = Color3.fromRGB(150, 150, 150)
            SecDesc.TextSize = 11
            SecDesc.TextXAlignment = Enum.TextXAlignment.Left
            SecDesc.Visible = hasDesc

            local SecObj = {}
            function SecObj:Set(newTitle, newDesc)
                if newTitle then SecTitle.Text = newTitle end
                if newDesc then
                    SecDesc.Text = newDesc
                    SecDesc.Visible = newDesc ~= ""
                    SecFrame.Size = UDim2.new(1, 0, 0, newDesc ~= "" and 36 or 22)
                end
            end
            return SecObj
        end
        function TabObj:Paragraph(paraOptions)
            paraOptions = paraOptions or {}
            local TitleText = GetOption(paraOptions, { "title", "Title", "Name" }, "Paragraph")
            local DescText = GetOption(paraOptions, { "description", "Description", "Content" }, "")
            local ParaFrame = Instance.new("Frame", TabPage)
            ParaFrame.Name = TitleText
            ParaFrame.AutomaticSize = Enum.AutomaticSize.Y
            ParaFrame.BackgroundColor3 = Theme.Element
            ParaFrame.BackgroundTransparency = 0.35
            ParaFrame.BorderSizePixel = 0
            ParaFrame.Size = UDim2.new(1, 0, 0, 42)
            local Corner = Instance.new("UICorner", ParaFrame)
            Corner.CornerRadius = UDim.new(0, 4)
            local Stroke = Instance.new("UIStroke", ParaFrame)
            Stroke.Color = Theme.Stroke
            local Pad = Instance.new("UIPadding", ParaFrame)
            Pad.PaddingBottom = UDim.new(0, 8)
            Pad.PaddingLeft = UDim.new(0, 12)
            Pad.PaddingRight = UDim.new(0, 12)
            Pad.PaddingTop = UDim.new(0, 8)
            local Layout = Instance.new("UIListLayout", ParaFrame)
            Layout.Padding = UDim.new(0, 4)
            Layout.SortOrder = Enum.SortOrder.LayoutOrder
            local ParaTitle = Instance.new("TextLabel", ParaFrame)
            ParaTitle.BackgroundTransparency = 1
            ParaTitle.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
            ParaTitle.RichText = true
            ParaTitle.Size = UDim2.new(1, 0, 0, 16)
            ParaTitle.Text = TitleText
            ParaTitle.TextColor3 = Color3.fromRGB(240, 240, 240)
            ParaTitle.TextSize = 14
            ParaTitle.TextXAlignment = Enum.TextXAlignment.Left
            local ParaDesc = Instance.new("TextLabel", ParaFrame)
            ParaDesc.AutomaticSize = Enum.AutomaticSize.Y
            ParaDesc.BackgroundTransparency = 1
            ParaDesc.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
            ParaDesc.RichText = true
            ParaDesc.Size = UDim2.new(1, 0, 0, 14)
            ParaDesc.Text = DescText
            ParaDesc.TextColor3 = Color3.fromRGB(170, 170, 170)
            ParaDesc.TextSize = 12
            ParaDesc.TextWrapped = true
            ParaDesc.TextXAlignment = Enum.TextXAlignment.Left
            local ParaObj = {}
            function ParaObj:Set(newOpts)
                if type(newOpts) == "table" then
                    if newOpts.title or newOpts.Title then ParaTitle.Text = newOpts.title or newOpts.Title end
                    if newOpts.description or newOpts.Description or newOpts.Content then
                        ParaDesc.Text = newOpts.description or newOpts.Description or newOpts.Content
                    end
                end
            end
            return ParaObj
        end
        function TabObj:Button(btnOptions)
            btnOptions = btnOptions or {}
            local TitleText = GetOption(btnOptions, { "title", "Title", "Name" }, "Button")
            local DescText = GetOption(btnOptions, { "description", "Description" }, "")
            local Callback = GetOption(btnOptions, { "callback", "Callback" }, function() end)
            local Holder, TitleLabel, DescLabel = CreateBaseElement(TitleText, DescText, 35)
            Holder.Parent = TabPage
            local Icon = Instance.new("ImageLabel", Holder)
            Icon.Name = "Icon"
            Icon.AnchorPoint = Vector2.new(1, 0.5)
            Icon.BackgroundTransparency = 1
            Icon.Image = "rbxassetid://11432848110"
            Icon.ImageColor3 = Theme.Accent
            Icon.ImageTransparency = 0.25
            Icon.Position = UDim2.new(1, -12, 0.5, 0)
            Icon.ScaleType = Enum.ScaleType.Fit
            Icon.Size = UDim2.new(0, 18, 0, 18)
            local PressScale = Instance.new("UIScale", Holder)
            PressScale.Scale = 1
            local Interact = Instance.new("TextButton", Holder)
            Interact.Name = "Interact"
            Interact.BackgroundTransparency = 1
            Interact.Size = UDim2.new(1, 0, 1, 0)
            Interact.Text = ""
            Interact.ZIndex = 5
            Interact.MouseButton1Click:Connect(function()
                TweenService:Create(PressScale, TweenInfo.new(0.07, Enum.EasingStyle.Quint, Enum.EasingDirection.In), { Scale = 0.96 }):Play()
                task.delay(0.07, function()
                    TweenService:Create(PressScale, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Scale = 1 }):Play()
                end)
                TweenService:Create(Holder, TweenInfo.new(0.1), { BackgroundColor3 = Theme.Hover }):Play()
                task.delay(0.1, function()
                    TweenService:Create(Holder, TweenInfo.new(0.15), { BackgroundColor3 = Theme.Element }):Play()
                end)
                task.spawn(Callback)
            end)
            local ButtonObj = {}
            function ButtonObj:Set(newTitle, newDesc)
                if newTitle then TitleLabel.Text = newTitle end
                if newDesc then
                    DescLabel.Text = newDesc
                    DescLabel.Visible = newDesc ~= ""
                end
            end
            return ButtonObj
        end
        function TabObj:Toggle(togOptions)
            togOptions = togOptions or {}
            local TitleText = GetOption(togOptions, { "title", "Title", "Name" }, "Toggle")
            local DescText = GetOption(togOptions, { "description", "Description" }, "")
            local State = GetOption(togOptions, { "default", "Default", "CurrentValue" }, false)
            local Callback = GetOption(togOptions, { "callback", "Callback" }, function() end)
            local Holder, TitleLabel, DescLabel = CreateBaseElement(TitleText, DescText, 35)
            Holder.Parent = TabPage
            local SwitchBg = Instance.new("Frame", Holder)
            SwitchBg.AnchorPoint = Vector2.new(1, 0.5)
            SwitchBg.BackgroundColor3 = State and Theme.Accent or Theme.Secondary
            SwitchBg.BorderSizePixel = 0
            SwitchBg.Position = UDim2.new(1, -12, 0.5, 0)
            SwitchBg.Size = UDim2.new(0, 38, 0, 20)
            local SwitchCorner = Instance.new("UICorner", SwitchBg)
            SwitchCorner.CornerRadius = UDim.new(1, 0)
            local SwitchStroke = Instance.new("UIStroke", SwitchBg)
            SwitchStroke.Color = Theme.Stroke
            local Knob = Instance.new("Frame", SwitchBg)
            Knob.AnchorPoint = Vector2.new(0, 0.5)
            Knob.BackgroundColor3 = Color3.fromRGB(245, 245, 245)
            Knob.BorderSizePixel = 0
            Knob.Position = State and UDim2.new(1, -18, 0.5, 0) or UDim2.new(0, 2, 0.5, 0)
            Knob.Size = UDim2.new(0, 16, 0, 16)
            local KnobCorner = Instance.new("UICorner", Knob)
            KnobCorner.CornerRadius = UDim.new(1, 0)
            local Interact = Instance.new("TextButton", Holder)
            Interact.BackgroundTransparency = 1
            Interact.Size = UDim2.new(1, 0, 1, 0)
            Interact.Text = ""
            Interact.ZIndex = 5
            local function UpdateToggle(newVal)
                State = newVal
                TweenService:Create(SwitchBg, TweenInfo.new(0.2), {
                    BackgroundColor3 = State and Theme.Accent or Theme.Secondary
                }):Play()
                TweenService:Create(Knob, TweenInfo.new(0.2, Enum.EasingStyle.Quint), {
                    Position = State and UDim2.new(1, -18, 0.5, 0) or UDim2.new(0, 2, 0.5, 0)
                }):Play()
                task.spawn(Callback, State)
            end
            Interact.MouseButton1Click:Connect(function()
                UpdateToggle(not State)
            end)
            local ToggleObj = {}
            function ToggleObj:Set(newVal)
                UpdateToggle(newVal)
            end
            return ToggleObj
        end
        function TabObj:Slider(sldOptions)
            sldOptions = sldOptions or {}
            local TitleText = GetOption(sldOptions, { "title", "Title", "Name" }, "Slider")
            local DescText = GetOption(sldOptions, { "description", "Description" }, "")
            local Range = GetOption(sldOptions, { "range", "Range" }, { 0, 100 })
            local Increment = GetOption(sldOptions, { "increment", "Increment" }, 1)
            local Suffix = GetOption(sldOptions, { "suffix", "Suffix" }, "")
            local CurrentValue = GetOption(sldOptions, { "default", "Default", "CurrentValue" }, Range[1])
            local Callback = GetOption(sldOptions, { "callback", "Callback" }, function() end)
            local Holder, TitleLabel, DescLabel = CreateBaseElement(TitleText, DescText, 46)
            Holder.Parent = TabPage
            local ValueLabel = Instance.new("TextLabel", Holder)
            ValueLabel.AnchorPoint = Vector2.new(1, 0)
            ValueLabel.BackgroundTransparency = 1
            ValueLabel.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
            ValueLabel.Position = UDim2.new(1, -12, 0, 6)
            ValueLabel.Size = UDim2.new(0, 80, 0, 16)
            ValueLabel.Text = tostring(CurrentValue) .. Suffix
            ValueLabel.TextColor3 = Theme.Accent
            ValueLabel.TextSize = 13
            ValueLabel.TextXAlignment = Enum.TextXAlignment.Right
            local Track = Instance.new("Frame", Holder)
            Track.AnchorPoint = Vector2.new(0.5, 1)
            Track.BackgroundColor3 = Theme.Secondary
            Track.BorderSizePixel = 0
            Track.Position = UDim2.new(0.5, 0, 1, -8)
            Track.Size = UDim2.new(1, -24, 0, 6)
            local TrackCorner = Instance.new("UICorner", Track)
            TrackCorner.CornerRadius = UDim.new(1, 0)
            local Fill = Instance.new("Frame", Track)
            Fill.BackgroundColor3 = Theme.Accent
            Fill.BorderSizePixel = 0
            local initPercent = math.clamp((CurrentValue - Range[1]) / math.max(Range[2] - Range[1], 0.001), 0, 1)
            Fill.Size = UDim2.new(initPercent, 0, 1, 0)
            local FillCorner = Instance.new("UICorner", Fill)
            FillCorner.CornerRadius = UDim.new(1, 0)
            local Interact = Instance.new("TextButton", Track)
            Interact.BackgroundTransparency = 1
            Interact.Position = UDim2.new(0, 0, 0, -6)
            Interact.Size = UDim2.new(1, 0, 1, 12)
            Interact.Text = ""
            Interact.ZIndex = 5
            local sliding = false
            local function SetSliderValue(val)
                local snapped = math.floor((val / Increment) + 0.5) * Increment
                CurrentValue = math.clamp(snapped, Range[1], Range[2])
                if Increment >= 1 then
                    CurrentValue = math.floor(CurrentValue + 0.5)
                else
                    CurrentValue = tonumber(string.format("%.2f", CurrentValue))
                end
                local pct = math.clamp((CurrentValue - Range[1]) / math.max(Range[2] - Range[1], 0.001), 0, 1)
                Fill.Size = UDim2.new(pct, 0, 1, 0)
                ValueLabel.Text = tostring(CurrentValue) .. Suffix
                task.spawn(Callback, CurrentValue)
            end
            local function UpdateFromInput(input)
                local relX = math.clamp((input.Position.X - Track.AbsolutePosition.X) / Track.AbsoluteSize.X, 0, 1)
                local rawVal = Range[1] + (Range[2] - Range[1]) * relX
                SetSliderValue(rawVal)
            end
            Interact.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    sliding = true
                    UpdateFromInput(input)
                end
            end)
            UserInputService.InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    sliding = false
                end
            end)
            UserInputService.InputChanged:Connect(function(input)
                if sliding and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                    UpdateFromInput(input)
                end
            end)
            local SliderObj = {}
            function SliderObj:Set(newVal)
                SetSliderValue(newVal)
            end
            return SliderObj
        end
        function TabObj:Dropdown(dropOptions)
            dropOptions = dropOptions or {}
            local TitleText = GetOption(dropOptions, { "title", "Title", "Name" }, "Dropdown")
            local DescText = GetOption(dropOptions, { "description", "Description" }, "")
            local Items = GetOption(dropOptions, { "options", "Options", "items", "Items" }, {})
            local Selected = GetOption(dropOptions, { "default", "Default", "CurrentOption" }, Items[1] or "None")
            local Callback = GetOption(dropOptions, { "callback", "Callback" }, function() end)
            local baseHeight = (DescText ~= "") and 51 or 35
            local Holder, TitleLabel, DescLabel = CreateBaseElement(TitleText, DescText, 35)
            Holder.ClipsDescendants = true
            Holder.Parent = TabPage
            local SelectedLabel = Instance.new("TextLabel", Holder)
            SelectedLabel.AnchorPoint = Vector2.new(1, 0)
            SelectedLabel.BackgroundColor3 = Theme.Secondary
            SelectedLabel.BorderSizePixel = 0
            SelectedLabel.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
            SelectedLabel.Position = UDim2.new(1, -12, 0, (baseHeight - 22) / 2)
            SelectedLabel.Size = UDim2.new(0, 115, 0, 22)
            SelectedLabel.Text = tostring(Selected)
            SelectedLabel.TextColor3 = Color3.fromRGB(230, 230, 230)
            SelectedLabel.TextSize = 12
            SelectedLabel.TextTruncate = Enum.TextTruncate.AtEnd
            local SelCorner = Instance.new("UICorner", SelectedLabel)
            SelCorner.CornerRadius = UDim.new(0, 4)
            local SelStroke = Instance.new("UIStroke", SelectedLabel)
            SelStroke.Color = Theme.Stroke
            local HeaderBtn = Instance.new("TextButton", Holder)
            HeaderBtn.BackgroundTransparency = 1
            HeaderBtn.Size = UDim2.new(1, 0, 0, baseHeight)
            HeaderBtn.Text = ""
            HeaderBtn.ZIndex = 5
            local ListHolder = Instance.new("Frame", Holder)
            ListHolder.BackgroundTransparency = 1
            ListHolder.Position = UDim2.new(0, 8, 0, baseHeight + 2)
            ListHolder.Size = UDim2.new(1, -16, 0, #Items * 26)
            local ListLayout = Instance.new("UIListLayout", ListHolder)
            ListLayout.Padding = UDim.new(0, 4)
            ListLayout.SortOrder = Enum.SortOrder.LayoutOrder
            local opened = false
            local function ToggleDropdown(forceState)
                if forceState ~= nil then
                    opened = forceState
                else
                    opened = not opened
                end
                local expandedHeight = baseHeight + (#Items * 26) + 8
                TweenService:Create(Holder, TweenInfo.new(0.2, Enum.EasingStyle.Quint), {
                    Size = UDim2.new(1, 0, 0, opened and expandedHeight or baseHeight)
                }):Play()
            end
            local function BuildOptions(newItems)
                for _, child in ipairs(ListHolder:GetChildren()) do
                    if child:IsA("TextButton") then
                        child:Destroy()
                    end
                end
                Items = newItems
                ListHolder.Size = UDim2.new(1, -16, 0, #Items * 26)
                for _, item in ipairs(Items) do
                    local OptBtn = Instance.new("TextButton", ListHolder)
                    OptBtn.BackgroundColor3 = Theme.Secondary
                    OptBtn.BorderSizePixel = 0
                    OptBtn.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
                    OptBtn.Size = UDim2.new(1, 0, 0, 22)
                    OptBtn.Text = tostring(item)
                    OptBtn.TextColor3 = Color3.fromRGB(235, 235, 235)
                    OptBtn.TextSize = 12
                    OptBtn.ZIndex = 6
                    local OptCorner = Instance.new("UICorner", OptBtn)
                    OptCorner.CornerRadius = UDim.new(0, 4)
                    OptBtn.MouseButton1Click:Connect(function()
                        Selected = item
                        SelectedLabel.Text = tostring(item)
                        ToggleDropdown(false)
                        task.spawn(Callback, item)
                    end)
                end
            end
            BuildOptions(Items)
            HeaderBtn.MouseButton1Click:Connect(function()
                ToggleDropdown()
            end)
            local DropObj = {}
            function DropObj:Set(newVal)
                Selected = newVal
                SelectedLabel.Text = tostring(newVal)
                task.spawn(Callback, newVal)
            end
            function DropObj:Refresh(newItems)
                BuildOptions(newItems)
                if opened then
                    ToggleDropdown(true)
                end
            end
            return DropObj
        end
        function TabObj:Input(inpOptions)
            inpOptions = inpOptions or {}
            local TitleText = GetOption(inpOptions, { "title", "Title", "Name" }, "Input")
            local DescText = GetOption(inpOptions, { "description", "Description" }, "")
            local Placeholder = GetOption(inpOptions, { "placeholder", "Placeholder", "PlaceholderText" }, "Type here...")
            local Callback = GetOption(inpOptions, { "callback", "Callback" }, function() end)
            local Holder, TitleLabel, DescLabel = CreateBaseElement(TitleText, DescText, 35)
            Holder.Parent = TabPage
            local Box = Instance.new("TextBox", Holder)
            Box.AnchorPoint = Vector2.new(1, 0.5)
            Box.BackgroundColor3 = Theme.Secondary
            Box.BorderSizePixel = 0
            Box.ClearTextOnFocus = false
            Box.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
            Box.PlaceholderColor3 = Color3.fromRGB(130, 130, 130)
            Box.PlaceholderText = Placeholder
            Box.Position = UDim2.new(1, -12, 0.5, 0)
            Box.Size = UDim2.new(0, 125, 0, 22)
            Box.Text = ""
            Box.TextColor3 = Color3.fromRGB(240, 240, 240)
            Box.TextSize = 12
            Box.TextTruncate = Enum.TextTruncate.AtEnd
            Box.ZIndex = 5
            local BoxCorner = Instance.new("UICorner", Box)
            BoxCorner.CornerRadius = UDim.new(0, 4)
            local BoxStroke = Instance.new("UIStroke", Box)
            BoxStroke.Color = Theme.Stroke
            Box.FocusLost:Connect(function()
                task.spawn(Callback, Box.Text)
            end)
            local InputObj = {}
            function InputObj:Set(newText)
                Box.Text = tostring(newText)
            end
            return InputObj
        end
        function TabObj:Keybind(keyOptions)
            keyOptions = keyOptions or {}
            local TitleText = GetOption(keyOptions, { "title", "Title", "Name" }, "Keybind")
            local DescText = GetOption(keyOptions, { "description", "Description" }, "")
            local CurrentKey = GetOption(keyOptions, { "default", "Default", "CurrentKeybind" }, Enum.KeyCode.E)
            local Callback = GetOption(keyOptions, { "callback", "Callback" }, function() end)
            if type(CurrentKey) == "string" then
                CurrentKey = Enum.KeyCode[CurrentKey] or Enum.KeyCode.E
            end
            local Holder, TitleLabel, DescLabel = CreateBaseElement(TitleText, DescText, 35)
            Holder.Parent = TabPage
            local KeyBtn = Instance.new("TextButton", Holder)
            KeyBtn.AnchorPoint = Vector2.new(1, 0.5)
            KeyBtn.BackgroundColor3 = Theme.Secondary
            KeyBtn.BorderSizePixel = 0
            KeyBtn.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
            KeyBtn.Position = UDim2.new(1, -12, 0.5, 0)
            KeyBtn.Size = UDim2.new(0, 75, 0, 22)
            KeyBtn.Text = CurrentKey.Name
            KeyBtn.TextColor3 = Theme.Accent
            KeyBtn.TextSize = 12
            KeyBtn.ZIndex = 5
            local KeyCorner = Instance.new("UICorner", KeyBtn)
            KeyCorner.CornerRadius = UDim.new(0, 4)
            local KeyStroke = Instance.new("UIStroke", KeyBtn)
            KeyStroke.Color = Theme.Stroke
            local binding = false
            KeyBtn.MouseButton1Click:Connect(function()
                binding = true
                KeyBtn.Text = "..."
            end)
            UserInputService.InputBegan:Connect(function(input, gameProcessed)
                if binding and input.UserInputType == Enum.UserInputType.Keyboard then
                    binding = false
                    CurrentKey = input.KeyCode
                    KeyBtn.Text = CurrentKey.Name
                elseif not gameProcessed and not binding and input.KeyCode == CurrentKey then
                    task.spawn(Callback, CurrentKey)
                end
            end)
            local KeyObj = {}
            function KeyObj:Set(newKey)
                if type(newKey) == "string" then
                    newKey = Enum.KeyCode[newKey] or CurrentKey
                end
                CurrentKey = newKey
                KeyBtn.Text = CurrentKey.Name
            end
            return KeyObj
        end
        function TabObj:ColorPicker(cpOptions)
            cpOptions = cpOptions or {}
            local TitleText = GetOption(cpOptions, { "title", "Title", "Name" }, "Color Picker")
            local DescText = GetOption(cpOptions, { "description", "Description" }, "")
            local CurrentColor = GetOption(cpOptions, { "default", "Default", "Color" }, Theme.Accent)
            local Callback = GetOption(cpOptions, { "callback", "Callback" }, function() end)
            local baseHeight = (DescText ~= "") and 51 or 35
            local Holder, TitleLabel, DescLabel = CreateBaseElement(TitleText, DescText, 35)
            Holder.ClipsDescendants = true
            Holder.Parent = TabPage
            local Preview = Instance.new("TextButton", Holder)
            Preview.AnchorPoint = Vector2.new(1, 0)
            Preview.BackgroundColor3 = CurrentColor
            Preview.BorderSizePixel = 0
            Preview.Position = UDim2.new(1, -12, 0, (baseHeight - 20) / 2)
            Preview.Size = UDim2.new(0, 36, 0, 20)
            Preview.Text = ""
            Preview.ZIndex = 5
            local PrevCorner = Instance.new("UICorner", Preview)
            PrevCorner.CornerRadius = UDim.new(0, 4)
            local PrevStroke = Instance.new("UIStroke", Preview)
            PrevStroke.Color = Theme.Stroke
            local PickerBox = Instance.new("Frame", Holder)
            PickerBox.BackgroundTransparency = 1
            PickerBox.Position = UDim2.new(0, 12, 0, baseHeight + 4)
            PickerBox.Size = UDim2.new(1, -24, 0, 74)
            local h, s, v = CurrentColor:ToHSV()
            local opened = false
            local function ApplyHSV()
                CurrentColor = Color3.fromHSV(h, s, v)
                Preview.BackgroundColor3 = CurrentColor
                task.spawn(Callback, CurrentColor)
            end
            local function MakeColorBar(yOffset, barColor, initVal, onSlide)
                local Bar = Instance.new("Frame", PickerBox)
                Bar.BackgroundColor3 = barColor
                Bar.BorderSizePixel = 0
                Bar.Position = UDim2.new(0, 0, 0, yOffset)
                Bar.Size = UDim2.new(1, 0, 0, 18)
                local BarCorner = Instance.new("UICorner", Bar)
                BarCorner.CornerRadius = UDim.new(0, 4)
                local Indicator = Instance.new("Frame", Bar)
                Indicator.AnchorPoint = Vector2.new(0.5, 0.5)
                Indicator.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                Indicator.BorderSizePixel = 0
                Indicator.Position = UDim2.new(initVal, 0, 0.5, 0)
                Indicator.Size = UDim2.new(0, 4, 1, 4)
                local Btn = Instance.new("TextButton", Bar)
                Btn.BackgroundTransparency = 1
                Btn.Size = UDim2.new(1, 0, 1, 0)
                Btn.Text = ""
                Btn.ZIndex = 6
                local draggingBar = false
                local function UpdateBar(input)
                    local pct = math.clamp((input.Position.X - Bar.AbsolutePosition.X) / Bar.AbsoluteSize.X, 0, 1)
                    Indicator.Position = UDim2.new(pct, 0, 0.5, 0)
                    onSlide(pct)
                end
                Btn.InputBegan:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        draggingBar = true
                        UpdateBar(input)
                    end
                end)
                UserInputService.InputEnded:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        draggingBar = false
                    end
                end)
                UserInputService.InputChanged:Connect(function(input)
                    if draggingBar and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                        UpdateBar(input)
                    end
                end)
                return Bar, Indicator
            end
            local HueBar, HueInd = MakeColorBar(0, Color3.fromRGB(255, 255, 255), h, function(pct)
                h = pct
                ApplyHSV()
            end)
            local HueGrad = Instance.new("UIGradient", HueBar)
            HueGrad.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 0, 0)),
                ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 255, 0)),
                ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 0)),
                ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0, 255, 255)),
                ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 0, 255)),
                ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255, 0, 255)),
                ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 0, 0)),
            })
            local SatBar, SatInd = MakeColorBar(24, Color3.fromRGB(255, 255, 255), s, function(pct)
                s = pct
                ApplyHSV()
            end)
            local SatGrad = Instance.new("UIGradient", SatBar)
            SatGrad.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(120, 120, 120))
            local ValBar, ValInd = MakeColorBar(48, Color3.fromRGB(255, 255, 255), v, function(pct)
                v = pct
                ApplyHSV()
            end)
            local ValGrad = Instance.new("UIGradient", ValBar)
            ValGrad.Color = ColorSequence.new(Color3.fromRGB(15, 15, 15), Color3.fromRGB(255, 255, 255))
            Preview.MouseButton1Click:Connect(function()
                opened = not opened
                TweenService:Create(Holder, TweenInfo.new(0.2, Enum.EasingStyle.Quint), {
                    Size = UDim2.new(1, 0, 0, opened and (baseHeight + 82) or baseHeight)
                }):Play()
            end)
            local ColorObj = {}
            function ColorObj:Set(newColor)
                CurrentColor = newColor
                h, s, v = CurrentColor:ToHSV()
                HueInd.Position = UDim2.new(h, 0, 0.5, 0)
                SatInd.Position = UDim2.new(s, 0, 0.5, 0)
                ValInd.Position = UDim2.new(v, 0, 0.5, 0)
                Preview.BackgroundColor3 = CurrentColor
                task.spawn(Callback, CurrentColor)
            end
            return ColorObj
        end
        return TabObj
    end
    function WindowObj:Notify(notifyOptions)
        notifyOptions = notifyOptions or {}
        local NotifyTitle = GetOption(notifyOptions, { "title", "Title" }, "Notification")
        local NotifyContent = GetOption(notifyOptions, { "description", "Description", "Content" }, "")
        local Duration = GetOption(notifyOptions, { "duration", "Duration" }, 5)
        local Actions = GetOption(notifyOptions, { "actions", "Actions" }, {})
        NotificationTitle.Text = NotifyTitle
        NotificationDesc.Text = NotifyContent
        NotificationDuration.Text = tostring(Duration)
        for _, child in ipairs(NotificationActions:GetChildren()) do
            if child:IsA("TextButton") then
                child:Destroy()
            end
        end
        for _, actionData in ipairs(Actions) do
            local ActionBtn = NotificationActionBtnTemplate:Clone()
            ActionBtn.Name = actionData.title or actionData.Name or "Action"
            ActionBtn.Text = actionData.title or actionData.Name or "Action"
            ActionBtn.Parent = NotificationActions
            ActionBtn.MouseButton1Click:Connect(function()
                local cb = actionData.callback or actionData.Callback
                if cb then
                    task.spawn(cb)
                end
                NotificationsOverlay.Visible = false
            end)
        end
        NotificationsOverlay.Visible = true
        if Duration and Duration > 0 then
            task.spawn(function()
                for i = Duration, 1, -1 do
                    if not NotificationsOverlay.Visible then break end
                    NotificationDuration.Text = tostring(i)
                    task.wait(1)
                end
                NotificationsOverlay.Visible = false
            end)
        end
    end
    return WindowObj
end
return Library
