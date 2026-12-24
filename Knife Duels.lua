local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Stats = game:GetService("Stats")
local Lighting = game:GetService("Lighting")
local LocalPlayer = Players.LocalPlayer

-- ===== Hitbox =====
local hitboxEnabled = false
local hitboxSize = 1.0
local hitboxConn = nil
local originalSizes = {}
local redBoxes = {}

local function ApplyHitbox()
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character then
            local head = plr.Character:FindFirstChild("Head")
            if head then
                if not originalSizes[head] then
                    originalSizes[head] = head.Size
                end
                head.Size = originalSizes[head] * hitboxSize

                if not redBoxes[head] then
                    local box = Instance.new("BoxHandleAdornment")
                    box.Size = head.Size
                    box.Adornee = head
                    box.AlwaysOnTop = true
                    box.ZIndex = 5
                    box.Transparency = 0.5
                    box.Color3 = Color3.fromRGB(255, 0, 0)
                    box.Parent = head
                    redBoxes[head] = box
                else
                    redBoxes[head].Size = head.Size
                end
            end
        end
    end
end

local function ResetHitbox()
    for part, size in pairs(originalSizes) do
        if part and part.Parent then
            part.Size = size
        end
    end
    originalSizes = {}
    for part, box in pairs(redBoxes) do
        if box then box:Destroy() end
        redBoxes[part] = nil
    end
end

-- ===== ESP =====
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

local function toggleESP(state)
    espEnabled = state
    if state then
        refreshESP()
    else
        for _, hl in pairs(espHighlights) do
            if hl then hl:Destroy() end
        end
        espHighlights = {}
    end
end

-- ===== Skeleton ESP =====
local skeletonEnabled = false
local skeletonConnections = {}
local skeletonParts = {}

