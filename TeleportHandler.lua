local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local tpEvent = ReplicatedStorage:WaitForChild("TeleportEvent")

local function getChar(player)
	return player.Character or player.CharacterAdded:Wait()
end

local function teleport(player, loc)
	local char = getChar(player)
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hrp then return end
	
	local pos = Vector3.new(0,5,0)
	
	if loc == "Sawah" then
		local t = workspace:FindFirstChild("TanahSawah")
		if t then pos = t.Position + Vector3.new(0,2,0) end
	elseif loc == "Toko" then
		local t = workspace:FindFirstChild("TempatJual")
		if t then pos = t.Position + Vector3.new(0,2,0) end
	end
	
	local ti = TweenInfo.new(0.5, Enum.EasingStyle.Quad)
	local tween = TweenService:Create(hrp, ti, {CFrame = CFrame.new(pos)})
	tween:Play()
	tween.Completed:Wait()
end

tpEvent.OnServerEvent:Connect(function(player, loc)
	teleport(player, loc)
end)
