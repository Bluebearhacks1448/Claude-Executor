-- Example Luau script for your own Roblox Studio place.
local Players = game:GetService("Players")

print("Claude Executor example script loaded.")

local function onPlayerAdded(player)
    print(("Welcome, %s"):format(player.Name))
end

Players.PlayerAdded:Connect(onPlayerAdded)
