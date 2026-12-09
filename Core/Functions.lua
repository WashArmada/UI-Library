local Library = {}

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")

local lp = Players.LocalPlayer

local FONT_PATH = "rbxasset://fonts/families/GothamSSm.json"
local function getFont(weight)
	return Font.new(FONT_PATH, weight or Enum.FontWeight.Medium, Enum.FontStyle.Normal)
end

local Themes = {
	Default = Color3.fromRGB(170, 0, 255),
	Midnight = Color3.fromRGB(90, 130, 255),
	Amethyst = Color3.fromRGB(170, 0, 255),
	Ocean = Color3.fromRGB(0, 170, 255),
	Emerald = Color3.fromRGB(0, 210, 120),
	Crimson = Color3.fromRGB(235, 50, 75),
	Amber = Color3.fromRGB(255, 165, 0),
}

local function makeTheme(themeInput)
	local accent = typeof(themeInput) == "Color3" and themeInput or (Themes[themeInput] or Themes.Default)
	local h, s, v = accent:ToHSV()
	return {
		main = Color3.fromRGB(16, 16, 16),
		sidebar = Color3.fromRGB(22, 22, 22),
		Element = Color3.fromRGB(26, 26, 26),
		ElementHover = Color3.fromRGB(40, 40, 40),
		Secondary = Color3.fromRGB(34, 34, 34),
		Stroke = Color3.fromRGB(60, 60, 60),
		ElementStroke = Color3.fromRGB(50, 50, 50),
		Accent = accent,
		AccentDark = Color3.fromHSV(h, s, v * 0.45),
	}
end

local function pick(tbl, keys, default)
	if type(tbl) ~= "table" then return default end
	for _, k in ipairs(keys) do
		if tbl[k] ~= nil then return tbl[k] end
	end
	return default
end

local function make(class, props, parent)
	local inst = Instance.new(class)
	for k, v in pairs(props or {}) do
		inst[k] = v
	end
	inst.Parent = parent
	return inst
end

local function asset(value, default)
	if value == nil or value == "" then return default or "" end
	if typeof(value) == "number" then return "rbxassetid://" .. tostring(value) end
	return tostring(value)
end

local function mkLabel(parent, props)
	local base = {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		FontFace = getFont(),
		Text = "",
		TextColor3 = Color3.fromRGB(240, 240, 240),
		TextSize = 14,
		TextXAlignment = Enum.TextXAlignment.Left,
	}
	for k, v in pairs(props or {}) do base[k] = v end
	return make("TextLabel", base, parent)
end

local function mkHit(parent, props)
	local base = {
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Name = "Interact",
		Text = "",
		Size = UDim2.new(1, 0, 1, 0),
		ZIndex = 5,
	}
	for k, v in pairs(props or {}) do base[k] = v end
	return make("TextButton", base, parent)
end

local function isClick(input)
	return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
end

local function isMove(input)
	return input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch
end

