local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

local flying = false
local flySpeed = 50
local noclipEnabled = true
local flyActive = false
local character = LocalPlayer.Character
local humanoid = character and character:FindFirstChild("Humanoid")
local root = character and character:FindFirstChild("HumanoidRootPart")
local bodyVelocity = nil
local bodyGyro = nil

local screenGui = Instance.new("ScreenGui")
screenGui.Parent = game.CoreGui
screenGui.Name = "WindUI"

local mainFrame = Instance.new("Frame")
mainFrame.Parent = screenGui
mainFrame.Size = UDim2.new(0, 450, 0, 500)
mainFrame.Position = UDim2.new(0.5, -225, 0.5, -250)
mainFrame.BackgroundColor3 = Color3.fromRGB(12, 12, 22)
mainFrame.BackgroundTransparency = 0.1
mainFrame.BorderSizePixel = 0
mainFrame.ClipsDescendants = true

local blur = Instance.new("BlurEffect")
blur.Parent = mainFrame
blur.Size = 8

local corner = Instance.new("UICorner")
corner.Parent = mainFrame
corner.CornerRadius = UDim.new(0, 14)

local stroke = Instance.new("UIStroke")
stroke.Parent = mainFrame
stroke.Color = Color3.fromRGB(0, 200, 255)
stroke.Thickness = 2
stroke.Transparency = 0.4

local titleBar = Instance.new("Frame")
titleBar.Parent = mainFrame
titleBar.Size = UDim2.new(1, 0, 0, 50)
titleBar.BackgroundColor3 = Color3.fromRGB(0, 200, 255)
titleBar.BackgroundTransparency = 0.2
titleBar.BorderSizePixel = 0

local titleCorner = Instance.new("UICorner")
titleCorner.Parent = titleBar
titleCorner.CornerRadius = UDim.new(0, 14)

local title = Instance.new("TextLabel")
title.Parent = titleBar
title.Size = UDim2.new(1, -50, 1, 0)
title.Position = UDim2.new(0, 20, 0, 0)
title.BackgroundTransparency = 1
title.Text = "WIND CONTROL"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 20
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left

local closeBtn = Instance.new("TextButton")
closeBtn.Parent = titleBar
closeBtn.Size = UDim2.new(0, 32, 0, 32)
closeBtn.Position = UDim2.new(1, -40, 0, 9)
closeBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
closeBtn.BackgroundTransparency = 0.6
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.TextSize = 16
closeBtn.Font = Enum.Font.GothamBold
closeBtn.BorderSizePixel = 0

local closeCorner = Instance.new("UICorner")
closeCorner.Parent = closeBtn
closeCorner.CornerRadius = UDim.new(0, 8)

closeBtn.MouseButton1Click:Connect(function()
    mainFrame.Visible = false
    openBtn.Visible = true
end)

local openBtn = Instance.new("TextButton")
openBtn.Parent = screenGui
openBtn.Size = UDim2.new(0, 55, 0, 55)
openBtn.Position = UDim2.new(1, -75, 0, 25)
openBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 255)
openBtn.BackgroundTransparency = 0.15
openBtn.Text = "W"
openBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
openBtn.TextSize = 28
openBtn.Font = Enum.Font.GothamBold
openBtn.BorderSizePixel = 0
openBtn.Visible = false

local openCorner = Instance.new("UICorner")
openCorner.Parent = openBtn
openCorner.CornerRadius = UDim.new(0, 14)

local openStroke = Instance.new("UIStroke")
openStroke.Parent = openBtn
openStroke.Color = Color3.fromRGB(0, 200, 255)
openStroke.Thickness = 2
openStroke.Transparency = 0.4

openBtn.MouseButton1Click:Connect(function()
    mainFrame.Visible = true
    openBtn.Visible = false
end)

local leftPanel = Instance.new("Frame")
leftPanel.Parent = mainFrame
leftPanel.Size = UDim2.new(0, 80, 1, -50)
leftPanel.Position = UDim2.new(0, 0, 0, 50)
leftPanel.BackgroundColor3 = Color3.fromRGB(20, 20, 35)
leftPanel.BackgroundTransparency = 0.3
leftPanel.BorderSizePixel = 0

local leftCorner = Instance.new("UICorner")
leftCorner.Parent = leftPanel
leftCorner.CornerRadius = UDim.new(0, 0)

local rightPanel = Instance.new("Frame")
rightPanel.Parent = mainFrame
rightPanel.Size = UDim2.new(1, -90, 1, -60)
rightPanel.Position = UDim2.new(0, 85, 0, 55)
rightPanel.BackgroundColor3 = Color3.fromRGB(15, 15, 28)
rightPanel.BackgroundTransparency = 0.2
rightPanel.BorderSizePixel = 0

local rightCorner = Instance.new("UICorner")
rightCorner.Parent = rightPanel
rightCorner.CornerRadius = UDim.new(0, 10)

local charTab = Instance.new("Frame")
charTab.Parent = rightPanel
charTab.Size = UDim2.new(1, 0, 1, 0)
charTab.BackgroundTransparency = 1
charTab.Visible = true

