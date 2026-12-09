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
	Eucalyptus = Color3.fromRGB(115, 155, 135),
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
