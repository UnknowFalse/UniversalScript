local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")

if game.CoreGui:FindFirstChild("VD_Menu") then
    game.CoreGui.VD_Menu:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "VD_Menu"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game.CoreGui

local Frame = Instance.new("Frame")
Frame.Name = "MainFrame"
Frame.Size = UDim2.new(0, 220, 0, 260)
Frame.Position = UDim2.new(0, 20, 0, 100)
Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Frame.BorderSizePixel = 0
Frame.Active = true
Frame.Parent = ScreenGui
Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 8)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -32, 0, 28)
Title.Position = UDim2.new(0, 8, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "Violence District"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 13
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Frame

local CollapseBtn = Instance.new("TextButton")
CollapseBtn.Size = UDim2.new(0, 22, 0, 22)
CollapseBtn.Position = UDim2.new(1, -26, 0, 3)
CollapseBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
CollapseBtn.Text = "-"
CollapseBtn.TextColor3 = Color3.new(1, 1, 1)
CollapseBtn.Font = Enum.Font.GothamBold
CollapseBtn.TextSize = 14
CollapseBtn.BorderSizePixel = 0
CollapseBtn.Parent = Frame
Instance.new("UICorner", CollapseBtn).CornerRadius = UDim.new(0, 4)

local TabBar = Instance.new("Frame")
TabBar.Size = UDim2.new(1, -12, 0, 26)
TabBar.Position = UDim2.new(0, 6, 0, 30)
TabBar.BackgroundTransparency = 1
TabBar.Parent = Frame

local TabLayout = Instance.new("UIListLayout")
TabLayout.FillDirection = Enum.FillDirection.Horizontal
TabLayout.Padding = UDim.new(0, 4)
TabLayout.Parent = TabBar

local MainTab = Instance.new("TextButton")
MainTab.Size = UDim2.new(0.5, -2, 1, 0)
MainTab.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
MainTab.Text = "Main"
MainTab.TextColor3 = Color3.new(1, 1, 1)
MainTab.Font = Enum.Font.GothamBold
MainTab.TextSize = 11
MainTab.BorderSizePixel = 0
MainTab.Parent = TabBar
Instance.new("UICorner", MainTab).CornerRadius = UDim.new(0, 5)

local KillerTab = Instance.new("TextButton")
KillerTab.Size = UDim2.new(0.5, -2, 1, 0)
KillerTab.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
KillerTab.Text = "Killer"
KillerTab.TextColor3 = Color3.new(1, 1, 1)
KillerTab.Font = Enum.Font.GothamBold
KillerTab.TextSize = 11
KillerTab.BorderSizePixel = 0
KillerTab.Parent = TabBar
Instance.new("UICorner", KillerTab).CornerRadius = UDim.new(0, 5)

local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -12, 1, -64)
Content.Position = UDim2.new(0, 6, 0, 60)
Content.BackgroundTransparency = 1
Content.Parent = Frame

local function makeScroll()
    local sf = Instance.new("ScrollingFrame")
    sf.Size = UDim2.new(1, 0, 1, 0)
    sf.BackgroundTransparency = 1
    sf.BorderSizePixel = 0
    sf.ScrollBarThickness = 4
    sf.CanvasSize = UDim2.new(0, 0, 0, 0)
    sf.AutomaticCanvasSize = Enum.AutomaticSize.Y
    sf.Parent = Content
    local lay = Instance.new("UIListLayout")
    lay.Padding = UDim.new(0, 5)
    lay.SortOrder = Enum.SortOrder.LayoutOrder
    lay.Parent = sf
    return sf
end

local MainPage = makeScroll()
local KillerPage = makeScroll()
KillerPage.Visible = false

local function switchTab(tab)
    if tab == "Main" then
        MainPage.Visible = true
        KillerPage.Visible = false
        MainTab.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
        KillerTab.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    else
        MainPage.Visible = false
        KillerPage.Visible = true
        MainTab.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        KillerTab.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    end
end

MainTab.MouseButton1Click:Connect(function() switchTab("Main") end)
KillerTab.MouseButton1Click:Connect(function() switchTab("Killer") end)

local function addButton(parent, text, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -6, 0, 26)
    btn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    btn.Text = text
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 11
    btn.BorderSizePixel = 0
    btn.Parent = parent
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)
    btn.MouseButton1Click:Connect(function()
        if callback then pcall(callback, btn) end
    end)
    return btn
end

local autoSkillCheck = false
local skillCheckConn = nil

local function startSkillCheck()
    local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui", 10)
    if not PlayerGui then return end

    skillCheckConn = RunService.Heartbeat:Connect(function()
        if not autoSkillCheck then return end

        local CheckGui = PlayerGui:FindFirstChild("SkillCheckPromptGui")
        if not CheckGui then return end
        local Check = CheckGui:FindFirstChild("Check")
        if not Check or not Check.Visible then return end

        local Line = Check:FindFirstChild("Line")
        local Goal = Check:FindFirstChild("Goal")
        if not Line or not Goal then return end

        local lr = Line.Rotation % 360
        local gr = Goal.Rotation % 360
        local gs = (gr + 102) % 360
        local ge = (gr + 116) % 360

        local inZone
        if gs > ge then
            inZone = (lr >= gs or lr <= ge)
        else
            inZone = (lr >= gs and lr <= ge)
        end

        if inZone then
            VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
            VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
            task.wait(0.08)
        end
    end)
end

