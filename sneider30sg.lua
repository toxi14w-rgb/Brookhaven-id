-- Script hecho por GPT-5
-- Menú de IDs de cuerpo (solo para Brookhaven 🏡RP)
-- Juego original: https://www.roblox.com/games/4924922222/Brookhaven-RP

local gameId = game.PlaceId
if gameId ~= 4924922222 then
	warn("⚠️ Este script solo funciona dentro de Brookhaven 🏡RP.")
	return
end

-- Crea la GUI automáticamente
local ScreenGui = Instance.new("ScreenGui")
local Frame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local CloseButton = Instance.new("TextButton")
local ApplyButton = Instance.new("TextButton")

ScreenGui.Name = "BodyIDChanger"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")

Frame.Parent = ScreenGui
Frame.BackgroundColor3 = Color3.fromRGB(35, 0, 55)
Frame.BorderColor3 = Color3.fromRGB(180, 0, 255)
Frame.BorderSizePixel = 3
Frame.Position = UDim2.new(0.35, 0, 0.25, 0)
Frame.Size = UDim2.new(0, 350, 0, 420)
Frame.Active = true
Frame.Draggable = true
Frame.BackgroundTransparency = 0.1

Title.Parent = Frame
Title.Text = "Cuerpo ID Brookhaven"
Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundTransparency = 1
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 20

CloseButton.Parent = Frame
CloseButton.Text = "X"
CloseButton.Size = UDim2.new(0, 30, 0, 30)
CloseButton.Position = UDim2.new(0.88, 0, 0, 5)
CloseButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.Font = Enum.Font.GothamBold

-- Función para crear cajas con etiquetas
local function CreateLabeledBox(labelText, positionY)
	local Label = Instance.new("TextLabel")
	local Box = Instance.new("TextBox")

	Label.Parent = Frame
	Label.Text = "ID: " .. labelText
	Label.TextColor3 = Color3.fromRGB(255, 255, 255)
	Label.BackgroundTransparency = 1
	Label.Position = UDim2.new(0.05, 0, positionY, 0)
	Label.Size = UDim2.new(0, 120, 0, 25)
	Label.Font = Enum.Font.GothamSemibold
	Label.TextSize = 16

	Box.Parent = Frame
	Box.Size = UDim2.new(0, 200, 0, 25)
	Box.Position = UDim2.new(0.35, 0, positionY, 0)
	Box.BackgroundColor3 = Color3.fromRGB(60, 0, 90)
	Box.TextColor3 = Color3.fromRGB(255, 255, 255)
	Box.PlaceholderText = "Escribe el ID aquí"
	Box.Font = Enum.Font.SourceSans
	Box.TextSize = 16

	return Box
end

-- Crear cajas para cada parte del cuerpo
local HeadBox = CreateLabeledBox("Cabeza", 0.15)
local TorsoBox = CreateLabeledBox("Torso", 0.25)
local RightArmBox = CreateLabeledBox("Brazo Derecho", 0.35)
local LeftArmBox = CreateLabeledBox("Brazo Izquierdo", 0.45)
local RightLegBox = CreateLabeledBox("Pierna Derecha", 0.55)
local LeftLegBox = CreateLabeledBox("Pierna Izquierda", 0.65)

-- Botón aplicar
ApplyButton.Parent = Frame
ApplyButton.Text = "Aplicar Cambios"
ApplyButton.Size = UDim2.new(0.8, 0, 0, 35)
ApplyButton.Position = UDim2.new(0.1, 0, 0.82, 0)
ApplyButton.BackgroundColor3 = Color3.fromRGB(120, 0, 255)
