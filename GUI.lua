local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local gui = player:WaitForChild("PlayerGui")

local toggleFarm = RS:WaitForChild("ToggleAutoFarm")
local toggleSell = RS:WaitForChild("ToggleAutoSell")
local tpEvent = RS:WaitForChild("TeleportEvent")

local farmOn, sellOn = false, false

local screen = Instance.new("ScreenGui")
screen.Name = "SawahUI"
screen.Parent = gui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 200, 0, 160)
frame.Position = UDim2.new(0, 10, 0, 10)
frame.BackgroundColor3 = Color3.fromRGB(40, 80, 40)
frame.Parent = screen
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 30)
title.BackgroundColor3 = Color3.fromRGB(60, 120, 60)
title.Text = "SAWAH INDO"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.FredokaOne
title.Parent = frame
Instance.new("UICorner", title).CornerRadius = UDim.new(0, 10)

local function btn(name, y, color)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(0.9, 0, 0, 35)
	b.Position = UDim2.new(0.05, 0, 0, y)
	b.BackgroundColor3 = color
	b.Text = name
	b.TextColor3 = Color3.new(1,1,1)
	b.Font = Enum.Font.GothamBold
	b.Parent = frame
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
	return b
end

local farmBtn = btn("Auto Farm: OFF", 40, Color3.fromRGB(100,100,100))
local sellBtn = btn("Auto Sell: OFF", 80, Color3.fromRGB(100,100,100))
local tpBtn = btn("Teleport", 120, Color3.fromRGB(70, 130, 180))

farmBtn.MouseButton1Click:Connect(function()
	farmOn = not farmOn
	farmBtn.BackgroundColor3 = farmOn and Color3.fromRGB(50,200,50) or Color3.fromRGB(100,100,100)
	farmBtn.Text = farmOn and "Auto Farm: ON" or "Auto Farm: OFF"
	toggleFarm:FireServer(farmOn)
end)

sellBtn.MouseButton1Click:Connect(function()
	sellOn = not sellOn
	sellBtn.BackgroundColor3 = sellOn and Color3.fromRGB(50,200,50) or Color3.fromRGB(100,100,100)
	sellBtn.Text = sellOn and "Auto Sell: ON" or "Auto Sell: OFF"
	toggleSell:FireServer(sellOn)
end)

tpBtn.MouseButton1Click:Connect(function()
	tpEvent:FireServer("Sawah")
end)