addButton(MainPage, "Perfect Skill Check: OFF", function(btn)
    autoSkillCheck = not autoSkillCheck
    btn.Text = "Perfect Skill Check: " .. (autoSkillCheck and "ON" or "OFF")
    btn.BackgroundColor3 = autoSkillCheck and Color3.fromRGB(0, 120, 0) or Color3.fromRGB(30, 30, 30)

    if autoSkillCheck then
        if skillCheckConn then skillCheckConn:Disconnect() end
        startSkillCheck()
    else
        if skillCheckConn then
            skillCheckConn:Disconnect()
            skillCheckConn = nil
        end
    end
end)

local espEnabled = false
local espHighlights = {}

local function isKiller(plr)
    if plr.Team then
        local tn = plr.Team.Name:lower()
        if tn:find("killer") or tn:find("убийц") then
            return true
        end
    end
    for _, attr in ipairs({"Role", "IsKiller", "Type", "Team"}) do
        local v = plr:GetAttribute(attr)
        if v ~= nil then
            local s = tostring(v):lower()
            if s:find("killer") or s:find("убийц") or v == true then
                return true
            end
        end
    end
    return false
end

local function applyESP(plr)
    if plr == Players.LocalPlayer then return end
    local char = plr.Character
    if not char then return end

    if espHighlights[plr] then
        espHighlights[plr]:Destroy()
    end

    local color = isKiller(plr)
        and Color3.fromRGB(255, 50, 50)
        or  Color3.fromRGB(0, 255, 100)

    local hl = Instance.new("Highlight")
    hl.Adornee = char
    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    hl.FillColor = color
    hl.FillTransparency = 0.7
    hl.OutlineColor = color
    hl.OutlineTransparency = 0
    hl.Parent = char
    espHighlights[plr] = hl
end

local function refreshESP()
    if not espEnabled then return end
    for _, p in ipairs(Players:GetPlayers()) do
        applyESP(p)
    end
end

local function clearESP()
    for _, hl in pairs(espHighlights) do
        if hl then hl:Destroy() end
    end
    espHighlights = {}
end

Players.PlayerAdded:Connect(function(plr)
    plr.CharacterAdded:Connect(function()
        task.wait(0.5)
        if espEnabled then applyESP(plr) end
    end)
end)

Players.PlayerRemoving:Connect(function(plr)
    if espHighlights[plr] then
        espHighlights[plr]:Destroy()
        espHighlights[plr] = nil
    end
end)

task.spawn(function()
    while task.wait(2) do
        if espEnabled then refreshESP() end
    end
end)

addButton(MainPage, "ESP (Killer Red / Players Green): OFF", function(btn)
    espEnabled = not espEnabled
    btn.Text = "ESP (Killer Red / Players Green): " .. (espEnabled and "ON" or "OFF")
    btn.BackgroundColor3 = espEnabled and Color3.fromRGB(0, 120, 0) or Color3.fromRGB(30, 30, 30)
    if espEnabled then
        refreshESP()
    else
        clearESP()
    end
end)

local genESPEnabled = false
local genHighlights = {}

local function isGenerator(obj)
    local name = obj.Name:lower()
    if name:find("generator") or name:find("gen") or name:find("gens") then
        return true
    end
    local prompt = obj:FindFirstChildOfClass("ProximityPrompt")
    if prompt then
        local action = prompt.ActionText:lower()
        if action:find("repair") or action:find("fix") or action:find("generator") then
            return true
        end
    end
    return false
end

local function applyGenESP()
    if not genESPEnabled then return end
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("BasePart") and isGenerator(obj) then
            if not genHighlights[obj] then
                local hl = Instance.new("Highlight")
                hl.Adornee = obj
                hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                hl.FillColor = Color3.fromRGB(0, 200, 255)
                hl.FillTransparency = 0.7
                hl.OutlineColor = Color3.fromRGB(0, 200, 255)
                hl.OutlineTransparency = 0
                hl.Parent = obj
                genHighlights[obj] = hl
            end
        end
    end
end

local function clearGenESP()
    for _, hl in pairs(genHighlights) do
        if hl then hl:Destroy() end
    end
    genHighlights = {}
end

task.spawn(function()
    while task.wait(2) do
        if genESPEnabled then applyGenESP() end
    end
end)

addButton(MainPage, "Generator ESP: OFF", function(btn)
    genESPEnabled = not genESPEnabled
    btn.Text = "Generator ESP: " .. (genESPEnabled and "ON" or "OFF")
    btn.BackgroundColor3 = genESPEnabled and Color3.fromRGB(0, 120, 0) or Color3.fromRGB(30, 30, 30)
    if genESPEnabled then
        applyGenESP()
    else
        clearGenESP()
    end
end)

local dragging, dragStart, startPos

Title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = Frame.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
    or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        Frame.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)

local collapsed = false
CollapseBtn.MouseButton1Click:Connect(function()
    collapsed = not collapsed
    if collapsed then
        Frame.Size = UDim2.new(0, 220, 0, 28)
        TabBar.Visible = false
        Content.Visible = false
        CollapseBtn.Text = "+"
    else
        Frame.Size = UDim2.new(0, 220, 0, 260)
        TabBar.Visible = true
        Content.Visible = true
        CollapseBtn.Text = "-"
    end
end)

UserInputService.InputBegan:Connect(function(input, gpe)
    if gpe then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        ScreenGui.Enabled = not ScreenGui.Enabled
    end
end)
