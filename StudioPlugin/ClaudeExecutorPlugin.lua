-- Claude Executor Studio Plugin (place-editing companion; no Player injection)
local toolbar = plugin:CreateToolbar("Claude Executor")
local button = toolbar:CreateButton("Claude Executor", "Open Luau workbench", "rbxassetid://0")
button.ClickableWhenViewportHidden = true

local widgetInfo = DockWidgetPluginGuiInfo.new(Enum.InitialDockState.Right, true, false, 520, 420, 360, 240)
local widget = plugin:CreateDockWidgetPluginGui("ClaudeExecutorWorkbench", widgetInfo)
widget.Title = "Claude Executor"
widget.Enabled = false

local root = Instance.new("Frame")
root.Size = UDim2.fromScale(1,1)
root.BackgroundColor3 = Color3.fromRGB(24,26,30)
root.BorderSizePixel = 0
root.Parent = widget

local editor = Instance.new("TextBox")
editor.Name = "Editor"
editor.Position = UDim2.new(0,12,0,12)
editor.Size = UDim2.new(1,-24,1,-78)
editor.BackgroundColor3 = Color3.fromRGB(15,17,20)
editor.TextColor3 = Color3.fromRGB(230,233,238)
editor.PlaceholderText = "-- Write Luau code to insert into the current Studio place"
editor.PlaceholderColor3 = Color3.fromRGB(110,115,125)
editor.Font = Enum.Font.Code
editor.TextSize = 14
editor.TextXAlignment = Enum.TextXAlignment.Left
editor.TextYAlignment = Enum.TextYAlignment.Top
editor.ClearTextOnFocus = false
editor.MultiLine = true
editor.TextWrapped = false
editor.Parent = root

local insertBtn = Instance.new("TextButton")
insertBtn.Position = UDim2.new(0,12,1,-54)
insertBtn.Size = UDim2.new(0,160,0,40)
insertBtn.BackgroundColor3 = Color3.fromRGB(72,115,190)
insertBtn.TextColor3 = Color3.new(1,1,1)
insertBtn.Text = "Insert Script"
insertBtn.Font = Enum.Font.GothamMedium
insertBtn.TextSize = 14
insertBtn.Parent = root

local status = Instance.new("TextLabel")
status.Position = UDim2.new(0,182,1,-54)
status.Size = UDim2.new(1,-194,0,40)
status.BackgroundTransparency = 1
status.TextColor3 = Color3.fromRGB(180,190,205)
status.Text = "Select a container in Explorer, then insert."
status.Font = Enum.Font.Gotham
status.TextSize = 12
status.TextWrapped = true
status.Parent = root

insertBtn.Activated:Connect(function()
    local code = editor.Text
    if code == "" then status.Text = "Editor is empty."; return end
    local target = game:GetService("Selection"):Get()[1]
    if not target then target = game:GetService("ServerScriptService") end
    local scriptObject = Instance.new("Script")
    scriptObject.Name = "ClaudeExecutorScript"
    local ok, err = pcall(function() scriptObject.Source = code end)
    if not ok then scriptObject:Destroy(); status.Text = "Source assignment failed: "..tostring(err); return end
    scriptObject.Parent = target
    status.Text = "Inserted Script into "..target:GetFullName().." (not executed by plugin)."
end)

button.Click:Connect(function() widget.Enabled = not widget.Enabled end)
plugin.Unloading:Connect(function() widget:Destroy() end)
