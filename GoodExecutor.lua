-- good executor v1.0 for Solara
-- Открытие: Правый Ctrl

if getgenv().good_executor_loaded then return end
getgenv().good_executor_loaded = true

local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "goodExecutor"
ScreenGui.Parent = CoreGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local MainFrame = Instance.new("Frame")
MainFrame.Name = "Main"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
MainFrame.BorderSizePixel = 0
MainFrame.Position = UDim2.new(0.3, 0, 0.2, 0)
MainFrame.Size = UDim2.new(0, 550, 0, 420)
MainFrame.Visible = false
MainFrame.Active = true
MainFrame.Draggable = true

local TitleBar = Instance.new("Frame")
TitleBar.Parent = MainFrame
TitleBar.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
TitleBar.BorderSizePixel = 0
TitleBar.Size = UDim2.new(1, 0, 0, 32)

local Title = Instance.new("TextLabel")
Title.Parent = TitleBar
Title.BackgroundTransparency = 1
Title.Size = UDim2.new(1, 0, 1, 0)
Title.Text = "good executor v1.0 | Solara | Right Ctrl"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 13

local TabFrame = Instance.new("Frame")
TabFrame.Parent = MainFrame
TabFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
TabFrame.BorderSizePixel = 0
TabFrame.Position = UDim2.new(0, 0, 0.076, 0)
TabFrame.Size = UDim2.new(1, 0, 0, 28)

local ScriptTab = Instance.new("TextButton")
ScriptTab.Parent = TabFrame
ScriptTab.BackgroundColor3 = Color3.fromRGB(0, 140, 70)
ScriptTab.BorderSizePixel = 0
ScriptTab.Size = UDim2.new(0.5, -2, 1, 0)
ScriptTab.Text = "Scripts"
ScriptTab.TextColor3 = Color3.fromRGB(255, 255, 255)
ScriptTab.Font = Enum.Font.GothamBold
ScriptTab.TextSize = 12

local PlayerTab = Instance.new("TextButton")
PlayerTab.Parent = TabFrame
PlayerTab.BackgroundColor3 = Color3.fromRGB(60, 60, 65)
PlayerTab.BorderSizePixel = 0
PlayerTab.Position = UDim2.new(0.5, 2, 0, 0)
PlayerTab.Size = UDim2.new(0.5, -2, 1, 0)
PlayerTab.Text = "Player"
PlayerTab.TextColor3 = Color3.fromRGB(255, 255, 255)
PlayerTab.Font = Enum.Font.GothamBold
PlayerTab.TextSize = 12

local ScriptPage = Instance.new("Frame")
ScriptPage.Parent = MainFrame
ScriptPage.BackgroundTransparency = 1
ScriptPage.Position = UDim2.new(0, 0, 0.15, 0)
ScriptPage.Size = UDim2.new(1, 0, 0.85, 0)

local ScriptBox = Instance.new("TextBox")
ScriptBox.Parent = ScriptPage
ScriptBox.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
ScriptBox.BorderSizePixel = 0
ScriptBox.Position = UDim2.new(0.02, 0, 0, 0)
ScriptBox.Size = UDim2.new(0.96, 0, 0.65, 0)
ScriptBox.Text = ""
ScriptBox.TextColor3 = Color3.fromRGB(255, 255, 255)
ScriptBox.TextXAlignment = Enum.TextXAlignment.Left
ScriptBox.TextYAlignment = Enum.TextYAlignment.Top
ScriptBox.Font = Enum.Font.Code
ScriptBox.TextSize = 14
ScriptBox.MultiLine = true
ScriptBox.ClearTextOnFocus = false

local ExecuteBtn = Instance.new("TextButton")
ExecuteBtn.Parent = ScriptPage
ExecuteBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 80)
ExecuteBtn.BorderSizePixel = 0
ExecuteBtn.Position = UDim2.new(0.02, 0, 0.68, 0)
ExecuteBtn.Size = UDim2.new(0.3, 0, 0.07, 0)
ExecuteBtn.Text = "Execute"
ExecuteBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ExecuteBtn.Font = Enum.Font.GothamBold
ExecuteBtn.TextSize = 14

local ClearBtn = Instance.new("TextButton")
ClearBtn.Parent = ScriptPage
ClearBtn.BackgroundColor3 = Color3.fromRGB(170, 50, 50)
ClearBtn.BorderSizePixel = 0
ClearBtn.Position = UDim2.new(0.34, 0, 0.68, 0)
ClearBtn.Size = UDim2.new(0.3, 0, 0.07, 0)
ClearBtn.Text = "Clear"
ClearBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ClearBtn.Font = Enum.Font.GothamBold
ClearBtn.TextSize = 14

