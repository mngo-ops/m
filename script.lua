-- Tims Priv | VoidSpam + Orbit + Coords + Emotes
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local rootPart = character:WaitForChild("HumanoidRootPart")

local voidActive = false
local orbitActive = false
local saturnActive = false
local lDanceActive = false
local originalPosition = nil
local spamConnection = nil
local orbitConnection = nil
local saturnConnection = nil
local lDanceConnection = nil
local orbitAngle = 0
local orbitRadius = 8
local orbitSpeed = 50
local spamInterval = 0.15 -- slowed down to prevent death
local selectedPlayerName = nil
local minimized = false
local emoteWindowOpen = false

local FULL_HEIGHT = 400
local MIN_HEIGHT = 38
local EMOTE_WIDTH = 200
local EMOTE_HEIGHT = 140

-- ========================
-- UI Setup
-- ========================

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "TimsPriv"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = player.PlayerGui

local bar = Instance.new("Frame")
bar.Name = "TopBar"
bar.Size = UDim2.new(0, 280, 0, FULL_HEIGHT)
bar.Position = UDim2.new(0.5, -140, 0, 10)
bar.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
bar.BorderSizePixel = 0
bar.Active = true
bar.Draggable = true
bar.ClipsDescendants = true
bar.Parent = screenGui

local barCorner = Instance.new("UICorner")
barCorner.CornerRadius = UDim.new(0, 12)
barCorner.Parent = bar

local barStroke = Instance.new("UIStroke")
barStroke.Color = Color3.fromRGB(40, 40, 40)
barStroke.Thickness = 1
barStroke.Parent = bar

-- Title bar
local titleBar = Instance.new("Frame")
titleBar.Size = UDim2.new(1, 0, 0, 38)
titleBar.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
titleBar.BorderSizePixel = 0
titleBar.Parent = bar

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 12)
titleCorner.Parent = titleBar

