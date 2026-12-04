--==================================================
-- GLASS HUB | EYTAN
-- Caletck111 | LIQUID GLASS
-- Android | Delta
--==================================================

local BACKGROUND_ASSET_ID = "rbxassetid://73234443071509"

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
if not player then return end

local parentGui

pcall(function()
	if typeof(gethui) == "function" then
		parentGui = gethui()
	end
end)

parentGui = parentGui or player:WaitForChild("PlayerGui")

local previous = parentGui:FindFirstChild("GlassHub")
if previous then
	previous:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "GlassHub"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.DisplayOrder = 999
gui.Parent = parentGui

local deleted = false
local autoclicking = false
local minimized = false

--==================================================
-- FUNCIONES
--==================================================

local function tween(obj, properties, duration, style, direction)
	local t = TweenService:Create(
		obj,
		TweenInfo.new(
			duration or 0.25,
			style or Enum.EasingStyle.Quint,
			direction or Enum.EasingDirection.Out
		),
		properties
	)
	t:Play()
	return t
end

local function round(obj, radius)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, radius)
	c.Parent = obj
	return c
end

local function outline(obj, transparency, thickness)
	local s = Instance.new("UIStroke")
	s.Color = Color3.fromRGB(235, 240, 255)
	s.Transparency = transparency or 0.55
	s.Thickness = thickness or 1
	s.Parent = obj
	return s
end

local function gradient(obj, color1, color2, rotation)
	local g = Instance.new("UIGradient")
	g.Color = ColorSequence.new(color1, color2)
	g.Rotation = rotation or 45
	g.Parent = obj
	return g
end

local function label(parent, text, position, size, textSize)
	local l = Instance.new("TextLabel")
	l.BackgroundTransparency = 1
	l.Text = text
	l.Position = position
	l.Size = size
	l.TextColor3 = Color3.fromRGB(245, 246, 250)
	l.Font = Enum.Font.GothamMedium
	l.TextSize = textSize or 14
	l.TextWrapped = true
	l.TextXAlignment = Enum.TextXAlignment.Left
	l.ZIndex = 5
	l.Parent = parent
	return l
end

local function button(parent, text, position, size)
	local b = Instance.new("TextButton")
	b.Text = text
	b.Position = position
	b.Size = size
	b.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	b.BackgroundTransparency = 0.87
	b.TextColor3 = Color3.fromRGB(245, 246, 250)
	b.Font = Enum.Font.GothamMedium
	b.TextSize = 13
	b.AutoButtonColor = false
	b.ZIndex = 5
	b.Parent = parent

	round(b, 16)
	outline(b, 0.75)

	b.MouseEnter:Connect(function()
		tween(b, {BackgroundTransparency = 0.72}, 0.15)
	end)

	b.MouseLeave:Connect(function()
		tween(b, {BackgroundTransparency = 0.87}, 0.15)
	end)

	return b
end

