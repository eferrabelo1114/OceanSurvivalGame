local Promise = require(game:GetService("ReplicatedStorage").Shared.Packages.promise)
local GameEvents = require(game:GetService("ReplicatedStorage").Shared.Modules.GameEvents)
local Net = require(game:GetService("ReplicatedStorage").Shared.Modules.Net)

local PlayerService = {}

function PlayerService:Init()
	Net.ClientReady.listen(function(IsReady, Player: Player)
		-- Dont start doing anything until the server is fully ready to handle requests
		while not _G.SkoobZoneServerReady do
			task.wait()
		end

		GameEvents:Fire("PlayerInitialized", Player)
		GameEvents:Fire("PlayerReadyToSpawn", Player)
	end)
end

return PlayerService
