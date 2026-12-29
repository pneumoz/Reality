--!strict
local CollectionService = game:GetService("CollectionService")
local RunService = game:GetService("RunService")

local HEAD_ON = 0.04
local MAX = 0.6

local GlassController = {
	Name = "GlassController",
}

function GlassController:Start()
	RunService.RenderStepped:Connect(function()
		local eye = workspace.CurrentCamera.CFrame.Position

		for _, pane in CollectionService:GetTagged("Glass") do
			if pane:IsA("BasePart") then
				local toEye = (eye - pane.Position).Unit
				local facing = math.abs(toEye:Dot(pane.CFrame.LookVector))
				local fresnel = HEAD_ON + (1 - HEAD_ON) * (1 - facing) ^ 5
				pane.Reflectance = math.min(fresnel, MAX)
			end
		end
	end)
end

return GlassController