local titleFix = Instance.new("Frame")
titleFix.Size = UDim2.new(1, 0, 0, 12)
titleFix.Position = UDim2.new(0, 0, 1, -12)
titleFix.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
titleFix.BorderSizePixel = 0
titleFix.Parent = titleBar

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -90, 1, 0)
titleLabel.Position = UDim2.new(0, 14, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "tims priv"
titleLabel.TextColor3 = Color3.fromRGB(210, 210, 210)
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextSize = 14
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Parent = titleBar

local minBtn = Instance.new("TextButton")
minBtn.Size = UDim2.new(0, 26, 0, 22)
minBtn.Position = UDim2.new(1, -58, 0.5, -11)
minBtn.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
minBtn.BorderSizePixel = 0
minBtn.Text = "−"
minBtn.TextColor3 = Color3.fromRGB(180, 180, 180)
minBtn.Font = Enum.Font.GothamBold
minBtn.TextSize = 16
minBtn.Parent = titleBar

local minBtnCorner = Instance.new("UICorner")
minBtnCorner.CornerRadius = UDim.new(0, 6)
minBtnCorner.Parent = minBtn

local minBtnStroke = Instance.new("UIStroke")
minBtnStroke.Color = Color3.fromRGB(50, 50, 50)
minBtnStroke.Thickness = 1
minBtnStroke.Parent = minBtn

local maxBtn = Instance.new("TextButton")
maxBtn.Size = UDim2.new(0, 26, 0, 22)
maxBtn.Position = UDim2.new(1, -28, 0.5, -11)
maxBtn.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
maxBtn.BorderSizePixel = 0
maxBtn.Text = "+"
maxBtn.TextColor3 = Color3.fromRGB(180, 180, 180)
maxBtn.Font = Enum.Font.GothamBold
maxBtn.TextSize = 16
maxBtn.Parent = titleBar

local maxBtnCorner = Instance.new("UICorner")
maxBtnCorner.CornerRadius = UDim.new(0, 6)
maxBtnCorner.Parent = maxBtn

local maxBtnStroke = Instance.new("UIStroke")
maxBtnStroke.Color = Color3.fromRGB(50, 50, 50)
maxBtnStroke.Thickness = 1
maxBtnStroke.Parent = maxBtn

-- ========================
-- VOIDSPAM SECTION
-- ========================

local voidSectionLabel = Instance.new("TextLabel")
voidSectionLabel.Size = UDim2.new(1, -16, 0, 18)
voidSectionLabel.Position = UDim2.new(0, 14, 0, 44)
voidSectionLabel.BackgroundTransparency = 1
voidSectionLabel.Text = "VOIDSPAM"
voidSectionLabel.TextColor3 = Color3.fromRGB(100, 100, 100)
voidSectionLabel.Font = Enum.Font.GothamBold
voidSectionLabel.TextSize = 10
voidSectionLabel.TextXAlignment = Enum.TextXAlignment.Left
voidSectionLabel.Parent = bar

local voidBtn = Instance.new("TextButton")
voidBtn.Size = UDim2.new(1, -28, 0, 32)
voidBtn.Position = UDim2.new(0, 14, 0, 64)
voidBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
voidBtn.BorderSizePixel = 0
voidBtn.Text = "🔴  VoidSpam  —  OFF"
voidBtn.TextColor3 = Color3.fromRGB(180, 180, 180)
voidBtn.Font = Enum.Font.GothamBold
voidBtn.TextSize = 12
voidBtn.Parent = bar

local voidBtnCorner = Instance.new("UICorner")
voidBtnCorner.CornerRadius = UDim.new(0, 8)
voidBtnCorner.Parent = voidBtn

local voidBtnStroke = Instance.new("UIStroke")
voidBtnStroke.Color = Color3.fromRGB(50, 50, 50)
voidBtnStroke.Thickness = 1
voidBtnStroke.Parent = voidBtn

local divider1 = Instance.new("Frame")
divider1.Size = UDim2.new(1, -28, 0, 1)
divider1.Position = UDim2.new(0, 14, 0, 108)
divider1.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
divider1.BorderSizePixel = 0
divider1.Parent = bar

-- ========================
-- ORBIT SECTION
-- ========================

local orbitSectionLabel = Instance.new("TextLabel")
orbitSectionLabel.Size = UDim2.new(1, -16, 0, 18)
orbitSectionLabel.Position = UDim2.new(0, 14, 0, 114)
orbitSectionLabel.BackgroundTransparency = 1
orbitSectionLabel.Text = "ORBIT"
orbitSectionLabel.TextColor3 = Color3.fromRGB(100, 100, 100)
orbitSectionLabel.Font = Enum.Font.GothamBold
orbitSectionLabel.TextSize = 10
orbitSectionLabel.TextXAlignment = Enum.TextXAlignment.Left
orbitSectionLabel.Parent = bar

local scrollFrame = Instance.new("ScrollingFrame")
scrollFrame.Size = UDim2.new(1, -28, 0, 72)
scrollFrame.Position = UDim2.new(0, 14, 0, 134)
scrollFrame.BackgroundColor3 = Color3.fromRGB(16, 16, 16)
scrollFrame.BorderSizePixel = 0
scrollFrame.ScrollBarThickness = 3
scrollFrame.ScrollBarImageColor3 = Color3.fromRGB(60, 60, 60)
scrollFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
scrollFrame.Parent = bar

local scrollCorner = Instance.new("UICorner")
scrollCorner.CornerRadius = UDim.new(0, 8)
scrollCorner.Parent = scrollFrame

local scrollStroke = Instance.new("UIStroke")
scrollStroke.Color = Color3.fromRGB(40, 40, 40)
scrollStroke.Thickness = 1
scrollStroke.Parent = scrollFrame

local listLayout = Instance.new("UIListLayout")
listLayout.SortOrder = Enum.SortOrder.LayoutOrder
listLayout.Padding = UDim.new(0, 2)
listLayout.Parent = scrollFrame

local listPadding = Instance.new("UIPadding")
listPadding.PaddingTop = UDim.new(0, 4)
listPadding.PaddingLeft = UDim.new(0, 4)
listPadding.PaddingRight = UDim.new(0, 4)
listPadding.Parent = scrollFrame

local orbitBtn = Instance.new("TextButton")
orbitBtn.Size = UDim2.new(1, -28, 0, 32)
orbitBtn.Position = UDim2.new(0, 14, 0, 216)
orbitBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
orbitBtn.BorderSizePixel = 0
orbitBtn.Text = "🔴  Orbit  —  OFF"
orbitBtn.TextColor3 = Color3.fromRGB(180, 180, 180)
orbitBtn.Font = Enum.Font.GothamBold
orbitBtn.TextSize = 12
orbitBtn.Parent = bar

local orbitBtnCorner = Instance.new("UICorner")
orbitBtnCorner.CornerRadius = UDim.new(0, 8)
orbitBtnCorner.Parent = orbitBtn

local orbitBtnStroke = Instance.new("UIStroke")
orbitBtnStroke.Color = Color3.fromRGB(50, 50, 50)
orbitBtnStroke.Thickness = 1
orbitBtnStroke.Parent = orbitBtn

local divider2 = Instance.new("Frame")
divider2.Size = UDim2.new(1, -28, 0, 1)
divider2.Position = UDim2.new(0, 14, 0, 260)
divider2.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
divider2.BorderSizePixel = 0
divider2.Parent = bar

-- ========================
-- COORDINATES SECTION
-- ========================

local coordSectionLabel = Instance.new("TextLabel")
coordSectionLabel.Size = UDim2.new(1, -16, 0, 18)
coordSectionLabel.Position = UDim2.new(0, 14, 0, 268)
coordSectionLabel.BackgroundTransparency = 1
coordSectionLabel.Text = "COORDINATES"
coordSectionLabel.TextColor3 = Color3.fromRGB(100, 100, 100)
coordSectionLabel.Font = Enum.Font.GothamBold
coordSectionLabel.TextSize = 10
coordSectionLabel.TextXAlignment = Enum.TextXAlignment.Left
coordSectionLabel.Parent = bar

local coordBox = Instance.new("Frame")
coordBox.Size = UDim2.new(1, -28, 0, 56)
coordBox.Position = UDim2.new(0, 14, 0, 290)
coordBox.BackgroundColor3 = Color3.fromRGB(16, 16, 16)
coordBox.BorderSizePixel = 0
coordBox.Parent = bar

local coordBoxCorner = Instance.new("UICorner")
coordBoxCorner.CornerRadius = UDim.new(0, 8)
coordBoxCorner.Parent = coordBox

local coordBoxStroke = Instance.new("UIStroke")
coordBoxStroke.Color = Color3.fromRGB(40, 40, 40)
coordBoxStroke.Thickness = 1
coordBoxStroke.Parent = coordBox

local xLabel = Instance.new("TextLabel")
xLabel.Size = UDim2.new(0.333, 0, 0, 22)
xLabel.Position = UDim2.new(0, 0, 0, 6)
xLabel.BackgroundTransparency = 1
xLabel.Text = "X: 0"
xLabel.TextColor3 = Color3.fromRGB(100, 200, 140)
xLabel.Font = Enum.Font.GothamBold
xLabel.TextSize = 12
xLabel.TextXAlignment = Enum.TextXAlignment.Center
xLabel.Parent = coordBox

local yLabel = Instance.new("TextLabel")
yLabel.Size = UDim2.new(0.333, 0, 0, 22)
yLabel.Position = UDim2.new(0.333, 0, 0, 6)
yLabel.BackgroundTransparency = 1
yLabel.Text = "Y: 0"
yLabel.TextColor3 = Color3.fromRGB(100, 160, 230)
yLabel.Font = Enum.Font.GothamBold
yLabel.TextSize = 12
yLabel.TextXAlignment = Enum.TextXAlignment.Center
yLabel.Parent = coordBox

local zLabel = Instance.new("TextLabel")
zLabel.Size = UDim2.new(0.333, 0, 0, 22)
zLabel.Position = UDim2.new(0.666, 0, 0, 6)
zLabel.BackgroundTransparency = 1
zLabel.Text = "Z: 0"
zLabel.TextColor3 = Color3.fromRGB(230, 120, 100)
zLabel.Font = Enum.Font.GothamBold
zLabel.TextSize = 12
zLabel.TextXAlignment = Enum.TextXAlignment.Center
zLabel.Parent = coordBox

local xSub = Instance.new("TextLabel")
xSub.Size = UDim2.new(0.333, 0, 0, 16)
xSub.Position = UDim2.new(0, 0, 0, 30)
xSub.BackgroundTransparency = 1
xSub.Text = "x axis"
xSub.TextColor3 = Color3.fromRGB(55, 55, 55)
xSub.Font = Enum.Font.Gotham
xSub.TextSize = 9
xSub.TextXAlignment = Enum.TextXAlignment.Center
xSub.Parent = coordBox

local ySub = Instance.new("TextLabel")
ySub.Size = UDim2.new(0.333, 0, 0, 16)
ySub.Position = UDim2.new(0.333, 0, 0, 30)
ySub.BackgroundTransparency = 1
ySub.Text = "y axis"
ySub.TextColor3 = Color3.fromRGB(55, 55, 55)
ySub.Font = Enum.Font.Gotham
ySub.TextSize = 9
ySub.TextXAlignment = Enum.TextXAlignment.Center
ySub.Parent = coordBox

local zSub = Instance.new("TextLabel")
zSub.Size = UDim2.new(0.333, 0, 0, 16)
zSub.Position = UDim2.new(0.666, 0, 0, 30)
zSub.BackgroundTransparency = 1
zSub.Text = "z axis"
zSub.TextColor3 = Color3.fromRGB(55, 55, 55)
zSub.Font = Enum.Font.Gotham
zSub.TextSize = 9
zSub.TextXAlignment = Enum.TextXAlignment.Center
zSub.Parent = coordBox

-- ========================
-- EMOTE BUTTON
-- ========================

local divider3 = Instance.new("Frame")
divider3.Size = UDim2.new(1, -28, 0, 1)
divider3.Position = UDim2.new(0, 14, 0, 357)
divider3.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
divider3.BorderSizePixel = 0
divider3.Parent = bar

local emoteToggleBtn = Instance.new("TextButton")
emoteToggleBtn.Size = UDim2.new(1, -28, 0, 32)
emoteToggleBtn.Position = UDim2.new(0, 14, 0, 362)
emoteToggleBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
emoteToggleBtn.BorderSizePixel = 0
emoteToggleBtn.Text = "🎭  Emotes"
emoteToggleBtn.TextColor3 = Color3.fromRGB(180, 180, 180)
emoteToggleBtn.Font = Enum.Font.GothamBold
emoteToggleBtn.TextSize = 12
emoteToggleBtn.Parent = bar

local emoteToggleBtnCorner = Instance.new("UICorner")
emoteToggleBtnCorner.CornerRadius = UDim.new(0, 8)
emoteToggleBtnCorner.Parent = emoteToggleBtn

local emoteToggleBtnStroke = Instance.new("UIStroke")
emoteToggleBtnStroke.Color = Color3.fromRGB(50, 50, 50)
emoteToggleBtnStroke.Thickness = 1
emoteToggleBtnStroke.Parent = emoteToggleBtn

-- ========================
-- EMOTE WINDOW
-- ========================

local emoteWindow = Instance.new("Frame")
emoteWindow.Name = "EmoteWindow"
emoteWindow.Size = UDim2.new(0, EMOTE_WIDTH, 0, EMOTE_HEIGHT)
emoteWindow.Position = UDim2.new(0.5, 150, 0, 10)
emoteWindow.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
emoteWindow.BorderSizePixel = 0
emoteWindow.Active = true
emoteWindow.Draggable = true
emoteWindow.Visible = false
emoteWindow.ZIndex = 10
emoteWindow.Parent = screenGui

local emoteWindowCorner = Instance.new("UICorner")
emoteWindowCorner.CornerRadius = UDim.new(0, 12)
emoteWindowCorner.Parent = emoteWindow

local emoteWindowStroke = Instance.new("UIStroke")
emoteWindowStroke.Color = Color3.fromRGB(40, 40, 40)
emoteWindowStroke.Thickness = 1
emoteWindowStroke.Parent = emoteWindow

-- Emote window title
local emoteTitle = Instance.new("Frame")
emoteTitle.Size = UDim2.new(1, 0, 0, 34)
emoteTitle.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
emoteTitle.BorderSizePixel = 0
emoteTitle.ZIndex = 10
emoteTitle.Parent = emoteWindow

local emoteTitleCorner = Instance.new("UICorner")
emoteTitleCorner.CornerRadius = UDim.new(0, 12)
emoteTitleCorner.Parent = emoteTitle

local emoteTitleFix = Instance.new("Frame")
emoteTitleFix.Size = UDim2.new(1, 0, 0, 12)
emoteTitleFix.Position = UDim2.new(0, 0, 1, -12)
emoteTitleFix.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
emoteTitleFix.BorderSizePixel = 0
emoteTitleFix.ZIndex = 10
emoteTitleFix.Parent = emoteTitle

local emoteTitleLabel = Instance.new("TextLabel")
emoteTitleLabel.Size = UDim2.new(1, -16, 1, 0)
emoteTitleLabel.Position = UDim2.new(0, 14, 0, 0)
emoteTitleLabel.BackgroundTransparency = 1
emoteTitleLabel.Text = "emotes"
emoteTitleLabel.TextColor3 = Color3.fromRGB(210, 210, 210)
emoteTitleLabel.Font = Enum.Font.GothamBold
emoteTitleLabel.TextSize = 13
emoteTitleLabel.TextXAlignment = Enum.TextXAlignment.Left
emoteTitleLabel.ZIndex = 10
emoteTitleLabel.Parent = emoteTitle

-- Saturn emote button
local saturnBtn = Instance.new("TextButton")
saturnBtn.Size = UDim2.new(1, -28, 0, 32)
saturnBtn.Position = UDim2.new(0, 14, 0, 42)
saturnBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
saturnBtn.BorderSizePixel = 0
saturnBtn.Text = "🔴  Saturn Rings  —  OFF"
saturnBtn.TextColor3 = Color3.fromRGB(180, 180, 180)
saturnBtn.Font = Enum.Font.GothamBold
saturnBtn.TextSize = 11
saturnBtn.ZIndex = 10
saturnBtn.Parent = emoteWindow

local saturnBtnCorner = Instance.new("UICorner")
saturnBtnCorner.CornerRadius = UDim.new(0, 8)
saturnBtnCorner.Parent = saturnBtn

local saturnBtnStroke = Instance.new("UIStroke")
saturnBtnStroke.Color = Color3.fromRGB(50, 50, 50)
saturnBtnStroke.Thickness = 1
saturnBtnStroke.Parent = saturnBtn

-- L Dance emote button
local lDanceBtn = Instance.new("TextButton")
lDanceBtn.Size = UDim2.new(1, -28, 0, 32)
lDanceBtn.Position = UDim2.new(0, 14, 0, 82)
lDanceBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
lDanceBtn.BorderSizePixel = 0
lDanceBtn.Text = "🔴  L Dance  —  OFF"
lDanceBtn.TextColor3 = Color3.fromRGB(180, 180, 180)
lDanceBtn.Font = Enum.Font.GothamBold
lDanceBtn.TextSize = 11
lDanceBtn.ZIndex = 10
lDanceBtn.Parent = emoteWindow

local lDanceBtnCorner = Instance.new("UICorner")
lDanceBtnCorner.CornerRadius = UDim.new(0, 8)
lDanceBtnCorner.Parent = lDanceBtn

local lDanceBtnStroke = Instance.new("UIStroke")
lDanceBtnStroke.Color = Color3.fromRGB(50, 50, 50)
lDanceBtnStroke.Thickness = 1
lDanceBtnStroke.Parent = lDanceBtn

-- ========================
-- Emote Toggle
-- ========================

emoteToggleBtn.MouseButton1Click:Connect(function()
    emoteWindowOpen = not emoteWindowOpen
    emoteWindow.Visible = emoteWindowOpen
    if emoteWindowOpen then
        TweenService:Create(emoteToggleBtnStroke, TweenInfo.new(0.2), { Color = Color3.fromRGB(0, 180, 80) }):Play()
        emoteToggleBtn.Text = "🎭  Emotes  —  OPEN"
    else
        TweenService:Create(emoteToggleBtnStroke, TweenInfo.new(0.2), { Color = Color3.fromRGB(50, 50, 50) }):Play()
        emoteToggleBtn.Text = "🎭  Emotes"
    end
end)

-- ========================
-- Saturn Rings Logic
-- ========================

local ringParts = {}

local function createRings()
    local char = player.Character
    if not char then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return end

    for i = 1, 3 do
        local ring = Instance.new("Part")
        ring.Name = "SaturnRing" .. i
        ring.Size = Vector3.new(10 + i * 3, 0.3, 10 + i * 3)
        ring.Shape = Enum.PartType.Cylinder
        ring.Material = Enum.Material.Neon
        ring.Color = i == 1 and Color3.fromRGB(210, 180, 100)
            or i == 2 and Color3.fromRGB(180, 150, 80)
            or Color3.fromRGB(230, 200, 120)
        ring.CanCollide = false
        ring.Anchored = false
        ring.CastShadow = false
        ring.Parent = workspace

        local weld = Instance.new("WeldConstraint")
        weld.Part0 = root
        weld.Part1 = ring
        weld.Parent = ring

        ring.CFrame = root.CFrame * CFrame.Angles(0, 0, math.rad(90))
            * CFrame.new(0, 0, 0)

        table.insert(ringParts, ring)
    end
end

local function destroyRings()
    for _, r in ipairs(ringParts) do
        if r and r.Parent then r:Destroy() end
    end
    ringParts = {}
end

local saturnAngle = 0

local function startSaturn()
    saturnActive = true
    saturnBtn.Text = "🟢  Saturn Rings  —  ON"
    TweenService:Create(saturnBtnStroke, TweenInfo.new(0.2), { Color = Color3.fromRGB(0, 180, 80) }):Play()
    createRings()

    saturnConnection = RunService.Heartbeat:Connect(function(dt)
        if not saturnActive then return end
        local char = player.Character
        if not char then return end
        local root = char:FindFirstChild("HumanoidRootPart")
        if not root then return end

        saturnAngle = saturnAngle + 15 * dt -- very fast spin

        for i, ring in ipairs(ringParts) do
            if ring and ring.Parent then
                local tilt = math.rad(80)
                local offset = CFrame.Angles(tilt, saturnAngle + (i - 1) * math.rad(60), 0)
                ring.CFrame = root.CFrame * offset
            end
        end
    end)
end

local function stopSaturn()
    saturnActive = false
    if saturnConnection then saturnConnection:Disconnect() saturnConnection = nil end
    destroyRings()
    saturnBtn.Text = "🔴  Saturn Rings  —  OFF"
    TweenService:Create(saturnBtnStroke, TweenInfo.new(0.2), { Color = Color3.fromRGB(50, 50, 50) }):Play()
end

-- ========================
-- L Dance Logic
-- ========================

local lDanceAngle = 0

local function startLDance()
    lDanceActive = true
    lDanceBtn.Text = "🟢  L Dance  —  ON"
    TweenService:Create(lDanceBtnStroke, TweenInfo.new(0.2), { Color = Color3.fromRGB(0, 180, 80) }):Play()

    lDanceConnection = RunService.Heartbeat:Connect(function(dt)
        if not lDanceActive then return end
        local char = player.Character
        if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        local root = char:FindFirstChild("HumanoidRootPart")
        local leftArm = char:FindFirstChild("Left Arm") or char:FindFirstChild("LeftUpperArm")
        local rightArm = char:FindFirstChild("Right Arm") or char:FindFirstChild("RightUpperArm")
        local leftLeg = char:FindFirstChild("Left Leg") or char:FindFirstChild("LeftUpperLeg")
        local rightLeg = char:FindFirstChild("Right Leg") or char:FindFirstChild("RightUpperLeg")

        if not root then return end

        lDanceAngle = lDanceAngle + 8 * dt
        local bounce = math.sin(lDanceAngle * 3) * 0.3

        -- Bounce the whole character slightly
        root.CFrame = root.CFrame * CFrame.new(0, bounce * 0.5, 0)

        -- Swing arms in L pose style
        if leftArm then
            local motor = char:FindFirstChild("Torso") and char.Torso:FindFirstChild("Left Shoulder")
            if motor then
                motor.C0 = CFrame.new(-1, 0.5, 0) * CFrame.Angles(math.rad(-90 + math.sin(lDanceAngle * 3) * 20), 0, math.rad(-90))
            end
        end
        if rightArm then
            local motor = char:FindFirstChild("Torso") and char.Torso:FindFirstChild("Right Shoulder")
            if motor then
                motor.C0 = CFrame.new(1, 0.5, 0) * CFrame.Angles(math.rad(90 + math.sin(lDanceAngle * 3) * 20), 0, math.rad(90))
            end
        end
        if leftLeg then
            local motor = char:FindFirstChild("Torso") and char.Torso:FindFirstChild("Left Hip")
            if motor then
                motor.C0 = CFrame.new(-1, -1, 0) * CFrame.Angles(math.rad(math.sin(lDanceAngle * 3) * 30), 0, math.rad(-90))
            end
        end
        if rightLeg then
            local motor = char:FindFirstChild("Torso") and char.Torso:FindFirstChild("Right Hip")
            if motor then
                motor.C0 = CFrame.new(1, -1, 0) * CFrame.Angles(math.rad(-math.sin(lDanceAngle * 3) * 30), 0, math.rad(90))
            end
        end
    end)
end

local function stopLDance()
    lDanceActive = false
    if lDanceConnection then lDanceConnection:Disconnect() lDanceConnection = nil end
    lDanceBtn.Text = "🔴  L Dance  —  OFF"
    TweenService:Create(lDanceBtnStroke, TweenInfo.new(0.2), { Color = Color3.fromRGB(50, 50, 50) }):Play()

    -- Reset motors
    local char = player.Character
    if char then
        local torso = char:FindFirstChild("Torso")
        if torso then
            local ls = torso:FindFirstChild("Left Shoulder")
            local rs = torso:FindFirstChild("Right Shoulder")
            local lh = torso:FindFirstChild("Left Hip")
            local rh = torso:FindFirstChild("Right Hip")
            if ls then ls.C0 = CFrame.new(-1, 0.5, 0) * CFrame.Angles(0, 0, math.rad(-90)) end
            if rs then rs.C0 = CFrame.new(1, 0.5, 0) * CFrame.Angles(0, 0, math.rad(90)) end
            if lh then lh.C0 = CFrame.new(-1, -1, 0) * CFrame.Angles(0, 0, math.rad(-90)) end
            if rh then rh.C0 = CFrame.new(1, -1, 0) * CFrame.Angles(0, 0, math.rad(90)) end
        end
    end
end

saturnBtn.MouseButton1Click:Connect(function()
    if saturnActive then stopSaturn() else startSaturn() end
end)

lDanceBtn.MouseButton1Click:Connect(function()
    if lDanceActive then stopLDance() else startLDance() end
end)

-- ========================
-- Minimize / Expand
-- ========================

minBtn.MouseButton1Click:Connect(function()
    if minimized then return end
    minimized = true
    TweenService:Create(bar, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, 280, 0, MIN_HEIGHT)
    }):Play()
