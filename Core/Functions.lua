local Library = {}

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer

local Themes = {
	Midnight = Color3.fromRGB(22, 24, 32),
	Amethyst = Color3.fromRGB(48, 28, 72),
	Ocean = Color3.fromRGB(20, 44, 66),
	Emerald = Color3.fromRGB(20, 52, 38),
	Crimson = Color3.fromRGB(62, 22, 28),
	Amber = Color3.fromRGB(64, 42, 18),
	Obsidian = Color3.fromRGB(16, 16, 18),
}

local function BuildThemePalette(baseInput)
	local base = typeof(baseInput) == "Color3" and baseInput or (Themes[baseInput] or Themes.Midnight)
	local h, s, v = base:ToHSV()
	return {
		Primary = Color3.fromHSV(h, math.clamp(s * 0.85, 0, 1), math.clamp(v * 0.55, 0.05, 0.14)),
		Secondary = Color3.fromHSV(h, math.clamp(s * 0.80, 0, 1), math.clamp(v * 0.75, 0.08, 0.19)),
		Element = Color3.fromHSV(h, math.clamp(s * 0.75, 0, 1), math.clamp(v * 0.95, 0.11, 0.24)),
		Hover = Color3.fromHSV(h, math.clamp(s * 0.70, 0, 1), math.clamp(v * 1.15, 0.15, 0.30)),
		Stroke = Color3.fromHSV(h, math.clamp(s * 0.65, 0, 1), math.clamp(v * 1.45, 0.20, 0.42)),
		Accent = Color3.fromHSV(h, math.clamp(math.max(s, 0.65), 0, 1), math.clamp(math.max(v * 2.8, 0.78), 0.75, 0.96)),
	}
end

local function GetOption(tbl, keys, default)
	if type(tbl) ~= "table" then
		return default
	end
	for _, k in ipairs(keys) do
		if tbl[k] ~= nil then
			return tbl[k]
		end
	end
	return default
end

local function MakeDraggable(dragHandle, moveTarget)
	local dragging = false
	local dragInput = nil
	local dragStart = nil
	local startPos = nil

	dragHandle.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = moveTarget.Position

			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)

	dragHandle.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			dragInput = input
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if input == dragInput and dragging then
			local delta = input.Position - dragStart
			moveTarget.Position = UDim2.new(
				startPos.X.Scale,
				startPos.X.Offset + delta.X,
				startPos.Y.Scale,
				startPos.Y.Offset + delta.Y
			)
		end
	end)
end