-- Modal de confirmación (Si / No)
local function askConfirm(questionText, onYes)
	local existing = gui:FindFirstChild("ConfirmModal")
	if existing then
		existing:Destroy()
	end

	local backdrop = Instance.new("Frame")
	backdrop.Name = "ConfirmModal"
	backdrop.Size = UDim2.fromScale(1, 1)
	backdrop.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	backdrop.BackgroundTransparency = 0.55
	backdrop.ZIndex = 30
	backdrop.Parent = gui

	local card = Instance.new("Frame")
	card.AnchorPoint = Vector2.new(0.5, 0.5)
	card.Position = UDim2.fromScale(0.5, 0.5)
	card.Size = UDim2.fromOffset(310, 150)
	card.BackgroundColor3 = Color3.fromRGB(32, 36, 48)
	card.BackgroundTransparency = 0.15
	card.ZIndex = 31
	card.Parent = backdrop
	round(card, 24)
	outline(card, 0.25, 1.4)
	gradient(card, Color3.fromRGB(95, 105, 128), Color3.fromRGB(20, 23, 32), 45)

	local modalScale = Instance.new("UIScale")
	modalScale.Scale = 0.85
	modalScale.Parent = card
	tween(modalScale, {Scale = 1}, 0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

	local qLabel = Instance.new("TextLabel")
	qLabel.Size = UDim2.new(1, -24, 0, 62)
	qLabel.Position = UDim2.new(0, 12, 0, 14)
	qLabel.BackgroundTransparency = 1
	qLabel.Text = questionText
	qLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	qLabel.Font = Enum.Font.GothamBold
	qLabel.TextSize = 16
	qLabel.TextWrapped = true
	qLabel.ZIndex = 32
	qLabel.Parent = card

	local yesBtn = button(card, "Si", UDim2.new(0, 18, 1, -52), UDim2.new(0.5, -24, 0, 38))
	yesBtn.ZIndex = 32

	local noBtn = button(card, "No", UDim2.new(0.5, 6, 1, -52), UDim2.new(0.5, -24, 0, 38))
	noBtn.ZIndex = 32

	yesBtn.MouseButton1Click:Connect(function()
		backdrop:Destroy()
		if onYes then
			onYes()
		end
	end)

	noBtn.MouseButton1Click:Connect(function()
		backdrop:Destroy()
	end)
end

--==================================================
-- TEMAS E IDIOMAS
--==================================================

local themes = {
	Gris = Color3.fromRGB(90, 96, 110),
	Negro = Color3.fromRGB(28, 29, 35),
	Blanco = Color3.fromRGB(190, 195, 210),
	Azul = Color3.fromRGB(50, 105, 180),
	Morado = Color3.fromRGB(115, 70, 175),
	Rojo = Color3.fromRGB(165, 60, 70),
	Verde = Color3.fromRGB(45, 130, 95),
	Rosa = Color3.fromRGB(175, 85, 130)
}

local themeNames = {
	"Gris", "Negro", "Blanco", "Azul",
	"Morado", "Rojo", "Verde", "Rosa"
}

local languages = {
	"Español",
	"English",
	"Русский",
	"Português (Brazil)"
}

local themeIndex = 1
local languageIndex = 1
local currentTheme = themes.Gris
local savedPositions = {}

--==================================================
-- ESCALA ANDROID
--==================================================

local scale = Instance.new("UIScale")
scale.Parent = gui

local function updateScale()
	local camera = workspace.CurrentCamera
	if not camera then return end

	local viewport = camera.ViewportSize

	scale.Scale = math.clamp(
		math.min(viewport.X / 580, viewport.Y / 470),
		0.65,
		1
	)
end

updateScale()

local cameraConnection

local function connectCamera()
	if cameraConnection then
		cameraConnection:Disconnect()
	end

	local camera = workspace.CurrentCamera
	if camera then
		cameraConnection = camera:GetPropertyChangedSignal(
			"ViewportSize"
		):Connect(updateScale)
	end

	updateScale()
end

workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(connectCamera)
connectCamera()

--==================================================
-- BURBUJA G LIQUID GLASS (ARRASTRABLE + TOQUE)
--==================================================

local bubble = Instance.new("TextButton")
bubble.Name = "GlassBubble"
bubble.Size = UDim2.fromOffset(58, 58)
bubble.Position = UDim2.new(0, 18, 0.45, 0)
bubble.BackgroundColor3 = Color3.fromRGB(95, 105, 125)
bubble.BackgroundTransparency = 0.2
bubble.Text = "G"
bubble.TextColor3 = Color3.new(1, 1, 1)
bubble.TextSize = 23
bubble.Font = Enum.Font.GothamBold
bubble.Visible = false
bubble.AutoButtonColor = false
bubble.ZIndex = 6
bubble.Parent = gui

round(bubble, 20)
outline(bubble, 0.2, 1.5)
gradient(
	bubble,
	Color3.fromRGB(150, 160, 180),
	Color3.fromRGB(45, 50, 65),
	45
)

local bubbleScale = Instance.new("UIScale")
bubbleScale.Scale = 1
bubbleScale.Parent = bubble

local bubbleDragging = false
local bubbleMoved = false
local bubbleDragStart
local bubbleStartPosition

bubble.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch then
		bubbleDragging = true
		bubbleMoved = false
		bubbleDragStart = input.Position
		bubbleStartPosition = bubble.Position
		tween(bubbleScale, {Scale = 0.92}, 0.12)
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if bubbleDragging and (
		input.UserInputType == Enum.UserInputType.MouseMovement
		or input.UserInputType == Enum.UserInputType.Touch
	) then
		local delta = input.Position - bubbleDragStart
		if delta.Magnitude > 8 then
			bubbleMoved = true
		end

		bubble.Position = UDim2.new(
			bubbleStartPosition.X.Scale,
			bubbleStartPosition.X.Offset + delta.X,
			bubbleStartPosition.Y.Scale,
			bubbleStartPosition.Y.Offset + delta.Y
		)
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if bubbleDragging and (
		input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch
	) then
		bubbleDragging = false
		tween(bubbleScale, {Scale = 1}, 0.12)

		if not bubbleMoved and typeof(setMinimized) == "function" then
			setMinimized(false)
		end
	end
end)

