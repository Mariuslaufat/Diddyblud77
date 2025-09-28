-- Buzz Hub Full Remake (Rayfield UI)
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local Window = Rayfield:CreateWindow({
    Name = "Buzz Hub",
    LoadingTitle = "Buzz Hub Interface",
    LoadingSubtitle = "by [Your Name]",
    ConfigurationSaving = {Enabled = true, FolderName = "BuzzHub", FileName = "Config"}
})

-- Services
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local StarterGui = game:GetService("StarterGui")
local Camera = workspace.CurrentCamera
local VirtualUser = game:GetService("VirtualUser")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- System Message
local function sysmsg(text)
    pcall(function()
        StarterGui:SetCore("ChatMakeSystemMessage", {
            Text = "[BuzzHub] "..text,
            Color = Color3.fromRGB(150,200,255),
            Font = Enum.Font.SourceSansBold,
            FontSize = Enum.FontSize.Size18
        })
    end)
end

-- Status Panel
local statusGui = Instance.new("ScreenGui", PlayerGui)
statusGui.Name = "BuzzHubStatus"
statusGui.ResetOnSpawn = false
local statusFrame = Instance.new("Frame", statusGui)
statusFrame.Position = UDim2.new(0, 60, 0, 10)
statusFrame.Size = UDim2.new(0, 200, 0, 180)
statusFrame.BackgroundTransparency = 0.15
statusFrame.BackgroundColor3 = Color3.fromRGB(10,10,10)
local statusCorner = Instance.new("UICorner", statusFrame); statusCorner.CornerRadius = UDim.new(0,8)
local statusTitle = Instance.new("TextLabel", statusFrame)
statusTitle.Size = UDim2.new(1, -10, 0, 20)
statusTitle.Position = UDim2.new(0, 5, 0, 5)
statusTitle.BackgroundTransparency = 1
statusTitle.Text = "Status"
statusTitle.TextColor3 = Color3.fromRGB(255,255,255)
statusTitle.Font = Enum.Font.GothamBold
statusTitle.TextSize = 14
statusTitle.TextXAlignment = Enum.TextXAlignment.Left
local statusList = Instance.new("ScrollingFrame", statusFrame)
statusList.Size = UDim2.new(1, -10, 1, -30)
statusList.Position = UDim2.new(0, 5, 0, 25)
statusList.BackgroundTransparency = 1
statusList.ScrollBarThickness = 4
statusList.CanvasSize = UDim2.new(0, 0, 0, 0)
local statusLayout = Instance.new("UIListLayout", statusList)
statusLayout.SortOrder = Enum.SortOrder.LayoutOrder
statusLayout.Padding = UDim.new(0, 4)
local function setStatusLine(key, state)
    for _, v in pairs(statusList:GetChildren()) do
        if v.Name == "status_"..key then
            v.TextLabel.Text = key..": "..(state and "ON" or "OFF")
            v.TextLabel.TextColor3 = state and Color3.fromRGB(120,255,120) or Color3.fromRGB(220,220,220)
            return
        end
    end
    local holder = Instance.new("Frame", statusList)
    holder.Name = "status_"..key
    holder.Size = UDim2.new(1, 0, 0, 18)
    holder.BackgroundTransparency = 1
    local label = Instance.new("TextLabel", holder)
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Font = Enum.Font.Gotham
    label.TextSize = 14
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Text = key..": "..(state and "ON" or "OFF")
    label.TextColor3 = state and Color3.fromRGB(120,255,120) or Color3.fromRGB(220,220,220)
