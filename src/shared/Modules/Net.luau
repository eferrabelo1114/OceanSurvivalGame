local ByteNet = require(game:GetService("ReplicatedStorage").Shared.Packages.bytenet)

return ByteNet.defineNamespace("SkoobNet", function()
	return {
		ClientReady = ByteNet.definePacket({
			reliabilityType = "reliable",
			value = ByteNet.bool,
		}),
	}
end)
