local Promise = require(game:GetService("ReplicatedStorage").Shared.Packages.promise)
local GameEvents = require(game:GetService("ReplicatedStorage").Shared.Modules.GameEvents)

local CharacterService = {}

function CharacterService:Init()
	GameEvents:Connect("PlayerReadyToSpawn", function(Player: Player)
		Promise.new(function(Resolve)
			Player:LoadCharacterAsync()
			Resolve()
		end)
			:andThen(function()
				local Char = Player.Character

				Char.Humanoid.Died:Connect(function()
					task.wait(5) -- Wait for 5 seconds before respawning
					GameEvents:Fire("PlayerReadyToSpawn", Player) -- Fire the event again to respawn the player
				end)
			end)
			:catch(function(Err)
				warn("Failed to load character for player : " .. Player.Name)
				warn(Err)
				warn("Retrying...")
				task.wait(1)
				GameEvents:Fire("PlayerReadyToSpawn", Player)
			end)
	end)
end

return CharacterService
