--[[
    MoonVex - Loader
    by Wozzy @wozzylaco (MoonVex Edition)
]]
local KeySystem = {}
KeySystem.__index = KeySystem

local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local MarketplaceService = game:GetService("MarketplaceService")
local UserInputService = game:GetService("UserInputService")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local Player = Players.LocalPlayer

local isVerifying = false

-- THEME VARIABLES
local SelectedThemeColor = Color3.fromRGB(170, 90, 255)
local SelectedThemeName = "Moonlight Purple"
local IsRainbow = false
local IsChristmas = false

local MinimizedImageId = "rbxassetid://87864407653342"

-- SUPPORTED GAMES LIST
local SupportedGamesList = {
    {Name = "Muscle Legends", PlaceId = 3623096087, URL = "https://github.com/bababapro/Denemee/raw/refs/heads/main/obfuscated_Virex%20ml%203.min.lua.txt"},
    {Name = "Sell A Lemons", PlaceId = 0, URL = "https://github.com/WozzyLaco/Kryvex-Public/raw/refs/heads/main/obfuscated_Rayfield_Sell_a_Lemon.lua_2.txt"},
    {Name = "+1 Speed Monkey Escape", PlaceId = 0, URL = "https://github.com/WozzyLaco/Kryvex-Public/raw/refs/heads/main/obfuscated_1.txt"},
    {Name = "Survive A Million Monkeys", PlaceId = 0, URL = "https://github.com/WozzyLaco/Kryvex-Public/raw/refs/heads/main/obfuscated_Monkey.txt"},
    {Name = "Evade", PlaceId = 9872472334, URL = "https://github.com/WozzyLaco/Kryvex-Public/raw/refs/heads/main/obfuscated_evade.txt"},
    {Name = "Lumber Tycoon 2", PlaceId = 13822889, URL = "https://github.com/WozzyLaco/Kryvex-Public/raw/refs/heads/main/obfuscated_limber_tycon_2.txt"},
    {Name = "Legends Of Speed", PlaceId = 3101667897, URL = "https://github.com/WozzyLaco/Kryvex-Public/raw/refs/heads/main/obfuscated_Kryvex_Hub_WindUI_Optimized.lua.txt"},
    {Name = "Ninja Legends", PlaceId = 3956818381, URL = "https://github.com/WozzyLaco/Kryvex-Public/raw/refs/heads/main/obfuscated_Kryvex_Hub_NinjaLegends_WindUI.lua.txt"},
    {Name = "Anime Dice", PlaceId = 0, URL = "https://github.com/WozzyLaco/Kryvex-Public/raw/refs/heads/main/obfuscated_Anime_dice.txt"},
    {Name = "+1 Clone Evolution", PlaceId = 120297898552393, URL = "https://github.com/WozzyLaco/Virex/raw/refs/heads/main/1_Clone_Evulation_2.goofyscator.lua.txt"},
    {Name = "+1 Tongue Escape", PlaceId = 122245938604556, URL = "https://github.com/WozzyLaco/Virex/raw/refs/heads/main/1_Tongue_Espace_2.goofyscator.lua.txt"},
    {Name = "+1 Loot Evo", PlaceId = 96033388567901, URL = "https://github.com/WozzyLaco/Virex/raw/refs/heads/main/1_loot_Evo_6.goofyscator.lua.txt"},
    {Name = "Anti AFK", PlaceId = 0, URL = "https://github.com/WozzyLaco/Virex/raw/refs/heads/main/Anti_Afk_6.goofyscator.lua.txt"},
    {Name = "Avatar Catalog", PlaceId = 0, URL = "https://github.com/WozzyLaco/Kryvex-hub/raw/refs/heads/main/Avatar_catolog_4.goofyscator.lua.txt"},
    {Name = "Death Note", PlaceId = 0, URL = "https://github.com/WozzyLaco/Virex/raw/refs/heads/main/Death_note_5.goofyscator.lua.txt"},
    {Name = "Escape Maze For Brainrots", PlaceId = 136255418982514, URL = "https://github.com/WozzyLaco/Virex/raw/refs/heads/main/Espace_Maze_For_Brainrots_6.goofyscator.lua.txt"},
    {Name = "Illegal Soccer", PlaceId = 126987974021910, URL = "https://github.com/WozzyLaco/Virex/raw/refs/heads/main/Illegal_soccer_5.goofyscator.lua.txt"},
    {Name = "Jailbird", PlaceId = 14772802900, URL = "https://github.com/WozzyLaco/Virex/raw/refs/heads/main/Jailbird_4.goofyscator.lua.txt"},
    {Name = "Lucky Block", PlaceId = 0, URL = "https://github.com/WozzyLaco/Virex/raw/refs/heads/main/Lucky_block_4.ironbrew1.lua.txt"},
    {Name = "Kick a Lucky Block", PlaceId = 89469502395769, URL = "https://github.com/WozzyLaco/Virex/raw/refs/heads/main/Kick_a_luck_block.goofyscator.lua.txt"},
    {Name = "Murderers VS Sheriffs Duels", PlaceId = 12355337193, URL = "https://github.com/WozzyLaco/Virex/raw/refs/heads/main/Murderers_VS_Sheriffs_Duels_5.goofyscator.lua.txt"},
    {Name = "RIVALS", PlaceId = 17625359962, URL = "https://github.com/WozzyLaco/Virex/raw/refs/heads/main/RIVALS_5.goofyscator.lua.txt"},
    {Name = "Auto Grinder", PlaceId = 0, URL = "https://github.com/WozzyLaco/Kryvex-hub/raw/refs/heads/main/Simulator__Auto_Grinder_4.goofyscator.lua.txt"},
    {Name = "Steal a Sanrio", PlaceId = 0, URL = "https://github.com/WozzyLaco/Kryvex-hub/raw/refs/heads/main/Steal_a_sanrio_4.goofyscator.lua.txt"},
    {Name = "Street Life Remastered", PlaceId = 0, URL = "https://github.com/WozzyLaco/Virex/raw/refs/heads/main/Street_Life_Remastered_5.goofyscator.lua.txt"},
    {Name = "Strongman Simulator", PlaceId = 6766156863, URL = "https://github.com/WozzyLaco/Virex/raw/refs/heads/main/Strongman_simulator_2.goofyscator.lua.txt"},
    {Name = "TFFA", PlaceId = 0, URL = "https://github.com/WozzyLaco/Virex/raw/refs/heads/main/Tffa_4.goofyscator.lua.txt"},
    {Name = "Tower of Hell", PlaceId = 1962086868, URL = "https://github.com/WozzyLaco/Virex/raw/refs/heads/main/Tower_of_hell_2.goofyscator.lua.txt"},
    {Name = "Universal Combat", PlaceId = 0, URL = "https://github.com/WozzyLaco/Virex/raw/refs/heads/main/Universal_Combat_5.goofyscator.lua.txt"}
}

local function GetExecutorName()
    if identifyexecutor then
        local ok, name = pcall(identifyexecutor)
        if ok and name and tostring(name) ~= "" then return tostring(name) end
    end
    if getexecutorname then
        local ok, name = pcall(getexecutorname)
        if ok and name and tostring(name) ~= "" then return tostring(name) end
    end
    if RunService:IsStudio() then return "Roblox Studio" end
    return "Unknown"
end

local function GetPlatformName()
    if UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then
        return "Mobile"
    elseif UserInputService.GamepadEnabled and not UserInputService.KeyboardEnabled then
        return "Console"
    end
    return "PC / Windows"
end

local function ValidateKey(inputKey, validKeys)
    for _, validKey in pairs(validKeys) do
        if inputKey == validKey then return true end
    end
    return false
end

local KEY_SESSION_FILE = "MoonVexKeySession.txt"
local KeyExpiryTimestamp = 0
local SESSION_DURATION = 45 * 60

local function LoadKeySession()
    if isfile and readfile then
        local ok, expiry = pcall(function()
            if isfile(KEY_SESSION_FILE) then return tonumber(readfile(KEY_SESSION_FILE)) end
        end)
        if ok and expiry and expiry > os.time() then
            KeyExpiryTimestamp = expiry
        elseif delfile then
            pcall(delfile, KEY_SESSION_FILE)
        end
    end
end

local function SaveKeySession()
    KeyExpiryTimestamp = os.time() + SESSION_DURATION
    if writefile then pcall(writefile, KEY_SESSION_FILE, tostring(KeyExpiryTimestamp)) end
end

local function GetKeyTimeRemaining()
    return math.max(0, KeyExpiryTimestamp - os.time())
end

local function FormatKeyTimeRemaining()
    local r = GetKeyTimeRemaining()
    return string.format("%02d:%02d", math.floor(r / 60), r % 60)
end

LoadKeySession()

local function Create(className, properties, parent)
    local inst = Instance.new(className)
    for k, v in pairs(properties) do inst[k] = v end
    if parent then inst.Parent = parent end
    return inst
end

local function GetGameIconUrl(placeId)
    if not placeId or tonumber(placeId) == 0 then return "" end
    return "rbxthumb://type=GameIcon&id=" .. tostring(placeId) .. "&w=150&h=150"
end

local function GetChristmasCountdownText()
    local now = os.time()
    local d = os.date("*t", now)
    local year = d.year
    if d.month == 12 and d.day > 25 then year = year + 1 end
    local xmas = os.time({year = year, month = 12, day = 25, hour = 0, min = 0, sec = 0})
    local diff = xmas - now
    if diff <= 0 then return "🎄 Merry Christmas! (0d 0h 0m)" end
    local days = math.floor(diff / 86400)
    local hours = math.floor((diff % 86400) / 3600)
    local mins = math.floor((diff % 3600) / 60)
    local secs = diff % 60
    return string.format("🎄 Christmas: %dd %02dh %02dm %02ds", days, hours, mins, secs)
end

local function GetGuiParent()
    return RunService:IsStudio() and Player.PlayerGui
        or (gethui and gethui() or game:GetService("CoreGui"))
end

-- =======================================================
-- SOFT NOTIFICATION
-- =======================================================
local function ShowNotification(text)
    local parentGui = GetGuiParent()
    local NotifyGui = parentGui:FindFirstChild("MoonVexNotifyGui")
    if not NotifyGui then
        NotifyGui = Create("ScreenGui", {Name = "MoonVexNotifyGui", ZIndexBehavior = Enum.ZIndexBehavior.Sibling}, parentGui)
    end

    local NotifyFrame = Create("Frame", {
        Size = UDim2.new(0, 300, 0, 44),
        Position = UDim2.new(0.5, -150, 0.82, 40),
        BackgroundColor3 = Color3.fromRGB(20, 20, 25),
        BorderSizePixel = 0, ZIndex = 120
    }, NotifyGui)
    Create("UICorner", {CornerRadius = UDim.new(0, 8)}, NotifyFrame)
    Create("UIStroke", {Color = SelectedThemeColor, Thickness = 1.5}, NotifyFrame)

    Create("TextLabel", {
        Text = "✓", Size = UDim2.new(0, 24, 0, 24), Position = UDim2.new(0, 10, 0.5, -12),
        BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 14,
        TextColor3 = SelectedThemeColor, ZIndex = 121
    }, NotifyFrame)
    Create("TextLabel", {
        Text = text, Size = UDim2.new(1, -45, 1, 0), Position = UDim2.new(0, 38, 0, 0),
        BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 12,
        TextColor3 = Color3.fromRGB(255, 255, 255), TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 121
    }, NotifyFrame)

    TweenService:Create(NotifyFrame, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Position = UDim2.new(0.5, -150, 0.85, 0)
    }):Play()

    task.delay(2.2, function()
        TweenService:Create(NotifyFrame, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Position = UDim2.new(0.5, -150, 0.82, 40), BackgroundTransparency = 1
        }):Play()
        task.delay(0.4, function()
            if NotifyFrame.Parent then NotifyFrame:Destroy() end
        end)
    end)
end

