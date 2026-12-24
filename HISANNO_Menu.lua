--[[
	HISANNO Menu v5: телефон и ПК (improved + Code Sniper)

	КАРТИНКИ (папка workspace/HISANNO, создаётся при первом запуске)
	  logo.png   круглый логотип H
	  pill.png   пилюля, в которую сворачивается меню
	  photo.png  твоё фото на фон (можно .jpg)

	КНОПКИ
	  —  свернуть в пилюлю        ✕  оставить только логотип H
	  Нажми пилюлю или логотип, чтобы открыть. Значок Discord копирует ссылку.
]]

local CONFIG = {
	Title = "HISANNO",
	Subtitle = "hisannoxyz",
	Discord = "discord.gg/qDYTj6ykD",
	Folder = "HISANNO",
	PhotoId = "", -- ID картинки, если не хочешь класть файлы в папку
	LogoId = "",
	PillId = "",
}

-- СВОИ ФУНКЦИИ подключай здесь. Имя = id переключателя. Пример:
-- function Logic.traderAuto(enabled) print("Brainrot Trader:", enabled) end
local Logic = {}

-- Сервисы -------------------------------------------------------------------
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local TextChatService = game:GetService("TextChatService")
local TextService = game:GetService("TextService")
local Lighting = game:GetService("Lighting")
local StarterGui = game:GetService("StarterGui")
local MarketplaceService = game:GetService("MarketplaceService")
local LP = Players.LocalPlayer

local env = (getgenv and getgenv()) or _G
if env.HISANNO_Close then pcall(env.HISANNO_Close) end

-- Цвета и темы --------------------------------------------------------------
local WHITE = Color3.fromRGB(245, 245, 248)
local DIM = Color3.fromRGB(170, 170, 184)
local OFF = Color3.fromRGB(58, 58, 70)
local CARD = Color3.fromRGB(12, 12, 17)
local DARK = Color3.fromRGB(6, 6, 9)

local THEMES = {
	{ name = "Silver", color = Color3.fromRGB(224, 223, 234), on = Color3.fromRGB(10, 10, 14), mark = "✦", font = Enum.Font.GothamBlack },
	{ name = "Violet", color = Color3.fromRGB(150, 104, 255), on = WHITE, mark = "✧", font = Enum.Font.GothamBlack },
	{ name = "Ice", color = Color3.fromRGB(112, 208, 255), on = Color3.fromRGB(6, 22, 34), mark = "❄", font = Enum.Font.Michroma },
	{ name = "Mint", color = Color3.fromRGB(96, 226, 170), on = Color3.fromRGB(5, 28, 18), mark = "✿", font = Enum.Font.FredokaOne },
	{ name = "Halloween", color = Color3.fromRGB(255, 134, 32), on = Color3.fromRGB(28, 10, 0), mark = "🎃", font = Enum.Font.Creepster },
}

-- Файлы ---------------------------------------------------------------------
local canSave = writefile and readfile and isfile
local SETTINGS = CONFIG.Folder .. "/settings.json"
local CONFIGS = CONFIG.Folder .. "/configs.json"

pcall(function()
	if makefolder and isfolder and not isfolder(CONFIG.Folder) then
		makefolder(CONFIG.Folder)
	end
end)

local function readJson(path)
	local ok, data = pcall(function()
		if canSave and isfile(path) then return HttpService:JSONDecode(readfile(path)) end
		return nil
	end)
	if ok and type(data) == "table" then return data end
	return {}
end

local function writeJson(path, data)
	if not canSave then return end
	pcall(function() writefile(path, HttpService:JSONEncode(data)) end)
end

local Flags = readJson(SETTINGS)
local Configs = readJson(CONFIGS)

local saving = false
local function save()
	if saving then return end
	saving = true
	task.delay(0.5, function()
		saving = false
		writeJson(SETTINGS, Flags)
	end)
end

local function findImage(id, fileName)
	if id ~= "" then
		if string.match(id, "^%d+$") then
			return "rbxthumb://type=Asset&id=" .. id .. "&w=420&h=420"
		end
		return id
	end
	local getter = getcustomasset or getsynasset
	if not (getter and isfile) then return "" end
	for _, ext in ipairs({ "png", "jpg", "jpeg" }) do
		local path = CONFIG.Folder .. "/" .. fileName .. "." .. ext
		local ok, result = pcall(function()
			if isfile(path) then return getter(path) end
			return nil
		end)
		if ok and result then return result end
	end
	return ""
end

-- Помощники -----------------------------------------------------------------
local theme = THEMES[1]
for _, item in ipairs(THEMES) do
	if item.name == Flags.theme then theme = item end
end

local painters = {} -- всё, что перекрашивается при смене темы
local function paint(fn)
	table.insert(painters, fn)
	fn()
end

local connections = {}
local function connect(signal, fn)
	table.insert(connections, signal:Connect(fn))
end

local function new(class, props, children)
	local object = Instance.new(class)
	if object:IsA("GuiObject") then object.BorderSizePixel = 0 end
	if object:IsA("GuiButton") then object.AutoButtonColor = false end
	local parent = nil
	for key, value in pairs(props or {}) do
		if key == "Parent" then parent = value else object[key] = value end
	end
	for _, child in ipairs(children or {}) do child.Parent = object end
	if parent then object.Parent = parent end
	return object
end

local function corner(radius) -- 0 = полностью круглый
	return new("UICorner", { CornerRadius = radius == 0 and UDim.new(1, 0) or UDim.new(0, radius) })
end

local function stroke(parent, color, thickness)
	return new("UIStroke", { Color = color, Thickness = thickness, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = parent })
end

local function list(gap, horizontal)
	return new("UIListLayout", {
		Padding = UDim.new(0, gap), SortOrder = Enum.SortOrder.LayoutOrder,
		FillDirection = horizontal and Enum.FillDirection.Horizontal or Enum.FillDirection.Vertical,
	})
end

local function text(parent, str, size, color, props)
	local label = new("TextLabel", {
		BackgroundTransparency = 1, Text = str, TextSize = size, TextColor3 = color,
		Font = Enum.Font.GothamMedium, TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
	})
	for key, value in pairs(props) do label[key] = value end
	label.Parent = parent
	return label
end

local function button(parent, str, radius, props)
	local object = new("TextButton", {
		Text = str, TextSize = 11, TextColor3 = WHITE,
		Font = Enum.Font.GothamBold, BackgroundColor3 = OFF,
	}, { corner(radius) })
	for key, value in pairs(props) do object[key] = value end
	object.Parent = parent
	return object
end

local function panel(parent, radius, props)
	local frame = new("Frame", props, { corner(radius) })
	frame.Parent = parent
	return frame
end

local function card(parent, height)
	return panel(parent, 13, { Size = UDim2.new(1, -8, 0, height), BackgroundColor3 = CARD, BackgroundTransparency = 0.26 })
end

local function tween(object, props, time, style)
	local info = TweenInfo.new(time or 0.2, style or Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	TweenService:Create(object, info, props):Play()
end

local function clockText(seconds)
	if seconds >= 3600 then
		return string.format("%d:%02d:%02d", math.floor(seconds / 3600), math.floor(seconds / 60) % 60, seconds % 60)
	end
	return string.format("%02d:%02d", math.floor(seconds / 60), seconds % 60)
end

-- Перетаскивание мышью и пальцем
local function drag(handle, onStart, onMove, onEnd)
	local active = nil
	local function same(input, mouseType)
		return input == active
			or (active.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == mouseType)
	end
	connect(handle.InputBegan, function(input)
		local kind = input.UserInputType
		if kind == Enum.UserInputType.MouseButton1 or kind == Enum.UserInputType.Touch then
			active = input
			onStart(input)
		end
	end)
	connect(UIS.InputChanged, function(input)
		if active and same(input, Enum.UserInputType.MouseMovement) then onMove(input) end
	end)
	connect(UIS.InputEnded, function(input)
		if active and same(input, Enum.UserInputType.MouseButton1) then
			active = nil
			if onEnd then onEnd() end
		end
	end)
end

-- Значки: {x, y, ширина, высота, скругление, заливка} -----------------------
local SHAPES = {
	home = { {2,2,7,7,2}, {11,2,7,7,2}, {2,11,7,7,2}, {11,11,7,7,2} },
	crown = { {2,4,3,3,0,true}, {8,1,4,4,0,true}, {15,4,3,3,0,true}, {3,8,2,5,1,true}, {9,6,2,7,1,true}, {15,8,2,5,1,true}, {3,12,14,6,2} },
	dots = { {2,2,6,6,0}, {12,2,6,6,0}, {2,12,6,6,0}, {12,12,6,6,0,true} },
	server = { {2,2,16,7,2}, {2,11,16,7,2}, {5,5,2,2,0,true}, {5,14,2,2,0,true}, {10,5,5,2,1,true}, {10,14,5,2,1,true} },
	chat = { {2,3,16,11,4}, {5,14,3,4,1,true}, {6,8,2,2,0,true}, {9,8,2,2,0,true}, {12,8,2,2,0,true} },
	sliders = { {2,4,16,2,1,true}, {2,9,16,2,1,true}, {2,14,16,2,1,true}, {11,2,6,6,0,true}, {4,7,6,6,0,true}, {9,12,6,6,0,true} },
	disk = { {2,2,16,16,3}, {6,2,8,6,1,true}, {5,11,10,6,1} },
	clock = { {2,2,16,16,0}, {9,5,2,6,1,true}, {9,9,6,2,1,true} },
	eye = { {2,5,16,10,0}, {7,7,6,6,0,true} },
	screen = { {2,3,16,11,2}, {8,15,4,2,1,true}, {6,17,8,2,1,true} },
	key = { {2,6,8,8,0}, {9,9,9,2,1,true}, {14,11,2,4,1,true} },
	bell = { {5,2,10,12,5}, {2,14,16,2,1,true}, {8,17,4,2,1,true} },
	bag = { {7,2,6,8,3}, {3,7,14,11,3} },
	minus = { {4,9,12,2,1,true} },
}

local function tint(holder, color)
	for _, item in ipairs(holder:GetDescendants()) do
		if item:IsA("UIStroke") then
			item.Color = color
		elseif item:IsA("Frame") then
			item.BackgroundColor3 = color
		end
	end
end

local function icon(parent, name, x, y)
	local holder = new("Frame", { Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(20, 20), BackgroundTransparency = 1 })
	for _, s in ipairs(SHAPES[name]) do
		local part = panel(holder, s[5], {
			Position = UDim2.fromOffset(s[1], s[2]), Size = UDim2.fromOffset(s[3], s[4]),
			BackgroundColor3 = WHITE, BackgroundTransparency = s[6] and 0 or 1,
		})
		if not s[6] then stroke(part, WHITE, 1.5) end
	end
	holder.Parent = parent
	return holder
end

-- Окно ----------------------------------------------------------------------
local root = nil
pcall(function() root = gethui and gethui() end)
root = root or LP:WaitForChild("PlayerGui")
local old = root:FindFirstChild("HISANNO_Menu")
if old then old:Destroy() end

local W, H = 620, 380
local gui = new("ScreenGui", {
	Name = "HISANNO_Menu", ResetOnSpawn = false, IgnoreGuiInset = true,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 100, Parent = root,
})

local rims = {} -- блестящие хромовые рамки
local function chrome(parent, thickness)
	local line = stroke(parent, WHITE, thickness)
	local gradient = new("UIGradient", {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, WHITE),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(70, 70, 82)),
			ColorSequenceKeypoint.new(1, WHITE),
		}),
		Parent = line,
	})
	table.insert(rims, gradient)
	paint(function() line.Color = theme.color end)
end

local main = panel(gui, 18, {
	AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromOffset(W, H), BackgroundColor3 = DARK, ClipsDescendants = true, Active = true,
})
local mainScale = new("UIScale", { Parent = main })
chrome(main, 1.6)

local userScale, baseScale = 1, 1
local extraScales = {} -- пилюля, логотип, уведомления
local function fit()
	local view = gui.AbsoluteSize
	if view.X < 1 or view.Y < 1 then return end
	local base = math.min(view.X * 0.86 / W, view.Y * 0.88 / H, 1.3)
	baseScale = math.min(base * userScale, view.X * 0.98 / W, view.Y * 0.98 / H)
	mainScale.Scale = baseScale
	for _, item in ipairs(extraScales) do item.Scale = baseScale end
end
connect(gui:GetPropertyChangedSignal("AbsoluteSize"), fit)

