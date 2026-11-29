
--==================================================
-- AZZA x LYNX PREMIUM | AUTO DETECT V2.0
-- LocalScript for your own Roblox experience
--==================================================

local Players = game:GetService("Players")
local MarketplaceService = game:GetService("MarketplaceService")
local UserInputService = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local GAME_LIST = {
    ["Blox Fruits"] = {
        "Info Level",
        "Panduan Quest",
        "Build Karakter",
        "Statistik"
    },

    ["Grow a Garden"] = {
        "Kalkulator Panen",
        "Info Tanaman",
        "Panduan Kebun",
        "Statistik"
    },

    ["Plants vs Brainrots"] = {
        "Info Tanaman",
        "Panduan Strategi",
        "Statistik"
    },

    ["99 Nights in the Forest"] = {
        "Panduan Bertahan",
        "Checklist Item",
        "Info Survival"
    },

    ["Steal a Brainrot"] = {
        "Kalkulator Uang",
        "Info Karakter",
        "Panduan"
    },

    ["Steal an Egg"] = {
        "Info Egg",
        "Panduan",
        "Statistik"
    },

    ["Break and Steal Egg"] = {
        "Info Egg",
        "Panduan",
        "Statistik"
    },

    ["Fish It"] = {
        "Statistik Pancing",
        "Penghitung Ikan",
        "Panduan Memancing"
    }
}

local function detectGame()
    local success, info = pcall(function()
        return MarketplaceService:GetProductInfo(
            game.PlaceId
        )
    end)

    if not success or not info then
        return "Unknown Game"
    end

    local name = string.lower(info.Name)

    for gameName in pairs(GAME_LIST) do
        if string.find(
            name,
            string.lower(gameName),
            1,
            true
        ) then
            return gameName
        end
    end

    return info.Name or "Unknown Game"
end

local detectedGame = detectGame()

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "AZZA_LYNX_PREMIUM"
gui.ResetOnSpawn = false
gui.Parent = PlayerGui

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(330, 390)
main.Position = UDim2.new(0.5, -165, 0.5, -195)
main.BackgroundColor3 = Color3.fromRGB(8, 14, 29)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
main.Parent = gui

Instance.new("UICorner", main).CornerRadius =
    UDim.new(0, 12)

local outline = Instance.new("UIStroke")
outline.Color = Color3.fromRGB(0, 145, 255)
outline.Thickness = 2
outline.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -55, 0, 45)
title.Position = UDim2.fromOffset(12, 0)
title.BackgroundTransparency = 1
title.Text = "AZZA x LYNX PREMIUM"
title.TextColor3 = Color3.fromRGB(65, 175, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 17
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = main

local minimize = Instance.new("TextButton")
minimize.Size = UDim2.fromOffset(35, 30)
minimize.Position = UDim2.new(1, -43, 0, 7)
minimize.Text = "-"
minimize.TextColor3 = Color3.new(1, 1, 1)
minimize.BackgroundColor3 = Color3.fromRGB(15, 75, 130)
minimize.Parent = main

Instance.new("UICorner", minimize).CornerRadius =
    UDim.new(0, 7)

local content = Instance.new("Frame")
content.Position = UDim2.fromOffset(10, 52)
content.Size = UDim2.new(1, -20, 1, -62)
content.BackgroundTransparency = 1
content.Parent = main

local function createLabel(text, y, height)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 0, height or 38)
    label.Position = UDim2.fromOffset(0, y)
    label.BackgroundColor3 = Color3.fromRGB(17, 30, 52)
    label.TextColor3 = Color3.fromRGB(220, 235, 255)
    label.Font = Enum.Font.Gotham
    label.TextSize = 13
    label.Text = text
    label.Parent = content

    Instance.new("UICorner", label).CornerRadius =
        UDim.new(0, 7)

    return label
end

createLabel("AUTO DETECT: ACTIVE", 0)

createLabel("Game: " .. detectedGame, 45, 45)

createLabel("Place ID: " .. tostring(game.PlaceId), 95)

createLabel("Player: " .. Player.Name, 140)

local heading = Instance.new("TextLabel")
heading.Position = UDim2.fromOffset(0, 190)
heading.Size = UDim2.new(1, 0, 0, 28)
heading.BackgroundTransparency = 1
heading.Text = "GAME FEATURES"
heading.TextColor3 = Color3.fromRGB(65, 175, 255)
heading.Font = Enum.Font.GothamBold
heading.TextSize = 14
heading.TextXAlignment = Enum.TextXAlignment.Left
heading.Parent = content

local featureList = Instance.new("ScrollingFrame")
featureList.Position = UDim2.fromOffset(0, 220)
featureList.Size = UDim2.new(1, 0, 0, 105)
featureList.BackgroundTransparency = 1
featureList.BorderSizePixel = 0
featureList.ScrollBarThickness = 3
featureList.Parent = content

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 5)
layout.Parent = featureList

local features = GAME_LIST[detectedGame]

if features then
    for _, feature in ipairs(features) do
        local button = Instance.new("TextButton")
        button.Size = UDim2.new(1, -5, 0, 32)
        button.BackgroundColor3 = Color3.fromRGB(15, 65, 110)
        button.TextColor3 = Color3.new(1, 1, 1)
        button.Font = Enum.Font.Gotham
        button.TextSize = 12
        button.Text = feature
        button.Parent = featureList

        Instance.new("UICorner", button).CornerRadius =
            UDim.new(0, 6)

        button.MouseButton1Click:Connect(function()
            heading.Text = feature
            print("AZZA selected: " .. feature)
        end)
    end
else
    createLabel(
        "Game belum didukung. Auto Detect tetap aktif.",
        330,
        35
    )
end

featureList.CanvasSize = UDim2.fromOffset(
    0,
    layout.AbsoluteContentSize.Y
)

local minimized = false

minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    content.Visible = not minimized
    main.Size = minimized
        and UDim2.fromOffset(330, 45)
        or UDim2.fromOffset(330, 390)

    minimize.Text = minimized and "+" or "-"
end)

print("AZZA x LYNX PREMIUM loaded!")
print("Detected game: " .. detectedGame)
