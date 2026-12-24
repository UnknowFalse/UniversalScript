local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer

local old = game:GetService("CoreGui"):FindFirstChild("MyMenu")
if old then old:Destroy() end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "MyMenu"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.Parent = game:GetService("CoreGui")

-- ===== ГЛАВНАЯ ПАНЕЛЬ =====
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 420, 0, 320)
mainFrame.Position = UDim2.new(0, 50, 0, 100)
mainFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 20)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.ClipsDescendants = true
mainFrame.Parent = screenGui
Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 10)

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = Color3.fromRGB(40, 40, 45)
mainStroke.Thickness = 1
mainStroke.Parent = mainFrame

-- ===== ВЕРХНЯЯ ПАНЕЛЬ =====
local topBar = Instance.new("Frame")
topBar.Size = UDim2.new(1, 0, 0, 34)
topBar.BackgroundColor3 = Color3.fromRGB(24, 24, 27)
topBar.BorderSizePixel = 0
topBar.Parent = mainFrame
Instance.new("UICorner", topBar).CornerRadius = UDim.new(0, 10)

local logo = Instance.new("TextLabel")
logo.Size = UDim2.new(0, 26, 0, 26)
logo.Position = UDim2.new(0, 8, 0, 4)
logo.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
logo.Text = "≡"
logo.TextColor3 = Color3.fromRGB(200, 200, 205)
logo.Font = Enum.Font.GothamBold
logo.TextSize = 14
logo.Parent = topBar
Instance.new("UICorner", logo).CornerRadius = UDim.new(0, 5)

local tabsFrame = Instance.new("Frame")
tabsFrame.Size = UDim2.new(1, -120, 0, 26)
tabsFrame.Position = UDim2.new(0, 40, 0, 4)
tabsFrame.BackgroundTransparency = 1
tabsFrame.Parent = topBar

local tabsLayout = Instance.new("UIListLayout")
tabsLayout.FillDirection = Enum.FillDirection.Horizontal
tabsLayout.SortOrder = Enum.SortOrder.LayoutOrder
tabsLayout.Padding = UDim.new(0, 4)
tabsLayout.VerticalAlignment = Enum.VerticalAlignment.Center
tabsLayout.Parent = tabsFrame

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 24, 0, 24)
closeBtn.Position = UDim2.new(1, -30, 0, 5)
closeBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
closeBtn.Text = "×"
closeBtn.TextColor3 = Color3.fromRGB(220, 220, 225)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 14
closeBtn.BorderSizePixel = 0
closeBtn.Parent = topBar
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 5)

local collapseBtn = Instance.new("TextButton")
collapseBtn.Size = UDim2.new(0, 24, 0, 24)
collapseBtn.Position = UDim2.new(1, -58, 0, 5)
collapseBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
collapseBtn.Text = "-"
collapseBtn.TextColor3 = Color3.fromRGB(220, 220, 225)
collapseBtn.Font = Enum.Font.GothamBold
collapseBtn.TextSize = 14
collapseBtn.BorderSizePixel = 0
collapseBtn.Parent = topBar
Instance.new("UICorner", collapseBtn).CornerRadius = UDim.new(0, 5)

local searchBtn = Instance.new("TextButton")
searchBtn.Size = UDim2.new(0, 24, 0, 24)
searchBtn.Position = UDim2.new(1, -86, 0, 5)
searchBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
searchBtn.Text = "⌕"
searchBtn.TextColor3 = Color3.fromRGB(220, 220, 225)
searchBtn.Font = Enum.Font.GothamBold
searchBtn.TextSize = 14
searchBtn.BorderSizePixel = 0
searchBtn.Parent = topBar
Instance.new("UICorner", searchBtn).CornerRadius = UDim.new(0, 5)

-- ===== КОНТЕНТ =====
local contentFrame = Instance.new("Frame")
contentFrame.Size = UDim2.new(1, -16, 1, -84)
contentFrame.Position = UDim2.new(0, 8, 0, 40)
contentFrame.BackgroundTransparency = 1
contentFrame.Parent = mainFrame

-- ===== НИЖНЯЯ СТАТУС-ПАНЕЛЬ =====
local bottomBar = Instance.new("Frame")
bottomBar.Size = UDim2.new(1, -16, 0, 38)
bottomBar.Position = UDim2.new(0, 8, 1, -44)
bottomBar.BackgroundColor3 = Color3.fromRGB(24, 24, 27)
bottomBar.BorderSizePixel = 0
bottomBar.Parent = mainFrame
Instance.new("UICorner", bottomBar).CornerRadius = UDim.new(0, 6)

local userIcon = Instance.new("Frame")
userIcon.Size = UDim2.new(0, 24, 0, 24)
userIcon.Position = UDim2.new(0, 6, 0.5, -12)
userIcon.BackgroundColor3 = Color3.fromRGB(80, 160, 90)
userIcon.Parent = bottomBar
Instance.new("UICorner", userIcon).CornerRadius = UDim.new(1, 0)