--==================================================
-- VENTANA PRINCIPAL LARGA (SQUIRCLE)
--==================================================

local WINDOW_WIDTH = 520
local WINDOW_HEIGHT = 420

local main = Instance.new("Frame")
main.Name = "GlassWindow"
main.Size = UDim2.fromOffset(WINDOW_WIDTH, WINDOW_HEIGHT)
main.Position = UDim2.new(0.5, -WINDOW_WIDTH / 2, 0.5, -WINDOW_HEIGHT / 2)
main.BackgroundColor3 = Color3.fromRGB(14, 16, 22)
main.BackgroundTransparency = 0.14
main.ClipsDescendants = true
main.Visible = false
main.ZIndex = 1
main.Parent = gui

round(main, 38)
outline(main, 0.28, 1.4)

local bgChrome = Instance.new("Frame")
bgChrome.Name = "ChromeBackdrop"
bgChrome.Size = UDim2.fromScale(1, 1)
bgChrome.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
bgChrome.BackgroundTransparency = 0.25
bgChrome.BorderSizePixel = 0
bgChrome.ZIndex = 1
bgChrome.Parent = main
round(bgChrome, 38)

local chromeGrad = Instance.new("UIGradient")
chromeGrad.Color = ColorSequence.new{
	ColorSequenceKeypoint.new(0, Color3.fromRGB(15, 17, 23)),
	ColorSequenceKeypoint.new(0.3, Color3.fromRGB(155, 165, 185)),
	ColorSequenceKeypoint.new(0.55, Color3.fromRGB(30, 34, 46)),
	ColorSequenceKeypoint.new(0.82, Color3.fromRGB(185, 195, 215)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(12, 14, 20))
}
chromeGrad.Rotation = 32
chromeGrad.Parent = bgChrome

local bgWallpaper = Instance.new("ImageLabel")
bgWallpaper.Name = "Wallpaper"
bgWallpaper.Size = UDim2.fromScale(1, 1)
bgWallpaper.Position = UDim2.fromScale(0, 0)
bgWallpaper.BackgroundTransparency = 1
bgWallpaper.Image = BACKGROUND_ASSET_ID
bgWallpaper.ImageTransparency = 0.35
bgWallpaper.ScaleType = Enum.ScaleType.Crop
bgWallpaper.ZIndex = 2
bgWallpaper.Parent = main
round(bgWallpaper, 38)

