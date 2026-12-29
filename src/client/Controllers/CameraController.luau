--!strict
local Players = game:GetService("Players")

local CameraController = {
	Name = "CameraController",
}

function CameraController:Start()
	Players.LocalPlayer.CameraMode = Enum.CameraMode.LockFirstPerson
end

return CameraController
