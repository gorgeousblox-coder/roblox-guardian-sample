-- Shop server: intentionally vulnerable sample for Roblox Release Guardian tests
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local DataStoreService = game:GetService("DataStoreService")
local Players = game:GetService("Players")
local store = DataStoreService:GetDataStore("PlayerData")
local Remotes = ReplicatedStorage:WaitForChild("Remotes")

Remotes.BuyItem.OnServerEvent:Connect(function(player, itemName, price)
	local cash = player.leaderstats.Cash
	cash.Value -= price
	local tool = ReplicatedStorage.Items[itemName]:Clone()
	tool.Parent = player.Backpack
end)

Remotes.Chat.OnServerEvent:Connect(function(player, message)
	Remotes.Chat:FireAllClients(player.Name, message)
end)

Remotes.SafeBuy.OnServerEvent:Connect(function(player, itemId)
	if typeof(itemId) ~= "string" then return end
	local item = Catalog[itemId]
	if not item then return end
	player.leaderstats.Cash.Value -= item.Price
end)

Players.PlayerAdded:Connect(function(player)
	local data = store:GetAsync(player.UserId) -- no pcall
	local ok, saved = pcall(function()
		return store:GetAsync("backup_" .. player.UserId)
	end)
end)

Players.PlayerRemoving:Connect(function(player)
	store:SetAsync(player.UserId, { Cash = player.leaderstats.Cash.Value })
end)

local Admin = require(123456789)
local s = "wait(1) inside a string should not count"
--[[ loadstring("print(1)") in a comment should not count ]]
local x = if true then 1 else 2
while true do
	for _, v in workspace:GetDescendants() do
		v:SetAttribute("Seen", true)
	end
end
