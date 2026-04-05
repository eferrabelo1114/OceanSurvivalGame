-- LOAD DEPENDENCIES
local Net = require(game:GetService("ReplicatedStorage").Shared.Modules.Net)
require(game:GetService("ReplicatedStorage").Shared.Modules.GameEvents)

local Controllers = script.Controllers

local SkoobZoneClient = {
	Controllers = {},
}

local function Start()
	for _, Module in ipairs(Controllers:GetChildren()) do
		local Controller = require(Module)
		SkoobZoneClient.Controllers[Module.Name] = Controller
	end

	-- INITIALIZATION: Call the Init function of each service if it exists
	for _, Controller in pairs(SkoobZoneClient.Controllers) do
		if Controller.Init then
			Controller:Init()
		end
	end

	-- STARTUP: Call the OnStart function of each service if it exists
	for _, Controller in pairs(SkoobZoneClient.Controllers) do
		if Controller.OnStart then
			Controller:OnStart()
		end
	end
end

Start()
Net.ClientReady.send(true)
