loadstring([[
-- =============================================
-- NEXUS FUTURE HUB v5 - MM2 FULL PACK
-- Todo en uno + Fly Murderer / Sheriff / Jugador específico
-- =============================================

local player = game.Players.LocalPlayer
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Players = game.Players
local Camera = workspace.CurrentCamera

-- Variables principales
local noclip = false
local flySelf = false
local speedEnabled = false
local infJump = false
local autoShoot = false
local espEnabled = true
local aimbot = false
local killAura = false
local gunESP = true
local antiStaff = true

-- Fly Players
local flyMurderer = false
local flySheriff = false
local flySpecific = false
local targetPlayerName = ""

local flySpeed = 65
local walkSpeed = 130
local killAuraRange = 20
local playerFlySpeed = 50

-- GUI Futurista
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = player:WaitForChild("PlayerGui")

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 480, 0, 720)
MainFrame.Position = UDim2.new(0.5, -240, 0.5, -360)
MainFrame.BackgroundColor3 = Color3.fromRGB(6, 6, 18)
MainFrame.BorderSizePixel = 0
MainFrame.Parent = ScreenGui

Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 20)
local stroke = Instance.new("UIStroke", MainFrame)
stroke.Color = Color3.fromRGB(0, 255, 255)
stroke.Thickness = 3.5

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,70)
title.BackgroundTransparency = 1
title.Text = "⚡ NEXUS MM2 v5 ⚡"
title.TextColor3 = Color3.fromRGB(0, 255, 255)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = MainFrame
Instance.new("UIStroke", title).Color = Color3.fromRGB(255, 0, 200)

local Scrolling = Instance.new("ScrollingFrame")
Scrolling.Size = UDim2.new(1,-20,1,-160)
Scrolling.Position = UDim2.new(0,10,0,80)
Scrolling.BackgroundTransparency = 1
Scrolling.ScrollBarThickness = 6
Scrolling.Parent = MainFrame

local layout = Instance.new("UIListLayout", Scrolling)
layout.Padding = UDim.new(0, 12)

local function CreateToggle(text, default, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1,-10,0,62)
    btn.BackgroundColor3 = Color3.fromRGB(20,20,45)
    btn.Text = text .. ": " .. (default and "ON" or "OFF")
    btn.TextColor3 = Color3.fromRGB(0, 255, 200)
    btn.TextScaled = true
    btn.Font = Enum.Font.GothamSemibold
    btn.Parent = Scrolling
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0,14)
    Instance.new("UIStroke", btn).Color = Color3.fromRGB(0, 200, 255)
    
    local state = default
    btn.MouseButton1Click:Connect(function()
        state = not state
        btn.Text = text .. ": " .. (state and "ON" or "OFF")
        callback(state)
    end)
end

local function CreateTextbox(placeholder, callback)
    local box = Instance.new("TextBox")
    box.Size = UDim2.new(1,-10,0,50)
    box.BackgroundColor3 = Color3.fromRGB(15,15,35)
    box.PlaceholderText = placeholder
    box.Text = ""
    box.TextColor3 = Color3.fromRGB(0, 255, 200)
    box.TextScaled = true
    box.Font = Enum.Font.Gotham
    box.Parent = Scrolling
    Instance.new("UICorner", box).CornerRadius = UDim.new(0,12)
    Instance.new("UIStroke", box).Color = Color3.fromRGB(0, 150, 255)
    
    box.FocusLost:Connect(function(enter)
        if enter then callback(box.Text) end
    end)
end

-- Toggles
CreateToggle("ESP Roles", true, function(v) espEnabled = v end)
CreateToggle("Gun ESP", true, function(v) gunESP = v end)
CreateToggle("Aimbot (Mantén E)", false, function(v) aimbot = v end)
CreateToggle("Kill Aura", false, function(v) killAura = v end)
CreateToggle("Auto Shoot", false, function(v) autoShoot = v end)
CreateToggle("Fly (Tú)", false, function(v) flySelf = v end)
CreateToggle("Fly Murderer", false, function(v) flyMurderer = v end)
CreateToggle("Fly Sheriff", false, function(v) flySheriff = v end)
CreateToggle("Speed", false, function(v) speedEnabled = v end)
CreateToggle("Noclip", false, function(v) noclip = v end)
CreateToggle("Infinite Jump", false, function(v) infJump = v end)
CreateToggle("Anti-Staff", true, function(v) antiStaff = v end)

CreateTextbox("Nombre del jugador para volar", function(text)
    targetPlayerName = text
    flySpecific = (text and text \~= "")
    print("🎯 Fly a jugador: " .. (flySpecific and targetPlayerName or "Ninguno"))
end)

-- Noclip
RunService.Stepped:Connect(function()
    if noclip and player.Character then
        for _, part in pairs(player.Character:GetDescendants()) do
            if part:IsA("BasePart") then part.CanCollide = false end
        end
    end
end)

