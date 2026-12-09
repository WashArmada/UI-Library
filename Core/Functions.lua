local Library = {}

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer

local Themes = {
	Default = Color3.fromRGB(170, 0, 255),
	Midnight = Color3.fromRGB(90, 130, 255),
	Amethyst = Color3.fromRGB(170, 0, 255),
	Ocean = Color3.fromRGB(0, 170, 255),
	Emerald = Color3.fromRGB(0, 210, 120),
	Crimson = Color3.fromRGB(235, 50, 75),
	Amber = Color3.fromRGB(255, 165, 0),
}

local function BuildTheme(themeInput)
	local accent = typeof(themeInput) == "Color3" and themeInput or (Themes[themeInput] or Themes.Default)
	local h, s, v = accent:ToHSV()
	return {
		Main = Color3.fromRGB(16, 16, 16),
		SideBar = Color3.fromRGB(22, 22, 22),
		Element = Color3.fromRGB(22, 22, 22),
		ElementHover = Color3.fromRGB(40, 40, 40),
		Secondary = Color3.fromRGB(30, 30, 30),
		Stroke = Color3.fromRGB(60, 60, 60),
		ElementStroke = Color3.fromRGB(50, 50, 50),
		Accent = accent,
		AccentDark = Color3.fromHSV(h, s, v * 0.45),
	}
end

local function GetOpt(tbl, keys, default)
	if type(tbl) ~= "table" then return default end
	for _, k in ipairs(keys) do
		if tbl[k] ~= nil then return tbl[k] end
	end
	return default
end

function Library:Window(options)
	options = options or {}
	local TitleText = GetOpt(options, { "title", "Title", "Name" }, "<b>Shell</b> <font color='rgb(95, 95, 95)'>  by The Aequalis Team</font>")
	local SideNameText = GetOpt(options, { "hubName", "HubName", "subtitle", "Subtitle" }, "Cat Hub")
	local FooterText = GetOpt(options, { "footer", "Footer" }, "add @hashsotuff on Discord for support")
	local BuildText = GetOpt(options, { "build", "Build" }, "Public")
	local VersionText = GetOpt(options, { "version", "Version" }, "4.25.1")
	local LogoId = GetOpt(options, { "logo", "Logo", "icon", "Icon" }, "rbxassetid://91130682947648")
	local ProfileId = GetOpt(options, { "profile", "Profile" }, "rbxassetid://76226523669996")
	local BgId = GetOpt(options, { "background", "Background" }, "http://roblox.com")
	local ToggleKey = GetOpt(options, { "keybind", "Keybind", "ToggleKey" }, Enum.KeyCode.RightShift)
	local Theme = BuildTheme(GetOpt(options, { "theme", "Theme" }, "Default"))

	if type(ToggleKey) == "string" then
		ToggleKey = Enum.KeyCode[ToggleKey] or Enum.KeyCode.RightShift
	end

	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Name = "UI_Library"
	ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	ScreenGui.ResetOnSpawn = false

	local ok = pcall(function()
		ScreenGui.Parent = CoreGui
	end)
	if not ok or not ScreenGui.Parent then
		ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
	end

	local Main = Instance.new("CanvasGroup", ScreenGui)
	Main.AnchorPoint = Vector2.new(0.5, 0.5)
	Main.BackgroundColor3 = Theme.Main
	Main.BackgroundTransparency = 0.5
	Main.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Main.BorderSizePixel = 0
	Main.Name = "Main"
	Main.Position = UDim2.new(0.5, 0, 0.5, 0)
	Main.Size = UDim2.new(0, 514, 0, 339)

	local MainCorner = Instance.new("UICorner", Main)

	local MainStroke = Instance.new("UIStroke", Main)
	MainStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	MainStroke.Color = Theme.Stroke
	MainStroke.Thickness = 1.25

	local TopDivider = Instance.new("Frame", Main)
	TopDivider.AnchorPoint = Vector2.new(0.5, 0.5)
	TopDivider.BackgroundColor3 = Theme.Stroke
	TopDivider.BorderColor3 = Color3.fromRGB(0, 0, 0)
	TopDivider.BorderSizePixel = 0
	TopDivider.Name = "Divider"
	TopDivider.Position = UDim2.new(0.555, 0, 0, 32)
	TopDivider.Size = UDim2.new(0, 460, 0, 1)

	local TitleLabel = Instance.new("TextLabel", Main)
	TitleLabel.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
	TitleLabel.BackgroundTransparency = 1
	TitleLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
	TitleLabel.BorderSizePixel = 0
	TitleLabel.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
	TitleLabel.Name = "Title"
	TitleLabel.Position = UDim2.new(0, 66, 0, 0)
	TitleLabel.RichText = true
	TitleLabel.Size = UDim2.new(0, 437, 0, 31)
	TitleLabel.Text = TitleText
	TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	TitleLabel.TextSize = 14
	TitleLabel.TextXAlignment = Enum.TextXAlignment.Left

	local Notifications = Instance.new("Frame", Main)
	Notifications.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	Notifications.BackgroundTransparency = 0.2
	Notifications.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Notifications.BorderSizePixel = 0
	Notifications.Name = "Notifications"
	Notifications.Size = UDim2.new(1, 0, 1, 0)
	Notifications.Visible = false
	Notifications.ZIndex = 99

	local NotifCorner = Instance.new("UICorner", Notifications)

	local NotifStroke = Instance.new("UIStroke", Notifications)
	NotifStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	NotifStroke.Color = Theme.Stroke
	NotifStroke.Thickness = 1.25

	local NotifTemplate = Instance.new("Frame", Notifications)
	NotifTemplate.AnchorPoint = Vector2.new(0.5, 0.5)
	NotifTemplate.BackgroundColor3 = Theme.Main
	NotifTemplate.BackgroundTransparency = 0.5
	NotifTemplate.BorderColor3 = Color3.fromRGB(0, 0, 0)
	NotifTemplate.BorderSizePixel = 0
	NotifTemplate.Name = "Template"
	NotifTemplate.Position = UDim2.new(0.5, 0, 0.5, 0)
	NotifTemplate.Size = UDim2.new(0, 288, 0, 166)

	local NotifCardCorner = Instance.new("UICorner", NotifTemplate)

	local NotifCardStroke = Instance.new("UIStroke", NotifTemplate)
	NotifCardStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	NotifCardStroke.Color = Theme.Stroke
	NotifCardStroke.Thickness = 1.25

	local NotifTitle = Instance.new("TextLabel", NotifTemplate)
	NotifTitle.AnchorPoint = Vector2.new(0.5, 0.5)
	NotifTitle.BackgroundTransparency = 1
	NotifTitle.BorderSizePixel = 0
	NotifTitle.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
	NotifTitle.Name = "Title"
	NotifTitle.Position = UDim2.new(0, 144, 0, 27)
	NotifTitle.RichText = true
	NotifTitle.Size = UDim2.new(0, 238, 0, 15)
	NotifTitle.Text = "Notification"
	NotifTitle.TextColor3 = Color3.fromRGB(240, 240, 240)
	NotifTitle.TextScaled = true
	NotifTitle.TextSize = 14
	NotifTitle.TextWrapped = true
	NotifTitle.ZIndex = 105

	local NotifDesc = Instance.new("TextLabel", NotifTemplate)
	NotifDesc.AnchorPoint = Vector2.new(0.5, 0.5)
	NotifDesc.BackgroundTransparency = 1
	NotifDesc.BorderSizePixel = 0
	NotifDesc.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
	NotifDesc.Name = "Description"
	NotifDesc.Position = UDim2.new(0, 144, 0, 78)
	NotifDesc.RichText = true
	NotifDesc.Size = UDim2.new(0, 244, 0, 70)
	NotifDesc.Text = ""
	NotifDesc.TextColor3 = Color3.fromRGB(240, 240, 240)
	NotifDesc.TextSize = 14
	NotifDesc.TextTransparency = 0.2
	NotifDesc.TextWrapped = true
	NotifDesc.TextYAlignment = Enum.TextYAlignment.Top
	NotifDesc.ZIndex = 105

	local NotifDuration = Instance.new("TextLabel", NotifTemplate)
	NotifDuration.AnchorPoint = Vector2.new(0.5, 0.5)
	NotifDuration.BackgroundTransparency = 1
	NotifDuration.BorderSizePixel = 0
	NotifDuration.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
	NotifDuration.Name = "Duration"
	NotifDuration.Position = UDim2.new(0, 270, 0, 17)
	NotifDuration.RichText = true
	NotifDuration.Size = UDim2.new(0, 21, 0, 15)
	NotifDuration.Text = "5"
	NotifDuration.TextColor3 = Color3.fromRGB(240, 240, 240)
	NotifDuration.TextSize = 14
	NotifDuration.TextWrapped = true
	NotifDuration.ZIndex = 105

	local NotifActions = Instance.new("ScrollingFrame", NotifTemplate)
	NotifActions.Active = true
	NotifActions.AutomaticCanvasSize = Enum.AutomaticSize.X
	NotifActions.BackgroundTransparency = 1
	NotifActions.BorderSizePixel = 0
	NotifActions.CanvasSize = UDim2.new(0, 0, 0, 0)
	NotifActions.Name = "Actions"
	NotifActions.Position = UDim2.new(0.02969, 0, 0.76378, 0)
	NotifActions.ScrollBarImageTransparency = 1
	NotifActions.ScrollBarThickness = 0
	NotifActions.ScrollingDirection = Enum.ScrollingDirection.X
	NotifActions.Size = UDim2.new(0, 268, 0, 22)
	NotifActions.ZIndex = 105

	local NotifActionsLayout = Instance.new("UIListLayout", NotifActions)
	NotifActionsLayout.FillDirection = Enum.FillDirection.Horizontal
	NotifActionsLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	NotifActionsLayout.Padding = UDim.new(0, 5)
	NotifActionsLayout.SortOrder = Enum.SortOrder.LayoutOrder

	local SideBar = Instance.new("Frame", Main)
	SideBar.BackgroundColor3 = Theme.SideBar
	SideBar.BackgroundTransparency = 0.9
	SideBar.BorderColor3 = Color3.fromRGB(0, 0, 0)
	SideBar.BorderSizePixel = 0
	SideBar.ClipsDescendants = true
	SideBar.Name = "SideBar"
	SideBar.Position = UDim2.new(0, 0, 0, 0)
	SideBar.Size = UDim2.new(0, 55, 1, 0)
	SideBar.ZIndex = 4

	local SideBarStroke = Instance.new("UIStroke", SideBar)
	SideBarStroke.Color = Theme.Stroke
	SideBarStroke.Thickness = 1.25

	local SideNameText = Instance.new("TextLabel", SideBar)
	SideNameText.BackgroundTransparency = 1
	SideNameText.BorderSizePixel = 0
	SideNameText.ClipsDescendants = true
	SideNameText.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
	SideNameText.Name = "NameText"
	SideNameText.Position = UDim2.new(0, 55, 0, 12)
	SideNameText.RichText = true
	SideNameText.Size = UDim2.new(0, 86, 0, 30)
	SideNameText.Text = SideNameText
	SideNameText.TextColor3 = Color3.fromRGB(255, 255, 255)
	SideNameText.TextSize = 14
	SideNameText.TextXAlignment = Enum.TextXAlignment.Left

	local MinimizeText = Instance.new("TextLabel", SideBar)
	MinimizeText.BackgroundTransparency = 1
	MinimizeText.BorderSizePixel = 0
	MinimizeText.ClipsDescendants = true
	MinimizeText.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
	MinimizeText.Name = "MinimizeText"
