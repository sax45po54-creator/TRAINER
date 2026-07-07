-- Тренировочный скрипт для отработки прицеливания
-- Вставьте в StarterPlayerScripts

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer
local mouse = player:GetMouse()

-- Создаем кнопку-прицел
local screenGui = Instance.new("ScreenGui")
screenGui.Parent = player.PlayerGui

local aimButton = Instance.new("ImageButton")
aimButton.Size = UDim2.new(0, 60, 0, 60)
aimButton.Position = UDim2.new(0.5, -30, 0.85, 0)
aimButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
aimButton.BackgroundTransparency = 0.3
aimButton.Image = "rbxassetid://1234567890" -- ID прицела
aimButton.Parent = screenGui

-- Визуальный прицел в центре экрана
local crosshair = Instance.new("ImageLabel")
crosshair.Size = UDim2.new(0, 40, 0, 40)
crosshair.Position = UDim2.new(0.5, -20, 0.5, -20)
crosshair.BackgroundTransparency = 1
crosshair.Image = "rbxassetid://1234567890" -- ID прицела
crosshair.Parent = screenGui

-- Функция для тренировки (просто показывает ближайшего игрока)
aimButton.MouseButton1Click:Connect(function()
    local closestPlayer = nil
    local closestDistance = math.huge
    
    for _, otherPlayer in pairs(Players:GetPlayers()) do
        if otherPlayer ~= player and otherPlayer.Character and otherPlayer.Character:FindFirstChild("HumanoidRootPart") then
            local otherPos = otherPlayer.Character.HumanoidRootPart.Position
            local myPos = player.Character and player.Character:FindFirstChild("HumanoidRootPart") and player.Character.HumanoidRootPart.Position
            
            if myPos then
                local distance = (otherPos - myPos).Magnitude
                if distance < closestDistance then
                    closestDistance = distance
                    closestPlayer = otherPlayer
                end
            end
        end
    end
    
    if closestPlayer then
        -- Просто выводим имя ближайшего игрока (тренировка)
        print("Ближайший игрок: " .. closestPlayer.Name .. " (дистанция: " .. math.floor(closestDistance) .. ")")
    end
end)