end)

maxBtn.MouseButton1Click:Connect(function()
    if not minimized then return end
    minimized = false
    TweenService:Create(bar, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, 280, 0, FULL_HEIGHT)
    }):Play()
end)

for _, b in ipairs({ minBtn, maxBtn }) do
    b.MouseEnter:Connect(function()
        TweenService:Create(b, TweenInfo.new(0.15), { BackgroundColor3 = Color3.fromRGB(40, 40, 40) }):Play()
    end)
    b.MouseLeave:Connect(function()
        TweenService:Create(b, TweenInfo.new(0.15), { BackgroundColor3 = Color3.fromRGB(28, 28, 28) }):Play()
    end)
end

-- ========================
-- Player List
-- ========================

local selectedButton = nil

local function createPlayerEntry(p)
    if p == player then return end
    local btn2 = Instance.new("TextButton")
    btn2.Size = UDim2.new(1, 0, 0, 26)
    btn2.BackgroundColor3 = Color3.fromRGB(24, 24, 24)
    btn2.BorderSizePixel = 0
    btn2.Text = "  " .. p.Name
    btn2.TextColor3 = Color3.fromRGB(170, 170, 170)
    btn2.Font = Enum.Font.Gotham
    btn2.TextSize = 11
    btn2.TextXAlignment = Enum.TextXAlignment.Left
    btn2.Name = p.Name
    btn2.Parent = scrollFrame

    local btn2Corner = Instance.new("UICorner")
    btn2Corner.CornerRadius = UDim.new(0, 6)
    btn2Corner.Parent = btn2

    btn2.MouseButton1Click:Connect(function()
        if selectedButton then
            TweenService:Create(selectedButton, TweenInfo.new(0.15), {
                BackgroundColor3 = Color3.fromRGB(24, 24, 24),
                TextColor3 = Color3.fromRGB(170, 170, 170)
            }):Play()
        end
        selectedButton = btn2
        selectedPlayerName = p.Name
        TweenService:Create(btn2, TweenInfo.new(0.15), {
            BackgroundColor3 = Color3.fromRGB(35, 35, 60),
            TextColor3 = Color3.fromRGB(220, 220, 255)
        }):Play()
    end)

    scrollFrame.CanvasSize = UDim2.new(0, 0, 0, listLayout.AbsoluteContentSize.Y + 8)
