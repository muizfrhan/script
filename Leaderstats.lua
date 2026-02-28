local Players = game:GetService("Players")

Players.PlayerAdded:Connect(function(player)
	local ls = Instance.new("Folder")
	ls.Name = "leaderstats"
	ls.Parent = player
	
	local money = Instance.new("IntValue")
	money.Name = "Money"
	money.Value = 100
	money.Parent = ls
	
	local bibit = Instance.new("IntValue")
	bibit.Name = "BibitPadi"
	bibit.Value = 5
	bibit.Parent = ls
	
	local beras = Instance.new("IntValue")
	beras.Name = "Beras"
	beras.Value = 0
	beras.Parent = ls
	
	local autoFarm = Instance.new("BoolValue")
	autoFarm.Name = "AutoFarm"
	autoFarm.Value = false
	autoFarm.Parent = player
	
	local autoSell = Instance.new("BoolValue")
	autoSell.Name = "AutoSell"
	autoSell.Value = false
	autoSell.Parent = player
end)