local userName = Instance.new("TextLabel")
userName.Size = UDim2.new(0, 140, 0, 16)
userName.Position = UDim2.new(0, 36, 0, 2)
userName.BackgroundTransparency = 1
userName.Text = LocalPlayer.DisplayName
userName.TextColor3 = Color3.fromRGB(230, 230, 235)
userName.Font = Enum.Font.GothamBold
userName.TextSize = 10
userName.TextXAlignment = Enum.TextXAlignment.Left
userName.Parent = bottomBar

local userStatus = Instance.new("TextLabel")
userStatus.Size = UDim2.new(0, 140, 0, 14)
userStatus.Position = UDim2.new(0, 36, 0, 18)
userStatus.BackgroundTransparency = 1
userStatus.Text = "● Premium User"
userStatus.TextColor3 = Color3.fromRGB(120, 200, 130)
userStatus.Font = Enum.Font.Gotham
userStatus.TextSize = 9
userStatus.TextXAlignment = Enum.TextXAlignment.Left
userStatus.Parent = bottomBar

local function statusLabel(x, title, value, color)
    local t = Instance.new("TextLabel")
    t.Size = UDim2.new(0, 70, 0, 12)
    t.Position = UDim2.new(1, x, 0, 4)
    t.BackgroundTransparency = 1
    t.Text = title
    t.TextColor3 = Color3.fromRGB(110, 110, 115)
    t.Font = Enum.Font.Gotham
    t.TextSize = 8
    t.Parent = bottomBar

    local v = Instance.new("TextLabel")
    v.Size = UDim2.new(0, 70, 0, 14)
    v.Position = UDim2.new(1, x, 0, 18)
    v.BackgroundTransparency = 1
    v.Text = value
    v.TextColor3 = color or Color3.fromRGB(200, 200, 205)
    v.Font = Enum.Font.GothamBold
    v.TextSize = 9
    v.Parent = bottomBar
end

statusLabel(-230, "PARСH STATUS", "● Active", Color3.fromRGB(120, 200, 130))
statusLabel(-160, "EXPIRES", "12/21/2069")
statusLabel(-90, "SESSION", "00:10:56")

-- ===== ВКЛАДКИ =====
local pages = {}
local tabButtons = {}

local function ShowPage(name)
    for n, page in pairs(pages) do
        page.Visible = (n == name)
    end
    for n, btn in pairs(tabButtons) do
        if n == name then
            btn.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
            btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        else
            btn.BackgroundColor3 = Color3.fromRGB(24, 24, 27)
            btn.TextColor3 = Color3.fromRGB(140, 140, 145)
        end
    end
end

local function AddTab(name)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 70, 0, 22)
    btn.BackgroundColor3 = Color3.fromRGB(24, 24, 27)
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(140, 140, 145)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 10
    btn.BorderSizePixel = 0
    btn.Parent = tabsFrame
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)
    tabButtons[name] = btn

    local page = Instance.new("ScrollingFrame")
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 2
    page.ScrollBarImageColor3 = Color3.fromRGB(60, 60, 65)
    page.CanvasSize = UDim2.new(0, 0, 0, 0)
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.Visible = false
    page.Parent = contentFrame

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 4)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = page

    pages[name] = page

    btn.MouseButton1Click:Connect(function()
        ShowPage(name)
    end)

    return page
end

-- ===== ТОГГЛ =====
local function AddToggle(page, text, defaultState, callback)
    local state = defaultState or false
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, -6, 0, 34)
    container.BackgroundColor3 = Color3.fromRGB(24, 24, 27)
    container.BorderSizePixel = 0
    container.Parent = page
    Instance.new("UICorner", container).CornerRadius = UDim.new(0, 6)

    local dot = Instance.new("Frame")
    dot.Size = UDim2.new(0, 6, 0, 6)
    dot.Position = UDim2.new(0, 8, 0.5, -3)
    dot.BackgroundColor3 = Color3.fromRGB(80, 80, 85)
    dot.Parent = container
    Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -70, 0, 16)
    label.Position = UDim2.new(0, 20, 0, 2)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(230, 230, 235)
    label.Font = Enum.Font.GothamSemibold
    label.TextSize = 10
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = container

    local sub = Instance.new("TextLabel")
    sub.Size = UDim2.new(1, -70, 0, 12)
    sub.Position = UDim2.new(0, 20, 0, 18)
    sub.BackgroundTransparency = 1
    sub.Text = "HOLD MODE  SHOW UI"
    sub.TextColor3 = Color3.fromRGB(100, 100, 105)
    sub.Font = Enum.Font.Gotham
    sub.TextSize = 8
    sub.TextXAlignment = Enum.TextXAlignment.Left
    sub.Parent = container

    local toggleBtn = Instance.new("TextButton")
    toggleBtn.Size = UDim2.new(0, 30, 0, 16)
    toggleBtn.Position = UDim2.new(1, -38, 0.5, -8)
    toggleBtn.BackgroundColor3 = state and Color3.fromRGB(90, 160, 100) or Color3.fromRGB(40, 40, 45)
    toggleBtn.Text = ""
    toggleBtn.BorderSizePixel = 0
    toggleBtn.Parent = container
    Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(1, 0)

    local circle = Instance.new("Frame")
    circle.Size = UDim2.new(0, 12, 0, 12)
    circle.Position = state and UDim2.new(1, -14, 0.5, -6) or UDim2.new(0, 2, 0.5, -6)
    circle.BackgroundColor3 = Color3.fromRGB(240, 240, 240)
    circle.Parent = toggleBtn
    Instance.new("UICorner", circle).CornerRadius = UDim.new(1, 0)

    toggleBtn.MouseButton1Click:Connect(function()
        state = not state
        TweenService:Create(toggleBtn, TweenInfo.new(0.15), {
            BackgroundColor3 = state and Color3.fromRGB(90, 160, 100) or Color3.fromRGB(40, 40, 45)
        }):Play()
        TweenService:Create(circle, TweenInfo.new(0.15), {
            Position = state and UDim2.new(1, -14, 0.5, -6) or UDim2.new(0, 2, 0.5, -6)
        }):Play()
        dot.BackgroundColor3 = state and Color3.fromRGB(90, 200, 110) or Color3.fromRGB(80, 80, 85)
        if callback then callback(state) end
    end)
