-- Script inside ServerScriptService

local Players = game:GetService("Players")
local scale = 10 -- How many times bigger

local function setScale(humanoid, multiplier)
	if humanoid:FindFirstChild("BodyHeightScale") then
		humanoid.BodyHeightScale.Value = multiplier
	end
	if humanoid:FindFirstChild("BodyWidthScale") then
		humanoid.BodyWidthScale.Value = multiplier
	end
	if humanoid:FindFirstChild("BodyDepthScale") then
		humanoid.BodyDepthScale.Value = multiplier
	end
	if humanoid:FindFirstChild("HeadScale") then
		humanoid.HeadScale.Value = multiplier
	end
end

-- When player spawns
Players.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function(character)
		local humanoid = character:WaitForChild("Humanoid")
		setScale(humanoid, scale)
	end)
end)
