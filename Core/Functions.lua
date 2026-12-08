--[[

	Shell Interface
	by The Aequalis Team

     hashtag | Designing + Programming
  iDatastores| Programming
  Transmittus| Programming

]]

local CG = game:GetService("CoreGui")
local int = Instance.new()
local themes = {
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
  Redwood = Color3.fromRGB(120, 65, 55),,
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
local function(Window)
    
local Library_Main_Notifications = Instance.new("Frame", UI_Library_Main);
Library_Main_Notifications["BackgroundColor3"] = Color3.fromRGB(0, 0, 0);
Library_Main_Notifications["BackgroundTransparency"] = 0.2;
Library_Main_Notifications["BorderColor3"] = Color3.fromRGB(0, 0, 0);
Library_Main_Notifications["BorderSizePixel"] = 0;
Library_Main_Notifications["Name"] = [[Notifications]];
Library_Main_Notifications["Size"] = UDim2.new(1, 0, 1, 0);
Library_Main_Notifications["Visible"] = false;
Library_Main_Notifications["ZIndex"] = 99;

local Main_Notifications_UIStroke = Instance.new("UIStroke", Library_Main_Notifications);
Main_Notifications_UIStroke["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border;
Main_Notifications_UIStroke["Color"] = Color3.fromRGB(60, 60, 60);
Main_Notifications_UIStroke["Thickness"] = 1.25;

local Main_Notifications_Template = Instance.new("Frame", Library_Main_Notifications);
Main_Notifications_Template["AnchorPoint"] = Vector2.new(0.5, 0.5);
Main_Notifications_Template["BackgroundColor3"] = Color3.fromRGB(16, 16, 16);
Main_Notifications_Template["BackgroundTransparency"] = 0.5;
Main_Notifications_Template["BorderColor3"] = Color3.fromRGB(0, 0, 0);
Main_Notifications_Template["BorderSizePixel"] = 0;
Main_Notifications_Template["Name"] = [[Template]];
Main_Notifications_Template["Position"] = UDim2.new(0.5, 0, 0.5, 0);
Main_Notifications_Template["Size"] = UDim2.new(0, 288, 0, 166);

local Notifications_Template_Actions = Instance.new("ScrollingFrame", Main_Notifications_Template);
Notifications_Template_Actions["Active"] = true;
Notifications_Template_Actions["AutomaticCanvasSize"] = Enum.AutomaticSize.X;
Notifications_Template_Actions["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
Notifications_Template_Actions["BackgroundTransparency"] = 1;
Notifications_Template_Actions["BorderColor3"] = Color3.fromRGB(27, 42, 53);
Notifications_Template_Actions["BorderSizePixel"] = 0;
Notifications_Template_Actions["CanvasSize"] = UDim2.new(0, 0, 0, 0);
Notifications_Template_Actions["Name"] = [[Actions]];
Notifications_Template_Actions["Position"] = UDim2.new(0.02969, 0, 0.76378, 0);
Notifications_Template_Actions["ScrollBarImageColor3"] = Color3.fromRGB(0, 0, 0);
Notifications_Template_Actions["ScrollBarImageTransparency"] = 1;
Notifications_Template_Actions["ScrollBarThickness"] = 0;
Notifications_Template_Actions["ScrollingDirection"] = Enum.ScrollingDirection.X;
Notifications_Template_Actions["Size"] = UDim2.new(0, 268, 0, 22);
Notifications_Template_Actions["ZIndex"] = 105;

local Template_Actions_ButtonTemplate = Instance.new("TextButton", Notifications_Template_Actions);
Template_Actions_ButtonTemplate["AutoButtonColor"] = false;
Template_Actions_ButtonTemplate["BackgroundColor3"] = Color3.fromRGB(230, 230, 230);
Template_Actions_ButtonTemplate["BackgroundTransparency"] = 0.2;
Template_Actions_ButtonTemplate["BorderColor3"] = Color3.fromRGB(8, 12, 15);
Template_Actions_ButtonTemplate["BorderSizePixel"] = 0;
Template_Actions_ButtonTemplate["FontFace"] = Font.new([[rbxassetid://12187365364]], Enum.FontWeight.Medium, Enum.FontStyle.Normal);
Template_Actions_ButtonTemplate["Name"] = [[ButtonTemplate]];
Template_Actions_ButtonTemplate["Position"] = UDim2.new(0, 0, -0.14286, 0);
Template_Actions_ButtonTemplate["RichText"] = true;
Template_Actions_ButtonTemplate["Size"] = UDim2.new(0, 80, 1, 0);
Template_Actions_ButtonTemplate["Text"] = [[Contact]];
Template_Actions_ButtonTemplate["TextColor3"] = Color3.fromRGB(0, 0, 0);
Template_Actions_ButtonTemplate["TextSize"] = 14;
Template_Actions_ButtonTemplate["TextWrapped"] = true;
Template_Actions_ButtonTemplate["ZIndex"] = 106;

local Actions_ButtonTemplate_UICorner = Instance.new("UICorner", Template_Actions_ButtonTemplate);
Actions_ButtonTemplate_UICorner["CornerRadius"] = UDim.new(0, 6);

local Template_Actions_UIListLayout = Instance.new("UIListLayout", Notifications_Template_Actions);
Template_Actions_UIListLayout["FillDirection"] = Enum.FillDirection.Horizontal;
Template_Actions_UIListLayout["HorizontalAlignment"] = Enum.HorizontalAlignment.Center;
Template_Actions_UIListLayout["Padding"] = UDim.new(0, 5);
Template_Actions_UIListLayout["SortOrder"] = Enum.SortOrder.LayoutOrder;

local Notifications_Template_Title = Instance.new("TextLabel", Main_Notifications_Template);
Notifications_Template_Title["AnchorPoint"] = Vector2.new(0.5, 0.5);
Notifications_Template_Title["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
Notifications_Template_Title["BackgroundTransparency"] = 1;
Notifications_Template_Title["BorderColor3"] = Color3.fromRGB(27, 42, 53);
Notifications_Template_Title["BorderSizePixel"] = 0;
Notifications_Template_Title["FontFace"] = Font.new([[rbxassetid://12187365364]], Enum.FontWeight.Medium, Enum.FontStyle.Normal);
Notifications_Template_Title["Name"] = [[Title]];
Notifications_Template_Title["Position"] = UDim2.new(0, 144, 0, 27);
Notifications_Template_Title["RichText"] = true;
Notifications_Template_Title["Size"] = UDim2.new(0, 238, 0, 15);
Notifications_Template_Title["Text"] = [[This Feature Is W.I.P]];
Notifications_Template_Title["TextColor3"] = Color3.fromRGB(240, 240, 240);
Notifications_Template_Title["TextScaled"] = true;
Notifications_Template_Title["TextSize"] = 14;
Notifications_Template_Title["TextWrapped"] = true;
Notifications_Template_Title["ZIndex"] = 105;

local Notifications_Template_UICorner = Instance.new("UICorner", Main_Notifications_Template);

local Notifications_Template_UIStroke = Instance.new("UIStroke", Main_Notifications_Template);
Notifications_Template_UIStroke["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border;
Notifications_Template_UIStroke["Color"] = Color3.fromRGB(60, 60, 60);
Notifications_Template_UIStroke["Thickness"] = 1.25;

local Notifications_Template_Description = Instance.new("TextLabel", Main_Notifications_Template);
Notifications_Template_Description["AnchorPoint"] = Vector2.new(0.5, 0.5);
Notifications_Template_Description["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
Notifications_Template_Description["BackgroundTransparency"] = 1;
Notifications_Template_Description["BorderColor3"] = Color3.fromRGB(27, 42, 53);
Notifications_Template_Description["BorderSizePixel"] = 0;
Notifications_Template_Description["FontFace"] = Font.new([[rbxassetid://12187365364]], Enum.FontWeight.Medium, Enum.FontStyle.Normal);
Notifications_Template_Description["Name"] = [[Description]];
Notifications_Template_Description["Position"] = UDim2.new(0, 144, 0, 78);
Notifications_Template_Description["RichText"] = true;
Notifications_Template_Description["Size"] = UDim2.new(0, 244, 0, 70);
Notifications_Template_Description["Text"] = [[This feature is still in progress do you wish to continue]];
Notifications_Template_Description["TextColor3"] = Color3.fromRGB(240, 240, 240);
Notifications_Template_Description["TextSize"] = 14;
Notifications_Template_Description["TextTransparency"] = 0.2;
Notifications_Template_Description["TextWrapped"] = true;
Notifications_Template_Description["TextYAlignment"] = Enum.TextYAlignment.Top;
Notifications_Template_Description["ZIndex"] = 105;

local Notifications_Template_Duration = Instance.new("TextLabel", Main_Notifications_Template);
Notifications_Template_Duration["AnchorPoint"] = Vector2.new(0.5, 0.5);
Notifications_Template_Duration["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
Notifications_Template_Duration["BackgroundTransparency"] = 1;
Notifications_Template_Duration["BorderColor3"] = Color3.fromRGB(27, 42, 53);
Notifications_Template_Duration["BorderSizePixel"] = 0;
Notifications_Template_Duration["FontFace"] = Font.new([[rbxassetid://12187365364]], Enum.FontWeight.Medium, Enum.FontStyle.Normal);
Notifications_Template_Duration["Name"] = [[Duration]];
Notifications_Template_Duration["Position"] = UDim2.new(0, 270, 0, 17);
Notifications_Template_Duration["RichText"] = true;
Notifications_Template_Duration["Size"] = UDim2.new(0, 21, 0, 15);
Notifications_Template_Duration["Text"] = [[5]];
Notifications_Template_Duration["TextColor3"] = Color3.fromRGB(240, 240, 240);
Notifications_Template_Duration["TextSize"] = 14;
Notifications_Template_Duration["TextWrapped"] = true;
Notifications_Template_Duration["ZIndex"] = 105;

local Main_Notifications_UICorner = Instance.new("UICorner", Library_Main_Notifications);

local Library_Main_SideBar = Instance.new("Frame", UI_Library_Main);
Library_Main_SideBar["BackgroundColor3"] = Color3.fromRGB(22, 22, 22);
Library_Main_SideBar["BackgroundTransparency"] = 0.9;
Library_Main_SideBar["BorderColor3"] = Color3.fromRGB(0, 0, 0);
Library_Main_SideBar["BorderSizePixel"] = 0;
Library_Main_SideBar["ClipsDescendants"] = true;
Library_Main_SideBar["Name"] = [[SideBar]];
Library_Main_SideBar["Position"] = UDim2.new(-0, 0, 0, 0);
Library_Main_SideBar["Size"] = UDim2.new(0, 55, 1, 0);

local Main_SideBar_NameText = Instance.new("TextLabel", Library_Main_SideBar);
Main_SideBar_NameText["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
Main_SideBar_NameText["BackgroundTransparency"] = 1;
Main_SideBar_NameText["BorderColor3"] = Color3.fromRGB(0, 0, 0);
Main_SideBar_NameText["BorderSizePixel"] = 0;
Main_SideBar_NameText["ClipsDescendants"] = true;
Main_SideBar_NameText["FontFace"] = Font.new([[rbxassetid://12187365364]], Enum.FontWeight.Medium, Enum.FontStyle.Normal);
Main_SideBar_NameText["Name"] = [[NameText]];
Main_SideBar_NameText["Position"] = UDim2.new(0, 55, 0, 12);
Main_SideBar_NameText["RichText"] = true;
Main_SideBar_NameText["Size"] = UDim2.new(0, 86, 0, 30);
Main_SideBar_NameText["Text"] = [[Cat Hub]];
Main_SideBar_NameText["TextColor3"] = Color3.fromRGB(255, 255, 255);
Main_SideBar_NameText["TextSize"] = 14;
Main_SideBar_NameText["TextXAlignment"] = Enum.TextXAlignment.Left;

local Main_SideBar_MinimizeText = Instance.new("TextLabel", Library_Main_SideBar);
Main_SideBar_MinimizeText["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
Main_SideBar_MinimizeText["BackgroundTransparency"] = 1;
Main_SideBar_MinimizeText["BorderColor3"] = Color3.fromRGB(0, 0, 0);
Main_SideBar_MinimizeText["BorderSizePixel"] = 0;
Main_SideBar_MinimizeText["ClipsDescendants"] = true;
Main_SideBar_MinimizeText["FontFace"] = Font.new([[rbxassetid://12187365364]], Enum.FontWeight.Medium, Enum.FontStyle.Normal);
Main_SideBar_MinimizeText["Name"] = [[MinimizeText]];
Main_SideBar_MinimizeText["Position"] = UDim2.new(0, 55, 0, 296);
Main_SideBar_MinimizeText["RichText"] = true;
Main_SideBar_MinimizeText["Size"] = UDim2.new(0, 86, 0, 30);
Main_SideBar_MinimizeText["Text"] = [[Minimize]];
Main_SideBar_MinimizeText["TextColor3"] = Color3.fromRGB(255, 255, 255);
Main_SideBar_MinimizeText["TextSize"] = 14;
Main_SideBar_MinimizeText["TextXAlignment"] = Enum.TextXAlignment.Left;

local Main_SideBar_Icon = Instance.new("ImageLabel", Library_Main_SideBar);
Main_SideBar_Icon["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
Main_SideBar_Icon["BackgroundTransparency"] = 1;
Main_SideBar_Icon["BorderColor3"] = Color3.fromRGB(0, 0, 0);
Main_SideBar_Icon["BorderSizePixel"] = 0;
Main_SideBar_Icon["Image"] = [[rbxassetid://91130682947648]];
Main_SideBar_Icon["Name"] = [[Icon]];
Main_SideBar_Icon["Position"] = UDim2.new(0, -2, 0, -5);
Main_SideBar_Icon["Size"] = UDim2.new(0, 57, 0, 63);

local Main_SideBar_Divider = Instance.new("Frame", Library_Main_SideBar);
Main_SideBar_Divider["BackgroundColor3"] = Color3.fromRGB(60, 60, 60);
Main_SideBar_Divider["BorderColor3"] = Color3.fromRGB(0, 0, 0);
Main_SideBar_Divider["BorderSizePixel"] = 0;
Main_SideBar_Divider["Name"] = [[Divider]];
Main_SideBar_Divider["Position"] = UDim2.new(0, 0, 0.165, 0);
Main_SideBar_Divider["Size"] = UDim2.new(0, 58, 0, 1);
end)	