local function scaleFor(frame)
	local item = new("UIScale", { Parent = frame })
	table.insert(extraScales, item)
	return item
end

local photo = findImage(CONFIG.PhotoId, "photo")
local logo = findImage(CONFIG.LogoId, "logo")
local pillImage = findImage(CONFIG.PillId, "pill")

if photo ~= "" then
	new("ImageLabel", {
		Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Image = photo,
		ScaleType = Enum.ScaleType.Crop, ZIndex = 1, Parent = main,
	}, { corner(18) })
end
local shade = panel(main, 18, { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), ZIndex = 2 })
new("UIGradient", { Transparency = NumberSequence.new(0, 0.45), Parent = shade })

local function makeLogo(holder, size)
	if logo ~= "" then
		new("ImageLabel", {
			Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Image = logo,
			ScaleType = Enum.ScaleType.Crop, Parent = holder,
		}, { corner(0) })
	else
		text(holder, "H", size, WHITE, { Size = UDim2.fromScale(1, 1), Font = Enum.Font.GothamBlack, TextXAlignment = Enum.TextXAlignment.Center })
		text(holder, "✦", size * 0.5, WHITE, { Position = UDim2.fromScale(0.64, 0.1), Size = UDim2.fromScale(0.28, 0.28), TextXAlignment = Enum.TextXAlignment.Center })
	end
	local ring = stroke(holder, WHITE, 2)
	paint(function()
		ring.Color = theme.color
		-- особая рамка: на Silver у картинки уже есть свой ободок
		ring.Transparency = (logo ~= "" and theme.name == "Silver") and 1 or 0
	end)
end

-- содержимое пилюли 300x65: твоя картинка или нарисованный вариант
local function makeBanner(holder, zoom)
	local inner = new("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(300, 65), BackgroundTransparency = 1, Parent = holder,
	})
	if zoom then new("UIScale", { Scale = zoom, Parent = inner }) end
	if pillImage ~= "" then
		new("ImageLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Image = pillImage, ScaleType = Enum.ScaleType.Fit, Parent = inner })
		return
	end
	local body = panel(inner, 0, { Size = UDim2.fromScale(1, 1), BackgroundColor3 = DARK })
	chrome(body, 2)
	makeLogo(panel(body, 0, { Position = UDim2.fromOffset(8, 8), Size = UDim2.fromOffset(49, 49), BackgroundColor3 = DARK }), 24)
	panel(body, 1, { Position = UDim2.fromOffset(68, 14), Size = UDim2.fromOffset(1, 37), BackgroundColor3 = DIM })
	panel(body, 1, { Position = UDim2.fromOffset(242, 14), Size = UDim2.fromOffset(1, 37), BackgroundColor3 = DIM })
	text(body, CONFIG.Title, 18, WHITE, { Position = UDim2.fromOffset(79, 10), Size = UDim2.fromOffset(130, 23), Font = Enum.Font.GothamBlack })
	text(body, CONFIG.Discord, 12, DIM, { Position = UDim2.fromOffset(79, 35), Size = UDim2.fromOffset(160, 18) })
	text(body, "✦", 14, WHITE, { Position = UDim2.fromOffset(214, 6), Size = UDim2.fromOffset(16, 16) })
	icon(body, "chat", 259, 22)
end

-- Уведомления (видны и при свёрнутом меню) ----------------------------------
local toastBox = panel(gui, 0, { AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -16), Size = UDim2.fromOffset(300, 34), BackgroundColor3 = DARK, Visible = false, ZIndex = 20 })
chrome(toastBox, 1)
scaleFor(toastBox)
local toastText = text(toastBox, "", 11, WHITE, { Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -20, 1, 0), TextXAlignment = Enum.TextXAlignment.Center })
local toastNumber = 0
local function toast(message, important)
	if not important and Flags.notifications == false then return end
	toastNumber = toastNumber + 1
	local mine = toastNumber
	toastText.Text = message
	toastBox.Visible = true
	task.delay(2.2, function()
		if mine == toastNumber then toastBox.Visible = false end
	end)
end

local function copy(value, message)
	local ok = pcall(function() (setclipboard or toclipboard)(value) end)
	toast(ok and message or value, true)
end
local function copyDiscord() copy("https://" .. CONFIG.Discord, "Ссылка Discord скопирована") end

-- Шапка ---------------------------------------------------------------------
local top = new("Frame", { Size = UDim2.new(1, 0, 0, 52), BackgroundTransparency = 1, Active = true, ZIndex = 3, Parent = main })
makeLogo(panel(top, 0, { Position = UDim2.fromOffset(11, 8), Size = UDim2.fromOffset(38, 38), BackgroundColor3 = DARK }), 19)
local titleLabel = text(top, CONFIG.Title, 15, WHITE, { Position = UDim2.fromOffset(57, 10), Size = UDim2.fromOffset(100, 19) })
local markLabel = text(top, "✦", 12, WHITE, { Position = UDim2.fromOffset(147, 4), Size = UDim2.fromOffset(16, 16) })
text(top, CONFIG.Subtitle, 10, DIM, { Position = UDim2.fromOffset(57, 30), Size = UDim2.fromOffset(100, 13) })
local pageTitle = text(top, "", 15, WHITE, { Position = UDim2.fromOffset(170, 0), Size = UDim2.fromOffset(150, 52) })
paint(function()
	titleLabel.Font = theme.font
	pageTitle.Font = theme.font
	markLabel.Text = theme.mark
	markLabel.TextColor3 = theme.color
end)

local function chip(x, width)
	local holder = panel(top, 0, { Position = UDim2.new(1, x, 0, 13), Size = UDim2.fromOffset(width, 26), BackgroundColor3 = DARK, BackgroundTransparency = 0.3 })
	return text(holder, "", 11, WHITE, { Size = UDim2.fromScale(1, 1), TextXAlignment = Enum.TextXAlignment.Center })
end
local countText = chip(-286, 60)
local perfText = chip(-220, 104)
countText.Text = "0 вкл"
perfText.Text = "FPS"

local function topButton(x, name)
	return button(top, "", 9, { Name = name, Position = UDim2.new(1, x, 0, 11), Size = UDim2.fromOffset(30, 30), BackgroundColor3 = DARK, BackgroundTransparency = 0.3, TextSize = 15 })
end
local bellButton, minButton, closeButton = topButton(-110, "Bell"), topButton(-76, "Minimize"), topButton(-42, "Close")
local bellIcon = icon(bellButton, "bell", 5, 5)
icon(minButton, "minus", 5, 5)
closeButton.Text = "✕"

-- Боковая панель с группами -------------------------------------------------
local side = panel(main, 14, { Position = UDim2.fromOffset(8, 54), Size = UDim2.new(0, 140, 1, -62), BackgroundColor3 = DARK, BackgroundTransparency = 0.3, ZIndex = 3 })
local nav = new("ScrollingFrame", {
	Position = UDim2.fromOffset(6, 6), Size = UDim2.new(1, -12, 1, -12), BackgroundTransparency = 1,
	ScrollBarThickness = 0, ScrollingDirection = Enum.ScrollingDirection.Y,
	CanvasSize = UDim2.fromOffset(0, 284), Parent = side,
}, { list(2) })
local content = new("Frame", { Position = UDim2.fromOffset(156, 54), Size = UDim2.new(1, -164, 1, -62), BackgroundTransparency = 1, ZIndex = 3, Parent = main })

local pages, current, navOrder = {}, nil, 0

local function group(title)
	navOrder = navOrder + 1
	text(nav, "  " .. title, 10, DIM, { Size = UDim2.new(1, 0, 0, 18), LayoutOrder = navOrder, Font = Enum.Font.GothamBold })
end

local function styleTabs()
	for _, page in ipairs(pages) do
		local active = page == current
		local color = active and theme.on or DIM
		page.tab.BackgroundColor3 = theme.color
		page.tab.BackgroundTransparency = active and 0 or 1
		page.label.TextColor3 = color
		tint(page.icon, color)
	end
end

local function selectPage(page)
	current = page
	for _, other in ipairs(pages) do other.scroll.Visible = other == page end
	pageTitle.Text = page.title
	styleTabs()
end

local function newPage(title, iconName)
	navOrder = navOrder + 1
	local tab = button(nav, "", 9, { Name = title, Size = UDim2.new(1, 0, 0, 30), LayoutOrder = navOrder, BackgroundTransparency = 1 })
	local scroll = new("ScrollingFrame", {
		Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Visible = false,
		ScrollBarThickness = 3, ScrollBarImageColor3 = WHITE, ScrollBarImageTransparency = 0.6,
		ScrollingDirection = Enum.ScrollingDirection.Y, CanvasSize = UDim2.new(), Parent = content,
	}, { list(8) })
	local page = {
		title = title, tab = tab, scroll = scroll, count = 0, heights = {},
		icon = icon(tab, iconName, 7, 5),
		label = text(tab, title, 12, DIM, { Position = UDim2.fromOffset(34, 0), Size = UDim2.new(1, -35, 1, 0), Font = Enum.Font.GothamBold }),
	}
	table.insert(pages, page)
	connect(tab.Activated, function() selectPage(page) end)
	return page
end

-- Элементы страниц ----------------------------------------------------------
local function refreshCanvas(page)
	local total = 0
	for _, height in pairs(page.heights) do total = total + height + 8 end
	page.scroll.CanvasSize = UDim2.fromOffset(0, total)
end

local function place(page, frame, height)
	page.count = page.count + 1
	frame.LayoutOrder = page.count
	page.heights[frame] = height
	frame.Parent = page.scroll
	refreshCanvas(page)
	return frame
end

local function block(page, height)
	return place(page, card(nil, height), height)
end

local Controls, Defaults = {}, {}
local totalOn = 0

local function fire(id, value)
	if Logic[id] then task.spawn(Logic[id], value) end
end

local function newSection(page, title, subtitle, iconName, opened)
	local holder = block(page, 48)
	holder.ClipsDescendants = true
	local head = button(holder, "", 13, { Size = UDim2.new(1, 0, 0, 48), BackgroundTransparency = 1 })
	local badge = panel(head, 9, { Position = UDim2.fromOffset(9, 9), Size = UDim2.fromOffset(30, 30) })
	local symbol = icon(badge, iconName, 5, 5)
	paint(function()
		badge.BackgroundColor3 = theme.color
		tint(symbol, theme.on)
	end)
	text(head, title, 13, WHITE, { Position = UDim2.fromOffset(50, 8), Size = UDim2.new(1, -144, 0, 17), Font = Enum.Font.GothamBold })
	text(head, subtitle, 10, DIM, { Position = UDim2.fromOffset(50, 27), Size = UDim2.new(1, -144, 0, 13) })
	local counter = text(head, "", 10, WHITE, { Position = UDim2.new(1, -92, 0, 0), Size = UDim2.fromOffset(56, 48), TextXAlignment = Enum.TextXAlignment.Right })
	paint(function() counter.TextColor3 = theme.color end)
	local sign = text(head, "+", 18, DIM, { Position = UDim2.new(1, -30, 0, 0), Size = UDim2.fromOffset(20, 48), TextXAlignment = Enum.TextXAlignment.Center })
	local body = new("Frame", { Position = UDim2.fromOffset(10, 50), Size = UDim2.new(1, -20, 0, 0), BackgroundTransparency = 1, Parent = holder }, { list(4) })

	local section = { page = page, body = body, counter = counter, open = opened == true, height = 0, rows = 0, active = 0 }
	function section.resize(animate)
		local height = section.open and (58 + section.height) or 48
		local size = UDim2.new(1, -8, 0, height)
		page.heights[holder] = height
		refreshCanvas(page)
		sign.Text = section.open and "−" or "+"
		if animate then tween(holder, { Size = size }) else holder.Size = size end
	end
	connect(head.Activated, function()
		section.open = not section.open
		section.resize(true)
	end)
	section.resize(false)
	return section
end

local function newRow(section, height)
	section.rows = section.rows + 1
	section.height = section.height + height + (section.rows > 1 and 4 or 0)
	section.body.Size = UDim2.new(1, -20, 0, section.height)
	local row = panel(section.body, 9, { Size = UDim2.new(1, 0, 0, height), LayoutOrder = section.rows, BackgroundColor3 = WHITE, BackgroundTransparency = 0.93 })
	section.resize(false)
	return row
end

local function bump(section, delta)
	section.active = section.active + delta
	totalOn = totalOn + delta
	section.counter.Text = section.active > 0 and (section.active .. " вкл") or ""
	countText.Text = totalOn .. " вкл"
