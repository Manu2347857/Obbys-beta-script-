-- SCRIPT EDUCATIVO / DEMO
local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local humanoid = char:WaitForChild("Humanoid")
local root = char:WaitForChild("HumanoidRootPart")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

-- VARIABLES
local flying = false
local flySpeed = 60
local moveDir = Vector3.zero

-- GUI
local gui = Instance.new("ScreenGui", player.PlayerGui)
local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0, 260, 0, 330)
frame.Position = UDim2.new(0.05, 0, 0.2, 0)
frame.BackgroundColor3 = Color3.fromRGB(30,30,30)

local function label(text, y)
	local l = Instance.new("TextLabel", frame)
	l.Text = text
	l.Position = UDim2.new(0, 10, 0, y)
	l.Size = UDim2.new(1, -20, 0, 20)
	l.TextColor3 = Color3.new(1,1,1)
	l.BackgroundTransparency = 1
end

local function button(text, y, func)
	local b = Instance.new("TextButton", frame)
	b.Text = text
	b.Position = UDim2.new(0, 10, 0, y)
	b.Size = UDim2.new(1, -20, 0, 30)
	b.BackgroundColor3 = Color3.fromRGB(60,60,60)
	b.TextColor3 = Color3.new(1,1,1)
	b.MouseButton1Click:Connect(func)
end

local function textbox(y, placeholder)
	local t = Instance.new("TextBox", frame)
	t.Position = UDim2.new(0, 10, 0, y)
	t.Size = UDim2.new(1, -20, 0, 30)
	t.PlaceholderText = placeholder
	t.BackgroundColor3 = Color3.fromRGB(45,45,45)
	t.TextColor3 = Color3.new(1,1,1)
	return t
end

-- VELOCIDAD
label("Velocidad (max 250)", 10)
local speedBox = textbox(35, "Ej: 100")

button("Aplicar Velocidad", 70, function()
	local val = tonumber(speedBox.Text)
	if val then
		if val > 250 then val = 250 end
		if val < 16 then val = 16 end
		humanoid.WalkSpeed = val
	end
end)

-- FLY
button("Fly ON / OFF", 115, function()
	flying = not flying
	humanoid.PlatformStand = flying
end)

-- VELOCIDAD DE FLY
label("Velocidad Fly", 155)
local flyBox = textbox(180, "Ej: 80")

button("Aplicar Fly Speed", 215, function()
	local val = tonumber(flyBox.Text)
	if val then
		if val > 250 then val = 250 end
		if val < 10 then val = 10 end
		flySpeed = val
	end
end)

-- MOVIMIENTO FLY
UIS.InputBegan:Connect(function(input, gpe)
	if gpe then return end
	if input.KeyCode == Enum.KeyCode.W then moveDir += Vector3.new(0,0,-1) end
	if input.KeyCode == Enum.KeyCode.S then moveDir += Vector3.new(0,0,1) end
	if input.KeyCode == Enum.KeyCode.A then moveDir += Vector3.new(-1,0,0) end
	if input.KeyCode == Enum.KeyCode.D then moveDir += Vector3.new(1,0,0) end
	if input.KeyCode == Enum.KeyCode.Space then moveDir += Vector3.new(0,1,0) end
	if input.KeyCode == Enum.KeyCode.LeftControl then moveDir += Vector3.new(0,-1,0) end
end)

UIS.InputEnded:Connect(function(input)
	if input.KeyCode == Enum.KeyCode.W then moveDir -= Vector3.new(0,0,-1) end
	if input.KeyCode == Enum.KeyCode.S then moveDir -= Vector3.new(0,0,1) end
	if input.KeyCode == Enum.KeyCode.A then moveDir -= Vector3.new(-1,0,0) end
	if input.KeyCode == Enum.KeyCode.D then moveDir -= Vector3.new(1,0,0) end
	if input.KeyCode == Enum.KeyCode.Space then moveDir -= Vector3.new(0,1,0) end
	if input.KeyCode == Enum.KeyCode.LeftControl then moveDir -= Vector3.new(0,-1,0) end
end)

RunService.RenderStepped:Connect(function()
	if flying then
		root.Velocity = moveDir.Unit * flySpeed
	end
end)
