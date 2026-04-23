-- Bro Code Menu
-- Speed | Jump Power | No Clip | Float

local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:wait()
local hum = char:WaitForChild("Humanoid")
local hrp = char:WaitForChild("HumanoidRootPart")

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "aigồ36"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Global
gui.DisplayOrder = 999999
gui.Parent = player:WaitForChild("PlayerGui")

-- Icon tròn (góc trái trên - chỗ cũ)
local icon = Instance.new("ImageButton")
icon.Name = "ToggleIcon"
icon.Size = UDim2.new(0, 45, 0, 45)
icon.Position = UDim2.new(0, 10, 0, 20)
icon.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
icon.BorderSizePixel = 2
icon.BorderColor3 = Color3.fromRGB(255, 200, 0)
icon.Image = "rbxasset://textures/ui/SheepIcon.png"
icon.ScaleType = Enum.ScaleType.Fit
icon.ZIndex = 2000
icon.Parent = gui

-- Menu chính (cách trên -25px)
local menu = Instance.new("ScrollingFrame")
menu.Name = "MainFrame"
menu.Size = UDim2.new(0.33, 0, 0.6, 0)
menu.Position = UDim2.new(0.67, 0, 0, -25)
menu.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
menu.BackgroundTransparency = 0
menu.BorderSizePixel = 1
menu.BorderColor3 = Color3.fromRGB(100, 100, 100)
menu.Visible = false
menu.ScrollBarThickness = 10
menu.ScrollBarImageColor3 = Color3.fromRGB(255, 200, 0)
menu.ZIndex = 1000
menu.Parent = gui

-- Hàm tăng ZIndex cho mọi phần tử con
local function raiseAll(guiObject, z)
    for _, v in ipairs(guiObject:GetDescendants()) do
        if v:IsA("GuiObject") then
            v.ZIndex = z
        end
    end
end

-- Menu nổi
raiseAll(menu, 1000)

-- Icon nổi cao hơn menu
raiseAll(icon, 2000)

-- Nội dung bên trong menu
local menuContent = Instance.new("Frame")
menuContent.Size = UDim2.new(1, 0, 0, 420)
menuContent.BackgroundTransparency = 1
menuContent.Parent = menu
menu.CanvasSize = UDim2.new(0, 0, 0, 440)

-- Tiêu đề
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.Position = UDim2.new(0, 0, 0, 0)
title.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
title.Text = "BRO CODE MENU"
title.TextColor3 = Color3.fromRGB(255, 200, 0)
title.TextSize = 20
title.Font = Enum.Font.GothamBold
title.ZIndex = 1000
title.Parent = menuContent

-- Nút đóng
local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 40, 0, 40)
closeBtn.Position = UDim2.new(1, -45, 0, 0)
closeBtn.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255,255,255)
closeBtn.TextSize = 20
closeBtn.ZIndex = 1000
closeBtn.Parent = menuContent

local currentY = 50

-- ==================== THANH 1: SPEED ====================
local SpeedFrame = Instance.new("Frame")
SpeedFrame.Size = UDim2.new(1, -20, 0, 70)
SpeedFrame.Position = UDim2.new(0, 10, 0, currentY)
SpeedFrame.BackgroundTransparency = 1
SpeedFrame.ZIndex = 1000
SpeedFrame.Parent = menuContent

local SpeedLabel = Instance.new("TextLabel")
SpeedLabel.Size = UDim2.new(1, 0, 0, 25)
SpeedLabel.Text = "⚡ SPEED"
SpeedLabel.TextColor3 = Color3.fromRGB(255,255,255)
SpeedLabel.TextSize = 16
SpeedLabel.Font = Enum.Font.GothamBold
SpeedLabel.BackgroundTransparency = 1
SpeedLabel.TextXAlignment = Enum.TextXAlignment.Left
SpeedLabel.ZIndex = 1000
SpeedLabel.Parent = SpeedFrame

local SpeedNumber = Instance.new("TextLabel")
SpeedNumber.Size = UDim2.new(0, 60, 0, 25)
SpeedNumber.Position = UDim2.new(1, -65, 0, 0)
SpeedNumber.Text = "16"
SpeedNumber.TextColor3 = Color3.fromRGB(255, 200, 0)
SpeedNumber.TextSize = 16
SpeedNumber.Font = Enum.Font.GothamBold
SpeedNumber.BackgroundTransparency = 1
SpeedNumber.TextXAlignment = Enum.TextXAlignment.Right
SpeedNumber.ZIndex = 1000
SpeedNumber.Parent = SpeedFrame