end
local function refreshCanvas()
    statusList.CanvasSize = UDim2.new(0, 0, 0, math.max(0, (#statusList:GetChildren()-1)*22))
end
statusLayout.Changed:Connect(refreshCanvas)
refreshCanvas()

-- Logo Button
local logoGui = Instance.new("ScreenGui", PlayerGui)
logoGui.Name = "BuzzHubLogo"
logoGui.ResetOnSpawn = false
local logoBtn = Instance.new("ImageButton", logoGui)
logoBtn.Size = UDim2.new(0, 100, 0, 100)
logoBtn.Position = UDim2.new(0, 20, 0, 20)
logoBtn.Image = "rbxassetid://4483345998"
logoBtn.BackgroundTransparency = 1
logoBtn.AutoButtonColor = true
logoBtn.ZIndex = 10
local hubVisible = true
logoBtn.MouseButton1Click:Connect(function()
    hubVisible = not hubVisible
    Window:SetVisibility(hubVisible)
    statusGui.Enabled = hubVisible
end)
logoBtn.MouseEnter:Connect(function()
    logoBtn.Size = UDim2.new(0, 120, 0, 120)
end)
logoBtn.MouseLeave:Connect(function()
    logoBtn.Size = UDim2.new(0, 100, 0, 100)
end)

-- UI Tab
local UITab = Window:CreateTab("UI")
UITab:CreateButton({
    Name = "Toggle Hub",
    Callback = function()
        hubVisible = not hubVisible
        Window:SetVisibility(hubVisible)
        statusGui.Enabled = hubVisible
    end
})
local themes = {"Custom", "Default", "AmberGlow", "Amethyst", "Bloom", "DarkBlue", "Green", "Light", "Ocean", "Serenity"}
UITab:CreateDropdown({
    Name = "Theme Switcher",
    Options = themes,
    CurrentOption = "Custom",
    Callback = function(option)
        sysmsg("Theme changed to " .. option)
    end
})

-- General Tab
local GeneralTab = Window:CreateTab("General")
GeneralTab:CreateButton({
    Name = "Animations FE",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/WinterDinder/oldfehub/main/boronide%20level%20obfuscation%20lol"))()
        sysmsg("Animations FE Loaded")
    end
})
GeneralTab:CreateInput({
    Name = "WalkSpeed",
    PlaceholderText = "16-9999",
    Callback = function(val)
        local num = tonumber(val)
        if num then
            num = math.clamp(num, 16, 9999)
            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed = num; sysmsg("WalkSpeed: "..num) end
        end
    end
})
GeneralTab:CreateInput({
    Name = "JumpPower",
    PlaceholderText = "16-9999",
    Callback = function(val)
        local num = tonumber(val)
        if num then
            num = math.clamp(num, 16, 9999)
            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum.JumpPower = num; sysmsg("JumpPower: "..num) end
        end
    end
})
GeneralTab:CreateButton({
    Name = "Reset Stats",
    Callback = function()
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = 16; hum.JumpPower = 50; sysmsg("Stats reset") end
    end
})
getgenv().InfiniteJump = false
GeneralTab:CreateToggle({
    Name = "Infinite Jump",
    CurrentValue = false,
    Callback = function(state)
        getgenv().InfiniteJump = state
        setStatusLine("InfiniteJump", state)
        sysmsg("Infinite Jump: "..(state and "ON" or "OFF"))
    end
})
UserInputService.JumpRequest:Connect(function()
    if getgenv().InfiniteJump then
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)
local fly = {enabled = false, speed = 60, ascend = 40, bv = nil, bg = nil, heartbeat = nil, mobileUp = false, mobileDown = false}
local function createFly(hrp)
    fly.bv = Instance.new("BodyVelocity")
    fly.bv.MaxForce = Vector3.new(1e5, 1e5, 1e5)
    fly.bv.Velocity = Vector3.new()
    fly.bv.Parent = hrp
    fly.bg = Instance.new("BodyGyro")
    fly.bg.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
    fly.bg.CFrame = hrp.CFrame
    fly.bg.Parent = hrp
end
local function destroyFly()
    if fly.heartbeat then fly.heartbeat:Disconnect(); fly.heartbeat = nil end
    if fly.bv then fly.bv:Destroy(); fly.bv = nil end
    if fly.bg then fly.bg:Destroy(); fly.bg = nil end
end
local function flyUpdate()
    if not fly.enabled then return end
    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hrp or not hum then return end
    local move = hum.MoveDirection
    local horiz = Vector3.new(move.X, 0, move.Z)
    local vert = 0
    if UserInputService:IsKeyDown(Enum.KeyCode.Space) or fly.mobileUp then vert = 1
    elseif UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or fly.mobileDown then vert = -1 end
    local vel = Vector3.new()
    if horiz.Magnitude > 0 then vel = vel + horiz.Unit * fly.speed end
    vel = vel + Vector3.new(0, vert * fly.ascend, 0)
    fly.bv.Velocity = vel
    fly.bg.CFrame = Camera.CFrame
end
local flyGui = Instance.new("ScreenGui", PlayerGui); flyGui.Name = "BuzzFlyMobile"; flyGui.Enabled = false
local upBtn = Instance.new("TextButton", flyGui)
upBtn.Size = UDim2.new(0, 100, 0, 40)
upBtn.Position = UDim2.new(1, -110, 1, -150)
upBtn.Text = "▲"
upBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
upBtn.TextColor3 = Color3.new(1, 1, 1)
local downBtn = Instance.new("TextButton", flyGui)
downBtn.Size = UDim2.new(0, 100, 0, 40)
downBtn.Position = UDim2.new(1, -110, 1, -100)
downBtn.Text = "▼"
downBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
downBtn.TextColor3 = Color3.new(1, 1, 1)
GeneralTab:CreateToggle({
    Name = "Fly",
    CurrentValue = false,
    Callback = function(state)
        local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
        local hrp = char:WaitForChild("HumanoidRootPart")
        fly.enabled = state
        setStatusLine("Fly", state)
        if state then
            createFly(hrp)
            fly.heartbeat = RunService.Heartbeat:Connect(flyUpdate)
            flyGui.Enabled = true
            sysmsg("Fly Enabled")
        else
            destroyFly()
            flyGui.Enabled = false
            sysmsg("Fly Disabled")
        end
    end
})
GeneralTab:CreateInput({
    Name = "Fly Speed",
    PlaceholderText = "0-250",
    Callback = function(val)
        local num = tonumber(val)
        if num and num >= 0 and num <= 250 then
            fly.speed = num
            sysmsg("Fly speed set to "..num)
        else
            sysmsg("Fly speed must be 0-250")
        end
    end
})
upBtn.MouseButton1Down:Connect(function() fly.mobileUp = true end)
upBtn.MouseButton1Up:Connect(function() fly.mobileUp = false end)
downBtn.MouseButton1Down:Connect(function() fly.mobileDown = true end)
downBtn.MouseButton1Up:Connect(function() fly.mobileDown = false end)
getgenv().AntiAFK = false
local antiAFKConnection
GeneralTab:CreateToggle({
    Name = "Anti-AFK",
    CurrentValue = false,
    Callback = function(state)
        getgenv().AntiAFK = state
        setStatusLine("AntiAFK", state)
        sysmsg("Anti-AFK: " .. (state and "ON" or "OFF"))
        if state then
            antiAFKConnection = LocalPlayer.Idled:Connect(function()
                VirtualUser:CaptureController()
                VirtualUser:ClickButton2(Vector2.new())
            end)
        else
            if antiAFKConnection then
                antiAFKConnection:Disconnect()
                antiAFKConnection = nil
            end
        end
    end
})
getgenv().Noclip = false
local noclipConnection
local function updateNoclip()
    if getgenv().Noclip and LocalPlayer.Character then
        for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
            if part:IsA("BasePart") and part.CanCollide then
                part.CanCollide = false
            end
        end
    end
end
GeneralTab:CreateToggle({
    Name = "Noclip",
    CurrentValue = false,
    Callback = function(state)
        getgenv().Noclip = state
        setStatusLine("Noclip", state)
        sysmsg("Noclip: " .. (state and "ON" or "OFF"))
        if state then
            noclipConnection = RunService.Stepped:Connect(updateNoclip)
            updateNoclip()
        else
            if noclipConnection then
                noclipConnection:Disconnect()
                noclipConnection = nil
            end
        end
    end
})
LocalPlayer.CharacterAdded:Connect(function()
    if getgenv().Noclip then
        updateNoclip()
    end
end)
local defaultGravity = Workspace.Gravity
getgenv().CustomGravity = false
getgenv().GravityValue = defaultGravity
GeneralTab:CreateInput({
    Name = "Gravity",
    PlaceholderText = "0-500",
    Callback = function(val)
        local num = tonumber(val)
        if num then
            num = math.clamp(num, 0, 500)
            getgenv().GravityValue = num
            getgenv().CustomGravity = true
            Workspace.Gravity = num
            setStatusLine("CustomGravity", true)
            sysmsg("Gravity set to " .. num)
        else
            getgenv().CustomGravity = false
            Workspace.Gravity = defaultGravity
            setStatusLine("CustomGravity", false)
            sysmsg("Gravity reset to default")
        end
    end
})
getgenv().AutoRespawn = false
local autoRespawnConnection
GeneralTab:CreateToggle({
    Name = "Auto Respawn",
    CurrentValue = false,
    Callback = function(state)
        getgenv().AutoRespawn = state
        setStatusLine("AutoRespawn", state)
        sysmsg("Auto Respawn: " .. (state and "ON" or "OFF"))
        if state then
            local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
            local hum = char:WaitForChild("Humanoid")
            autoRespawnConnection = hum.Died:Connect(function()
                LocalPlayer:LoadCharacter()
            end)
        else
            if autoRespawnConnection then
                autoRespawnConnection:Disconnect()
                autoRespawnConnection = nil
            end
        end
    end
})
LocalPlayer.CharacterAdded:Connect(function(char)
    if getgenv().AutoRespawn then
        local hum = char:WaitForChild("Humanoid")
        autoRespawnConnection = hum.Died:Connect(function()
            LocalPlayer:LoadCharacter()
        end)
    end
end)

-- Combat Tab
local CombatTab = Window:CreateTab("Combat")
getgenv().CamLock = false
local function GetNearestTarget(fov)
    local nearest, dist = nil, math.huge
    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
            local hrp = plr.Character.HumanoidRootPart
            local pos, onScreen = Camera:WorldToViewportPoint(hrp.Position)
            if onScreen then
                local mag = (Vector2.new(pos.X, pos.Y) - Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)).Magnitude
                if fov and mag > fov then continue end
                local ray = Ray.new(Camera.CFrame.Position, (hrp.Position - Camera.CFrame.Position).Unit * (hrp.Position - Camera.CFrame.Position).Magnitude)
                local part = workspace:FindPartOnRayWithIgnoreList(ray, {LocalPlayer.Character})
                if not part or part:IsDescendantOf(plr.Character) then
                    if mag < dist then
                        nearest = hrp
                        dist = mag
                    end
                end
            end
        end
    end
    return nearest
end
RunService.RenderStepped:Connect(function()
    if getgenv().CamLock then
        local target = GetNearestTarget()
        if target then
            Camera.CFrame = CFrame.new(Camera.CFrame.Position, target.Position + Vector3.new(0, 1.5, 0))
        end
    end
end)
CombatTab:CreateToggle({
    Name = "Enable CamLock",
    CurrentValue = false,
    Callback = function(state)
        getgenv().CamLock = state
        setStatusLine("CamLock", state)
        sysmsg("CamLock: "..(state and "ON" or "OFF"))
    end
})
getgenv().SilentAim = false
getgenv().SilentAimFOV = 200
local oldRaycast = workspace.Raycast
workspace.Raycast = function(origin, direction, params)
    if getgenv().SilentAim then
        local target = GetNearestTarget(getgenv().SilentAimFOV)
        if target then
            local newDirection = (target.Position + Vector3.new(0, 1.5, 0) - origin).Unit * direction.Magnitude
            return oldRaycast(workspace, origin, newDirection, params)
        end
    end
    return oldRaycast(workspace, origin, direction, params)
end
CombatTab:CreateToggle({
    Name = "Silent Aim",
    CurrentValue = false,
    Callback = function(state)
        getgenv().SilentAim = state
        setStatusLine("SilentAim", state)
        sysmsg("Silent Aim: " .. (state and "ON" or "OFF"))
    end
})
CombatTab:CreateSlider({
    Name = "Silent Aim FOV",
    Range = {0, 500},
    Increment = 10,
    Suffix = "px",
    CurrentValue = 200,
    Callback = function(value)
        getgenv().SilentAimFOV = value
        sysmsg("Silent Aim FOV set to " .. value .. " px")
    end
})
getgenv().Aimbot = false
getgenv().AimbotFOV = 200
getgenv().AimbotSmoothing = 0.5
getgenv().AimbotAimPart = "Head"
local aimbotConnection
local aimbotFOVCircle = Drawing.new("Circle")
aimbotFOVCircle.Visible = false
aimbotFOVCircle.Thickness = 2
aimbotFOVCircle.Color = Color3.new(1, 0, 0)
aimbotFOVCircle.Filled = false
aimbotFOVCircle.Position = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
aimbotFOVCircle.Radius = getgenv().AimbotFOV
local function getAimPart(char)
    if getgenv().AimbotAimPart == "Head" then
        return char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
    else
        return char:FindFirstChild("HumanoidRootPart")
    end
end
local function aimbotUpdate()
    aimbotFOVCircle.Radius = getgenv().AimbotFOV
    aimbotFOVCircle.Visible = getgenv().Aimbot
    if getgenv().Aimbot then
        local targetHRP = GetNearestTarget(getgenv().AimbotFOV)
        if targetHRP then
            local targetChar = targetHRP.Parent
            local aimPart = getAimPart(targetChar)
            if aimPart then
                local targetPos = aimPart.Position
                local newCFrame = CFrame.new(Camera.CFrame.Position, targetPos)
                Camera.CFrame = Camera.CFrame:Lerp(newCFrame, getgenv().AimbotSmoothing)
            end
        end
    end
end
CombatTab:CreateToggle({
    Name = "Aimbot",
    CurrentValue = false,
    Callback = function(state)
        getgenv().Aimbot = state
        setStatusLine("Aimbot", state)
        sysmsg("Aimbot: " .. (state and "ON" or "OFF"))
        if state then
            aimbotConnection = RunService.RenderStepped:Connect(aimbotUpdate)
        else
            if aimbotConnection then
                aimbotConnection:Disconnect()
                aimbotConnection = nil
            end
            aimbotFOVCircle.Visible = false
        end
    end
})
CombatTab:CreateSlider({
    Name = "Aimbot FOV",
    Range = {0, 500},
    Increment = 10,
    Suffix = "px",
    CurrentValue = 200,
    Callback = function(value)
        getgenv().AimbotFOV = value
        sysmsg("Aimbot FOV set to " .. value .. " px")
    end
})
CombatTab:CreateSlider({
    Name = "Aimbot Smoothing",
    Range = {0, 1},
    Increment = 0.1,
    Suffix = "",
    CurrentValue = 0.5,
    Callback = function(value)
        getgenv().AimbotSmoothing = value
        sysmsg("Aimbot Smoothing set to " .. value)
    end
})
CombatTab:CreateDropdown({
    Name = "Aimbot Aim Part",
    Options = {"Head", "Body"},
    CurrentOption = "Head",
    Callback = function(option)
        getgenv().AimbotAimPart = option
        sysmsg("Aimbot Aim Part set to " .. option)
    end
})
getgenv().ReachExtender = false
getgenv().ReachDistance = 20
local reachConnection
local function extendReach()
    if getgenv().ReachExtender and LocalPlayer.Character then
        local tool = LocalPlayer.Character:FindFirstChildOfClass("Tool")
        if tool and tool:FindFirstChild("Handle") then
            tool.Handle.Size = Vector3.new(1, 1, getgenv().ReachDistance)
            tool.Handle.Transparency = 0.5
        end
    end
end
CombatTab:CreateToggle({
    Name = "Reach Extender",
    CurrentValue = false,
    Callback = function(state)
        getgenv().ReachExtender = state
        setStatusLine("ReachExtender", state)
        sysmsg("Reach Extender: " .. (state and "ON" or "OFF"))
        if state then
            reachConnection = RunService.Heartbeat:Connect(extendReach)
        else
            if reachConnection then
                reachConnection:Disconnect()
                reachConnection = nil
            end
            if LocalPlayer.Character then
                local tool = LocalPlayer.Character:FindFirstChildOfClass("Tool")
                if tool and tool:FindFirstChild("Handle") then
                    tool.Handle.Size = Vector3.new(1, 1, 1)
                    tool.Handle.Transparency = 0
                end
            end
        end
    end
})
CombatTab:CreateSlider({
    Name = "Reach Distance",
    Range = {10, 50},
    Increment = 1,
    Suffix = "studs",
    CurrentValue = 20,
    Callback = function(value)
        getgenv().ReachDistance = value
        sysmsg("Reach Distance set to " .. value .. " studs")
    end
})
getgenv().AutoFire = false
getgenv().AutoFireRate = 0.1
local autoFireConnection
local function autoFireUpdate()
    if getgenv().AutoFire and LocalPlayer.Character then
        local tool = LocalPlayer.Character:FindFirstChildOfClass("Tool")
        if tool then
            tool:Activate()
            wait(getgenv().AutoFireRate)
        end
    end
end
CombatTab:CreateToggle({
    Name = "Auto Fire",
    CurrentValue = false,
    Callback = function(state)
        getgenv().AutoFire = state
        setStatusLine("AutoFire", state)
        sysmsg("Auto Fire: " .. (state and "ON" or "OFF"))
        if state then
            autoFireConnection = RunService.Heartbeat:Connect(autoFireUpdate)
        else
            if autoFireConnection then
                autoFireConnection:Disconnect()
                autoFireConnection = nil
            end
        end
    end
})
CombatTab:CreateSlider({
    Name = "Auto Fire Rate",
    Range = {0.01, 1},
    Increment = 0.01,
    Suffix = "s",
    CurrentValue = 0.1,
    Callback = function(value)
        getgenv().AutoFireRate = value
        sysmsg("Auto Fire Rate set to " .. value .. " s")
    end
})
local function getPlayerList()
    local playerNames = {}
    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer then
            table.insert(playerNames, plr.Name)
        end
    end
    return playerNames
end
CombatTab:CreateDropdown({
    Name = "Select Player to TP To",
    Options = getPlayerList(),
    CurrentOption = "",
    Callback = function(option) end
})
CombatTab:CreateButton({
    Name = "Teleport to Selected Player",
    Callback = function()
        local selected = Rayfield.Flags.TPPlayerDropdown.CurrentOption
        if selected then
            local targetPlr = Players:FindFirstChild(selected)
            if targetPlr and targetPlr.Character and targetPlr.Character:FindFirstChild("HumanoidRootPart") then
                local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
                local hrp = char:WaitForChild("HumanoidRootPart")
                hrp.CFrame = targetPlr.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, -3)
                sysmsg("Teleported to " .. selected)
            else
                sysmsg("Target player not found or invalid")
            end
        else
            sysmsg("No player selected")
        end
    end
})

-- Visual Tab
local VisualTab = Window:CreateTab("Visual")
getgenv().ESP_Enabled = false
getgenv().ESP_Tracers = false
getgenv().Aura_Enabled = false
getgenv().ESP_Boxes = false
getgenv().Item_ESP = false
getgenv().FOV_Value = Camera.FieldOfView
VisualTab:CreateToggle({
    Name = "ESP Names & Health",
    CurrentValue = false,
    Callback = function(state)
        getgenv().ESP_Enabled = state
        setStatusLine("ESP Names/Health", state)
        sysmsg("ESP Names/Health: "..(state and "ON" or "OFF"))
    end
})
VisualTab:CreateToggle({
    Name = "ESP Tracers",
    CurrentValue = false,
    Callback = function(state)
        getgenv().ESP_Tracers = state
        setStatusLine("ESP Tracers", state)
        sysmsg("ESP Tracers: "..(state and "ON" or "OFF"))
    end
})
VisualTab:CreateToggle({
    Name = "Aura",
    CurrentValue = false,
    Callback = function(state)
        getgenv().Aura_Enabled = state
        setStatusLine("Aura", state)
        sysmsg("Aura: "..(state and "ON" or "OFF"))
    end
})
getgenv().Fullbright = false
local originalLighting = {
    Brightness = Lighting.Brightness,
    ClockTime = Lighting.ClockTime,
    FogEnd = Lighting.FogEnd,
    GlobalShadows = Lighting.GlobalShadows,
    OutdoorAmbient = Lighting.OutdoorAmbient
}
VisualTab:CreateToggle({
    Name = "Fullbright",
    CurrentValue = false,
    Callback = function(state)
        getgenv().Fullbright = state
        setStatusLine("Fullbright", state)
        sysmsg("Fullbright: " .. (state and "ON" or "OFF"))
        if state then
            Lighting.Brightness = 2
            Lighting.ClockTime = 14
            Lighting.FogEnd = 100000
            Lighting.GlobalShadows = false
            Lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
        else
            Lighting.Brightness = originalLighting.Brightness
            Lighting.ClockTime = originalLighting.ClockTime
            Lighting.FogEnd = originalLighting.FogEnd
            Lighting.GlobalShadows = originalLighting.GlobalShadows
            Lighting.OutdoorAmbient = originalLighting.OutdoorAmbient
        end
    end
})
local ESPBoxTable = {}
local function getTeamColor(plr)
    if plr.Team then
        return plr.TeamColor.Color
    end
    return Color3.new(1, 0, 0)
end
VisualTab:CreateToggle({
    Name = "ESP Boxes",
    CurrentValue = false,
    Callback = function(state)
        getgenv().ESP_Boxes = state
        setStatusLine("ESP Boxes", state)
        sysmsg("ESP Boxes: " .. (state and "ON" or "OFF"))
    end
})
local itemESPConnections = {}
VisualTab:CreateToggle({
    Name = "Item ESP",
    CurrentValue = false,
    Callback = function(state)
        getgenv().Item_ESP = state
        setStatusLine("Item ESP", state)
        sysmsg("Item ESP: " .. (state and "ON" or "OFF"))
        if state then
            for _, obj in pairs(Workspace:GetDescendants()) do
                if obj:IsA("Tool") and obj:FindFirstChild("Handle") then
                    local billboard = Instance.new("BillboardGui", obj.Handle)
                    billboard.Adornee = obj.Handle
                    billboard.Size = UDim2.new(0, 100, 0, 50)
                    billboard.AlwaysOnTop = true
                    local label = Instance.new("TextLabel", billboard)
                    label.Size = UDim2.new(1, 0, 1, 0)
                    label.BackgroundTransparency = 1
                    label.Text = obj.Name
                    label.TextColor3 = Color3.new(0, 1, 0)
                    label.TextSize = 14
                    table.insert(itemESPConnections, billboard)
                end
            end
            itemESPConnections.add = Workspace.DescendantAdded:Connect(function(obj)
                if getgenv().Item_ESP and obj:IsA("Tool") and obj:FindFirstChild("Handle") then
                    local billboard = Instance.new("BillboardGui", obj.Handle)
                    billboard.Adornee = obj.Handle
                    billboard.Size = UDim2.new(0, 100, 0, 50)
                    billboard.AlwaysOnTop = true
                    local label = Instance.new("TextLabel", billboard)
                    label.Size = UDim2.new(1, 0, 1, 0)
                    label.BackgroundTransparency = 1
                    label.Text = obj.Name
                    label.TextColor3 = Color3.new(0, 1, 0)
                    label.TextSize = 14
                    table.insert(itemESPConnections, billboard)
                end
            end)
        else
            for _, gui in pairs(itemESPConnections) do
                gui:Destroy()
            end
            itemESPConnections = {}
            if itemESPConnections.add then
                itemESPConnections.add:Disconnect()
            end
        end
    end
})
VisualTab:CreateSlider({
    Name = "FOV Changer",
    Range = {70, 120},
    Increment = 1,
    Suffix = "degrees",
    CurrentValue = Camera.FieldOfView,
    Callback = function(value)
        getgenv().FOV_Value = value
        Camera.FieldOfView = value
        sysmsg("FOV set to " .. value .. " degrees")
    end
})

-- Misc Tab
local MiscTab = Window:CreateTab("Misc")
MiscTab:CreateButton({
    Name = "Server Hopper (Low Players)",
    Callback = function()
        local placeId = game.PlaceId
        local servers = HttpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. placeId .. "/servers/Public?sortOrder=Asc&limit=100")).data
        for _, server in pairs(servers) do
            if server.playing < server.maxPlayers then
                TeleportService:TeleportToPlaceInstance(placeId, server.id)
                sysmsg("Hopping to server with " .. server.playing .. " players")
                return
            end
        end
        sysmsg("No low player servers found")
    end
})
getgenv().ChatSpam = false
getgenv().ChatMessage = "Buzz Hub Best!"
getgenv().ChatDelay = 2
local chatSpamConnection
local chatEvent = ReplicatedStorage:FindFirstChild("DefaultChatSystemChatEvents") and ReplicatedStorage.DefaultChatSystemChatEvents:FindFirstChild("SayMessageRequest")
local function spamChat()
    if chatEvent then
        chatEvent:FireServer(getgenv().ChatMessage, "All")
    end
