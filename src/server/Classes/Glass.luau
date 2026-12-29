--!strict
local CollectionService = game:GetService("CollectionService")
local Workspace = game:GetService("Workspace")
local RuntimeFolder = Workspace:FindFirstChild("Runtime")

local Glass = {}
Glass.__index = Glass

function Glass.new(cf: CFrame)
	local part = Instance.new("Part")
	local highlight = Instance.new("Highlight")
	highlight.Parent = part
	highlight.Enabled = false

	part.CFrame = cf
	part.Color = Color3.fromRGB(220, 240, 240)
	part.Material = Enum.Material.Glass
	part.Name = "Glass"
	part.Parent = RuntimeFolder
	part.Reflectance = 0.05
	part.Transparency = 0.7
	part.Size = Vector3.new(10, 10, 1)

	CollectionService:AddTag(part, "Glass")

	local self = setmetatable({ part = part }, Glass)

	part.Touched:Connect(function(hit)
		if hit.AssemblyLinearVelocity.Magnitude > 40 then
			self:Shatter()
		end
	end)

	return self
end

function Glass:Shatter()
	local pane = self.part
	if not pane.Parent then
		return
	end

	local w, h = pane.Size.X / 4, pane.Size.Y / 4
	for _ = 0, 9 do
		local shard = pane:Clone()
		shard.Parent = RuntimeFolder
		shard.Size = Vector3.new(w, h, pane.Size.Z)
	end
	pane:Destroy()
end

export type Glass = typeof(Glass.new(CFrame.identity))

return Glass