local SpeedBarBG = Instance.new("Frame")
SpeedBarBG.Size = UDim2.new(1, 0, 0, 30)
SpeedBarBG.Position = UDim2.new(0, 0, 0, 35)
SpeedBarBG.BackgroundColor3 = Color3.fromRGB(60,60,60)
SpeedBarBG.ZIndex = 1000
SpeedBarBG.Parent = SpeedFrame

local SpeedFill = Instance.new("Frame")
SpeedFill.Size = UDim2.new(16/200, 0, 1, 0)
SpeedFill.BackgroundColor3 = Color3.fromRGB(0, 150, 200)
SpeedFill.ZIndex = 1000
SpeedFill.Parent = SpeedBarBG

local value1 = 16/200
local dragging1 = false

local slider1 = Instance.new("TextButton")
slider1.Size = UDim2.new(1, 0, 1, 0)
slider1.BackgroundTransparency = 1
slider1.Text = ""
slider1.ZIndex = 1000
slider1.Parent = SpeedBarBG

slider1.MouseButton1Down:Connect(function() dragging1 = true end)
slider1.MouseButton1Up:Connect(function() dragging1 = false end)
slider1.MouseMoved:Connect(function()
    if dragging1 and menu.Visible then
        local mouse = player:GetMouse()
        local barPos = SpeedBarBG.AbsolutePosition.X
        local barWidth = SpeedBarBG.AbsoluteSize.X
        if barWidth > 0 then
            local x = (mouse.X - barPos) / barWidth
            x = math.clamp(x, 0, 1)
            value1 = x
            SpeedFill.Size = UDim2.new(value1, 0, 1, 0)
            local val = math.floor(value1 * 200)
            SpeedNumber.Text = tostring(val)
            if hum and hum.Parent then hum.WalkSpeed = val end
        end
    end
end)

currentY = currentY + 85

-- ==================== THANH 2: JUMP POWER ====================
local JumpFrame = Instance.new("Frame")
JumpFrame.Size = UDim2.new(1, -20, 0, 70)
JumpFrame.Position = UDim2.new(0, 10, 0, currentY)
JumpFrame.BackgroundTransparency = 1
JumpFrame.ZIndex = 1000
JumpFrame.Parent = menuContent

local JumpLabel = Instance.new("TextLabel")
JumpLabel.Size = UDim2.new(1, 0, 0, 25)
JumpLabel.Text = "🦘 JUMP POWER"
JumpLabel.TextColor3 = Color3.fromRGB(255,255,255)
JumpLabel.TextSize = 16
JumpLabel.Font = Enum.Font.GothamBold
JumpLabel.BackgroundTransparency = 1
JumpLabel.TextXAlignment = Enum.TextXAlignment.Left
JumpLabel.ZIndex = 1000
JumpLabel.Parent = JumpFrame

local JumpNumber = Instance.new("TextLabel")
JumpNumber.Size = UDim2.new(0, 60, 0, 25)
JumpNumber.Position = UDim2.new(1, -65, 0, 0)
JumpNumber.Text = "50"
JumpNumber.TextColor3 = Color3.fromRGB(255, 200, 0)
JumpNumber.TextSize = 16
JumpNumber.Font = Enum.Font.GothamBold
JumpNumber.BackgroundTransparency = 1
JumpNumber.TextXAlignment = Enum.TextXAlignment.Right
JumpNumber.ZIndex = 1000
JumpNumber.Parent = JumpFrame

local JumpBarBG = Instance.new("Frame")
JumpBarBG.Size = UDim2.new(1, 0, 0, 30)
JumpBarBG.Position = UDim2.new(0, 0, 0, 35)
JumpBarBG.BackgroundColor3 = Color3.fromRGB(60,60,60)
JumpBarBG.ZIndex = 1000
JumpBarBG.Parent = JumpFrame

local JumpFill = Instance.new("Frame")
JumpFill.Size = UDim2.new(50/200, 0, 1, 0)
JumpFill.BackgroundColor3 = Color3.fromRGB(0, 150, 200)
JumpFill.ZIndex = 1000
JumpFill.Parent = JumpBarBG

local value2 = 50/200
local dragging2 = false

local slider2 = Instance.new("TextButton")
slider2.Size = UDim2.new(1, 0, 1, 0)
slider2.BackgroundTransparency = 1
slider2.Text = ""
slider2.ZIndex = 1000
slider2.Parent = JumpBarBG

slider2.MouseButton1Down:Connect(function() dragging2 = true end)
slider2.MouseButton1Up:Connect(function() dragging2 = false end)
slider2.MouseMoved:Connect(function()
    if dragging2 and menu.Visible then
        local mouse = player:GetMouse()
        local barPos = JumpBarBG.AbsolutePosition.X
        local barWidth = JumpBarBG.AbsoluteSize.X
        if barWidth > 0 then
            local x = (mouse.X - barPos) / barWidth
            x = math.clamp(x, 0, 1)
            value2 = x
            JumpFill.Size = UDim2.new(value2, 0, 1, 0)
            local val = math.floor(value2 * 200)
            JumpNumber.Text = tostring(val)
            if hum and hum.Parent then hum.JumpPower = val end
        end
    end
end)

