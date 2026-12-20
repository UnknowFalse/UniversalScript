local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local LocalPlayer = Players.LocalPlayer

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "EvadeMenu"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.Parent = game:GetService("CoreGui")

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 220, 0, 290)
Main.Position = UDim2.new(0, 20, 0, 100)
Main.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.ClipsDescendants = true
Main.Parent = ScreenGui
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 8)

local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 30)
TopBar.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
TopBar.BorderSizePixel = 0
TopBar.Parent = Main
Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 8)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -10, 1, 0)
Title.Position = UDim2.new(0, 8, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "Evade"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 13
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TopBar

local Collapse = Instance.new("TextButton")
Collapse.Size = UDim2.new(0, 22, 0, 22)
Collapse.Position = UDim2.new(1, -26, 0, 4)
Collapse.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Collapse.Text = "-"
Collapse.TextColor3 = Color3.fromRGB(255, 255, 255)
Collapse.Font = Enum.Font.GothamBold
Collapse.TextSize = 14
Collapse.Parent = TopBar
Instance.new("UICorner", Collapse).CornerRadius = UDim.new(0, 4)

local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -12, 1, -36)
Content.Position = UDim2.new(0, 6, 0, 32)
Content.BackgroundTransparency = 1
Content.Parent = Main

local Layout = Instance.new("UIListLayout")
Layout.Padding = UDim.new(0, 4)
Layout.SortOrder = Enum.SortOrder.LayoutOrder
Layout.Parent = Content