end

-- ===== СЛАЙДЕР =====
local function AddSlider(page, text, min, max, default, callback)
    local value = default or min
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, -6, 0, 46)
    container.BackgroundColor3 = Color3.fromRGB(24, 24, 27)
    container.BorderSizePixel = 0
    container.Parent = page
    Instance.new("UICorner", container).CornerRadius = UDim.new(0, 6)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -60, 0, 14)
    label.Position = UDim2.new(0, 8, 0, 4)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(230, 230, 235)
    label.Font = Enum.Font.GothamSemibold
    label.TextSize = 10
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = container

    local valLabel = Instance.new("TextLabel")
    valLabel.Size = UDim2.new(0, 50, 0, 14)
    valLabel.Position = UDim2.new(1, -56, 0, 4)
    valLabel.BackgroundTransparency = 1
    valLabel.Text = tostring(value)
    valLabel.TextColor3 = Color3.fromRGB(160, 160, 165)
    valLabel.Font = Enum.Font.GothamBold
    valLabel.TextSize = 10
    valLabel.TextXAlignment = Enum.TextXAlignment.Right
    valLabel.Parent = container

    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(1, -16, 0, 4)
    bar.Position = UDim2.new(0, 8, 0, 28)
    bar.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
    bar.BorderSizePixel = 0
    bar.Parent = container
    Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)

    local fill = Instance.new("Frame")
    fill.Size = UDim2.new((value - min) / (max - min), 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(220, 220, 225)
    fill.BorderSizePixel = 0
    fill.Parent = bar
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 10, 0, 10)
    knob.Position = UDim2.new((value - min) / (max - min), -5, 0.5, -5)
    knob.BackgroundColor3 = Color3.fromRGB(240, 240, 240)
    knob.BorderSizePixel = 0
    knob.Parent = bar
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local dragging = false
    local function update(input)
        local relX = math.clamp((input.Position.X - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
        local val = math.floor(min + (max - min) * relX + 0.5)
        fill.Size = UDim2.new(relX, 0, 1, 0)
        knob.Position = UDim2.new(relX, -5, 0.5, -5)
        valLabel.Text = tostring(val)
        value = val
        if callback then callback(val) end
    end

    bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            update(input)
        end
    end)
    knob.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            update(input)
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

-- ===== КНОПКА =====
local function AddButton(page, text, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -6, 0, 30)
    btn.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(230, 230, 235)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 10
    btn.BorderSizePixel = 0
    btn.Parent = page
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    btn.MouseEnter:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.12), {BackgroundColor3 = Color3.fromRGB(50, 50, 56)}):Play()
    end)
    btn.MouseLeave:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.12), {BackgroundColor3 = Color3.fromRGB(35, 35, 40)}):Play()
    end)
    btn.MouseButton1Click:Connect(function()
        if callback then callback() end
    end)
end

-- ===== ВКЛАДКИ =====
local MainPage = AddTab("Main")
local VisualPage = AddTab("Visual")
local HelpPage = AddTab("Help")
local GameHubPage = AddTab("Game Hub")

-- ===== ФУНКЦИИ (без изменений) =====

local noclipEnabled = false
local noclipConn = nil

