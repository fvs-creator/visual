
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local ClientGlobals = require(ReplicatedStorage.Client.Modules.ClientGlobals)
local PlayerData = ClientGlobals.PlayerData

local realTokens = 0
local displayTokens = 0

local function formatCommas(num)
    local formatted = tostring(math.floor(num))
    while true do
        formatted, k = string.gsub(formatted, "^(-?%d+)(%d%d%d)", "%1,%2")
        if k == 0 then break end
    end
    return formatted
end

PlayerData:Observe({"TradeTokens"}, function(tokens)
    realTokens = tokens or 0
    if displayTokens == 0 then
        displayTokens = realTokens
    end
end)

local function createGUI()
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "TokenMultiplierGUI"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.Parent = PlayerGui

    local MainFrame = Instance.new("Frame")
    MainFrame.Size = UDim2.new(0, 380, 0, 340)
    MainFrame.Position = UDim2.new(0.5, -190, 0.5, -170)
    MainFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 25)
    MainFrame.BorderSizePixel = 0
    MainFrame.Active = true
    MainFrame.Draggable = true
    MainFrame.Parent = ScreenGui

    Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 14)

    local Stroke = Instance.new("UIStroke")
    Stroke.Color = Color3.fromRGB(120, 160, 255)
    Stroke.Thickness = 1.2
    Stroke.Transparency = 0.5
    Stroke.Parent = MainFrame

    local TopBar = Instance.new("Frame")
    TopBar.Size = UDim2.new(1, 0, 0, 44)
    TopBar.BackgroundColor3 = Color3.fromRGB(28, 32, 45)
    TopBar.BorderSizePixel = 0
    TopBar.Parent = MainFrame

    Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 14)

    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(1, -120, 1, 0)
    Title.Position = UDim2.new(0, 50, 0, 0)
    Title.BackgroundTransparency = 1
    Title.Text = "Token Multiplier â€¢ Premium"
    Title.Font = Enum.Font.GothamBold
    Title.TextSize = 18
    Title.TextColor3 = Color3.fromRGB(235, 235, 255)
    Title.TextXAlignment = Enum.TextXAlignment.Left
    Title.Parent = TopBar

    local Icon = Instance.new("TextLabel")
    Icon.Size = UDim2.new(0, 40, 0, 40)
    Icon.Position = UDim2.new(0, 8, 0.5, -20)
    Icon.BackgroundTransparency = 1
    Icon.Text = "ðŸ’Ž"
    Icon.TextSize = 26
    Icon.Parent = TopBar

    local Minimize = Instance.new("TextButton")
    Minimize.Size = UDim2.new(0, 36, 0, 28)
    Minimize.Position = UDim2.new(1, -84, 0.5, -14)
    Minimize.Text = "â€“"
    Minimize.Font = Enum.Font.GothamBold
    Minimize.TextSize = 22
    Minimize.TextColor3 = Color3.fromRGB(220, 220, 255)
    Minimize.BackgroundColor3 = Color3.fromRGB(45, 50, 80)
    Minimize.BorderSizePixel = 0
    Minimize.Parent = TopBar
    Instance.new("UICorner", Minimize).CornerRadius = UDim.new(0, 8)

    local Close = Instance.new("TextButton")
    Close.Size = UDim2.new(0, 36, 0, 28)
    Close.Position = UDim2.new(1, -42, 0.5, -14)
    Close.Text = "X"
    Close.Font = Enum.Font.GothamBold
    Close.TextSize = 18
    Close.TextColor3 = Color3.fromRGB(255, 255, 255)
    Close.BackgroundColor3 = Color3.fromRGB(200, 70, 70)
    Close.BorderSizePixel = 0
    Close.Parent = TopBar
    Instance.new("UICorner", Close).CornerRadius = UDim.new(0, 8)

    Close.MouseButton1Click:Connect(function()
        ScreenGui:Destroy()
    end)

    local Content = Instance.new("Frame")
    Content.Size = UDim2.new(1, -40, 1, -64)
    Content.Position = UDim2.new(0, 20, 0, 54)
    Content.BackgroundTransparency = 1
    Content.Parent = MainFrame

    local TokenPanel = Instance.new("Frame")
    TokenPanel.Size = UDim2.new(1, 0, 0, 70)
    TokenPanel.BackgroundColor3 = Color3.fromRGB(26, 28, 40)
    TokenPanel.BorderSizePixel = 0
    TokenPanel.Parent = Content
    Instance.new("UICorner", TokenPanel).CornerRadius = UDim.new(0, 10)

    local TokenLabel = Instance.new("TextLabel")
    TokenLabel.Size = UDim2.new(1, -20, 0, 24)
    TokenLabel.Position = UDim2.new(0, 10, 0, 8)
    TokenLabel.BackgroundTransparency = 1
    TokenLabel.Text = "Current Tokens"
    TokenLabel.Font = Enum.Font.Gotham
    TokenLabel.TextSize = 13
    TokenLabel.TextColor3 = Color3.fromRGB(170, 170, 190)
    TokenLabel.TextXAlignment = Enum.TextXAlignment.Left
    TokenLabel.Parent = TokenPanel

    local TokenValue = Instance.new("TextLabel")
    TokenValue.Name = "TokenValue"
    TokenValue.Size = UDim2.new(1, -20, 0, 32)
    TokenValue.Position = UDim2.new(0, 10, 0, 34)
    TokenValue.BackgroundTransparency = 1
    TokenValue.Text = "0"
    TokenValue.Font = Enum.Font.GothamBold
    TokenValue.TextSize = 26
    TokenValue.TextColor3 = Color3.fromRGB(120, 255, 160)
    TokenValue.TextXAlignment = Enum.TextXAlignment.Left
    TokenValue.Parent = TokenPanel

    local Status = Instance.new("TextLabel")
    Status.Size = UDim2.new(1, 0, 0, 22)
    Status.Position = UDim2.new(0, 0, 0, 78)
    Status.BackgroundTransparency = 1
    Status.Text = "Select a multiplier"
    Status.Font = Enum.Font.Gotham
    Status.TextSize = 12
    Status.TextColor3 = Color3.fromRGB(200, 200, 220)
    Status.Parent = Content

    local ButtonContainer = Instance.new("Frame")
    ButtonContainer.Size = UDim2.new(1, 0, 0, 160)
    ButtonContainer.Position = UDim2.new(0, 0, 0, 110)
    ButtonContainer.BackgroundTransparency = 1
    ButtonContainer.Parent = Content

    local Grid = Instance.new("UIGridLayout")
    Grid.CellSize = UDim2.new(0.48, 0, 0, 68)
    Grid.CellPadding = UDim2.new(0.04, 0, 0, 14)
    Grid.HorizontalAlignment = Enum.HorizontalAlignment.Center
    Grid.Parent = ButtonContainer

    local multipliers = {
        {m = 2, t = 5, c = Color3.fromRGB(90, 150, 255)},
        {m = 4, t = 20, c = Color3.fromRGB(130, 170, 255)},
        {m = 10, t = 60, c = Color3.fromRGB(170, 150, 255)},
        {m = 100, t = 300, c = Color3.fromRGB(255, 120, 200)}
    }

    local cooldowns = {}
    local busy = false

    local function formatTime(s)
        if s >= 60 then
            return math.floor(s / 60) .. "m " .. (s % 60) .. "s"
        end
        return s .. "s"
    end

    local function createButton(cfg)
        local B = Instance.new("TextButton")
        B.Text = ""
        B.AutoButtonColor = false
        B.BackgroundColor3 = cfg.c
        B.BorderSizePixel = 0
        B.Parent = ButtonContainer
        Instance.new("UICorner", B).CornerRadius = UDim.new(0, 12)

        local Stroke = Instance.new("UIStroke")
        Stroke.Color = Color3.fromRGB(255, 255, 255)
        Stroke.Transparency = 0.5
        Stroke.Parent = B

        local M = Instance.new("TextLabel")
        M.Size = UDim2.new(1, 0, 0, 36)
        M.Position = UDim2.new(0, 0, 0, 6)
        M.BackgroundTransparency = 1
        M.Text = cfg.m .. "x"
        M.Font = Enum.Font.GothamBold
        M.TextSize = 28
        M.TextColor3 = Color3.fromRGB(255, 255, 255)
        M.Parent = B

        local T = Instance.new("TextLabel")
        T.Size = UDim2.new(1, 0, 0, 20)
        T.Position = UDim2.new(0, 0, 1, -26)
        T.BackgroundTransparency = 1
        T.Text = formatTime(cfg.t)
        T.Font = Enum.Font.GothamBold
        T.TextSize = 14
        T.TextColor3 = Color3.fromRGB(255, 255, 255)
        T.Parent = B

        B.MouseButton1Click:Connect(function()
            if busy then return end
            if cooldowns[cfg.m] and cooldowns[cfg.m] > tick() then
                Status.Text = "Cooldown: " .. formatTime(math.ceil(cooldowns[cfg.m] - tick()))
                return
            end

            busy = true
            Status.Text = "Applying " .. cfg.m .. "x multiplier..."

            local start = displayTokens
            local target = start * cfg.m
            local steps = cfg.t * 2
            local inc = (target - start) / steps

            for i = 1, steps do
                displayTokens = math.floor(start + inc * i)
                task.wait(cfg.t / steps)
            end

            displayTokens = target
            cooldowns[cfg.m] = tick() + cfg.t
            Status.Text = "Multiplier finished"
            busy = false
        end)
    end

    for _, v in ipairs(multipliers) do
        createButton(v)
    end

    task.spawn(function()
        while ScreenGui.Parent do
            TokenValue.Text = formatCommas(displayTokens)
            task.wait(0.1)
        end
    end)

    local minimized = false
    Minimize.MouseButton1Click:Connect(function()
        minimized = not minimized
        TweenService:Create(MainFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
            Size = minimized and UDim2.new(0, 380, 0, 44) or UDim2.new(0, 380, 0, 340)
        }):Play()
        Content.Visible = not minimized
        Minimize.Text = minimized and "+" or "â€“"
    end)
end

local function overrideDisplays()
    task.spawn(function()
        local HUD = PlayerGui:WaitForChild("HUD", 10)
        if not HUD then return end
        local BL = HUD:FindFirstChild("BottomLeft")
        if not BL then return end
        local TT = BL:FindFirstChild("TradeTokens")
        if not TT then return end
        local V = TT:FindFirstChild("Value")
        if not V then return end

        RunService.RenderStepped:Connect(function()
            V.Text = formatCommas(displayTokens)
        end)
    end)
end

task.wait(3)
createGUI()
overrideDisplays()


 