local Status = Instance.new("TextLabel")
Status.Parent = ScriptPage
Status.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
Status.BorderSizePixel = 0
Status.Position = UDim2.new(0.02, 0, 0.77, 0)
Status.Size = UDim2.new(0.96, 0, 0.06, 0)
Status.Text = "Ready"
Status.TextColor3 = Color3.fromRGB(150, 255, 150)
Status.Font = Enum.Font.Gotham
Status.TextSize = 11

local PlayerPage = Instance.new("Frame")
PlayerPage.Parent = MainFrame
PlayerPage.BackgroundTransparency = 1
PlayerPage.Position = UDim2.new(0, 0, 0.15, 0)
PlayerPage.Size = UDim2.new(1, 0, 0.85, 0)
PlayerPage.Visible = false

local WalkSpeedLabel = Instance.new("TextLabel")
WalkSpeedLabel.Parent = PlayerPage
WalkSpeedLabel.BackgroundTransparency = 1
WalkSpeedLabel.Position = UDim2.new(0.05, 0, 0.05, 0)
WalkSpeedLabel.Size = UDim2.new(0.4, 0, 0.06, 0)
WalkSpeedLabel.Text = "WalkSpeed:"
WalkSpeedLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
WalkSpeedLabel.Font = Enum.Font.Gotham
WalkSpeedLabel.TextSize = 13

local WalkSpeedBox = Instance.new("TextBox")
WalkSpeedBox.Parent = PlayerPage
WalkSpeedBox.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
WalkSpeedBox.BorderSizePixel = 0
WalkSpeedBox.Position = UDim2.new(0.5, 0, 0.05, 0)
WalkSpeedBox.Size = UDim2.new(0.2, 0, 0.06, 0)
WalkSpeedBox.Text = "16"
WalkSpeedBox.TextColor3 = Color3.fromRGB(255, 255, 255)
WalkSpeedBox.Font = Enum.Font.Gotham
WalkSpeedBox.TextSize = 13

local WalkSpeedBtn = Instance.new("TextButton")
WalkSpeedBtn.Parent = PlayerPage
WalkSpeedBtn.BackgroundColor3 = Color3.fromRGB(0, 140, 70)
WalkSpeedBtn.BorderSizePixel = 0
WalkSpeedBtn.Position = UDim2.new(0.72, 0, 0.05, 0)
WalkSpeedBtn.Size = UDim2.new(0.23, 0, 0.06, 0)
WalkSpeedBtn.Text = "Set"
WalkSpeedBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
WalkSpeedBtn.Font = Enum.Font.GothamBold
WalkSpeedBtn.TextSize = 12

local JumpPowerLabel = Instance.new("TextLabel")
JumpPowerLabel.Parent = PlayerPage
JumpPowerLabel.BackgroundTransparency = 1
JumpPowerLabel.Position = UDim2.new(0.05, 0, 0.15, 0)
JumpPowerLabel.Size = UDim2.new(0.4, 0, 0.06, 0)
JumpPowerLabel.Text = "JumpPower:"
JumpPowerLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
JumpPowerLabel.Font = Enum.Font.Gotham
JumpPowerLabel.TextSize = 13

local JumpPowerBox = Instance.new("TextBox")
JumpPowerBox.Parent = PlayerPage
JumpPowerBox.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
JumpPowerBox.BorderSizePixel = 0
JumpPowerBox.Position = UDim2.new(0.5, 0, 0.15, 0)
JumpPowerBox.Size = UDim2.new(0.2, 0, 0.06, 0)
JumpPowerBox.Text = "50"
JumpPowerBox.TextColor3 = Color3.fromRGB(255, 255, 255)
JumpPowerBox.Font = Enum.Font.Gotham
JumpPowerBox.TextSize = 13

local JumpPowerBtn = Instance.new("TextButton")
JumpPowerBtn.Parent = PlayerPage
JumpPowerBtn.BackgroundColor3 = Color3.fromRGB(0, 140, 70)
JumpPowerBtn.BorderSizePixel = 0
JumpPowerBtn.Position = UDim2.new(0.72, 0, 0.15, 0)
JumpPowerBtn.Size = UDim2.new(0.23, 0, 0.06, 0)
JumpPowerBtn.Text = "Set"
JumpPowerBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
JumpPowerBtn.Font = Enum.Font.GothamBold
JumpPowerBtn.TextSize = 12