local charTitle = Instance.new("TextLabel")
charTitle.Parent = charTab
charTitle.Size = UDim2.new(1, 0, 0, 30)
charTitle.Position = UDim2.new(0, 10, 0, 0)
charTitle.BackgroundTransparency = 1
charTitle.Text = "CHARACTER"
charTitle.TextColor3 = Color3.fromRGB(0, 200, 255)
charTitle.TextSize = 16
charTitle.Font = Enum.Font.GothamBold
charTitle.TextXAlignment = Enum.TextXAlignment.Left

local function createToggle(label, defaultState, yPos, callback)
    local frame = Instance.new("Frame")
    frame.Parent = charTab
    frame.Size = UDim2.new(0.95, 0, 0, 42)
    frame.Position = UDim2.new(0.025, 0, 0, yPos)
    frame.BackgroundColor3 = Color3.fromRGB(30, 30, 55)
    frame.BackgroundTransparency = 0.6
    frame.BorderSizePixel = 0

    local frameCorner = Instance.new("UICorner")
    frameCorner.Parent = frame
    frameCorner.CornerRadius = UDim.new(0, 8)

    local labelText = Instance.new("TextLabel")
    labelText.Parent = frame
    labelText.Size = UDim2.new(0.6, 0, 1, 0)
    labelText.Position = UDim2.new(0, 12, 0, 0)
    labelText.BackgroundTransparency = 1
    labelText.Text = label
    labelText.TextColor3 = Color3.fromRGB(200, 200, 255)
    labelText.TextSize = 14
    labelText.Font = Enum.Font.GothamBold
    labelText.TextXAlignment = Enum.TextXAlignment.Left

    local toggleBtn = Instance.new("TextButton")
    toggleBtn.Parent = frame
    toggleBtn.Size = UDim2.new(0, 50, 0, 28)
    toggleBtn.Position = UDim2.new(1, -65, 0, 7)
    toggleBtn.BackgroundColor3 = defaultState and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(60, 60, 80)
    toggleBtn.Text = defaultState and "ON" or "OFF"
    toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    toggleBtn.TextSize = 12
    toggleBtn.Font = Enum.Font.GothamBold
    toggleBtn.BorderSizePixel = 0

    local toggleCorner = Instance.new("UICorner")
    toggleCorner.Parent = toggleBtn
    toggleCorner.CornerRadius = UDim.new(0, 6)

    local state = defaultState

    toggleBtn.MouseButton1Click:Connect(function()
        state = not state
        toggleBtn.BackgroundColor3 = state and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(60, 60, 80)
        toggleBtn.Text = state and "ON" or "OFF"
        if callback then callback(state) end
    end)

    return toggleBtn
end

local speedFrame = Instance.new("Frame")
speedFrame.Parent = charTab
speedFrame.Size = UDim2.new(0.95, 0, 0, 55)
speedFrame.Position = UDim2.new(0.025, 0, 0, 175)
speedFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 55)
speedFrame.BackgroundTransparency = 0.6
speedFrame.BorderSizePixel = 0

local speedCorner = Instance.new("UICorner")
speedCorner.Parent = speedFrame
speedCorner.CornerRadius = UDim.new(0, 8)

local speedLabel = Instance.new("TextLabel")
speedLabel.Parent = speedFrame
speedLabel.Size = UDim2.new(0.6, 0, 0.5, 0)
speedLabel.Position = UDim2.new(0, 12, 0, 0)
speedLabel.BackgroundTransparency = 1
speedLabel.Text = "Speed: " .. flySpeed
speedLabel.TextColor3 = Color3.fromRGB(200, 200, 255)
speedLabel.TextSize = 14
speedLabel.Font = Enum.Font.GothamBold
speedLabel.TextXAlignment = Enum.TextXAlignment.Left

local slider = Instance.new("TextButton")
slider.Parent = speedFrame
slider.Size = UDim2.new(0.7, 0, 0, 6)
slider.Position = UDim2.new(0.15, 0, 0.7, 0)
slider.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
slider.BorderSizePixel = 0
slider.Text = ""

local sliderCorner = Instance.new("UICorner")
sliderCorner.Parent = slider
sliderCorner.CornerRadius = UDim.new(0, 3)

local sliderFill = Instance.new("Frame")
sliderFill.Parent = slider
sliderFill.Size = UDim2.new(flySpeed / 200, 0, 1, 0)
sliderFill.BackgroundColor3 = Color3.fromRGB(0, 200, 255)
sliderFill.BorderSizePixel = 0

local fillCorner = Instance.new("UICorner")
fillCorner.Parent = sliderFill
fillCorner.CornerRadius = UDim.new(0, 3)

local speedValue = Instance.new("TextLabel")
speedValue.Parent = speedFrame
speedValue.Size = UDim2.new(0.3, 0, 0.5, 0)
speedValue.Position = UDim2.new(0.7, 0, 0, 0)
speedValue.BackgroundTransparency = 1
speedValue.Text = tostring(flySpeed)
speedValue.TextColor3 = Color3.fromRGB(0, 200, 255)
speedValue.TextSize = 14
speedValue.Font = Enum.Font.GothamBold
speedValue.TextXAlignment = Enum.TextXAlignment.Right