end

local function addToggle(section, id, title, default, uncounted)
	local row = newRow(section, 38)
	text(row, title, 12, WHITE, { Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -70, 1, 0) })
	local switch = button(row, "", 0, { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Size = UDim2.fromOffset(42, 22) })
	local knob = panel(switch, 0, { Size = UDim2.fromOffset(18, 18), Position = UDim2.fromOffset(2, 2) })
	Defaults[id] = default == true
	if type(Flags[id]) ~= "boolean" then Flags[id] = Defaults[id] end

	local applied = false
	local function draw(animate)
		local on = Flags[id]
		local position = UDim2.fromOffset(on and 22 or 2, 2)
		switch.BackgroundColor3 = on and theme.color or OFF
		knob.BackgroundColor3 = on and theme.on or WHITE
		if animate then tween(knob, { Position = position }) else knob.Position = position end
	end
	local function set(value, animate)
		Flags[id] = value == true
		if Flags[id] ~= applied then
			applied = Flags[id]
			if not uncounted then bump(section, applied and 1 or -1) end
			fire(id, applied)
		end
		draw(animate)
	end
	paint(function() draw(false) end)
	set(Flags[id])
	Controls[id] = set
	connect(switch.Activated, function()
		set(not Flags[id], true)
		save()
		toast(title .. (Flags[id] and ": включено" or ": выключено"))
	end)
end

local function addSlider(section, id, title, min, max, default, suffix)
	local row = newRow(section, 50)
	text(row, title, 12, WHITE, { Position = UDim2.fromOffset(12, 4), Size = UDim2.new(1, -108, 0, 20) })
	local number = text(row, "", 11, DIM, { Position = UDim2.new(1, -92, 0, 4), Size = UDim2.fromOffset(80, 20), TextXAlignment = Enum.TextXAlignment.Right })
	local hit = button(row, "", 9, { Position = UDim2.fromOffset(12, 24), Size = UDim2.new(1, -24, 0, 22), BackgroundTransparency = 1 })
	local track = panel(hit, 0, { Position = UDim2.new(0, 0, 0.5, -3), Size = UDim2.new(1, 0, 0, 6), BackgroundColor3 = OFF })
	local fill = panel(track, 0, { Size = UDim2.fromScale(0, 1) })
	local knob = panel(track, 0, { AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(14, 14), BackgroundColor3 = WHITE })
	paint(function() fill.BackgroundColor3 = theme.color end)
	Defaults[id] = default

	local function set(value)
		value = math.clamp(math.floor((tonumber(value) or default) + 0.5), min, max)
		local alpha = (value - min) / (max - min)
		Flags[id] = value
		fill.Size = UDim2.fromScale(alpha, 1)
		knob.Position = UDim2.fromScale(alpha, 0.5)
		number.Text = value .. suffix
		fire(id, value)
	end
	local function fromInput(input)
		local width = math.max(track.AbsoluteSize.X, 1)
		local alpha = math.clamp((input.Position.X - track.AbsolutePosition.X) / width, 0, 1)
		set(min + (max - min) * alpha)
		save()
	end
	set(Flags[id])
	Controls[id] = set
	drag(hit, function(input)
		section.page.scroll.ScrollingEnabled = false
		fromInput(input)
	end, fromInput, function()
		section.page.scroll.ScrollingEnabled = true
	end)
end