local FlyBtn = Instance.new("TextButton")
FlyBtn.Parent = PlayerPage
FlyBtn.BackgroundColor3 = Color3.fromRGB(100, 100, 200)
FlyBtn.BorderSizePixel = 0
FlyBtn.Position = UDim2.new(0.05, 0, 0.25, 0)
FlyBtn.Size = UDim2.new(0.4, 0, 0.06, 0)
FlyBtn.Text = "Fly: OFF"
FlyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
FlyBtn.Font = Enum.Font.GothamBold
FlyBtn.TextSize = 12

local NoclipBtn = Instance.new("TextButton")
NoclipBtn.Parent = PlayerPage
NoclipBtn.BackgroundColor3 = Color3.fromRGB(200, 140, 0)
NoclipBtn.BorderSizePixel = 0
NoclipBtn.Position = UDim2.new(0.55, 0, 0.25, 0)
NoclipBtn.Size = UDim2.new(0.4, 0, 0.06, 0)
NoclipBtn.Text = "Noclip: OFF"
NoclipBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
NoclipBtn.Font = Enum.Font.GothamBold
NoclipBtn.TextSize = 12

ScriptTab.MouseButton1Click:Connect(function()
    ScriptPage.Visible = true
    PlayerPage.Visible = false
    ScriptTab.BackgroundColor3 = Color3.fromRGB(0, 140, 70)
    PlayerTab.BackgroundColor3 = Color3.fromRGB(60, 60, 65)
end)

PlayerTab.MouseButton1Click:Connect(function()
    ScriptPage.Visible = false
    PlayerPage.Visible = true
    PlayerTab.BackgroundColor3 = Color3.fromRGB(0, 140, 70)
    ScriptTab.BackgroundColor3 = Color3.fromRGB(60, 60, 65)
end)

ExecuteBtn.MouseButton1Click:Connect(function()
    local code = ScriptBox.Text
    if code == "" then
        Status.Text = "No script"
        Status.TextColor3 = Color3.fromRGB(255, 200, 100)
        return
    end
    local fn, err = loadstring(code)
    if not fn then
        Status.Text = "Error: " .. err:sub(1, 60)
        Status.TextColor3 = Color3.fromRGB(255, 100, 100)
        return
    end
    local ok, res = pcall(fn)
    if ok then
        Status.Text = "Done"
        Status.TextColor3 = Color3.fromRGB(150, 255, 150)
    else
        Status.Text = "Error: " .. tostring(res):sub(1, 60)
        Status.TextColor3 = Color3.fromRGB(255, 100, 100)
    end
end)

ClearBtn.MouseButton1Click:Connect(function()
    ScriptBox.Text = ""
    Status.Text = "Cleared"
    Status.TextColor3 = Color3.fromRGB(200, 200, 200)
end)

WalkSpeedBtn.MouseButton1Click:Connect(function()
    local speed = tonumber(WalkSpeedBox.Text)
    if speed and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.WalkSpeed = speed
    end
end)

JumpPowerBtn.MouseButton1Click:Connect(function()
    local power = tonumber(JumpPowerBox.Text)
    if power and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.JumpPower = power
    end
end)

local flying = false
FlyBtn.MouseButton1Click:Connect(function()
    flying = not flying
    FlyBtn.Text = flying and "Fly: ON" or "Fly: OFF"
    if flying then
        spawn(function()
            while flying and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") do
                LocalPlayer.Character.Humanoid.PlatformStand = true
                local speed = tonumber(WalkSpeedBox.Text) or 50
                if UserInputService:IsKeyDown(Enum.KeyCode.W) then
                    LocalPlayer.Character:TranslateBy(Vector3.new(0, 0, -speed * 0.05))
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.S) then
                    LocalPlayer.Character:TranslateBy(Vector3.new(0, 0, speed * 0.05))
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
                    LocalPlayer.Character:TranslateBy(Vector3.new(0, speed * 0.05, 0))
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
                    LocalPlayer.Character:TranslateBy(Vector3.new(0, -speed * 0.05, 0))
                end
                wait()
            end
        end)
    else
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.PlatformStand = false
        end
    end
end)

local noclip = false
NoclipBtn.MouseButton1Click:Connect(function()
    noclip = not noclip
    NoclipBtn.Text = noclip and "Noclip: ON" or "Noclip: OFF"
    if noclip then
        spawn(function()
            while noclip and LocalPlayer.Character do
                for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
                wait()
            end
        end)
    else
        if LocalPlayer.Character then
            for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = true
                end
            end
        end
    end
end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.RightControl then
        MainFrame.Visible = not MainFrame.Visible
    end
end)