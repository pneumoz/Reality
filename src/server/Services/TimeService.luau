--!strict
local Lighting = game:GetService("Lighting")

local HOURS_PER_SECOND = 0.1

local TimeService = {
	Name = "TimeService",
}

function TimeService:Start()
	task.spawn(function()
		while true do
			local elapsed = task.wait(1)
			Lighting.ClockTime = (Lighting.ClockTime + HOURS_PER_SECOND * elapsed) % 24
		end
	end)
end

return TimeService