function Library:Window(options)
	options = options or {}
	local WindowTitleText = GetOption(options, { "title", "Title", "Name" }, "UI Library")
	local ThemeInput = GetOption(options, { "theme", "Theme" }, "Midnight")
	local ToggleKey = GetOption(options, { "keybind", "Keybind", "ToggleKey" }, Enum.KeyCode.RightShift)

	if type(ToggleKey) == "string" then
		ToggleKey = Enum.KeyCode[ToggleKey] or Enum.KeyCode.RightShift
	end

	local Theme = BuildThemePalette(ThemeInput)

	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Name = "CustomUILibrary_" .. tostring(math.random(1000, 9999))
	ScreenGui.ResetOnSpawn = false
	ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

	local parentOk = pcall(function()
		ScreenGui.Parent = CoreGui
	end)
	if not parentOk or not ScreenGui.Parent then
		ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
	end

	local MainCanvas = Instance.new("Frame", ScreenGui)
	MainCanvas.Name = "MainCanvas"
	MainCanvas.AnchorPoint = Vector2.new(0.5, 0.5)
	MainCanvas.BackgroundColor3 = Theme.Primary
	MainCanvas.BackgroundTransparency = 0.08
	MainCanvas.BorderSizePixel = 0
	MainCanvas.ClipsDescendants = true
	MainCanvas.Position = UDim2.new(0.5, 0, 0.5, 0)
	MainCanvas.Size = UDim2.new(0, 514, 0, 339)

	local MainCorner = Instance.new("UICorner", MainCanvas)
	MainCorner.CornerRadius = UDim.new(0, 8)

	local MainStroke = Instance.new("UIStroke", MainCanvas)
	MainStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	MainStroke.Color = Theme.Stroke
	MainStroke.Thickness = 1.25

	local TopBar = Instance.new("Frame", MainCanvas)
	TopBar.Name = "TopBar"
	TopBar.BackgroundColor3 = Theme.Secondary
	TopBar.BackgroundTransparency = 0.2
	TopBar.BorderSizePixel = 0
	TopBar.Size = UDim2.new(1, 0, 0, 32)
	TopBar.ZIndex = 2

	local TopBarDivider = Instance.new("Frame", TopBar)
	TopBarDivider.BackgroundColor3 = Theme.Stroke
	TopBarDivider.BorderSizePixel = 0
	TopBarDivider.Position = UDim2.new(0, 0, 1, -1)
	TopBarDivider.Size = UDim2.new(1, 0, 0, 1)

	local WindowTitle = Instance.new("TextLabel", TopBar)
	WindowTitle.Name = "Title"
	WindowTitle.BackgroundTransparency = 1
	WindowTitle.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
	WindowTitle.Position = UDim2.new(0, 12, 0, 0)
	WindowTitle.RichText = true
	WindowTitle.Size = UDim2.new(0.7, 0, 1, 0)
	WindowTitle.Text = WindowTitleText
	WindowTitle.TextColor3 = Color3.fromRGB(245, 245, 245)
	WindowTitle.TextSize = 14
	WindowTitle.TextXAlignment = Enum.TextXAlignment.Left
	WindowTitle.ZIndex = 3

	local MinimizeButton = Instance.new("TextButton", TopBar)
	MinimizeButton.Name = "Minimize"
	MinimizeButton.AnchorPoint = Vector2.new(1, 0.5)
	MinimizeButton.BackgroundColor3 = Theme.Element
	MinimizeButton.BorderSizePixel = 0
	MinimizeButton.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
	MinimizeButton.Position = UDim2.new(1, -8, 0.5, 0)
	MinimizeButton.Size = UDim2.new(0, 22, 0, 20)
	MinimizeButton.Text = "-"
	MinimizeButton.TextColor3 = Color3.fromRGB(235, 235, 235)
	MinimizeButton.TextSize = 14
	MinimizeButton.ZIndex = 3

	local MinCorner = Instance.new("UICorner", MinimizeButton)
	MinCorner.CornerRadius = UDim.new(0, 4)

	local SideBar = Instance.new("Frame", MainCanvas)
	SideBar.Name = "SideBar"
	SideBar.BackgroundColor3 = Theme.Secondary
	SideBar.BackgroundTransparency = 0.35
	SideBar.BorderSizePixel = 0
	SideBar.Position = UDim2.new(0, 0, 0, 32)
	SideBar.Size = UDim2.new(0, 136, 1, -32)

	local SideBarDivider = Instance.new("Frame", SideBar)
	SideBarDivider.BackgroundColor3 = Theme.Stroke
	SideBarDivider.BorderSizePixel = 0
	SideBarDivider.Position = UDim2.new(1, -1, 0, 0)
	SideBarDivider.Size = UDim2.new(0, 1, 1, 0)

	local SideBarButtons = Instance.new("ScrollingFrame", SideBar)
	SideBarButtons.Name = "TabButtons"
	SideBarButtons.Active = true
	SideBarButtons.AutomaticCanvasSize = Enum.AutomaticSize.Y
	SideBarButtons.BackgroundTransparency = 1
	SideBarButtons.BorderSizePixel = 0
	SideBarButtons.CanvasSize = UDim2.new(0, 0, 0, 0)
	SideBarButtons.ScrollBarThickness = 0
	SideBarButtons.Size = UDim2.new(1, 0, 1, 0)

	local SideBarPad = Instance.new("UIPadding", SideBarButtons)
	SideBarPad.PaddingBottom = UDim.new(0, 8)
	SideBarPad.PaddingLeft = UDim.new(0, 8)
	SideBarPad.PaddingRight = UDim.new(0, 8)
	SideBarPad.PaddingTop = UDim.new(0, 8)

	local SideBarLayout = Instance.new("UIListLayout", SideBarButtons)
	SideBarLayout.Padding = UDim.new(0, 5)
	SideBarLayout.SortOrder = Enum.SortOrder.LayoutOrder

	local TabContainer = Instance.new("Frame", MainCanvas)
	TabContainer.Name = "TabContainer"
	TabContainer.BackgroundTransparency = 1
	TabContainer.BorderSizePixel = 0
	TabContainer.ClipsDescendants = true
	TabContainer.Position = UDim2.new(0, 136, 0, 32)
	TabContainer.Size = UDim2.new(1, -136, 1, -32)

	local TabPageLayout = Instance.new("UIPageLayout", TabContainer)
	TabPageLayout.EasingDirection = Enum.EasingDirection.Out
	TabPageLayout.EasingStyle = Enum.EasingStyle.Quint
	TabPageLayout.GamepadInputEnabled = false
	TabPageLayout.ScrollWheelInputEnabled = false
	TabPageLayout.SortOrder = Enum.SortOrder.LayoutOrder
	TabPageLayout.TouchInputEnabled = false
	TabPageLayout.TweenTime = 0.25

	local NotificationsOverlay = Instance.new("Frame", MainCanvas)
	NotificationsOverlay.Name = "NotificationsOverlay"
	NotificationsOverlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	NotificationsOverlay.BackgroundTransparency = 0.45
	NotificationsOverlay.BorderSizePixel = 0
	NotificationsOverlay.Size = UDim2.new(1, 0, 1, 0)
	NotificationsOverlay.Visible = false
	NotificationsOverlay.ZIndex = 100

	local NotificationsCorner = Instance.new("UICorner", NotificationsOverlay)
	NotificationsCorner.CornerRadius = UDim.new(0, 8)

	local NotificationCard = Instance.new("Frame", NotificationsOverlay)
	NotificationCard.Name = "Card"
	NotificationCard.AnchorPoint = Vector2.new(0.5, 0.5)
	NotificationCard.BackgroundColor3 = Theme.Secondary
	NotificationCard.BackgroundTransparency = 0.1
	NotificationCard.BorderSizePixel = 0
	NotificationCard.Position = UDim2.new(0.5, 0, 0.5, 0)
	NotificationCard.Size = UDim2.new(0, 288, 0, 166)
	NotificationCard.ZIndex = 102

	local NotificationCardCorner = Instance.new("UICorner", NotificationCard)
	NotificationCardCorner.CornerRadius = UDim.new(0, 8)

	local NotificationCardStroke = Instance.new("UIStroke", NotificationCard)
	NotificationCardStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	NotificationCardStroke.Color = Theme.Stroke
	NotificationCardStroke.Thickness = 1.25

	local NotificationTitle = Instance.new("TextLabel", NotificationCard)
	NotificationTitle.Name = "Title"
	NotificationTitle.AnchorPoint = Vector2.new(0.5, 0.5)
	NotificationTitle.BackgroundTransparency = 1
	NotificationTitle.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
	NotificationTitle.Position = UDim2.new(0.5, 0, 0, 24)
	NotificationTitle.RichText = true
	NotificationTitle.Size = UDim2.new(1, -48, 0, 18)
	NotificationTitle.Text = "Notification"
	NotificationTitle.TextColor3 = Color3.fromRGB(245, 245, 245)
	NotificationTitle.TextSize = 15
	NotificationTitle.ZIndex = 105

	local NotificationDesc = Instance.new("TextLabel", NotificationCard)
	NotificationDesc.Name = "Description"
	NotificationDesc.AnchorPoint = Vector2.new(0.5, 0.5)
	NotificationDesc.BackgroundTransparency = 1
    NotificationDesc.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