local glassTint = Instance.new("Frame")
glassTint.Name = "GlassTint"
glassTint.Size = UDim2.fromScale(1, 1)
glassTint.BackgroundColor3 = currentTheme
glassTint.BackgroundTransparency = 0.68
glassTint.BorderSizePixel = 0
glassTint.ZIndex = 3
glassTint.Parent = main
round(glassTint, 38)

local shine = Instance.new("Frame")
shine.Size = UDim2.new(1, -28, 0, 1.5)
shine.Position = UDim2.new(0, 14, 0, 8)
shine.BackgroundColor3 = Color3.new(1, 1, 1)
shine.BackgroundTransparency = 0.45
shine.BorderSizePixel = 0
shine.ZIndex = 5
shine.Parent = main
round(shine, 5)

--==================================================
-- CABECERA
--==================================================

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 58)
header.BackgroundTransparency = 1
header.ZIndex = 5
header.Parent = main

local title = label(
	header,
	"GLASS HUB",
	UDim2.new(0, 20, 0, 0),
	UDim2.new(0, 200, 1, 0),
	17
)
title.Font = Enum.Font.GothamBold

local minus = button(
	header,
	"−",
	UDim2.new(1, -76, 0, 14),
	UDim2.fromOffset(29, 29)
)
minus.TextSize = 19

local close = button(
	header,
	"×",
	UDim2.new(1, -39, 0, 14),
	UDim2.fromOffset(29, 29)
)
close.TextSize = 19

close.MouseButton1Click:Connect(function()
	if deleted then return end
	askConfirm("¿Estás seguro de cerrar Glass hub?", function()
		deleted = true
		autoclicking = false
		if cameraConnection then
			cameraConnection:Disconnect()
		end
		gui:Destroy()
	end)
end)

--==================================================
-- ARRASTRAR VENTANA
--==================================================

local windowDragging = false
local windowDragStart
local windowStartPosition

header.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch then
		windowDragging = true
		windowDragStart = input.Position
		windowStartPosition = main.Position
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if windowDragging and (
		input.UserInputType == Enum.UserInputType.MouseMovement
		or input.UserInputType == Enum.UserInputType.Touch
	) then
		local delta = input.Position - windowDragStart

		main.Position = UDim2.new(
			windowStartPosition.X.Scale,
			windowStartPosition.X.Offset + delta.X,
			windowStartPosition.Y.Scale,
			windowStartPosition.Y.Offset + delta.Y
		)
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch then
		windowDragging = false
	end
end)

--==================================================
-- NAVEGACIÓN
--==================================================

local nav = Instance.new("Frame")
nav.Position = UDim2.new(0, 16, 0, 66)
nav.Size = UDim2.new(0, 132, 1, -80)
nav.BackgroundTransparency = 1
nav.ZIndex = 4
nav.Parent = main

local content = Instance.new("Frame")
content.Position = UDim2.new(0, 158, 0, 66)
content.Size = UDim2.new(1, -174, 1, -80)
content.BackgroundTransparency = 1
content.ClipsDescendants = true
content.ZIndex = 4
content.Parent = main

local pages = {}
local navButtons = {}

local function createPage(name)
	local page = Instance.new("ScrollingFrame")
	page.Name = name
	page.Size = UDim2.fromScale(1, 1)
	page.BackgroundTransparency = 1
	page.BorderSizePixel = 0
	page.ScrollBarThickness = 2
	page.ScrollBarImageTransparency = 0.5
	page.CanvasSize = UDim2.new(0, 0, 0, 420)
	page.Visible = false
	page.ZIndex = 5
	page.Parent = content

	pages[name] = page
	return page
end

local function addNav(name, y)
	local b = button(
		nav,
		name,
		UDim2.new(0, 0, 0, y),
		UDim2.new(1, 0, 0, 42)
	)

	navButtons[name] = b
	return b
end

local about = createPage("Sobre mí")
local teleport = createPage("Teleport")
local autoclick = createPage("Autoclicker")
local settings = createPage("Configuración")