end
MiscTab:CreateToggle({
    Name = "Chat Spammer",
    CurrentValue = false,
    Callback = function(state)
        getgenv().ChatSpam = state
        setStatusLine("ChatSpam", state)
        sysmsg("Chat Spammer: " .. (state and "ON" or "OFF"))
        if state then
            chatSpamConnection = RunService.Heartbeat:Connect(function()
                if getgenv().ChatSpam then
                    spamChat()
                    wait(getgenv().ChatDelay)
                end
            end)
        else
            if chatSpamConnection then
                chatSpamConnection:Disconnect()
                chatSpamConnection = nil
            end
        end
    end
})
MiscTab:CreateInput({
    Name = "Chat Message",
    PlaceholderText = "Enter message",
    Callback = function(val)
        getgenv().ChatMessage = val
        sysmsg("Chat Message set to: " .. val)
    end
})
MiscTab:CreateSlider({
    Name = "Chat Delay",
    Range = {1, 10},
    Increment = 0.5,
    Suffix = "s",
    CurrentValue = 2,
    Callback = function(value)
        getgenv().ChatDelay = value
        sysmsg("Chat Delay set to " .. value .. " s")
    end
})
MiscTab:CreateKeybind({
    Name = "Toggle Fly",
    CurrentKeybind = "F",
    HoldToInteract = false,
    Callback = function()
        fly.enabled = not fly.enabled
        setStatusLine("Fly", fly.enabled)
        sysmsg("Fly: " .. (fly.enabled and "ON" or "OFF"))
        local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
        local hrp = char:WaitForChild("HumanoidRootPart")
        if fly.enabled then
            createFly(hrp)
            fly.heartbeat = RunService.Heartbeat:Connect(flyUpdate)
            flyGui.Enabled = true
        else
            destroyFly()
            flyGui.Enabled = false
        end
    end
})
MiscTab:CreateKeybind({
    Name = "Toggle Silent Aim",
    CurrentKeybind = "Q",
    HoldToInteract = false,
    Callback = function()
        getgenv().SilentAim = not getgenv().SilentAim
        setStatusLine("SilentAim", getgenv().SilentAim)
        sysmsg("Silent Aim: " .. (getgenv().SilentAim and "ON" or "OFF"))
    end
})

