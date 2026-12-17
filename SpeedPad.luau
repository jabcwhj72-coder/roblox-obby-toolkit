--!strict
local part = script.Parent :: BasePart

local BOOST_SPEED = 36
local DEFAULT_SPEED = 16
local BOOST_DURATION = 5
local COOLDOWN = 1

local activePlayers: { [Player]: boolean } = {}

local function applySpeedBoost(player: Player)
	if activePlayers[player] then
		return
	end

	local character = player.Character
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	if not humanoid or humanoid.Health <= 0 then
		return
	end

	activePlayers[player] = true
	humanoid.WalkSpeed = BOOST_SPEED

	task.delay(BOOST_DURATION, function()
		if humanoid.Parent then
			humanoid.WalkSpeed = DEFAULT_SPEED
		end
		task.wait(COOLDOWN)
		activePlayers[player] = nil
	end)
end

part.Touched:Connect(function(hit: BasePart)
	local character = hit.Parent
	local player = character and game:GetService("Players"):GetPlayerFromCharacter(character)
	if player then
		applySpeedBoost(player)
	end
end)
