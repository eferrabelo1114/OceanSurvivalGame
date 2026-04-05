local Signal = require(game:GetService("ReplicatedStorage").Shared.Packages.signal)

local GameEvents = {
	Events = {
		PlayerReadyToSpawn = Signal.new(),
		PlayerInitialized = Signal.new(),
	},
}

function GameEvents:Fire(EventName, Data)
	if self.Events[EventName] then
		self.Events[EventName]:Fire(Data)
		return
	end

	warn("Event " .. EventName .. " does not exist")
end

function GameEvents:Connect(EventName, Callback)
	if self.Events[EventName] then
		return self.Events[EventName]:Connect(Callback)
	else
		warn("Event " .. EventName .. " does not exist.")
		return nil
	end
end

return GameEvents
