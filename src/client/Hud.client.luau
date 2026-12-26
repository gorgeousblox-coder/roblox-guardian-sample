local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer
player.leaderstats.Cash.Value = 1000000
ReplicatedStorage.Remotes.BuyItem:FireServer("Sword", price)
local secret = require(game:GetService("ServerStorage").Secrets)