end

local function refreshList()
    for _, child in ipairs(scrollFrame:GetChildren()) do
        if child:IsA("TextButton") then child:Destroy() end
    end
    selectedButton = nil
    selectedPlayerName = nil
    for _, p in ipairs(Players:GetPlayers()) do
        createPlayerEntry(p)
    end
end

refreshList()
Players.PlayerAdded:Connect(function(p) task.wait(0.1) createPlayerEntry(p) end)
Players.PlayerRemoving:Connect(function(p)
    local entry = scrollFrame:FindFirstChild(p.Name)
    if entry then entry:Destroy() end
    if selectedPlayerName == p.Name then
        selectedPlayerName = nil
        selectedButton = nil
    end
    scrollFrame.CanvasSize = UDim2.new(0, 0, 0, listLayout.AbsoluteContentSize.Y + 8)
end)

-- ========================
-- VoidSpam
-- ========================

local function getRandomVoidPosition()
    local distance = math.random(2000000, 10000000)
    local sign = math.random(0, 1) == 0 and 1 or -1
    local axis = math.random(1, 2)
    if axis == 1 then
        return Vector3.new(distance * sign, 500, math.random(-500, 500))
    else
        return Vector3.new(math.random(-500, 500), 500, distance * sign)
    end
end

local function startVoid()
    originalPosition = rootPart.CFrame
    voidActive = true
    voidBtn.Text = "🟢  VoidSpam  —  ON"
    TweenService:Create(voidBtnStroke, TweenInfo.new(0.2), { Color = Color3.fromRGB(0, 180, 80) }):Play()

    spamConnection = task.spawn(function()
        while voidActive do
            local char = player.Character
            if char then
                local root = char:FindFirstChild("HumanoidRootPart")
                local hum = char:FindFirstChildOfClass("Humanoid")
                if root and hum then
                    -- keep health topped up so void doesnt kill
                    hum.Health = hum.MaxHealth
                    root.CFrame = CFrame.new(getRandomVoidPosition())
                    task.wait(spamInterval)
                    if voidActive and root and root.Parent then
                        hum.Health = hum.MaxHealth
                        root.CFrame = originalPosition
                    end
                end
            end
            task.wait(spamInterval)
        end
    end)