local function createSkeleton(plr)
    if plr == LocalPlayer or not plr.Character then return end
    if skeletonParts[plr] then
        for _, part in pairs(skeletonParts[plr]) do
            if part then part:Destroy() end
        end
        skeletonParts[plr] = nil
    end

    local char = plr.Character
    local parts = {}
    local function makeLine()
        local line = Instance.new("Part")
        line.Anchored = true
        line.CanCollide = false
        line.CanQuery = false
        line.CanTouch = false
        line.Material = Enum.Material.Neon
        line.Color = Color3.fromRGB(255, 0, 0)
        line.Transparency = 0.2
        line.Size = Vector3.new(0.1, 0.1, 0.1)
        line.Parent = workspace
        return line
    end

    local head = char:FindFirstChild("Head")
    local torso = char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso")
    local leftArm = char:FindFirstChild("Left Arm") or char:FindFirstChild("LeftUpperArm")
    local rightArm = char:FindFirstChild("Right Arm") or char:FindFirstChild("RightUpperArm")
    local leftLeg = char:FindFirstChild("Left Leg") or char:FindFirstChild("LeftUpperLeg")
    local rightLeg = char:FindFirstChild("Right Leg") or char:FindFirstChild("RightUpperLeg")

    if head and torso then parts[#parts+1] = makeLine() end
    if torso and leftArm then parts[#parts+1] = makeLine() end
    if torso and rightArm then parts[#parts+1] = makeLine() end
    if torso and leftLeg then parts[#parts+1] = makeLine() end
    if torso and rightLeg then parts[#parts+1] = makeLine() end

    skeletonParts[plr] = parts

    if not skeletonConnections[plr] then
        skeletonConnections[plr] = RunService.RenderStepped:Connect(function()
            if not skeletonEnabled then return end
            local c = plr.Character
            if not c then return end
            local h = c:FindFirstChild("Head")
            local t = c:FindFirstChild("Torso") or c:FindFirstChild("UpperTorso")
            local la = c:FindFirstChild("Left Arm") or c:FindFirstChild("LeftUpperArm")
            local ra = c:FindFirstChild("Right Arm") or c:FindFirstChild("RightUpperArm")
            local ll = c:FindFirstChild("Left Leg") or c:FindFirstChild("LeftUpperLeg")
            local rl = c:FindFirstChild("Right Leg") or c:FindFirstChild("RightUpperLeg")

            local idx = 1
            local function place(a, b)
                if a and b and parts[idx] then
                    local pos = a.Position
                    local pos2 = b.Position
                    local mid = (pos + pos2) / 2
                    local len = (pos - pos2).Magnitude
                    parts[idx].Size = Vector3.new(0.1, 0.1, len)
                    parts[idx].CFrame = CFrame.lookAt(mid, pos2)
                elseif parts[idx] then
                    parts[idx].Size = Vector3.new(0, 0, 0)
                end
                idx = idx + 1
            end
            place(h, t)
            place(t, la)
            place(t, ra)
            place(t, ll)
            place(t, rl)
        end)
    end
end

local function removeSkeleton(plr)
    if skeletonConnections[plr] then
        skeletonConnections[plr]:Disconnect()
        skeletonConnections[plr] = nil
    end
    if skeletonParts[plr] then
        for _, part in pairs(skeletonParts[plr]) do
            if part then part:Destroy() end
        end
        skeletonParts[plr] = nil
    end
end

local function refreshSkeleton()
    if not skeletonEnabled then return end
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            createSkeleton(p)
        end
    end
end

local function toggleSkeleton(state)
    skeletonEnabled = state
    if state then
        refreshSkeleton()
    else
        for plr, _ in pairs(skeletonConnections) do
            removeSkeleton(plr)
        end
        skeletonConnections = {}
        skeletonParts = {}
    end
end

-- ===== Xray =====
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

local function toggleXray(state)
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
end

-- ===== Potato Mode =====
local potatoEnabled = false
local potatoConn = nil
local originalSettings = nil
local disabledObjects = {}

local function SaveOriginalSettings()
    if originalSettings then return end
    originalSettings = {
        FogEnd = Lighting.FogEnd,
        FogStart = Lighting.FogStart,
        EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale,
        EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale,
        Quality = settings().Rendering.QualityLevel,
    }
end

local function RestoreOriginalSettings()
    if not originalSettings then return end
    pcall(function()
        Lighting.FogEnd = originalSettings.FogEnd
        Lighting.FogStart = originalSettings.FogStart
        Lighting.EnvironmentDiffuseScale = originalSettings.EnvironmentDiffuseScale
        Lighting.EnvironmentSpecularScale = originalSettings.EnvironmentSpecularScale
        settings().Rendering.QualityLevel = originalSettings.Quality
    end)
    for obj, prop in pairs(disabledObjects) do
        pcall(function() obj.Enabled = prop end)
    end
    disabledObjects = {}
    originalSettings = nil
end

local function EnablePotato()
    if potatoEnabled then return end
    SaveOriginalSettings()
    potatoEnabled = true

    pcall(function()
        Lighting.FogEnd = 100000
        Lighting.FogStart = 100000
        Lighting.EnvironmentDiffuseScale = 0
        Lighting.EnvironmentSpecularScale = 0
    end)

    for _, effect in ipairs(Lighting:GetChildren()) do
        if effect:IsA("PostEffect") or effect:IsA("Atmosphere") then
            pcall(function()
                disabledObjects[effect] = effect.Enabled
                effect.Enabled = false
            end)
        end
    end

    task.spawn(function()
        for _, obj in ipairs(workspace:GetDescendants()) do
            if not potatoEnabled then break end
            pcall(function()
                if obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") or obj:IsA("Fire") or obj:IsA("Smoke") or obj:IsA("Sparkles") or obj:IsA("PointLight") or obj:IsA("SpotLight") or obj:IsA("SurfaceLight") then
                    disabledObjects[obj] = obj.Enabled
                    obj.Enabled = false
                end
            end)
        end
    end)

    pcall(function()
        settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
        settings().Rendering.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level01
        settings().Rendering.SavedQualityLevel = Enum.SavedQualitySetting.QualityLevel1
    end)

    pcall(function()
        game:GetService("ContentProvider"):SetTextureQuality(Enum.AssetType.Image, 1)
    end)

    potatoConn = workspace.DescendantAdded:Connect(function(obj)
        if not potatoEnabled then return end
        pcall(function()
            if obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") or obj:IsA("Fire") or obj:IsA("Smoke") or obj:IsA("Sparkles") or obj:IsA("PointLight") or obj:IsA("SpotLight") or obj:IsA("SurfaceLight") then
                disabledObjects[obj] = obj.Enabled
                obj.Enabled = false
            end
        end)
    end)
end

local function DisablePotato()
    if not potatoEnabled then return end
    potatoEnabled = false
    if potatoConn then
        potatoConn:Disconnect()
        potatoConn = nil
    end
    RestoreOriginalSettings()
end

-- ===== Look Tracer =====
local lookTracerEnabled = false
local lookTracers = {}

local function createLookTracer(plr)
    if plr == LocalPlayer or not plr.Character then return end
    if lookTracers[plr] then
        lookTracers[plr]:Destroy()
        lookTracers[plr] = nil
    end

    local head = plr.Character:FindFirstChild("Head")
    if not head then return end

    local part = Instance.new("Part")
    part.Name = "LookTracer_" .. plr.Name
    part.Anchored = true
    part.CanCollide = false
    part.CanQuery = false
    part.CanTouch = false
    part.Material = Enum.Material.Neon
    part.Color = Color3.fromRGB(255, 0, 0)
    part.Transparency = 0.5
    part.Size = Vector3.new(0.1, 0.1, 1)
    part.Parent = workspace

    lookTracers[plr] = part
end

local function removeLookTracer(plr)
    if lookTracers[plr] then
        lookTracers[plr]:Destroy()
        lookTracers[plr] = nil
    end
end

local function refreshLookTracers()
    if not lookTracerEnabled then return end
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            createLookTracer(p)
        end
    end
end

local function toggleLookTracer(state)
    lookTracerEnabled = state
    if state then
        refreshLookTracers()
    else
        for plr, _ in pairs(lookTracers) do
            removeLookTracer(plr)
        end
        lookTracers = {}
    end
end

RunService.RenderStepped:Connect(function()
    if not lookTracerEnabled then return end
    for plr, part in pairs(lookTracers) do
        local char = plr.Character
        if char then
            local head = char:FindFirstChild("Head")
            if head then
                local lookVector = head.CFrame.LookVector
                local startPos = head.Position
                local endPos = startPos + lookVector * 10
                part.Size = Vector3.new(0.1, 0.1, 10)
                part.CFrame = CFrame.lookAt((startPos + endPos) / 2, endPos)
                part.Transparency = 0.5
            else
                part.Transparency = 1
            end
        else
            part.Transparency = 1
        end
    end
end)

-- ===== FPS + Ping =====
local fpsPingEnabled = false
local fpsGui = nil
local fpsLabel = nil
local frameCount = 0
local lastTime = tick()
local currentFPS = 0
local currentPing = 0

local function createFPSGui()
    if fpsGui then return end
    fpsGui = Instance.new("ScreenGui")
    fpsGui.Name = "KD_FPS_Ping"
    fpsGui.ResetOnSpawn = false
    fpsGui.IgnoreGuiInset = true
    fpsGui.Parent = game:GetService("CoreGui")

    fpsLabel = Instance.new("TextLabel")
    fpsLabel.Size = UDim2.new(0, 150, 0, 50)
    fpsLabel.Position = UDim2.new(0, 15, 0, 15)
    fpsLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    fpsLabel.BackgroundTransparency = 0.3
    fpsLabel.BorderSizePixel = 0
    fpsLabel.TextColor3 = Color3.new(1, 1, 1)
    fpsLabel.Font = Enum.Font.GothamBold
    fpsLabel.TextSize = 14
    fpsLabel.TextXAlignment = Enum.TextXAlignment.Center
    fpsLabel.TextYAlignment = Enum.TextYAlignment.Center
    fpsLabel.Text = "FPS: 0\nPing: 0 ms"
    fpsLabel.Parent = fpsGui
    Instance.new("UICorner", fpsLabel).CornerRadius = UDim.new(0, 6)
end

local function removeFPSGui()
    if fpsGui then
        fpsGui:Destroy()
        fpsGui = nil
        fpsLabel = nil
    end
end

local function toggleFPSPing(state)
    fpsPingEnabled = state
    if state then
        createFPSGui()
    else
        removeFPSGui()
    end
end

RunService.RenderStepped:Connect(function()
    frameCount = frameCount + 1
    local now = tick()
    if now - lastTime >= 1 then
        currentFPS = frameCount
        frameCount = 0
        lastTime = now
    end
end)

task.spawn(function()
    while true do
        task.wait(1)
        if fpsPingEnabled then
            local ping = 0
            pcall(function()
                ping = math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue())
            end)
            currentPing = ping
            if fpsLabel then
                fpsLabel.Text = string.format("FPS: %d\nPing: %d ms", currentFPS, currentPing)
            end
        end
    end
end)

-- ===== Character events =====
Players.PlayerAdded:Connect(function(plr)
    plr.CharacterAdded:Connect(function()
        task.wait(0.5)
        if espEnabled then createESP(plr) end
        if skeletonEnabled then createSkeleton(plr) end
        if lookTracerEnabled then createLookTracer(plr) end
    end)
end)

Players.PlayerRemoving:Connect(function(plr)
    removeESP(plr)
    removeSkeleton(plr)
    removeLookTracer(plr)
end)

task.spawn(function()
    while task.wait(1) do
        if espEnabled then
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and p.Character and not espHighlights[p] then
                    createESP(p)
                end
            end
        end
        if skeletonEnabled then
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and p.Character and not skeletonParts[p] then
                    createSkeleton(p)
                end
            end
        end
        if lookTracerEnabled then
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and p.Character and not lookTracers[p] then
                    createLookTracer(p)
                end
            end
        end
    end
end)

-- ===== UI =====
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "KD_Hitbox"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game:GetService("CoreGui")

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 220, 0, 290)
Frame.Position = UDim2.new(0, 20, 0, 100)
Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Frame.BorderSizePixel = 0
Frame.Active = true
Frame.Draggable = true
Frame.Parent = ScreenGui
Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 8)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -30, 0, 30)
Title.BackgroundTransparency = 1
Title.Text = "Knife Duels"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 12
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Position = UDim2.new(0, 8, 0, 0)
Title.Parent = Frame

local CollapseBtn = Instance.new("TextButton")
CollapseBtn.Size = UDim2.new(0, 22, 0, 22)
CollapseBtn.Position = UDim2.new(1, -26, 0, 4)
CollapseBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
CollapseBtn.Text = "-"
CollapseBtn.TextColor3 = Color3.new(1, 1, 1)
CollapseBtn.Font = Enum.Font.GothamBold
CollapseBtn.TextSize = 14
CollapseBtn.Parent = Frame
Instance.new("UICorner", CollapseBtn).CornerRadius = UDim.new(0, 4)

local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -12, 1, -36)
Content.Position = UDim2.new(0, 6, 0, 32)
Content.BackgroundTransparency = 1
Content.Parent = Frame

