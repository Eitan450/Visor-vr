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
	Color3.fromRGB(45, 50, 
		