end

local function stopVoid()
    voidActive = false
    voidBtn.Text = "🔴  VoidSpam  —  OFF"
    TweenService:Create(voidBtnStroke, TweenInfo.new(0.2), { Color = Color3.fromRGB(50, 50, 50) }):Play()
    if originalPosition then
        local char = player.Character
        if char then
            local root = char:FindFirstChild("HumanoidRootPart")
            if root then root.CFrame = originalPosition end
        end
        originalPosition = nil
    end
end

-- ========================
-- Orbit
-- ========================

local function startOrbit()
    if not selectedPlayerName then
        orbitBtn.Text = "⚠️  Select a player first"
        task.wait(1.5)
        orbitBtn.Text = "🔴  Orbit  —  OFF"
        return
    end
    local targetPlayer = Players:FindFirstChild(selectedPlayerName)
    if not targetPlayer or not targetPlayer.Character then
        orbitBtn.Text = "⚠️  Target not found"
        task.wait(1.5)
        orbitBtn.Text = "🔴  Orbit  —  OFF"
        return
    end
    orbitActive = true
    orbitAngle = 0
    orbitBtn.Text = "🟢  Orbit  —  ON"
    TweenService:Create(orbitBtnStroke, TweenInfo.new(0.2), { Color = Color3.fromRGB(0, 180, 80) }):Play()
    orbitConnection = RunService.Heartbeat:Connect(function(dt)
        if not orbitActive then return end
        local tp = Players:FindFirstChild(selectedPlayerName)
        if not tp or not tp.Character then return end
        local tRoot = tp.Character:FindFirstChild("HumanoidRootPart")
        if not tRoot then return end
        local myChar = player.Character
        if not myChar then return end
        local myRoot = myChar:FindFirstChild("HumanoidRootPart")
        if not myRoot then return end
        orbitAngle = orbitAngle + orbitSpeed * dt
        local x = tRoot.Position.X + math.cos(orbitAngle) * orbitRadius
        local z = tRoot.Position.Z + math.sin(orbitAngle) * orbitRadius
        myRoot.CFrame = CFrame.new(Vector3.new(x, tRoot.Position.Y, z), tRoot.Position)
    end)