addNav("Sobre mí", 0)
addNav("Teleport", 50)
addNav("Autoclicker", 100)
addNav("Configuración", 150)

--==================================================
-- SOBRE MÍ
--==================================================

label(
	about,
	"SOBRE MÍ",
	UDim2.new(0, 5, 0, 0),
	UDim2.new(1, -10, 0, 30),
	17
).Font = Enum.Font.GothamBold

local avatarBackdrop = Instance.new("Frame")
avatarBackdrop.Size = UDim2.fromOffset(96, 96)
avatarBackdrop.Position = UDim2.new(0, 5, 0, 40)
avatarBackdrop.BackgroundColor3 = Color3.fromRGB(115, 120, 135)
avatarBackdrop.ZIndex = 5
avatarBackdrop.Parent = about

round(avatarBackdrop, 48)
outline(avatarBackdrop, 0.12, 3)
gradient(
	avatarBackdrop,
	Color3.fromRGB(215, 220, 230),
	Color3.fromRGB(65, 70, 85),
	45
)

local avatar = Instance.new("ImageLabel")
avatar.Size = UDim2.fromOffset(82, 82)
avatar.Position = UDim2.fromOffset(7, 7)
avatar.BackgroundColor3 = Color3.fromRGB(35, 38, 45)
avatar.ZIndex = 6
avatar.Parent = avatarBackdrop

round(avatar, 41)
outline(avatar, 0.3, 1)

task.spawn(function()
	local success, image = pcall(function()
		return Players:GetUserThumbnailAsync(
			player.UserId,
			Enum.ThumbnailType.HeadShot,
			Enum.ThumbnailSize.Size150x150
		)
	end)

	if success and avatar.Parent then
		avatar.Image = image
	end
end)

label(
	about,
	"Eytan",
	UDim2.new(0, 114, 0, 46),
	UDim2.new(1, -120, 0, 25),
	19
).Font = Enum.Font.GothamBold

label(
	about,
	"@Caletck111",
	UDim2.new(0, 114, 0, 74),
	UDim2.new(1, -120, 0, 23),
	14
)

label(
	about,
	"Costa Rica 🇨🇷",
	UDim2.new(0, 114, 0, 100),
	UDim2.new(1, -120, 0, 25),
	14
)

label(
	about,
	"⚠ Este script está hecho 100% con IA.",
	UDim2.new(0, 5, 0, 152),
	UDim2.new(1, -10, 0, 36),
	13
)

label(
	about,
	"Cualquier error, mandarme al privado en TikTok.",
	UDim2.new(0, 5, 0, 194),
	UDim2.new(1, -10, 0, 42),
	13
)

label(
	about,
	"TikTok: eitan.murillo",
	UDim2.new(0, 5, 0, 244),
	UDim2.new(1, -10, 0, 25),
	13
)

--==================================================
-- TELEPORT
--==================================================

label(
	teleport,
	"TELEPORT",
	UDim2.new(0, 5, 0, 0),
	UDim2.new(1, -10, 0, 30),
	17
).Font = Enum.Font.GothamBold

local nameBox = Instance.new("TextBox")
nameBox.Size = UDim2.new(1, -10, 0, 38)
nameBox.Position = UDim2.new(0, 5, 0, 38)
nameBox.PlaceholderText = "Poner nombre"
nameBox.Text = ""
nameBox.ClearTextOnFocus = false
nameBox.Font = Enum.Font.Gotham
nameBox.TextSize = 13
nameBox.TextColor3 = Color3.new(1, 1, 1)
nameBox.PlaceholderColor3 = Color3.fromRGB(190, 190, 200)
nameBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
nameBox.BackgroundTransparency = 0.87
nameBox.ZIndex = 5
nameBox.Parent = teleport

round(nameBox, 15)
outline(nameBox, 0.8)

local saveButton = button(
	teleport,
	"Guardar posición",
	UDim2.new(0, 5, 0, 84),
	UDim2.new(1, -10, 0, 38)
)