local function addChoice(section, id, title, options, default)
	local row = newRow(section, 60)
	text(row, title, 12, WHITE, { Position = UDim2.fromOffset(12, 4), Size = UDim2.new(1, -24, 0, 20) })
	local line = new("Frame", { Position = UDim2.fromOffset(8, 28), Size = UDim2.new(1, -16, 0, 26), BackgroundTransparency = 1, Parent = row }, { list(4, true) })
	local chips = {}
	Defaults[id] = default
	local function draw()
		for name, item in pairs(chips) do
			local on = Flags[id] == name
			item.BackgroundColor3 = on and theme.color or OFF
			item.TextColor3 = on and theme.on or WHITE
		end
	end
	local function set(name)
		if not (name and table.find(options, name)) then name = default end
		Flags[id] = name
		draw()
		fire(id, name)
	end
	for index, name in ipairs(options) do
		local item = button(line, name, 7, { Size = UDim2.new(1 / #options, -4, 1, 0), LayoutOrder = index })
		chips[name] = item
		connect(item.Activated, function()
			set(name)
			save()
		end)
	end
	paint(draw)
	set(Flags[id])
	Controls[id] = set
end

local function addAction(section, title, caption, onClick)
	local row = newRow(section, 38)
	local label = text(row, title, 12, WHITE, { Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -134, 1, 0) })
	local object = button(row, caption, 8, { Name = caption, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -8, 0.5, 0), Size = UDim2.fromOffset(112, 26) })
	paint(function()
		object.BackgroundColor3 = theme.color
		object.TextColor3 = theme.on
	end)
	connect(object.Activated, onClick)
	return object, label
end

local function textBox(parent, placeholder, props)
	local box = new("TextBox", {
		Text = "", PlaceholderText = placeholder, PlaceholderColor3 = DIM, TextColor3 = WHITE, TextSize = 12,
		Font = Enum.Font.GothamMedium, TextXAlignment = Enum.TextXAlignment.Left, ClearTextOnFocus = false,
		BackgroundColor3 = OFF, BackgroundTransparency = 0.35,
	}, { corner(8), new("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }) })
	for key, value in pairs(props) do box[key] = value end
	box.Parent = parent
	return box
end

local function tiles(page, names)
	local holder = place(page, new("Frame", { Size = UDim2.new(1, -8, 0, 58), BackgroundTransparency = 1 }, { list(6, true) }), 58)
	local values = {}
	for index, name in ipairs(names) do
		local tile = card(holder, 58)
		tile.Size = UDim2.new(1 / #names, -math.ceil(6 * (#names - 1) / #names), 1, 0)
		tile.LayoutOrder = index
		text(tile, name, 10, DIM, { Position = UDim2.fromOffset(10, 9), Size = UDim2.new(1, -14, 0, 13) })
		values[index] = text(tile, "…", 16, WHITE, { Position = UDim2.fromOffset(10, 28), Size = UDim2.new(1, -14, 0, 21), Font = Enum.Font.GothamBlack })
	end
	return values
end

-- Вкладки -------------------------------------------------------------------
group("MAIN")
local home = newPage("Home", "home")
local admin = newPage("Admin Abuse", "crown")
local misc = newPage("Misc", "dots")
local server = newPage("Server", "server")
group("COMMUNITY")
local chat = newPage("Live Chat", "chat")
group("APP")
local settings = newPage("Settings", "sliders")
local config = newPage("Config", "disk")
local sniper = newPage("Code Sniper", "key")

-- Home ----------------------------------------------------------------------
local homeStats
do
	local banner = place(home, new("Frame", { Size = UDim2.new(1, -8, 0, 98), BackgroundTransparency = 1 }), 98)
	makeBanner(banner, 1.48)
	local tap = button(banner, "", 0, { Name = "Banner", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1 })
	connect(tap.Activated, copyDiscord)

	local profile = block(home, 74)
	new("ImageLabel", {
		Position = UDim2.fromOffset(11, 11), Size = UDim2.fromOffset(52, 52), BackgroundColor3 = OFF,
		Image = "rbxthumb://type=AvatarHeadShot&id=" .. LP.UserId .. "&w=150&h=150", Parent = profile,
	}, { corner(0) })
	text(profile, "Привет, " .. LP.DisplayName, 15, WHITE, { Position = UDim2.fromOffset(75, 11), Size = UDim2.new(1, -86, 0, 20), Font = Enum.Font.GothamBold })
	text(profile, "@" .. LP.Name, 11, DIM, { Position = UDim2.fromOffset(75, 32), Size = UDim2.new(1, -86, 0, 15) })
	local gameName = text(profile, "", 10, DIM, { Position = UDim2.fromOffset(75, 50), Size = UDim2.new(1, -86, 0, 14) })
	task.spawn(function()
		local ok, info = pcall(function() return MarketplaceService:GetProductInfo(game.PlaceId) end)
		if ok and info and info.Name then gameName.Text = "Игра: " .. info.Name end
	end)

	homeStats = tiles(home, { "FPS", "Пинг", "Игроков", "Сессия" })

	if logo == "" or pillImage == "" or photo == "" then
		local hint = block(home, 44)
		text(hint, "Положи logo.png, pill.png и photo.png в папку " .. CONFIG.Folder, 11, DIM, { Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -24, 1, 0), TextWrapped = true })
	end
end

-- Admin Abuse ---------------------------------------------------------------
local deadline, timerButton, timerLabel = nil, nil, nil
local function stopTimer()
	deadline = nil
	timerButton.Text = "Старт"
	timerLabel.Text = "Таймер не запущен"
end
do
	local timer = newSection(admin, "Таймер события", "Напомнит, когда пора", "clock", true)
	addSlider(timer, "eventMinutes", "Через сколько минут", 1, 180, 30, " мин")
	timerButton, timerLabel = addAction(timer, "Таймер не запущен", "Старт", function()
		if deadline then
			stopTimer()
		else
			deadline = os.clock() + Flags.eventMinutes * 60
			timerButton.Text = "Стоп"
			timerLabel.Text = "Осталось " .. clockText(Flags.eventMinutes * 60)
		end
	end)

	local trader = newSection(admin, "Brainrot Trader", "Когда появляется трейдер", "bag", true)
	addToggle(trader, "traderAuto", "Авто-добавление брейнрота", false)
	addToggle(trader, "traderTeleport", "Телепорт к трейдеру", false)

	local during = newSection(admin, "Во время события", "Помощники на Admin Abuse", "crown")
	addToggle(during, "eventNotify", "Сообщать о редких", false)
	addToggle(during, "eventCollect", "Авто-сбор на событии", false)
end

-- Misc ----------------------------------------------------------------------
local fovTouched, zoomTouched = false, false
local originalFov = workspace.CurrentCamera and workspace.CurrentCamera.FieldOfView or 70
local originalZoom = LP.CameraMaxZoomDistance
local hiddenScreens = {}

function Logic.fov(value)
	local camera = workspace.CurrentCamera
	if camera and (value ~= 70 or fovTouched) then
		fovTouched = true
		camera.FieldOfView = value
	end
end
function Logic.zoom(value)
	if value ~= 128 or zoomTouched then
		zoomTouched = true
		LP.CameraMaxZoomDistance = value
	end
end
function Logic.hideHud(on)
	pcall(function() StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.All, not on) end)
	if on then
		local playerGui = LP:FindFirstChildOfClass("PlayerGui")
		if not playerGui then return end
		for _, screen in ipairs(playerGui:GetChildren()) do
			if screen ~= gui and screen:IsA("ScreenGui") and screen.Enabled then
				screen.Enabled = false
				table.insert(hiddenScreens, screen)
			end
		end
	else
		for _, screen in ipairs(hiddenScreens) do screen.Enabled = true end
		hiddenScreens = {}
	end
end
do
	local view = newSection(misc, "Камера", "Обзор и отдаление", "eye", true)
	addSlider(view, "fov", "Угол обзора (FOV)", 50, 120, 70, "°")
	addSlider(view, "zoom", "Макс. отдаление", 10, 500, 128, "")
	local screen = newSection(misc, "Экран", "Чистый кадр для записи", "screen", true)
	Flags.hideHud = false -- после перезапуска интерфейс игры всегда виден
	addToggle(screen, "hideHud", "Скрыть интерфейс игры", false)
end

-- Server --------------------------------------------------------------------
local function rejoin()
	toast("Перезахожу…", true)
	pcall(function()
		if #Players:GetPlayers() <= 1 then
			TeleportService:Teleport(game.PlaceId, LP)
		else
			TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LP)
		end
	end)
end

local function hop()
	toast("Ищу сервер…", true)
	task.spawn(function()
		local ok, found = pcall(function()
			local url = "https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"
			for _, info in ipairs(HttpService:JSONDecode(game:HttpGet(url)).data) do
				if info.id ~= game.JobId and info.playing < info.maxPlayers then
					TeleportService:TeleportToPlaceInstance(game.PlaceId, info.id, LP)
					return true
				end
			end
			return false
		end)
		if not (ok and found) then toast("Не получилось найти сервер", true) end
	end)
end

local serverStats, rows, watching = nil, {}, nil

local function drawPlayers()
	for player, row in pairs(rows) do
		local on = watching == player
		row.watch.Text = on and "Вернуться" or "Смотреть"
		row.watch.BackgroundColor3 = on and theme.color or OFF
		row.watch.TextColor3 = on and theme.on or WHITE
	end
end

local function watch(player)
	watching = player
	local target = player or LP
	local humanoid = target.Character and target.Character:FindFirstChildOfClass("Humanoid")
	if workspace.CurrentCamera and humanoid then workspace.CurrentCamera.CameraSubject = humanoid end
	drawPlayers()
end

do
	serverStats = tiles(server, { "Игроков", "Пинг", "Сервер работает" })
	local actions = newSection(server, "Этот сервер", "Перезайти или сменить", "server", true)
	addAction(actions, "Перезайти сюда же", "Перезайти", rejoin)
	addAction(actions, "Найти другой сервер", "Сменить", hop)
	addAction(actions, "ID этого сервера", "Скопировать", function() copy(tostring(game.JobId), "ID сервера скопирован") end)
end

local function addPlayer(player)
	if player == LP or rows[player] then return end
	local frame = block(server, 50)
	new("ImageLabel", {
		Position = UDim2.fromOffset(8, 7), Size = UDim2.fromOffset(36, 36), BackgroundColor3 = OFF,
		Image = "rbxthumb://type=AvatarHeadShot&id=" .. player.UserId .. "&w=150&h=150", Parent = frame,
	}, { corner(0) })
	text(frame, player.DisplayName, 12, WHITE, { Position = UDim2.fromOffset(54, 9), Size = UDim2.new(1, -158, 0, 16), Font = Enum.Font.GothamBold })
	local info = text(frame, "@" .. player.Name, 10, DIM, { Position = UDim2.fromOffset(54, 28), Size = UDim2.new(1, -158, 0, 13) })
	local look = button(frame, "Смотреть", 8, { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Size = UDim2.fromOffset(88, 28) })
	rows[player] = { frame = frame, info = info, watch = look }
	look.Activated:Connect(function()
		if watching == player then watch(nil) else watch(player) end
	end)
	drawPlayers()
end

local function removePlayer(player)
	local row = rows[player]
	if not row then return end
	server.heights[row.frame] = nil
	row.frame:Destroy()
	rows[player] = nil
	refreshCanvas(server)
	if watching == player then watch(nil) end
end

local function updateDistances()
	local mine = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
	for player, row in pairs(rows) do
		local theirs = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
		local distance = ""
		if mine and theirs then
			distance = " · " .. math.floor((mine.Position - theirs.Position).Magnitude) .. " ст."
		end
		row.info.Text = "@" .. player.Name .. distance
	end
end

for _, player in ipairs(Players:GetPlayers()) do addPlayer(player) end
connect(Players.PlayerAdded, addPlayer)
connect(Players.PlayerRemoving, removePlayer)
paint(drawPlayers)

-- Live Chat (чат сервера, с фильтром Roblox) ---------------------------------
do
	local holder = block(chat, 306)
	local messages = new("ScrollingFrame", {
		Position = UDim2.fromOffset(10, 8), Size = UDim2.new(1, -16, 1, -54), BackgroundTransparency = 1,
		ScrollBarThickness = 3, ScrollBarImageColor3 = WHITE, ScrollBarImageTransparency = 0.6,
		ScrollingDirection = Enum.ScrollingDirection.Y, CanvasSize = UDim2.new(), Parent = holder,
	}, { list(4) })
	local input = textBox(holder, "Сообщение…", { Position = UDim2.new(0, 8, 1, -39), Size = UDim2.new(1, -116, 0, 31) })
	local sendButton = button(holder, "Отправить", 8, { Position = UDim2.new(1, -100, 1, -39), Size = UDim2.fromOffset(92, 31) })
	paint(function()
		sendButton.BackgroundColor3 = theme.color
		sendButton.TextColor3 = theme.on
	end)

	local lines, total, order, seen = {}, 0, 0, {}
	local function escape(str)
		return (str:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"))
	end
	local function unescape(str)
		return (str:gsub("&lt;", "<"):gsub("&gt;", ">"):gsub("&quot;", '"'):gsub("&apos;", "'"):gsub("&amp;", "&"))
	end
	local function addMessage(name, message)
		local plain = name and (name .. ":  " .. message) or message
		local height = TextService:GetTextSize(plain, 12, Enum.Font.GothamMedium, Vector2.new(400, 1000)).Y + 4
		local shown = escape(message)
		if name then
			shown = '<font color="#' .. theme.color:ToHex() .. '"><b>' .. escape(name) .. ":</b></font>  " .. shown
		end
		order = order + 1
		local line = text(messages, shown, 12, name and WHITE or DIM, {
			Size = UDim2.new(1, -8, 0, height), LayoutOrder = order, RichText = true, TextWrapped = true,
			TextTruncate = Enum.TextTruncate.None, TextYAlignment = Enum.TextYAlignment.Top,
		})
		table.insert(lines, { label = line, height = height })
		total = total + height + 4
		if #lines > 60 then
			local first = table.remove(lines, 1)
			total = total - first.height - 4
			first.label:Destroy()
		end
		messages.CanvasSize = UDim2.fromOffset(0, total)
		messages.CanvasPosition = Vector2.new(0, 100000)
	end

	local function send()
		local message = input.Text
		if message:match("^%s*$") then return end
		input.Text = ""
		task.spawn(function()
			local ok = pcall(function() TextChatService.TextChannels.RBXGeneral:SendAsync(message) end)
			if not ok then toast("В этой игре чат недоступен", true) end
		end)
	end
	connect(sendButton.Activated, send)
	connect(input.FocusLost, function(enter) if enter then send() end end)
	connect(TextChatService.MessageReceived, function(message)
		local source = message.TextSource
		if not source or seen[message.MessageId] then return end
		seen[message.MessageId] = true
		local player = Players:GetPlayerByUserId(source.UserId)
		addMessage(player and player.DisplayName or source.Name, unescape(message.Text))
	end)
	addMessage(nil, "Это чат текущего сервера. Общий чат HISANNO в Discord: " .. CONFIG.Discord)
end

-- Settings ------------------------------------------------------------------
function Logic.theme(name)
	for _, item in ipairs(THEMES) do
		if item.name == name then theme = item end
	end
	for _, fn in ipairs(painters) do fn() end
end
function Logic.photo(value)
	shade.BackgroundTransparency = value / 100 * 0.75
end
function Logic.size(value)
	userScale = (tonumber((string.gsub(value, "%%", ""))) or 100) / 100
	fit()
end
function Logic.notifications(on)
	tint(bellIcon, on and WHITE or OFF)
end

local unload -- определяется ниже
do
	local names = {}
	for _, item in ipairs(THEMES) do table.insert(names, item.name) end
	local look = newSection(settings, "Оформление", "Тема, фото и размер", "sliders", true)
	addChoice(look, "theme", "Тема", names, "Silver")
	addSlider(look, "photo", "Видимость фото", 0, 100, 55, "%")
	addChoice(look, "size", "Размер меню", { "80%", "90%", "100%", "110%", "125%" }, "100%")
	local menu = newSection(settings, "Меню", "Уведомления и выгрузка", "bell", true)
	addToggle(menu, "notifications", "Уведомления", true, true)
	Logic.notifications(Flags.notifications)
	addAction(menu, "Убрать меню из игры", "Выгрузить", function() unload() end)
end

-- Config: конфиги, производительность, клавиша ------------------------------
local boost = nil
function Logic.fpsBoost(on)
	if on and not boost then
		boost = { shadows = Lighting.GlobalShadows, effects = {} }
		Lighting.GlobalShadows = false
		for _, effect in ipairs(Lighting:GetChildren()) do
			if effect:IsA("PostEffect") and effect.Enabled then
				effect.Enabled = false
				table.insert(boost.effects, effect)
			end
		end
	elseif not on and boost then
		Lighting.GlobalShadows = boost.shadows
		for _, effect in ipairs(boost.effects) do effect.Enabled = true end
		boost = nil
	end
end
function Logic.fpsCap(value)
	if setfpscap and tonumber(value) then setfpscap(tonumber(value)) end
end

local keyName = type(Flags.key) == "string" and Flags.key or "RightShift"
local waitingKey, keyButton = false, nil

do
	local store = newSection(config, "Конфиги", "Сохранить свои настройки", "disk", true)
	local row = newRow(store, 38)
	local nameBox = textBox(row, "Название конфига", { Position = UDim2.fromOffset(6, 5), Size = UDim2.new(1, -134, 0, 28) })
	local saveButton = button(row, "Сохранить", 8, { Name = "SaveConfig", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -8, 0.5, 0), Size = UDim2.fromOffset(112, 26) })
	paint(function()
		saveButton.BackgroundColor3 = theme.color
		saveButton.TextColor3 = theme.on
	end)

	local configRows = {}
	local function drawConfigs()
		for _, item in ipairs(configRows) do
			config.heights[item] = nil
			item:Destroy()
		end
		configRows = {}
		local names = {}
		for name in pairs(Configs) do table.insert(names, name) end
		table.sort(names)
		for index, name in ipairs(names) do
			local item = block(config, 44)
			item.LayoutOrder = 10 + index
			text(item, name, 12, WHITE, { Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -200, 1, 0), Font = Enum.Font.GothamBold })
			local loadButton = button(item, "Загрузить", 8, { Name = "LoadConfig", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -92, 0.5, 0), Size = UDim2.fromOffset(88, 27), BackgroundColor3 = theme.color, TextColor3 = theme.on })
			local deleteButton = button(item, "Удалить", 8, { Name = "DeleteConfig", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -8, 0.5, 0), Size = UDim2.fromOffset(78, 27) })
			loadButton.Activated:Connect(function()
				for id, value in pairs(Configs[name] or {}) do
					if Controls[id] then Controls[id](value) end
				end
				save()
				toast("Загружен конфиг: " .. name, true)
			end)
			deleteButton.Activated:Connect(function()
				Configs[name] = nil
				writeJson(CONFIGS, Configs)
				drawConfigs()
				toast("Удалён: " .. name, true)
			end)
			table.insert(configRows, item)
		end
		refreshCanvas(config)
	end

	connect(saveButton.Activated, function()
		local name = nameBox.Text:match("^%s*(.-)%s*$")
		if name == "" then
			toast("Сначала введи название", true)
			return
		end
		local cut = utf8.offset(name, 25)
		if cut then name = name:sub(1, cut - 1) end
		local snapshot = {}
		for id in pairs(Controls) do
			if id ~= "hideHud" then snapshot[id] = Flags[id] end
		end
		Configs[name] = snapshot
		writeJson(CONFIGS, Configs)
		drawConfigs()
		toast(canSave and ("Сохранено: " .. name) or "Сохранено только до выхода из игры", true)
	end)
	addAction(store, "Вернуть всё как было", "Сбросить", function()
		for id, value in pairs(Defaults) do
			if Controls[id] then Controls[id](value) end
		end
		save()
		toast("Настройки сброшены", true)
	end)
	paint(drawConfigs)

	local speed = newSection(config, "Производительность", "Если игра лагает", "screen", true)
	speed.page.scroll.CanvasPosition = Vector2.new(0, 0)
	addToggle(speed, "fpsBoost", "FPS-буст: без теней и эффектов", false)
	if setfpscap then addChoice(speed, "fpsCap", "Лимит FPS", { "Игра", "60", "120", "240" }, "Игра") end

	local keys = newSection(config, "Клавиша меню", "Для игры на ПК", "key", true)
	keyButton = addAction(keys, "Открыть или свернуть", keyName, function()
		waitingKey = true
		keyButton.Text = "Нажми клавишу"
	end)

	-- конфиги идут сразу под первым разделом
	local index = 0
	for frame in pairs(config.heights) do
		if frame.LayoutOrder == 1 then index = index + 1 end
	end
	for frame in pairs(config.heights) do
		if frame.LayoutOrder > 1 and frame.LayoutOrder <= 10 then frame.LayoutOrder = 1000 + frame.LayoutOrder end
	end
end

-- =====================================================================
--  CODE SNIPER  (fixed) — integrated into the HISANNO menu
--  Logic ported from HISANNO_Code_Sniper_Reference.lua.txt (commit 318a3e5).
--  Fix summary:
--   * game/system announcements trigger redemption;
--   * player-originated TextChatService messages are logged only and
--     can NEVER auto-redeem a code;
--   * fuzzy trigger matching tolerates spelling mistakes, doubled
--     letters and extra separators (USSE / UUSEEE / "u s e  c o d e" / c0de).
--  The redeem UI path is the game's PlayerGui -> Codes -> Codes ->
--  CodeRedeem -> TextBox + Confirm, filled and activated automatically.
-- =====================================================================