local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(1, 0, 0, 30)
ToggleBtn.Position = UDim2.new(0, 0, 0, 0)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
ToggleBtn.Text = "Hitbox: OFF"
ToggleBtn.TextColor3 = Color3.new(1, 1, 1)
ToggleBtn.Font = Enum.Font.Gotham
ToggleBtn.TextSize = 11
ToggleBtn.Parent = Content
Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(0, 5)

local ESPBtn = Instance.new("TextButton")
ESPBtn.Size = UDim2.new(1, 0, 0, 30)
ESPBtn.Position = UDim2.new(0, 0, 0, 35)
ESPBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
ESPBtn.Text = "ESP: OFF"
ESPBtn.TextColor3 = Color3.new(1, 1, 1)
ESPBtn.Font = Enum.Font.Gotham
ESPBtn.TextSize = 11
ESPBtn.Parent = Content
Instance.new("UICorner", ESPBtn).CornerRadius = UDim.new(0, 5)

local SkeletonBtn = Instance.new("TextButton")
SkeletonBtn.Size = UDim2.new(1, 0, 0, 30)
SkeletonBtn.Position = UDim2.new(0, 0, 0, 70)
SkeletonBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
SkeletonBtn.Text = "Skeleton ESP: OFF"
SkeletonBtn.TextColor3 = Color3.new(1, 1, 1)
SkeletonBtn.Font = Enum.Font.Gotham
SkeletonBtn.TextSize = 11
SkeletonBtn.Parent = Content
Instance.new("UICorner", SkeletonBtn).CornerRadius = UDim.new(0, 5)