end

local function stopOrbit()
    orbitActive = false
    if orbitConnection then orbitConnection:Disconnect() orbitConnection = nil end
    orbitBtn.Text = "🔴  Orbit  —  OFF"
    TweenService:Create(orbitBtnStroke, TweenInfo.new(0.2), { Color = Color3.fromRGB(50, 50, 50) }):Play()
end

-- ========================
-- Coordinate Updater
-- ========================

RunService.Heartbeat:Connect(function()
    local char = player.Character
    if not char then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local pos = root.Position
    xLabel.Text = "X: " .. math.floor(pos.X)
    yLabel.Text = "Y: " .. math.floor(pos.Y)
    zLabel.Text = "Z: " .. math.floor(pos.Z)
end)

-- ========================
-- Button Wiring
-- ========================

voidBtn.MouseButton1Click:Connect(function()
    if voidActive then stopVoid() else startVoid() end
end)

orbitBtn.MouseButton1Click:Connect(function()
    if orbitActive then stopOrbit() else startOrbit() end
end)

for _, b in ipairs({ voidBtn, orbitBtn, emoteToggleBtn }) do
    b.MouseEnter:Connect(function()
        TweenService:Create(b, TweenInfo.new(0.15), { BackgroundColor3 = Color3.fromRGB(30, 30, 30) }):Play()
    end)
    b.MouseLeave:Connect(function()
        TweenService:Create(b, TweenInfo.new(0.15), { BackgroundColor3 = Color3.fromRGB(20, 20, 20) }):Play()
    end)
end

for _, b in ipairs({ saturnBtn, lDanceBtn }) do
    b.MouseEnter:Connect(function()
        TweenService:Create(b, TweenInfo.new(0.15), { BackgroundColor3 = Color3.fromRGB(30, 30, 30) }):Play()
    end)
    b.MouseLeave:Connect(function()
        TweenService:Create(b, TweenInfo.new(0.15), { BackgroundColor3 = Color3.fromRGB(20, 20, 20) }):Play()
    end)
end

-- ========================
-- Respawn Handling
-- ========================

player.CharacterAdded:Connect(function(newChar)
    character = newChar
    rootPart = newChar:WaitForChild("HumanoidRootPart")
    if voidActive then stopVoid() end
    if orbitActive then stopOrbit() end
    if saturnActive then stopSaturn() end
    if lDanceActive then stopLDance() end
end)