-- settings shims backed by the menu's own Flags
local function GetBool(id, d) return type(Flags[id]) == "boolean" and Flags[id] or d end
local function SetBool(id, v) Flags[id] = v == true; save() end
local function SetSetting(id, v) Flags[id] = v; save() end
local function clampMid(v, lo, hi) return math.clamp(v, lo, hi) end

local fireFn = (typeof(firesignal) == "function" and firesignal)
   or (typeof(fireclick) == "function" and fireclick)
local hookFn = (typeof(hookfunction) == "function" and hookfunction)
   or (typeof(hookfunc) == "function" and hookfunc)

local GREEN = Color3.fromRGB(0, 230, 120)
local RED = Color3.fromRGB(255, 110, 110)
local BLUE = Color3.fromRGB(120, 200, 255)
local ACCENT2 = Color3.fromRGB(150, 104, 255)

-- ---- log panel (rendered inside the Code Sniper page) ------------------
local sniperLog, sniperLogHolder
local sniperLogLines, sniperLogTotal, sniperLogOrder = {}, 0, 0
local function logLine(msg, color)
    if not sniperLog or not msg then return end
    pcall(function()
        color = color or DIM
        local h = TextService:GetTextSize(tostring(msg), 11, Enum.Font.GothamMedium, Vector2.new(360, 1000)).Y + 4
        sniperLogOrder = sniperLogOrder + 1
        local lbl = text(sniperLog, tostring(msg), 11, color, {
            Size = UDim2.new(1, -8, 0, h), LayoutOrder = sniperLogOrder,
            TextXAlignment = Enum.TextXAlignment.Left, TextWrapped = true,
            TextTruncate = Enum.TextTruncate.None, TextYAlignment = Enum.TextYAlignment.Top,
        })
        table.insert(sniperLogLines, { lbl = lbl, h = h })
        sniperLogTotal = sniperLogTotal + h + 3
        if #sniperLogLines > 80 then
            local f = table.remove(sniperLogLines, 1)
            sniperLogTotal = sniperLogTotal - f.h - 3
            pcall(function() f.lbl:Destroy() end)
        end
        sniperLog.CanvasSize = UDim2.fromOffset(0, sniperLogTotal)
        sniperLog.CanvasPosition = Vector2.new(0, 100000)
    end)
end

-- ---- sniper state ------------------------------------------------------
local leadWords = {
    "is", "are", "was", "were", "the", "a", "an", "to", "of", "for", "your",
    "you", "please", "now", "today", "code", "codes", "word", "words",
    "riddle", "riddles", "answer", "answers", "math", "use", "using", "new",
    "next", "final", "last", "og", "here", "this", "that", "it", "its",
    "alpha", "beta", "omega", "secret", "passcode", "keyword", "promo",
}
local seenCodes = {
    enabled = false,
    spam = GetBool("spam_submit", false),
    fast = GetBool("fast_redeem", true),
    wordLimit = math.floor(tonumber(Flags.word_limit) or 3),
    logAll = GetBool("log_all", true),
    awaiting = false,
    awaitingAnswer = false,
    lastCode = "",
    sniperStatus = "READY",
    lastSteps = {},
    pending = {},
    seenCodes = {},
    seenMessages = {},
    triggers = {
        "code is",
        "code is:",
        "code is :",
        "code:",
        "code :",
        "code;",
        "code =",
        "code=",
        "the code is",
        "the code is:",
        "the code is :",
        "the code",
        "new code",
        "new code is",
        "next code is",
        "code drop",
        "code drop is",
        "code word",
        "code word is",
        "code-word",
        "use code",
        "use code:",
        "usecode:",
        "usecode :",
        "usecode =",
        "usecode -",
        "use code :",
        "use the code",
        "usee code",
        "usse code",
        "us code",
        "use-code",
        "usee the code",
        "the riddle",
        "the riddle is",
        "the riddle og is",
        "riddle og is",
        "riddle is",
        "riddle:",
        "riddle is:",
        "use riddle",
        "use the riddle",
        "last riddle",
        "last riddle is",
        "the last riddle of today is",
        "final riddle",
        "final riddle is",
        "anagram is",
        "math is",
        "the math is",
        "math:",
        "math is:",
        "math og is",
        "the math og is",
        "the last math is",
        "the las math og is",
        "solve this",
        "solve:",
        "answer is",
        "answer:",
        "answer :",
        "answer =",
        "the answer is",
        "word is",
        "word:",
        "the word is",
        "the password is",
        "pass:",
        "the secret is",
        "og code is",
        "the og code is",
        "final code is",
        "the final code is",
        "last code is",
        "the last code is",
        "last code",
        "og code",
        "final code",
        "the last code",
        "the riddle og is :",
        "riddle og is :",
        "the riddle is :",
        "the riddle is...",
        "the final riddle is :",
        "the final riddle is...",
        "riddle is...",
        "riddle is :",
        "riddle...",
        "riddle!",
        "use riddle...",
        "use riddle :",
        "the math is :",
        "math is :",
        "code is...",
        "code is ;",
        "the final code is :",
        "the og code is :",
        "the last code is :",
        "the last riddle of today is :",
        "the math og is :",
        "the last math og is :",
        "the last math is :",
        "new riddle is",
        "new riddle is :",
        "new riddle is:",
        "next riddle is",
        "next riddle is :",
        "next riddle is:",
        "the new code is",
        "the new code is:",
        "the new code is :",
        "todays riddle is :",
        "today riddle is :",
        "the riddle of today is :",
        "the final riddle of today is :",
        "password is",
        "password is :",
        "password is:",
        "the password is",
        "the password is :",
        "the password is:",
        "passcode is",
        "passcode is :",
        "pass code is:",
        "passcode:",
        "passcode is:",
        "pass code:",
        "answer:",
        "answer is:",
        "the answer is:",
        "code word is:",
        "codeword:",
        "the codeword is:",
        "keyword:",
        "keyword is:",
        "key code:",
        "promo code:",
        "promo code is:",
        "secret code:",
        "secret code is:",
        "bonus code:",
        "bonus code is:",
        "og code is:",
        "og code is :",
        "og code:",
        "og code :",
        "og code;",
        "og code =",
        "og code=",
        "og the code is",
        "og the code is:",
        "og the code is :",
        "og the code",
        "og new code",
        "og new code is",
        "og next code is",
        "og code drop",
        "og code drop is",
        "og code word",
        "og code word is",
        "og code-word",
        "og use code",
        "og use code:",
        "og usecode:",
        "og usecode :",
        "og usecode =",
        "og usecode -",
        "og use code :",
        "og use the code",
        "og usee code",
        "og usse code",
        "og us code",
        "og use-code",
        "og usee the code",
        "og the riddle",
        "og the riddle is",
        "og the riddle og is",
        "og riddle og is",
        "og riddle is",
        "og riddle:",
        "og riddle is:",
        "og use riddle",
        "og use the riddle",
        "og last riddle",
        "og last riddle is",
        "og the last riddle of today is",
        "og final riddle",
        "og final riddle is",
        "og anagram is",
        "og math is",
        "og the math is",
        "og math:",
        "og math is:",
        "og math og is",
        "og the math og is",
        "og the last math is",
        "og the las math og is",
        "og solve this",
        "og solve:",
        "og answer is",
        "og answer:",
        "og answer :",
        "og answer =",
        "og the answer is",
        "og word is",
        "og word:",
        "og the word is",
        "og the password is",
        "og pass:",
        "og the secret is",
        "og og code is",
        "og the og code is",
        "og final code is",
        "og the final code is",
        "og last code is",
        "og the last code is",
        "og last code",
        "og og code",
        "og final code",
        "og the last code",
        "og the riddle og is :",
        "og riddle og is :",
        "og the riddle is :",
        "og the riddle is...",
        "og the final riddle is :",
        "og the final riddle is...",
        "og riddle is...",
        "og riddle is :",
        "og riddle...",
        "og riddle!",
        "og use riddle...",
        "og use riddle :",
        "og the math is :",
        "og math is :",
        "og code is...",
        "og code is ;",
        "og the final code is :",
        "og the og code is :",
        "og the last code is :",
        "og the last riddle of today is :",
        "og the math og is :",
        "og the last math og is :",
        "og the last math is :",
        "og new riddle is",
        "og new riddle is :",
        "og new riddle is:",
        "og next riddle is",
        "og next riddle is :",
        "og next riddle is:",
        "og the new code is",
        "og the new code is:",
        "og the new code is :",
        "og todays riddle is :",
        "og today riddle is :",
        "og the riddle of today is :",
        "og the final riddle of today is :",
        "og password is",
        "og password is :",
        "og password is:",
        "og the password is :",
        "og the password is:",
        "og passcode is",
        "og passcode is :",
        "og pass code is:",
        "og passcode:",
        "og passcode is:",
        "og pass code:",
        "og answer is:",
        "og the answer is:",
        "og code word is:",
        "og codeword:",
        "og the codeword is:",
        "og keyword:",
        "og keyword is:",
        "og key code:",
        "og promo code:",
        "og promo code is:",
        "og secret code:",
        "og secret code is:",
        "og bonus code:",
        "og bonus code is:",
        "celestial code is",
        "omega code is",
        "celestial code is:",
        "omega code is:",
        "celestial code is :",
        "omega code is :",
        "celestial code:",
        "omega code:",
        "celestial code :",
        "omega code :",
        "celestial code;",
        "omega code;",
        "celestial code =",
        "omega code =",
        "celestial code=",
        "omega code=",
        "celestial the code is",
        "omega the code is",
        "celestial the code is:",
        "omega the code is:",
        "celestial the code is :",
        "omega the code is :",
        "celestial the code",
        "omega the code",
        "celestial new code",
        "omega new code",
        "celestial new code is",
        "omega new code is",
        "celestial next code is",
        "omega next code is",
        "celestial code drop",
        "omega code drop",
        "celestial code drop is",
        "omega code drop is",
        "celestial code word",
        "omega code word",
        "celestial code word is",
        "omega code word is",
        "celestial code-word",
        "omega code-word",
        "celestial use code",
        "omega use code",
        "celestial use code:",
        "omega use code:",
        "celestial usecode:",
        "omega usecode:",
        "celestial usecode :",
        "omega usecode :",
        "celestial usecode =",
        "omega usecode =",
        "celestial usecode -",
        "omega usecode -",
        "celestial use code :",
        "omega use code :",
        "celestial use the code",
        "omega use the code",
        "celestial usee code",
        "omega usee code",
        "celestial usse code",
        "omega usse code",
        "celestial us code",
        "omega us code",
        "celestial use-code",
        "omega use-code",
        "celestial usee the code",
        "omega usee the code",
        "celestial the riddle",
        "omega the riddle",
        "celestial the riddle is",
        "omega the riddle is",
        "celestial the riddle og is",
        "omega the riddle og is",
        "celestial riddle og is",
        "omega riddle og is",
        "celestial riddle is",
        "omega riddle is",
        "celestial riddle:",
        "omega riddle:",
        "celestial riddle is:",
        "omega riddle is:",
        "celestial use riddle",
        "omega use riddle",
        "celestial use the riddle",
        "omega use the riddle",
        "celestial last riddle",
        "omega last riddle",
        "celestial last riddle is",
        "omega last riddle is",
        "celestial the last riddle of today is",
        "omega the last riddle of today is",
        "celestial final riddle",
        "omega final riddle",
        "celestial final riddle is",
        "omega final riddle is",
        "celestial anagram is",
        "omega anagram is",
        "celestial math is",
        "omega math is",
        "celestial the math is",
        "omega the math is",
        "celestial math:",
        "omega math:",
        "celestial math is:",
        "omega math is:",
        "celestial math og is",
        "omega math og is",
        "celestial the math og is",
        "omega the math og is",
        "celestial the last math is",
        "omega the last math is",
        "celestial the las math og is",
        "omega the las math og is",
        "celestial solve this",
        "omega solve this",
        "celestial solve:",
        "omega solve:",
        "celestial answer is",
        "omega answer is",
        "celestial answer:",
        "omega answer:",
        "celestial answer :",
        "omega answer :",
        "celestial answer =",
        "omega answer =",
        "celestial the answer is",
        "omega the answer is",
        "celestial word is",
        "omega word is",
        "celestial word:",
        "omega word:",
        "celestial the word is",
        "omega the word is",
        "celestial the password is",
        "omega the password is",
        "celestial pass:",
        "omega pass:",
        "celestial the secret is",
        "omega the secret is",
        "celestial og code is",
        "omega og code is",
        "celestial the og code is",
        "omega the og code is",
        "celestial final code is",
        "omega final code is",
        "celestial the final code is",
        "omega the final code is",
        "celestial last code is",
        "omega last code is",
        "celestial the last code is",
        "omega the last code is",
        "celestial last code",
        "omega last code",
        "celestial og code",
        "omega og code",
        "celestial final code",
        "omega final code",
        "celestial the last code",
        "omega the last code",
        "celestial the riddle og is :",
        "omega the riddle og is :",
        "celestial riddle og is :",
        "omega riddle og is :",
        "celestial the riddle is :",
        "omega the riddle is :",
        "celestial the riddle is...",
        "omega the riddle is...",
        "celestial the final riddle is :",
        "omega the final riddle is :",
        "celestial the final riddle is...",
        "omega the final riddle is...",
        "celestial riddle is...",
        "omega riddle is...",
        "celestial riddle is :",
        "omega riddle is :",
        "celestial riddle...",
        "omega riddle...",
        "celestial riddle!",
        "omega riddle!",
        "celestial use riddle...",
        "omega use riddle...",
        "celestial use riddle :",
        "omega use riddle :",
        "celestial the math is :",
        "omega the math is :",
        "celestial math is :",
        "omega math is :",
        "celestial code is...",
        "omega code is...",
        "celestial code is ;",
        "omega code is ;",
        "celestial the final code is :",
        "omega the final code is :",
        "celestial the og code is :",
        "omega the og code is :",
        "celestial the last code is :",
        "omega the last code is :",
        "celestial the last riddle of today is :",
        "omega the last riddle of today is :",
        "celestial the math og is :",
        "omega the math og is :",
        "celestial the last math og is :",
        "omega the last math og is :",
        "celestial the last math is :",
        "omega the last math is :",
        "celestial new riddle is",
        "omega new riddle is",
        "celestial new riddle is :",
        "omega new riddle is :",
        "celestial new riddle is:",
        "omega new riddle is:",
        "celestial next riddle is",
        "omega next riddle is",
        "celestial next riddle is :",
        "omega next riddle is :",
        "celestial next riddle is:",
        "omega next riddle is:",
        "celestial the new code is",
        "omega the new code is",
        "celestial the new code is:",
        "omega the new code is:",
        "celestial the new code is :",
        "omega the new code is :",
        "celestial todays riddle is :",
        "omega todays riddle is :",
        "celestial today riddle is :",
        "omega today riddle is :",
        "celestial the riddle of today is :",
        "omega the riddle of today is :",
        "celestial the final riddle of today is :",
        "omega the final riddle of today is :",
        "celestial password is",
        "omega password is",
        "celestial password is :",
        "omega password is :",
        "celestial password is:",
        "omega password is:",
        "celestial the password is :",
        "omega the password is :",
        "celestial the password is:",
        "omega the password is:",
        "celestial passcode is",
        "omega passcode is",
        "celestial passcode is :",
        "omega passcode is :",
        "celestial pass code is:",
        "omega pass code is:",
        "celestial passcode:",
        "omega passcode:",
        "celestial passcode is:",
        "omega passcode is:",
        "celestial pass code:",
        "omega pass code:",
        "celestial answer is:",
        "omega answer is:",
        "celestial the answer is:",
        "omega the answer is:",
        "celestial code word is:",
        "omega code word is:",
        "celestial codeword:",
        "omega codeword:",
        "celestial the codeword is:",
        "omega the codeword is:",
        "celestial keyword:",
        "omega keyword:",
        "celestial keyword is:",
        "omega keyword is:",
        "celestial key code:",
        "omega key code:",
        "celestial promo code:",
        "omega promo code:",
        "celestial promo code is:",
        "omega promo code is:",
        "celestial secret code:",
        "omega secret code:",
        "celestial secret code is:",
        "omega secret code is:",
        "celestial bonus code:",
        "omega bonus code:",
        "celestial bonus code is:",
        "omega bonus code is:",
        "og use code is",
        "og usecode",
        "og secret code is",
        "og code to use",
        "og the code to use is",
        "the og code",
        "the og code is is",
        "the og use code",
        "the og use code is",
        "the og riddle is",
        "the og riddle is is",
        "the og math is",
        "the og math is is",
        "celestial code",
        "celestial use code is",
        "celestial usecode",
        "celestial secret code is",
        "celestial code to use",
        "celestial the code to use is",
        "the celestial code",
        "the celestial code is",
        "the celestial code is is",
        "the celestial use code",
        "the celestial use code is",
        "the celestial riddle is",
        "the celestial riddle is is",
        "the celestial math is",
        "the celestial math is is",
        "omega code",
        "omega use code is",
        "omega usecode",
        "omega secret code is",
        "omega code to use",
        "omega the code to use is",
        "the omega code",
        "the omega code is",
        "the omega code is is",
        "the omega use code",
        "the omega use code is",
        "the omega riddle is",
        "the omega riddle is is",
        "the omega math is",
        "the omega math is is"
    },
}
if seenCodes.wordLimit < 1 then seenCodes.wordLimit = 1 elseif seenCodes.wordLimit > 10 then seenCodes.wordLimit = 10 end

