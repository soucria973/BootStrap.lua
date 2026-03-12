-- Bootstrap.lua
local Players = game:GetService("Players")

local player = Players.LocalPlayer
local clientFolder = script.Parent
local controllersFolder = clientFolder:WaitForChild("Controllers")

local controllers = {}

local function loadControllers()
	for _, module in ipairs(controllersFolder:GetChildren()) do
		if module:IsA("ModuleScript") then
			local controller = require(module)
			if controller.Init then
				controller:Init()
			end
			table.insert(controllers, controller)
		end
	end
end

loadControllers()

print("Client Bootstrap Loaded")
