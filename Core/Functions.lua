local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer

local Library = {}
Library.__index = Library

local Themes = {
	Charcoal = Color3.fromRGB(30, 30, 30),
	Amber = Color3.fromRGB(0, 0, 0),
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
	Eucalyptus = Color3.fromRGB(115, 155, 135),
	LagoonBlue = Color3.fromRGB(55, 145, 175),
	ArcticBlue = Color3.fromRGB(145, 205, 225),
	Sunset = Color3.fromRGB(225, 105, 95),
	Ember = Color3.fromRGB(195, 85, 55),
	Honey = Color3.fromRGB(200, 155, 65),
	Vanilla = Color3.fromRGB(230, 215, 175),
	Driftwood = Color3.fromRGB(155, 140, 120),
}

local function GetOption(options, key, default)
	if options and options[key] ~= nil then
		return options[key]
	end
	return default
end

local function MakeDraggable(frame)
	local dragging = false
	local dragStart = nil
	local startPos = nil

	frame.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = frame.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local delta = input.Position - dragStart
			local targetPos = UDim2.new(
				startPos.X.Scale,
				startPos.X.Offset + delta.X,
				startPos.Y.Scale,
				startPos.Y.Offset + delta.Y
			)
			TweenService:Create(frame, TweenInfo.new(0.25), { Position = targetPos }):Play()
		end
	end)
end

