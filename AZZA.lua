-- AZZA x LYNX PREMIUM
-- Safe UI starter for your own Roblox experience
-- Place this as a LocalScript in StarterPlayerScripts

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local gui = Instance.new("ScreenGui")
gui.Name = "AZZA_LYNX_PREMIUM"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 320, 0, 300)
main.Position = UDim2.new(0.5, -160, 0.5, -150)
main.BackgroundColor3 = Color3.fromRGB(10, 15, 30)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = main

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(0, 140, 255)
stroke.Thickness = 2
stroke.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -50, 0, 45)
title.Position = UDim2.new(0, 12, 0, 0)
title.BackgroundTransparency = 1
title.Text = "AZZA × LYNX PREMIUM"
title.TextColor3 = Color3.fromRGB(80, 180, 255)
title.TextSize = 18
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = main

local minimize = Instance.new("TextButton")
minimize.Size = UDim2.new(0, 35, 0, 30)
minimize.Position = UDim2.new(1, -43, 0, 7)
minimize.Text = "-"
minimize.TextSize = 22
minimize.TextColor3 = Color3.new(1, 1, 1)
minimize.BackgroundColor3 = Color3.fromRGB(20, 70, 120)
minimize.Parent = main

local minCorner = Instance.new("UICorner")
minCorner.CornerRadius = UDim.new(0, 8)
minCorner.Parent = minimize

local content = Instance.new("Frame")
content.Size = UDim2.new(1, -20, 1, -60)
content.Position = UDim2.new(0, 10, 0, 50)
content.BackgroundTransparency = 1
content.Parent = main

local function makeLabel(text, y)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 0, 35)
    label.Position = UDim2.new(0, 0, 0, y)
    label.BackgroundColor3 = Color3.fromRGB(18, 30, 52)
    label.TextColor3 = Color3.fromRGB(220, 235, 255)
    label.Text = text
    label.TextSize = 14
    label.Font = Enum.Font.Gotham
    label.Parent = content

    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 7)
    c.Parent = label

    return label
end

local gameLabel = makeLabel(
    "Game ID: " .. tostring(game.PlaceId),
    5
)

makeLabel("Status: AZZA UI Loaded", 48)
makeLabel("Auto Detect: Active", 91)
makeLabel("Version: 1.0 PREMIUM", 134)

local info = Instance.new("TextLabel")
info.Size = UDim2.new(1, 0, 0, 45)
info.Position = UDim2.new(0, 0, 0, 180)
info.BackgroundTransparency = 1
info.Text = "AZZA × LYNX\nWelcome, " .. player.Name
info.TextColor3 = Color3.fromRGB(80, 180, 255)
info.TextSize = 14
info.Font = Enum.Font.GothamBold
info.Parent = content

local minimized = false

minimize.MouseButton1Click:Connect(function()
    minimized = not minimized

    if minimized then
        content.Visible = false
        main:TweenSize(
            UDim2.new(0, 320, 0, 45),
            Enum.EasingDirection.Out,
            Enum.EasingStyle.Quad,
            0.2,
            true
        )
        minimize.Text = "+"
    else
        main:TweenSize(
            UDim2.new(0, 320, 0, 300),
            Enum.EasingDirection.Out,
            Enum.EasingStyle.Quad,
            0.2,
            true
        )
        content.Visible = true
        minimize.Text = "-"
    end
end)

print("AZZA x LYNX PREMIUM loaded!")
