local RS = game:GetService("ReplicatedStorage")

local events = {"ToggleAutoFarm", "ToggleAutoSell", "TeleportEvent"}
for _, name in events do
	if not RS:FindFirstChild(name) then
		local e = Instance.new("RemoteEvent")
		e.Name = name
		e.Parent = RS
	end
end