local positionList = Instance.new("ScrollingFrame")
positionList.Position = UDim2.new(0, 5, 0, 130)
positionList.Size = UDim2.new(1, -10, 0, 210)
positionList.BackgroundTransparency = 1
positionList.BorderSizePixel = 0
positionList.ScrollBarThickness = 2
positionList.CanvasSize = UDim2.new(0, 0, 0, 0)
positionList.ZIndex = 5
positionList.Parent = teleport

local positionLayout = Instance.new("UIListLayout")
positionLayout.Padding = UDim.new(0, 7)
positionLayout.Parent = positionList

positionLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
	positionList.CanvasSize = UDim2.new(
		0, 0, 0,
		positionLayout.AbsoluteContentSize.Y + 8
	)
end)

local pointCounter = 0

saveButton.MouseButton1Click:Connect(function()
	local character = player.Character
	local root = character and character:FindFirstChild("HumanoidRootPart")

	if not root then
		return
	end

	pointCounter += 1
	local name = nameBox.Text:gsub("^%s*(.-)%s*$", "%1")
	if name == "" then
		name = "Punto " .. tostring(pointCounter)
	end

	savedPositions[name] = root.CFrame

	local rowFrame = Instance.new("Frame")
	rowFrame.Size = UDim2.new(1, 0, 0, 38)
	rowFrame.BackgroundTransparency = 1
	rowFrame.ZIndex = 5
	rowFrame.Parent = positionList

	local positionButton = button(
		rowFrame,
		"↗  " .. name,
		UDim2.new(0, 0, 0, 0),
		UDim2.new(1, -44, 1, 0)
	)

	local deleteRowBtn = button(
		rowFrame,
		"×",
		UDim2.new(1, -38, 0, 0),
		UDim2.fromOffset(38, 38)
	)
	deleteRowBtn.TextSize = 17

	positionButton.MouseButton1Click:Connect(function()
		local char = player.Character
		local hrp = char and char:FindFirstChild("HumanoidRootPart")

		if hrp and savedPositions[name] then
			hrp.CFrame = savedPositions[name]
		end
	end)

	deleteRowBtn.MouseButton1Click:Connect(function()
		askConfirm("¿Estás seguro de borrarlo?", function()
			savedPositions[name] = nil
			rowFrame:Destroy()
		end)
	end)

	nameBox.Text = ""
end)

--==================================================
-- AUTOCLICKER
--==================================================

label(
	autoclick,
	"AUTOCLICKER",
	UDim2.new(0, 5, 0, 0),
	UDim2.new(1, -10, 0, 30),
	17
).Font = Enum.Font.GothamBold

label(
	autoclick,
	"Control de clics",
	UDim2.new(0, 5, 0, 40),
	UDim2.new(1, -10, 0, 25),
	13
)

local startClick = button(
	autoclick,
	"Prender",
	UDim2.new(0, 5, 0, 80),
	UDim2.new(1, -10, 0, 38)
)

local stopClick = button(
	autoclick,
	"Parar",
	UDim2.new(0, 5, 0, 126),
	UDim2.new(1, -10, 0, 38)
)

local clickStatus = label(
	autoclick,
	"Estado: apagado",
	UDim2.new(0, 5, 0, 178),
	UDim2.new(1, -10, 0, 30),
	13
)

startClick.MouseButton1Click:Connect(function()
	if autoclicking then return end

	if typeof(mouse1click) ~= "function" then
		clickStatus.Text = "Delta no admite mouse1click"
		return
	end

	autoclicking = true
	clickStatus.Text = "Estado: encendido"

	task.spawn(function()
		while autoclicking and not deleted do
			pcall(mouse1click)
			task.wait(0.1)
		end
	end)
end)

stopClick.MouseButton1Click:Connect(function()
	autoclicking = false
	clickStatus.Text = "Estado: apagado"
end)

--==================================================
-- CONFIGURACIÓN
--==================================================