-- =======================================================
-- CHRISTMAS EFFECTS
-- =======================================================
local function CreateChristmasLightsBorder(parent, zIndexBase)
    local LightsHolder = Create("Frame", {
        Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1,
        ZIndex = zIndexBase or 35, ClipsDescendants = false
    }, parent)

    local wireColor = Color3.fromRGB(22, 85, 42)
    Create("Frame", {Size = UDim2.new(1, -16, 0, 2), Position = UDim2.new(0, 8, 0, 4), BackgroundColor3 = wireColor, BorderSizePixel = 0, ZIndex = zIndexBase}, LightsHolder)
    Create("Frame", {Size = UDim2.new(1, -16, 0, 2), Position = UDim2.new(0, 8, 1, -6), BackgroundColor3 = wireColor, BorderSizePixel = 0, ZIndex = zIndexBase}, LightsHolder)
    Create("Frame", {Size = UDim2.new(0, 2, 1, -16), Position = UDim2.new(0, 4, 0, 8), BackgroundColor3 = wireColor, BorderSizePixel = 0, ZIndex = zIndexBase}, LightsHolder)
    Create("Frame", {Size = UDim2.new(0, 2, 1, -16), Position = UDim2.new(1, -6, 0, 8), BackgroundColor3 = wireColor, BorderSizePixel = 0, ZIndex = zIndexBase}, LightsHolder)

    local bulbColors = {
        Color3.fromRGB(255, 50, 60), Color3.fromRGB(45, 225, 115),
        Color3.fromRGB(255, 210, 50), Color3.fromRGB(55, 165, 255),
        Color3.fromRGB(215, 75, 255)
    }
    local bulbs = {}
    local function addBulb(pos, idx)
        local c = bulbColors[(idx % #bulbColors) + 1]
        local glow = Create("Frame", {
            Size = UDim2.new(0, 16, 0, 16), AnchorPoint = Vector2.new(0.5, 0.5), Position = pos,
            BackgroundColor3 = c, BackgroundTransparency = 0.65, BorderSizePixel = 0, ZIndex = zIndexBase + 1
        }, LightsHolder)
        Create("UICorner", {CornerRadius = UDim.new(1, 0)}, glow)
        local bulb = Create("Frame", {
            Size = UDim2.new(0, 8, 0, 8), AnchorPoint = Vector2.new(0.5, 0.5), Position = pos,
            BackgroundColor3 = c, BorderSizePixel = 0, ZIndex = zIndexBase + 2
        }, LightsHolder)
        Create("UICorner", {CornerRadius = UDim.new(1, 0)}, bulb)
        table.insert(bulbs, {bulb = bulb, glow = glow, index = idx})
    end

    local counter = 0
    for i = 0, 22 do
        local xs = 0.02 + (i / 22) * 0.96
        counter += 1; addBulb(UDim2.new(xs, 0, 0, 5), counter)
        counter += 1; addBulb(UDim2.new(xs, 0, 1, -5), counter)
    end
    for j = 1, 12 do
        local ys = 0.04 + (j / 13) * 0.92
        counter += 1; addBulb(UDim2.new(0, 5, ys, 0), counter)
        counter += 1; addBulb(UDim2.new(1, -5, ys, 0), counter)
    end

    task.spawn(function()
        local phase = 0
        while LightsHolder.Parent do
            phase = (phase + 1) % #bulbColors
            for _, item in ipairs(bulbs) do
                if item.bulb.Parent then
                    local c = bulbColors[((item.index + phase) % #bulbColors) + 1]
                    local bright = ((item.index + phase) % 2 == 0)
                    item.bulb.BackgroundColor3 = c
                    item.glow.BackgroundColor3 = c
                    item.glow.BackgroundTransparency = bright and 0.45 or 0.85
                    item.bulb.BackgroundTransparency = bright and 0 or 0.35
                end
            end
            task.wait(0.45)
        end
    end)
    return LightsHolder
end

local function CreateBetterSnowfall(parent, guiCheck, zIndexBase)
    local SnowLayer = Create("Frame", {
        Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1,
        ZIndex = zIndexBase or 18, ClipsDescendants = true
    }, parent)

    local snowSymbols = {"❄", "❅", "❆", "•"}

    task.spawn(function()
        while guiCheck.Parent and SnowLayer.Parent do
            local isDot = (math.random(1, 3) == 1)
            local size = isDot and math.random(4, 7) or math.random(10, 17)
            local sx = math.random(2, 98) / 100
            local sway = math.random(-8, 8) / 100
            local ex = math.clamp(sx + sway, 0.01, 0.99)
            local dur = math.random(26, 46) / 10

            local flake
            if isDot then
                flake = Create("Frame", {
                    Size = UDim2.new(0, size, 0, size), Position = UDim2.new(sx, 0, -0.04, 0),
                    BackgroundColor3 = Color3.fromRGB(245, 250, 255),
                    BackgroundTransparency = math.random(10, 35) / 100,
                    BorderSizePixel = 0, ZIndex = zIndexBase or 18
                }, SnowLayer)
                Create("UICorner", {CornerRadius = UDim.new(1, 0)}, flake)
                TweenService:Create(flake, TweenInfo.new(dur, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                    Position = UDim2.new(ex, 0, 1.04, 0), BackgroundTransparency = 0.85
                }):Play()
            else
                flake = Create("TextLabel", {
                    Text = snowSymbols[math.random(1, 3)],
                    Size = UDim2.new(0, size, 0, size), Position = UDim2.new(sx, 0, -0.05, 0),
                    BackgroundTransparency = 1, TextColor3 = Color3.fromRGB(240, 248, 255),
                    TextTransparency = math.random(10, 30) / 100,
                    Font = Enum.Font.GothamBold, TextSize = size, ZIndex = zIndexBase or 18
                }, SnowLayer)
                TweenService:Create(flake, TweenInfo.new(dur, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                    Position = UDim2.new(ex, 0, 1.05, 0),
                    Rotation = math.random(-220, 220), TextTransparency = 0.85
                }):Play()
            end
            task.delay(dur + 0.1, function()
                if flake and flake.Parent then flake:Destroy() end
            end)
            task.wait(0.08)
        end
    end)
    return SnowLayer
end

local function LaunchFireworkOnly(Stage, launchX, burstY, accentColor)
    if not Stage.Parent then return end
    local Rocket = Create("Frame", {
        Size = UDim2.new(0, 5, 0, 16), Position = UDim2.new(launchX, -2.5, 1.02, 0),
        BackgroundColor3 = Color3.fromRGB(250, 252, 255), BorderSizePixel = 0, ZIndex = 82
    }, Stage)
    Create("UICorner", {CornerRadius = UDim.new(1, 0)}, Rocket)
    Create("UIStroke", {Color = accentColor, Thickness = 1.5}, Rocket)

    task.spawn(function()
        while Rocket.Parent and Rocket.Position.Y.Scale > burstY + 0.03 do
            local trail = Create("Frame", {
                Size = UDim2.new(0, 4, 0, 4),
                Position = UDim2.new(Rocket.Position.X.Scale, 0, Rocket.Position.Y.Scale + 0.02, 0),
                BackgroundColor3 = accentColor, BackgroundTransparency = 0.25,
                BorderSizePixel = 0, ZIndex = 81
            }, Stage)
            Create("UICorner", {CornerRadius = UDim.new(1, 0)}, trail)
            TweenService:Create(trail, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Size = UDim2.new(0, 1, 0, 1), BackgroundTransparency = 1
            }):Play()
            task.delay(0.65, function() if trail.Parent then trail:Destroy() end end)
            task.wait(0.08)
        end
    end)

    local rise = TweenService:Create(Rocket, TweenInfo.new(1.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Position = UDim2.new(launchX, -2.5, burstY, 0)
    })
    rise:Play(); rise.Completed:Wait()
    if not Stage.Parent then return end
    if Rocket.Parent then Rocket:Destroy() end

    local sparkColors = {accentColor, Color3.fromRGB(255, 65, 65), Color3.fromRGB(255, 215, 80),
        Color3.fromRGB(90, 235, 160), Color3.fromRGB(245, 252, 255)}

    for i = 1, 16 do
        local angle = ((i - 1) / 16) * math.pi * 2
        local dx, dy = math.cos(angle) * 0.13, math.sin(angle) * 0.13
        local sc = sparkColors[(i % #sparkColors) + 1]
        local Spark = Create("Frame", {
            Size = UDim2.new(0, 7, 0, 7), Position = UDim2.new(launchX, -3.5, burstY, -3.5),
            BackgroundColor3 = sc, BorderSizePixel = 0, ZIndex = 83
        }, Stage)
        Create("UICorner", {CornerRadius = UDim.new(1, 0)}, Spark)
        TweenService:Create(Spark, TweenInfo.new(0.95, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
            Position = UDim2.new(math.clamp(launchX + dx, 0.04, 0.96), -3.5,
                math.clamp(burstY + dy, 0.05, 0.85), -3.5),
            Size = UDim2.new(0, 2, 0, 2), BackgroundTransparency = 0.9
        }):Play()
        task.delay(1.0, function() if Spark.Parent then Spark:Destroy() end end)
    end
end

local function PlayChristmasFireworks(parentGui)
    if not parentGui then return end
    local Stage = Create("Frame", {
        Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1,
        ZIndex = 80, ClipsDescendants = true
    }, parentGui)
    local fws = {
        {x = 0.20, y = 0.24, d = 0.3, c = Color3.fromRGB(35, 195, 105)},
        {x = 0.45, y = 0.18, d = 1.1, c = Color3.fromRGB(235, 55, 65)},
        {x = 0.68, y = 0.22, d = 2.0, c = Color3.fromRGB(255, 215, 80)},
        {x = 0.84, y = 0.25, d = 2.9, c = Color3.fromRGB(65, 225, 140)}
    }
    for _, fw in ipairs(fws) do
        task.delay(fw.d, function() LaunchFireworkOnly(Stage, fw.x, fw.y, fw.c) end)
    end
    task.delay(6.5, function() if Stage.Parent then Stage:Destroy() end end)
end

-- =======================================================
-- THEME SELECTOR
-- =======================================================
local function OpenThemeSelector(onComplete)
    local parentGui = GetGuiParent()
    local ThemeGui = Create("ScreenGui", {
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling, IgnoreGuiInset = true, Name = "MoonVexThemeSelector"
    }, parentGui)

    Create("Frame", {
        Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        BackgroundTransparency = 0.6, BorderSizePixel = 0
    }, ThemeGui)

    local MainFrame = Create("Frame", {
        Size = UDim2.new(0, 0, 0, 0), Position = UDim2.new(0.5, -300, 0.5, -225),
        BackgroundColor3 = Color3.fromRGB(248, 249, 252), BorderSizePixel = 0, ClipsDescendants = true
    }, ThemeGui)
    Create("UICorner", {CornerRadius = UDim.new(0, 16)}, MainFrame)
    Create("UIStroke", {Color = Color3.fromRGB(218, 222, 230), Thickness = 1.5}, MainFrame)
    TweenService:Create(MainFrame, TweenInfo.new(0.6, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, 600, 0, 450)
    }):Play()

    Create("TextLabel", {
        Text = "Choose your MoonVex theme",
        Size = UDim2.new(1, 0, 0, 40), Position = UDim2.new(0, 0, 0, 25),
        BackgroundTransparency = 1, Font = Enum.Font.GothamBlack, TextSize = 22,
        TextColor3 = Color3.fromRGB(28, 31, 38)
    }, MainFrame)
    Create("TextLabel", {
        Text = "Select a look for MoonVex. You can change it later any time.",
        Size = UDim2.new(1, 0, 0, 20), Position = UDim2.new(0, 0, 0, 55),
        BackgroundTransparency = 1, Font = Enum.Font.Gotham, TextSize = 13,
        TextColor3 = Color3.fromRGB(100, 106, 116)
    }, MainFrame)

    local Themes = {
        {Name = "Moonlight Purple", Desc = "Default lavender glow", Color = Color3.fromRGB(170, 90, 255), IsChristmas = false},
        {Name = "Crimson", Desc = "Deep dark red", Color = Color3.fromRGB(220, 20, 20), IsChristmas = false},
        {Name = "Midnight Blue", Desc = "Cold night blue", Color = Color3.fromRGB(0, 120, 255), IsChristmas = false},
        {Name = "Sunset Orange", Desc = "Warm orange", Color = Color3.fromRGB(255, 140, 0), IsChristmas = false},
        {Name = "Gold", Desc = "Shiny yellow", Color = Color3.fromRGB(255, 215, 0), IsChristmas = false},
        {Name = "Christmas", Desc = "Tree lights, snow & countdown", Color = Color3.fromRGB(35, 195, 105), IsChristmas = true}
    }

    local Grid = Create("Frame", {
        Size = UDim2.new(1, -32, 0, 320), Position = UDim2.new(0, 16, 0, 90),
        BackgroundTransparency = 1
    }, MainFrame)
    Create("UIGridLayout", {
        CellSize = UDim2.new(0.5, -8, 0, 82),
        CellPadding = UDim2.new(0, 12, 0, 12),
        SortOrder = Enum.SortOrder.LayoutOrder
    }, Grid)

    local SelectedFrame = nil
    for _, td in ipairs(Themes) do
        local Btn = Create("TextButton", {
            BackgroundColor3 = Color3.fromRGB(255, 255, 255), BorderSizePixel = 0,
            Text = "", ClipsDescendants = true, AutoButtonColor = false
        }, Grid)
        Create("UICorner", {CornerRadius = UDim.new(0, 8)}, Btn)
        local stroke = Create("UIStroke", {Color = Color3.fromRGB(222, 226, 234), Thickness = 1}, Btn)

        local ColorBar = Create("Frame", {
            Size = UDim2.new(0, 8, 1, 0), BackgroundColor3 = td.Color, BorderSizePixel = 0
        }, Btn)
        Create("UICorner", {CornerRadius = UDim.new(0, 8)}, ColorBar)

        local Dots = Create("Frame", {
            Size = UDim2.new(0, 40, 0, 15), Position = UDim2.new(1, -50, 0.5, -7.5),
            BackgroundTransparency = 1
        }, Btn)
        for i = 0, 2 do
            local d = Create("Frame", {
                Size = UDim2.new(0, 8, 0, 8), Position = UDim2.new(0, i * 12, 0.5, -4),
                BackgroundColor3 = td.Color, BorderSizePixel = 0, BackgroundTransparency = i * 0.35
            }, Dots)
            Create("UICorner", {CornerRadius = UDim.new(1, 0)}, d)
        end

        Create("TextLabel", {
            Text = td.Name, Size = UDim2.new(1, -60, 0, 20), Position = UDim2.new(0, 20, 0, 20),
            BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 14,
            TextColor3 = Color3.fromRGB(32, 36, 44), TextXAlignment = Enum.TextXAlignment.Left
        }, Btn)
        Create("TextLabel", {
            Text = td.Desc, Size = UDim2.new(1, -60, 0, 15), Position = UDim2.new(0, 20, 0, 42),
            BackgroundTransparency = 1, Font = Enum.Font.Gotham, TextSize = 11,
            TextColor3 = Color3.fromRGB(108, 114, 124), TextXAlignment = Enum.TextXAlignment.Left
        }, Btn)

        if td.IsChristmas then
            Create("TextLabel", {
                Text = "🎄", Size = UDim2.new(0, 30, 0, 30), Position = UDim2.new(1, -40, 0, 10),
                BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 20
            }, Btn)
        end

        Btn.MouseEnter:Connect(function()
            TweenService:Create(stroke, TweenInfo.new(0.3), {Color = Color3.fromRGB(150, 158, 172)}):Play()
            TweenService:Create(Btn, TweenInfo.new(0.3), {BackgroundColor3 = Color3.fromRGB(239, 242, 247)}):Play()
        end)
        Btn.MouseLeave:Connect(function()
            if SelectedFrame ~= Btn then
                TweenService:Create(stroke, TweenInfo.new(0.3), {Color = Color3.fromRGB(222, 226, 234)}):Play()
                TweenService:Create(Btn, TweenInfo.new(0.3), {BackgroundColor3 = Color3.fromRGB(255, 255, 255)}):Play()
            end
        end)

        Btn.MouseButton1Click:Connect(function()
            if SelectedFrame then
                local os = SelectedFrame:FindFirstChildOfClass("UIStroke")
                if os then os.Color = Color3.fromRGB(222, 226, 234) end
            end
            SelectedFrame = Btn
            stroke.Color = td.Color
            SelectedThemeColor = td.Color
            SelectedThemeName = td.Name
            IsChristmas = td.IsChristmas or false

            local orig = Btn.BackgroundColor3
            TweenService:Create(Btn, TweenInfo.new(0.3), {BackgroundColor3 = td.Color}):Play()
            task.delay(0.3, function()
                TweenService:Create(Btn, TweenInfo.new(0.4), {BackgroundColor3 = orig}):Play()
            end)
            task.delay(0.4, function()
                TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {
                    Size = UDim2.new(0, 0, 0, 0)
                }):Play()
                task.delay(0.3, function()
                    ThemeGui:Destroy()
                    onComplete()
                end)
            end)
        end)
    end
end

-- =======================================================
-- MOONVEX HUB LOADER
-- =======================================================
local function OpenMoonVexHubLoader()
    local parentGui = GetGuiParent()
    local LoaderGui = Create("ScreenGui", {
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling, IgnoreGuiInset = true, Name = "MoonVexHubLoaderGui"
    }, parentGui)

    local currentAccent = SelectedThemeColor
    local dynamicColorObjects = {}
    local function registerAccent(obj, prop)
        table.insert(dynamicColorObjects, {obj = obj, prop = prop})
        obj[prop] = currentAccent
    end

    local LoaderFrameSize = UDim2.new(0, 800, 0, 495)
    local LoaderFrame = Create("Frame", {
        Size = LoaderFrameSize, Position = UDim2.new(0.5, -400, 0.5, -247.5),
        BackgroundColor3 = Color3.fromRGB(14, 11, 16), BorderSizePixel = 0,
        Visible = true, Active = true, ClipsDescendants = true, Name = "LoaderFrame"
    }, LoaderGui)
    Create("UICorner", {CornerRadius = UDim.new(0, 14)}, LoaderFrame)
    local mainStroke = Create("UIStroke", {Color = currentAccent, Thickness = 2}, LoaderFrame)
    registerAccent(mainStroke, "Color")

    if IsChristmas then
        CreateChristmasLightsBorder(LoaderFrame, 35)
        CreateBetterSnowfall(LoaderFrame, LoaderGui, 31)
        task.delay(1.8, function()
            if LoaderGui.Parent then PlayChristmasFireworks(LoaderGui) end
        end)
    end

    local Header = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 48), BackgroundColor3 = Color3.fromRGB(20, 14, 18),
        BorderSizePixel = 0, ZIndex = 5
    }, LoaderFrame)
    Create("UICorner", {CornerRadius = UDim.new(0, 14)}, Header)
    local headerLine = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 1.5), Position = UDim2.new(0, 0, 1, -1.5),
        BackgroundColor3 = currentAccent, BorderSizePixel = 0, ZIndex = 6
    }, Header)
    registerAccent(headerLine, "BackgroundColor3")

    local HeaderBadge = Create("Frame", {
        Size = UDim2.new(0, 28, 0, 28), Position = UDim2.new(0, 14, 0.5, -14),
        BackgroundColor3 = Color3.fromRGB(32, 22, 30), BorderSizePixel = 0, ZIndex = 6
    }, Header)
    Create("UICorner", {CornerRadius = UDim.new(0, 7)}, HeaderBadge)
    local badgeStroke = Create("UIStroke", {Color = currentAccent, Thickness = 1.2}, HeaderBadge)
    registerAccent(badgeStroke, "Color")
    local badgeIcon = Create("TextLabel", {
        Text = "MV", Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1,
        Font = Enum.Font.GothamBlack, TextSize = 10, TextColor3 = currentAccent, ZIndex = 7
    }, HeaderBadge)
    registerAccent(badgeIcon, "TextColor3")

    Create("TextLabel", {
        Text = "MOONVEX HUB", Size = UDim2.new(0, 160, 0, 18), Position = UDim2.new(0, 50, 0, 8),
        BackgroundTransparency = 1, Font = Enum.Font.GothamBlack, TextSize = 14,
        TextColor3 = Color3.fromRGB(255, 255, 255), TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 6
    }, Header)
    Create("TextLabel", {
        Text = "Theme: " .. tostring(SelectedThemeName) .. "  |  Place ID: " .. tostring(game.PlaceId),
        Size = UDim2.new(0, 320, 0, 14), Position = UDim2.new(0, 50, 0, 26),
        BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, TextSize = 11,
        TextColor3 = Color3.fromRGB(165, 155, 165), TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 6
    }, Header)

    local SessionTimeLabel = Create("TextLabel", {
        Text = FormatKeyTimeRemaining() .. " left", Size = UDim2.new(0, 95, 0, 14),
        Position = UDim2.new(0, 380, 0, 26), BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = currentAccent,
        TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 6
    }, Header)
    registerAccent(SessionTimeLabel, "TextColor3")
    task.spawn(function()
        while LoaderGui.Parent do
            local r = GetKeyTimeRemaining()
            SessionTimeLabel.Text = (r > 0) and (FormatKeyTimeRemaining() .. " left") or "Expired"
            task.wait(1)
        end
    end)

    local MinBtn = Create("TextButton", {
        Text = "-", Font = Enum.Font.GothamBlack, TextSize = 18, TextColor3 = Color3.fromRGB(255, 255, 255),
        BackgroundColor3 = Color3.fromRGB(28, 20, 26), Size = UDim2.new(0, 28, 0, 28),
        Position = UDim2.new(1, -76, 0.5, -14), BorderSizePixel = 0, ZIndex = 6, AutoButtonColor = false
    }, Header)
    Create("UICorner", {CornerRadius = UDim.new(0, 7)}, MinBtn)
    local minStroke = Create("UIStroke", {Color = currentAccent, Thickness = 1}, MinBtn)
    registerAccent(minStroke, "Color")

    local CloseBtn = Create("TextButton", {
        Text = "X", Font = Enum.Font.GothamBlack, TextSize = 13, TextColor3 = Color3.fromRGB(255, 255, 255),
        BackgroundColor3 = Color3.fromRGB(28, 20, 26), Size = UDim2.new(0, 28, 0, 28),
        Position = UDim2.new(1, -42, 0.5, -14), BorderSizePixel = 0, ZIndex = 6, AutoButtonColor = false
    }, Header)
    Create("UICorner", {CornerRadius = UDim.new(0, 7)}, CloseBtn)
    local closeStroke = Create("UIStroke", {Color = currentAccent, Thickness = 1}, CloseBtn)
    registerAccent(closeStroke, "Color")

    local Minimized = Create("ImageButton", {
        Image = MinimizedImageId, BackgroundColor3 = currentAccent,
        Size = UDim2.new(0, 72, 0, 72), Position = UDim2.new(0, 50, 0, 50),
        BorderSizePixel = 0, Visible = false, Active = true, ScaleType = Enum.ScaleType.Crop, ZIndex = 50
    }, LoaderGui)
    Create("UICorner", {CornerRadius = UDim.new(1, 0)}, Minimized)
    local minBtnStroke = Create("UIStroke", {Color = currentAccent, Thickness = 2}, Minimized)
    registerAccent(Minimized, "BackgroundColor3")
    registerAccent(minBtnStroke, "Color")

    local dragging, dragInput, dragStart, startPos
    Header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true; dragStart = input.Position; startPos = LoaderFrame.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    Header.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local d = input.Position - dragStart
            LoaderFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
        end
    end)

    local lmDragging, lmDragInput, lmDragStart, lmStartPos, lmMoved
    Minimized.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            lmDragging = true; lmMoved = false; lmDragStart = input.Position; lmStartPos = Minimized.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then lmDragging = false end
            end)
        end
    end)
    Minimized.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            lmDragInput = input
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input == lmDragInput and lmDragging then
            local d = input.Position - lmDragStart
            if d.Magnitude > 4 then lmMoved = true end
            Minimized.Position = UDim2.new(lmStartPos.X.Scale, lmStartPos.X.Offset + d.X, lmStartPos.Y.Scale, lmStartPos.Y.Offset + d.Y)
        end
    end)

    MinBtn.MouseButton1Click:Connect(function()
        LoaderFrame.Visible = false
        Minimized.Visible = true
        Minimized.Size = UDim2.new(0, 0, 0, 0)
        TweenService:Create(Minimized, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Size = UDim2.new(0, 72, 0, 72)
        }):Play()
    end)
    Minimized.MouseButton1Click:Connect(function()
        if lmMoved then return end
        TweenService:Create(Minimized, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {Size = UDim2.new(0, 0, 0, 0)}):Play()
        task.delay(0.25, function()
            Minimized.Visible = false
            LoaderFrame.Visible = true
        end)
    end)
    CloseBtn.MouseButton1Click:Connect(function() LoaderGui:Destroy() end)

    local LeftSection = Create("Frame", {
        Size = UDim2.new(0, 495, 1, -64), Position = UDim2.new(0, 14, 0, 56),
        BackgroundColor3 = Color3.fromRGB(19, 14, 18), BorderSizePixel = 0, ZIndex = 4
    }, LoaderFrame)
    Create("UICorner", {CornerRadius = UDim.new(0, 10)}, LeftSection)
    Create("UIStroke", {Color = Color3.fromRGB(45, 34, 40), Thickness = 1}, LeftSection)

    local matchedScript = nil
    for _, sData in ipairs(SupportedGamesList) do
        if sData.PlaceId and tonumber(sData.PlaceId) > 0 and tonumber(sData.PlaceId) == tonumber(game.PlaceId) then
            matchedScript = sData; break
        end
    end

    local scripts = matchedScript and {matchedScript} or {}
    local totalSupportedGames = #scripts
    local favorites = {}

    local function executeScriptUrl(url)
        local shrink = TweenService:Create(LoaderFrame, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
            Size = UDim2.new(0, 0, 0, 0), Position = UDim2.new(0.5, 0, 0.5, 0)
        })
        shrink:Play()
        shrink.Completed:Connect(function()
            LoaderGui:Destroy()
            pcall(function() loadstring(game:HttpGet(url))() end)
        end)
    end

    local DetectedBanner = Create("Frame", {
        Size = UDim2.new(1, -20, 0, 68), Position = UDim2.new(0, 10, 0, 10),
        BackgroundColor3 = Color3.fromRGB(27, 19, 24), BorderSizePixel = 0, ZIndex = 5
    }, LeftSection)
    Create("UICorner", {CornerRadius = UDim.new(0, 8)}, DetectedBanner)
    local bannerStroke = Create("UIStroke", {Color = currentAccent, Thickness = 1.2}, DetectedBanner)
    registerAccent(bannerStroke, "Color")

    local DetectedIcon = Create("ImageLabel", {
        Size = UDim2.new(0, 46, 0, 46), Position = UDim2.new(0, 10, 0.5, -23),
        BackgroundColor3 = Color3.fromRGB(38, 28, 34),
        Image = matchedScript and GetGameIconUrl(matchedScript.PlaceId) or GetGameIconUrl(game.PlaceId),
        BorderSizePixel = 0, ZIndex = 6
    }, DetectedBanner)
    Create("UICorner", {CornerRadius = UDim.new(0, 8)}, DetectedIcon)

    if matchedScript then
        Create("TextLabel", {
            Text = matchedScript.Name, Size = UDim2.new(1, -175, 0, 22), Position = UDim2.new(0, 66, 0, 12),
            BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 14,
            TextColor3 = Color3.fromRGB(255, 255, 255), TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 6
        }, DetectedBanner)
        local detSub = Create("TextLabel", {
            Text = "Auto-matched script ready to run", Size = UDim2.new(1, -175, 0, 18),
            Position = UDim2.new(0, 66, 0, 34), BackgroundTransparency = 1,
            Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = currentAccent,
            TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 6
        }, DetectedBanner)
        registerAccent(detSub, "TextColor3")
        local ExecBtn = Create("TextButton", {
            Text = "EXECUTE", Size = UDim2.new(0, 96, 0, 36), Position = UDim2.new(1, -108, 0.5, -18),
            BackgroundColor3 = currentAccent, Font = Enum.Font.GothamBlack, TextSize = 12,
            TextColor3 = Color3.fromRGB(255, 255, 255), BorderSizePixel = 0, ZIndex = 6, AutoButtonColor = false
        }, DetectedBanner)
        Create("UICorner", {CornerRadius = UDim.new(0, 7)}, ExecBtn)
        registerAccent(ExecBtn, "BackgroundColor3")
        ExecBtn.MouseButton1Click:Connect(function() executeScriptUrl(matchedScript.URL) end)
    else
        Create("TextLabel", {
            Text = "This game is not supported", Size = UDim2.new(1, -80, 0, 22),
            Position = UDim2.new(0, 66, 0, 13), BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = Color3.fromRGB(255, 255, 255),
            TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 6
        }, DetectedBanner)
        Create("TextLabel", {
            Text = "MoonVex does not support this Place ID", Size = UDim2.new(1, -80, 0, 18),
            Position = UDim2.new(0, 66, 0, 35), BackgroundTransparency = 1,
            Font = Enum.Font.Gotham, TextSize = 11, TextColor3 = Color3.fromRGB(165, 155, 165),
            TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 6
        }, DetectedBanner)
    end

    local SearchRow = Create("Frame", {
        Size = UDim2.new(1, -20, 0, 36), Position = UDim2.new(0, 10, 0, 86),
        BackgroundTransparency = 1, ZIndex = 5
    }, LeftSection)
    local SearchBoxFrame = Create("Frame", {
        Size = UDim2.new(1, -152, 1, 0), BackgroundColor3 = Color3.fromRGB(25, 19, 24),
        BorderSizePixel = 0, ZIndex = 5
    }, SearchRow)
    Create("UICorner", {CornerRadius = UDim.new(0, 8)}, SearchBoxFrame)
    Create("UIStroke", {Color = Color3.fromRGB(50, 38, 46), Thickness = 1}, SearchBoxFrame)

    local SearchBox = Create("TextBox", {
        Size = UDim2.new(1, -18, 1, 0), Position = UDim2.new(0, 10, 0, 0),
        BackgroundTransparency = 1, Font = Enum.Font.Gotham, TextSize = 12,
        TextColor3 = Color3.fromRGB(255, 255, 255), PlaceholderText = "Search scripts",
        PlaceholderColor3 = Color3.fromRGB(130, 120, 130), TextXAlignment = Enum.TextXAlignment.Left,
        ClearTextOnFocus = false, ZIndex = 6
    }, SearchBoxFrame)

    local CountPill = Create("Frame", {
        Size = UDim2.new(0, 144, 1, 0), Position = UDim2.new(1, -144, 0, 0),
        BackgroundColor3 = Color3.fromRGB(27, 19, 24), BorderSizePixel = 0, ZIndex = 5
    }, SearchRow)
    Create("UICorner", {CornerRadius = UDim.new(0, 8)}, CountPill)
    local countStroke = Create("UIStroke", {Color = currentAccent, Thickness = 1}, CountPill)
    registerAccent(countStroke, "Color")
    local CountLabel = Create("TextLabel", {
        Text = tostring(totalSupportedGames) .. " supported games", Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 11,
        TextColor3 = currentAccent, ZIndex = 6
    }, CountPill)
    registerAccent(CountLabel, "TextColor3")

    local ScrollContainer = Create("ScrollingFrame", {
        Size = UDim2.new(1, -20, 1, -138), Position = UDim2.new(0, 10, 0, 130),
        BackgroundTransparency = 1, CanvasSize = UDim2.new(0, 0, 0, 0),
        ScrollBarThickness = 3, ScrollBarImageColor3 = currentAccent,
        BorderSizePixel = 0, ZIndex = 5
    }, LeftSection)
    registerAccent(ScrollContainer, "ScrollBarImageColor3")
    Create("UIListLayout", {
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        Padding = UDim.new(0, 7), SortOrder = Enum.SortOrder.LayoutOrder
    }, ScrollContainer)
    Create("UIPadding", {PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 4)}, ScrollContainer)

    local allRows = {}
    local refreshListOrder

    local function CreateScriptRow(sData, index)
        local row = Create("Frame", {
            Size = UDim2.new(1, -6, 0, 52), BackgroundColor3 = Color3.fromRGB(25, 19, 24),
            BorderSizePixel = 0, LayoutOrder = index * 10, ZIndex = 6
        }, ScrollContainer)
        Create("UICorner", {CornerRadius = UDim.new(0, 8)}, row)
        Create("UIStroke", {Color = Color3.fromRGB(45, 34, 40), Thickness = 1}, row)

        local imgId = GetGameIconUrl(sData.PlaceId)
        local thumb = Create("ImageLabel", {
            Size = UDim2.new(0, 38, 0, 38), Position = UDim2.new(0, 8, 0.5, -19),
            BackgroundColor3 = Color3.fromRGB(36, 26, 32), Image = imgId,
            BorderSizePixel = 0, ZIndex = 7
        }, row)
        Create("UICorner", {CornerRadius = UDim.new(0, 7)}, thumb)
        if imgId == "" then
            Create("TextLabel", {
                Text = string.sub(sData.Name, 1, 1), Size = UDim2.new(1, 0, 1, 0),
                BackgroundTransparency = 1, Font = Enum.Font.GothamBlack, TextSize = 15,
                TextColor3 = Color3.fromRGB(220, 210, 220), ZIndex = 8
            }, thumb)
        end

        Create("TextLabel", {
            Text = sData.Name, Size = UDim2.new(1, -155, 0, 18), Position = UDim2.new(0, 54, 0, 8),
            BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 13,
            TextColor3 = Color3.fromRGB(255, 255, 255), TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 7
        }, row)

        local placeStr = (sData.PlaceId and tonumber(sData.PlaceId) > 0) and tostring(sData.PlaceId) or "Universal"
        local subInfo = (sData.PlaceId and tonumber(sData.PlaceId) > 0) and ("Place ID: " .. placeStr) or "Universal / Multi-Place"
        Create("TextLabel", {
            Text = subInfo, Size = UDim2.new(1, -155, 0, 15), Position = UDim2.new(0, 54, 0, 27),
            BackgroundTransparency = 1, Font = Enum.Font.Gotham, TextSize = 11,
            TextColor3 = Color3.fromRGB(155, 145, 155), TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 7
        }, row)

        local favBtn = Create("TextButton", {
            Text = "☆", Size = UDim2.new(0, 28, 0, 28), Position = UDim2.new(1, -112, 0.5, -14),
            BackgroundColor3 = Color3.fromRGB(32, 22, 28), Font = Enum.Font.GothamBold,
            TextSize = 14, TextColor3 = Color3.fromRGB(170, 160, 170), BorderSizePixel = 0, ZIndex = 7, AutoButtonColor = false
        }, row)
        Create("UICorner", {CornerRadius = UDim.new(0, 7)}, favBtn)

        local copyBtn = Create("TextButton", {
            Text = "URL", Size = UDim2.new(0, 34, 0, 28), Position = UDim2.new(1, -78, 0.5, -14),
            BackgroundColor3 = Color3.fromRGB(32, 22, 28), Font = Enum.Font.GothamBold,
            TextSize = 10, TextColor3 = Color3.fromRGB(210, 200, 210), BorderSizePixel = 0, ZIndex = 7, AutoButtonColor = false
        }, row)
        Create("UICorner", {CornerRadius = UDim.new(0, 7)}, copyBtn)
        copyBtn.MouseButton1Click:Connect(function()
            if setclipboard then
                setclipboard('loadstring(game:HttpGet("' .. sData.URL .. '"))()')
                ShowNotification(sData.Name .. " loadstring copied!")
            end
        end)

        local runBtn = Create("TextButton", {
            Text = "▶", Size = UDim2.new(0, 32, 0, 28), Position = UDim2.new(1, -38, 0.5, -14),
            BackgroundColor3 = Color3.fromRGB(34, 24, 30), Font = Enum.Font.GothamBold,
            TextSize = 12, TextColor3 = currentAccent, BorderSizePixel = 0, ZIndex = 7, AutoButtonColor = false
        }, row)
        Create("UICorner", {CornerRadius = UDim.new(0, 7)}, runBtn)
        local rStroke = Create("UIStroke", {Color = currentAccent, Thickness = 1}, runBtn)
        registerAccent(rStroke, "Color")
        registerAccent(runBtn, "TextColor3")
        runBtn.MouseButton1Click:Connect(function() executeScriptUrl(sData.URL) end)

        local entry = {Row = row, Name = sData.Name, PlaceIdStr = string.lower(placeStr), BaseIndex = index, FavBtn = favBtn}
        favBtn.MouseButton1Click:Connect(function()
            favorites[sData.Name] = not favorites[sData.Name]
            if favorites[sData.Name] then
                favBtn.Text = "★"; favBtn.TextColor3 = currentAccent
                ShowNotification("Pinned " .. sData.Name .. " to top")
            else
                favBtn.Text = "☆"; favBtn.TextColor3 = Color3.fromRGB(170, 160, 170)
                ShowNotification("Unpinned " .. sData.Name)
            end
            refreshListOrder()
        end)
        return entry
    end

    local listLayout = ScrollContainer:FindFirstChildOfClass("UIListLayout")
    refreshListOrder = function()
        local q = string.lower(SearchBox.Text)
        local visible = 0
        for _, item in ipairs(allRows) do
            local isFav = favorites[item.Name] == true
            item.Row.LayoutOrder = (isFav and 0 or 100) + item.BaseIndex
            if isFav then item.FavBtn.TextColor3 = currentAccent end
            local matches = (q == "" or string.find(string.lower(item.Name), q, 1, true) ~= nil
                or string.find(item.PlaceIdStr, q, 1, true) ~= nil)
            item.Row.Visible = matches
            if matches then visible += 1 end
        end
        CountLabel.Text = (q == "") and (tostring(totalSupportedGames) .. " supported games")
            or (tostring(visible) .. " / " .. tostring(totalSupportedGames) .. " found")
        ScrollContainer.CanvasSize = UDim2.new(0, 0, 0, listLayout.AbsoluteContentSize.Y + 10)
    end

    for idx, sData in ipairs(scripts) do
        table.insert(allRows, CreateScriptRow(sData, idx))
    end
    refreshListOrder()
    SearchBox:GetPropertyChangedSignal("Text"):Connect(refreshListOrder)

    local RightSection = Create("Frame", {
        Size = UDim2.new(0, 266, 1, -64), Position = UDim2.new(0, 520, 0, 56),
        BackgroundColor3 = Color3.fromRGB(19, 14, 18), BorderSizePixel = 0, ZIndex = 4
    }, LoaderFrame)
    Create("UICorner", {CornerRadius = UDim.new(0, 10)}, RightSection)
    Create("UIStroke", {Color = Color3.fromRGB(45, 34, 40), Thickness = 1}, RightSection)

    local GamePreview = Create("ImageLabel", {
        Size = UDim2.new(1, -20, 0, 96), Position = UDim2.new(0, 10, 0, 10),
        BackgroundColor3 = Color3.fromRGB(28, 20, 26), Image = GetGameIconUrl(game.PlaceId),
        ScaleType = Enum.ScaleType.Crop, BorderSizePixel = 0, ZIndex = 5
    }, RightSection)
    Create("UICorner", {CornerRadius = UDim.new(0, 8)}, GamePreview)

    local Badge = Create("Frame", {
        Size = UDim2.new(0, 92, 0, 18), Position = UDim2.new(0, 8, 1, -24),
        BackgroundColor3 = Color3.fromRGB(14, 11, 16), BackgroundTransparency = 0.2,
        BorderSizePixel = 0, ZIndex = 6
    }, GamePreview)
    Create("UICorner", {CornerRadius = UDim.new(0, 5)}, Badge)
    Create("TextLabel", {
        Text = "CURRENT GAME", Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1,
        Font = Enum.Font.GothamBlack, TextSize = 8, TextColor3 = Color3.fromRGB(255, 255, 255), ZIndex = 7
    }, Badge)

    local GameTitleLabel = Create("TextLabel", {
        Text = "Loading Game...", Size = UDim2.new(1, -20, 0, 18), Position = UDim2.new(0, 10, 0, 110),
        BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 13,
        TextColor3 = Color3.fromRGB(255, 255, 255), TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 5
    }, RightSection)

    Create("TextLabel", {
        Text = "Server details & quick actions", Size = UDim2.new(1, -20, 0, 14),
        Position = UDim2.new(0, 10, 0, 127), BackgroundTransparency = 1,
        Font = Enum.Font.Gotham, TextSize = 10, TextColor3 = Color3.fromRGB(155, 145, 155),
        TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 5
    }, RightSection)

    task.spawn(function()
        local ok, info = pcall(function() return MarketplaceService:GetProductInfo(game.PlaceId) end)
        if ok and info and info.Name then GameTitleLabel.Text = info.Name
        else GameTitleLabel.Text = "Place #" .. tostring(game.PlaceId) end
    end)

    local function CreateDetailCard(yPos, titleText, valueText, showCopy)
        local card = Create("Frame", {
            Size = UDim2.new(1, -20, 0, 42), Position = UDim2.new(0, 10, 0, yPos),
            BackgroundColor3 = Color3.fromRGB(25, 19, 24), BorderSizePixel = 0, ZIndex = 5
        }, RightSection)
        Create("UICorner", {CornerRadius = UDim.new(0, 8)}, card)
        Create("UIStroke", {Color = Color3.fromRGB(45, 34, 40), Thickness = 1}, card)

        local pad = (showCopy == false) and 16 or 48
        Create("TextLabel", {
            Text = titleText, Size = UDim2.new(1, -pad, 0, 13), Position = UDim2.new(0, 10, 0, 5),
            BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 9,
            TextColor3 = Color3.fromRGB(155, 145, 155), TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 6
        }, card)
        local valLbl = Create("TextLabel", {
            Text = tostring(valueText), Size = UDim2.new(1, -pad, 0, 17), Position = UDim2.new(0, 10, 0, 19),
            BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 11,
            TextColor3 = Color3.fromRGB(255, 255, 255), TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 6
        }, card)
        if showCopy ~= false then
            local cbtn = Create("TextButton", {
                Text = "Copy", Size = UDim2.new(0, 36, 0, 22), Position = UDim2.new(1, -44, 0.5, -11),
                BackgroundColor3 = Color3.fromRGB(34, 24, 30), Font = Enum.Font.GothamBold,
                TextSize = 10, TextColor3 = currentAccent, BorderSizePixel = 0, ZIndex = 6, AutoButtonColor = false
            }, card)
            Create("UICorner", {CornerRadius = UDim.new(0, 6)}, cbtn)
            registerAccent(cbtn, "TextColor3")
            cbtn.MouseButton1Click:Connect(function()
                if setclipboard then
                    setclipboard(tostring(valLbl.Text))
                    ShowNotification(titleText .. " copied!")
                end
            end)
        end
        return valLbl
    end

    local jobIdStr = (game.JobId and game.JobId ~= "") and tostring(game.JobId) or "Studio / Local"
    local execStr = GetExecutorName()

    CreateDetailCard(147, "PLACE ID", tostring(game.PlaceId), true)
    CreateDetailCard(194, "JOB ID", jobIdStr, true)
    CreateDetailCard(241, "EXECUTOR", execStr, true)
    local liveClockLabel = CreateDetailCard(288, "CURRENT TIME", os.date("%H:%M:%S"), false)
    task.spawn(function()
        while LoaderGui.Parent do
            local n = os.date("*t")
            liveClockLabel.Text = string.format("%02d:%02d:%02d", n.hour, n.min, n.sec)
            task.wait(1)
        end
    end)

    local CopyAllBtn = Create("TextButton", {
        Text = "Copy all game info", Size = UDim2.new(0.58, -13, 0, 36), Position = UDim2.new(0, 10, 1, -46),
        BackgroundColor3 = currentAccent, Font = Enum.Font.GothamBold, TextSize = 11,
        TextColor3 = Color3.fromRGB(255, 255, 255), BorderSizePixel = 0, ZIndex = 6, AutoButtonColor = false
    }, RightSection)
    Create("UICorner", {CornerRadius = UDim.new(0, 8)}, CopyAllBtn)
    registerAccent(CopyAllBtn, "BackgroundColor3")

    local HopBtn = Create("TextButton", {
        Text = "Server Hop", Size = UDim2.new(0.42, -12, 0, 36), Position = UDim2.new(0.58, 2, 1, -46),
        BackgroundColor3 = Color3.fromRGB(28, 20, 26), Font = Enum.Font.GothamBold, TextSize = 11,
        TextColor3 = currentAccent, BorderSizePixel = 0, ZIndex = 6, AutoButtonColor = false
    }, RightSection)
    Create("UICorner", {CornerRadius = UDim.new(0, 8)}, HopBtn)
    local hopStroke = Create("UIStroke", {Color = currentAccent, Thickness = 1.2}, HopBtn)
    registerAccent(hopStroke, "Color")
    registerAccent(HopBtn, "TextColor3")

    CopyAllBtn.MouseButton1Click:Connect(function()
        if setclipboard then
            setclipboard(string.format(
                "Game: %s\nPlace ID: %s\nJob ID: %s\nExecutor: %s\nTime: %s",
                GameTitleLabel.Text, tostring(game.PlaceId), jobIdStr, execStr, liveClockLabel.Text
            ))
            ShowNotification("All game info copied!")
        end
    end)
    HopBtn.MouseButton1Click:Connect(function()
        ShowNotification("Finding a new server...")
        pcall(function()
            local url = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100", game.PlaceId)
            local decoded = HttpService:JSONDecode(game:HttpGet(url))
            if decoded and decoded.data then
                for _, srv in ipairs(decoded.data) do
                    if srv.id ~= game.JobId and tonumber(srv.playing) < tonumber(srv.maxPlayers) then
                        TeleportService:TeleportToPlaceInstance(game.PlaceId, srv.id, Player); return
                    end
                end
            end
            TeleportService:Teleport(game.PlaceId, Player)
        end)
    end)

    local openTween = TweenService:Create(LoaderFrame, TweenInfo.new(0.65, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
        Size = LoaderFrameSize
    })
    openTween:Play()
    openTween.Completed:Connect(function()
        if SearchBox and SearchBox.Parent then pcall(function() SearchBox:CaptureFocus() end) end
    end)