-- Fly Tú
RunService.RenderStepped:Connect(function()
    if flySelf and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        local root = player.Character.HumanoidRootPart
        local cam = workspace.CurrentCamera
        local dir = Vector3.new()
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir += cam.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir -= cam.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir -= cam.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir += cam.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.new(0,1,0) end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then dir -= Vector3.new(0,1,0) end
        if dir.Magnitude > 0 then dir = dir.Unit end
        root.Velocity = dir * flySpeed
    end
end)

-- Speed
RunService.Heartbeat:Connect(function()
    if player.Character and player.Character:FindFirstChild("Humanoid") then
        player.Character.Humanoid.WalkSpeed = speedEnabled and walkSpeed or 16
    end
end)

-- Infinite Jump
UserInputService.JumpRequest:Connect(function()
    if infJump and player.Character and player.Character:FindFirstChild("Humanoid") then
        player.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)

-- Fly a otros jugadores (Murderer, Sheriff, Specific)
RunService.Heartbeat:Connect(function()
    for _, plr in pairs(Players:GetPlayers()) do
        if plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
            local root = plr.Character.HumanoidRootPart
            local hasKnife = plr.Character:FindFirstChild("Knife") or plr.Backpack:FindFirstChild("Knife")
            local hasGun = plr.Character:FindFirstChild("Gun") or plr.Backpack:FindFirstChild("Gun")
            
            local shouldFly = false
            if flyMurderer and hasKnife then shouldFly = true
            elseif flySheriff and hasGun then shouldFly = true
            elseif flySpecific and string.lower(plr.Name) == string.lower(targetPlayerName) then shouldFly = true end
            
            if shouldFly then
                root.Velocity = Vector3.new(0, 1, 0) * playerFlySpeed
            end
        end
    end
end)

-- ESP Roles + Gun ESP
local espObjects = {}
RunService.RenderStepped:Connect(function()
    if not espEnabled and not gunESP then
        for _, v in pairs(espObjects) do v:Destroy() end
        espObjects = {}
        return
    end
    for _, plr in pairs(Players:GetPlayers()) do
        if plr \~= player and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
            local hasKnife = plr.Character:FindFirstChild("Knife") or plr.Backpack:FindFirstChild("Knife")
            local hasGun = plr.Character:FindFirstChild("Gun") or plr.Backpack:FindFirstChild("Gun")
            local color = hasKnife and Color3.fromRGB(255,0,0) or (hasGun and Color3.fromRGB(0,100,255) or Color3.fromRGB(0,255,100))
            if gunESP and hasGun then color = Color3.fromRGB(255,215,0) end
            
            if not espObjects[plr] then
                local box = Instance.new("BoxHandleAdornment")
                box.Size = Vector3.new(4,6,2)
                box.Color3 = color
                box.Transparency = 0.35
                box.AlwaysOnTop = true
                box.Adornee = plr.Character.HumanoidRootPart
                box.Parent = workspace
                espObjects[plr] = box
            else
                espObjects[plr].Color3 = color
            end
        end
    end
end)

-- Kill Aura
RunService.Heartbeat:Connect(function()
    if killAura and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        local root = player.Character.HumanoidRootPart
        for _, plr in pairs(Players:GetPlayers()) do
            if plr \~= player and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                if (plr.Character.HumanoidRootPart.Position - root.Position).Magnitude <= killAuraRange then
                    pcall(function() plr.Character.Humanoid:TakeDamage(100) end)
                end
            end
        end
    end
end)

-- Aimbot (Mantén E)
UserInputService.InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.E and aimbot then
        spawn(function()
            while UserInputService:IsKeyDown(Enum.KeyCode.E) and aimbot do
                local closest, dist = nil, math.huge
                for _, plr in pairs(Players:GetPlayers()) do
                    if plr \~= player and plr.Character and plr.Character:FindFirstChild("Head") then
                        local d = (plr.Character.Head.Position - Camera.CFrame.Position).Magnitude
                        if d < dist then dist = d closest = plr.Character.Head end
                    end
                end
                if closest then
                    Camera.CFrame = CFrame.lookAt(Camera.CFrame.Position, closest.Position)
                end
                task.wait()
            end
        end)
    end
end)

-- Auto Shoot
RunService.Heartbeat:Connect(function()
    if autoShoot and player.Character then
        local tool = player.Character:FindFirstChildOfClass("Tool")
        if tool and (tool.Name == "Gun" or tool:FindFirstChild("Gun")) then
            pcall(mouse1click)
        end
    end
end)

-- Anti-Staff
Players.PlayerAdded:Connect(function(plr)
    if antiStaff then
        -- Detecta staff común
        if plr:GetRankInGroup(1200769) > 0 or plr:GetRankInGroup(2868472) > 0 then
            print("⚠️ STAFF DETECTADO: " .. plr.Name)
            player:Kick("Anti-Staff activado")
        end
    end
end)

print("✅ Nexus MM2 v5 FULL PACK cargado correctamente!")
print("• Usa el menú futurista")
print("• Escribe nombre y presiona Enter para Fly específico")
print("¡Disfruta y juega con cuidado!")
]])()