-- ---- HUD ---------------------------------------------------------------
local sniperHud = new("Frame", {
    Name = "CodeSniperHUD", AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.fromScale(0.5, 0.02), Size = UDim2.fromOffset(224, 58),
    BackgroundColor3 = Color3.fromRGB(55, 54, 60), BackgroundTransparency = 0.03,
    BorderSizePixel = 0, Visible = false, ZIndex = 90, Parent = gui,
}, { corner(20) })
local sniperHudStroke = stroke(sniperHud, WHITE, 1.2)
new("UIGradient", {
    Color = ColorSequence.new(Color3.fromRGB(47, 46, 52), Color3.fromRGB(86, 84, 91)),
    Rotation = 0, Parent = sniperHud,
})
text(sniperHud, "HISANNO | Code Sniper", 11, WHITE, {
    Position = UDim2.fromOffset(32, 3), Size = UDim2.new(1, -42, 0, 12),
    Font = Enum.Font.GothamBold, ZIndex = 92,
})
icon(sniperHud, "key", 10, 10)
local sniperWords = new("Frame", {
    Name = "CodeWords", BackgroundTransparency = 1,
    Position = UDim2.new(0, 34, 0, 16), Size = UDim2.new(1, -44, 0, 14), Parent = sniperHud,
})
local sniperHudSteps = {}
for index = 1, 3 do
    sniperHudSteps[index] = text(sniperWords, "—", 11, WHITE, {
        Name = "CodeWord" .. tostring(index),
        Position = UDim2.new((index - 1) / 3, 0, 0, 0), Size = UDim2.new(1 / 3, 0, 1, 0),
        Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Center,
        TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 92,
    })
end
local sniperHudTrack = new("Frame", {
    Name = "ProgressTrack", Position = UDim2.new(0, 34, 0, 34),
    Size = UDim2.new(1, -44, 0, 2), BackgroundColor3 = Color3.fromRGB(91, 88, 98),
    BorderSizePixel = 0, ZIndex = 91, Parent = sniperHud,
}, { corner(2) })
local sniperHudFill = new("Frame", {
    Name = "ProgressFill", Size = UDim2.fromScale(0, 1),
    BackgroundColor3 = WHITE, BorderSizePixel = 0, ZIndex = 92, Parent = sniperHudTrack,
}, { corner(2) })
local sniperHudDots = {}
for index = 1, 3 do
    local dot = new("Frame", {
        Name = "StepDot" .. tostring(index), AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new((index - 0.5) / 3, 0, 0.5, 0), Size = UDim2.fromOffset(7, 7),
        BackgroundColor3 = OFF, BorderSizePixel = 0, ZIndex = 93, Parent = sniperHudTrack,
    }, { corner(999) })
    stroke(dot, ACCENT2, 1)
    sniperHudDots[index] = dot
end
local sniperHudStatus = text(sniperHud, "LISTENING", 11, ACCENT2, {
    Position = UDim2.new(0, 8, 0, 40), Size = UDim2.new(1, -16, 0, 12),
    Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 92,
})
paint(function()
    sniperHudStroke.Color = theme.color
    sniperHudFill.BackgroundColor3 = theme.color
end)

local function positionCodeSniperPill()
    local vp = gui.AbsoluteSize
    local w = math.min(224, math.max(180, vp.X - 16))
    sniperHud.Size = UDim2.fromOffset(w, 58)
    sniperHud.AnchorPoint = Vector2.new(0.5, 0)
    sniperHud.Position = UDim2.fromOffset(vp.X / 2, 12)
end
connect(gui:GetPropertyChangedSignal("AbsoluteSize"), positionCodeSniperPill)