function Library:Window(options)
	options = options or {}
	local Title = GetOption(options, "title", "Shell")
	local Description = GetOption(options, "description", "by The Aequalis Team")
	local FooterText = GetOption(options, "footer", "add @hashsotuff on Discord for support")
	local VersionText = GetOption(options, "version", "4.25.1")
	local BuildText = GetOption(options, "build", "Public")
	local ThemeName = GetOption(options, "theme", nil)
	local AccentColor = (ThemeName and Themes[ThemeName]) or Color3.fromRGB(16, 16, 16)

	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Name = "UI_Library"
	ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	ScreenGui.ResetOnSpawn = false
	ScreenGui.Parent = CoreGui

	local MainCanvas = Instance.new("CanvasGroup", ScreenGui)
	MainCanvas.Name = "Main"
	MainCanvas.AnchorPoint = Vector2.new(0.5, 0.5)
	MainCanvas.BackgroundColor3 = AccentColor
	MainCanvas.BackgroundTransparency = 0.5
	MainCanvas.BorderSizePixel = 0
	MainCanvas.Position = UDim2.new(0.5, 0, 0.5, 0)
	MainCanvas.Size = UDim2.new(0, 514, 0, 339)

	local MainCorner = Instance.new("UICorner", MainCanvas)

	local MainStroke = Instance.new("UIStroke", MainCanvas)
	MainStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	MainStroke.Color = Color3.fromRGB(60, 60, 60)
	MainStroke.Thickness = 1.25

	local ShadowFrame = Instance.new("Frame", MainCanvas)
	ShadowFrame.Name = "Shadow"
	ShadowFrame.AnchorPoint = Vector2.new(0.5, 0.5)
	ShadowFrame.BackgroundTransparency = 1
	ShadowFrame.BorderSizePixel = 0
	ShadowFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
	ShadowFrame.Size = UDim2.new(1, 35, 1, 35)
	ShadowFrame.ZIndex = 0
	ShadowFrame:SetAttribute("InitialTransparency", 1)

	local ShadowImage = Instance.new("ImageLabel", ShadowFrame)
	ShadowImage.Name = "Image"
	ShadowImage.AnchorPoint = Vector2.new(0.5, 0.5)
	ShadowImage.BackgroundTransparency = 1
	ShadowImage.BorderSizePixel = 0
	ShadowImage.Image = "rbxassetid://5587865193"
	ShadowImage.ImageColor3 = Color3.fromRGB(20, 20, 20)
	ShadowImage.ImageTransparency = 0.4
	ShadowImage.Position = UDim2.new(0.49837, 0, 0.50446, 0)
	ShadowImage.Size = UDim2.new(1.6, 0, 1.3, 0)
	ShadowImage.ZIndex = 0
	ShadowImage:SetAttribute("InitialTransparency", 0.5)

	local BackgroundImage = Instance.new("ImageLabel", MainCanvas)
	BackgroundImage.Name = "Background"
	BackgroundImage.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	BackgroundImage.BackgroundTransparency = 0.65
	BackgroundImage.BorderSizePixel = 0
	BackgroundImage.Image = "rbxassetid://17364211900"
	BackgroundImage.ImageColor3 = Color3.fromRGB(131, 131, 131)
	BackgroundImage.ImageTransparency = 0.8
	BackgroundImage.ScaleType = Enum.ScaleType.Crop
	BackgroundImage.Size = UDim2.new(1, 0, 1, 0)
	BackgroundImage.ZIndex = 0

	local BackgroundCorner = Instance.new("UICorner", BackgroundImage)

	local BackgroundStroke = Instance.new("UIStroke", BackgroundImage)
	BackgroundStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	BackgroundStroke.Color = Color3.fromRGB(60, 60, 60)
	BackgroundStroke.Thickness = 1.25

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
	TopTitleLabel.Text = string.format("<b>%s</b> <font color='rgb(95, 95, 95)'>  %s</font>", Title, Description)
	TopTitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	TopTitleLabel.TextSize = 14
	TopTitleLabel.TextXAlignment = Enum.TextXAlignment.Left

	local TopDivider = Instance.new("Frame", MainCanvas)
	TopDivider.Name = "TopDivider"
	TopDivider.AnchorPoint = Vector2.new(0.5, 0.5)
	TopDivider.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
	TopDivider.BorderSizePixel = 0
	TopDivider.Position = UDim2.new(0.555, 0, 0, 32)
	TopDivider.Size = UDim2.new(0, 460, 0, 1)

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
ProfileStroke.Color = Color3.fromRGB(50, 50, 50)
ProfileStroke.Thickness = 1.25
local BottomDivider = Instance.new("Frame", MainCanvas)
BottomDivider.Name = "BottomDivider"
BottomDivider.AnchorPoint = Vector2.new(0.5, 0.5)
BottomDivider.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
BottomDivider.BorderSizePixel = 0
BottomDivider.Position = UDim2.new(0.555, 0, 0, 310)
BottomDivider.Size = UDim2.new(0, 460, 0, 1)
local BottomTitleLabel = Instance.new("TextLabel", MainCanvas)
BottomTitleLabel.Name = "AtBottomTitle"
BottomTitleLabel.BackgroundTransparency = 1
BottomTitleLabel.BorderSizePixel = 0
BottomTitleLabel.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
BottomTitleLabel.Position = UDim2.new(0.13, 0, -0.00974, 310)
BottomTitleLabel.RichText = true
BottomTitleLabel.Size = UDim2.new(0, 437, 0, 34)
BottomTitleLabel.Text = FooterText
BottomTitleLabel.TextColor3 = Color3.fromRGB(95, 95, 95)
BottomTitleLabel.TextSize = 14
BottomTitleLabel.TextXAlignment = Enum.TextXAlignment.Left
local BuildBadge = Instance.new("Frame", MainCanvas)
BuildBadge.Name = "Build"
BuildBadge.AutomaticSize = Enum.AutomaticSize.X
BuildBadge.BackgroundColor3 = Color3.fromRGB(12, 15, 214)
BuildBadge.BackgroundTransparency = 0.9
BuildBadge.BorderSizePixel = 0
BuildBadge.Position = UDim2.new(0, 397, 0, 315)
BuildBadge.Size = UDim2.new(0, 50, 0, 19)
BuildBadge.ZIndex = 2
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
BuildLabel.TextColor3 = Color3.fromRGB(14, 95, 167)
BuildLabel.TextSize = 10
BuildLabel.ZIndex = 2
local VersionBadge = Instance.new("Frame", MainCanvas)
VersionBadge.Name = "Version"
VersionBadge.AutomaticSize = Enum.AutomaticSize.X
VersionBadge.BackgroundColor3 = Color3.fromRGB(107, 107, 107)
VersionBadge.BackgroundTransparency = 0.9
VersionBadge.BorderSizePixel = 0
VersionBadge.Position = UDim2.new(0, 456, 0, 315)
VersionBadge.Size = UDim2.new(0, 49, 0, 19)
VersionBadge.ZIndex = 2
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
VersionLabel.TextColor3 = Color3.fromRGB(130, 130, 130)
VersionLabel.TextSize = 10
VersionLabel.ZIndex = 2
local SideBar = Instance.new("Frame", MainCanvas)
SideBar.Name = "SideBar"
SideBar.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
SideBar.BackgroundTransparency = 0.9
SideBar.BorderSizePixel = 0
SideBar.ClipsDescendants = true
SideBar.Position = UDim2.new(0, 0, 0, 0)
SideBar.Size = UDim2.new(0, 55, 1, 0)
local SideBarStroke = Instance.new("UIStroke", SideBar)
SideBarStroke.Color = Color3.fromRGB(60, 60, 60)
SideBarStroke.Thickness = 1.25
local SideBarLogo = Instance.new("ImageLabel", SideBar)
SideBarLogo.Name = "Icon"
SideBarLogo.BackgroundTransparency = 1
SideBarLogo.BorderSizePixel = 0
SideBarLogo.Image = "rbxassetid://91130682947648"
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
SideBarNameText.TextColor3 = Color3.fromRGB(255, 255, 255)
SideBarNameText.TextSize = 14
SideBarNameText.TextXAlignment = Enum.TextXAlignment.Left
local SideBarDivider = Instance.new("Frame", SideBar)
SideBarDivider.Name = "Divider"
SideBarDivider.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
SideBarDivider.BorderSizePixel = 0
SideBarDivider.Position = UDim2.new(0, 0, 0.165, 0)
SideBarDivider.Size = UDim2.new(0, 58, 0, 1)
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
local SideBarButtonTemplate = Instance.new("TextButton", SideBarButtons)
SideBarButtonTemplate.Name = "Template"
SideBarButtonTemplate.Active = false
SideBarButtonTemplate.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
SideBarButtonTemplate.BorderSizePixel = 0
SideBarButtonTemplate.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
SideBarButtonTemplate.RichText = true
SideBarButtonTemplate.Selectable = false
SideBarButtonTemplate.Size = UDim2.new(0, 30, 0, 30)
SideBarButtonTemplate.TextTransparency = 1
SideBarButtonTemplate.Visible = false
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
SideBarBtnLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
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
MinimizeText.Text = "Minimize"
MinimizeText.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeText.TextSize = 14
MinimizeText.TextXAlignment = Enum.TextXAlignment.Left
local MinimizeButton = Instance.new("TextButton", SideBar)
MinimizeButton.Name = "Minimize"
MinimizeButton.Active = false
MinimizeButton.AnchorPoint = Vector2.new(0.5, 1)
MinimizeButton.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
MinimizeButton.BackgroundTransparency = 1
MinimizeButton.BorderSizePixel = 0
MinimizeButton.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
MinimizeButton.Position = UDim2.new(0, 27, 0, 326)
MinimizeButton.RichText = true
MinimizeButton.Selectable = false
MinimizeButton.Size = UDim2.new(0, 30, 0, 30)
MinimizeButton.TextTransparency = 1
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
local TabPageTemplate = Instance.new("ScrollingFrame", TabContainer)
TabPageTemplate.Name = "Template"
TabPageTemplate.Active = true
TabPageTemplate.AnchorPoint = Vector2.new(0.5, 0.5)
TabPageTemplate.AutomaticCanvasSize = Enum.AutomaticSize.Y
TabPageTemplate.BackgroundTransparency = 1
TabPageTemplate.BorderSizePixel = 0
TabPageTemplate.CanvasSize = UDim2.new(0, 0, 0, 0)
TabPageTemplate.Position = UDim2.new(0.5, 0, 0.51985, 0)
TabPageTemplate.ScrollBarImageColor3 = Color3.fromRGB(148, 148, 148)
TabPageTemplate.ScrollBarImageTransparency = 0.25
TabPageTemplate.ScrollBarThickness = 1
TabPageTemplate.Size = UDim2.new(1, 0, 1, 0)
TabPageTemplate.Visible = false
local TabPageLayoutList = Instance.new("UIListLayout", TabPageTemplate)
TabPageLayoutList.HorizontalAlignment = Enum.HorizontalAlignment.Center
TabPageLayoutList.Padding = UDim.new(0, 6)
TabPageLayoutList.SortOrder = Enum.SortOrder.LayoutOrder
local TabPagePadding = Instance.new("UIPadding", TabPageTemplate)
TabPagePadding.PaddingBottom = UDim.new(0, 8)
TabPagePadding.PaddingLeft = UDim.new(0, 5)
TabPagePadding.PaddingRight = UDim.new(0, 5)
TabPagePadding.PaddingTop = UDim.new(0, 8)
local ButtonTemplate = Instance.new("Frame", TabPageTemplate)
ButtonTemplate.Name = "ButtonTemplate"
ButtonTemplate.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
ButtonTemplate.BackgroundTransparency = 0.5
ButtonTemplate.BorderSizePixel = 0
ButtonTemplate.Size = UDim2.new(1, 0, 0, 35)
ButtonTemplate.Visible = false
local ButtonCorner = Instance.new("UICorner", ButtonTemplate)
ButtonCorner.CornerRadius = UDim.new(0, 4)
local ButtonStroke = Instance.new("UIStroke", ButtonTemplate)
ButtonStroke.Color = Color3.fromRGB(50, 50, 50)
local ButtonIcon = Instance.new("ImageLabel", ButtonTemplate)
ButtonIcon.Name = "Icon"
ButtonIcon.AnchorPoint = Vector2.new(1, 0.5)
ButtonIcon.BackgroundTransparency = 1
ButtonIcon.BorderSizePixel = 0
ButtonIcon.Image = "rbxassetid://11432848110"
ButtonIcon.ImageTransparency = 0.6
ButtonIcon.Position = UDim2.new(0.97912, 0, 0.5, 0)
ButtonIcon.ScaleType = Enum.ScaleType.Fit
ButtonIcon.Size = UDim2.new(0.05336, 0, 0.65714, 0)
local ButtonInteract = Instance.new("TextButton", ButtonTemplate)
ButtonInteract.Name = "Interact"
ButtonInteract.AnchorPoint = Vector2.new(0.5, 0.5)
ButtonInteract.BackgroundTransparency = 1
ButtonInteract.BorderSizePixel = 0
ButtonInteract.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
ButtonInteract.Position = UDim2.new(0.5, 0, 0.5, 0)
ButtonInteract.RichText = true
ButtonInteract.Size = UDim2.new(1, 0, 1, 0)
ButtonInteract.Text = ""
ButtonInteract.TextTransparency = 1
ButtonInteract.ZIndex = 5
local ButtonTitle = Instance.new("TextLabel", ButtonTemplate)
ButtonTitle.Name = "Title"
ButtonTitle.AnchorPoint = Vector2.new(0.5, 0.5)
ButtonTitle.BackgroundTransparency = 1
ButtonTitle.BorderSizePixel = 0
ButtonTitle.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
ButtonTitle.Position = UDim2.new(0.4015, 0, 0.5, 0)
ButtonTitle.RichText = true
ButtonTitle.Size = UDim2.new(0.73086, 0, 0.4, 0)
ButtonTitle.Text = "Button"
ButtonTitle.TextColor3 = Color3.fromRGB(240, 240, 240)
ButtonTitle.TextScaled = true
ButtonTitle.TextSize = 14
ButtonTitle.TextWrapped = true
ButtonTitle.TextXAlignment = Enum.TextXAlignment.Left
local ButtonTitleConstraint = Instance.new("UITextSizeConstraint", ButtonTitle)
ButtonTitleConstraint.MaxTextSize = 14
local NotificationsOverlay = Instance.new("Frame", MainCanvas)
NotificationsOverlay.Name = "Notifications"
NotificationsOverlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
NotificationsOverlay.BackgroundTransparency = 0.2
NotificationsOverlay.BorderSizePixel = 0
NotificationsOverlay.Size = UDim2.new(1, 0, 1, 0)
NotificationsOverlay.Visible = false
NotificationsOverlay.ZIndex = 99
local NotificationsCorner = Instance.new("UICorner", NotificationsOverlay)
local NotificationsStroke = Instance.new("UIStroke", NotificationsOverlay)
NotificationsStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
NotificationsStroke.Color = Color3.fromRGB(60, 60, 60)
NotificationsStroke.Thickness = 1.25
local NotificationCard = Instance.new("Frame", NotificationsOverlay)
NotificationCard.Name = "Template"
NotificationCard.AnchorPoint = Vector2.new(0.5, 0.5)
NotificationCard.BackgroundColor3 = Color3.fromRGB(16, 16, 16)
NotificationCard.BackgroundTransparency = 0.5
NotificationCard.BorderSizePixel = 0
NotificationCard.Position = UDim2.new(0.5, 0, 0.5, 0)
NotificationCard.Size = UDim2.new(0, 288, 0, 166)
local NotificationCardCorner = Instance.new("UICorner", NotificationCard)
local NotificationCardStroke = Instance.new("UIStroke", NotificationCard)
NotificationCardStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
NotificationCardStroke.Color = Color3.fromRGB(60, 60, 60)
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
NotificationDesc.TextColor3 = Color3.fromRGB(240, 240, 240)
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
local NotificationActionBtnTemplate = Instance.new("TextButton", NotificationActions)
NotificationActionBtnTemplate.Name = "ButtonTemplate"
NotificationActionBtnTemplate.AutoButtonColor = false
NotificationActionBtnTemplate.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
NotificationActionBtnTemplate.BackgroundTransparency = 0.2
NotificationActionBtnTemplate.BorderSizePixel = 0
NotificationActionBtnTemplate.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
NotificationActionBtnTemplate.RichText = true
NotificationActionBtnTemplate.Size = UDim2.new(0, 80, 1, 0)
NotificationActionBtnTemplate.Text = "Confirm"
NotificationActionBtnTemplate.TextColor3 = Color3.fromRGB(0, 0, 0)
NotificationActionBtnTemplate.TextSize = 14
NotificationActionBtnTemplate.TextWrapped = true
NotificationActionBtnTemplate.ZIndex = 106
NotificationActionBtnTemplate.Visible = false
local ActionBtnCorner = Instance.new("UICorner", NotificationActionBtnTemplate)
ActionBtnCorner.CornerRadius = UDim.new(0, 6)
local NotificationActionsLayout = Instance.new("UIListLayout", NotificationActions)
NotificationActionsLayout.FillDirection = Enum.FillDirection.Horizontal
NotificationActionsLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
NotificationActionsLayout.Padding = UDim.new(0, 5)
NotificationActionsLayout.SortOrder = Enum.SortOrder.LayoutOrder
MakeDraggable(MainCanvas)
local isMinimized = false
MinimizeButton.MouseButton1Click:Connect(function()
isMinimized = not isMinimized
local targetSize = isMinimized and UDim2.new(0, 514, 0, 32) or UDim2.new(0, 514, 0, 339)
TweenService:Create(MainCanvas, TweenInfo.new(0.25, Enum.EasingStyle.Quint), { Size = targetSize }):Play()
end)
local WindowObj = {}
local FirstTabCreated = false
function WindowObj:CreateTab(tabName, iconId)
tabName = tabName or "Tab"
local TabButton = SideBarButtonTemplate:Clone()
TabButton.Name = tabName
TabButton.Title.Text = tabName
if iconId then
TabButton.Icon.Image = typeof(iconId) == "number" and ("rbxassetid://" .. tostring(iconId)) or tostring(iconId)
end
TabButton.Visible = true
TabButton.Parent = SideBarButtons
local TabPage = TabPageTemplate:Clone()
TabPage.Name = tabName
local clonedBtnTemplate = TabPage:FindFirstChild("ButtonTemplate")
if clonedBtnTemplate then
clonedBtnTemplate:Destroy()
end
TabPage.Visible = true
TabPage.Parent = TabContainer
if not FirstTabCreated then
FirstTabCreated = true
TabPageLayout:JumpTo(TabPage)
end
TabButton.MouseButton1Click:Connect(function()
TabPageLayout:JumpTo(TabPage)
end)
local TabObj = {}
function TabObj:CreateButton(btnOptions)
btnOptions = btnOptions or {}
local Name = GetOption(btnOptions, "Name", "Button")
local Callback = GetOption(btnOptions, "Callback", function() end)
local NewButton = ButtonTemplate:Clone()
NewButton.Name = Name
NewButton.Title.Text = Name
NewButton.Visible = true
NewButton.Parent = TabPage
NewButton.Interact.MouseButton1Click:Connect(function()
task.spawn(Callback)
end)
local ButtonObj = {}
function ButtonObj:Set(newText)
NewButton.Title.Text = newText
end
return ButtonObj
end
return TabObj
end
function WindowObj:Notify(notifyOptions)
notifyOptions = notifyOptions or {}
local NotifyTitle = GetOption(notifyOptions, "Title", "Notification")
local NotifyContent = GetOption(notifyOptions, "Content", "")
local Duration = GetOption(notifyOptions, "Duration", 5)
local Actions = GetOption(notifyOptions, "Actions", {})
NotificationTitle.Text = NotifyTitle
NotificationDesc.Text = NotifyContent
NotificationDuration.Text = tostring(Duration)
for _, child in ipairs(NotificationActions:GetChildren()) do
if child:IsA("TextButton") and child ~= NotificationActionBtnTemplate then
child:Destroy()
end
end
for _, actionData in ipairs(Actions) do
local ActionBtn = NotificationActionBtnTemplate:Clone()
ActionBtn.Name = actionData.Name or "Action"
ActionBtn.Text = actionData.Name or "Action"
ActionBtn.Visible = true
ActionBtn.Parent = NotificationActions
ActionBtn.MouseButton1Click:Connect(function()
if actionData.Callback then
task.spawn(actionData.Callback)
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
