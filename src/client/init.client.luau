local ControllersFolder = script:FindFirstChild("Controllers")

local controllers = {}
local dynamicRequire = require

for _, module in ControllersFolder:GetChildren() do
	if module:IsA("ModuleScript") then
		table.insert(controllers, dynamicRequire(module))
	end
end

for _, controller in controllers do
	if controller.Init then
		controller:Init()
		print(controller.Name .. " sucessfully initialized!")
	end
end

for _, controller in controllers do
	if controller.Start then
		controller:Start()
		print(controller.Name .. " sucessfully initialized!")
	end
end