label(
	settings,
	"CONFIGURACIÓN",
	UDim2.new(0, 5, 0, 0),
	UDim2.new(1, -10, 0, 30),
	17
).Font = Enum.Font.GothamBold

label(
	settings,
	"Tema visual",
	UDim2.new(0, 5, 0, 42),
	UDim2.new(1, -10, 0, 24),
	13
)

local themeButton = button(
	settings,
	"Tema: Gris",
	UDim2.new(0, 5, 0, 75),
	UDim2.new(1, -10, 0, 40)
)

local languageButton = button(
	settings,
	"Idioma: Español",
	UDim2.new(0, 5, 0, 127),
	UDim2.new(1, -10, 0, 40)
)

label(
	settings,
	"Gracias por usar Glass Hub",
	UDim2.new(0, 5, 0, 190),
	UDim2.new(1, -10, 0, 30),
	13
)

themeButton.MouseButton1Click:Connect(function()
	themeIndex = themeIndex % #themeNames + 1

	local name = themeNames[themeIndex]
	currentTheme = themes[name]

	themeButton.Text = "Tema: " .. name
	glassTint.BackgroundColor3 = currentTheme
	bubble.BackgroundColor3 = currentTheme
end)

languageButton.MouseButton1Click:Connect(function()
	languageIndex = languageIndex % #languages + 1
	languageButton.Text = "Idioma: " .. languages[languageIndex]
end)

--==================================================
-- ANIMACIÓN DE PÁGINAS, MINIMIZAR Y APERTURA
--==================================================

local mainScale = Instance.new("UIScale")
mainScale.Scale = 0.82
mainScale.Parent = main