local dragging = false
local function updateSlider(mouseX)
    local relativeX = math.clamp((mouseX - slider.AbsolutePosition.X) / slider.AbsoluteSize.X, 0, 1)
    flySpeed = math.floor(relativeX * 200)
    if flySpeed < 1 then flySpeed = 1 end
    sliderFill.Size = UDim2.new(flySpeed / 200, 0, 1, 0)
    speedLabel.Text = "Speed: " .. flySpeed
    speedValue.Text = tostring(flySpeed)
end

slider.MouseButton1Down:Connect(function()
    dragging = true
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        updateSlider(input.Position.X)
    end
end)

local speedBtn = Instance.new("TextButton")
speedBtn.Parent = speedFrame
speedBtn.Size = UDim2.new(1, 0, 1, 0)
speedBtn.BackgroundTransparency = 1
speedBtn.Text = ""
speedBtn.MouseButton1Click:Connect(function()
    local newSpeed = flySpeed + 5
    if newSpeed > 200 then newSpeed = 1 end
    flySpeed = newSpeed
    sliderFill.Size = UDim2.new(flySpeed / 200, 0, 1, 0)
    speedLabel.Text = "Speed: " .. flySpeed
    speedValue.Text = tostring(flySpeed)
end)

local noclipToggle = createToggle("Noclip", true, 45, function(state)
    noclipEnabled = state
    if state then
        local char = LocalPlayer.Character
        if char then
            for _, part in pairs(char:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = false
                end
            end
        end
    else
        local char = LocalPlayer.Character
        if char then
            for _, part in pairs(char:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = true
                end
            end
        end
    end
end)

local flyToggle = createToggle("Fly", false, 95, function(state)
    flyActive = state
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChild("Humanoid")
    
    if not char or not hrp or not hum then return end
    
    if state then
        if bodyVelocity then bodyVelocity:Destroy() end
        if bodyGyro then bodyGyro:Destroy() end
        
        hum.PlatformStand = true
        bodyVelocity = Instance.new("BodyVelocity")
        bodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
        bodyVelocity.Velocity = Vector3.new(0, 0, 0)
        bodyVelocity.Parent = hrp
        
        bodyGyro = Instance.new("BodyGyro")
        bodyGyro.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
        bodyGyro.P = 100000
        bodyGyro.D = 5000
        bodyGyro.CFrame = hrp.CFrame
        bodyGyro.Parent = hrp
        
        spawn(function()
            while flyActive and hrp and hrp.Parent do
                local move = Vector3.new(0, 0, 0)
                if UserInputService:IsKeyDown(Enum.KeyCode.W) then move = move + hrp.CFrame.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.S) then move = move - hrp.CFrame.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.A) then move = move - hrp.CFrame.RightVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.D) then move = move + hrp.CFrame.RightVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.Space) then move = move + Vector3.new(0, 1, 0) end
                if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then move = move - Vector3.new(0, 1, 0) end
                
                if move.Magnitude > 0 then
                    bodyVelocity.Velocity = move.Unit * flySpeed
                else
                    bodyVelocity.Velocity = Vector3.new(0, 0, 0)
                end
                
                if bodyGyro then
                    bodyGyro.CFrame = hrp.CFrame
                end
                
                RunService.Heartbeat:Wait()
            end
        end)
    else
        hum.PlatformStand = false
        if bodyVelocity then bodyVelocity:Destroy() bodyVelocity = nil end
        if bodyGyro then bodyGyro:Destroy() bodyGyro = nil end
    end
end)

local speedToggle = createToggle("Speed Boost", false, 145, function(state)
    if state then
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChild("Humanoid")
        if hum then
            hum.WalkSpeed = flySpeed
        end
    else
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChild("Humanoid")
        if hum then
            hum.WalkSpeed = 16
        end
    end
end)

local btnChar = Instance.new("TextButton")
btnChar.Parent = leftPanel
btnChar.Size = UDim2.new(1, -10, 0, 50)
btnChar.Position = UDim2.new(0, 5, 0, 10)
btnChar.BackgroundColor3 = Color3.fromRGB(0, 200, 255)
btnChar.BackgroundTransparency = 0.2
btnChar.Text = "CHARACTER"
btnChar.TextColor3 = Color3.fromRGB(255, 255, 255)
btnChar.TextSize = 11
btnChar.Font = Enum.Font.GothamBold
btnChar.BorderSizePixel = 0
btnChar.TextWrapped = true

local btnCorner = Instance.new("UICorner")
btnCorner.Parent = btnChar
btnCorner.CornerRadius = UDim.new(0, 8)

btnChar.MouseButton1Click:Connect(function()
    charTab.Visible = true
end)

local function noclipLoop()
    while wait(0.2) do
        if noclipEnabled then
            local char = LocalPlayer.Character
            if char then
                for _, part in pairs(char:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end
        end
    end
end

spawn(noclipLoop)

print("WindUI Loaded")