function Library:Window(options)
	options = options or {}
	local winTitle = pick(options, { "title", "Title", "Name" }, "<b>Shell</b> <font color='rgb(95, 95, 95)'>  by The Aequalis Team</font>")
	local hubName = pick(options, { "hubName", "HubName", "subtitle", "Subtitle" }, "Cat Hub")
	local footerText = pick(options, { "footer", "Footer" }, "add @hashsotuff on Discord for support")
	local buildText = pick(options, { "build", "Build" }, "Public")
	local versionText = pick(options, { "version", "Version" }, "4.25.1")
	local logoId = asset(pick(options, { "logo", "Logo", "icon", "Icon" }, "rbxassetid://91130682947648"))
	local pfpId = asset(pick(options, { "profile", "Profile" }, "rbxassetid://76226523669996"))
	local bgId = asset(pick(options, { "background", "Background" }, ""))
	local hideKey = pick(options, { "keybind", "Keybind", "ToggleKey", "ToggleUIKeybind" }, Enum.KeyCode.RightShift)
	local theme = makeTheme(pick(options, { "theme", "Theme" }, "Default"))

	if type(hideKey) == "string" then
		hideKey = Enum.KeyCode[hideKey] or Enum.KeyCode.RightShift
	end

	local gui = make("ScreenGui", {
		Name = "UI_Library",
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		ResetOnSpawn = false,
		DisplayOrder = 100,
	})

	local ok = pcall(function()
		gui.Parent = CoreGui
	end)
	if not ok or not gui.Parent then
		gui.Parent = lp:WaitForChild("PlayerGui")
	end

	local main = make("CanvasGroup", {
		Name = "Main",
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = theme.Main,
		BackgroundTransparency = bgId ~= "" and 0.4 or 0.05,
		BorderSizePixel = 0,
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(0, 514, 0, 339),
	}, gui)
	make("UICorner", { CornerRadius = UDim.new(0, 8) }, main)
	make("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = theme.Stroke, Thickness = 1.25 }, main)

	if bgId ~= "" then
		local backdrop = make("ImageLabel", {
			Name = "Background",
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Image = bgId,
			ImageColor3 = Color3.fromRGB(131, 131, 131),
			ImageTransparency = 0.8,
			ScaleType = Enum.ScaleType.Crop,
			Size = UDim2.new(1, 0, 1, 0),
			ZIndex = 0,
		}, main)
		make("UICorner", { CornerRadius = UDim.new(0, 8) }, backdrop)
	end

	local dragBar = make("Frame", {
		Name = "DragBar",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 0, 32),
	}, main)

	mkLabel(main, {
		Name = "Title",
		FontFace = getFont(Enum.FontWeight.Bold),
		Position = UDim2.new(0, 66, 0, 0),
		Size = UDim2.new(1, -100, 0, 31),
		RichText = true,
		Text = winTitle,
	})

	make("Frame", {
		Name = "TopDivider",
		BackgroundColor3 = theme.Stroke,
		BorderSizePixel = 0,
		Position = UDim2.new(0, 62, 0, 32),
		Size = UDim2.new(1, -70, 0, 1),
	}, main)

	local pfp = make("ImageLabel", {
		Name = "Profile",
		AnchorPoint = Vector2.new(1, 0),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Image = pfpId,
		Position = UDim2.new(1, -10, 0, 5),
		ScaleType = Enum.ScaleType.Fit,
		Size = UDim2.new(0, 22, 0, 22),
	}, main)
	make("UICorner", { CornerRadius = UDim.new(1, 0) }, pfp)
	make("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = theme.ElementStroke, Thickness = 1.25 }, pfp)

	make("Frame", {
		Name = "BottomDivider",
		BackgroundColor3 = theme.Stroke,
		BorderSizePixel = 0,
		Position = UDim2.new(0, 62, 0, 310),
		Size = UDim2.new(1, -70, 0, 1),
	}, main)

	mkLabel(main, {
		Name = "Footer",
		Position = UDim2.new(0, 66, 0, 311),
		Size = UDim2.new(1, -200, 0, 28),
		RichText = true,
		Text = footerText,
		TextColor3 = Color3.fromRGB(95, 95, 95),
		TextTruncate = Enum.TextTruncate.AtEnd,
	})

	local badges = make("Frame", {
		Name = "Badges",
		AnchorPoint = Vector2.new(1, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Position = UDim2.new(1, -10, 0, 315),
		Size = UDim2.new(0, 0, 0, 19),
	}, main)
	make("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		Padding = UDim.new(0, 6),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}, badges)

	local function badge(name, text, bg, fg, order)
		local frame = make("Frame", {
			Name = name,
			AutomaticSize = Enum.AutomaticSize.X,
			BackgroundColor3 = bg,
			BackgroundTransparency = 0.85,
			BorderSizePixel = 0,
			LayoutOrder = order,
			Size = UDim2.new(0, 0, 0, 19),
		}, badges)
		make("UICorner", { CornerRadius = UDim.new(0, 3) }, frame)
		make("UIPadding", { PaddingLeft = UDim.new(0, 7), PaddingRight = UDim.new(0, 7) }, frame)
		mkLabel(frame, {
			AutomaticSize = Enum.AutomaticSize.X,
			FontFace = getFont(Enum.FontWeight.Bold),
			Size = UDim2.new(0, 0, 1, 0),
			Text = text,
			TextColor3 = fg,
			TextSize = 10,
			TextXAlignment = Enum.TextXAlignment.Center,
		})
	end
	badge("Build", tostring(buildText), Color3.fromRGB(12, 15, 214), Color3.fromRGB(60, 140, 220), 1)
	badge("Version", tostring(versionText), Color3.fromRGB(107, 107, 107), Color3.fromRGB(150, 150, 150), 2)

	local notifs = make("Frame", {
		Name = "Notifications",
		Active = true,
		BackgroundColor3 = Color3.fromRGB(0, 0, 0),
		BackgroundTransparency = 0.2,
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 1, 0),
		Visible = false,
		ZIndex = 99,
	}, main)
	make("UICorner", { CornerRadius = UDim.new(0, 8) }, notifs)

	local notifCard = make("Frame", {
		Name = "Template",
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = theme.Main,
		BorderSizePixel = 0,
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(0, 288, 0, 166),
	}, notifs)
	make("UICorner", { CornerRadius = UDim.new(0, 8) }, notifCard)
	make("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = theme.Stroke, Thickness = 1.25 }, notifCard)

	local nTitle = mkLabel(notifCard, {
		Name = "Title",
		FontFace = getFont(Enum.FontWeight.Bold),
		Position = UDim2.new(0, 14, 0, 12),
		Size = UDim2.new(1, -60, 0, 20),
		RichText = true,
		Text = "Notification",
	})
	local nTime = mkLabel(notifCard, {
		Name = "Duration",
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -14, 0, 12),
		Size = UDim2.new(0, 30, 0, 20),
		Text = "5",
		TextXAlignment = Enum.TextXAlignment.Right,
	})
	local nDesc = mkLabel(notifCard, {
		Name = "Description",
		Position = UDim2.new(0, 14, 0, 40),
		Size = UDim2.new(1, -28, 1, -84),
		RichText = true,
		TextColor3 = Color3.fromRGB(190, 190, 190),
		TextWrapped = true,
		TextYAlignment = Enum.TextYAlignment.Top,
	})
	local nActions = make("Frame", {
		Name = "Actions",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Position = UDim2.new(0, 10, 1, -36),
		Size = UDim2.new(1, -20, 0, 26),
	}, notifCard)
	make("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		HorizontalAlignment = Enum.HorizontalAlignment.Center,
		Padding = UDim.new(0, 6),
		SortOrder = Enum.SortOrder.LayoutOrder,
		VerticalAlignment = Enum.VerticalAlignment.Center,
	}, nActions)

	local sidebar = make("Frame", {
		Name = "SideBar",
		BackgroundColor3 = theme.SideBar,
		BackgroundTransparency = 0.9,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Size = UDim2.new(0, 55, 1, 0),
		ZIndex = 4,
	}, main)
	make("UIStroke", { Color = theme.Stroke, Thickness = 1.25 }, sidebar)

	make("ImageLabel", {
		Name = "Icon",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Image = logoId,
		Position = UDim2.new(0, 5, 0, 6),
		ScaleType = Enum.ScaleType.Fit,
		Size = UDim2.new(0, 45, 0, 45),
	}, sidebar)

	mkLabel(sidebar, {
		Name = "NameText",
		ClipsDescendants = true,
		Position = UDim2.new(0, 58, 0, 0),
		Size = UDim2.new(1, -58, 0, 56),
		RichText = true,
		Text = tostring(hubName),
	})

	make("Frame", {
		Name = "Divider",
		BackgroundColor3 = theme.Stroke,
		BorderSizePixel = 0,
		Position = UDim2.new(0, 0, 0, 56),
		Size = UDim2.new(1, 0, 0, 1),
	}, sidebar)

	local sideList = make("ScrollingFrame", {
		Name = "Buttons",
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		Position = UDim2.new(0, 0, 0, 62),
		ScrollBarThickness = 0,
		Selectable = false,
		Size = UDim2.new(1, 0, 1, -112),
	}, sidebar)
	make("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingTop = UDim.new(0, 4) }, sideList)
	make("UIListLayout", { Padding = UDim.new(0, 12), SortOrder = Enum.SortOrder.LayoutOrder }, sideList)

	local sideBtns = {}
	local tabBtns = {}

	local function mkSideBtn(name, icon, parent)
		local btn = make("TextButton", {
			Name = name,
			AutoButtonColor = false,
			BackgroundColor3 = theme.Element,
			BorderSizePixel = 0,
			ClipsDescendants = true,
			Selectable = false,
			Size = UDim2.new(0, 30, 0, 30),
			Text = "",
		}, parent)
		make("UICorner", { CornerRadius = UDim.new(0, 5) }, btn)
		make("ImageLabel", {
			Name = "Icon",
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Image = icon,
			Position = UDim2.new(0, 15, 0.5, 0),
			Size = UDim2.new(0, 20, 0, 20),
		}, btn)
		mkLabel(btn, {
			Name = "Text",
			Position = UDim2.new(0, 38, 0, 0),
			Size = UDim2.new(1, -38, 1, 0),
			Text = name,
			TextTruncate = Enum.TextTruncate.AtEnd,
		})
		table.insert(sideBtns, btn)
		return btn
	end

	local sideOpen = false
	local function setSidebar(state)
		sideOpen = state
		sidebar.Size = UDim2.new(0, state and 150 or 55, 1, 0)
		sidebar.BackgroundTransparency = state and 0.1 or 0.9
		for _, b in ipairs(sideBtns) do
			b.Size = UDim2.new(0, state and 126 or 30, 0, 30)
		end
	end

	local minBtn = mkSideBtn("Minimize", "rbxassetid://126724641906192", sidebar)
	minBtn.BackgroundTransparency = 1
	minBtn.Position = UDim2.new(0, 12, 1, -42)
	minBtn.MouseButton1Click:Connect(function()
		setSidebar(not sideOpen)
	end)

	local pages = make("Frame", {
		Name = "TabContainer",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Position = UDim2.new(0, 62, 0, 38),
		Size = UDim2.new(1, -70, 0, 268),
	}, main)

	local pageLayout = make("UIPageLayout", {
		Animated = false,
		FillDirection = Enum.FillDirection.Vertical,
		GamepadInputEnabled = false,
		ScrollWheelInputEnabled = false,
		SortOrder = Enum.SortOrder.LayoutOrder,
		TouchInputEnabled = false,
	}, pages)

	local dragging, dragStart, startPos = false, nil, nil
	dragBar.InputBegan:Connect(function(input)
		if isClick(input) then
			dragging = true
			dragStart = input.Position
			startPos = main.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if dragging and isMove(input) then
			local delta = input.Position - dragStart
			main.Position = UDim2.new(
				startPos.X.Scale, startPos.X.Offset + delta.X,
				startPos.Y.Scale, startPos.Y.Offset + delta.Y
			)
		end
	end)

	UserInputService.InputBegan:Connect(function(input, gameProcessed)
		if not gameProcessed and input.KeyCode == hideKey then
			main.Visible = not main.Visible
		end
	end)

	local winApi = {}
	local firstTab = true

	function winApi:Tab(tabName, iconId)
		tabName = tabName or "Tab"
		local icon = "rbxassetid://11432831839"
		if (type(iconId) == "number" and iconId ~= 0)
			or (type(iconId) == "string" and (iconId:find("rbxasset") or iconId:find("http"))) then
			icon = asset(iconId)
		end

		local tabBtn = mkSideBtn(tabName, icon, sideList)
		tabBtn.Size = UDim2.new(0, sideOpen and 126 or 30, 0, 30)
		table.insert(tabBtns, tabBtn)

		local page = make("ScrollingFrame", {
			Name = tabName,
			Active = true,
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			CanvasSize = UDim2.new(0, 0, 0, 0),
			ScrollBarImageColor3 = Color3.fromRGB(148, 148, 148),
			ScrollBarImageTransparency = 0.25,
			ScrollBarThickness = 2,
			ScrollingDirection = Enum.ScrollingDirection.Y,
			Size = UDim2.new(1, 0, 1, 0),
		}, pages)
		make("UIListLayout", {
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			Padding = UDim.new(0, 6),
			SortOrder = Enum.SortOrder.LayoutOrder,
		}, page)
		make("UIPadding", {
			PaddingBottom = UDim.new(0, 8),
			PaddingLeft = UDim.new(0, 2),
			PaddingRight = UDim.new(0, 8),
			PaddingTop = UDim.new(0, 4),
		}, page)

		local function selectTab()
			for _, b in ipairs(tabBtns) do
				b.BackgroundColor3 = theme.Element
			end
			tabBtn.BackgroundColor3 = theme.Accent
			pageLayout:JumpTo(page)
		end
		tabBtn.MouseButton1Click:Connect(selectTab)
		if firstTab then
			firstTab = false
			task.defer(selectTab)
		end

		local order = 0
		local function nextOrder()
			order = order + 1
			return order
		end

		local function mkRow(name, height)
			local row = make("Frame", {
				Name = name,
				BackgroundColor3 = theme.Element,
				BorderSizePixel = 0,
				LayoutOrder = nextOrder(),
				Size = UDim2.new(1, 0, 0, height),
			}, page)
			make("UICorner", { CornerRadius = UDim.new(0, 4) }, row)
			make("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = theme.ElementStroke }, row)
			return row
		end

		local function hoverFx(frame)
			frame.MouseEnter:Connect(function()
				TweenService:Create(frame, TweenInfo.new(0.15), { BackgroundColor3 = theme.ElementHover }):Play()
			end)
			frame.MouseLeave:Connect(function()
				TweenService:Create(frame, TweenInfo.new(0.15), { BackgroundColor3 = theme.Element }):Play()
			end)
		end

		local function rowTitle(parent, text, widthOffset)
			return mkLabel(parent, {
				Name = "Title",
				Position = UDim2.new(0, 14, 0, 0),
				Size = UDim2.new(1, widthOffset or -28, 1, 0),
				Text = tostring(text),
				TextTruncate = Enum.TextTruncate.AtEnd,
			})
		end

		local function mkPill(parent, name)
			local p = make("Frame", {
				Name = name,
				BackgroundColor3 = theme.Secondary,
				BorderSizePixel = 0,
			}, parent)
			make("UICorner", { CornerRadius = UDim.new(0, 5) }, p)
			make("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = Color3.fromRGB(65, 65, 65) }, p)
			return p
		end

		local tabApi = {}

		function tabApi:Divider()
			return make("Frame", {
				Name = "Divider",
				BackgroundColor3 = theme.Stroke,
				BorderSizePixel = 0,
				LayoutOrder = nextOrder(),
				Size = UDim2.new(1, 0, 0, 1),
			}, page)
		end

		function tabApi:Section(secOptions)
			secOptions = type(secOptions) == "string" and { title = secOptions } or (secOptions or {})
			local text = pick(secOptions, { "title", "Title", "Name" }, "Section")
			local row = make("Frame", {
				Name = "Section",
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				LayoutOrder = nextOrder(),
				Size = UDim2.new(1, 0, 0, 20),
			}, page)
			local lbl = mkLabel(row, {
				Name = "Title",
				Position = UDim2.new(0, 2, 0, 0),
				Size = UDim2.new(1, -4, 1, 0),
				Text = tostring(text),
				TextColor3 = Color3.fromRGB(175, 175, 175),
				TextSize = 13,
			})
			local api = { Instance = row }
			function api:Set(t) lbl.Text = tostring(t) end
			return api
		end

		function tabApi:FoldableSection(secOptions)
			secOptions = type(secOptions) == "string" and { title = secOptions } or (secOptions or {})
			local text = pick(secOptions, { "title", "Title", "Name" }, "Section")
			local isOpen = pick(secOptions, { "default", "Default" }, true)

			local row = make("Frame", {
				Name = "FoldableSection",
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				LayoutOrder = nextOrder(),
				Size = UDim2.new(1, 0, 0, 20),
			}, page)
			local lbl = mkLabel(row, {
				Name = "Title",
				Position = UDim2.new(0, 2, 0, 0),
				Size = UDim2.new(1, -24, 1, 0),
				Text = tostring(text),
				TextColor3 = Color3.fromRGB(175, 175, 175),
				TextSize = 13,
			})
			local arrow = make("ImageLabel", {
				Name = "Arrow",
				AnchorPoint = Vector2.new(1, 0.5),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Image = "rbxassetid://11421095840",
				Position = UDim2.new(1, -4, 0.5, 0),
				Rotation = isOpen and 0 or -90,
				ScaleType = Enum.ScaleType.Fit,
				Size = UDim2.new(0, 14, 0, 14),
			}, row)
			local hit = mkHit(row, {})

			local children = {}
			hit.MouseButton1Click:Connect(function()
				isOpen = not isOpen
				arrow.Rotation = isOpen and 0 or -90
				for _, child in ipairs(children) do
					child.Visible = isOpen
				end
			end)

			local api = { Instance = row }
			function api:Add(item)
				local inst = typeof(item) == "Instance" and item or (type(item) == "table" and item.Instance)
				if inst then
					table.insert(children, inst)
					inst.Visible = isOpen
				end
				return item
			end
			function api:Set(t) lbl.Text = tostring(t) end
			return api
		end

		function tabApi:Label(lblOptions)
			lblOptions = type(lblOptions) == "string" and { title = lblOptions } or (lblOptions or {})
			local text = pick(lblOptions, { "title", "Title", "Name" }, "Label")
			local row = mkRow("Label", 35)
			local t = rowTitle(row, text, -50)
			make("ImageLabel", {
				Name = "ElementIndicator",
				AnchorPoint = Vector2.new(1, 0.5),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Image = "rbxassetid://12974281519",
				ImageTransparency = 0.6,
				Position = UDim2.new(1, -12, 0.5, 0),
				ScaleType = Enum.ScaleType.Fit,
				Size = UDim2.new(0, 16, 0, 16),
			}, row)
			local api = { Instance = row }
			function api:Set(newText) t.Text = tostring(newText) end
			return api
		end

		function tabApi:Paragraph(paraOptions)
			paraOptions = paraOptions or {}
			local head = pick(paraOptions, { "title", "Title", "Name" }, "Title")
			local body = pick(paraOptions, { "description", "Description", "Content" }, "The Message Goes Here")

			local row = mkRow("Paragraph", 40)
			row.AutomaticSize = Enum.AutomaticSize.Y
			make("UIPadding", {
				PaddingTop = UDim.new(0, 10),
				PaddingBottom = UDim.new(0, 10),
				PaddingLeft = UDim.new(0, 14),
				PaddingRight = UDim.new(0, 14),
			}, row)
			make("UIListLayout", { Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder }, row)

			local t = mkLabel(row, {
				Name = "Title",
				LayoutOrder = 1,
				Size = UDim2.new(1, 0, 0, 16),
				Text = tostring(head),
				TextTruncate = Enum.TextTruncate.AtEnd,
			})
			make("ImageLabel", {
				Name = "ElementIndicator",
				AnchorPoint = Vector2.new(1, 0.5),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Image = "rbxassetid://12974281519",
				ImageTransparency = 0.6,
				Position = UDim2.new(1, 0, 0.5, 0),
				ScaleType = Enum.ScaleType.Fit,
				Size = UDim2.new(0, 16, 0, 16),
			}, t)
			local c = mkLabel(row, {
				Name = "Content",
				AutomaticSize = Enum.AutomaticSize.Y,
				LayoutOrder = 2,
				Size = UDim2.new(1, 0, 0, 0),
				Text = tostring(body),
				TextColor3 = Color3.fromRGB(180, 180, 180),
				TextSize = 13,
				TextWrapped = true,
				TextYAlignment = Enum.TextYAlignment.Top,
			})

			local api = { Instance = row }
			function api:Set(newOpts)
				if type(newOpts) == "table" then
					local nt = newOpts.title or newOpts.Title
					local nc = newOpts.description or newOpts.Description or newOpts.Content
					if nt then t.Text = tostring(nt) end
					if nc then c.Text = tostring(nc) end
				end
			end
			return api
		end

		function tabApi:Button(btnOptions)
			btnOptions = btnOptions or {}
			local text = pick(btnOptions, { "title", "Title", "Name" }, "Button")
			local callback = pick(btnOptions, { "callback", "Callback" }, function() end)

			local row = mkRow("Button", 40)
			local t = rowTitle(row, text)
			local hit = mkHit(row, {})
			hit.MouseButton1Click:Connect(function()
				task.spawn(callback)
			end)
			hoverFx(row)

			local api = { Instance = row }
			function api:Set(newTitle) t.Text = tostring(newTitle) end
			return api
		end

		function tabApi:Toggle(togOptions)
			togOptions = togOptions or {}
			local text = pick(togOptions, { "title", "Title", "Name" }, "Toggle")
			local state = pick(togOptions, { "default", "Default", "CurrentValue" }, false) and true or false
			local callback = pick(togOptions, { "callback", "Callback" }, function() end)

			local row = mkRow("Toggle", 40)
			rowTitle(row, text, -80)

			local switch = mkPill(row, "Switch")
			switch.AnchorPoint = Vector2.new(1, 0.5)
			switch.Position = UDim2.new(1, -12, 0.5, 0)
			switch.Size = UDim2.new(0, 40, 0, 20)
			make("UICorner", { CornerRadius = UDim.new(1, 0) }, switch)

			local dot = make("Frame", {
				Name = "Indicator",
				AnchorPoint = Vector2.new(0, 0.5),
				BackgroundColor3 = state and theme.Accent or Color3.fromRGB(139, 139, 139),
				BorderSizePixel = 0,
				Position = state and UDim2.new(0, 23, 0.5, 0) or UDim2.new(0, 3, 0.5, 0),
				Size = UDim2.new(0, 14, 0, 14),
			}, switch)
			make("UICorner", { CornerRadius = UDim.new(1, 0) }, dot)

			local function apply(newVal, fire)
				state = newVal and true or false
				TweenService:Create(dot, TweenInfo.new(0.2, Enum.EasingStyle.Quint), {
					BackgroundColor3 = state and theme.Accent or Color3.fromRGB(139, 139, 139),
					Position = state and UDim2.new(0, 23, 0.5, 0) or UDim2.new(0, 3, 0.5, 0),
				}):Play()
				if fire then task.spawn(callback, state) end
			end

			mkHit(row, {}).MouseButton1Click:Connect(function()
				apply(not state, true)
			end)
			hoverFx(row)

			local api = { Instance = row }
			function api:Set(newVal) apply(newVal, true) end
			return api
		end

		function tabApi:Radio(radOptions)
			radOptions = radOptions or {}
			local text = pick(radOptions, { "title", "Title", "Name" }, "Toggle Radio")
			local state = pick(radOptions, { "default", "Default", "CurrentValue" }, false) and true or false
			local callback = pick(radOptions, { "callback", "Callback" }, function() end)

			local row = mkRow("Toggle_Radio", 40)
			rowTitle(row, text, -60)

			local switch = mkPill(row, "Switch")
			switch.AnchorPoint = Vector2.new(1, 0.5)
			switch.Position = UDim2.new(1, -12, 0.5, 0)
			switch.Size = UDim2.new(0, 22, 0, 22)
			make("UICorner", { CornerRadius = UDim.new(1, 0) }, switch)

			local dot = make("Frame", {
				Name = "Indicator",
				AnchorPoint = Vector2.new(0.5, 0.5),
				BackgroundColor3 = state and theme.Accent or Color3.fromRGB(139, 139, 139),
				BackgroundTransparency = state and 0 or 0.75,
				BorderSizePixel = 0,
				Position = UDim2.new(0.5, 0, 0.5, 0),
				Size = UDim2.new(0, 12, 0, 12),
			}, switch)
			make("UICorner", { CornerRadius = UDim.new(1, 0) }, dot)

			local function apply(newVal, fire)
				state = newVal and true or false
				TweenService:Create(dot, TweenInfo.new(0.2, Enum.EasingStyle.Quint), {
					BackgroundColor3 = state and theme.Accent or Color3.fromRGB(139, 139, 139),
					BackgroundTransparency = state and 0 or 0.75,
				}):Play()
				if fire then task.spawn(callback, state) end
			end

			mkHit(row, {}).MouseButton1Click:Connect(function()
				apply(not state, true)
			end)
			hoverFx(row)

			local api = { Instance = row }
			function api:Set(newVal) apply(newVal, true) end
			return api
		end

		function tabApi:Slider(sldOptions)
			sldOptions = sldOptions or {}
			local text = pick(sldOptions, { "title", "Title", "Name" }, "Slider")
			local range = pick(sldOptions, { "range", "Range" }, { 0, 100 })
			local minVal = range[1] or 0
			local maxVal = range[2] or 100
			local increment = pick(sldOptions, { "increment", "Increment" }, 1)
			local suffix = pick(sldOptions, { "suffix", "Suffix" }, "")
			local value = pick(sldOptions, { "default", "Default", "CurrentValue" }, minVal)
			local callback = pick(sldOptions, { "callback", "Callback" }, function() end)
			if increment <= 0 then increment = 1 end

			local row = mkRow("Slider", 54)
			mkLabel(row, {
				Name = "Title",
				Position = UDim2.new(0, 14, 0, 6),
				Size = UDim2.new(1, -120, 0, 20),
				Text = tostring(text),
				TextTruncate = Enum.TextTruncate.AtEnd,
			})
			local info = mkLabel(row, {
				Name = "Information",
				AnchorPoint = Vector2.new(1, 0),
				Position = UDim2.new(1, -14, 0, 6),
				Size = UDim2.new(0, 100, 0, 20),
				Text = tostring(value) .. suffix,
				TextColor3 = Color3.fromRGB(190, 190, 190),
				TextXAlignment = Enum.TextXAlignment.Right,
			})

			local bar = make("Frame", {
				Name = "Bar",
				BackgroundColor3 = theme.Accent,
				BackgroundTransparency = 0.8,
				BorderSizePixel = 0,
				Position = UDim2.new(0, 14, 1, -18),
				Size = UDim2.new(1, -28, 0, 6),
			}, row)
			make("UICorner", { CornerRadius = UDim.new(1, 0) }, bar)

			local function pct(v)
				return math.clamp((v - minVal) / math.max(maxVal - minVal, 0.001), 0, 1)
			end

			local progress = make("Frame", {
				Name = "Progress",
				BackgroundColor3 = theme.Accent,
				BorderSizePixel = 0,
				Size = UDim2.new(pct(value), 0, 1, 0),
			}, bar)
			make("UICorner", { CornerRadius = UDim.new(1, 0) }, progress)

			local hit = mkHit(row, {
				Position = UDim2.new(0, 0, 1, -30),
				Size = UDim2.new(1, 0, 0, 30),
			})

			local function setValue(v, fire)
				local snap = minVal + math.floor((v - minVal) / increment + 0.5) * increment
				snap = math.clamp(snap, minVal, maxVal)
				if increment >= 1 and increment % 1 == 0 then
					snap = math.floor(snap + 0.5)
				else
					snap = tonumber(string.format("%.2f", snap))
				end
				value = snap
				progress.Size = UDim2.new(pct(value), 0, 1, 0)
				info.Text = tostring(value) .. suffix
				if fire then task.spawn(callback, value) end
			end

			local function moveSlide(input)
				local rel = math.clamp((input.Position.X - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1), 0, 1)
				setValue(minVal + (maxVal - minVal) * rel, true)
			end

			local held = false
			hit.InputBegan:Connect(function(input)
				if isClick(input) then
					held = true
					moveSlide(input)
				end
			end)
			UserInputService.InputEnded:Connect(function(input)
				if isClick(input) then held = false end
			end)
			UserInputService.InputChanged:Connect(function(input)
				if held and isMove(input) then moveSlide(input) end
			end)

			local api = { Instance = row }
			function api:Set(newVal) setValue(newVal, true) end
			return api
		end

		function tabApi:Input(inpOptions)
			inpOptions = inpOptions or {}
			local text = pick(inpOptions, { "title", "Title", "Name" }, "Input")
			local hint = pick(inpOptions, { "placeholder", "Placeholder", "PlaceholderText" }, "Input")
			local callback = pick(inpOptions, { "callback", "Callback" }, function() end)

			local row = mkRow("Input", 40)
			rowTitle(row, text, -170)

			local box = mkPill(row, "InputFrame")
			box.AnchorPoint = Vector2.new(1, 0.5)
			box.Position = UDim2.new(1, -10, 0.5, 0)
			box.Size = UDim2.new(0, 140, 0, 26)

			local tb = make("TextBox", {
				Name = "InputBox",
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				ClearTextOnFocus = false,
				FontFace = getFont(),
				PlaceholderColor3 = Color3.fromRGB(150, 150, 150),
				PlaceholderText = tostring(hint),
				Position = UDim2.new(0, 6, 0, 0),
				Size = UDim2.new(1, -12, 1, 0),
				Text = "",
				TextColor3 = Color3.fromRGB(240, 240, 240),
				TextSize = 13,
				TextXAlignment = Enum.TextXAlignment.Center,
				TextTruncate = Enum.TextTruncate.AtEnd,
			}, box)

			local clearAfter = pick(inpOptions, { "RemoveTextAfterFocusLost", "removeTextAfterFocusLost" }, false)
			tb.FocusLost:Connect(function(enter)
				local txt = tb.Text
				if clearAfter then tb.Text = "" end
				task.spawn(callback, txt, enter)
			end)

			local api = { Instance = row }
			function api:Set(newText) tb.Text = tostring(newText) end
			return api
		end

		function tabApi:Keybind(keyOptions)
			keyOptions = keyOptions or {}
			local text = pick(keyOptions, { "title", "Title", "Name" }, "Keybind")
			local curKey = pick(keyOptions, { "default", "Default", "CurrentKeybind" }, Enum.KeyCode.E)
			local callback = pick(keyOptions, { "callback", "Callback" }, function() end)
			if type(curKey) == "string" then
				curKey = Enum.KeyCode[curKey] or Enum.KeyCode.E
			end

			local row = mkRow("Keybind", 40)
			rowTitle(row, text, -130)

			local box = mkPill(row, "KeybindFrame")
			box.AnchorPoint = Vector2.new(1, 0.5)
			box.Position = UDim2.new(1, -10, 0.5, 0)
			box.Size = UDim2.new(0, 90, 0, 26)

			local btn = make("TextButton", {
				Name = "KeybindBox",
				AutoButtonColor = false,
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				FontFace = getFont(),
				Size = UDim2.new(1, 0, 1, 0),
				Text = curKey.Name,
				TextColor3 = Color3.fromRGB(240, 240, 240),
				TextSize = 13,
				TextTruncate = Enum.TextTruncate.AtEnd,
			}, box)

			local binding = false
			btn.MouseButton1Click:Connect(function()
				binding = true
				btn.Text = "..."
			end)

			UserInputService.InputBegan:Connect(function(input, gameProcessed)
				if binding then
					if input.UserInputType == Enum.UserInputType.Keyboard then
						binding = false
						if input.KeyCode ~= Enum.KeyCode.Escape then
							curKey = input.KeyCode
						end
						btn.Text = curKey.Name
					end
				elseif not gameProcessed and input.KeyCode == curKey then
					task.spawn(callback, curKey)
				end
			end)

			local api = { Instance = row }
			function api:Set(newKey)
				if type(newKey) == "string" then
					newKey = Enum.KeyCode[newKey] or curKey
				end
				curKey = newKey
				btn.Text = curKey.Name
			end
			return api
		end

		function tabApi:Dropdown(dropOptions)
			dropOptions = dropOptions or {}
			local text = pick(dropOptions, { "title", "Title", "Name" }, "Dropdown")
			local items = pick(dropOptions, { "options", "Options", "items", "Items" }, {})
			local current = pick(dropOptions, { "default", "Default", "CurrentOption" }, nil)
			if type(current) == "table" then current = current[1] end
			if current == nil then current = items[1] or "Select" end
			local callback = pick(dropOptions, { "callback", "Callback" }, function() end)

			local row = mkRow("Dropdown", 44)
			row.ClipsDescendants = true

			mkLabel(row, {
				Name = "Title",
				Position = UDim2.new(0, 14, 0, 0),
				Size = UDim2.new(0.5, -14, 0, 44),
				Text = tostring(text),
				TextTruncate = Enum.TextTruncate.AtEnd,
			})
			local selected = mkLabel(row, {
				Name = "Selected",
				AnchorPoint = Vector2.new(1, 0),
				Position = UDim2.new(1, -34, 0, 0),
				Size = UDim2.new(0.5, -40, 0, 44),
				Text = tostring(current),
				TextColor3 = Color3.fromRGB(150, 150, 150),
				TextTruncate = Enum.TextTruncate.AtEnd,
				TextXAlignment = Enum.TextXAlignment.Right,
			})
			local arrow = make("ImageLabel", {
				Name = "Arrow",
				AnchorPoint = Vector2.new(1, 0.5),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Image = "rbxassetid://11421095840",
				ImageColor3 = Color3.fromRGB(150, 150, 150),
				Position = UDim2.new(1, -10, 0, 22),
				ScaleType = Enum.ScaleType.Fit,
				Size = UDim2.new(0, 14, 0, 14),
			}, row)

			local header = mkHit(row, { Size = UDim2.new(1, 0, 0, 44) })

			local list = make("ScrollingFrame", {
				Name = "List",
				Active = true,
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				CanvasSize = UDim2.new(0, 0, 0, 0),
				Position = UDim2.new(0, 0, 0, 48),
				ScrollBarImageColor3 = Color3.fromRGB(240, 240, 240),
				ScrollBarImageTransparency = 0.7,
				ScrollBarThickness = 3,
				Size = UDim2.new(1, 0, 1, -54),
			}, row)
			make("UIListLayout", {
				HorizontalAlignment = Enum.HorizontalAlignment.Center,
				Padding = UDim.new(0, 5),
				SortOrder = Enum.SortOrder.LayoutOrder,
			}, list)

			local opened = false
			local function setOpen(state)
				opened = state
				local openH = 44 + math.clamp(#items * 39, 0, 140) + 10
				TweenService:Create(row, TweenInfo.new(0.2, Enum.EasingStyle.Quint), {
					Size = UDim2.new(1, 0, 0, opened and openH or 44),
				}):Play()
				arrow.Rotation = opened and 180 or 0
			end

			local function buildItems(optionList)
				for _, child in ipairs(list:GetChildren()) do
					if child:IsA("Frame") then child:Destroy() end
				end
				for i, opt in ipairs(optionList) do
					local o = make("Frame", {
						Name = "Option",
						BackgroundColor3 = theme.Secondary,
						BorderSizePixel = 0,
						LayoutOrder = i,
						Size = UDim2.new(1, -16, 0, 34),
					}, list)
					make("UICorner", { CornerRadius = UDim.new(0, 5) }, o)
					make("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = theme.ElementStroke }, o)
					mkLabel(o, {
						Name = "Title",
						Position = UDim2.new(0, 12, 0, 0),
						Size = UDim2.new(1, -24, 1, 0),
						Text = tostring(opt),
						TextTruncate = Enum.TextTruncate.AtEnd,
					})
					mkHit(o, { ZIndex = 6 }).MouseButton1Click:Connect(function()
						current = opt
						selected.Text = tostring(opt)
						setOpen(false)
						task.spawn(callback, opt)
					end)
				end
			end
			buildItems(items)

			header.MouseButton1Click:Connect(function()
				setOpen(not opened)
			end)

			local api = { Instance = row }
			function api:Set(val)
				if type(val) == "table" then val = val[1] end
				current = val
				selected.Text = tostring(val)
				task.spawn(callback, val)
			end
			function api:Refresh(newItems)
				items = newItems or {}
				buildItems(items)
			end
			return api
		end

		function tabApi:ColorPicker(cpOptions)
			cpOptions = cpOptions or {}
			local text = pick(cpOptions, { "title", "Title", "Name" }, "Color Picker")
			local curColor = pick(cpOptions, { "default", "Default", "Color" }, Color3.fromRGB(98, 255, 0))
			local callback = pick(cpOptions, { "callback", "Callback" }, function() end)

			local h, s, v = curColor:ToHSV()
			local rainbowOn = false

			local row = mkRow("ColorPicker", 120)
			mkLabel(row, {
				Name = "Title",
				Position = UDim2.new(0, 14, 0, 6),
				Size = UDim2.new(0, 200, 0, 24),
				Text = tostring(text),
				TextTruncate = Enum.TextTruncate.AtEnd,
			})

			local rgbRow = make("Frame", {
				Name = "RGB",
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Position = UDim2.new(0, 14, 0, 38),
				Size = UDim2.new(0, 170, 0, 26),
			}, row)
			make("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal,
				Padding = UDim.new(0, 6),
				SortOrder = Enum.SortOrder.LayoutOrder,
			}, rgbRow)

			local function rgbBox(letter, order)
				local frame = mkPill(rgbRow, letter .. "Input")
				frame.LayoutOrder = order
				frame.Size = UDim2.new(0, 52, 1, 0)
				return make("TextBox", {
					Name = "InputBox",
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					ClearTextOnFocus = false,
					FontFace = getFont(),
					PlaceholderColor3 = Color3.fromRGB(150, 150, 150),
					PlaceholderText = letter,
					Size = UDim2.new(1, 0, 1, 0),
					Text = "",
					TextColor3 = Color3.fromRGB(210, 210, 210),
					TextSize = 12,
				}, frame)
			end
			local RBox = rgbBox("R", 0)
			local GBox = rgbBox("G", 1)
			local BBox = rgbBox("B", 2)

			local wheel = make("Frame", {
				Name = "Color",
				AnchorPoint = Vector2.new(1, 0),
				BackgroundColor3 = Color3.fromRGB(255, 255, 255),
				BorderSizePixel = 0,
				ClipsDescendants = true,
				Position = UDim2.new(1, -40, 0, 10),
				Size = UDim2.new(0, 150, 0, 100),
			}, row)
			make("UICorner", { CornerRadius = UDim.new(0, 6) }, wheel)
			make("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = theme.ElementStroke }, wheel)

			local hues = {}
			for i = 0, 6 do
				local t = i / 6
				table.insert(hues, ColorSequenceKeypoint.new(t, Color3.fromHSV(1 - t, 1, 1)))
			end
			make("UIGradient", { Color = ColorSequence.new(hues) }, wheel)

			local satLayer = make("Frame", {
				Name = "Saturation",
				BackgroundColor3 = Color3.fromRGB(255, 255, 255),
				BorderSizePixel = 0,
				Size = UDim2.new(1, 0, 1, 0),
			}, wheel)
			make("UIGradient", {
				Rotation = 90,
				Transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 1),
					NumberSequenceKeypoint.new(1, 0),
				}),
			}, satLayer)

			local wheelDot = make("Frame", {
				Name = "SliderPoint",
				AnchorPoint = Vector2.new(0.5, 0.5),
				BackgroundColor3 = Color3.fromRGB(255, 255, 255),
				BorderSizePixel = 0,
				Size = UDim2.new(0, 10, 0, 10),
			}, wheel)
			make("UICorner", { CornerRadius = UDim.new(1, 0) }, wheelDot)
			make("UIStroke", { Color = Color3.fromRGB(0, 0, 0), Thickness = 1.5 }, wheelDot)

			local dark = make("Frame", {
				Name = "Darkness",
				AnchorPoint = Vector2.new(1, 0),
				BackgroundColor3 = Color3.fromHSV(h, s, 1),
				BorderSizePixel = 0,
				ClipsDescendants = true,
				Position = UDim2.new(1, -12, 0, 10),
				Size = UDim2.new(0, 18, 0, 100),
			}, row)
			make("UICorner", { CornerRadius = UDim.new(0, 6) }, dark)
			make("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = theme.ElementStroke }, dark)
			make("UIGradient", {
				Rotation = 90,
				Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(0, 0, 0)),
			}, dark)

			local darkDot = make("Frame", {
				Name = "SliderPoint",
				AnchorPoint = Vector2.new(0.5, 0.5),
				BackgroundColor3 = Color3.fromRGB(255, 255, 255),
				BorderSizePixel = 0,
				Size = UDim2.new(1, 0, 0, 3),
			}, dark)
			make("UIStroke", { Color = Color3.fromRGB(0, 0, 0), Thickness = 1 }, darkDot)

			local rbSw = mkPill(row, "Switch")
			rbSw.Position = UDim2.new(0, 14, 0, 84)
			rbSw.Size = UDim2.new(0, 36, 0, 18)
			make("UICorner", { CornerRadius = UDim.new(1, 0) }, rbSw)
			local rbDot = make("Frame", {
				Name = "Indicator",
				AnchorPoint = Vector2.new(0.5, 0.5),
				BackgroundColor3 = Color3.fromRGB(139, 139, 139),
				BackgroundTransparency = 0.75,
				BorderSizePixel = 0,
				Position = UDim2.new(0, 10, 0.5, 0),
				Size = UDim2.new(0, 12, 0, 12),
			}, rbSw)
			make("UICorner", { CornerRadius = UDim.new(1, 0) }, rbDot)
			mkLabel(row, {
				Name = "Rainbow",
				Position = UDim2.new(0, 58, 0, 82),
				Size = UDim2.new(0, 100, 0, 22),
				Text = "Rainbow",
			})
			local rbBtn = mkHit(row, {
				Position = UDim2.new(0, 14, 0, 80),
				Size = UDim2.new(0, 120, 0, 26),
			})

			local function sync(fire)
				curColor = Color3.fromHSV(h, s, v)
				dark.BackgroundColor3 = Color3.fromHSV(h, s, 1)
				wheelDot.Position = UDim2.new(1 - h, 0, 1 - s, 0)
				darkDot.Position = UDim2.new(0.5, 0, 1 - v, 0)
				RBox.Text = tostring(math.floor(curColor.R * 255 + 0.5))
				GBox.Text = tostring(math.floor(curColor.G * 255 + 0.5))
				BBox.Text = tostring(math.floor(curColor.B * 255 + 0.5))
				if fire then task.spawn(callback, curColor) end
			end
			sync(false)

			local dragWheel, dragDark = false, false

			local function moveWheel(input)
				local rx = math.clamp((input.Position.X - wheel.AbsolutePosition.X) / math.max(wheel.AbsoluteSize.X, 1), 0, 1)
				local ry = math.clamp((input.Position.Y - wheel.AbsolutePosition.Y) / math.max(wheel.AbsoluteSize.Y, 1), 0, 1)
				h = 1 - rx
				s = 1 - ry
				sync(true)
			end
			local function moveDark(input)
				local ry = math.clamp((input.Position.Y - dark.AbsolutePosition.Y) / math.max(dark.AbsoluteSize.Y, 1), 0, 1)
				v = 1 - ry
				sync(true)
			end

			wheel.InputBegan:Connect(function(input)
				if isClick(input) then
					dragWheel = true
					moveWheel(input)
				end
			end)
			dark.InputBegan:Connect(function(input)
				if isClick(input) then
					dragDark = true
					moveDark(input)
				end
			end)
			UserInputService.InputEnded:Connect(function(input)
				if isClick(input) then
					dragWheel = false
					dragDark = false
				end
			end)
			UserInputService.InputChanged:Connect(function(input)
				if isMove(input) then
					if dragWheel then moveWheel(input) end
					if dragDark then moveDark(input) end
				end
			end)

			local function onRgb()
				local r = math.clamp(tonumber(RBox.Text) or math.floor(curColor.R * 255 + 0.5), 0, 255)
				local g = math.clamp(tonumber(GBox.Text) or math.floor(curColor.G * 255 + 0.5), 0, 255)
				local b = math.clamp(tonumber(BBox.Text) or math.floor(curColor.B * 255 + 0.5), 0, 255)
				h, s, v = Color3.fromRGB(r, g, b):ToHSV()
				sync(true)
			end
			RBox.FocusLost:Connect(onRgb)
			GBox.FocusLost:Connect(onRgb)
			BBox.FocusLost:Connect(onRgb)

			rbBtn.MouseButton1Click:Connect(function()
				rainbowOn = not rainbowOn
				rbDot.BackgroundColor3 = rainbowOn and theme.Accent or Color3.fromRGB(139, 139, 139)
				rbDot.BackgroundTransparency = rainbowOn and 0 or 0.75
				rbDot.Position = rainbowOn and UDim2.new(1, -10, 0.5, 0) or UDim2.new(0, 10, 0.5, 0)
			end)

			local rainbowLoop = RunService.Heartbeat:Connect(function(dt)
				if rainbowOn and row.Parent then
					h = (h + dt * 0.25) % 1
					sync(true)
				end
			end)
			row.Destroying:Connect(function()
				rainbowLoop:Disconnect()
			end)

			local api = { Instance = row }
			function api:Set(newColor)
				h, s, v = newColor:ToHSV()
				sync(true)
			end
			return api
		end

		Library.Flags = Library.Flags or {}
		local function alias(newName, oldName, asTable)
			tabApi[newName] = function(self, o, ...)
				if type(o) ~= "table" then
					return tabApi[oldName](self, o, ...)
				end
				local flag = o.Flag
				local cb = o.Callback or o.callback or function() end
				local copy = {}
				for k, val in pairs(o) do copy[k] = val end
				copy.callback = nil
				copy.Callback = function(first, ...)
					local out = first
					if asTable then out = { first } end
					if flag then
						local fl = Library.Flags[flag] or {}
						fl.CurrentValue = out
						fl.CurrentOption = out
						Library.Flags[flag] = fl
					end
					return cb(out, ...)
				end
				local api = tabApi[oldName](self, copy)
				if flag then
					local fl = Library.Flags[flag] or {}
					if fl.CurrentValue == nil then
						fl.CurrentValue = o.CurrentValue or o.CurrentOption or o.CurrentKeybind or o.Color
						fl.CurrentOption = fl.CurrentValue
					end
					fl.Set = function(_, v) api:Set(v) end
					Library.Flags[flag] = fl
				end
				return api
			end
		end
		alias("CreateButton", "Button")
		alias("CreateToggle", "Toggle")
		alias("CreateSlider", "Slider")
		alias("CreateInput", "Input")
		alias("CreateKeybind", "Keybind")
		alias("CreateDropdown", "Dropdown", true)
		alias("CreateColorPicker", "ColorPicker")
		alias("CreateLabel", "Label")
		alias("CreateParagraph", "Paragraph")
		alias("CreateSection", "Section")
		alias("CreateDivider", "Divider")

		return tabApi
	end

	local notifId = 0
	function winApi:Notify(notifyOptions)
		notifyOptions = notifyOptions or {}
		local ntTitle = pick(notifyOptions, { "title", "Title" }, "Notification")
		local ntDesc = pick(notifyOptions, { "description", "Description", "Content" }, "")
		local duration = pick(notifyOptions, { "duration", "Duration" }, 5)
		local actions = pick(notifyOptions, { "actions", "Actions" }, {})
		if next(actions) ~= nil and actions[1] == nil then
			local list = {}
			for _, act in pairs(actions) do
				table.insert(list, act)
			end
			actions = list
		end

		notifId = notifId + 1
		local myId = notifId

		nTitle.Text = tostring(ntTitle)
		nDesc.Text = tostring(ntDesc)
		nTime.Text = tostring(duration)

		for _, child in ipairs(nActions:GetChildren()) do
			if child:IsA("TextButton") then child:Destroy() end
		end
		for i, act in ipairs(actions) do
			local name = act.title or act.Title or act.Name or "Action"
			local btn = make("TextButton", {
				Name = name,
				AutoButtonColor = false,
				BackgroundColor3 = Color3.fromRGB(230, 230, 230),
				BackgroundTransparency = 0.1,
				BorderSizePixel = 0,
				FontFace = getFont(),
				LayoutOrder = i,
				Size = UDim2.new(0, 80, 1, 0),
				Text = tostring(name),
				TextColor3 = Color3.fromRGB(0, 0, 0),
				TextSize = 13,
			}, nActions)
			make("UICorner", { CornerRadius = UDim.new(0, 6) }, btn)
			btn.MouseButton1Click:Connect(function()
				local cb = act.callback or act.Callback
				if cb then task.spawn(cb) end
				notifs.Visible = false
			end)
		end

		notifs.Visible = true

		if duration and duration > 0 then
			task.spawn(function()
				for i = duration, 1, -1 do
					if notifId ~= myId or not notifs.Visible then return end
					nTime.Text = tostring(i)
					task.wait(1)
				end
				if notifId == myId then
					notifs.Visible = false
				end
			end)
		end
	end

	function winApi:Destroy()
		gui:Destroy()
	end

	return winApi
end

return Library