MinimizeText.Position = UDim2.new(0, 55, 0, 296)
MinimizeText.RichText = true
MinimizeText.Size = UDim2.new(0, 86, 0, 30)
MinimizeText.Text = "Minimize"
MinimizeText.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeText.TextSize = 14
MinimizeText.TextXAlignment = Enum.TextXAlignment.Left
local SideIcon = Instance.new("ImageLabel", SideBar)
SideIcon.BackgroundTransparency = 1
SideIcon.BorderSizePixel = 0
SideIcon.Image = typeof(LogoId) == "number" and ("rbxassetid://" .. tostring(LogoId)) or tostring(LogoId)
SideIcon.Name = "Icon"
SideIcon.Position = UDim2.new(0, -2, 0, -5)
SideIcon.Size = UDim2.new(0, 57, 0, 63)
local SideDivider = Instance.new("Frame", SideBar)
SideDivider.BackgroundColor3 = Theme.Stroke
SideDivider.BorderSizePixel = 0
SideDivider.Name = "Divider"
SideDivider.Position = UDim2.new(0, 0, 0.165, 0)
SideDivider.Size = UDim2.new(1, 0, 0, 1)
local SideButtons = Instance.new("ScrollingFrame", SideBar)
SideButtons.AutomaticCanvasSize = Enum.AutomaticSize.Y
SideButtons.BackgroundTransparency = 1
SideButtons.BorderSizePixel = 0
SideButtons.CanvasSize = UDim2.new(0, 0, 0, 0)
SideButtons.Name = "Buttons"
SideButtons.Position = UDim2.new(0, 0, 0.18289, 0)
SideButtons.ScrollBarThickness = 0
SideButtons.Selectable = false
SideButtons.Size = UDim2.new(1, 0, 0, 216)
local SideButtonsPad = Instance.new("UIPadding", SideButtons)
SideButtonsPad.PaddingLeft = UDim.new(0, 12)
local SideButtonsLayout = Instance.new("UIListLayout", SideButtons)
SideButtonsLayout.Padding = UDim.new(0, 15)
SideButtonsLayout.SortOrder = Enum.SortOrder.LayoutOrder
local MinimizeBtn = Instance.new("TextButton", SideBar)
MinimizeBtn.Active = false
MinimizeBtn.AnchorPoint = Vector2.new(0.5, 1)
MinimizeBtn.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
MinimizeBtn.BackgroundTransparency = 1
MinimizeBtn.BorderSizePixel = 0
MinimizeBtn.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
MinimizeBtn.Name = "Minimize"
MinimizeBtn.Position = UDim2.new(0, 27, 0, 326)
MinimizeBtn.RichText = true
MinimizeBtn.Selectable = false
MinimizeBtn.Size = UDim2.new(0, 30, 0, 30)
MinimizeBtn.TextTransparency = 1
local MinimizeImg = Instance.new("ImageLabel", MinimizeBtn)
MinimizeImg.AnchorPoint = Vector2.new(0.5, 0.5)
MinimizeImg.BackgroundTransparency = 1
MinimizeImg.BorderSizePixel = 0
MinimizeImg.Image = "rbxassetid://126724641906192"
MinimizeImg.Position = UDim2.new(0, 15, 0, 15)
MinimizeImg.Size = UDim2.new(0, 23, 0, 23)
local MinimizeCorner = Instance.new("UICorner", MinimizeBtn)
MinimizeCorner.CornerRadius = UDim.new(0, 5)
local Shadow = Instance.new("Frame", Main)
Shadow.AnchorPoint = Vector2.new(0.5, 0.5)
Shadow.BackgroundTransparency = 1
Shadow.BorderSizePixel = 0
Shadow.Name = "Shadow"
Shadow.Position = UDim2.new(0.5, 0, 0.5, 0)
Shadow.Size = UDim2.new(1, 35, 1, 35)
Shadow.ZIndex = 0
local ShadowImage = Instance.new("ImageLabel", Shadow)
ShadowImage.AnchorPoint = Vector2.new(0.5, 0.5)
ShadowImage.BackgroundTransparency = 1
ShadowImage.BorderSizePixel = 0
ShadowImage.Image = "rbxassetid://5587865193"
ShadowImage.ImageColor3 = Color3.fromRGB(20, 20, 20)
ShadowImage.ImageTransparency = 0.4
ShadowImage.Name = "Image"
ShadowImage.Position = UDim2.new(0.49837, 0, 0.50446, 0)
ShadowImage.Size = UDim2.new(1.6, 0, 1.3, 0)
ShadowImage.ZIndex = 0
local Background = Instance.new("ImageLabel", Main)
Background.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Background.BackgroundTransparency = 0.65
Background.BorderSizePixel = 0
Background.Image = BgId
Background.ImageColor3 = Color3.fromRGB(131, 131, 131)
Background.ImageTransparency = 0.8
Background.Name = "Background"
Background.ScaleType = Enum.ScaleType.Crop
Background.Size = UDim2.new(1, 0, 1, 0)
Background.ZIndex = 0
local BgCorner = Instance.new("UICorner", Background)
local BgStroke = Instance.new("UIStroke", Background)
BgStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
BgStroke.Color = Theme.Stroke
BgStroke.Thickness = 1.25
local BgGradient = Instance.new("UIGradient", Background)
BgGradient.Rotation = 45
BgGradient.Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0.000, 0),
NumberSequenceKeypoint.new(0.188, 0.53125),
NumberSequenceKeypoint.new(0.487, 0),
NumberSequenceKeypoint.new(0.705, 0.70625),
NumberSequenceKeypoint.new(1.000, 0),
})
local VersionFrame = Instance.new("Frame", Main)
VersionFrame.AutomaticSize = Enum.AutomaticSize.X
VersionFrame.BackgroundColor3 = Color3.fromRGB(107, 107, 107)
VersionFrame.BackgroundTransparency = 0.9
VersionFrame.BorderSizePixel = 0
VersionFrame.Name = "Version"
VersionFrame.Position = UDim2.new(0, 456, 0, 315)
VersionFrame.Size = UDim2.new(0, 49, 0, 19)
VersionFrame.ZIndex = 2
local VersionCorner = Instance.new("UICorner", VersionFrame)
VersionCorner.CornerRadius = UDim.new(0, 3)
local VersionLabel = Instance.new("TextLabel", VersionFrame)
VersionLabel.AnchorPoint = Vector2.new(0.5, 0.5)
VersionLabel.AutomaticSize = Enum.AutomaticSize.X
VersionLabel.BackgroundTransparency = 1
VersionLabel.BorderSizePixel = 0
VersionLabel.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
VersionLabel.Name = "ChannelType"
VersionLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
VersionLabel.Size = UDim2.new(1, 0, 1, 0)
VersionLabel.Text = VersionText
VersionLabel.TextColor3 = Color3.fromRGB(130, 130, 130)
VersionLabel.TextSize = 10
VersionLabel.ZIndex = 2
local BuildFrame = Instance.new("Frame", Main)
BuildFrame.AutomaticSize = Enum.AutomaticSize.X
BuildFrame.BackgroundColor3 = Color3.fromRGB(12, 15, 214)
BuildFrame.BackgroundTransparency = 0.9
BuildFrame.BorderSizePixel = 0
BuildFrame.Name = "Build"
BuildFrame.Position = UDim2.new(0, 397, 0, 315)
BuildFrame.Size = UDim2.new(0, 50, 0, 19)
BuildFrame.ZIndex = 2
local BuildCorner = Instance.new("UICorner", BuildFrame)
BuildCorner.CornerRadius = UDim.new(0, 3)
local BuildLabel = Instance.new("TextLabel", BuildFrame)
BuildLabel.AnchorPoint = Vector2.new(0.5, 0.5)
BuildLabel.AutomaticSize = Enum.AutomaticSize.X
BuildLabel.BackgroundTransparency = 1
BuildLabel.BorderSizePixel = 0
BuildLabel.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
BuildLabel.Name = "ChannelType"
BuildLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
BuildLabel.Size = UDim2.new(1, 0, 1, 0)
BuildLabel.Text = BuildText
BuildLabel.TextColor3 = Color3.fromRGB(14, 95, 167)
BuildLabel.TextSize = 10
BuildLabel.ZIndex = 2
local BottomDivider = Instance.new("Frame", Main)
BottomDivider.AnchorPoint = Vector2.new(0.5, 0.5)
BottomDivider.BackgroundColor3 = Theme.Stroke
BottomDivider.BorderSizePixel = 0
BottomDivider.Name = "Divider"
BottomDivider.Position = UDim2.new(0.555, 0, 0, 310)
BottomDivider.Size = UDim2.new(0, 460, 0, 1)
local AtBottomTitle = Instance.new("TextLabel", Main)
AtBottomTitle.BackgroundTransparency = 1
AtBottomTitle.BorderSizePixel = 0
AtBottomTitle.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
AtBottomTitle.Name = "AtBottomTitle"
AtBottomTitle.Position = UDim2.new(0.13, 0, -0.00974, 310)
AtBottomTitle.RichText = true
AtBottomTitle.Size = UDim2.new(0, 437, 0, 34)
AtBottomTitle.Text = FooterText
AtBottomTitle.TextColor3 = Color3.fromRGB(95, 95, 95)
AtBottomTitle.TextSize = 14
AtBottomTitle.TextXAlignment = Enum.TextXAlignment.Left
local Profile = Instance.new("ImageLabel", Main)
Profile.AnchorPoint = Vector2.new(1, 0)
Profile.BackgroundTransparency = 1
Profile.BorderSizePixel = 0
Profile.ClipsDescendants = true
Profile.Image = typeof(ProfileId) == "number" and ("rbxassetid://" .. tostring(ProfileId)) or tostring(ProfileId)
Profile.Name = "Profile"
Profile.Position = UDim2.new(1, -10, 0, 5)
Profile.ScaleType = Enum.ScaleType.Fit
Profile.Size = UDim2.new(0, 20, 0, 20)
local ProfileCorner = Instance.new("UICorner", Profile)
ProfileCorner.CornerRadius = UDim.new(1, 0)
local ProfileStroke = Instance.new("UIStroke", Profile)
ProfileStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
ProfileStroke.Color = Theme.ElementStroke
ProfileStroke.Thickness = 1.25
local TabContainer = Instance.new("Frame", Main)
TabContainer.BackgroundTransparency = 1
TabContainer.BorderSizePixel = 0
TabContainer.ClipsDescendants = true
TabContainer.Name = "TabContainer"
TabContainer.Position = UDim2.new(0.12062, 0, 0.10065, 0)
TabContainer.Size = UDim2.new(0.87438, 0, 0.81661, 0)
local TabSizeConstraint = Instance.new("UISizeConstraint", TabContainer)
TabSizeConstraint.MaxSize = Vector2.new(800, 600)
TabSizeConstraint.MinSize = Vector2.new(200, 150)
local UIPageLayout = Instance.new("UIPageLayout", TabContainer)
UIPageLayout.EasingStyle = Enum.EasingStyle.Quint
UIPageLayout.FillDirection = Enum.FillDirection.Vertical
UIPageLayout.GamepadInputEnabled = false
UIPageLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIPageLayout.ScrollWheelInputEnabled = false
UIPageLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIPageLayout.TouchInputEnabled = false
UIPageLayout.TweenTime = 0.25
UIPageLayout.VerticalAlignment = Enum.VerticalAlignment.Center
local dragToggle = nil
local dragSpeed = 0.25
local dragStart = nil
local startPos = nil
local function updateDragInput(input)
local delta = input.Position - dragStart
local position = UDim2.new(
startPos.X.Scale,
startPos.X.Offset + delta.X,
startPos.Y.Scale,
startPos.Y.Offset + delta.Y
)
TweenService:Create(Main, TweenInfo.new(dragSpeed), { Position = position }):Play()
end
Main.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
dragToggle = true
dragStart = input.Position
startPos = Main.Position
input.Changed:Connect(function()
if input.UserInputState == Enum.UserInputState.End then
dragToggle = false
end
end)
end
end)
UserInputService.InputChanged:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
if dragToggle then
updateDragInput(input)
end
end
end)
local sidebarExpanded = false
local sideTabButtons = {}
local function SetSidebarExpanded(expanded)
sidebarExpanded = expanded
TweenService:Create(SideBar, TweenInfo.new(0.25, Enum.EasingStyle.Quint), {
Size = expanded and UDim2.new(0, 150, 1, 0) or UDim2.new(0, 55, 1, 0)
}):Play()
TweenService:Create(SideBar, TweenInfo.new(0.25, Enum.EasingStyle.Quint), {
BackgroundTransparency = expanded and 0.15 or 0.9
}):Play()
for _, btn in ipairs(sideTabButtons) do
TweenService:Create(btn, TweenInfo.new(0.25, Enum.EasingStyle.Quint), {
Size = expanded and UDim2.new(0, 126, 0, 30) or UDim2.new(0, 30, 0, 30)
}):Play()
end
end
MinimizeBtn.MouseButton1Click:Connect(function()
SetSidebarExpanded(not sidebarExpanded)
end)
UserInputService.InputBegan:Connect(function(input, gameProcessed)
if not gameProcessed and input.KeyCode == ToggleKey then
Main.Visible = not Main.Visible
end
end)
local WindowObj = {}
local FirstTab = false
function WindowObj:Tab(tabName, iconId)
tabName = tabName or "Tab"
local resolvedIcon = iconId and (typeof(iconId) == "number" and ("rbxassetid://" .. tostring(iconId)) or tostring(iconId)) or "rbxassetid://11432831839"
local TabBtn = Instance.new("TextButton", SideButtons)
TabBtn.Active = false
TabBtn.BackgroundColor3 = Theme.Element
TabBtn.BorderSizePixel = 0
TabBtn.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
TabBtn.Name = tabName
TabBtn.RichText = true
TabBtn.Selectable = false
TabBtn.Size = sidebarExpanded and UDim2.new(0, 126, 0, 30) or UDim2.new(0, 30, 0, 30)
TabBtn.TextTransparency = 1
local BtnCorner = Instance.new("UICorner", TabBtn)
BtnCorner.CornerRadius = UDim.new(0, 5)
local BtnIcon = Instance.new("ImageLabel", TabBtn)
BtnIcon.AnchorPoint = Vector2.new(0.5, 0.5)
BtnIcon.BackgroundTransparency = 1
BtnIcon.BorderSizePixel = 0
BtnIcon.Image = resolvedIcon
BtnIcon.Position = UDim2.new(0, 15, 0.5, 0)
BtnIcon.Size = UDim2.new(0, 23, 0, 23)
local BtnLabel = Instance.new("TextLabel", TabBtn)
BtnLabel.BackgroundTransparency = 1
BtnLabel.BorderSizePixel = 0
BtnLabel.ClipsDescendants = true
BtnLabel.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
BtnLabel.Position = UDim2.new(0, 44, 0, 0)
BtnLabel.Size = UDim2.new(0, 86, 0, 30)
BtnLabel.Text = tabName
BtnLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
BtnLabel.TextSize = 14
BtnLabel.TextXAlignment = Enum.TextXAlignment.Left
table.insert(sideTabButtons, TabBtn)
local TabPage = Instance.new("ScrollingFrame", TabContainer)
TabPage.Active = true
TabPage.AnchorPoint = Vector2.new(0.5, 0.5)
TabPage.AutomaticCanvasSize = Enum.AutomaticSize.Y
TabPage.BackgroundTransparency = 1
TabPage.BorderSizePixel = 0
TabPage.CanvasSize = UDim2.new(0, 0, 0, 0)
TabPage.Name = tabName
TabPage.Position = UDim2.new(0.5, 0, 0.51985, 0)
TabPage.ScrollBarImageColor3 = Color3.fromRGB(148, 148, 148)
TabPage.ScrollBarImageTransparency = 0.25
TabPage.ScrollBarThickness = 1
TabPage.Size = UDim2.new(1, 0, 1, 0)
local PageLayout = Instance.new("UIListLayout", TabPage)
PageLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
PageLayout.Padding = UDim.new(0, 6)
PageLayout.SortOrder = Enum.SortOrder.LayoutOrder
local PagePad = Instance.new("UIPadding", TabPage)
PagePad.PaddingBottom = UDim.new(0, 8)
PagePad.PaddingLeft = UDim.new(0, 5)
PagePad.PaddingRight = UDim.new(0, 5)
PagePad.PaddingTop = UDim.new(0, 8)
local function ActivateTab()
for _, b in ipairs(sideTabButtons) do
TweenService:Create(b, TweenInfo.new(0.2), { BackgroundColor3 = Theme.Element }):Play()
end
TweenService:Create(TabBtn, TweenInfo.new(0.2), { BackgroundColor3 = Theme.Accent }):Play()
UIPageLayout:JumpTo(TabPage)
end
if not FirstTab then
FirstTab = true
ActivateTab()
end
TabBtn.MouseButton1Click:Connect(ActivateTab)
local TabObj = {}
function TabObj:Divider()
local Divider = Instance.new("Frame", TabPage)
Divider.BackgroundColor3 = Theme.Stroke
Divider.BorderSizePixel = 0
Divider.Name = "Divider"
Divider.Size = UDim2.new(1, -10, 0, 1)
return Divider
end
function TabObj:Section(secOptions)
secOptions = type(secOptions) == "string" and { title = secOptions } or (secOptions or {})
local SecText = GetOpt(secOptions, { "title", "Title", "Name" }, "Section")
local SectionTitle = Instance.new("Frame", TabPage)
SectionTitle.BackgroundTransparency = 1
SectionTitle.BorderSizePixel = 0
SectionTitle.Name = "SectionTitle"
SectionTitle.Size = UDim2.new(1, 0, 0, 18)
local SecLayout = Instance.new("UIListLayout", SectionTitle)
SecLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
SecLayout.Padding = UDim.new(0, 6)
SecLayout.SortOrder = Enum.SortOrder.LayoutOrder
local SecPad = Instance.new("UIPadding", SectionTitle)
SecPad.PaddingBottom = UDim.new(0, 5)
local SecLabel = Instance.new("TextLabel", SectionTitle)
SecLabel.BackgroundTransparency = 1
SecLabel.BorderSizePixel = 0
SecLabel.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
SecLabel.Name = "Title"
SecLabel.Size = UDim2.new(0.98081, 0, 0, 13)
SecLabel.Text = SecText
SecLabel.TextColor3 = Color3.fromRGB(175, 175, 175)
SecLabel.TextScaled = true
SecLabel.TextSize = 14
SecLabel.TextWrapped = true
SecLabel.TextXAlignment = Enum.TextXAlignment.Left
local SecConstraint = Instance.new("UITextSizeConstraint", SecLabel)
SecConstraint.MaxTextSize = 13
local SecObj = {}
function SecObj:Set(newTitle)
SecLabel.Text = newTitle
end
return SecObj
end
function TabObj:FoldableSection(secOptions)
secOptions = type(secOptions) == "string" and { title = secOptions } or (secOptions or {})
local SecText = GetOpt(secOptions, { "title", "Title", "Name" }, "Section")
local isOpen = GetOpt(secOptions, { "default", "Default" }, true)
local FoldableSectionTitle = Instance.new("Frame", TabPage)
FoldableSectionTitle.BackgroundTransparency = 1
FoldableSectionTitle.BorderSizePixel = 0
FoldableSectionTitle.Name = "FoldableSectionTitle"
FoldableSectionTitle.Size = UDim2.new(1, 0, 0, 18)
local FoldPad = Instance.new("UIPadding", FoldableSectionTitle)
FoldPad.PaddingBottom = UDim.new(0, 5)
local FoldLayout = Instance.new("UIListLayout", FoldableSectionTitle)
FoldLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
FoldLayout.Padding = UDim.new(0, 6)
FoldLayout.SortOrder = Enum.SortOrder.LayoutOrder
local FoldLabel = Instance.new("TextLabel", FoldableSectionTitle)
FoldLabel.BackgroundTransparency = 1
FoldLabel.BorderSizePixel = 0
FoldLabel.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
FoldLabel.Name = "Title"
FoldLabel.Size = UDim2.new(0.98081, 0, 0, 13)
FoldLabel.Text = SecText
FoldLabel.TextColor3 = Color3.fromRGB(175, 175, 175)
FoldLabel.TextScaled = true
FoldLabel.TextSize = 14
FoldLabel.TextWrapped = true
FoldLabel.TextXAlignment = Enum.TextXAlignment.Left
local FoldConstraint = Instance.new("UITextSizeConstraint", FoldLabel)
FoldConstraint.MaxTextSize = 13
local FoldBtn = Instance.new("TextButton", FoldLabel)
FoldBtn.BackgroundTransparency = 1
FoldBtn.BorderSizePixel = 0
FoldBtn.Size = UDim2.new(1, 0, 1, 0)
FoldBtn.TextTransparency = 1
local FoldArrow = Instance.new("ImageLabel", FoldLabel)
FoldArrow.AnchorPoint = Vector2.new(1, 0.5)
FoldArrow.BackgroundTransparency = 1
FoldArrow.BorderSizePixel = 0
FoldArrow.Image = "rbxassetid://11421095840"
FoldArrow.Position = UDim2.new(0.98413, 0, 0.5, 0)
FoldArrow.Rotation = isOpen and 0 or -90
FoldArrow.ScaleType = Enum.ScaleType.Fit
FoldArrow.Size = UDim2.new(0.03175, 0, 0.93333, 0)
local children = {}
FoldBtn.MouseButton1Click:Connect(function()
isOpen = not isOpen
TweenService:Create(FoldArrow, TweenInfo.new(0.25, Enum.EasingStyle.Quint), {
Rotation = isOpen and 0 or -90
}):Play()
for _, child in ipairs(children) do
if typeof(child) == "Instance" then
child.Visible = isOpen
end
end
end)
local FoldObj = {}
function FoldObj:Add(obj)
local inst = typeof(obj) == "Instance" and obj or (type(obj) == "table" and obj.Instance)
if inst then
table.insert(children, inst)
inst.Visible = isOpen
end
return obj
end
function FoldObj:Set(newTitle)
FoldLabel.Text = newTitle
end
return FoldObj
end
function TabObj:Label(lblOptions)
lblOptions = type(lblOptions) == "string" and { title = lblOptions } or (lblOptions or {})
local LblText = GetOpt(lblOptions, { "title", "Title", "Name" }, "Label")
local Label = Instance.new("Frame", TabPage)
Label.BackgroundColor3 = Theme.Element
Label.BorderSizePixel = 0
Label.Name = "Label"
Label.Size = UDim2.new(1, -10, 0, 35)
local Corner = Instance.new("UICorner", Label)
Corner.CornerRadius = UDim.new(0, 4)
local Stroke = Instance.new("UIStroke", Label)
Stroke.Color = Color3.fromRGB(40, 40, 40)
local LblTitle = Instance.new("TextLabel", Label)
LblTitle.AnchorPoint = Vector2.new(0.5, 0.5)
LblTitle.BackgroundTransparency = 1
LblTitle.BorderSizePixel = 0
LblTitle.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
LblTitle.Name = "Title"
LblTitle.Position = UDim2.new(0.51107, 0, 0.5, 0)
LblTitle.Size = UDim2.new(0.94896, 0, 0.4, 0)
LblTitle.Text = LblText
LblTitle.TextColor3 = Color3.fromRGB(240, 240, 240)
LblTitle.TextScaled = true
LblTitle.TextSize = 14
LblTitle.TextWrapped = true
LblTitle.TextXAlignment = Enum.TextXAlignment.Left
local LblConstraint = Instance.new("UITextSizeConstraint", LblTitle)
LblConstraint.MaxTextSize = 14
local Indicator = Instance.new("ImageLabel", Label)
Indicator.AnchorPoint = Vector2.new(1, 0.5)
Indicator.BackgroundTransparency = 1
Indicator.BorderSizePixel = 0
Indicator.Image = "rbxassetid://12974281519"
Indicator.ImageTransparency = 0.6
Indicator.Name = "ElementIndicator"
Indicator.Position = UDim2.new(0.9698, 0, 0.55714, 0)
Indicator.ScaleType = Enum.ScaleType.Fit
Indicator.Size = UDim2.new(0.04637, 0, 0.51429, 0)
local LblObj = { Instance = Label }
function LblObj:Set(newText)
LblTitle.Text = newText
end
return LblObj
end
function TabObj:Paragraph(paraOptions)
paraOptions = paraOptions or {}
local ParaTitleText = GetOpt(paraOptions, { "title", "Title", "Name" }, "Title")
local ParaContentText = GetOpt(paraOptions, { "description", "Description", "Content" }, "The Message Goes Here")
local Paragraph = Instance.new("Frame", TabPage)
Paragraph.BackgroundColor3 = Theme.Element
Paragraph.BorderSizePixel = 0
Paragraph.Name = "Paragraph"
Paragraph.Size = UDim2.new(1, -10, 0, 130)
local Corner = Instance.new("UICorner", Paragraph)
Corner.CornerRadius = UDim.new(0, 4)
local Stroke = Instance.new("UIStroke", Paragraph)
Stroke.Color = Color3.fromRGB(40, 40, 40)
local Content = Instance.new("TextLabel", Paragraph)
Content.AnchorPoint = Vector2.new(1, 0.5)
Content.BackgroundTransparency = 1
Content.BorderSizePixel = 0
Content.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
Content.Name = "Content"
Content.Position = UDim2.new(0.9768, 0, 0.62115, 0)
Content.Size = UDim2.new(0.942, 0, 0.73846, 0)
Content.Text = ParaContentText
Content.TextColor3 = Color3.fromRGB(180, 180, 180)
Content.TextScaled = true
Content.TextSize = 13
Content.TextWrapped = true
Content.TextXAlignment = Enum.TextXAlignment.Left
Content.TextYAlignment = Enum.TextYAlignment.Top
local ContentConstraint = Instance.new("UITextSizeConstraint", Content)
ContentConstraint.MaxTextSize = 13
local ParaTitle = Instance.new("TextLabel", Paragraph)
ParaTitle.AnchorPoint = Vector2.new(0.5, 0.5)
ParaTitle.BackgroundTransparency = 1
ParaTitle.BorderSizePixel = 0
ParaTitle.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
ParaTitle.Name = "Title"
ParaTitle.Position = UDim2.new(0.4015, 0, 0.13846, 0)
ParaTitle.Size = UDim2.new(0.73086, 0, 0.10769, 0)
ParaTitle.Text = ParaTitleText
ParaTitle.TextColor3 = Color3.fromRGB(240, 240, 240)
ParaTitle.TextScaled = true
ParaTitle.TextSize = 14
ParaTitle.TextWrapped = true
ParaTitle.TextXAlignment = Enum.TextXAlignment.Left
local TitleConstraint = Instance.new("UITextSizeConstraint", ParaTitle)
TitleConstraint.MaxTextSize = 14
local Indicator = Instance.new("ImageLabel", Paragraph)
Indicator.AnchorPoint = Vector2.new(1, 0.5)
Indicator.BackgroundTransparency = 1
Indicator.BorderSizePixel = 0
Indicator.Image = "rbxassetid://12974281519"
Indicator.ImageTransparency = 0.6
Indicator.Name = "ElementIndicator"
Indicator.Position = UDim2.new(0.9768, 0, 0.16154, 0)
Indicator.ScaleType = Enum.ScaleType.Fit
Indicator.Size = UDim2.new(0.05336, 0, 0.17692, 0)
local ParaObj = { Instance = Paragraph }
function ParaObj:Set(newOpts)
if type(newOpts) == "table" then
if newOpts.title or newOpts.Title then
ParaTitle.Text = newOpts.title or newOpts.Title
end
if newOpts.description or newOpts.Description or newOpts.Content then
Content.Text = newOpts.description or newOpts.Description or newOpts.Content
end
end
end
return ParaObj
end
function TabObj:Button(btnOptions)
btnOptions = btnOptions or {}
local BtnText = GetOpt(btnOptions, { "title", "Title", "Name" }, "Button")
local Callback = GetOpt(btnOptions, { "callback", "Callback" }, function() end)
local ButtonFrame = Instance.new("Frame", TabPage)
ButtonFrame.BackgroundColor3 = Theme.Element
ButtonFrame.BorderSizePixel = 0
ButtonFrame.Name = "Button"
ButtonFrame.Size = UDim2.new(1, -10, 0, 40)
local Corner = Instance.new("UICorner", ButtonFrame)
Corner.CornerRadius = UDim.new(0, 4)
local Stroke = Instance.new("UIStroke", ButtonFrame)
Stroke.Color = Theme.ElementStroke
local Interact = Instance.new("TextButton", ButtonFrame)
Interact.AnchorPoint = Vector2.new(0.5, 0.5)
Interact.BackgroundTransparency = 1
Interact.BorderSizePixel = 0
Interact.Name = "Interact"
Interact.Position = UDim2.new(0.5, 0, 0.5, 0)
Interact.Size = UDim2.new(1, 0, 1, 0)
Interact.TextTransparency = 1
Interact.ZIndex = 5
local BtnTitle = Instance.new("TextLabel", ButtonFrame)
BtnTitle.AnchorPoint = Vector2.new(0.5, 0.5)
BtnTitle.BackgroundTransparency = 1
BtnTitle.BorderSizePixel = 0
BtnTitle.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
BtnTitle.Name = "Title"
BtnTitle.Position = UDim2.new(0.4015, 0, 0.5, 0)
BtnTitle.Size = UDim2.new(0.73086, 0, 0.35, 0)
BtnTitle.Text = BtnText
BtnTitle.TextColor3 = Color3.fromRGB(240, 240, 240)
BtnTitle.TextScaled = true
BtnTitle.TextSize = 14
BtnTitle.TextWrapped = true
BtnTitle.TextXAlignment = Enum.TextXAlignment.Left
local BtnConstraint = Instance.new("UITextSizeConstraint", BtnTitle)
BtnConstraint.MaxTextSize = 14
local TI = TweenInfo.new(0.5, Enum.EasingStyle.Quint)
Interact.MouseButton1Click:Connect(function()
task.spawn(Callback)
end)
ButtonFrame.MouseEnter:Connect(function()
TweenService:Create(ButtonFrame, TI, { BackgroundColor3 = Theme.ElementHover, Size = UDim2.new(1.011, -10, 0, 40) }):Play()
end)
ButtonFrame.MouseLeave:Connect(function()
TweenService:Create(ButtonFrame, TI, { BackgroundColor3 = Theme.Element, Size = UDim2.new(1, -10, 0, 40) }):Play()
end)
local BtnObj = { Instance = ButtonFrame }
function BtnObj:Set(newTitle)
BtnTitle.Text = newTitle
end
return BtnObj
end
function TabObj:Toggle(togOptions)
togOptions = togOptions or {}
local TogText = GetOpt(togOptions, { "title", "Title", "Name" }, "Toggle")
local State = GetOpt(togOptions, { "default", "Default", "CurrentValue" }, false)
local Callback = GetOpt(togOptions, { "callback", "Callback" }, function() end)
local Toggle = Instance.new("Frame", TabPage)
Toggle.BackgroundColor3 = Theme.Element
Toggle.BorderSizePixel = 0
Toggle.Name = "Toggle"
Toggle.Size = UDim2.new(1, -10, 0, 40)
local Corner = Instance.new("UICorner", Toggle)
Corner.CornerRadius = UDim.new(0, 4)
local Stroke = Instance.new("UIStroke", Toggle)
Stroke.Color = Theme.ElementStroke
local Interact = Instance.new("TextButton", Toggle)
Interact.AnchorPoint = Vector2.new(0.5, 0.5)
Interact.BackgroundTransparency = 1
Interact.BorderSizePixel = 0
Interact.Name = "Interact"
Interact.Position = UDim2.new(0.4998, 0, 0.5, 0)
Interact.Size = UDim2.new(1.0004, 0, 1, 0)
Interact.TextTransparency = 1
Interact.ZIndex = 5
local Switch = Instance.new("Frame", Toggle)
Switch.AnchorPoint = Vector2.new(1, 0.5)
Switch.BackgroundColor3 = Theme.Secondary
Switch.BorderSizePixel = 0
Switch.Name = "Switch"
Switch.Position = UDim2.new(0.9768, 0, 0.5, 0)
Switch.Size = UDim2.new(0.09977, 0, 0.525, 0)
local SwitchCorner = Instance.new("UICorner", Switch)
SwitchCorner.CornerRadius = UDim.new(0, 15)
local SwitchStroke = Instance.new("UIStroke", Switch)
SwitchStroke.Color = Color3.fromRGB(65, 65, 65)
local Indicator = Instance.new("Frame", Switch)
Indicator.AnchorPoint = Vector2.new(0, 0.5)
Indicator.BackgroundColor3 = State and Theme.Accent or Color3.fromRGB(139, 139, 139)
Indicator.BorderSizePixel = 0
Indicator.Name = "Indicator"
Indicator.Position = State and UDim2.new(0.537, 0, 0.5, 0) or UDim2.new(0.06977, 0, 0.5, 0)
Indicator.Size = UDim2.new(0.39535, 0, 0.80952, 0)
local IndCorner = Instance.new("UICorner", Indicator)
IndCorner.CornerRadius = UDim.new(1, 0)
local TogTitle = Instance.new("TextLabel", Toggle)
TogTitle.AnchorPoint = Vector2.new(0.5, 0.5)
TogTitle.BackgroundTransparency = 1
TogTitle.BorderSizePixel = 0
TogTitle.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
TogTitle.Name = "Title"
TogTitle.Position = UDim2.new(0.4015, 0, 0.5, 0)
TogTitle.Size = UDim2.new(0.73086, 0, 0.35, 0)
TogTitle.Text = TogText
TogTitle.TextColor3 = Color3.fromRGB(240, 240, 240)
TogTitle.TextScaled = true
TogTitle.TextSize = 14
TogTitle.TextWrapped = true
TogTitle.TextXAlignment = Enum.TextXAlignment.Left
local TogConstraint = Instance.new("UITextSizeConstraint", TogTitle)
TogConstraint.MaxTextSize = 14
local TI = TweenInfo.new(0.5, Enum.EasingStyle.Quint)
local function SetToggle(newVal)
State = newVal
TweenService:Create(Indicator, TweenInfo.new(0.6, Enum.EasingStyle.Quint), {
BackgroundColor3 = State and Theme.Accent or Color3.fromRGB(139, 139, 139),
Position = State and UDim2.new(0.537, 0, 0.5, 0) or UDim2.new(0.07, 0, 0.5, 0)
}):Play()
task.spawn(Callback, State)
end
Interact.MouseButton1Click:Connect(function()
SetToggle(not State)
end)
Toggle.MouseEnter:Connect(function()
TweenService:Create(Toggle, TI, { BackgroundColor3 = Theme.ElementHover, Size = UDim2.new(1.011, -10, 0, 40) }):Play()
end)
Toggle.MouseLeave:Connect(function()
TweenService:Create(Toggle, TI, { BackgroundColor3 = Theme.Element, Size = UDim2.new(1, -10, 0, 40) }):Play()
end)
local TogObj = { Instance = Toggle }
function TogObj:Set(newVal)
SetToggle(newVal)
end
return TogObj
end
function TabObj:Radio(radOptions)
radOptions = radOptions or {}
local RadText = GetOpt(radOptions, { "title", "Title", "Name" }, "Toggle Radio")
local State = GetOpt(radOptions, { "default", "Default", "CurrentValue" }, false)
local Callback = GetOpt(radOptions, { "callback", "Callback" }, function() end)
local Toggle_Radio = Instance.new("Frame", TabPage)
Toggle_Radio.BackgroundColor3 = Theme.Element
Toggle_Radio.BorderSizePixel = 0
Toggle_Radio.Name = "Toggle_Radio"
Toggle_Radio.Size = UDim2.new(1, -10, 0, 40)
local Corner = Instance.new("UICorner", Toggle_Radio)
Corner.CornerRadius = UDim.new(0, 4)
local Stroke = Instance.new("UIStroke", Toggle_Radio)
Stroke.Color = Theme.ElementStroke
local Interact = Instance.new("TextButton", Toggle_Radio)
Interact.AnchorPoint = Vector2.new(0.5, 0.5)
Interact.BackgroundTransparency = 1
Interact.BorderSizePixel = 0
Interact.Name = "Interact"
Interact.Position = UDim2.new(0.50108, 0, 0.5, 0)
Interact.Size = UDim2.new(1, 0, 1, 0)
Interact.TextTransparency = 1
Interact.ZIndex = 5
local Switch = Instance.new("Frame", Toggle_Radio)
Switch.AnchorPoint = Vector2.new(1, 0.5)
Switch.BackgroundColor3 = Theme.Secondary
Switch.BorderSizePixel = 0
Switch.Name = "Switch"
Switch.Position = UDim2.new(0.9768, 0, 0.5, 0)
Switch.Size = UDim2.new(0.05336, 0, 0.575, 0)
local SwitchCorner = Instance.new("UICorner", Switch)
SwitchCorner.CornerRadius = UDim.new(0, 15)
local SwitchStroke = Instance.new("UIStroke", Switch)
SwitchStroke.Color = Color3.fromRGB(65, 65, 65)
local Indicator = Instance.new("Frame", Switch)
Indicator.AnchorPoint = Vector2.new(0.5, 0.5)
Indicator.BackgroundColor3 = State and Theme.Accent or Color3.fromRGB(139, 139, 139)
Indicator.BackgroundTransparency = State and 0 or 0.75
Indicator.BorderSizePixel = 0
Indicator.Name = "Indicator"
Indicator.Position = UDim2.new(0.5, 0, 0.5, 0)
Indicator.Size = UDim2.new(0.73913, 0, 0.73913, 0)
local IndCorner = Instance.new("UICorner", Indicator)
IndCorner.CornerRadius = UDim.new(1, 0)
local RadTitle = Instance.new("TextLabel", Toggle_Radio)
RadTitle.AnchorPoint = Vector2.new(0.5, 0.5)
RadTitle.BackgroundTransparency = 1
RadTitle.BorderSizePixel = 0
RadTitle.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
RadTitle.Name = "Title"
RadTitle.Position = UDim2.new(0.4015, 0, 0.5, 0)
RadTitle.Size = UDim2.new(0.73086, 0, 0.35, 0)
RadTitle.Text = RadText
RadTitle.TextColor3 = Color3.fromRGB(240, 240, 240)
RadTitle.TextScaled = true
RadTitle.TextSize = 14
RadTitle.TextWrapped = true
RadTitle.TextXAlignment = Enum.TextXAlignment.Left
local RadConstraint = Instance.new("UITextSizeConstraint", RadTitle)
RadConstraint.MaxTextSize = 14
local TI = TweenInfo.new(0.5, Enum.EasingStyle.Quint)
local function SetRadio(newVal)
State = newVal
TweenService:Create(Indicator, TweenInfo.new(0.4, Enum.EasingStyle.Quint), {
BackgroundColor3 = State and Theme.Accent or Color3.fromRGB(139, 139, 139),
BackgroundTransparency = State and 0 or 0.75
}):Play()
task.spawn(Callback, State)
end
Interact.MouseButton1Click:Connect(function()
SetRadio(not State)
end)
Toggle_Radio.MouseEnter:Connect(function()
TweenService:Create(Toggle_Radio, TI, { BackgroundColor3 = Theme.ElementHover, Size = UDim2.new(1.011, -10, 0, 40) }):Play()
end)
Toggle_Radio.MouseLeave:Connect(function()
TweenService:Create(Toggle_Radio, TI, { BackgroundColor3 = Theme.Element, Size = UDim2.new(1, -10, 0, 40) }):Play()
end)
local RadObj = { Instance = Toggle_Radio }
function RadObj:Set(newVal)
SetRadio(newVal)
end
return RadObj
end
function TabObj:Slider(sldOptions)
sldOptions = sldOptions or {}
local SldText = GetOpt(sldOptions, { "title", "Title", "Name" }, "Slider")
local Range = GetOpt(sldOptions, { "range", "Range" }, { 0, 100 })
local MinVal = Range[1] or 0
local MaxVal = Range[2] or 100
local Increment = GetOpt(sldOptions, { "increment", "Increment" }, 1)
local Suffix = GetOpt(sldOptions, { "suffix", "Suffix" }, "")
local CurrentValue = GetOpt(sldOptions, { "default", "Default", "CurrentValue" }, MinVal)
local Callback = GetOpt(sldOptions, { "callback", "Callback" }, function() end)
local Slider = Instance.new("Frame", TabPage)
Slider.BackgroundColor3 = Theme.Element
Slider.BorderSizePixel = 0
Slider.Name = "Slider"
Slider.Size = UDim2.new(1, -10, 0.06036, 35)
local Corner = Instance.new("UICorner", Slider)
Corner.CornerRadius = UDim.new(0, 4)
local Stroke = Instance.new("UIStroke", Slider)
Stroke.Color = Theme.ElementStroke
local SldMain = Instance.new("Frame", Slider)
SldMain.AnchorPoint = Vector2.new(0.5, 0.5)
SldMain.BackgroundColor3 = Theme.Accent
SldMain.BackgroundTransparency = 0.8
SldMain.BorderSizePixel = 0
SldMain.Name = "Main"
SldMain.Position = UDim2.new(0.72797, 0, 0.62813, 0)
SldMain.Size = UDim2.new(0.49652, 0, 0.25605, 0)
local MainCorner = Instance.new("UICorner", SldMain)
MainCorner.CornerRadius = UDim.new(0, 6)
local initPct = math.clamp((CurrentValue - MinVal) / math.max(MaxVal - MinVal, 0.001), 0, 1)
local Progress = Instance.new("Frame", SldMain)
Progress.BackgroundColor3 = Theme.Accent
Progress.BorderSizePixel = 0
Progress.Name = "Progress"
Progress.Size = UDim2.new(initPct, 0, 1, 0)
local ProgCorner = Instance.new("UICorner", Progress)
ProgCorner.CornerRadius = UDim.new(0, 6)
local Information = Instance.new("TextLabel", SldMain)
Information.AnchorPoint = Vector2.new(0.5, 0.5)
Information.BackgroundTransparency = 1
Information.BorderSizePixel = 0
Information.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
Information.Name = "Information"
Information.Position = UDim2.new(0.60313, 0, -0.78571, 0)
Information.Size = UDim2.new(0.78505, 0, 1.07143, 0)
Information.Text = tostring(CurrentValue) .. Suffix
Information.TextColor3 = Color3.fromRGB(240, 240, 240)
Information.TextScaled = true
Information.TextSize = 14
Information.TextTransparency = 0.4
Information.TextWrapped = true
Information.TextXAlignment = Enum.TextXAlignment.Right
Information.ZIndex = 5
local InfoConstraint = Instance.new("UITextSizeConstraint", Information)
InfoConstraint.MaxTextSize = 15
local Interact = Instance.new("TextButton", SldMain)
Interact.BackgroundTransparency = 1
Interact.BorderSizePixel = 0
Interact.Name = "Interact"
Interact.Position = UDim2.new(0, 0, -0.5, 0)
Interact.Size = UDim2.new(1, 0, 2, 0)
Interact.TextTransparency = 1
Interact.ZIndex = 10
local SldTitle = Instance.new("TextLabel", Slider)
SldTitle.AnchorPoint = Vector2.new(0.5, 0.5)
SldTitle.BackgroundTransparency = 1
SldTitle.BorderSizePixel = 0
SldTitle.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
SldTitle.Name = "Title"
SldTitle.Position = UDim2.new(0.4015, 0, 0.5, 0)
SldTitle.Size = UDim2.new(0.73086, 0, 0.25605, 0)
SldTitle.Text = SldText
SldTitle.TextColor3 = Color3.fromRGB(240, 240, 240)
SldTitle.TextSize = 14
SldTitle.TextWrapped = true
SldTitle.TextXAlignment = Enum.TextXAlignment.Left
local SldConstraint = Instance.new("UITextSizeConstraint", SldTitle)
SldConstraint.MaxTextSize = 14
local sliding = false
local function SetSliderValue(val)
local snapped = math.floor((val / Increment) + 0.5) * Increment
CurrentValue = math.clamp(snapped, MinVal, MaxVal)
if Increment >= 1 then
CurrentValue = math.floor(CurrentValue + 0.5)
else
CurrentValue = tonumber(string.format("%.2f", CurrentValue))
end
local pct = math.clamp((CurrentValue - MinVal) / math.max(MaxVal - MinVal, 0.001), 0, 1)
Progress.Size = UDim2.new(pct, 0, 1, 0)
Information.Text = tostring(CurrentValue) .. Suffix
task.spawn(Callback, CurrentValue)
end
local function UpdateSlide(input)
local relX = math.clamp((input.Position.X - SldMain.AbsolutePosition.X) / SldMain.AbsoluteSize.X, 0, 1)
SetSliderValue(MinVal + (MaxVal - MinVal) * relX)
end
Interact.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
sliding = true
UpdateSlide(input)
end
end)
UserInputService.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
sliding = false
end
end)
UserInputService.InputChanged:Connect(function(input)
if sliding and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
UpdateSlide(input)
end
end)
local SldObj = { Instance = Slider }
function SldObj:Set(newVal)
SetSliderValue(newVal)
end
return SldObj
end
function TabObj:Input(inpOptions)
inpOptions = inpOptions or {}
local InpText = GetOpt(inpOptions, { "title", "Title", "Name" }, "Input")
local Placeholder = GetOpt(inpOptions, { "placeholder", "Placeholder", "PlaceholderText" }, "Input")
local Callback = GetOpt(inpOptions, { "callback", "Callback" }, function() end)
local Input = Instance.new("Frame", TabPage)
Input.BackgroundColor3 = Theme.Element
Input.BorderSizePixel = 0
Input.Name = "Input"
Input.Size = UDim2.new(1, -10, 0, 40)
local Corner = Instance.new("UICorner", Input)
Corner.CornerRadius = UDim.new(0, 4)
local Stroke = Instance.new("UIStroke", Input)
Stroke.Color = Theme.ElementStroke
local InputFrame = Instance.new("Frame", Input)
InputFrame.AnchorPoint = Vector2.new(1, 0.5)
InputFrame.BackgroundColor3 = Theme.Secondary
InputFrame.BorderSizePixel = 0
InputFrame.Name = "InputFrame"
InputFrame.Position = UDim2.new(0.97448, 0, 0.5, 0)
InputFrame.Size = UDim2.new(0.21578, 0, 0.65, 0)
local FrameStroke = Instance.new("UIStroke", InputFrame)
FrameStroke.Color = Color3.fromRGB(65, 65, 65)
local FrameCorner = Instance.new("UICorner", InputFrame)
FrameCorner.CornerRadius = UDim.new(0, 5)
local InputBox = Instance.new("TextBox", InputFrame)
InputBox.AnchorPoint = Vector2.new(0.5, 0.5)
InputBox.BackgroundTransparency = 1
InputBox.BorderSizePixel = 0
InputBox.ClearTextOnFocus = false
InputBox.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
InputBox.Name = "InputBox"
InputBox.PlaceholderColor3 = Color3.fromRGB(178, 178, 178)
InputBox.PlaceholderText = Placeholder
InputBox.Position = UDim2.new(0.5, 0, 0.5, 0)
InputBox.Size = UDim2.new(0.83871, 0, 0.53846, 0)
InputBox.Text = ""
InputBox.TextColor3 = Color3.fromRGB(240, 240, 240)
InputBox.TextScaled = true
InputBox.TextSize = 14
InputBox.TextWrapped = true
local BoxConstraint = Instance.new("UITextSizeConstraint", InputBox)
BoxConstraint.MaxTextSize = 14
local InpTitle = Instance.new("TextLabel", Input)
InpTitle.AnchorPoint = Vector2.new(0.5, 0.5)
InpTitle.BackgroundTransparency = 1
InpTitle.BorderSizePixel = 0
InpTitle.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
InpTitle.Name = "Title"
InpTitle.Position = UDim2.new(0.4015, 0, 0.5, 0)
InpTitle.Size = UDim2.new(0.73086, 0, 0.35, 0)
InpTitle.Text = InpText
InpTitle.TextColor3 = Color3.fromRGB(240, 240, 240)
InpTitle.TextScaled = true
InpTitle.TextSize = 14
InpTitle.TextWrapped = true
InpTitle.TextXAlignment = Enum.TextXAlignment.Left
local TitleConstraint = Instance.new("UITextSizeConstraint", InpTitle)
TitleConstraint.MaxTextSize = 14
InputBox.FocusLost:Connect(function()
task.spawn(Callback, InputBox.Text)
end)
local InpObj = { Instance = Input }
function InpObj:Set(newText)
InputBox.Text = tostring(newText)
end
return InpObj
end
function TabObj:Keybind(keyOptions)
keyOptions = keyOptions or {}
local KeyText = GetOpt(keyOptions, { "title", "Title", "Name" }, "Keybind")
local CurrentKey = GetOpt(keyOptions, { "default", "Default", "CurrentKeybind" }, Enum.KeyCode.E)
local Callback = GetOpt(keyOptions, { "callback", "Callback" }, function() end)
if type(CurrentKey) == "string" then
CurrentKey = Enum.KeyCode[CurrentKey] or Enum.KeyCode.E
end
local Keybind = Instance.new("Frame", TabPage)
Keybind.BackgroundColor3 = Theme.Element
Keybind.BorderSizePixel = 0
Keybind.Name = "Keybind"
Keybind.Size = UDim2.new(1, -10, 0, 40)
local Corner = Instance.new("UICorner", Keybind)
Corner.CornerRadius = UDim.new(0, 4)
local Stroke = Instance.new("UIStroke", Keybind)
Stroke.Color = Theme.ElementStroke
local KeybindFrame = Instance.new("Frame", Keybind)
KeybindFrame.AnchorPoint = Vector2.new(1, 0.5)
KeybindFrame.BackgroundColor3 = Theme.Secondary
KeybindFrame.BorderSizePixel = 0
KeybindFrame.Name = "KeybindFrame"
KeybindFrame.Position = UDim2.new(0.97448, 0, 0.5, 0)
KeybindFrame.Size = UDim2.new(0.07889, 0, 0.65, 0)
local FrameStroke = Instance.new("UIStroke", KeybindFrame)
FrameStroke.Color = Color3.fromRGB(65, 65, 65)
local FrameCorner = Instance.new("UICorner", KeybindFrame)
FrameCorner.CornerRadius = UDim.new(0, 5)
local KeybindBox = Instance.new("TextButton", KeybindFrame)
KeybindBox.AnchorPoint = Vector2.new(0.5, 0.5)
KeybindBox.AutomaticSize = Enum.AutomaticSize.XY
KeybindBox.BackgroundTransparency = 1
KeybindBox.BorderSizePixel = 0
KeybindBox.Name = "KeybindBox"
KeybindBox.Position = UDim2.new(0.5, 0, 0.5, 0)
KeybindBox.Size = UDim2.new(0.55882, 0, 0.53846, 0)
KeybindBox.Text = CurrentKey.Name
KeybindBox.TextColor3 = Color3.fromRGB(240, 240, 240)
KeybindBox.TextScaled = true
KeybindBox.TextSize = 14
KeybindBox.TextWrapped = true
local BoxConstraint = Instance.new("UITextSizeConstraint", KeybindBox)
BoxConstraint.MaxTextSize = 14
local KeyTitle = Instance.new("TextLabel", Keybind)
KeyTitle.AnchorPoint = Vector2.new(0.5, 0.5)
KeyTitle.BackgroundTransparency = 1
KeyTitle.BorderSizePixel = 0
KeyTitle.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
KeyTitle.Name = "Title"
KeyTitle.Position = UDim2.new(0.4015, 0, 0.5, 0)
KeyTitle.Size = UDim2.new(0.73086, 0, 0.35, 0)
KeyTitle.Text = KeyText
KeyTitle.TextColor3 = Color3.fromRGB(240, 240, 240)
KeyTitle.TextScaled = true
KeyTitle.TextSize = 14
KeyTitle.TextWrapped = true
KeyTitle.TextXAlignment = Enum.TextXAlignment.Left
local TitleConstraint = Instance.new("UITextSizeConstraint", KeyTitle)
TitleConstraint.MaxTextSize = 14
local binding = false
KeybindBox.MouseButton1Click:Connect(function()
binding = true
KeybindBox.Text = "..."
end)
UserInputService.InputBegan:Connect(function(input, gameProcessed)
if binding and input.UserInputType == Enum.UserInputType.Keyboard then
binding = false
CurrentKey = input.KeyCode
KeybindBox.Text = CurrentKey.Name
elseif not gameProcessed and not binding and input.KeyCode == CurrentKey then
task.spawn(Callback, CurrentKey)
end
end)
local KeyObj = { Instance = Keybind }
function KeyObj:Set(newKey)
if type(newKey) == "string" then
newKey = Enum.KeyCode[newKey] or CurrentKey
end
CurrentKey = newKey
KeybindBox.Text = CurrentKey.Name
end
return KeyObj
end
function TabObj:Dropdown(dropOptions)
dropOptions = dropOptions or {}
local DropText = GetOpt(dropOptions, { "title", "Title", "Name" }, "Dropdown")
local Items = GetOpt(dropOptions, { "options", "Options", "items", "Items" }, {})
local CurrentOption = GetOpt(dropOptions, { "default", "Default", "CurrentOption" }, Items[1] or "Option #1")
local Callback = GetOpt(dropOptions, { "callback", "Callback" }, function() end)
local Dropdown = Instance.new("Frame", TabPage)
Dropdown.BackgroundColor3 = Theme.Element
Dropdown.BorderSizePixel = 0
Dropdown.ClipsDescendants = true
Dropdown.Name = "Dropdown"
Dropdown.Size = UDim2.new(1, -10, 0, 44)
local Corner = Instance.new("UICorner", Dropdown)
Corner.CornerRadius = UDim.new(0, 4)
local Stroke = Instance.new("UIStroke", Dropdown)
Stroke.Color = Theme.ElementStroke
local DropTitle = Instance.new("TextLabel", Dropdown)
DropTitle.AnchorPoint = Vector2.new(0, 0.5)
DropTitle.BackgroundTransparency = 1
DropTitle.BorderSizePixel = 0
DropTitle.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
DropTitle.Name = "Title"
DropTitle.Position = UDim2.new(0, 14, 0, 22)
DropTitle.Size = UDim2.new(0, 234, 0, 14)
DropTitle.Text = DropText
DropTitle.TextColor3 = Color3.fromRGB(240, 240, 240)
DropTitle.TextScaled = true
DropTitle.TextSize = 14
DropTitle.TextWrapped = true
DropTitle.TextXAlignment = Enum.TextXAlignment.Left
DropTitle.ZIndex = 3
local TitleConstraint = Instance.new("UITextSizeConstraint", DropTitle)
TitleConstraint.MaxTextSize = 14
local Selected = Instance.new("TextLabel", Dropdown)
Selected.AnchorPoint = Vector2.new(1, 0.5)
Selected.BackgroundTransparency = 1
Selected.BorderSizePixel = 0
Selected.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
Selected.Name = "Selected"
Selected.Position = UDim2.new(1, -42, 0, 22)
Selected.Size = UDim2.new(0, 167, 0, 14)
Selected.Text = tostring(CurrentOption)
Selected.TextColor3 = Color3.fromRGB(150, 150, 150)
Selected.TextScaled = true
Selected.TextSize = 14
Selected.TextWrapped = true
Selected.TextXAlignment = Enum.TextXAlignment.Right
local SelConstraint = Instance.new("UITextSizeConstraint", Selected)
SelConstraint.MaxTextSize = 14
local ToggleArrow = Instance.new("ImageButton", Dropdown)
ToggleArrow.AnchorPoint = Vector2.new(1, 0.5)
ToggleArrow.BackgroundTransparency = 1
ToggleArrow.BorderSizePixel = 0
ToggleArrow.Image = "rbxassetid://3926305904"
ToggleArrow.ImageColor3 = Color3.fromRGB(150, 150, 150)
ToggleArrow.ImageRectOffset = Vector2.new(564, 284)
ToggleArrow.ImageRectSize = Vector2.new(36, 36)
ToggleArrow.Name = "Toggle"
ToggleArrow.Position = UDim2.new(1, -8, 0, 22)
ToggleArrow.Size = UDim2.new(0, 31, 0, 28)
local HeaderInteract = Instance.new("TextButton", Dropdown)
HeaderInteract.AnchorPoint = Vector2.new(0.5, 0)
HeaderInteract.BackgroundTransparency = 1
HeaderInteract.BorderSizePixel = 0
HeaderInteract.Name = "Interact"
HeaderInteract.Position = UDim2.new(0.5, 0, 0, 0)
HeaderInteract.Size = UDim2.new(1, 0, 0, 44)
HeaderInteract.TextTransparency = 1
HeaderInteract.ZIndex = 5
local List = Instance.new("ScrollingFrame", Dropdown)
List.Active = true
List.AutomaticCanvasSize = Enum.AutomaticSize.Y
List.BackgroundTransparency = 1
List.BorderSizePixel = 0
List.CanvasSize = UDim2.new(0, 0, 0, 0)
List.Name = "List"
List.Position = UDim2.new(0, 0, 0.21111, 0)
List.ScrollBarImageColor3 = Color3.fromRGB(240, 240, 240)
List.ScrollBarImageTransparency = 0.7
List.ScrollBarThickness = 3
List.Size = UDim2.new(1, 0, 0.7, 0)
local ListLayout = Instance.new("UIListLayout", List)
ListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
ListLayout.Padding = UDim.new(0, 5)
ListLayout.SortOrder = Enum.SortOrder.LayoutOrder
local opened = false
local function SetOpen(state)
opened = state
TweenService:Create(Dropdown, TweenInfo.new(0.3, Enum.EasingStyle.Quint), {
Size = UDim2.new(1, -10, 0, opened and 180 or 44)
}):Play()
TweenService:Create(ToggleArrow, TweenInfo.new(0.3, Enum.EasingStyle.Quint), {
Rotation = opened and 180 or 0
}):Play()
end
local function BuildItems(optionList)
for _, child in ipairs(List:GetChildren()) do
if child:IsA("Frame") and child.Name == "Option" then
child:Destroy()
end
end
for _, opt in ipairs(optionList) do
local Template = Instance.new("Frame", List)
Template.BackgroundColor3 = Theme.Secondary
Template.BorderSizePixel = 0
Template.Name = "Option"
Template.Size = UDim2.new(0.90772, 0, 0, 38)
local TempCorner = Instance.new("UICorner", Template)
TempCorner.CornerRadius = UDim.new(0, 5)
local TempStroke = Instance.new("UIStroke", Template)
TempStroke.Color = Theme.ElementStroke
local TempTitle = Instance.new("TextLabel", Template)
TempTitle.AnchorPoint = Vector2.new(0.5, 0.5)
TempTitle.BackgroundTransparency = 1
TempTitle.BorderSizePixel = 0
TempTitle.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
TempTitle.Name = "Title"
TempTitle.Position = UDim2.new(0.4419, 0, 0.47368, 0)
TempTitle.Size = UDim2.new(0.80771, 0, 0.36842, 0)
TempTitle.Text = tostring(opt)
TempTitle.TextColor3 = Color3.fromRGB(240, 240, 240)
TempTitle.TextScaled = true
TempTitle.TextSize = 14
TempTitle.TextWrapped = true
TempTitle.TextXAlignment = Enum.TextXAlignment.Left
local TempConstraint = Instance.new("UITextSizeConstraint", TempTitle)
TempConstraint.MaxTextSize = 14
local TempInteract = Instance.new("TextButton", Template)
TempInteract.BackgroundTransparency = 1
TempInteract.BorderSizePixel = 0
TempInteract.Name = "Interact"
TempInteract.Size = UDim2.new(1, 0, 1, 0)
TempInteract.TextTransparency = 1
TempInteract.ZIndex = 6
TempInteract.MouseButton1Click:Connect(function()
CurrentOption = opt
Selected.Text = tostring(opt)
SetOpen(false)
task.spawn(Callback, opt)
end)
end
end
BuildItems(Items)
HeaderInteract.MouseButton1Click:Connect(function()
SetOpen(not opened)
end)
local DropObj = { Instance = Dropdown }
function DropObj:Set(val)
CurrentOption = val
Selected.Text = tostring(val)
task.spawn(Callback, val)
end
function DropObj:Refresh(newItems)
Items = newItems
BuildItems(Items)
end
return DropObj
end
function TabObj:ColorPicker(cpOptions)
cpOptions = cpOptions or {}
local CpText = GetOpt(cpOptions, { "title", "Title", "Name" }, "Color Picker")
local CurrentColor = GetOpt(cpOptions, { "default", "Default", "Color" }, Color3.fromRGB(98, 255, 0))
local Callback = GetOpt(cpOptions, { "callback", "Callback" }, function() end)
local h, s, v = CurrentColor:ToHSV()
local rainbowActive = false
local ColorPicker = Instance.new("Frame", TabPage)
ColorPicker.BackgroundColor3 = Theme.Element
ColorPicker.BorderSizePixel = 0
ColorPicker.Name = "ColorPicker"
ColorPicker.Size = UDim2.new(1, -10, 0, 120)
local Corner = Instance.new("UICorner", ColorPicker)
Corner.CornerRadius = UDim.new(0, 4)
local Stroke = Instance.new("UIStroke", ColorPicker)
Stroke.Color = Theme.ElementStroke
local CpTitle = Instance.new("TextLabel", ColorPicker)
CpTitle.AnchorPoint = Vector2.new(0.5, 0.5)
CpTitle.BackgroundTransparency = 1
CpTitle.BorderSizePixel = 0
CpTitle.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
CpTitle.Name = "Title"
CpTitle.Position = UDim2.new(0.31323, 0, 0.18333, 0)
CpTitle.Size = UDim2.new(0.54988, 0, 0.11667, 0)
CpTitle.Text = CpText
CpTitle.TextColor3 = Color3.fromRGB(240, 240, 240)
CpTitle.TextScaled = true
CpTitle.TextSize = 14
CpTitle.TextWrapped = true
CpTitle.TextXAlignment = Enum.TextXAlignment.Left
CpTitle.ZIndex = 3
local TitleConstraint = Instance.new("UITextSizeConstraint", CpTitle)
TitleConstraint.MaxTextSize = 14
local RGBHolder = Instance.new("Frame", ColorPicker)
RGBHolder.BackgroundTransparency = 1
RGBHolder.Name = "RGB"
RGBHolder.Position = UDim2.new(0.03944, 0, 0.33333, 0)
RGBHolder.Size = UDim2.new(0.53828, 0, 0.24167, 0)
local RGBLayout = Instance.new("UIListLayout", RGBHolder)
RGBLayout.FillDirection = Enum.FillDirection.Horizontal
RGBLayout.Padding = UDim.new(0, 5)
RGBLayout.SortOrder = Enum.SortOrder.LayoutOrder
local function CreateRGBBox(placeholderText, order)
local Frame = Instance.new("Frame", RGBHolder)
Frame.AnchorPoint = Vector2.new(1, 0.5)
Frame.BackgroundColor3 = Theme.Secondary
Frame.BorderSizePixel = 0
Frame.LayoutOrder = order
Frame.Name = placeholderText .. "Input"
Frame.Size = UDim2.new(0.23276, 0, 0.93103, 0)
Frame.ZIndex = 10
local BoxCorner = Instance.new("UICorner", Frame)
BoxCorner.CornerRadius = UDim.new(0, 5)
local BoxStroke = Instance.new("UIStroke", Frame)
BoxStroke.Color = Theme.Stroke
local Box = Instance.new("TextBox", Frame)
Box.AnchorPoint = Vector2.new(0.5, 0.5)
Box.BackgroundTransparency = 1
Box.BorderSizePixel = 0
Box.ClearTextOnFocus = false
Box.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
Box.Name = "InputBox"
Box.PlaceholderColor3 = Color3.fromRGB(178, 178, 178)
Box.PlaceholderText = placeholderText
Box.Position = UDim2.new(0.5, 0, 0.5, 0)
Box.Size = UDim2.new(0.59622, 0, 0.51852, 0)
Box.Text = ""
Box.TextColor3 = Color3.fromRGB(200, 200, 200)
Box.TextScaled = true
Box.TextSize = 12
Box.TextWrapped = true
Box.TextXAlignment = Enum.TextXAlignment.Left
Box.ZIndex = 11
local Constraint = Instance.new("UITextSizeConstraint", Box)
Constraint.MaxTextSize = 12
return Box
end
local RBox = CreateRGBBox("R", 0)
local GBox = CreateRGBBox("G", 1)
local BBox = CreateRGBBox("B", 2)
local ColorWheel = Instance.new("ImageButton", ColorPicker)
ColorWheel.Active = false
ColorWheel.AnchorPoint = Vector2.new(1, 0.5)
ColorWheel.BackgroundColor3 = Color3.fromHSV(h, s, 1)
ColorWheel.BackgroundTransparency = 1
ColorWheel.BorderSizePixel = 0
ColorWheel.Image = "roblox.com"
ColorWheel.Name = "Color"
ColorWheel.Position = UDim2.new(0.92343, 0, 0.49583, 0)
ColorWheel.Selectable = false
ColorWheel.Size = UDim2.new(0.34732, 0, 0.85833, 0)
local WheelCorner = Instance.new("UICorner", ColorWheel)
WheelCorner.CornerRadius = UDim.new(0, 6)
local WheelStroke = Instance.new("UIStroke", ColorWheel)
WheelStroke.Color = Theme.ElementStroke
local WheelPoint = Instance.new("ImageButton", ColorWheel)
WheelPoint.AnchorPoint = Vector2.new(0.5, 0.5)
WheelPoint.BackgroundTransparency = 1
WheelPoint.Image = "rbxassetid://3926309567"
WheelPoint.ImageColor3 = Color3.fromRGB(0, 0, 0)
WheelPoint.ImageRectOffset = Vector2.new(628, 420)
WheelPoint.ImageRectSize = Vector2.new(48, 48)
WheelPoint.Name = "SliderPoint"
WheelPoint.Position = UDim2.new(1 - h, 0, 1 - s, 0)
WheelPoint.Size = UDim2.new(0.06711, 0, 0.09709, 0)
local WheelTint = Instance.new("TextLabel", ColorWheel)
WheelTint.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
WheelTint.BackgroundTransparency = 0.8
WheelTint.Name = "TintAdder"
WheelTint.Size = UDim2.new(1, 0, 1, 0)
WheelTint.Text = ""
local WheelTintCorner = Instance.new("UICorner", WheelTint)
WheelTintCorner.CornerRadius = UDim.new(0, 6)
local Darkness = Instance.new("ImageButton", ColorPicker)
Darkness.AnchorPoint = Vector2.new(1, 1)
Darkness.BackgroundColor3 = Color3.fromHSV(h, s, 1)
Darkness.BackgroundTransparency = 1
Darkness.BorderSizePixel = 0
Darkness.ClipsDescendants = true
Darkness.Image = "roblox.com"
Darkness.Name = "Darkness"
Darkness.Position = UDim2.new(0.9768, 0, 0.925, 0)
Darkness.Size = UDim2.new(0.0303, 0, 0.85833, 0)
local DarkCorner = Instance.new("UICorner", Darkness)
DarkCorner.CornerRadius = UDim.new(0, 6)
local DarkStroke = Instance.new("UIStroke", Darkness)
DarkStroke.Color = Theme.ElementStroke
local DarkPoint = Instance.new("ImageButton", Darkness)
DarkPoint.AnchorPoint = Vector2.new(0.5, 0.5)
DarkPoint.BackgroundTransparency = 1
DarkPoint.Image = "rbxassetid://3926309567"
DarkPoint.ImageColor3 = Color3.fromRGB(0, 0, 0)
DarkPoint.ImageRectOffset = Vector2.new(628, 420)
DarkPoint.ImageRectSize = Vector2.new(48, 48)
DarkPoint.Name = "SliderPoint"
DarkPoint.Position = UDim2.new(0.5, 0, 1 - v, 0)
DarkPoint.Size = UDim2.new(0.76923, 0, 0.09709, 0)
local DarkTint = Instance.new("TextLabel", Darkness)
DarkTint.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
DarkTint.BackgroundTransparency = 0.8
DarkTint.Name = "TintAdder"
DarkTint.Size = UDim2.new(1, 0, 1, 0)
DarkTint.Text = ""
local DarkTintCorner = Instance.new("UICorner", DarkTint)
DarkTintCorner.CornerRadius = UDim.new(0, 6)
local RainbowLabel = Instance.new("TextLabel", ColorPicker)
RainbowLabel.AnchorPoint = Vector2.new(0.5, 0.5)
RainbowLabel.BackgroundTransparency = 1
RainbowLabel.BorderSizePixel = 0
RainbowLabel.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
RainbowLabel.Name = "Rainbow"
RainbowLabel.Position = UDim2.new(0.32715, 0, 0.75, 0)
RainbowLabel.Size = UDim2.new(0.40371, 0, 0.11667, 0)
RainbowLabel.Text = "Rainbow"
RainbowLabel.TextColor3 = Color3.fromRGB(240, 240, 240)
RainbowLabel.TextScaled = true
RainbowLabel.TextSize = 14
RainbowLabel.TextWrapped = true
RainbowLabel.TextXAlignment = Enum.TextXAlignment.Left
RainbowLabel.ZIndex = 3
local RainbowConstraint = Instance.new("UITextSizeConstraint", RainbowLabel)
RainbowConstraint.MaxTextSize = 14
local Switch = Instance.new("Frame", ColorPicker)
Switch.AnchorPoint = Vector2.new(1, 0.5)
Switch.BackgroundColor3 = Theme.Secondary
Switch.BorderSizePixel = 0
Switch.Name = "Switch"
Switch.Position = UDim2.new(0.08817, 0, 0.75, 0)
Switch.Size = UDim2.new(0.05336, 0, 0.19167, 0)
local SwitchCorner = Instance.new("UICorner", Switch)
SwitchCorner.CornerRadius = UDim.new(0, 15)
local SwitchStroke = Instance.new("UIStroke", Switch)
SwitchStroke.Color = Color3.fromRGB(65, 65, 65)
local Indicator = Instance.new("Frame", Switch)
Indicator.AnchorPoint = Vector2.new(0.5, 0.5)
Indicator.BackgroundColor3 = Color3.fromRGB(139, 139, 139)
Indicator.BackgroundTransparency = 1
Indicator.BorderSizePixel = 0
Indicator.Name = "Indicator"
Indicator.Position = UDim2.new(0.5, 0, 0.5, 0)
Indicator.Size = UDim2.new(0.73913, 0, 0.73913, 0)
local IndCorner = Instance.new("UICorner", Indicator)
IndCorner.CornerRadius = UDim.new(1, 0)
local RainbowBtn = Instance.new("TextButton", Switch)
RainbowBtn.BackgroundTransparency = 1
RainbowBtn.BorderSizePixel = 0
RainbowBtn.Size = UDim2.new(1, 0, 1, 0)
RainbowBtn.TextTransparency = 1
local function SyncVisuals(fireCallback)
CurrentColor = Color3.fromHSV(h, s, v)
Darkness.ImageColor3 = Color3.fromHSV(h, s, 1)
WheelPoint.Position = UDim2.new(1 - h, 0, 1 - s, 0)
DarkPoint.Position = UDim2.new(0.5, 0, 1 - v, 0)
RBox.Text = tostring(math.floor(CurrentColor.R * 255 + 0.5))
GBox.Text = tostring(math.floor(CurrentColor.G * 255 + 0.5))
BBox.Text = tostring(math.floor(CurrentColor.B * 255 + 0.5))
if fireCallback then
task.spawn(Callback, CurrentColor)
end
end
SyncVisuals(false)
local draggingWheel = false
local draggingDark = false
local function UpdateWheel(input)
local relX = math.clamp((input.Position.X - ColorWheel.AbsolutePosition.X) / ColorWheel.AbsoluteSize.X, 0, 1)
local relY = math.clamp((input.Position.Y - ColorWheel.AbsolutePosition.Y) / ColorWheel.AbsoluteSize.Y, 0, 1)
h = 1 - relX
s = 1 - relY
SyncVisuals(true)
end
local function UpdateDark(input)
local relY = math.clamp((input.Position.Y - Darkness.AbsolutePosition.Y) / Darkness.AbsoluteSize.Y, 0, 1)
v = 1 - relY
SyncVisuals(true)
end
ColorWheel.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
draggingWheel = true
UpdateWheel(input)
end
end)
Darkness.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
draggingDark = true
UpdateDark(input)
end
end)
UserInputService.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
draggingWheel = false
draggingDark = false
end
end)
UserInputService.InputChanged:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
if draggingWheel then UpdateWheel(input) end
if draggingDark then UpdateDark(input) end
end
end)
local function OnRGBChanged()
local r = math.clamp(tonumber(RBox.Text) or 0, 0, 255)
local g = math.clamp(tonumber(GBox.Text) or 0, 0, 255)
local b = math.clamp(tonumber(BBox.Text) or 0, 0, 255)
h, s, v = Color3.fromRGB(r, g, b):ToHSV()
SyncVisuals(true)
end
RBox.FocusLost:Connect(OnRGBChanged)
GBox.FocusLost:Connect(OnRGBChanged)
BBox.FocusLost:Connect(OnRGBChanged)
RainbowBtn.MouseButton1Click:Connect(function()
rainbowActive = not rainbowActive
TweenService:Create(Indicator, TweenInfo.new(0.3, Enum.EasingStyle.Quint), {
BackgroundColor3 = rainbowActive and Theme.Accent or Color3.fromRGB(139, 139, 139),
BackgroundTransparency = rainbowActive and 0 or 1
}):Play()
end)
local rainbowConn = RunService.Heartbeat:Connect(function(dt)
if rainbowActive and ColorPicker.Parent then
h = (h + dt * 0.25) % 1
SyncVisuals(true)
end
end)
ColorPicker.Destroying:Connect(function()
rainbowConn:Disconnect()
end)
local CpObj = { Instance = ColorPicker }
function CpObj:Set(newColor)
h, s, v = newColor:ToHSV()
SyncVisuals(true)
end
return CpObj
end
return TabObj
end
function WindowObj:Notify(notifyOptions)
notifyOptions = notifyOptions or {}
local TitleStr = GetOpt(notifyOptions, { "title", "Title" }, "Notification")
local DescStr = GetOpt(notifyOptions, { "description", "Description", "Content" }, "")
local Duration = GetOpt(notifyOptions, { "duration", "Duration" }, 5)
local Actions = GetOpt(notifyOptions, { "actions", "Actions" }, {})
NotifTitle.Text = TitleStr
NotifDesc.Text = DescStr
NotifDuration.Text = tostring(Duration)
for _, child in ipairs(NotifActions:GetChildren()) do
if child:IsA("TextButton") then
child:Destroy()
end
end
for _, act in ipairs(Actions) do
local Btn = Instance.new("TextButton", NotifActions)
Btn.AutoButtonColor = false
Btn.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
Btn.BackgroundTransparency = 0.2
Btn.BorderSizePixel = 0
Btn.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
Btn.Name = act.title or act.Name or "Action"
Btn.RichText = true
Btn.Size = UDim2.new(0, 80, 1, 0)
Btn.Text = act.title or act.Name or "Action"
Btn.TextColor3 = Color3.fromRGB(0, 0, 0)
Btn.TextSize = 14
Btn.TextWrapped = true
Btn.ZIndex = 106
local BtnCorner = Instance.new("UICorner", Btn)
BtnCorner.CornerRadius = UDim.new(0, 6)
Btn.MouseButton1Click:Connect(function()
local cb = act.callback or act.Callback
if cb then task.spawn(cb) end
Notifications.Visible = false
end)
end
Notifications.Visible = true
if Duration and Duration > 0 then
task.spawn(function()
for i = Duration, 1, -1 do
if not Notifications.Visible then break end
NotifDuration.Text = tostring(i)
task.wait(1)
end
Notifications.Visible = false
end)
end
end
return WindowObj
end
return Library
