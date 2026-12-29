--!strict
local ServerScriptService = game:GetService("ServerScriptService")
local Server = ServerScriptService:FindFirstChild("Server")
local Classes = Server:FindFirstChild("Classes")
local Glass = require(Classes:FindFirstChild("Glass"))

local TestService = {
	Name = "TestService",
}

function TestService:Start()
	local glass = Glass.new(CFrame.new(0, 3, 0))
	local drag = Instance.new("DragDetector")
	drag.Parent = glass.part
end

return TestService
