--// Da Hood Script v6 - FIXED & CHELKA DOWN
--// Delta Executor Compatible

repeat task.wait() until game:IsLoaded()

--==============================================
-- СЕРВИСЫ
--==============================================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local VirtualUser = game:GetService("VirtualUser")

local LocalPlayer = Players.LocalPlayer
if not LocalPlayer then
    LocalPlayer = Players:WaitForChild("LocalPlayer")
end

local playerGui = LocalPlayer:FindFirstChild("PlayerGui")
if not playerGui then
    playerGui = Instance.new("PlayerGui")
    playerGui.Parent = LocalPlayer
end

local Camera = workspace.CurrentCamera

--==============================================
-- НАСТРОЙКИ
--==============================================
local Settings = {
    Aimlock = false,
    Triggerbot = false,
    InfiniteJump = false,
    SpeedHack = false,
    Fly = false,
    Noclip = false,
    BunnyHop = false,
    BoxESP = false,
    NameESP = false,
    AntiAFK = false,
    AntiVoid = false,
    FOVChanger = false
}

--==============================================
-- GUI
--==============================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "DaHoodV6"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = playerGui

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(260, 320)
Main.Position = UDim2.new(0.5, -130, 0.5, -160)
Main.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
Main.BorderSizePixel = 0
Main.Active = true
Main.Parent = ScreenGui

Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 10)

local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 28)
TitleBar.BackgroundColor3 = Color3.fromRGB(25, 25, 32)
TitleBar.BorderSizePixel = 0
TitleBar.Parent = Main

Instance.new("UICorner", TitleBar).CornerRadius = UDim.new(0, 10)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -60, 1, 0)
Title.Position = UDim2.fromOffset(10, 0)
Title.BackgroundTransparency = 1
Title.Text = "DA HOOD"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 11
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TitleBar

local MinimizeBtn = Instance.new("TextButton")
MinimizeBtn.Size = UDim2.fromOffset(20, 20)
MinimizeBtn.Position = UDim2.new(1, -50, 0, 4)
MinimizeBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
MinimizeBtn.Text = "—"
MinimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeBtn.Font = Enum.Font.GothamBold
MinimizeBtn.TextSize = 12
MinimizeBtn.AutoButtonColor = false
MinimizeBtn.BorderSizePixel = 0
MinimizeBtn.Parent = TitleBar

Instance.new("UICorner", MinimizeBtn).CornerRadius = UDim.new(0, 5)

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.fromOffset(20, 20)
CloseBtn.Position = UDim2.new(1, -25, 0, 4)
CloseBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
CloseBtn.Text = "×"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 12
CloseBtn.AutoButtonColor = false
CloseBtn.BorderSizePixel = 0
CloseBtn.Parent = TitleBar

Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 5)

-- Чёлка (ниже, не мешает macro)
local Chelka = Instance.new("TextButton")
Chelka.Size = UDim2.fromOffset(70, 22)
Chelka.BackgroundColor3 = Color3.fromRGB(25, 25, 32)
Chelka.Text = "DA HOOD"
Chelka.TextColor3 = Color3.fromRGB(255, 255, 255)
Chelka.Font = Enum.Font.GothamBold
Chelka.TextSize = 10
Chelka.AutoButtonColor = false
Chelka.BorderSizePixel = 0
Chelka.Visible = false
Chelka.Parent = ScreenGui

Instance.new("UICorner", Chelka).CornerRadius = UDim.new(0, 8)

local minimized = false

MinimizeBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    if minimized then
        Main.Visible = false
        Chelka.Visible = true
        -- Чёлка ВНИЗУ экрана (не мешает macro наверху)
        Chelka.Position = UDim2.new(0.5, -35, 0.85, 0)
    else
        Main.Visible = true
        Chelka.Visible = false
    end
end)

Chelka.MouseButton1Click:Connect(function()
    minimized = false
    Main.Visible = true
    Chelka.Visible = false
end)

CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

local Content = Instance.new("ScrollingFrame")
Content.Size = UDim2.new(1, 0, 1, -28)
Content.Position = UDim2.new(0, 0, 0, 28)
Content.BackgroundTransparency = 1
Content.BorderSizePixel = 0
Content.ScrollBarThickness = 2
Content.ScrollBarImageColor3 = Color3.fromRGB(100, 80, 255)
Content.CanvasSize = UDim2.new(0, 0, 0, 0)
Content.AutomaticCanvasSize = Enum.AutomaticSize.Y
Content.Parent = Main

local ListLayout = Instance.new("UIListLayout")
ListLayout.Padding = UDim.new(0, 3)
ListLayout.SortOrder = Enum.SortOrder.LayoutOrder
ListLayout.Parent = Content