currentY = currentY + 85

-- No Clip
local noclipActive = false
local noclipBtn = Instance.new("TextButton")
noclipBtn.Size = UDim2.new(0.9, 0, 0, 45)
noclipBtn.Position = UDim2.new(0.05, 0, 0, currentY)
noclipBtn.BackgroundColor3 = Color3.fromRGB(50,50,50)
noclipBtn.Text = "[ OFF ] 🔧 NO CLIP"
noclipBtn.TextColor3 = Color3.fromRGB(255,255,255)
noclipBtn.TextSize = 16
noclipBtn.Font = Enum.Font.Gotham
noclipBtn.ZIndex = 1000
noclipBtn.Parent = menuContent

noclipBtn.MouseButton1Click:Connect(function()
    noclipActive = not noclipActive
    noclipBtn.Text = (noclipActive and "[ ON ] " or "[ OFF ] ") .. "🔧 NO CLIP"
    noclipBtn.BackgroundColor3 = noclipActive and Color3.fromRGB(0,100,0) or Color3.fromRGB(50,50,50)
end)

currentY = currentY + 60

-- Float
local floatActive = false
local floatBtn = Instance.new("TextButton")
floatBtn.Size = UDim2.new(0.9, 0, 0, 45)
floatBtn.Position = UDim2.new(0.05, 0, 0, currentY)
floatBtn.BackgroundColor3 = Color3.fromRGB(50,50,50)
floatBtn.Text = "[ OFF ] 🌊 FLOAT"
floatBtn.TextColor3 = Color3.fromRGB(255,255,255)
floatBtn.TextSize = 16
floatBtn.Font = Enum.Font.Gotham
floatBtn.ZIndex = 1000
floatBtn.Parent = menuContent

floatBtn.MouseButton1Click:Connect(function()
    floatActive = not floatActive
    floatBtn.Text = (floatActive and "[ ON ] " or "[ OFF ] ") .. "🌊 FLOAT"
    floatBtn.BackgroundColor3 = floatActive and Color3.fromRGB(0,100,0) or Color3.fromRGB(50,50,50)
end)

currentY = currentY + 60
menuContent.Size = UDim2.new(1, 0, 0, currentY + 20)
menu.CanvasSize = UDim2.new(0, 0, 0, currentY + 30)

-- Thả chuột
game:GetService("UserInputService").InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging1 = false
        dragging2 = false
    end
end)

-- Duy trì giá trị
game:GetService("RunService").Heartbeat:Connect(function()
    if hum and hum.Parent then
        local speedVal = math.floor(value1 * 200)
        local jumpVal = math.floor(value2 * 200)
        if hum.WalkSpeed ~= speedVal then hum.WalkSpeed = speedVal end
        if hum.JumpPower ~= jumpVal then hum.JumpPower = jumpVal end
    end
end)

-- No Clip
game:GetService("RunService").Stepped:Connect(function()
    if noclipActive and char and char.Parent then
        for _, part in pairs(char:GetChildren()) do
            if part:IsA("BasePart") and part.CanCollide and part.Name ~= "HumanoidRootPart" then
                part.CanCollide = false
            end
        end
    end
end)

-- Float
game:GetService("RunService").Heartbeat:Connect(function()
    if floatActive and hrp and hrp.Parent and hrp.Velocity.Y < 0 then
        hrp.Velocity = Vector3.new(hrp.Velocity.X, 0, hrp.Velocity.Z)
    end
end)

-- Mở/đóng menu
local menuOpen = false
icon.MouseButton1Click:Connect(function()
    menuOpen = not menuOpen
    menu.Visible = menuOpen
end)

closeBtn.MouseButton1Click:Connect(function()
    menu.Visible = false
    menuOpen = false
end)

-- Reset khi respawn
player.CharacterAdded:Connect(function(newChar)
    char = newChar
    hum = char:WaitForChild("Humanoid")
    hrp = char:WaitForChild("HumanoidRootPart")
    hum.WalkSpeed = math.floor(value1 * 200)
    hum.JumpPower = math.floor(value2 * 200)
end)

print("✅ BRO CODE MENU - Icon và menu đã nổi lên trên cùng!")
print("📌 ZIndex: Icon = 2000, Menu = 1000")
print("📌 DisplayOrder = 999999, Global ZIndex")