end

-- =======================================================
-- MOONVEX KEY SYSTEM
-- =======================================================
function KeySystem:CreateKeySystem(Config)
    local Keys = Config.Keys or {"MoonVexUser", "MoonVexOnTop", "MoonVexHub"}
    local MainScriptCallback = Config.MainScriptCallback or function() end
    local DiscordLink = "https://discord.gg/prVF5TY5W"

    local ThemeColor = SelectedThemeColor
    local WhiteColor = Color3.fromRGB(255, 255, 255)
    local DarkBg = Color3.fromRGB(13, 12, 16)
    local PanelBg = Color3.fromRGB(19, 17, 22)
    local CardBg = Color3.fromRGB(25, 22, 30)
    local ExecutorName = GetExecutorName()
    local PlatformName = GetPlatformName()

    local IsCurrentGameSupported = false
    for _, gData in ipairs(SupportedGamesList) do
        if gData.PlaceId and tonumber(gData.PlaceId) > 0 and tonumber(gData.PlaceId) == tonumber(game.PlaceId) then
            IsCurrentGameSupported = true; break
        end
    end

    local DynamicAccentObjs = {}
    local function RegAccent(obj, prop)
        table.insert(DynamicAccentObjs, {obj = obj, prop = prop})
        obj[prop] = ThemeColor
    end

    local KContainerSize = UDim2.new(0, 790, 0, 505)
    local KeyGui = Create("ScreenGui", {
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling, IgnoreGuiInset = true, Name = "MoonVexKeyGui"
    }, GetGuiParent())

    local KeyContainer = Create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = DarkBg, BorderSizePixel = 0,
        Position = UDim2.new(0.5, 0, 0.5, 0), Size = KContainerSize, Active = true,
        Name = "KeyContainer", ClipsDescendants = true
    }, KeyGui)
    Create("UICorner", {CornerRadius = UDim.new(0, 14)}, KeyContainer)
    local MainStroke = Create("UIStroke", {Color = ThemeColor, Thickness = 1.8}, KeyContainer)
    RegAccent(MainStroke, "Color")

    if IsChristmas then
        CreateChristmasLightsBorder(KeyContainer, 35)
        CreateBetterSnowfall(KeyContainer, KeyGui, 18)
        task.delay(1.8, function()
            if KeyGui.Parent then PlayChristmasFireworks(KeyGui) end
        end)
    else
        local ParticleLayer = Create("Frame", {
            Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, ZIndex = 1, ClipsDescendants = true
        }, KeyContainer)
        task.spawn(function()
            while KeyGui.Parent do
                local s = math.random(3, 6)
                local dot = Create("Frame", {
                    Size = UDim2.new(0, s, 0, s), Position = UDim2.new(math.random(5, 95) / 100, 0, 1.02, 0),
                    BackgroundColor3 = ThemeColor, BackgroundTransparency = 0.65, BorderSizePixel = 0, ZIndex = 1
                }, ParticleLayer)
                Create("UICorner", {CornerRadius = UDim.new(1, 0)}, dot)
                local t = math.random(5, 8)
                TweenService:Create(dot, TweenInfo.new(t, Enum.EasingStyle.Linear), {
                    Position = UDim2.new(dot.Position.X.Scale, 0, -0.05, 0), BackgroundTransparency = 1
                }):Play()
                task.delay(t + 0.1, function() if dot.Parent then dot:Destroy() end end)
                task.wait(0.6)
            end
        end)
    end

    local TopBar = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 42), BackgroundColor3 = Color3.fromRGB(17, 15, 20),
        BorderSizePixel = 0, ZIndex = 4
    }, KeyContainer)
    Create("UICorner", {CornerRadius = UDim.new(0, 14)}, TopBar)
    Create("Frame", {
        Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -1),
        BackgroundColor3 = Color3.fromRGB(36, 32, 42), BorderSizePixel = 0, ZIndex = 5
    }, TopBar)

    local dotColors = {Color3.fromRGB(238, 95, 86), Color3.fromRGB(246, 189, 65), Color3.fromRGB(97, 197, 84)}
    for i, col in ipairs(dotColors) do
        local d = Create("Frame", {
            Size = UDim2.new(0, 10, 0, 10), Position = UDim2.new(0, 14 + (i - 1) * 16, 0.5, -5),
            BackgroundColor3 = col, BorderSizePixel = 0, ZIndex = 5
        }, TopBar)
        Create("UICorner", {CornerRadius = UDim.new(1, 0)}, d)
    end

    Create("TextLabel", {
        Text = "MoonVex Hub", Size = UDim2.new(0, 180, 1, 0), Position = UDim2.new(0, 72, 0, 0),
        BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 12,
        TextColor3 = Color3.fromRGB(230, 228, 235), TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 5
    }, TopBar)

    local MinBtn = Create("TextButton", {
        Text = "—", Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = WhiteColor,
        BackgroundColor3 = Color3.fromRGB(28, 25, 34), Size = UDim2.new(0, 28, 0, 26),
        Position = UDim2.new(1, -72, 0.5, -13), BorderSizePixel = 0, ZIndex = 5, AutoButtonColor = false
    }, TopBar)
    Create("UICorner", {CornerRadius = UDim.new(0, 6)}, MinBtn)

    local CloseBtn = Create("TextButton", {
        Text = "✕", Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = WhiteColor,
        BackgroundColor3 = Color3.fromRGB(28, 25, 34), Size = UDim2.new(0, 28, 0, 26),
        Position = UDim2.new(1, -38, 0.5, -13), BorderSizePixel = 0, ZIndex = 5, AutoButtonColor = false
    }, TopBar)
    Create("UICorner", {CornerRadius = UDim.new(0, 6)}, CloseBtn)

    local dragging, dragInput, dragStart, startPos
    TopBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true; dragStart = input.Position; startPos = KeyContainer.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    TopBar.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local d = input.Position - dragStart
            KeyContainer.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
        end
    end)

    -- =======================================================
    -- LEFT SIDEBAR
    -- =======================================================
    local LeftPanel = Create("Frame", {
        Size = UDim2.new(0, 232, 1, -56), Position = UDim2.new(0, 12, 0, 49),
        BackgroundColor3 = PanelBg, BorderSizePixel = 0, ZIndex = 3
    }, KeyContainer)
    Create("UICorner", {CornerRadius = UDim.new(0, 12)}, LeftPanel)
    Create("UIStroke", {Color = Color3.fromRGB(36, 32, 42), Thickness = 1}, LeftPanel)

    local AvatarFrame = Create("Frame", {
        Size = UDim2.new(0, 66, 0, 66), Position = UDim2.new(0.5, -33, 0, 10),
        BackgroundColor3 = CardBg, BorderSizePixel = 0, ZIndex = 4
    }, LeftPanel)
    Create("UICorner", {CornerRadius = UDim.new(1, 0)}, AvatarFrame)
    local AvatarStroke = Create("UIStroke", {Color = ThemeColor, Thickness = 2.2}, AvatarFrame)
    RegAccent(AvatarStroke, "Color")

    local Headshot = Create("ImageLabel", {
        Size = UDim2.new(1, -6, 1, -6), Position = UDim2.new(0, 3, 0, 3),
        BackgroundTransparency = 1,
        Image = "rbxthumb://type=AvatarHeadShot&id=" .. Player.UserId .. "&w=420&h=420", ZIndex = 4
    }, AvatarFrame)
    Create("UICorner", {CornerRadius = UDim.new(1, 0)}, Headshot)

    local function CreateSidebarCard(yPos, icon, title, value, copyable)
        local Card = Create("Frame", {
            Size = UDim2.new(1, -20, 0, 32), Position = UDim2.new(0, 10, 0, yPos),
            BackgroundColor3 = CardBg, BorderSizePixel = 0, ZIndex = 4
        }, LeftPanel)
        Create("UICorner", {CornerRadius = UDim.new(0, 7)}, Card)
        Create("UIStroke", {Color = Color3.fromRGB(38, 34, 46), Thickness = 1}, Card)

        local IconBox = Create("Frame", {
            Size = UDim2.new(0, 22, 0, 22), Position = UDim2.new(0, 6, 0.5, -11),
            BackgroundColor3 = Color3.fromRGB(34, 24, 30), BorderSizePixel = 0, ZIndex = 5
        }, Card)
        Create("UICorner", {CornerRadius = UDim.new(0, 6)}, IconBox)
        local IconLbl = Create("TextLabel", {
            Text = icon, Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = ThemeColor, ZIndex = 6
        }, IconBox)
        RegAccent(IconLbl, "TextColor3")

        Create("TextLabel", {
            Text = string.upper(title) .. (copyable and "  •  TAP TO COPY" or ""),
            Size = UDim2.new(1, -38, 0, 10), Position = UDim2.new(0, 34, 0, 4),
            BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 8,
            TextColor3 = Color3.fromRGB(135, 130, 145), TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 5
        }, Card)
        Create("TextLabel", {
            Text = tostring(value), Size = UDim2.new(1, -38, 0, 13), Position = UDim2.new(0, 34, 0, 15),
            BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 10,
            TextColor3 = WhiteColor, TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 5
        }, Card)

        if copyable then
            local btn = Create("TextButton", {Text = "", Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, ZIndex = 7}, Card)
            btn.MouseButton1Click:Connect(function()
                if setclipboard then
                    setclipboard(tostring(value)); ShowNotification(title .. " copied!")
                end
            end)
        end
    end

    CreateSidebarCard(82, "👤", "Display Name", Player.DisplayName, true)
    CreateSidebarCard(118, "@", "Username", "@" .. Player.Name, true)
    CreateSidebarCard(154, "⚙", "Executor", ExecutorName, false)
    CreateSidebarCard(190, "📱", "Platform", PlatformName, false)
    CreateSidebarCard(226, "#", "Account ID", tostring(Player.UserId), true)

    local CopyAllBtn = Create("TextButton", {
        Text = "📋  Copy All Info", Size = UDim2.new(1, -20, 0, 28), Position = UDim2.new(0, 10, 0, 263),
        BackgroundColor3 = ThemeColor, BorderSizePixel = 0, Font = Enum.Font.GothamBold,
        TextSize = 11, TextColor3 = WhiteColor, AutoButtonColor = false, ZIndex = 5
    }, LeftPanel)
    Create("UICorner", {CornerRadius = UDim.new(0, 7)}, CopyAllBtn)
    RegAccent(CopyAllBtn, "BackgroundColor3")
    CopyAllBtn.MouseButton1Click:Connect(function()
        if setclipboard then
            setclipboard(string.format(
                "Display Name: %s\nUsername: @%s\nExecutor: %s\nPlatform: %s\nAccount ID: %s",
                Player.DisplayName, Player.Name, ExecutorName, PlatformName, tostring(Player.UserId)
            ))
            ShowNotification("All info copied to clipboard!")
        end
    end)

    -- =======================================================
    -- TÜM DESTEKLENEN OYUNLAR PANELİ (NowPlayingCard yerine)
    -- =======================================================
    local GamesListCard = Create("Frame", {
        Size = UDim2.new(1, -20, 0, 196), Position = UDim2.new(0, 10, 0, 297),
        BackgroundColor3 = CardBg, BorderSizePixel = 0, ZIndex = 4
    }, LeftPanel)
    Create("UICorner", {CornerRadius = UDim.new(0, 9)}, GamesListCard)
    Create("UIStroke", {Color = Color3.fromRGB(38, 34, 46), Thickness = 1}, GamesListCard)

    Create("TextLabel", {
        Text = "SUPPORTED GAMES  •  " .. tostring(#SupportedGamesList),
        Size = UDim2.new(1, -16, 0, 11), Position = UDim2.new(0, 10, 0, 6),
        BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 8,
        TextColor3 = Color3.fromRGB(145, 140, 155), TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 5
    }, GamesListCard)

    -- Mevcut oyunu bul
    local currentGameName = "Unknown Experience"
    local currentGameSupported = false
    for _, g in ipairs(SupportedGamesList) do
        if g.PlaceId and tonumber(g.PlaceId) > 0 and tonumber(g.PlaceId) == tonumber(game.PlaceId) then
            currentGameName = g.Name
            currentGameSupported = true
            break
        end
    end

    -- Mevcut oyun durumu pill
    local NowPill = Create("Frame", {
        Size = UDim2.new(1, -16, 0, 24), Position = UDim2.new(0, 8, 0, 22),
        BackgroundColor3 = currentGameSupported and Color3.fromRGB(22, 46, 34) or Color3.fromRGB(52, 22, 26),
        BorderSizePixel = 0, ZIndex = 5
    }, GamesListCard)
    Create("UICorner", {CornerRadius = UDim.new(0, 6)}, NowPill)
    Create("UIStroke", {
        Color = currentGameSupported and Color3.fromRGB(45, 185, 110) or Color3.fromRGB(215, 65, 75),
        Thickness = 1
    }, NowPill)

    Create("TextLabel", {
        Text = currentGameSupported and ("✓  " .. currentGameName) or ("✕  " .. currentGameName .. " (Unsupported)"),
        Size = UDim2.new(1, -8, 1, 0), Position = UDim2.new(0, 6, 0, 0),
        BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 9,
        TextColor3 = currentGameSupported and Color3.fromRGB(115, 240, 165) or Color3.fromRGB(255, 125, 130),
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 6
    }, NowPill)

    -- Tüm desteklenen oyunlar scroll listesi
    local GamesScroll = Create("ScrollingFrame", {
        Size = UDim2.new(1, -16, 0, 148), Position = UDim2.new(0, 8, 0, 50),
        BackgroundTransparency = 1, BorderSizePixel = 0,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        ScrollBarThickness = 2, ScrollBarImageColor3 = ThemeColor,
        ZIndex = 5
    }, GamesListCard)
    RegAccent(GamesScroll, "ScrollBarImageColor3")

    local GamesLayout = Create("UIListLayout", {
        Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder
    }, GamesScroll)
    Create("UIPadding", {PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 2)}, GamesScroll)

    for idx, gData in ipairs(SupportedGamesList) do
        local isCurrent = (gData.PlaceId and tonumber(gData.PlaceId) > 0
            and tonumber(gData.PlaceId) == tonumber(game.PlaceId))

        local GameRow = Create("Frame", {
            Size = UDim2.new(1, -4, 0, 22),
            BackgroundColor3 = isCurrent and Color3.fromRGB(36, 28, 44) or Color3.fromRGB(28, 24, 34),
            BorderSizePixel = 0,
            LayoutOrder = isCurrent and 0 or (idx + 1),
            ZIndex = 6
        }, GamesScroll)
        Create("UICorner", {CornerRadius = UDim.new(0, 5)}, GameRow)
        if isCurrent then
            Create("UIStroke", {Color = ThemeColor, Thickness = 1}, GameRow)
        end

        local rowIcon = Create("Frame", {
            Size = UDim2.new(0, 6, 0, 6), Position = UDim2.new(0, 6, 0.5, -3),
            BackgroundColor3 = isCurrent and ThemeColor or Color3.fromRGB(95, 90, 105),
            BorderSizePixel = 0, ZIndex = 7
        }, GameRow)
        Create("UICorner", {CornerRadius = UDim.new(1, 0)}, rowIcon)
        if isCurrent then RegAccent(rowIcon, "BackgroundColor3") end

        Create("TextLabel", {
            Text = gData.Name,
            Size = UDim2.new(1, -20, 1, 0), Position = UDim2.new(0, 16, 0, 0),
            BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 9,
            TextColor3 = isCurrent and WhiteColor or Color3.fromRGB(190, 185, 200),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 7
        }, GameRow)
    end

    GamesScroll.CanvasSize = UDim2.new(0, 0, 0, GamesLayout.AbsoluteContentSize.Y + 4)

    -- =======================================================
    -- RIGHT CONTENT
    -- =======================================================
    local RightPanel = Create("Frame", {
        Size = UDim2.new(1, -264, 1, -56), Position = UDim2.new(0, 252, 0, 49),
        BackgroundTransparency = 1, ZIndex = 3
    }, KeyContainer)

    local HeroBanner = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 74), BackgroundColor3 = PanelBg,
        BorderSizePixel = 0, ZIndex = 4
    }, RightPanel)
    Create("UICorner", {CornerRadius = UDim.new(0, 12)}, HeroBanner)
    Create("UIStroke", {Color = Color3.fromRGB(36, 32, 42), Thickness = 1}, HeroBanner)

    local LogoHolder = Create("Frame", {
        Size = UDim2.new(0, 48, 0, 48), Position = UDim2.new(0, 14, 0.5, -24),
        BackgroundColor3 = CardBg, BorderSizePixel = 0, ZIndex = 5
    }, HeroBanner)
    Create("UICorner", {CornerRadius = UDim.new(1, 0)}, LogoHolder)
    local logoStroke = Create("UIStroke", {Color = ThemeColor, Thickness = 1.6}, LogoHolder)
    RegAccent(logoStroke, "Color")

    local LogoImg = Create("ImageLabel", {
        Size = UDim2.new(1, -4, 1, -4), Position = UDim2.new(0, 2, 0, 2),
        BackgroundTransparency = 1, Image = MinimizedImageId,
        ScaleType = Enum.ScaleType.Crop, ZIndex = 6
    }, LogoHolder)
    Create("UICorner", {CornerRadius = UDim.new(1, 0)}, LogoImg)

    local SubBrand = Create("TextLabel", {
        Text = "MOONVEX HUB", Size = UDim2.new(1, -245, 0, 13), Position = UDim2.new(0, 72, 0, 11),
        BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 9,
        TextColor3 = ThemeColor, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 5
    }, HeroBanner)
    RegAccent(SubBrand, "TextColor3")

    Create("TextLabel", {
        Text = "Best Scripts | Best UI", Size = UDim2.new(1, -245, 0, 22), Position = UDim2.new(0, 72, 0, 25),
        BackgroundTransparency = 1, Font = Enum.Font.GothamBlack, TextSize = 16,
        TextColor3 = WhiteColor, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 5
    }, HeroBanner)

    Create("TextLabel", {
        Text = "Verify your access key to launch MoonVex Hub", Size = UDim2.new(1, -245, 0, 14),
        Position = UDim2.new(0, 72, 0, 48), BackgroundTransparency = 1, Font = Enum.Font.Gotham,
        TextSize = 10, TextColor3 = Color3.fromRGB(150, 145, 160),
        TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 5
    }, HeroBanner)

    local DatePill = Create("Frame", {
        Size = UDim2.new(0, 162, 0, 46), Position = UDim2.new(1, -174, 0.5, -23),
        BackgroundColor3 = CardBg, BorderSizePixel = 0, ZIndex = 5
    }, HeroBanner)
    Create("UICorner", {CornerRadius = UDim.new(0, 10)}, DatePill)
    local dtStroke = Create("UIStroke", {Color = ThemeColor, Thickness = 1}, DatePill)
    RegAccent(dtStroke, "Color")

    local LiveTime = Create("TextLabel", {
        Text = os.date("%H:%M:%S"), Size = UDim2.new(1, -16, 0, 20), Position = UDim2.new(0, 8, 0, 5),
        BackgroundTransparency = 1, Font = Enum.Font.GothamBlack, TextSize = 14,
        TextColor3 = WhiteColor, TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 6
    }, DatePill)

    local LiveDate = Create("TextLabel", {
        Text = os.date("%d %B %Y • %a"), Size = UDim2.new(1, -16, 0, 14), Position = UDim2.new(0, 8, 0, 26),
        BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 9,
        TextColor3 = ThemeColor, TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 6
    }, DatePill)
    RegAccent(LiveDate, "TextColor3")

    task.spawn(function()
        while KeyGui.Parent do
            LiveTime.Text = os.date("%H:%M:%S")
            LiveDate.Text = os.date("%d %B %Y • %a")
            task.wait(1)
        end
    end)

    local StatusBanner = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 52), Position = UDim2.new(0, 0, 0, 82),
        BackgroundColor3 = PanelBg, BorderSizePixel = 0, ZIndex = 4
    }, RightPanel)
    Create("UICorner", {CornerRadius = UDim.new(0, 11)}, StatusBanner)
    Create("UIStroke", {Color = Color3.fromRGB(36, 32, 42), Thickness = 1}, StatusBanner)

    local StatusIconBox = Create("Frame", {
        Size = UDim2.new(0, 34, 0, 34), Position = UDim2.new(0, 12, 0.5, -17),
        BackgroundColor3 = CardBg, BorderSizePixel = 0, ZIndex = 5
    }, StatusBanner)
    Create("UICorner", {CornerRadius = UDim.new(0, 8)}, StatusIconBox)
    Create("TextLabel", {
        Text = "🔑", Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold, TextSize = 15, ZIndex = 6
    }, StatusIconBox)

    local StatusTitle = Create("TextLabel", {
        Text = "Waiting for key", Size = UDim2.new(1, -90, 0, 18), Position = UDim2.new(0, 56, 0, 8),
        BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 13,
        TextColor3 = WhiteColor, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 5
    }, StatusBanner)
    local StatusSub = Create("TextLabel", {
        Text = "No active license detected • Enter a valid key below",
        Size = UDim2.new(1, -90, 0, 14), Position = UDim2.new(0, 56, 0, 27),
        BackgroundTransparency = 1, Font = Enum.Font.Gotham, TextSize = 10,
        TextColor3 = Color3.fromRGB(145, 140, 155), TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 5
    }, StatusBanner)
    local StatusDot = Create("Frame", {
        Size = UDim2.new(0, 9, 0, 9), Position = UDim2.new(1, -22, 0.5, -4.5),
        BackgroundColor3 = Color3.fromRGB(245, 185, 65), BorderSizePixel = 0, ZIndex = 5
    }, StatusBanner)
    Create("UICorner", {CornerRadius = UDim.new(1, 0)}, StatusDot)

    Create("TextLabel", {
        Text = "LICENSE KEY", Size = UDim2.new(1, 0, 0, 14), Position = UDim2.new(0, 2, 0, 142),
        BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 10,
        TextColor3 = Color3.fromRGB(155, 150, 165), TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 4
    }, RightPanel)

    local InputFrame = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 48), Position = UDim2.new(0, 0, 0, 159),
        BackgroundColor3 = PanelBg, BorderSizePixel = 0, ZIndex = 4
    }, RightPanel)
    Create("UICorner", {CornerRadius = UDim.new(0, 10)}, InputFrame)
    local inputStroke = Create("UIStroke", {Color = ThemeColor, Thickness = 1.3}, InputFrame)
    RegAccent(inputStroke, "Color")

    local KeyIcon = Create("TextLabel", {
        Text = "🗝", Size = UDim2.new(0, 34, 1, 0), Position = UDim2.new(0, 8, 0, 0),
        BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 15, TextColor3 = ThemeColor, ZIndex = 5
    }, InputFrame)
    RegAccent(KeyIcon, "TextColor3")

    local KeyInput = Create("TextBox", {
        Font = Enum.Font.GothamBold, PlaceholderText = "Paste your MoonVex key here...",
        PlaceholderColor3 = Color3.fromRGB(115, 110, 125), Text = "", TextColor3 = WhiteColor,
        TextSize = 13, BackgroundTransparency = 1, Position = UDim2.new(0, 44, 0, 0),
        Size = UDim2.new(1, -124, 1, 0), TextXAlignment = Enum.TextXAlignment.Left,
        ClearTextOnFocus = false, ZIndex = 5
    }, InputFrame)

    local PasteBtn = Create("TextButton", {
        Text = "📋", Size = UDim2.new(0, 32, 0, 32), Position = UDim2.new(1, -74, 0.5, -16),
        BackgroundColor3 = CardBg, Font = Enum.Font.GothamBold, TextSize = 13,
        TextColor3 = WhiteColor, BorderSizePixel = 0, ZIndex = 5, AutoButtonColor = false
    }, InputFrame)
    Create("UICorner", {CornerRadius = UDim.new(0, 7)}, PasteBtn)

    local ClearBtn = Create("TextButton", {
        Text = "✕", Size = UDim2.new(0, 32, 0, 32), Position = UDim2.new(1, -38, 0.5, -16),
        BackgroundColor3 = CardBg, Font = Enum.Font.GothamBold, TextSize = 12,
        TextColor3 = Color3.fromRGB(200, 195, 210), BorderSizePixel = 0, ZIndex = 5, AutoButtonColor = false
    }, InputFrame)
    Create("UICorner", {CornerRadius = UDim.new(0, 7)}, ClearBtn)

    ClearBtn.MouseButton1Click:Connect(function() KeyInput.Text = "" end)
    PasteBtn.MouseButton1Click:Connect(function()
        if getclipboard then
            local ok, cb = pcall(getclipboard)
            if ok and cb then KeyInput.Text = cb end
        else
            KeyInput:CaptureFocus()
        end
    end)

    local GetKeyCard = Create("TextButton", {
        Text = "", Size = UDim2.new(0.485, 0, 0, 58), Position = UDim2.new(0, 0, 0, 216),
        BackgroundColor3 = ThemeColor, BorderSizePixel = 0, AutoButtonColor = false, ZIndex = 4
    }, RightPanel)
    Create("UICorner", {CornerRadius = UDim.new(0, 11)}, GetKeyCard)
    RegAccent(GetKeyCard, "BackgroundColor3")

    local GKIcon = Create("Frame", {
        Size = UDim2.new(0, 34, 0, 34), Position = UDim2.new(0, 12, 0.5, -17),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0), BackgroundTransparency = 0.72,
        BorderSizePixel = 0, ZIndex = 5
    }, GetKeyCard)
    Create("UICorner", {CornerRadius = UDim.new(0, 8)}, GKIcon)
    Create("TextLabel", {
        Text = "🔗", Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold, TextSize = 15, ZIndex = 6
    }, GKIcon)
    Create("TextLabel", {
        Text = "Get Key", Size = UDim2.new(1, -60, 0, 18), Position = UDim2.new(0, 54, 0, 11),
        BackgroundTransparency = 1, Font = Enum.Font.GothamBlack, TextSize = 14,
        TextColor3 = WhiteColor, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 5
    }, GetKeyCard)
    Create("TextLabel", {
        Text = "Copy Discord access link", Size = UDim2.new(1, -60, 0, 14), Position = UDim2.new(0, 54, 0, 30),
        BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, TextSize = 10,
        TextColor3 = Color3.fromRGB(240, 240, 245), TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 5
    }, GetKeyCard)

    local RedeemCard = Create("TextButton", {
        Text = "", Size = UDim2.new(0.485, 0, 0, 58), Position = UDim2.new(0.515, 0, 0, 216),
        BackgroundColor3 = PanelBg, BorderSizePixel = 0, AutoButtonColor = false, ZIndex = 4
    }, RightPanel)
    Create("UICorner", {CornerRadius = UDim.new(0, 11)}, RedeemCard)
    Create("UIStroke", {Color = Color3.fromRGB(45, 40, 54), Thickness = 1.2}, RedeemCard)

    local RDIcon = Create("Frame", {
        Size = UDim2.new(0, 34, 0, 34), Position = UDim2.new(0, 12, 0.5, -17),
        BackgroundColor3 = CardBg, BorderSizePixel = 0, ZIndex = 5
    }, RedeemCard)
    Create("UICorner", {CornerRadius = UDim.new(0, 8)}, RDIcon)
    local RDIconTxt = Create("TextLabel", {
        Text = "✓", Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1,
        Font = Enum.Font.GothamBlack, TextSize = 16, TextColor3 = ThemeColor, ZIndex = 6
    }, RDIcon)
    RegAccent(RDIconTxt, "TextColor3")
    local RedeemTitle = Create("TextLabel", {
        Text = "Redeem Key", Size = UDim2.new(1, -60, 0, 18), Position = UDim2.new(0, 54, 0, 11),
        BackgroundTransparency = 1, Font = Enum.Font.GothamBlack, TextSize = 14,
        TextColor3 = WhiteColor, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 5
    }, RedeemCard)
    Create("TextLabel", {
        Text = "Verify & unlock hub", Size = UDim2.new(1, -60, 0, 14), Position = UDim2.new(0, 54, 0, 30),
        BackgroundTransparency = 1, Font = Enum.Font.Gotham, TextSize = 10,
        TextColor3 = Color3.fromRGB(150, 145, 160), TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 5
    }, RedeemCard)

    local DiscordBtn = Create("TextButton", {
        Text = "💬   Discord Server", Font = Enum.Font.GothamBold, TextSize = 12,
        TextColor3 = WhiteColor, BackgroundColor3 = PanelBg, BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 282), Size = UDim2.new(0.485, 0, 0, 42),
        AutoButtonColor = false, ZIndex = 4
    }, RightPanel)
    Create("UICorner", {CornerRadius = UDim.new(0, 10)}, DiscordBtn)
    Create("UIStroke", {Color = Color3.fromRGB(38, 34, 46), Thickness = 1}, DiscordBtn)

    local SwitchThemeBtn = Create("TextButton", {
        Text = "🎨   Change Theme", Font = Enum.Font.GothamBold, TextSize = 12,
        TextColor3 = WhiteColor, BackgroundColor3 = PanelBg, BorderSizePixel = 0,
        Position = UDim2.new(0.515, 0, 0, 282), Size = UDim2.new(0.485, 0, 0, 42),
        AutoButtonColor = false, ZIndex = 4
    }, RightPanel)
    Create("UICorner", {CornerRadius = UDim.new(0, 10)}, SwitchThemeBtn)
    Create("UIStroke", {Color = Color3.fromRGB(38, 34, 46), Thickness = 1}, SwitchThemeBtn)
    SwitchThemeBtn.MouseButton1Click:Connect(function()
        KeyGui:Destroy()
        OpenThemeSelector(function() KeySystem:CreateKeySystem(Config) end)
    end)

    local FooterHint = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 40), Position = UDim2.new(0, 0, 1, -48),
        BackgroundColor3 = PanelBg, BorderSizePixel = 0, ZIndex = 4
    }, RightPanel)
    Create("UICorner", {CornerRadius = UDim.new(0, 10)}, FooterHint)
    Create("UIStroke", {Color = Color3.fromRGB(36, 32, 42), Thickness = 1}, FooterHint)
    local FooterDot = Create("Frame", {
        Size = UDim2.new(0, 8, 0, 8), Position = UDim2.new(0, 14, 0.5, -4),
        BackgroundColor3 = ThemeColor, BorderSizePixel = 0, ZIndex = 5
    }, FooterHint)
    Create("UICorner", {CornerRadius = UDim.new(1, 0)}, FooterDot)
    RegAccent(FooterDot, "BackgroundColor3")
    Create("TextLabel", {
        Text = "name = WozzyLaco  |  discord = wozzylaco  |  tiktok = wozzylaco5  |  role = MoonVex Hub Founder",
        Size = UDim2.new(1, -36, 1, 0), Position = UDim2.new(0, 28, 0, 0),
        BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 9,
        TextColor3 = Color3.fromRGB(225, 220, 235), TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 5
    }, FooterHint)

    local MinBtnFloat = Create("ImageButton", {
        Image = MinimizedImageId, BackgroundColor3 = ThemeColor,
        Size = UDim2.new(0, 74, 0, 74), Position = UDim2.new(0, 50, 0, 50),
        BorderSizePixel = 0, Visible = false, Active = true,
        ScaleType = Enum.ScaleType.Crop, ZIndex = 50
    }, KeyGui)
    Create("UICorner", {CornerRadius = UDim.new(1, 0)}, MinBtnFloat)
    local minFloatStroke = Create("UIStroke", {Color = ThemeColor, Thickness = 2}, MinBtnFloat)
    RegAccent(MinBtnFloat, "BackgroundColor3")
    RegAccent(minFloatStroke, "Color")

    local mDrag, mDragInput, mDragStart, mStartPos, mMoved
    MinBtnFloat.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            mDrag = true; mMoved = false; mDragStart = input.Position; mStartPos = MinBtnFloat.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then mDrag = false end
            end)
        end
    end)
    MinBtnFloat.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            mDragInput = input
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input == mDragInput and mDrag then
            local d = input.Position - mDragStart
            if d.Magnitude > 4 then mMoved = true end
            MinBtnFloat.Position = UDim2.new(mStartPos.X.Scale, mStartPos.X.Offset + d.X, mStartPos.Y.Scale, mStartPos.Y.Offset + d.Y)
        end
    end)

    local function setBannerStatus(title, sub, dotColor)
        StatusTitle.Text = title
        StatusSub.Text = sub
        StatusDot.BackgroundColor3 = dotColor
        task.delay(2.8, function()
            if KeyGui.Parent and not isVerifying then
                StatusTitle.Text = "Waiting for key"
                StatusSub.Text = "No active license detected • Enter a valid key below"
                StatusDot.BackgroundColor3 = Color3.fromRGB(245, 185, 65)
            end
        end)
    end

    DiscordBtn.MouseButton1Click:Connect(function()
        if setclipboard then setclipboard(DiscordLink); ShowNotification("Discord link copied!") end
    end)
    GetKeyCard.MouseButton1Click:Connect(function()
        if setclipboard then
            setclipboard(DiscordLink)
            ShowNotification("Key link copied to clipboard!")
            setBannerStatus("Link copied", "Join our Discord server to get your key", ThemeColor)
        end
    end)

    CloseBtn.MouseButton1Click:Connect(function()
        TweenService:Create(KeyContainer, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
            Size = UDim2.new(0, 0, 0, 0)
        }):Play()
        task.delay(0.3, function() KeyGui:Destroy() end)
    end)
    MinBtn.MouseButton1Click:Connect(function()
        KeyContainer.Visible = false
        MinBtnFloat.Visible = true
        MinBtnFloat.Size = UDim2.new(0, 0, 0, 0)
        TweenService:Create(MinBtnFloat, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Size = UDim2.new(0, 74, 0, 74)
        }):Play()
    end)
    MinBtnFloat.MouseButton1Click:Connect(function()
        if mMoved then return end
        TweenService:Create(MinBtnFloat, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {Size = UDim2.new(0, 0, 0, 0)}):Play()
        task.delay(0.3, function()
            MinBtnFloat.Visible = false
            KeyContainer.Visible = true
            KeyContainer.Size = UDim2.new(0, 0, 0, 0)
            TweenService:Create(KeyContainer, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Size = KContainerSize
            }):Play()
        end)
    end)

    RedeemCard.MouseButton1Click:Connect(function()
        if isVerifying then return end
        local inputKey = KeyInput.Text
        if inputKey == "" then
            setBannerStatus("Empty key", "Please enter a license key first", Color3.fromRGB(235, 75, 75))
            local orig = InputFrame.Position
            for i = 1, 6 do
                InputFrame.Position = orig + UDim2.new(0, (i % 2 == 0 and 8 or -8), 0, 0)
                task.wait(0.04)
            end
            InputFrame.Position = orig
            return
        end
        isVerifying = true
        RedeemTitle.Text = "Verifying..."
        setBannerStatus("Checking license", "Validating your key with MoonVex servers...", Color3.fromRGB(245, 185, 65))
        task.wait(0.75)
        if ValidateKey(inputKey, Keys) then
            SaveKeySession()
            RedeemTitle.Text = "Verified!"
            StatusTitle.Text = "Access Granted"
            StatusSub.Text = "Welcome to MoonVex Hub! Loading interface..."
            StatusDot.BackgroundColor3 = Color3.fromRGB(65, 225, 130)
            ShowNotification("Key verified! Loading MoonVex Hub...")
            task.wait(0.9)
            KeyGui:Destroy()
            MainScriptCallback(true)
        else
            RedeemTitle.Text = "Redeem Key"
            setBannerStatus("Invalid key", "The key you entered is incorrect or expired", Color3.fromRGB(235, 75, 75))
            local orig = KeyContainer.Position
            for i = 1, 8 do
                KeyContainer.Position = orig + UDim2.new(0, (i % 2 == 0 and 12 or -12), 0, 0)
                task.wait(0.04)
            end
            KeyContainer.Position = orig
        end
        isVerifying = false
    end)

    KeyContainer.Size = UDim2.new(0, 0, 0, 0)
    TweenService:Create(KeyContainer, TweenInfo.new(0.65, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
        Size = KContainerSize
    }):Play()
end

-- =======================================================
-- LAUNCHER
-- =======================================================
local function OpenMoonVexKeyScreen()
    KeySystem:CreateKeySystem({
        Keys = {"MoonVexUser", "MoonVexOnTop", "MoonVexHub"},
        MainScriptCallback = function(success)
            if success then OpenMoonVexHubLoader() end
        end
    })
end

if GetKeyTimeRemaining() > 0 then
    OpenThemeSelector(function() OpenMoonVexHubLoader() end)
else
    OpenThemeSelector(OpenMoonVexKeyScreen)
end