local function showPage(name)
	for pageName, page in pairs(pages) do
		page.Visible = (pageName == name)
		if pageName == name then
			page.Position = UDim2.new(0, 14, 0, 0)
			tween(page, {Position = UDim2.new(0, 0, 0, 0)}, 0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		end
	end

	for btnName, btn in pairs(navButtons) do
		local active = (btnName == name)
		tween(btn, {
			BackgroundTransparency = active and 0.65 or 0.87
		}, 0.15)
	end
end

for name, btn in pairs(navButtons) do
	btn.MouseButton1Click:Connect(function()
		showPage(name)
	end)
end

function setMinimized(state)
	minimized = state

	if minimized then
		local centerPos = UDim2.new(0.5, -WINDOW_WIDTH / 2, 0.5, -WINDOW_HEIGHT / 2)
		local outPos = UDim2.new(0.5, -WINDOW_WIDTH / 2, 0.5, -WINDOW_HEIGHT / 2 + 28)
		main.Position = centerPos

		tween(mainScale, {Scale = 0.82}, 0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
		local moveOut = tween(main, {Position = outPos}, 0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

		moveOut.Completed:Once(function()
			if minimized then
				main.Visible = false
				bubble.Visible = true
				bubbleScale.Scale = 0.6
				tween(bubbleScale, {Scale = 1}, 0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
			end
		end)
	else
		bubble.Visible = false
		local targetPos = UDim2.new(0.5, -WINDOW_WIDTH / 2, 0.5, -WINDOW_HEIGHT / 2)
		main.Position = UDim2.new(0.5, -WINDOW_WIDTH / 2, 0.5, -WINDOW_HEIGHT / 2 + 28)
		main.Visible = true
		mainScale.Scale = 0.82

		tween(mainScale, {Scale = 1}, 0.26, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
		tween(main, {Position = targetPos}, 0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
	end
end

minus.MouseButton1Click:Connect(function()
	setMinimized(true)
end)

--==================================================
-- INTRO ESTILO TIKTOK (EITAN -> CALETCK111 -> GLASS HUB)
--==================================================

local function playIntro(onFinish)
	local introOverlay = Instance.new("Frame")
	introOverlay.Name = "IntroOverlay"
	introOverlay.Size = UDim2.fromScale(1, 1)
	introOverlay.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
	introOverlay.BackgroundTransparency = 0
	introOverlay.BorderSizePixel = 0
	introOverlay.ZIndex = 50
	introOverlay.Parent = gui

	local introText = Instance.new("TextLabel")
	introText.AnchorPoint = Vector2.new(0.5, 0.5)
	introText.Position = UDim2.fromScale(0.5, 0.5)
	introText.Size = UDim2.new(0.92, 0, 0, 86)
	introText.BackgroundTransparency = 1
	introText.Text = ""
	introText.TextColor3 = Color3.fromRGB(255, 255, 255)
	introText.TextTransparency = 1
	introText.TextScaled = true
	introText.Font = Enum.Font.GothamBlack
	introText.ZIndex = 51
	introText.Parent = introOverlay

	local textStroke = Instance.new("UIStroke")
	textStroke.Color = Color3.fromRGB(0, 0, 0)
	textStroke.Thickness = 2.5
	textStroke.Transparency = 0.25
	textStroke.Parent = introText

	local textScale = Instance.new("UIScale")
	textScale.Scale = 0.7
	textScale.Parent = introText

	local blastRing = Instance.new("Frame")
	blastRing.AnchorPoint = Vector2.new(0.5, 0.5)
	blastRing.Position = UDim2.fromScale(0.5, 0.5)
	blastRing.Size = UDim2.fromOffset(24, 24)
	blastRing.BackgroundColor3 = Color3.fromRGB(255, 155, 45)
	blastRing.BackgroundTransparency = 0.15
	blastRing.BorderSizePixel = 0
	blastRing.Visible = false
	blastRing.ZIndex = 52
	blastRing.Parent = introOverlay
	round(blastRing, 999)

	task.spawn(function()
		-- 1. Eitan (blanco, golpe rápido)
		introText.Text = "Eitan"
		introText.TextColor3 = Color3.fromRGB(255, 255, 255)
		introText.TextTransparency = 0
		textScale.Scale = 0.65
		tween(textScale, {Scale = 1.08}, 0.16, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
		task.wait(0.18)
		tween(textScale, {Scale = 1.0}, 0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		task.wait(0.55)
		introText.TextTransparency = 1
		task.wait(0.12)

		-- 2. Caletck111 (naranja tipo acento del video)
		introText.Text = "Caletck111"
		introText.TextColor3 = Color3.fromRGB(255, 155, 45)
		introText.TextTransparency = 0
		textScale.Scale = 0.65
		tween(textScale, {Scale = 1.08}, 0.16, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
		task.wait(0.18)
		tween(textScale, {Scale = 1.0}, 0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		task.wait(0.6)
		introText.TextTransparency = 1
		task.wait(0.12)

		-- 3. Explosión -> GLASS HUB
		introText.Text = "GLASS HUB"
		introText.TextColor3 = Color3.fromRGB(255, 255, 255)
		introText.TextTransparency = 0
		textScale.Scale = 0.3

		blastRing.Visible = true
		blastRing.Size = UDim2.fromOffset(20, 20)
		blastRing.BackgroundTransparency = 0.1
		tween(blastRing, {Size = UDim2.fromOffset(760, 760), BackgroundTransparency = 1}, 0.42, Enum.EasingStyle.Expo, Enum.EasingDirection.Out)

		tween(textScale, {Scale = 1.28}, 0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
		task.wait(0.24)
		tween(textScale, {Scale = 1.0}, 0.14, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
		task.wait(0.55)

		tween(introText, {TextTransparency = 1}, 0.18)
		local fadeOut = tween(introOverlay, {BackgroundTransparency = 1}, 0.25)
		fadeOut.Completed:Once(function()
			introOverlay:Destroy()
			if onFinish then
				onFinish()
			end
		end)
	end)
end

showPage("Sobre mí")
playIntro(function()
	setMinimized(false)
end)
