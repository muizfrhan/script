local Players = game:GetService("Players")
local Debris = game:GetService("Debris")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local toggleEvent = ReplicatedStorage:WaitForChild("ToggleAutoFarm")
local activeFarm = {}

local function getLS(player)
	return player:FindFirstChild("leaderstats")
end

local function getChar(player)
	return player.Character or player.CharacterAdded:Wait()
end

local function findTanah(player)
	local char = getChar(player)
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hrp then return nil end
	
	local parts = workspace:GetDescendants()
	local nearest, dist = nil, math.huge
	for _, p in parts do
		if p:IsA("Part") and p.Name == "TanahSawah" then
			local d = (hrp.Position - p.Position).Magnitude
			if d < dist then
				dist, nearest = d, p
			end
		end
	end
	return nearest
end

local function findPadiBesar(player)
	local char = getChar(player)
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hrp then return nil end
	
	local parts = workspace:GetDescendants()
	local nearest, dist = nil, math.huge
	for _, p in parts do
		if p:IsA("Part") and p.Name == "PadiBesar" then
			local d = (hrp.Position - p.Position).Magnitude
			if d < dist then
				dist, nearest = d, p.Parent
			end
		end
	end
	return nearest
end

local function plant(player, tanah)
	local ls = getLS(player)
	local bibit = ls:FindFirstChild("BibitPadi")
	if not bibit or bibit.Value < 1 then return false end
	
	bibit.Value = bibit.Value - 1
	
	local pos = tanah.Position + Vector3.new(0, 1, 0)
	local model = Instance.new("Model")
	model.Name = "PadiKecil"
	model.Parent = workspace
	
	local part = Instance.new("Part")
	part.Name = "PadiKecil"
	part.Size = Vector3.new(1,1,1)
	part.Position = pos
	part.Anchored = true
	part.BrickColor = BrickColor.new("Dark green")
	part.Parent = model
	
	Instance.new("ClickDetector", part)
	
	task.delay(15, function()
		if not model or not model.Parent then return end
		model.Name = "PadiBesar"
		for _, c in model:GetChildren() do
			if c:IsA("Part") then
				c.Name = "PadiBesar"
				c.Size = Vector3.new(2, 2.5, 2)
				c.BrickColor = BrickColor.new("Bright green")
				local cd = Instance.new("ClickDetector")
				cd.Parent = c
				cd.MouseClick:Connect(function(pl)
					if pl.UserId ~= player.UserId then return end
					local ls = getLS(pl)
					if ls then
						ls.Beras.Value = ls.Beras.Value + 5
					end
					Debris:AddItem(model, 0)
				end)
			end
		end
	end)
	return true
end

local function harvest(player, model)
	local ls = getLS(player)
	if ls then
		ls.Beras.Value = ls.Beras.Value + 5
	end
	Debris:AddItem(model, 0)
end

local function startAutoFarm(player)
	if activeFarm[player.UserId] then return end
	activeFarm[player.UserId] = true
	
	while activeFarm[player.UserId] do
		local ls = getLS(player)
		if not ls then break end
		
		local af = player:FindFirstChild("AutoFarm")
		if not af or not af.Value then break end
		
		local char = getChar(player)
		local hm = char:FindFirstChild("Humanoid")
		if hm then hm.WalkSpeed = 32 end
		
		if ls.BibitPadi.Value > 0 then
			local tanah = findTanah(player)
			if tanah then
				local hrp = char.HumanoidRootPart
				hrp.CFrame = CFrame.new(tanah.Position + Vector3.new(0,2,0))
				task.wait(0.5)
				plant(player, tanah)
			end
		end
		
		task.wait(3)
		if not activeFarm[player.UserId] then break end
		
		local padi = findPadiBesar(player)
		if padi then
			local part = padi:FindFirstChild("PadiBesar")
			if part then
				local hrp = char.HumanoidRootPart
				hrp.CFrame = CFrame.new(part.Position + Vector3.new(0,2,0))
				task.wait(0.3)
				harvest(player, padi)
			end
		end
		task.wait(1)
	end
	
	if char and char:FindFirstChild("Humanoid") then
		char.Humanoid.WalkSpeed = 16
	end
	activeFarm[player.UserId] = nil
end

toggleEvent.OnServerEvent:Connect(function(player, enable)
	player.AutoFarm.Value = enable
	if enable then
		task.spawn(function() startAutoFarm(player) end)
	else
		activeFarm[player.UserId] = nil
	end
end)