local XrayBtn = Instance.new("TextButton")
XrayBtn.Size = UDim2.new(1, 0, 0, 30)
XrayBtn.Position = UDim2.new(0, 0, 0, 105)
XrayBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
XrayBtn.Text = "Xray: OFF"
XrayBtn.TextColor3 = Color3.new(1, 1, 1)
XrayBtn.Font = Enum.Font.Gotham
XrayBtn.TextSize = 11
XrayBtn.Parent = Content
Instance.new("UICorner", XrayBtn).CornerRadius = UDim.new(0, 5)

local FPSPingBtn = Instance.new("TextButton")
FPSPingBtn.Size = UDim2.new(1, 0, 0, 30)
FPSPingBtn.Position = UDim2.new(0, 0, 0, 140)
FPSPingBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
FPSPingBtn.Text = "FPS+Ping: OFF"
FPSPingBtn.TextColor3 = Color3.new(1, 1, 1)
FPSPingBtn.Font = Enum.Font.Gotham
FPSPingBtn.TextSize = 11
FPSPingBtn.Parent = Content
Instance.new("UICorner", FPSPingBtn).CornerRadius = UDim.new(0, 5)

local PotatoBtn = Instance.new("TextButton")
PotatoBtn.Size = UDim2.new(1, 0, 0, 30)
PotatoBtn.Position = UDim2.new(0, 0, 0, 175)
PotatoBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
PotatoBtn.Text = "Potato Mode: OFF"
PotatoBtn.TextColor3 = Color3.new(1, 1, 1)
PotatoBtn.Font = Enum.Font.Gotham
PotatoBtn.TextSize = 11
PotatoBtn.Parent = Content
Instance.new("UICorner", PotatoBtn).CornerRadius = UDim.new(0, 5)