NotificationDesc.Position = UDim2.new(0.5, 0, 0, 78)
NotificationDesc.RichText = true
NotificationDesc.Size = UDim2.new(1, -32, 0, 72)
NotificationDesc.Text = ""
NotificationDesc.TextColor3 = Color3.fromRGB(205, 205, 205)
NotificationDesc.TextSize = 13
NotificationDesc.TextWrapped = true
NotificationDesc.TextYAlignment = Enum.TextYAlignment.Top
NotificationDesc.ZIndex = 105
local NotificationDuration = Instance.new("TextLabel", NotificationCard)
NotificationDuration.Name = "Duration"
NotificationDuration.AnchorPoint = Vector2.new(1, 0)
NotificationDuration.BackgroundTransparency = 1
NotificationDuration.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
NotificationDuration.Position = UDim2.new(1, -10, 0, 10)
NotificationDuration.Size = UDim2.new(0, 24, 0, 16)
NotificationDuration.Text = "5"
NotificationDuration.TextColor3 = Theme.Accent
NotificationDuration.TextSize = 13
NotificationDuration.ZIndex = 105
local NotificationActions = Instance.new("ScrollingFrame", NotificationCard)
NotificationActions.Name = "Actions"
NotificationActions.Active = true
NotificationActions.AutomaticCanvasSize = Enum.AutomaticSize.X
NotificationActions.BackgroundTransparency = 1
NotificationActions.BorderSizePixel = 0
NotificationActions.CanvasSize = UDim2.new(0, 0, 0, 0)
NotificationActions.Position = UDim2.new(0, 10, 1, -34)
NotificationActions.ScrollBarThickness = 0
NotificationActions.ScrollingDirection = Enum.ScrollingDirection.X
NotificationActions.Size = UDim2.new(1, -20, 0, 24)
NotificationActions.ZIndex = 105
local NotificationActionsLayout = Instance.new("UIListLayout", NotificationActions)
NotificationActionsLayout.FillDirection = Enum.FillDirection.Horizontal
NotificationActionsLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
NotificationActionsLayout.Padding = UDim.new(0, 6)
NotificationActionsLayout.SortOrder = Enum.SortOrder.LayoutOrder
local function CreateBaseElement(titleText, descText, height)
local hasDesc = descText and descText ~= ""
local finalHeight = hasDesc and (height + 16) or height
local Holder = Instance.new("Frame")
Holder.Name = titleText
Holder.BackgroundColor3 = Theme.Element
Holder.BackgroundTransparency = 0.25
Holder.BorderSizePixel = 0
Holder.Size = UDim2.new(1, 0, 0, finalHeight)
local Corner = Instance.new("UICorner", Holder)
Corner.CornerRadius = UDim.new(0, 5)
local Stroke = Instance.new("UIStroke", Holder)
Stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Stroke.Color = Theme.Stroke
Stroke.Thickness = 1
local TitleLabel = Instance.new("TextLabel", Holder)
TitleLabel.Name = "Title"
TitleLabel.BackgroundTransparency = 1
TitleLabel.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
TitleLabel.Position = hasDesc and UDim2.new(0, 12, 0, 6) or UDim2.new(0, 12, 0.5, -8)
TitleLabel.RichText = true
TitleLabel.Size = UDim2.new(0.62, 0, 0, 16)
TitleLabel.Text = titleText
TitleLabel.TextColor3 = Color3.fromRGB(240, 240, 240)
TitleLabel.TextSize = 14
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
local DescLabel = Instance.new("TextLabel", Holder)
DescLabel.Name = "Description"
DescLabel.BackgroundTransparency = 1
DescLabel.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
DescLabel.Position = UDim2.new(0, 12, 0, 24)
DescLabel.RichText = true
DescLabel.Size = UDim2.new(0.62, 0, 0, 14)
DescLabel.Text = descText or ""
DescLabel.TextColor3 = Color3.fromRGB(165, 165, 165)
DescLabel.TextSize = 12
DescLabel.TextXAlignment = Enum.TextXAlignment.Left
DescLabel.Visible = hasDesc
return Holder, TitleLabel, DescLabel, Stroke
end
MakeDraggable(TopBar, MainCanvas)
local isMinimized = false
MinimizeButton.MouseButton1Click:Connect(function()
isMinimized = not isMinimized
MinimizeButton.Text = isMinimized and "+" or "-"
local targetSize = isMinimized and UDim2.new(0, 514, 0, 32) or UDim2.new(0, 514, 0, 339)
TweenService:Create(MainCanvas, TweenInfo.new(0.25, Enum.EasingStyle.Quint), { Size = targetSize }):Play()
end)
UserInputService.InputBegan:Connect(function(input, gameProcessed)
if not gameProcessed and input.KeyCode == ToggleKey then
MainCanvas.Visible = not MainCanvas.Visible
end
end)
local WindowObj = {}
local TabButtonsList = {}
local FirstTabCreated = false
function WindowObj:Tab(tabName, iconId)
tabName = tabName or "Tab"
local TabButton = Instance.new("TextButton", SideBarButtons)
TabButton.Name = tabName
TabButton.AutoButtonColor = false
TabButton.BackgroundColor3 = Theme.Element
TabButton.BackgroundTransparency = 0.65
TabButton.BorderSizePixel = 0
TabButton.Size = UDim2.new(1, 0, 0, 30)
TabButton.Text = ""
local TabBtnCorner = Instance.new("UICorner", TabButton)
TabBtnCorner.CornerRadius = UDim.new(0, 5)
local TabBtnStroke = Instance.new("UIStroke", TabButton)
TabBtnStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
TabBtnStroke.Color = Theme.Stroke
TabBtnStroke.Transparency = 0.6
local hasIcon = iconId ~= nil and iconId ~= ""
local TabIcon = Instance.new("ImageLabel", TabButton)
TabIcon.Name = "Icon"
TabIcon.AnchorPoint = Vector2.new(0, 0.5)
TabIcon.BackgroundTransparency = 1
TabIcon.Image = hasIcon and (typeof(iconId) == "number" and ("rbxassetid://" .. tostring(iconId)) or tostring(iconId)) or ""
TabIcon.ImageColor3 = Color3.fromRGB(220, 220, 220)
TabIcon.Position = UDim2.new(0, 8, 0.5, 0)
TabIcon.Size = UDim2.new(0, 16, 0, 16)
TabIcon.Visible = hasIcon
local TabTitle = Instance.new("TextLabel", TabButton)
TabTitle.Name = "Title"
TabTitle.BackgroundTransparency = 1
TabTitle.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
TabTitle.Position = UDim2.new(0, hasIcon and 30 or 10, 0, 0)
TabTitle.Size = UDim2.new(1, hasIcon and -36 or -16, 1, 0)
TabTitle.Text = tabName
TabTitle.TextColor3 = Color3.fromRGB(210, 210, 210)
TabTitle.TextSize = 13
TabTitle.TextTruncate = Enum.TextTruncate.AtEnd
TabTitle.TextXAlignment = Enum.TextXAlignment.Left
local TabPage = Instance.new("ScrollingFrame", TabContainer)
TabPage.Name = tabName
TabPage.Active = true
TabPage.AutomaticCanvasSize = Enum.AutomaticSize.Y
TabPage.BackgroundTransparency = 1
TabPage.BorderSizePixel = 0
TabPage.CanvasSize = UDim2.new(0, 0, 0, 0)
TabPage.ScrollBarImageColor3 = Theme.Accent
TabPage.ScrollBarThickness = 3
TabPage.Size = UDim2.new(1, 0, 1, 0)
local PagePad = Instance.new("UIPadding", TabPage)
PagePad.PaddingBottom = UDim.new(0, 10)
PagePad.PaddingLeft = UDim.new(0, 10)
PagePad.PaddingRight = UDim.new(0, 10)
PagePad.PaddingTop = UDim.new(0, 10)
local PageLayout = Instance.new("UIListLayout", TabPage)
PageLayout.Padding = UDim.new(0, 6)
PageLayout.SortOrder = Enum.SortOrder.LayoutOrder
local function SelectThisTab()
for _, btn in ipairs(TabButtonsList) do
TweenService:Create(btn.Button, TweenInfo.new(0.2), { BackgroundTransparency = 0.65, BackgroundColor3 = Theme.Element }):Play()
TweenService:Create(btn.Label, TweenInfo.new(0.2), { TextColor3 = Color3.fromRGB(200, 200, 200) }):Play()
end
TweenService:Create(TabButton, TweenInfo.new(0.2), { BackgroundTransparency = 0.15, BackgroundColor3 = Theme.Accent }):Play()
TweenService:Create(TabTitle, TweenInfo.new(0.2), { TextColor3 = Color3.fromRGB(255, 255, 255) }):Play()
TabPageLayout:JumpTo(TabPage)
end
table.insert(TabButtonsList, { Button = TabButton, Label = TabTitle })
if not FirstTabCreated then
FirstTabCreated = true
SelectThisTab()
end
TabButton.MouseButton1Click:Connect(SelectThisTab)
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
SecTitle.Position = UDim2.new(0, 2, 0, 2)
SecTitle.RichText = true
SecTitle.Size = UDim2.new(1, -4, 0, 16)
SecTitle.Text = TitleText
SecTitle.TextColor3 = Theme.Accent
SecTitle.TextSize = 13
SecTitle.TextXAlignment = Enum.TextXAlignment.Left
local SecDesc = Instance.new("TextLabel", SecFrame)
SecDesc.BackgroundTransparency = 1
SecDesc.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
SecDesc.Position = UDim2.new(0, 2, 0, 18)
SecDesc.RichText = true
SecDesc.Size = UDim2.new(1, -4, 0, 14)
SecDesc.Text = DescText
SecDesc.TextColor3 = Color3.fromRGB(155, 155, 155)
SecDesc.TextSize = 11
SecDesc.TextXAlignment = Enum.TextXAlignment.Left
SecDesc.Visible = hasDesc
local SecObj = {}
function SecObj:Set(newTitle, newDesc)
if newTitle then SecTitle.Text = newTitle end
if newDesc ~= nil then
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
ParaFrame.BackgroundTransparency = 0.25
ParaFrame.BorderSizePixel = 0
ParaFrame.Size = UDim2.new(1, 0, 0, 42)
local Corner = Instance.new("UICorner", ParaFrame)
Corner.CornerRadius = UDim.new(0, 5)
local Stroke = Instance.new("UIStroke", ParaFrame)
Stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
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
if newOpts.title or newOpts.Title then
ParaTitle.Text = newOpts.title or newOpts.Title
end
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
local Badge = Instance.new("TextLabel", Holder)
Badge.AnchorPoint = Vector2.new(1, 0.5)
Badge.BackgroundColor3 = Theme.Secondary
Badge.BorderSizePixel = 0
Badge.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
Badge.Position = UDim2.new(1, -12, 0.5, 0)
Badge.Size = UDim2.new(0, 54, 0, 20)
Badge.Text = "Run"
Badge.TextColor3 = Theme.Accent
Badge.TextSize = 11
local BadgeCorner = Instance.new("UICorner", Badge)
BadgeCorner.CornerRadius = UDim.new(0, 4)
local Interact = Instance.new("TextButton", Holder)
Interact.BackgroundTransparency = 1
Interact.Size = UDim2.new(1, 0, 1, 0)
Interact.Text = ""
Interact.ZIndex = 5
Interact.MouseButton1Click:Connect(function()
TweenService:Create(Holder, TweenInfo.new(0.1), { BackgroundColor3 = Theme.Hover }):Play()
task.delay(0.1, function()
TweenService:Create(Holder, TweenInfo.new(0.15), { BackgroundColor3 = Theme.Element }):Play()
end)
task.spawn(Callback)
end)
local ButtonObj = {}
function ButtonObj:Set(newTitle, newDesc)
if newTitle then TitleLabel.Text = newTitle end
if newDesc ~= nil then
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
local MinVal = Range[1] or 0
local MaxVal = Range[2] or 100
local Increment = GetOption(sldOptions, { "increment", "Increment" }, 1)
local Suffix = GetOption(sldOptions, { "suffix", "Suffix" }, "")
local CurrentValue = GetOption(sldOptions, { "default", "Default", "CurrentValue" }, MinVal)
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
local initPercent = math.clamp((CurrentValue - MinVal) / math.max(MaxVal - MinVal, 0.001), 0, 1)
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
CurrentValue = math.clamp(snapped, MinVal, MaxVal)
if Increment >= 1 then
CurrentValue = math.floor(CurrentValue + 0.5)
else
CurrentValue = tonumber(string.format("%.2f", CurrentValue))
end
local pct = math.clamp((CurrentValue - MinVal) / math.max(MaxVal - MinVal, 0.001), 0, 1)
Fill.Size = UDim2.new(pct, 0, 1, 0)
ValueLabel.Text = tostring(CurrentValue) .. Suffix
task.spawn(Callback, CurrentValue)
end
local function UpdateFromInput(input)
local relX = math.clamp((input.Position.X - Track.AbsolutePosition.X) / Track.AbsoluteSize.X, 0, 1)
local rawVal = MinVal + (MaxVal - MinVal) * relX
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
opened = forceState ~= nil and forceState or not opened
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
local ActionBtn = Instance.new("TextButton", NotificationActions)
ActionBtn.Name = actionData.title or actionData.Name or "Action"
ActionBtn.AutoButtonColor = false
ActionBtn.BackgroundColor3 = Theme.Accent
ActionBtn.BackgroundTransparency = 0.15
ActionBtn.BorderSizePixel = 0
ActionBtn.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
ActionBtn.Size = UDim2.new(0, 82, 1, 0)
ActionBtn.Text = actionData.title or actionData.Name or "Action"
ActionBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ActionBtn.TextSize = 13
ActionBtn.ZIndex = 106
local BtnCorner = Instance.new("UICorner", ActionBtn)
BtnCorner.CornerRadius = UDim.new(0, 5)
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
