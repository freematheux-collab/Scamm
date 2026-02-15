local player = game.Players.LocalPlayer

-- Create GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = player.PlayerGui

-- Main Frame
local Frame = Instance.new("Frame")
Frame.Parent = ScreenGui
Frame.Size = UDim2.new(0, 250, 0, 150)
Frame.Position = UDim2.new(0.5, -125, 0.5, -75)
Frame.BackgroundColor3 = Color3.fromRGB(30,30,30)
Frame.BorderSizePixel = 0
Frame.Active = true
Frame.Draggable = true

-- Rounded corners
local UICorner = Instance.new("UICorner", Frame)
UICorner.CornerRadius = UDim.new(0, 15)

-- Title
local Title = Instance.new("TextLabel")
Title.Parent = Frame
Title.Size = UDim2.new(1,0,0,40)
Title.BackgroundTransparency = 1
Title.Text = "🚀 TELEPORT MENU"
Title.TextColor3 = Color3.fromRGB(0,255,170)
Title.TextScaled = true
Title.Font = Enum.Font.GothamBold

-- TP Button
local TPButton = Instance.new("TextButton")
TPButton.Parent = Frame
TPButton.Size = UDim2.new(0.8,0,0,50)
TPButton.Position = UDim2.new(0.1,0,0.55,0)
TPButton.BackgroundColor3 = Color3.fromRGB(45,45,45)
TPButton.Text = "TP TO BASE"
TPButton.TextColor3 = Color3.fromRGB(255,255,255)
TPButton.TextScaled = true
TPButton.Font = Enum.Font.GothamBold

local ButtonCorner = Instance.new("UICorner", TPButton)
ButtonCorner.CornerRadius = UDim.new(0, 10)

-- Teleport Function
TPButton.MouseButton1Click:Connect(function()
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        player.Character.HumanoidRootPart.CFrame = CFrame.new(0, 10, 0)
        -- CHANGE THE POSITION ABOVE 👆
    end
end)
