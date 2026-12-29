--!strict
local ServiceFolder = script:FindFirstChild("Services")

local services = {}
local dynamicRequire = require

for _, module in ServiceFolder:GetChildren() do
	if module:IsA("ModuleScript") then
		table.insert(services, dynamicRequire(module))
	end
end

for _, service in services do
	if service.Init then
		service:Init()
		print(service.Name .. " sucessfully initialized!")
	end
end

for _, service in services do
	if service.Start then
		service:Start()
		print(service.Name .. " sucessfully started!")
	end
end