--==============================================
-- ТУМБЛЕР
--==============================================
local function MakeToggle(name, settingName)
    local Row = Instance.new("Frame")
    Row.Size = UDim2.new(1, -12, 0, 28)
    Row.Position = UDim2.fromOffset(6, 0)
    Row.BackgroundColor3 = Color3.fromRGB(30, 30, 38)
    Row.BorderSizePixel = 0
    Row.Parent = Content

    Instance.new("UICorner", Row).CornerRadius = UDim.new(0, 6)

    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, -55, 1, 0)
    Label.Position = UDim2.fromOffset(8, 0)
    Label.BackgroundTransparency = 1
    Label.Text = name
    Label.TextColor3 = Color3.fromRGB(255, 255, 255)
    Label.Font = Enum.Font.GothamMedium
    Label.TextSize = 10
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Row

    local Toggle = Instance.new("TextButton")
    Toggle.Size = UDim2.fromOffset(32, 16)
    Toggle.Position = UDim2.new(1, -38, 0.5, -8)
    Toggle.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    Toggle.Text = ""
    Toggle.AutoButtonColor = false
    Toggle.BorderSizePixel = 0
    Toggle.Parent = Row

    Instance.new("UICorner", Toggle).CornerRadius = UDim.new(0, 8)

    local Knob = Instance.new("Frame")
    Knob.Size = UDim2.fromOffset(12, 12)
    Knob.Position = UDim2.fromOffset(2, 2)
    Knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Knob.BorderSizePixel = 0
    Knob.Parent = Toggle

    Instance.new("UICorner", Knob).CornerRadius = UDim.new(0, 6)

    Toggle.MouseButton1Click:Connect(function()
        Settings[settingName] = not Settings[settingName]
        local state = Settings[settingName]

        Toggle.BackgroundColor3 = state and Color3.fromRGB(100, 80, 255) or Color3.fromRGB(50, 50, 60)
        Knob.Position = state and UDim2.fromOffset(18, 2) or UDim2.fromOffset(2, 2)
    end)
end

--==============================================
-- СОЗДАНИЕ ТУМБЛЕРОВ
--==============================================
MakeToggle("Aimlock", "Aimlock")
MakeToggle("Triggerbot", "Triggerbot")
MakeToggle("Infinite Jump", "InfiniteJump")
MakeToggle("Speed Hack", "SpeedHack")
MakeToggle("Fly", "Fly")
MakeToggle("Noclip", "Noclip")
MakeToggle("Bunny Hop", "BunnyHop")
MakeToggle("Box ESP", "BoxESP")
MakeToggle("Name ESP", "NameESP")
MakeToggle("Anti AFK", "AntiAFK")
MakeToggle("Anti Void", "AntiVoid")
MakeToggle("FOV Changer", "FOVChanger")

--==============================================
-- ФУНКЦИИ
--==============================================
local AimTarget = nil

local function GetNearestTarget()
    if not LocalPlayer.Character then return nil end
    local root = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not root then return nil end

    local nearest = nil
    local nearestDist = 200

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            local char = player.Character
            if char then
                local targetRoot = char:FindFirstChild("HumanoidRootPart")
                local humanoid = char:FindFirstChildOfClass("Humanoid")
                if targetRoot and humanoid and humanoid.Health > 0 then
                    local dist = (targetRoot.Position - root.Position).Magnitude
                    if dist < nearestDist then
                        nearestDist = dist
                        nearest = char
                    end
                end
            end
        end
    end
    return nearest
end

-- Aimlock (плавный через lerp)
RunService.RenderStepped:Connect(function()
    if not Settings.Aimlock then
        AimTarget = nil
        return
    end

    local target = GetNearestTarget()
    if not target then
        AimTarget = nil
        return
    end

    local head = target:FindFirstChild("Head")
    if not head then return end

    AimTarget = head

    local lookAt = CFrame.new(Camera.CFrame.Position, head.Position)
    Camera.CFrame = Camera.CFrame:Lerp(lookAt, 0.3)
end)

-- Triggerbot
RunService.Heartbeat:Connect(function()
    if not Settings.Triggerbot then return end
    if not AimTarget then return end

    local screenPos, onScreen = Camera:WorldToScreenPoint(AimTarget.Position)
    if not onScreen then return end

    local center = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    local dist = (Vector2.new(screenPos.X, screenPos.Y) - center).Magnitude

    if dist < 80 then
        pcall(function()
            local tool = LocalPlayer.Character:FindFirstChildOfClass("Tool")
            if tool then
                tool:Activate()
                task.wait(0.05)
                tool:Deactivate()
            end
        end)
    end
end)