local function StartNoclip()
    if noclipConn then return end
    noclipConn = RunService.Stepped:Connect(function()
        if not noclipEnabled then return end
        local char = LocalPlayer.Character
        if not char then return end
        for _, part in ipairs(char:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end)
end

local function StopNoclip()
    if noclipConn then
        noclipConn:Disconnect()
        noclipConn = nil
    end
    local char = LocalPlayer.Character
    if char then
        for _, part in ipairs(char:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = true
            end
        end
    end
end

AddToggle(MainPage, "Noclip", false, function(state)
    noclipEnabled = state
    if state then StartNoclip() else StopNoclip() end
end)

local speedEnabled = false
local speedValue = 16

local function ApplySpeed()
    local char = LocalPlayer.Character
    if char then
        local humanoid = char:FindFirstChildOfClass("Humanoid")
        if humanoid then
            humanoid.WalkSpeed = speedEnabled and speedValue or 16
        end
    end
end

AddToggle(MainPage, "Speed", false, function(state)
    speedEnabled = state
    ApplySpeed()
end)

AddSlider(MainPage, "Speed Value", 16, 200, 16, function(val)
    speedValue = val
    if speedEnabled then ApplySpeed() end
end)

local jumpPowerEnabled = false
local jumpPowerValue = 50

AddToggle(MainPage, "JumpPower", false, function(state)
    jumpPowerEnabled = state
    local char = LocalPlayer.Character
    if char then
        local humanoid = char:FindFirstChildOfClass("Humanoid")
        if humanoid then
            humanoid.UseJumpPower = true
            humanoid.JumpPower = state and jumpPowerValue or 50
        end
    end
end)

AddSlider(MainPage, "JumpPower Value", 50, 300, 50, function(val)
    jumpPowerValue = val
    if jumpPowerEnabled then
        local char = LocalPlayer.Character
        if char then
            local humanoid = char:FindFirstChildOfClass("Humanoid")
            if humanoid then
                humanoid.UseJumpPower = true
                humanoid.JumpPower = val
            end
        end
    end
end)

local hitboxEnabled = false
local hitboxSize = 1
local hitboxConn = nil
local hitboxOriginalSizes = {}

local function ApplyHitbox()
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character then
            local head = plr.Character:FindFirstChild("Head")
            if head then
                if not hitboxOriginalSizes[head] then
                    hitboxOriginalSizes[head] = head.Size
                end
                head.Size = hitboxOriginalSizes[head] * hitboxSize
            end
        end
    end
end

local function ResetHitbox()
    for part, size in pairs(hitboxOriginalSizes) do
        if part and part.Parent then
            part.Size = size
        end
    end
    hitboxOriginalSizes = {}
end

AddToggle(MainPage, "Hitbox Head", false, function(state)
    hitboxEnabled = state
    if state then
        if hitboxConn then hitboxConn:Disconnect() end
        hitboxConn = RunService.Heartbeat:Connect(function()
            if hitboxEnabled then ApplyHitbox() end
        end)
    else
        if hitboxConn then
            hitboxConn:Disconnect()
            hitboxConn = nil
        end
        ResetHitbox()
    end
end)

AddSlider(MainPage, "Hitbox Size", 1, 10, 1, function(val)
    hitboxSize = val
    if hitboxEnabled then
        ResetHitbox()
        ApplyHitbox()
    end
end)

local spinEnabled = false
local spinSpeed = 10
local spinConn = nil

local function StartSpin()
    if spinConn then return end
    spinConn = RunService.RenderStepped:Connect(function()
        if not spinEnabled then return end
        local char = LocalPlayer.Character
        if char then
            local hrp = char:FindFirstChild("HumanoidRootPart")
            if hrp then
                hrp.CFrame = hrp.CFrame * CFrame.Angles(0, math.rad(spinSpeed), 0)
            end
        end
    end)
end

local function StopSpin()
    if spinConn then
        spinConn:Disconnect()
        spinConn = nil
    end
end

AddToggle(MainPage, "Spin", false, function(state)
    spinEnabled = state
    if state then StartSpin() else StopSpin() end
end)

AddSlider(MainPage, "Spin Speed", 1, 100, 10, function(val)
    spinSpeed = val
end)

AddButton(MainPage, "Aimbot", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/0kxUNS24"))()
end)

AddButton(MainPage, "Invisible", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/3Rnd9rHf"))()
end)

AddButton(MainPage, "Touch Fling", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/LgZwZ7ZB", true))()
end)

local tornadoInfo = Instance.new("TextLabel")
tornadoInfo.Size = UDim2.new(1, -6, 0, 28)
tornadoInfo.BackgroundColor3 = Color3.fromRGB(24, 24, 27)
tornadoInfo.Text = "Tornado (works only in games with unanchored parts)"
tornadoInfo.TextColor3 = Color3.fromRGB(255, 200, 80)
tornadoInfo.Font = Enum.Font.GothamSemibold
tornadoInfo.TextSize = 9
tornadoInfo.TextWrapped = true
tornadoInfo.Parent = MainPage
Instance.new("UICorner", tornadoInfo).CornerRadius = UDim.new(0, 6)

AddButton(MainPage, "Tornado", function()
    loadstring(game:HttpGet("https://www.pastefy.app/VqzqWVsU/raw"))()
end)

AddButton(MainPage, "Hug Tool R6", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/ECCSco/ECCS-V3/refs/heads/main/Hug%20Tool%20R6"))("Copyright SHON ECCS Co")
end)

local origLighting = {
    Ambient = Lighting.Ambient,
    OutdoorAmbient = Lighting.OutdoorAmbient,
    Brightness = Lighting.Brightness,
    ClockTime = Lighting.ClockTime,
    GlobalShadows = Lighting.GlobalShadows,
    FogEnd = Lighting.FogEnd,
    FogStart = Lighting.FogStart,
    FogColor = Lighting.FogColor
}

AddToggle(VisualPage, "Fullbright", false, function(state)
    if state then
        Lighting.Ambient = Color3.fromRGB(255, 255, 255)
        Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
        Lighting.Brightness = 2
        Lighting.ClockTime = 12
        Lighting.GlobalShadows = false
        Lighting.FogEnd = 100000
        Lighting.FogStart = 0
    else
        Lighting.Ambient = origLighting.Ambient
        Lighting.OutdoorAmbient = origLighting.OutdoorAmbient
        Lighting.Brightness = origLighting.Brightness
        Lighting.ClockTime = origLighting.ClockTime
        Lighting.GlobalShadows = origLighting.GlobalShadows
        Lighting.FogEnd = origLighting.FogEnd
        Lighting.FogStart = origLighting.FogStart
    end
end)

AddToggle(VisualPage, "No Fog", false, function(state)
    if state then
        Lighting.FogEnd = 1000000
        Lighting.FogStart = 0
        Lighting.FogColor = Color3.fromRGB(255, 255, 255)
    else
        Lighting.FogEnd = origLighting.FogEnd
        Lighting.FogStart = origLighting.FogStart
        Lighting.FogColor = origLighting.FogColor
    end
end)

AddToggle(VisualPage, "No Shadows", false, function(state)
    if state then
        Lighting.GlobalShadows = false
        Lighting.ShadowSoftness = 0
    else
        Lighting.GlobalShadows = origLighting.GlobalShadows
    end
end)

local espEnabled = false
local espHighlights = {}

local function createESP(plr)
    if plr == LocalPlayer or not plr.Character then return end
    if espHighlights[plr] then espHighlights[plr]:Destroy() end

    local hl = Instance.new("Highlight")
    hl.Adornee = plr.Character
    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    hl.FillColor = Color3.fromRGB(255, 0, 0)
    hl.FillTransparency = 0.5
    hl.OutlineColor = Color3.fromRGB(255, 255, 255)
    hl.OutlineTransparency = 0
    hl.Parent = plr.Character
    espHighlights[plr] = hl
end

local function removeESP(plr)
    if espHighlights[plr] then
        espHighlights[plr]:Destroy()
        espHighlights[plr] = nil
    end
end

local function refreshESP()
    if not espEnabled then return end
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            createESP(p)
        end
    end
end

AddToggle(VisualPage, "ESP Players", false, function(state)
    espEnabled = state
    if state then
        refreshESP()
    else
        for _, hl in pairs(espHighlights) do
            if hl then hl:Destroy() end
        end
        espHighlights = {}
    end
end)

local boxEspEnabled = false
local boxEspFrames = {}

local function createBoxESP(plr)
    if plr == LocalPlayer or not plr.Character then return end
    if boxEspFrames[plr] then boxEspFrames[plr]:Destroy() end

    local frame = Instance.new("Frame")
    frame.BackgroundTransparency = 1
    frame.BorderSizePixel = 0
    frame.Visible = true
    frame.Parent = screenGui

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(255, 0, 0)
    stroke.Thickness = 1.5
    stroke.Parent = frame

    boxEspFrames[plr] = frame
end

local function removeBoxESP(plr)
    if boxEspFrames[plr] then
        boxEspFrames[plr]:Destroy()
        boxEspFrames[plr] = nil
    end
end

RunService.RenderStepped:Connect(function()
    if not boxEspEnabled then return end
    local cam = workspace.CurrentCamera
    if not cam then return end

    for plr, frame in pairs(boxEspFrames) do
        local char = plr.Character
        if char then
            local hrp = char:FindFirstChild("HumanoidRootPart")
            local head = char:FindFirstChild("Head")
            if hrp and head then
                local hrpPos, hrpOnScreen = cam:WorldToViewportPoint(hrp.Position)
                local headPos, headOnScreen = cam:WorldToViewportPoint(head.Position + Vector3.new(0, 0.5, 0))

                if hrpOnScreen and headOnScreen then
                    local height = math.abs(headPos.Y - hrpPos.Y) * 2.5
                    local width = height * 0.6
                    frame.Size = UDim2.new(0, width, 0, height)
                    frame.Position = UDim2.new(0, hrpPos.X - width / 2, 0, headPos.Y - height * 0.1)
                    frame.Visible = true
                else
                    frame.Visible = false
                end
            else
                frame.Visible = false
            end
        else
            frame.Visible = false
        end
    end
end)

AddToggle(VisualPage, "Box ESP Player", false, function(state)
    boxEspEnabled = state
    if state then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                createBoxESP(p)
            end
        end
    else
        for _, f in pairs(boxEspFrames) do
            if f then f:Destroy() end
        end
        boxEspFrames = {}
    end
end)

local healthEspEnabled = false
local espHealthBars = {}

local function createHealthESP(plr)
    if plr == LocalPlayer or not plr.Character then return end
    local head = plr.Character:FindFirstChild("Head")
    if not head then return end
    if espHealthBars[plr] then espHealthBars[plr]:Destroy() end

    local billboard = Instance.new("BillboardGui")
    billboard.Adornee = head
    billboard.Size = UDim2.new(0, 100, 0, 20)
    billboard.StudsOffset = Vector3.new(0, 3, 0)
    billboard.AlwaysOnTop = true
    billboard.Parent = head

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextSize = 12
    label.Font = Enum.Font.GothamBold
    label.TextStrokeTransparency = 0.5
    label.Text = plr.Name
    label.Parent = billboard

    espHealthBars[plr] = billboard
end

AddToggle(VisualPage, "ESP Health Player", false, function(state)
    healthEspEnabled = state
    if state then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                createHealthESP(p)
            end
        end
    else
        for _, b in pairs(espHealthBars) do
            if b then b:Destroy() end
        end
        espHealthBars = {}
    end
end)

local tracersEnabled = false
local tracerLines = {}

local function updateTracers()
    local cam = workspace.CurrentCamera
    if not cam then return end
    local vp = cam.ViewportSize
    local centerX = vp.X / 2
    local bottomY = vp.Y

    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    for plr, line in pairs(tracerLines) do
        if not tracersEnabled then
            line.Visible = false
        else
            local pChar = plr.Character
            if pChar then
                local pHead = pChar:FindFirstChild("Head")
                if pHead then
                    local pos, onScreen = cam:WorldToViewportPoint(pHead.Position)
                    if onScreen then
                        line.From = Vector2.new(centerX, bottomY)
                        line.To = Vector2.new(pos.X, pos.Y)
                        line.Visible = true
                    else
                        line.Visible = false
                    end
                else
                    line.Visible = false
                end
            else
                line.Visible = false
            end
        end
    end
end

AddToggle(VisualPage, "Tracers", false, function(state)
    tracersEnabled = state
    if state then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer then
                if not tracerLines[p] then
                    local line = Drawing.new("Line")
                    line.Thickness = 1
                    line.Color = Color3.fromRGB(255, 0, 0)
                    line.Transparency = 1
                    line.Visible = true
                    tracerLines[p] = line
                end
            end
        end
    else
        for _, line in pairs(tracerLines) do
            line:Remove()
        end
        tracerLines = {}
    end
end)

Players.PlayerRemoving:Connect(function(plr)
    if tracerLines[plr] then
        tracerLines[plr]:Remove()
        tracerLines[plr] = nil
    end
end)

RunService.RenderStepped:Connect(function()
    if tracersEnabled then
        updateTracers()
    end
end)

Players.PlayerAdded:Connect(function(plr)
    plr.CharacterAdded:Connect(function()
        task.wait(0.5)
        if espEnabled then createESP(plr) end
        if healthEspEnabled then createHealthESP(plr) end
        if boxEspEnabled then createBoxESP(plr) end
    end)
end)

Players.PlayerRemoving:Connect(function(plr)
    removeESP(plr)
    removeBoxESP(plr)
end)

local npcEspEnabled = false
local npcEspHighlights = {}
local npcHealthBars = {}

local function createNpcESP(model)
    if not model:IsA("Model") then return end
    if npcEspHighlights[model] then return end
    if Players:GetPlayerFromCharacter(model) then return end
    local hum = model:FindFirstChildOfClass("Humanoid")
    if not hum then return end

    local hl = Instance.new("Highlight")
    hl.Adornee = model
    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    hl.FillColor = Color3.fromRGB(255, 140, 0)
    hl.FillTransparency = 0.5
    hl.OutlineColor = Color3.fromRGB(255, 255, 255)
    hl.OutlineTransparency = 0
    hl.Parent = model
    npcEspHighlights[model] = hl
end

local function createNpcHealthESP(model)
    if not model:IsA("Model") then return end
    if npcHealthBars[model] then return end
    if Players:GetPlayerFromCharacter(model) then return end
    local hum = model:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    local head = model:FindFirstChild("Head") or model.PrimaryPart
    if not head then return end

    local billboard = Instance.new("BillboardGui")
    billboard.Adornee = head
    billboard.Size = UDim2.new(0, 100, 0, 20)
    billboard.StudsOffset = Vector3.new(0, 3, 0)
    billboard.AlwaysOnTop = true
    billboard.Parent = head

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.TextColor3 = Color3.fromRGB(255, 180, 80)
    label.TextSize = 12
    label.Font = Enum.Font.GothamBold
    label.TextStrokeTransparency = 0.5
    label.Text = "[NPC] " .. model.Name
    label.Parent = billboard

    npcHealthBars[model] = billboard
end

local function removeNpcESP(model)
    if npcEspHighlights[model] then
        npcEspHighlights[model]:Destroy()
        npcEspHighlights[model] = nil
    end
    if npcHealthBars[model] then
        npcHealthBars[model]:Destroy()
        npcHealthBars[model] = nil
    end
end

local function scanNpcs()
    if not npcEspEnabled then return end
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("Model") and obj:FindFirstChildOfClass("Humanoid") then
            if not Players:GetPlayerFromCharacter(obj) then
                createNpcESP(obj)
            end
        end
    end
end

AddToggle(VisualPage, "NPC ESP", false, function(state)
    npcEspEnabled = state
    if state then
        scanNpcs()
    else
        for _, hl in pairs(npcEspHighlights) do
            if hl then hl:Destroy() end
        end
        npcEspHighlights = {}
    end
end)

local npcHealthEspEnabled = false

AddToggle(VisualPage, "ESP Health NPC", false, function(state)
    npcHealthEspEnabled = state
    if state then
        for _, obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("Model") and obj:FindFirstChildOfClass("Humanoid") and not Players:GetPlayerFromCharacter(obj) then
                createNpcHealthESP(obj)
            end
        end
    else
        for _, b in pairs(npcHealthBars) do
            if b then b:Destroy() end
        end
        npcHealthBars = {}
    end
end)

workspace.DescendantAdded:Connect(function(obj)
    if obj:IsA("Model") then
        task.wait(0.3)
        if obj.Parent and obj:FindFirstChildOfClass("Humanoid") and not Players:GetPlayerFromCharacter(obj) then
            if npcEspEnabled then createNpcESP(obj) end
            if npcHealthEspEnabled then createNpcHealthESP(obj) end
        end
    end
end)

workspace.DescendantRemoving:Connect(function(obj)
    if npcEspHighlights[obj] or npcHealthBars[obj] then
        removeNpcESP(obj)
    end
end)

local redHitboxEnabled = false
local redHitboxConn = nil
local redHitboxParts = {}

local function ApplyRedHitbox()
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character then
            local head = plr.Character:FindFirstChild("Head")
            if head then
                if not redHitboxParts[head] then
                    local box = Instance.new("BoxHandleAdornment")
                    box.Size = head.Size
                    box.Adornee = head
                    box.AlwaysOnTop = true
                    box.ZIndex = 5
                    box.Transparency = 0.5
                    box.Color3 = Color3.fromRGB(255, 0, 0)
                    box.Parent = head
                    redHitboxParts[head] = box
                else
                    redHitboxParts[head].Size = head.Size
                end
            end
        end
    end
end

local function ClearRedHitbox()
    for part, box in pairs(redHitboxParts) do
        if box then box:Destroy() end
        redHitboxParts[part] = nil
    end
end

AddToggle(VisualPage, "Hitbox Red", false, function(state)
    redHitboxEnabled = state
    if state then
        if redHitboxConn then redHitboxConn:Disconnect() end
        redHitboxConn = RunService.Heartbeat:Connect(function()
            if redHitboxEnabled then ApplyRedHitbox() end
        end)
    else
        if redHitboxConn then
            redHitboxConn:Disconnect()
            redHitboxConn = nil
        end
        ClearRedHitbox()
    end
end)

local xrayEnabled = false
local xrayConn = nil
local xrayOriginalTransparency = {}

local function ApplyXray()
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("BasePart") and obj.Transparency < 1 then
            if not xrayOriginalTransparency[obj] then
                xrayOriginalTransparency[obj] = obj.Transparency
            end
            obj.Transparency = 0.5
        end
    end
end

local function ClearXray()
    for part, trans in pairs(xrayOriginalTransparency) do
        if part and part.Parent then
            part.Transparency = trans
        end
    end
    xrayOriginalTransparency = {}
end

AddToggle(VisualPage, "Xray", false, function(state)
    xrayEnabled = state
    if state then
        if xrayConn then xrayConn:Disconnect() end
        xrayConn = RunService.Heartbeat:Connect(function()
            if xrayEnabled then ApplyXray() end
        end)
    else
        if xrayConn then
            xrayConn:Disconnect()
            xrayConn = nil
        end
        ClearXray()
    end
end)

local antiFlingConn = nil
AddToggle(HelpPage, "Anti-Fling", false, function(state)
    if state then
        antiFlingConn = RunService.Heartbeat:Connect(function()
            local char = LocalPlayer.Character
            if char and char:FindFirstChild("HumanoidRootPart") then
                local hrp = char.HumanoidRootPart
                if hrp.AssemblyAngularVelocity.Magnitude > 50 or hrp.AssemblyLinearVelocity.Magnitude > 100 then
                    hrp.AssemblyAngularVelocity = Vector3.zero
                    hrp.AssemblyLinearVelocity = Vector3.zero
                end
            end
        end)
    else
        if antiFlingConn then
            antiFlingConn:Disconnect()
            antiFlingConn = nil
        end
    end
end)

local antiBangEnabled = false
local antiBangAnimConn = nil
local antiBangWeldConn = nil

local function StartAntiBang()
    local char = LocalPlayer.Character
    if not char then return end
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    local animator = humanoid and humanoid:FindFirstChildOfClass("Animator")
    if not animator then return end

    antiBangAnimConn = animator.AnimationPlayed:Connect(function(track)
        if not antiBangEnabled then return end
        local name = track.Animation.Name:lower()
        local badWords = {"bang", "sex", "rape", "fuck", "kiss", "ride", "suck"}
        for _, word in ipairs(badWords) do
            if name:find(word) then
                track:Stop()
                break
            end
        end
    end)

    antiBangWeldConn = RunService.Heartbeat:Connect(function()
        if not antiBangEnabled then return end
        local c = LocalPlayer.Character
        if not c then return end
        for _, v in ipairs(c:GetDescendants()) do
            if (v:IsA("WeldConstraint") or v:IsA("Weld")) then
                if v.Part0 and v.Part1 then
                    local p0 = v.Part0.Parent
                    local p1 = v.Part1.Parent
                    if p0 ~= c and p1 ~= c then
                        v:Destroy()
                    end
                end
            end
        end
    end)
end

local function StopAntiBang()
    if antiBangAnimConn then antiBangAnimConn:Disconnect() antiBangAnimConn = nil end
    if antiBangWeldConn then antiBangWeldConn:Disconnect() antiBangWeldConn = nil end
end

AddToggle(HelpPage, "Anti-Bang", false, function(state)
    antiBangEnabled = state
    if state then StartAntiBang() else StopAntiBang() end
end)

LocalPlayer.CharacterAdded:Connect(function()
    task.wait(0.5)
    if antiBangEnabled then
        StopAntiBang()
        StartAntiBang()
    end
end)

local antiAfkEnabled = false
local antiAfkConn = nil

local function StartAntiAFK()
    if antiAfkConn then antiAfkConn:Disconnect() end
    antiAfkConn = LocalPlayer.Idled:Connect(function()
        if not antiAfkEnabled then return end
        local vu = game:GetService("VirtualUser")
        vu:CaptureController()
        vu:ClickButton2(Vector2.new())
    end)
end

AddToggle(HelpPage, "Anti-AFK", false, function(state)
    antiAfkEnabled = state
    if state then
        StartAntiAFK()
    else
        if antiAfkConn then
            antiAfkConn:Disconnect()
            antiAfkConn = nil
        end
    end
end)

local antiVoidEnabled = false
local antiVoidConn = nil
local lastSafePos = Vector3.new(0, 50, 0)

AddToggle(HelpPage, "Anti-Void", false, function(state)
    antiVoidEnabled = state
    if state then
        if antiVoidConn then antiVoidConn:Disconnect() end
        antiVoidConn = RunService.Heartbeat:Connect(function()
            if not antiVoidEnabled then return end
            local char = LocalPlayer.Character
            if not char then return end
            local hrp = char:FindFirstChild("HumanoidRootPart")
            local humanoid = char:FindFirstChildOfClass("Humanoid")
            if not hrp or not humanoid then return end

            if humanoid.FloorMaterial ~= Enum.Material.Air then
                lastSafePos = hrp.Position
            end

            if hrp.Position.Y < -100 then
                hrp.CFrame = CFrame.new(lastSafePos + Vector3.new(0, 5, 0))
            end
        end)
    else
        if antiVoidConn then
            antiVoidConn:Disconnect()
            antiVoidConn = nil
        end
    end
end)

AddButton(GameHubPage, "Evade", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/UnknowFalse/UniversalScript/main/Evade.lua"))()
end)

AddButton(GameHubPage, "Blade Ball", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/voronhopeless-dev/scriptBoalousbRuqwiriNew/main/ApSpam.lua"))()
end)

AddButton(GameHubPage, "Blox Fruits", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/flazhy/QuantumOnyx/refs/heads/main/QuantumOnyx.lua"))()
end)

ShowPage("Main")

-- ===== ПЛАВАЮЩАЯ КНОПКА =====
local floatBtn = Instance.new("TextButton")
floatBtn.Size = UDim2.new(0, 42, 0, 42)
floatBtn.Position = UDim2.new(0, 15, 0, 15)
floatBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 22)
floatBtn.BorderSizePixel = 0
floatBtn.Text = "≡"
floatBtn.TextColor3 = Color3.fromRGB(230, 230, 235)
floatBtn.Font = Enum.Font.GothamBold
floatBtn.TextSize = 20
floatBtn.Active = true
floatBtn.Parent = screenGui
Instance.new("UICorner", floatBtn).CornerRadius = UDim.new(0, 8)

local floatStroke = Instance.new("UIStroke")
floatStroke.Color = Color3.fromRGB(45, 45, 50)
floatStroke.Thickness = 1
floatStroke.Parent = floatBtn

local isMenuOpen = true
local isCollapsed = false
local FULL_SIZE = UDim2.new(0, 420, 0, 320)
local STRIP_SIZE = UDim2.new(0, 420, 0, 34)

local function SetMenuOpen(open)
    isMenuOpen = open
    mainFrame.Visible = open
    if open then
        mainFrame.Size = FULL_SIZE
        contentFrame.Visible = true
        bottomBar.Visible = true
        collapseBtn.Text = "-"
        isCollapsed = false
    end
end

local function SetCollapsed(collapsed)
    isCollapsed = collapsed
    if collapsed then
        mainFrame.Size = STRIP_SIZE
        contentFrame.Visible = false
        bottomBar.Visible = false
        collapseBtn.Text = "+"
    else
        mainFrame.Size = FULL_SIZE
        contentFrame.Visible = true
        bottomBar.Visible = true
        collapseBtn.Text = "-"
    end
end

floatBtn.MouseButton1Click:Connect(function()
    SetMenuOpen(not isMenuOpen)
end)

closeBtn.MouseButton1Click:Connect(function()
    isMenuOpen = false
    mainFrame.Visible = false
end)

collapseBtn.MouseButton1Click:Connect(function()
    SetCollapsed(not isCollapsed)
end)

-- ===== ПЕРЕТАСКИВАНИЕ =====
local dragging = false
local dragInput, dragStart, startPos

topBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

topBar.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

local fDrag = false
local fDragStart, fStartPos

floatBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        fDrag = true
        fDragStart = input.Position
        fStartPos = floatBtn.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                fDrag = false
            end
        end)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if fDrag and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - fDragStart
        floatBtn.Position = UDim2.new(fStartPos.X.Scale, fStartPos.X.Offset + delta.X, fStartPos.Y.Scale, fStartPos.Y.Offset + delta.Y)
    end
end)