local LookTracerBtn = Instance.new("TextButton")
LookTracerBtn.Size = UDim2.new(1, 0, 0, 30)
LookTracerBtn.Position = UDim2.new(0, 0, 0, 210)
LookTracerBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
LookTracerBtn.Text = "Look Tracer: OFF"
LookTracerBtn.TextColor3 = Color3.new(1, 1, 1)
LookTracerBtn.Font = Enum.Font.Gotham
LookTracerBtn.TextSize = 11
LookTracerBtn.Parent = Content
Instance.new("UICorner", LookTracerBtn).CornerRadius = UDim.new(0, 5)

local SizeLabel = Instance.new("TextLabel")
SizeLabel.Size = UDim2.new(1, 0, 0, 18)
SizeLabel.Position = UDim2.new(0, 0, 0, 245)
SizeLabel.BackgroundTransparency = 1
SizeLabel.Text = "Size: 1.0"
SizeLabel.TextColor3 = Color3.new(1, 1, 1)
SizeLabel.Font = Enum.Font.Gotham
SizeLabel.TextSize = 10
SizeLabel.TextXAlignment = Enum.TextXAlignment.Left
SizeLabel.Parent = Content

local SliderBar = Instance.new("Frame")
SliderBar.Size = UDim2.new(1, 0, 0, 6)
SliderBar.Position = UDim2.new(0, 0, 0, 267)
SliderBar.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
SliderBar.Parent = Content
Instance.new("UICorner", SliderBar).CornerRadius = UDim.new(1, 0)

local Fill = Instance.new("Frame")
Fill.Size = UDim2.new(0, 0, 1, 0)
Fill.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
Fill.BorderSizePixel = 0
Fill.Parent = SliderBar
Instance.new("UICorner", Fill).CornerRadius = UDim.new(1, 0)

