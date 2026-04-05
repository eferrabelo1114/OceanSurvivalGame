-- SETTINGS
game.Players.CharacterAutoLoads = false
_G.SkoobZoneServerReady = false

-- REQUIRE DEPENDENCIES
require(game:GetService("ReplicatedStorage").Shared.Modules.Net)
require(game:GetService("ReplicatedStorage").Shared.Modules.GameEvents)

local Services = script.Services

local SkoobZoneServer = {
	Services = {},
}

local function Start()
	for _, Module in ipairs(Services:GetChildren()) do
		local Service = require(Module)
		SkoobZoneServer.Services[Module.Name] = Service
	end

	-- INITIALIZATION: Call the Init function of each service if it exists
	for _, Service in pairs(SkoobZoneServer.Services) do
		if Service.Init then
			Service:Init()
		end
	end

	-- STARTUP: Call the OnStart function of each service if it exists
	for _, Service in pairs(SkoobZoneServer.Services) do
		if Service.OnStart then
			Service:OnStart()
		end
	end
end

Start()
_G.SkoobZoneServerReady = true