local function sniperHudRender(words, limit, status, enabled)
    pcall(function()
        local count = math.min(words and #words or 0, 3)
        for index = 1, 3 do
            local word = words and words[index]
            sniperHudSteps[index].Text = word and tostring(word) or "—"
            sniperHudDots[index].BackgroundColor3 = (index <= count) and theme.color or OFF
        end
        sniperHudFill.Size = UDim2.new(count / 3, 0, 1, 0)
        local state = string.upper(tostring(status or "LISTENING"))
        if string.find(state, "SUCCESS", 1, true) then
            state = "SUCCESS"; sniperHudStatus.TextColor3 = GREEN
        elseif string.find(state, "FAILED", 1, true) or string.find(state, "INVALID", 1, true) then
            state = "INVALID CODE"; sniperHudStatus.TextColor3 = RED
        else
            sniperHudStatus.TextColor3 = ACCENT2
        end
        sniperHudStatus.Text = state
        sniperHud.Visible = enabled == true
        positionCodeSniperPill()
    end)
end

-- ---- fuzzy trigger matching -------------------------------------------
local triggerReady, collapsedPhrases = nil, nil

local function buildReadyPhrases()
    if triggerReady then return triggerReady end
    triggerReady = {}
    local seen = {}
    local function add(value)
        if value ~= "" and not seen[value] then
            seen[value] = true
            triggerReady[#triggerReady + 1] = value
        end
    end
    for _, phrase in ipairs(seenCodes.triggers) do
        local base = string.lower(phrase)
        add(base)
        for index = 1, #base do
            local ch = string.sub(base, index, index)
            if ch ~= " " then
                local head = string.sub(base, 1, index - 1)
                local tail = string.sub(base, index)
                add(head .. ch .. ch .. tail)
                add(head .. ch .. ch .. ch .. tail)
            end
        end
        local doubled, tripled = {}, {}
        for index = 1, #base do
            local ch = string.sub(base, index, index)
            doubled[#doubled + 1] = ch
            tripled[#tripled + 1] = ch
            if ch ~= " " then
                doubled[#doubled + 1] = ch
                tripled[#tripled + 1] = ch
                tripled[#tripled + 1] = ch
            end
        end
        add(table.concat(doubled))
        add(table.concat(tripled))
    end
    return triggerReady
end

local function collapseLetters(value)
    local out, last = {}, nil
    local lowered = string.lower(tostring(value or ""))
    for index = 1, #lowered do
        local ch = string.sub(lowered, index, index)
        if string.match(ch, "%a") then
            if ch ~= last then out[#out + 1] = ch; last = ch end
        end
    end
    return table.concat(out)
end

local function buildCollapsedPhrases()
    if collapsedPhrases then return collapsedPhrases end
    collapsedPhrases = {}
    for _, phrase in ipairs(seenCodes.triggers) do
        if string.match(phrase, "^[%a%s]+$") then
            local collapsed = collapseLetters(phrase)
            if #collapsed >= 5 then collapsedPhrases[#collapsedPhrases + 1] = collapsed end
        end
    end
    return collapsedPhrases
end

local function scanCollapsed(lowered, target)
    local targetLength = #target
    if string.sub(lowered, 1, 1) == string.sub(target, 1, 1) then
        local previous = string.sub(lowered, 0, 0)
        if not string.match(previous, "%a") then
            local pos, index = 1, 1
            while index <= targetLength and pos <= #lowered do
                local ch = string.sub(lowered, pos, pos)
                if ch == string.sub(target, index, index) then
                    while string.sub(lowered, pos + 1, pos + 1) == ch do pos = pos + 1 end
                    pos = pos + 1; index = index + 1
                elseif not string.match(ch, "%a") then
                    pos = pos + 1
                else
                    break
                end
            end
            if index > targetLength then return 1, pos - 1 end
        end
    end
    return nil
end

local function letterAt(lowered, index)
    if index < 1 or index > #lowered then return "" end
    return string.sub(lowered, index, index)
end

local function triggerAccept(lowered, matchStart, matchEnd, allowWord)
    if matchEnd < matchStart then return false end
    local back = matchStart - 1
    while back >= 1 and string.match(letterAt(lowered, back), "%s") do back = back - 1 end
    if string.match(letterAt(lowered, back), "[%a%d]") then return false end
    if string.match(letterAt(lowered, matchEnd), "[:;=%-%.,!%?]") then return true end
    local ahead = matchEnd + 1
    while ahead <= #lowered and string.match(letterAt(lowered, ahead), "%s") do ahead = ahead + 1 end
    local nextChar = letterAt(lowered, ahead)
    if string.match(nextChar, "[:;=%-%.,!%?]") or string.match(nextChar, "%d") then return true end
    if allowWord and string.match(nextChar, "%a") then return true end
    return false
end

function MatchTrigger(text)
    local original = string.lower(tostring(text or ""))
    local leading = string.match(original, "^%s*") or ""
    local lowered = string.sub(original, #leading + 1)
    local label, tail = string.match(lowered, "^([%w_]+):%s*(.*)$")
    if label == "system" or label == "admin" or label == "server" or label == "jumpscare" or label == "devfreez" or label == "global" then
        lowered = tail
    end
    local baseOffset = #original - #lowered
    local best = nil
    for _, phrase in ipairs(buildReadyPhrases()) do
        local first, matchEnd = string.find(lowered, phrase, 1, true)
        if first == 1 and triggerAccept(lowered, first, matchEnd, false) then
            if not best or matchEnd > best then best = matchEnd end
        end
    end
    for _, collapsed in ipairs(buildCollapsedPhrases()) do
        local matchStart, matchEnd = scanCollapsed(lowered, collapsed)
        if matchStart == 1 and matchEnd and triggerAccept(lowered, matchStart, matchEnd, false) then
            if not best or matchEnd > best then best = matchEnd end
        end
    end
    return best and (best + baseOffset) or nil
end

function CleanAnswer(text, matchEnd)
    local out = string.sub(tostring(text or ""), (matchEnd or 0) + 1)
    out = string.gsub(out, "^[%s:;%-%.,!%?=\"'`%[%]%(%)]+", "")
    for _ = 1, 5 do
        local changed = false
        for _, word in ipairs(leadWords) do
            if out == word then out = ""; changed = true; break end
            local nextOut = string.gsub(out, "^" .. word .. "[:;=%-%.,!%s]+", "")
            if nextOut ~= out then out = nextOut; changed = true; break end
        end
        if not changed then break end
    end
    out = string.gsub(out, "^[%s:;%-%.,!%?=]+", "")
    out = string.gsub(out, "[\"'`]+$", "")
    return string.match(out, "^%s*(.-)%s*$") or out
end

function MentionTrigger(text)
    local lowered = string.lower(tostring(text or ""))
    return string.find(lowered, "code", 1, true) or string.find(lowered, "ridd", 1, true)
        or string.find(lowered, "ridl", 1, true) or string.find(lowered, "anagram", 1, true)
        or string.find(lowered, "math", 1, true)
end

local function stripHtml(arg)
    local str = string.gsub(arg, "<[^>]+>", "")
    str = string.match(str, "^%s*(.-)%s*$") or ""
    return str
end

local function evalMath(arg)
    if typeof(loadstring) ~= "function" then return nil end
    local str = string.lower(arg)
    str = string.gsub(str, "plus", "+")
    str = string.gsub(str, "minus", "-")
    str = string.gsub(str, "times", "*")
    str = string.gsub(str, "multiplied by", "*")
    str = string.gsub(str, "divided by", "/")
    str = string.gsub(str, "x", "*")
    local match = string.match(str, "[%d%+%-%*/%s%.%(%)]+")
    if not match then return nil end
    if not string.match(match, "%d") then return nil end
    if not string.match(match, "[%+%-%*/]") then return nil end
    local compiled = loadstring("return " .. match)
    if not compiled then return nil end
    local ok, err = pcall(compiled)
    if ok and typeof(err) == "number" then
        if err % 1 == 0 then return tostring(math.floor(err)) end
        return tostring(err)
    end
    return nil
end

-- ---- result / hud state ------------------------------------------------
local function refreshSniperHud(status)
    seenCodes.sniperStatus = status or seenCodes.sniperStatus
    pcall(function() sniperHudRender(seenCodes.lastSteps, seenCodes.wordLimit, seenCodes.sniperStatus, seenCodes.enabled) end)
end

local function setSniperResult(success, detail)
    seenCodes.sniperStatus = success and "SUCCESS" or "FAILED"
    if detail then seenCodes.sniperStatus = seenCodes.sniperStatus .. " · " .. tostring(detail) end
    pcall(function() sniperHudRender(seenCodes.lastSteps, seenCodes.wordLimit, seenCodes.sniperStatus, seenCodes.enabled) end)
    if success then
        logLine("SUCCESS: \"" .. (seenCodes.lastCode ~= "" and seenCodes.lastCode or "?") .. "\"", GREEN)
    else
        logLine("FAILED: " .. tostring(detail or ""), RED)
    end
end

-- ---- redeem flow -------------------------------------------------------
local function fireClick(button)
    pcall(function() if button and button.Activate then button:Activate() end end)
    pcall(function()
        if fireFn then
            fireFn(button.MouseButton1Click)
            fireFn(button.Activated)
        end
    end)
end

local function findFirstChild(arg)
    task.spawn(function()
        pcall(function()
            local result = LP:FindFirstChild("PlayerGui")
            local flag = result and result:FindFirstChild("Codes")
            local codesFolder = flag and flag:FindFirstChild("Codes")
            local text = codesFolder and codesFolder:FindFirstChild("CodeRedeem")
            text = text and text:FindFirstChild("TextBox")
            if text then text.Text = arg end
        end)
    end)
end

function sendChat(arg)
    local val = arg
    val = string.upper(val)
    if seenCodes.seenCodes[val] then
        setSniperResult(false, "DUPLICATE")
        return
    end
    seenCodes.seenCodes[val] = true
    seenCodes.lastCode = val
    if #seenCodes.pending > 0 then
        seenCodes.lastSteps = {}
        for index, word in ipairs(seenCodes.pending) do seenCodes.lastSteps[index] = word end
    elseif #seenCodes.lastSteps == 0 then
        for word in string.gmatch(val, "%S+") do seenCodes.lastSteps[#seenCodes.lastSteps + 1] = word end
    end
    refreshSniperHud("SUBMITTING")
    logLine("Attempting: \"" .. val .. "\"", BLUE)
    task.spawn(function()
        pcall(function()
            local result = LP:FindFirstChild("PlayerGui")
            local flag = result and result:FindFirstChild("Codes")
            if not flag then
                setSniperResult(false, "UI NOT FOUND")
                logLine("Failed to Redeem Code : " .. val .. " (UI Not Found)", RED)
                return
            end
            if flag:IsA("ScreenGui") then flag.Enabled = true end
            local visible = flag:FindFirstChild("Codes")
            if visible and visible:IsA("GuiObject") then visible.Visible = true end
            local redeemFolder = visible and visible:FindFirstChild("CodeRedeem")
            local text = redeemFolder and redeemFolder:FindFirstChild("TextBox")
            local mouseButton1Click = visible and visible:FindFirstChild("Confirm")
            if not text or not mouseButton1Click then
                setSniperResult(false, "REDEEM UI MISSING")
                logLine("Failed to Redeem Code : " .. val .. " (UI Missing)", RED)
                return
            end
            text.Text = val
            if seenCodes.fast then task.wait(0.01) else task.wait(0.1) end
            local function fn()
                fireClick(mouseButton1Click)
            end
            if seenCodes.spam then
                for _ = 1, 20 do fn(); task.wait() end
            else
                fn()
            end
            task.wait(0.1)
            if text.Text == val then text.Text = "" end
        end)
    end)
    task.delay(8, function()
        if seenCodes.enabled and seenCodes.lastCode == val and seenCodes.sniperStatus == "SUBMITTING" then
            setSniperResult(false, "NO REDEEM RESULT")
        end
    end)
end

local function pushWords(arg, limit)
    for key in string.gmatch(arg, "%S+") do
        if #key >= 1 and string.match(key, "^[%w_%-]+$") then
            table.insert(seenCodes.pending, key)
            seenCodes.lastSteps = {}
            for index, word in ipairs(seenCodes.pending) do seenCodes.lastSteps[index] = word end
            refreshSniperHud("STEP " .. tostring(#seenCodes.pending) .. " / " .. tostring(limit))
            logLine("Step: " .. key .. " (" .. #seenCodes.pending .. "/" .. limit .. ")", BLUE)
            findFirstChild(table.concat(seenCodes.pending, " "))
            if #seenCodes.pending >= limit then
                local tbl = table.concat(seenCodes.pending, " ")
                seenCodes.pending = {}
                seenCodes.awaiting = false
                seenCodes.awaitingAnswer = false
                sendChat(tbl)
            end
        end
    end
end

-- ---- message processing (system vs player) ----------------------------
local function logMessage(arg, lower)
    if not seenCodes.enabled then return end
    if arg == nil or arg == "" then return end
    local result = stripHtml(arg)
    local str = string.match(result, "^([%w_]+):%s")
    if str then
        local find = string.lower(str)
        if string.find(find, "jumpscare", 1, true) or string.find(find, "devfreez", 1, true) then
            result = string.sub(result, #str + 2)
        end
    end
    if result == "" then return end
    local lowered = string.lower(result)
    if seenCodes.sniperStatus == "SUBMITTING" and (
        string.find(lowered, "success", 1, true)
        or string.find(lowered, "redeemed", 1, true)
        or string.find(lowered, "you got", 1, true)
        or string.find(lowered, "code accepted", 1, true)
    ) then
        setSniperResult(true, seenCodes.lastCode)
    end
    for _, val in ipairs({
        "sold out", "invalid", "failed", "expired", "already",
        "admin abuse", "minute", "second", "min ", "sec ",
    }) do
        if string.find(lowered, val, 1, true) then
            if seenCodes.sniperStatus == "SUBMITTING" and (val == "invalid" or val == "failed" or val == "expired" or val == "already") then
                setSniperResult(false, string.upper(val))
            end
            if seenCodes.logAll then logLine(result, Color3.fromRGB(150, 180, 220)) end
            seenCodes.awaitingAnswer = false
            return
        end
    end
    if seenCodes.seenMessages[result] then return end
    seenCodes.seenMessages[result] = true
    task.delay(1, function() seenCodes.seenMessages[result] = nil end)
    if lower == nil then return end
    local lowerText = string.lower(tostring(lower))
    local matchEnd = MatchTrigger(lowered)
    local flag = lowerText == "system" or lowerText == "global" or lowerText == "admin"
        or lowerText == "server" or lowerText == "jumpscare" or lowerText == "devfreez"
        or lowerText == "ridle"
    if not flag and not (seenCodes.awaiting and seenCodes.awaitingAnswer) then
        if seenCodes.logAll then logLine(result, Color3.fromRGB(150, 180, 220)) end
        return
    end
    if string.find(lowerText, "global", 1, true) then
        local isFiltered = string.find(lowered, "jumpscare", 1, true) or string.find(lowered, "devfreez", 1, true)
            or string.find(lowered, "system", 1, true)
        if not isFiltered then isFiltered = MatchTrigger(lowered) ~= nil end
        if not isFiltered then return end
    end
    local processed = matchEnd ~= nil
    local cleaned = ""
    if processed then cleaned = CleanAnswer(result, matchEnd) end
    if processed then
        seenCodes.awaiting = true
        seenCodes.awaitingAnswer = false
        if cleaned == "" then
            if lowerText == "gui" then return end
            logLine("Trigger found! Waiting for answer...", Color3.fromRGB(255, 200, 100))
            seenCodes.awaitingAnswer = true
            return
        end
        local mathResult = evalMath(cleaned)
        if mathResult then
            logLine("[SYSTEM] Solved: " .. cleaned .. " = " .. mathResult, GREEN)
            sendChat(mathResult)
            seenCodes.awaiting = false
            seenCodes.awaitingAnswer = false
            return
        end
        pushWords(cleaned, seenCodes.wordLimit)
        return
    end
    if seenCodes.awaitingAnswer and seenCodes.awaiting then
        local mathValue = evalMath(result)
        if mathValue then
            logLine("[SYSTEM] Solved: " .. result .. " = " .. mathValue, GREEN)
            sendChat(mathValue)
            seenCodes.awaiting = false
            seenCodes.awaitingAnswer = false
            return
        end
        pushWords(result, seenCodes.wordLimit)
        return
    end
    if MentionTrigger(result) and seenCodes.logAll then
        logLine("[NO TRIGGER] " .. result, Color3.fromRGB(255, 170, 90))
    elseif seenCodes.logAll then
        logLine(result, Color3.fromRGB(150, 180, 220))
    end
end

-- ---- listener ----------------------------------------------------------
local chatConns = {}
local function watchForChat()
    pcall(function()
        local tcs = game:GetService("TextChatService")
        if tcs and tcs.MessageReceived then
            table.insert(chatConns, tcs.MessageReceived:Connect(function(msg)
                pcall(function()
                    if not seenCodes.enabled then return end
                    local flag = msg and msg.Text
                    if typeof(flag) ~= "string" or flag == "" then return end
                    -- FIX: a player-originated message carries a TextSource;
                    -- system/game announcements do not. Player lines are
                    -- logged only and never auto-redeem a code.
                    local source = "SYSTEM"
                    pcall(function() if msg.TextSource then source = "PLAYER" end end)
                    logMessage(flag, source)
                end)
            end))
        end
    end)
end

local function setCodes(arg)
    seenCodes.enabled = arg == true
    if seenCodes.enabled then
        watchForChat()
        refreshSniperHud("LISTENING")
        logLine("Code Sniper: ON", GREEN)
    else
        for _, c in ipairs(chatConns) do pcall(function() c:Disconnect() end) end
        chatConns = {}
        refreshSniperHud("OFF")
        logLine("Code Sniper: OFF", Color3.fromRGB(255, 200, 100))
    end
end

-- Logic hooks so the menu's toggle system drives the sniper
function Logic.sniper(on) setCodes(on) end
Logic["spam_submit"] = function(on) seenCodes.spam = on == true; SetBool("spam_submit", seenCodes.spam) end
Logic["fast_redeem"] = function(on) seenCodes.fast = on == true; SetBool("fast_redeem", seenCodes.fast) end
Logic["log_all"] = function(on) seenCodes.logAll = on == true; SetBool("log_all", seenCodes.logAll) end

-- ---- page UI -----------------------------------------------------------
do
    local info = newSection(sniper, "Code Sniper", "Авто-поиск и активация кодов из анонсов", "key", true)
    addToggle(info, "sniper", "Включить Code Sniper", false, true)
    addToggle(info, "spam_submit", "Spam Submit (×20)", false, true)
    addToggle(info, "fast_redeem", "Fast Redeem (0.01с)", true, true)
    addToggle(info, "log_all", "Показывать все сообщения", true, true)
    local note = block(sniper, 46)
    text(note, "Ловит коды, загадки, математику, анаграммы и перемешанные слова. Любая опечатка подходит: USSE, UUSEEE, \"u s e  c o d e\", c0de, ridle. Лишние буквы и разделители не важны.", 10, DIM, {
        Position = UDim2.fromOffset(12, 4), Size = UDim2.new(1, -24, 1, -8), TextWrapped = true,
        TextYAlignment = Enum.TextYAlignment.Top,
    })
end

do
    local setSec = newSection(sniper, "Настройки", "Поведение снайпера", "sliders", true)
    local wlRow = newRow(setSec, 38)
    text(wlRow, "Лимит слов", 12, WHITE, { Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -134, 1, 0) })
    local wlLabel = text(wlRow, tostring(seenCodes.wordLimit), 11, ACCENT2, {
        AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -64, 0.5, 0),
        Size = UDim2.fromOffset(26, 20), TextXAlignment = Enum.TextXAlignment.Center,
    })
    local minus = button(wlRow, "-", 8, { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -94, 0.5, 0), Size = UDim2.fromOffset(22, 22) })
    local plus = button(wlRow, "+", 8, { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0), Size = UDim2.fromOffset(22, 22) })
    paint(function()
        minus.BackgroundColor3 = theme.color; minus.TextColor3 = theme.on
        plus.BackgroundColor3 = theme.color; plus.TextColor3 = theme.on
        wlLabel.TextColor3 = theme.color
    end)
    connect(minus.Activated, function()
        seenCodes.wordLimit = math.max(1, seenCodes.wordLimit - 1)
        wlLabel.Text = tostring(seenCodes.wordLimit)
        seenCodes.pending = {}
        SetSetting("word_limit", tostring(seenCodes.wordLimit))
    end)
    connect(plus.Activated, function()
        seenCodes.wordLimit = math.min(10, seenCodes.wordLimit + 1)
        wlLabel.Text = tostring(seenCodes.wordLimit)
        seenCodes.pending = {}
        SetSetting("word_limit", tostring(seenCodes.wordLimit))
    end)

    local pvRow = newRow(setSec, 38)
    text(pvRow, "Превью HUD", 12, WHITE, { Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -134, 1, 0) })
    local pvBtn = button(pvRow, "Превью", 8, { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -8, 0.5, 0), Size = UDim2.fromOffset(112, 26) })
    paint(function() pvBtn.BackgroundColor3 = theme.color; pvBtn.TextColor3 = theme.on end)
    local previewRun = 0
    connect(pvBtn.Activated, function()
        previewRun = previewRun + 1
        local runId = previewRun
        local sample = { "I", "LOVE", "BRO" }
        if sniperHudRender then pcall(sniperHudRender, { sample[1] }, 3, "LISTENING", true) end
        task.delay(0.45, function()
            if runId == previewRun and sniperHudRender then pcall(sniperHudRender, { sample[1], sample[2] }, 3, "LISTENING", true) end
        end)
        task.delay(0.9, function()
            if runId == previewRun and sniperHudRender then pcall(sniperHudRender, sample, 3, "SUCCESS", true) end
        end)
        task.delay(3.8, function()
            if runId ~= previewRun or not sniperHudRender then return end
            local actualWords = #seenCodes.pending > 0 and seenCodes.pending or seenCodes.lastSteps
            pcall(sniperHudRender, actualWords, seenCodes.wordLimit, seenCodes.sniperStatus, seenCodes.enabled)
        end)
    end)
end

do
    local logSec = newSection(sniper, "Лог", "События и анонсы сервера", "chat", false)
    local logRow = newRow(logSec, 220)
    sniperLogHolder = logRow
    sniperLog = new("ScrollingFrame", {
        Position = UDim2.fromOffset(8, 6), Size = UDim2.new(1, -16, 1, -12),
        BackgroundTransparency = 1, ScrollBarThickness = 3,
        ScrollBarImageColor3 = WHITE, ScrollBarImageTransparency = 0.6,
        ScrollingDirection = Enum.ScrollingDirection.Y, CanvasSize = UDim2.new(),
        Parent = sniperLogHolder,
    }, { list(3) })
end

refreshSniperHud("READY")


-- Пилюля и логотип ----------------------------------------------------------
local pill = new("Frame", { AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 8), Size = UDim2.fromOffset(300, 65), BackgroundTransparency = 1, Visible = false, Parent = gui })
local pillScale = scaleFor(pill)
makeBanner(pill)
local pillOpen = button(pill, "", 0, { Name = "PillOpen", Size = UDim2.fromScale(0.78, 1), BackgroundTransparency = 1 })
local pillLink = button(pill, "", 0, { Name = "PillLink", Position = UDim2.fromScale(0.78, 0), Size = UDim2.fromScale(0.22, 1), BackgroundTransparency = 1 })

local bubble = panel(gui, 0, { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 44, 0.5, 0), Size = UDim2.fromOffset(58, 58), BackgroundColor3 = DARK, Visible = false })
local bubbleScale = scaleFor(bubble)
makeLogo(bubble, 28)
local bubbleOpen = button(bubble, "", 0, { Name = "BubbleOpen", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1 })

local views = {
	window = { frame = main, scale = mainScale },
	pill = { frame = pill, scale = pillScale },
	logo = { frame = bubble, scale = bubbleScale },
}
local state = "window"

local function setState(target)
	if state == target then return end
	local previous = views[state]
	state = target
	tween(previous.scale, { Scale = baseScale * 0.55 }, 0.14)
	task.delay(0.14, function()
		previous.frame.Visible = false
		if state ~= target then return end
		local view = views[target]
		view.frame.Visible = true
		view.scale.Scale = baseScale * 0.55
		tween(view.scale, { Scale = baseScale }, 0.28, Enum.EasingStyle.Back)
	end)
end

-- нажатие открывает, движение перетаскивает
local function movable(handle, target, onTap, inset)
	local pressed, origin, moved
	drag(handle, function(input)
		pressed, origin, moved = input.Position, target.Position, false
	end, function(input)
		local delta, view = input.Position - pressed, gui.AbsoluteSize
		if math.abs(delta.X) + math.abs(delta.Y) > 8 then moved = true end
		if not moved then return end
		local pad = inset and inset() or 0
		local x = math.clamp(origin.X.Scale * view.X + origin.X.Offset + delta.X, 0, view.X)
		local y = math.clamp(origin.Y.Scale * view.Y + origin.Y.Offset + delta.Y, pad, view.Y + pad - 30)
		target.Position = UDim2.fromOffset(x, y)
	end, function()
		if not moved and onTap then onTap() end
	end)
end

movable(top, main, nil, function() return H * mainScale.Scale / 2 end)
movable(pillOpen, pill, function() setState("window") end)
movable(pillLink, pill, copyDiscord)
movable(bubbleOpen, bubble, function() setState("window") end)
connect(minButton.Activated, function() setState("pill") end)
connect(closeButton.Activated, function() setState("logo") end)
connect(bellButton.Activated, function()
	Controls.notifications(not Flags.notifications)
	save()
	toast("Уведомления включены")
end)

connect(UIS.InputBegan, function(input, busy)
	if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
	if waitingKey then
		waitingKey = false
		keyName = input.KeyCode.Name
		Flags.key = keyName
		keyButton.Text = keyName
		save()
	elseif not busy and input.KeyCode.Name == keyName then
		setState(state == "window" and "pill" or "window")
	end
end)

-- Обновление цифр -----------------------------------------------------------
local frames, last, started = 0, os.clock(), os.clock()
connect(RunService.RenderStepped, function()
	frames = frames + 1
	local now = os.clock()
	for _, gradient in ipairs(rims) do gradient.Rotation = (now * 35) % 360 end
	if now - last < 1 then return end
	local fps = math.floor(frames / (now - last) + 0.5)
	frames, last = 0, now
	local ping = 0
	pcall(function() ping = math.floor(LP:GetNetworkPing() * 1000 + 0.5) end)
	local count = #Players:GetPlayers()

	perfText.Text = fps .. " FPS · " .. ping .. " ms"
	homeStats[1].Text = tostring(fps)
	homeStats[2].Text = ping .. " ms"
	homeStats[3].Text = tostring(count)
	homeStats[4].Text = clockText(math.floor(now - started))
	serverStats[1].Text = count .. " / " .. Players.MaxPlayers
	serverStats[2].Text = ping .. " ms"
	serverStats[3].Text = clockText(math.floor(workspace.DistributedGameTime))
	updateDistances()

	if deadline then
		local left = math.ceil(deadline - now)
		if left > 0 then
			timerLabel.Text = "Осталось " .. clockText(left)
		else
			stopTimer()
			toast("Время! Admin Abuse начинается", true)
			pcall(function()
				local sound = new("Sound", { SoundId = "rbxasset://sounds/electronicpingshort.wav", Volume = 1, Parent = gui })
				sound:Play()
			end)
		end
	end
end)

function unload()
	env.HISANNO_Close = nil
	pcall(Logic.fpsBoost, false)
	if Flags.hideHud then pcall(Logic.hideHud, false) end
	if watching then pcall(watch, nil) end
	if fovTouched and workspace.CurrentCamera then workspace.CurrentCamera.FieldOfView = originalFov end
	if zoomTouched then LP.CameraMaxZoomDistance = originalZoom end
	for _, connection in ipairs(connections) do connection:Disconnect() end
	gui:Destroy()
end

paint(styleTabs)
selectPage(home)
fit()
env.HISANNO_Close = unload
toast("HISANNO готов", true)