local Knob = Instance.new("Frame")
Knob.Size = UDim2.new(0, 12, 0, 12)
Knob.Position = UDim2.new(0, -6, 0.5, -6)
Knob.BackgroundColor3 = Color3.new(1, 1, 1)
Knob.BorderSizePixel = 0
Knob.Parent = SliderBar
Instance.new("UICorner", Knob).CornerRadius = UDim.new(1, 0)

local dragging = false
local function updateSlider(input)
    local relX = math.clamp((input.Position.X - SliderBar.AbsolutePosition.X) / SliderBar.AbsoluteSize.X, 0, 1)
    local val = 1 + (6.4 - 1) * relX
    hitboxSize = val
    Fill.Size = UDim2.new(relX, 0, 1, 0)
    Knob.Position = UDim2.new(relX, -6, 0.5, -6)
    SizeLabel.Text = string.format("Size: %.1f", val)
    if hitboxEnabled then
        ResetHitbox()
        ApplyHitbox()
    end
end

SliderBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        updateSlider(input)
    end
end)
Knob.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
    end
end)
game:GetService("UserInputService").InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        updateSlider(input)
    end
end)
game:GetService("UserInputService").InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

ToggleBtn.MouseButton1Click:Connect(function()
    hitboxEnabled = not hitboxEnabled
    ToggleBtn.Text = "Hitbox: " .. (hitboxEnabled and "ON" or "OFF")
    ToggleBtn.BackgroundColor3 = hitboxEnabled and Color3.fromRGB(0, 120, 0) or Color3.fromRGB(30, 30, 30)
    if hitboxEnabled then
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

ESPBtn.MouseButton1Click:Connect(function()
    toggleESP(not espEnabled)
    ESPBtn.Text = "ESP: " .. (espEnabled and "ON" or "OFF")
    ESPBtn.BackgroundColor3 = espEnabled and Color3.fromRGB(0, 120, 0) or Color3.fromRGB(30, 30, 30)
end)

SkeletonBtn.MouseButton1Click:Connect(function()
    toggleSkeleton(not skeletonEnabled)
    SkeletonBtn.Text = "Skeleton ESP: " .. (skeletonEnabled and "ON" or "OFF")
    SkeletonBtn.BackgroundColor3 = skeletonEnabled and Color3.fromRGB(0, 120, 0) or Color3.fromRGB(30, 30, 30)
end)

XrayBtn.MouseButton1Click:Connect(function()
    toggleXray(not xrayEnabled)
    XrayBtn.Text = "Xray: " .. (xrayEnabled and "ON" or "OFF")
    XrayBtn.BackgroundColor3 = xrayEnabled and Color3.fromRGB(0, 120, 0) or Color3.fromRGB(30, 30, 30)
end)

FPSPingBtn.MouseButton1Click:Connect(function()
    toggleFPSPing(not fpsPingEnabled)
    FPSPingBtn.Text = "FPS+Ping: " .. (fpsPingEnabled and "ON" or "OFF")
    FPSPingBtn.BackgroundColor3 = fpsPingEnabled and Color3.fromRGB(0, 120, 0) or Color3.fromRGB(30, 30, 30)
end)

PotatoBtn.MouseButton1Click:Connect(function()
    if potatoEnabled then
        DisablePotato()
        PotatoBtn.Text = "Potato Mode: OFF"
        PotatoBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    else
        EnablePotato()
        PotatoBtn.Text = "Potato Mode: ON"
        PotatoBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 0)
    end
end)

LookTracerBtn.MouseButton1Click:Connect(function()
    toggleLookTracer(not lookTracerEnabled)
    LookTracerBtn.Text = "Look Tracer: " .. (lookTracerEnabled and "ON" or "OFF")
    LookTracerBtn.BackgroundColor3 = lookTracerEnabled and Color3.fromRGB(0, 120, 0) or Color3.fromRGB(30, 30, 30)
end)

local collapsed = false
CollapseBtn.MouseButton1Click:Connect(function()
    collapsed = not collapsed
    if collapsed then
        Frame.Size = UDim2.new(0, 220, 0, 30)
        Content.Visible = false
        CollapseBtn.Text = "+"
    else
        Frame.Size = UDim2.new(0, 220, 0, 290)
        Content.Visible = true
        CollapseBtn.Text = "-"
    end
end)