local function AddToggle(text, callback)
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, 0, 0, 28)
    container.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    container.Parent = Content
    Instance.new("UICorner", container).CornerRadius = UDim.new(0, 4)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -45, 1, 0)
    label.Position = UDim2.new(0, 6, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.Font = Enum.Font.GothamSemibold
    label.TextSize = 11
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = container

    local toggleBtn = Instance.new("TextButton")
    toggleBtn.Size = UDim2.new(0, 26, 0, 14)
    toggleBtn.Position = UDim2.new(1, -32, 0.5, -7)
    toggleBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    toggleBtn.Text = ""
    toggleBtn.Parent = container
    Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(1, 0)

    local circle = Instance.new("Frame")
    circle.Size = UDim2.new(0, 10, 0, 10)
    circle.Position = UDim2.new(0, 2, 0.5, -5)
    circle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    circle.Parent = toggleBtn
    Instance.new("UICorner", circle).CornerRadius = UDim.new(1, 0)

    local state = false
    toggleBtn.MouseButton1Click:Connect(function()
        state = not state
        game:GetService("TweenService"):Create(toggleBtn, TweenInfo.new(0.2), {BackgroundColor3 = state and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(40, 40, 40)}):Play()
        game:GetService("TweenService"):Create(circle, TweenInfo.new(0.2), {
            Position = state and UDim2.new(1, -12, 0.5, -5) or UDim2.new(0, 2, 0.5, -5),
            BackgroundColor3 = state and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(255, 255, 255)
        }):Play()
        if callback then callback(state) end
    end)
end

-- Auto Revive
local autoRevive = false
local reviveConn = nil

local function GetDownedPlayer()
    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character then
            local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
            if hrp and plr.Character:GetAttribute("Downed") then
                return plr
            end
        end
    end
    return nil
end

AddToggle("Auto Revive", function(state)
    autoRevive = state
    if state then
        reviveConn = RunService.Heartbeat:Connect(function()
            if not autoRevive then return end
            local target = GetDownedPlayer()
            if target and LocalPlayer.Character then
                local myHrp = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                local targetHrp = target.Character:FindFirstChild("HumanoidRootPart")
                if myHrp and targetHrp then
                    myHrp.CFrame = CFrame.new(targetHrp.Position + Vector3.new(0, 3, 0))
                    pcall(function()
                        game:GetService("ReplicatedStorage").Events.Character.Interact:FireServer("Revive", true, tostring(target))
                    end)
                end
            end
        end)
    else
        if reviveConn then reviveConn:Disconnect() reviveConn = nil end
    end
end)

-- Nextbot ESP
local nextbotESP = false
local espHighlights = {}

AddToggle("Nextbot ESP", function(state)
    nextbotESP = state
    if state then
        for _, obj in ipairs(Workspace:GetDescendants()) do
            if obj:IsA("Model") and obj:FindFirstChildOfClass("Humanoid") and not Players:GetPlayerFromCharacter(obj) then
                if not espHighlights[obj] then
                    local hl = Instance.new("Highlight")
                    hl.Adornee = obj
                    hl.FillColor = Color3.fromRGB(255, 0, 0)
                    hl.FillTransparency = 0.5
                    hl.OutlineColor = Color3.new(1, 1, 1)
                    hl.Parent = obj
                    espHighlights[obj] = hl
                end
            end
        end
    else
        for obj, hl in pairs(espHighlights) do
            if hl then hl:Destroy() end
            espHighlights[obj] = nil
        end
    end
end)

-- ESP Players
local playerESP = false
local playerHighlights = {}

local function createPlayerESP(plr)
    if plr == LocalPlayer or not plr.Character then return end
    if playerHighlights[plr] then playerHighlights[plr]:Destroy() end
    local hl = Instance.new("Highlight")
    hl.Adornee = plr.Character
    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    hl.FillColor = Color3.fromRGB(0, 255, 0)
    hl.FillTransparency = 0.5
    hl.OutlineColor = Color3.fromRGB(255, 255, 255)
    hl.OutlineTransparency = 0
    hl.Parent = plr.Character
    playerHighlights[plr] = hl
end

AddToggle("ESP Players", function(state)
    playerESP = state
    if state then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                createPlayerESP(p)
            end
        end
    else
        for _, hl in pairs(playerHighlights) do
            if hl then hl:Destroy() end
        end
        playerHighlights = {}
    end
end)

Players.PlayerAdded:Connect(function(plr)
    plr.CharacterAdded:Connect(function()
        task.wait(0.5)
        if playerESP then createPlayerESP(plr) end
    end)
end)

Players.PlayerRemoving:Connect(function(plr)
    if playerHighlights[plr] then
        playerHighlights[plr]:Destroy()
        playerHighlights[plr] = nil
    end
end)

task.spawn(function()
    while task.wait(1) do
        if playerESP then
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and p.Character and not playerHighlights[p] then
                    createPlayerESP(p)
                end
            end
        end
    end
end)

-- Auto Farm
local autoFarm = false
local farmConn = nil
local originalPos = nil

AddToggle("Auto Farm", function(state)
    autoFarm = state
    if state then
        local char = LocalPlayer.Character
        if not char then return end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        originalPos = hrp.Position
        hrp.CFrame = CFrame.new(hrp.Position + Vector3.new(0, 500, 0))
        hrp.Anchored = true

        farmConn = RunService.Heartbeat:Connect(function()
            if not autoFarm then return end
            local c = LocalPlayer.Character
            if not c then return end
            local root = c:FindFirstChild("HumanoidRootPart")
            if root then
                root.CFrame = CFrame.new(root.Position.X, 500, root.Position.Z)
                root.Anchored = true
                root.CanCollide = false
            end
        end)
    else
        if farmConn then farmConn:Disconnect() farmConn = nil end
        local char = LocalPlayer.Character
        if char then
            local hrp = char:FindFirstChild("HumanoidRootPart")
            if hrp then
                hrp.Anchored = false
                hrp.CanCollide = true
                if originalPos then
                    hrp.CFrame = CFrame.new(originalPos + Vector3.new(0, 5, 0))
                end
            end
        end
    end
end)

-- Anti-AFK
local antiAfk = false
local antiAfkConn = nil

AddToggle("Anti-AFK", function(state)
    antiAfk = state
    if state then
        antiAfkConn = LocalPlayer.Idled:Connect(function()
            if not antiAfk then return end
            local vu = game:GetService("VirtualUser")
            vu:CaptureController()
            vu:ClickButton2(Vector2.new())
        end)
    else
        if antiAfkConn then antiAfkConn:Disconnect() antiAfkConn = nil end
    end
end)

local isCollapsed = false
Collapse.MouseButton1Click:Connect(function()
    isCollapsed = not isCollapsed
    if isCollapsed then
        Main.Size = UDim2.new(0, 220, 0, 30)
        Content.Visible = false
        Collapse.Text = "+"
    else
        Main.Size = UDim2.new(0, 220, 0, 290)
        Content.Visible = true
        Collapse.Text = "-"
    end
end)
