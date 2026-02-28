local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local toggleEvent = ReplicatedStorage:WaitForChild("ToggleAutoSell")
local activeSell = {}

local function getLS(player)
	return player:FindFirstChild("leaderstats")
end

local function findTempatJual()
	for _, p in workspace:GetDescendants() do
		if p:IsA("Part") and p.Name == "TempatJual" then return p end
	end
	return nil
end

local function sell(player)
	local ls = getLS(player)
	if not ls then return 0 end
	
	local beras = ls.Beras
	if beras.Value <= 0 then return 0 end
	
	local jumlah = beras.Value
	local hasil = jumlah * 10
	
	ls.Money.Value = ls.Money.Value + hasil
	beras.Value = 0
	
	return hasil
end

local function startAutoSell(player)
	if activeSell[player.UserId] then return end
	activeSell[player.UserId] = true
	
	while activeSell[player.UserId] do
		local ls = getLS(player)
		if not ls then break end
		
		local as = player:FindFirstChild("AutoSell")
		if not as or not as.Value then break end
		
		if ls.Beras.Value >= 10 then
			local tj = findTempatJual()
			if tj then
				local char = player.Character or player.CharacterAdded:Wait()
				char.HumanoidRootPart.CFrame = CFrame.new(tj.Position + Vector3.new(0,2,0))
				task.wait(0.5)
				sell(player)
			end
		end
		
		task.wait(2)
	end
	activeSell[player.UserId] = nil
end

toggleEvent.OnServerEvent:Connect(function(player, enable)
	player.AutoSell.Value = enable
	if enable then
		task.spawn(function() startAutoSell(player) end)
	else
		activeSell[player.UserId] = nil
	end
end)
