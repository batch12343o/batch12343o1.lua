-- Services
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()

-- Variables
local guiVisible = true
local aimbotEnabled = false
local wallhackEnabled = false
local autofireEnabled = false

-- Create ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "0xencrypted"
ScreenGui.Parent = game.CoreGui

-- Main Frame (قابل للسحب)
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 220, 0, 190)
MainFrame.Position = UDim2.new(0.4, 0, 0.4, 0)
MainFrame.BackgroundColor3 = Color3.new(0, 0, 0)
MainFrame.BackgroundTransparency = 0.6
MainFrame.Parent = ScreenGui
MainFrame.Active = true
MainFrame.Draggable = true

-- Title
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 30)
Title.BackgroundTransparency = 1
Title.Text = "0xencrypted"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.Font = Enum.Font.SourceSansBold
Title.TextSize = 20
Title.Parent = MainFrame

-- Buttons creation function
local function createButton(text, position)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 200, 0, 35)
    btn.Position = position
    btn.BackgroundColor3 = Color3.new(0.15, 0.15, 0.15)
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.Font = Enum.Font.SourceSans
    btn.TextSize = 18
    btn.Text = text
    btn.Parent = MainFrame
    return btn
end

local aimbotBtn = createButton("Aimbot OFF", UDim2.new(0, 10, 0, 40))
local wallhackBtn = createButton("Wallhack OFF", UDim2.new(0, 10, 0, 85))
local autofireBtn = createButton("Auto Fire OFF", UDim2.new(0, 10, 0, 130))
local exitBtn = createButton("Exit", UDim2.new(0, 10, 0, 175))

-- Circle Button (minimized mode)
local CircleBtn = Instance.new("TextButton")
CircleBtn.Size = UDim2.new(0, 50, 0, 50)
CircleBtn.Position = UDim2.new(1, -60, 0, 10)
CircleBtn.BackgroundColor3 = Color3.new(0, 0, 0)
CircleBtn.Text = "◉"
CircleBtn.TextColor3 = Color3.new(1, 1, 1)
CircleBtn.Font = Enum.Font.SourceSansBold
CircleBtn.TextSize = 30
CircleBtn.Visible = false
CircleBtn.Parent = ScreenGui

-- Toggle functions
aimbotBtn.MouseButton1Click:Connect(function()
    aimbotEnabled = not aimbotEnabled
    aimbotBtn.Text = aimbotEnabled and "Aimbot ON" or "Aimbot OFF"
end)

wallhackBtn.MouseButton1Click:Connect(function()
    wallhackEnabled = not wallhackEnabled
    wallhackBtn.Text = wallhackEnabled and "Wallhack ON" or "Wallhack OFF"

    -- Wallhack effect
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            for _, part in pairs(player.Character:GetChildren()) do
                if part:IsA("BasePart") then
                    if wallhackEnabled then
                        part.Transparency = 0.5
                        part.Material = Enum.Material.Neon
                        part.Color = Color3.new(1, 0, 0)
                    else
                        part.Transparency = 0
                        part.Material = Enum.Material.Plastic
                        part.Color = Color3.new(1, 1, 1)
                    end
                end
            end
        end
    end
end)

autofireBtn.MouseButton1Click:Connect(function()
    autofireEnabled = not autofireEnabled
    autofireBtn.Text = autofireEnabled and "Auto Fire ON" or "Auto Fire OFF"
end)

exitBtn.MouseButton1Click:Connect(function()
    guiVisible = false
    MainFrame.Visible = false
    CircleBtn.Visible = true
end)

CircleBtn.MouseButton1Click:Connect(function()
    guiVisible = true
    MainFrame.Visible = true
    CircleBtn.Visible = false
end)

-- Aimbot + Auto Fire (تعليمي، بسيط)
RunService.RenderStepped:Connect(function()
    if not aimbotEnabled then return end
    local closestDist = math.huge
    local targetPart = nil

    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("Head") and player.Character.Humanoid.Health > 0 then
            local headPos = player.Character.Head.Position
            local screenPos, onScreen = workspace.CurrentCamera:WorldToViewportPoint(headPos)
            if onScreen then
                local mousePos = Vector2.new(Mouse.X, Mouse.Y)
                local dist = (Vector2.new(screenPos.X, screenPos.Y) - mousePos).Magnitude
                if dist < closestDist and dist < 100 then
                    closestDist = dist
                    targetPart = player.Character.Head
                end
            end
        end
    end

    if targetPart then
        -- Aim at target
        local camera = workspace.CurrentCamera
        camera.CFrame = CFrame.new(camera.CFrame.Position, targetPart.Position)

        -- Auto fire: مجرد طباعة تنبيه (ما يضغط زر ماوس لأنها غير ممكنة بدون أدوات خارجية)
        if autofireEnabled then
            print("Auto fire triggered on " .. targetPart.Parent.Name)
        end
    end
end)