-- Infinite Jump + Bunny Hop
local LastJumpTime = 0

UserInputService.JumpRequest:Connect(function()
    local character = LocalPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if not humanoid then return end

    if Settings.InfiniteJump then
        humanoid:ChangeState("Jumping")
    end

    if Settings.BunnyHop then
        local now = tick()
        if now - LastJumpTime > 0.2 then
            LastJumpTime = now
            humanoid:ChangeState("Jumping")
        end
    end
end)

-- Speed Hack
RunService.Heartbeat:Connect(function()
    if not Settings.SpeedHack then return end
    local humanoid = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if humanoid then
        humanoid.WalkSpeed = 50
    end
end)

-- Fly + Noclip
local Flying = false

RunService.RenderStepped:Connect(function()
    if not Settings.Fly and not Settings.Noclip then
        if Flying then
            Flying = false
            local humanoid = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if humanoid then humanoid.PlatformStand = false end
        end
        return
    end

    local character = LocalPlayer.Character
    if not character then return end

    if Settings.Noclip then
        for _, part in ipairs(character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end

    if Settings.Fly then
        local root = character:FindFirstChild("HumanoidRootPart")
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if not root or not humanoid then return end

        Flying = true
        humanoid.PlatformStand = true

        local dir = Vector3.new(0, 0, 0)
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir = dir + Camera.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir = dir - Camera.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir = dir - Camera.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir = dir + Camera.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir = dir + Vector3.new(0, 1, 0) end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then dir = dir - Vector3.new(0, 1, 0) end

        if dir.Magnitude > 0 then
            root.CFrame = root.CFrame + dir.Unit * 0.5
        end
    end
end)

-- ESP (через Frame)
local ESPObjects = {}

local function ClearESP()
    for _, obj in pairs(ESPObjects) do
        pcall(function() obj:Destroy() end)
    end
    ESPObjects = {}
end

local function CreateESP()
    ClearESP()
    if not Settings.BoxESP and not Settings.NameESP then return end

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            local char = player.Character
            if char then
                local root = char:FindFirstChild("HumanoidRootPart")
                local humanoid = char:FindFirstChildOfClass("Humanoid")

                if root and humanoid and humanoid.Health > 0 then
                    local pos, onScreen = Camera:WorldToScreenPoint(root.Position)

                    if onScreen then
                        if Settings.NameESP then
                            pcall(function()
                                local label = Instance.new("TextLabel")
                                label.Size = UDim2.fromOffset(100, 18)
                                label.Position = UDim2.new(0, pos.X - 50, 0, pos.Y - 75)
                                label.BackgroundTransparency = 1
                                label.Text = player.Name
                                label.TextColor3 = Color3.fromRGB(255, 255, 255)
                                label.TextSize = 11
                                label.Font = Enum.Font.GothamBold
                                label.Parent = ScreenGui
                                table.insert(ESPObjects, label)
                            end)
                        end

                        if Settings.BoxESP then
                            pcall(function()
                                local box = Instance.new("Frame")
                                box.Size = UDim2.fromOffset(55, 110)
                                box.Position = UDim2.new(0, pos.X - 27, 0, pos.Y - 55)
                                box.BackgroundTransparency = 1
                                box.BorderSizePixel = 2
                                box.BorderColor3 = Color3.fromRGB(255, 0, 0)
                                box.Parent = ScreenGui
                                table.insert(ESPObjects, box)
                            end)
                        end
                    end
                end
            end
        end
    end
end

spawn(function()
    while true do
        task.wait(1)
        CreateESP()
    end
end)

-- Anti AFK
if Settings.AntiAFK then
    spawn(function()
        while true do
            task.wait(30)
            pcall(function()
                VirtualUser:CaptureController()
                VirtualUser:ClickButton2(Vector2.new())
            end)
        end
    end)
end

-- Anti Void
RunService.Heartbeat:Connect(function()
    if not Settings.AntiVoid then return end
    local root = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if root and root.Position.Y < -30 then
        root.CFrame = CFrame.new(0, 100, 0)
    end
end)

-- FOV Changer
RunService.Heartbeat:Connect(function()
    if Settings.FOVChanger then
        Camera.FieldOfView = 90
    end
end)

--==============================================
-- ПЕРЕТАСКИВАНИЕ
--==============================================
local dragging = false
local dragStart = nil
local startPos = nil

TitleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
    end
end)

TitleBar.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)

print("[DaHood v6] Loaded")