-- ESP Drawing
local Drawing = Drawing
local ESPTable = {}
local TracerTable = {}
local BoxTable = {}
local auraPart = nil
local function drawBox(plr)
    local quad1 = Drawing.new("Line")
    local quad2 = Drawing.new("Line")
    local quad3 = Drawing.new("Line")
    local quad4 = Drawing.new("Line")
    quad1.Thickness = 1.5
    quad2.Thickness = 1.5
    quad3.Thickness = 1.5
    quad4.Thickness = 1.5
    quad1.Color = getTeamColor(plr)
    quad2.Color = getTeamColor(plr)
    quad3.Color = getTeamColor(plr)
    quad4.Color = getTeamColor(plr)
    BoxTable[plr] = {quad1, quad2, quad3, quad4}
end
RunService.RenderStepped:Connect(function()
    for plr, items in pairs(ESPTable) do
        if not getgenv().ESP_Enabled or not plr.Character then
            if items.Text then items.Text:Remove() end
            ESPTable[plr] = nil
        end
    end
    for plr, line in pairs(TracerTable) do
        if not getgenv().ESP_Tracers or not plr.Character then
            if line then line:Remove() end
            TracerTable[plr] = nil
        end
    end
    for plr, quads in pairs(BoxTable) do
        if not getgenv().ESP_Boxes or not plr.Character then
            for _, q in pairs(quads) do q:Remove() end
            BoxTable[plr] = nil
        end
    end
    if getgenv().ESP_Enabled or getgenv().ESP_Tracers or getgenv().ESP_Boxes then
        for _, plr in pairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") and plr.Character:FindFirstChild("Head") then
                local hrp = plr.Character.HumanoidRootPart
                local head = plr.Character.Head
                local hum = plr.Character:FindFirstChildOfClass("Humanoid")
                local pos, onScreen = Camera:WorldToViewportPoint(hrp.Position)
                if onScreen then
                    if getgenv().ESP_Enabled then
                        if not ESPTable[plr] then
                            local text = Drawing.new("Text")
                            text.Text = plr.Name
                            text.Size = 16
                            text.Color = Color3.new(1, 0, 0)
                            text.Center = true
                            text.Outline = true
                            ESPTable[plr] = {Text = text}
                        end
                        ESPTable[plr].Text.Position = Vector2.new(pos.X, pos.Y - 25)
                        if hum then
                            ESPTable[plr].Text.Text = plr.Name .. " | HP:" .. math.floor(hum.Health)
                        end
                        ESPTable[plr].Text.Visible = true
                    end
                    if getgenv().ESP_Tracers then
                        if not TracerTable[plr] then
                            local line = Drawing.new("Line")
                            line.Color = Color3.new(1, 0, 0)
                            line.Thickness = 1.5
                            TracerTable[plr] = line
                        end
                        TracerTable[plr].From = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y)
                        TracerTable[plr].To = Vector2.new(pos.X, pos.Y)
                        TracerTable[plr].Visible = true
                    end
                    if getgenv().ESP_Boxes then
                        if not BoxTable[plr] then
                            drawBox(plr)
                        end
                        local corners = {
                            Camera:WorldToViewportPoint(head.Position + Vector3.new(1, 2, 0)),
                            Camera:WorldToViewportPoint(head.Position + Vector3.new(1, -3, 0)),
                            Camera:WorldToViewportPoint(head.Position + Vector3.new(-1, -3, 0)),
                            Camera:WorldToViewportPoint(head.Position + Vector3.new(-1, 2, 0))
                        }
                        local quads = BoxTable[plr]
                        quads[1].From = Vector2.new(corners[1].X, corners[1].Y)
                        quads[1].To = Vector2.new(corners[2].X, corners[2].Y)
                        quads[1].Visible = true
                        quads[2].From = Vector2.new(corners[2].X, corners[2].Y)
                        quads[2].To = Vector2.new(corners[3].X, corners[3].Y)
                        quads[2].Visible = true
                        quads[3].From = Vector2.new(corners[3].X, corners[3].Y)
                        quads[3].To = Vector2.new(corners[4].X, corners[4].Y)
                        quads[3].Visible = true
                        quads[4].From = Vector2.new(corners[4].X, corners[4].Y)
                        quads[4].To = Vector2.new(corners[1].X, corners[1].Y)
                        quads[4].Visible = true
                    end
                else
                    if ESPTable[plr] then ESPTable[plr].Text.Visible = false end
                    if TracerTable[plr] then TracerTable[plr].Visible = false end
                    if BoxTable[plr] then for _, q in pairs(BoxTable[plr]) do q.Visible = false end end
                end
            end
        end
    end
    if getgenv().Aura_Enabled then
        local char = LocalPlayer.Character
        if char and char:FindFirstChild("HumanoidRootPart") then
            if not auraPart then
                auraPart = Instance.new("Part", workspace)
                auraPart.Anchored = true
                auraPart.CanCollide = false
                auraPart.Material = Enum.Material.Neon
                auraPart.Size = Vector3.new(6, 6, 6)
                auraPart.Transparency = 0.5
                auraPart.Color = Color3.fromRGB(100, 200, 255)
                auraPart.Shape = Enum.PartType.Ball
                auraPart.Name = "LocalAura"
            end
            auraPart.CFrame = CFrame.new(char.HumanoidRootPart.Position)
            auraPart.Transparency = 0.3 + 0.2 * math.sin(tick() * 5)
        else
            if auraPart then auraPart:Destroy(); auraPart = nil end
        end
    else
        if auraPart then auraPart:Destroy(); auraPart = nil end
    end
end)

sysmsg("Buzz Hub Loaded! Click the logo to open/close the hub.")
Rayfield:LoadConfiguration()