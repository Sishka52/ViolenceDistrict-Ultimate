local v0 = game:GetService("Players")
local v1 = game:GetService("RunService")
local v2 = game:GetService("UserInputService")
local v3 = game:GetService("TweenService")
local v4 = game:GetService("Lighting")
local v5 = game:GetService("Teams")
local v6 = game:GetService("Workspace")
local v7 = game:GetService("HttpService")
local v8 = game:GetService("CoreGui")
local v9 = v0.LocalPlayer
local v10 = v9:WaitForChild("PlayerGui")

local v11 = {}
v11._cache = {}
v11._connections = {}
v11._espCache = {}
v11._lastUpdate = 0
v11._updateInterval = 0.1

v11.ScreenGui = Instance.new("ScreenGui")
v11.ScreenGui.Name = "Sishka52"
v11.ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
pcall(function() 
    v11.ScreenGui.Parent = v8
end)

v11.MainFrame = Instance.new("Frame")
v11.MainFrame.Name = "MainFrame"
v11.MainFrame.Size = UDim2.new(0, 450, 0, 650)
v11.MainFrame.Position = UDim2.new(0, 20, 0, 100)
v11.MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
v11.MainFrame.BorderSizePixel = 0
v11.MainFrame.ClipsDescendants = true
v11.MainFrame.Parent = v11.ScreenGui

v11.dragging = false
v11.dragInput = nil
v11.dragStart = nil
v11.startPos = nil

v11.update = function(v363)
    if v11.dragging then
        local v1219 = v363.Position - v11.dragStart
        v11.MainFrame.Position = UDim2.new(
            v11.startPos.X.Scale,
            v11.startPos.X.Offset + v1219.X,
            v11.startPos.Y.Scale,
            v11.startPos.Y.Offset + v1219.Y
        )
    end
end

v11.MainFrame.InputBegan:Connect(function(v364)
    if v364.UserInputType == Enum.UserInputType.MouseButton1 then
        v11.dragging = true
        v11.dragStart = v364.Position
        v11.startPos = v11.MainFrame.Position
    end
end)

v11.MainFrame.InputChanged:Connect(function(v365)
    if v365.UserInputType == Enum.UserInputType.MouseMovement then
        v11.dragInput = v365
    end
end)

v2.InputChanged:Connect(function(v366)
    if v366 == v11.dragInput and v11.dragging then
        v11.update(v366)
    end
end)

v2.InputEnded:Connect(function(v367)
    if v367.UserInputType == Enum.UserInputType.MouseButton1 then
        v11.dragging = false
    end
end)

v11.UICorner = Instance.new("UICorner")
v11.UICorner.CornerRadius = UDim.new(0, 12)
v11.UICorner.Parent = v11.MainFrame

v11.UIStroke = Instance.new("UIStroke")
v11.UIStroke.Color = Color3.fromRGB(60, 60, 70)
v11.UIStroke.Thickness = 2
v11.UIStroke.Parent = v11.MainFrame

v11.TitleFrame = Instance.new("Frame")
v11.TitleFrame.Name = "TitleFrame"
v11.TitleFrame.Size = UDim2.new(1, 0, 0, 40)
v11.TitleFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
v11.TitleFrame.BorderSizePixel = 0
v11.TitleFrame.Parent = v11.MainFrame

v11.TitleCorner = Instance.new("UICorner")
v11.TitleCorner.CornerRadius = UDim.new(0, 12)
v11.TitleCorner.Parent = v11.TitleFrame

v11.TitleLabel = Instance.new("TextLabel")
v11.TitleLabel.Name = "TitleLabel"
v11.TitleLabel.Size = UDim2.new(1, 0, 1, 0)
v11.TitleLabel.BackgroundTransparency = 1
v11.TitleLabel.Text = "VIOLENCE DISTRICT ULTIMATE"
v11.TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
v11.TitleLabel.TextSize = 16
v11.TitleLabel.Font = Enum.Font.GothamBold
v11.TitleLabel.Parent = v11.TitleFrame

v11.TabButtonsFrame = Instance.new("Frame")
v11.TabButtonsFrame.Name = "TabButtonsFrame"
v11.TabButtonsFrame.Size = UDim2.new(1, -30, 0, 30)
v11.TabButtonsFrame.Position = UDim2.new(0, 15, 0, 45)
v11.TabButtonsFrame.BackgroundTransparency = 1
v11.TabButtonsFrame.Parent = v11.MainFrame

v11.TabButtonsLayout = Instance.new("UIListLayout")
v11.TabButtonsLayout.FillDirection = Enum.FillDirection.Horizontal
v11.TabButtonsLayout.Padding = UDim.new(0, 5)
v11.TabButtonsLayout.Parent = v11.TabButtonsFrame

v11.ContentFrame = Instance.new("Frame")
v11.ContentFrame.Name = "ContentFrame"
v11.ContentFrame.Size = UDim2.new(1, -30, 1, -90)
v11.ContentFrame.Position = UDim2.new(0, 15, 0, 80)
v11.ContentFrame.BackgroundTransparency = 1
v11.ContentFrame.Parent = v11.MainFrame

v11.ESPSettingsFrame = Instance.new("ScrollingFrame")
v11.ESPSettingsFrame.Name = "ESPSettingsFrame"
v11.ESPSettingsFrame.Size = UDim2.new(1, 0, 1, 0)
v11.ESPSettingsFrame.BackgroundTransparency = 1
v11.ESPSettingsFrame.ScrollBarThickness = 4
v11.ESPSettingsFrame.ScrollBarImageColor3 = Color3.fromRGB(80, 80, 90)
v11.ESPSettingsFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
v11.ESPSettingsFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
v11.ESPSettingsFrame.Visible = true
v11.ESPSettingsFrame.Parent = v11.ContentFrame

v11.ESPColorsFrame = Instance.new("ScrollingFrame")
v11.ESPColorsFrame.Name = "ESPColorsFrame"
v11.ESPColorsFrame.Size = UDim2.new(1, 0, 1, 0)
v11.ESPColorsFrame.BackgroundTransparency = 1
v11.ESPColorsFrame.ScrollBarThickness = 4
v11.ESPColorsFrame.ScrollBarImageColor3 = Color3.fromRGB(80, 80, 90)
v11.ESPColorsFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
v11.ESPColorsFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
v11.ESPColorsFrame.Visible = false
v11.ESPColorsFrame.Parent = v11.ContentFrame

v11.GameFeaturesFrame = Instance.new("ScrollingFrame")
v11.GameFeaturesFrame.Name = "GameFeaturesFrame"
v11.GameFeaturesFrame.Size = UDim2.new(1, 0, 1, 0)
v11.GameFeaturesFrame.BackgroundTransparency = 1
v11.GameFeaturesFrame.ScrollBarThickness = 4
v11.GameFeaturesFrame.ScrollBarImageColor3 = Color3.fromRGB(80, 80, 90)
v11.GameFeaturesFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
v11.GameFeaturesFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
v11.GameFeaturesFrame.Visible = false
v11.GameFeaturesFrame.Parent = v11.ContentFrame

v11.VisualSettingsFrame = Instance.new("ScrollingFrame")
v11.VisualSettingsFrame.Name = "VisualSettingsFrame"
v11.VisualSettingsFrame.Size = UDim2.new(1, 0, 1, 0)
v11.VisualSettingsFrame.BackgroundTransparency = 1
v11.VisualSettingsFrame.ScrollBarThickness = 4
v11.VisualSettingsFrame.ScrollBarImageColor3 = Color3.fromRGB(80, 80, 90)
v11.VisualSettingsFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
v11.VisualSettingsFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
v11.VisualSettingsFrame.Visible = false
v11.VisualSettingsFrame.Parent = v11.ContentFrame

v11.ESPLayout = Instance.new("UIListLayout")
v11.ESPLayout.Padding = UDim.new(0, 15)
v11.ESPLayout.Parent = v11.ESPSettingsFrame

v11.ColorsLayout = Instance.new("UIListLayout")
v11.ColorsLayout.Padding = UDim.new(0, 15)
v11.ColorsLayout.Parent = v11.ESPColorsFrame

v11.FeaturesLayout = Instance.new("UIListLayout")
v11.FeaturesLayout.Padding = UDim.new(0, 15)
v11.FeaturesLayout.Parent = v11.GameFeaturesFrame

v11.VisualLayout = Instance.new("UIListLayout")
v11.VisualLayout.Padding = UDim.new(0, 15)
v11.VisualLayout.Parent = v11.VisualSettingsFrame

v11._lastGeneratorCheck = 0
v11._lastPalletCheck = 0
v11.AutoRefreshConnection = nil
v11.ThirdPersonEnabled = false
v11.ThirdPersonConnection = nil
v11.OriginalCameraType = nil
v11.RotatePersonEnabled = false
v11.RotateSpeed = 100
v11.RotateConnection = nil
v11.MenuOpen = true
v11.ESPEnabled = false
v11.GeneratorESPEnabled = false
v11.PalletESPEnabled = false
v11.SuperESPEnabled = false
v11.AutoUpdateEnabled = true
v11.MapLoaded = false
v11.GameStarted = false
v11.CrosshairEnabled = false
v11.walkSpeedActive = false
v11.walkSpeed = 16
v11.JumpPowerEnabled = false
v11.JumpPowerValue = 50
v11.JumpPowerConnection = nil
v11.FlyEnabled = false
v11.FlySpeedValue = 50
v11.NoclipEnabled = false
v11.NoclipConnection = nil
v11.NoclipCharacterConnection = nil
v11.GodModeEnabled = false
v11.InvisibleEnabled = false
v11.AntiStunEnabled = false
v11.AntiGrabEnabled = false
v11.MaxEscapeChanceEnabled = false
v11.GrabKillerEnabled = false
v11.RapidFireEnabled = false
v11.DisableTwistAnimationsEnabled = false
v11.NoFogEnabled = false
v11.TimeEnabled = false
v11.TimeValue = 12
v11.MapColorEnabled = false
v11.MapColor = Color3.fromRGB(255, 255, 255)
v11.MapColorSaturation = 1
v11.SurvivorColor = Color3.fromRGB(0, 255, 0)
v11.KillerColor = Color3.fromRGB(255, 0, 0)
v11.GeneratorColor = Color3.fromRGB(0, 100, 255)
v11.PalletColor = Color3.fromRGB(255, 255, 0)
v11.RGBESPEnabled = false
v11.RGBESPSpeed = 1
v11.SuperESPSpeed = 1
v11.AimbotEnabled = false
v11.AimbotConnection = nil
v11.AimbotTarget = nil
v11.AimbotFOV = 50
v11.AimbotSmoothness = 10
v11.AimbotTeamCheck = true
v11.AimbotVisibleCheck = true
v11.AimbotKey = Enum.UserInputType.MouseButton2
v11.AimbotWallCheck = false
v11.TeleportEnabled = false
v11.TeleportFrame = nil
v11.TeleportPlayersFrame = nil
v11.TeleportPlayers = {}
v11.Flying = false
v11.BodyVelocity = nil
v11.BodyGyro = nil
v11.FlyConnection = nil
v11.NoclipConnection = nil
v11.GodModeConnection = nil
v11.AntiStunConnection = nil
v11.AntiGrabConnection = nil
v11.EscapeChanceConnection = nil
v11.GrabKillerConnection = nil
v11.RapidFireConnection = nil
v11.AutoRefreshConnection = nil
v11.TwistAnimationsConnection = nil
v11.NoFogConnection = nil
v11.TimeConnection = nil
v11.MapColorConnection = nil
v11.RGBESPConnection = nil
v11.SuperESPConnection = nil
v11.ESPFolders = {}
v11.ESPConnections = {}
v11.GeneratorESPItems = {}
v11.PalletESPItems = {}

v11.CrosshairFrame = Instance.new("Frame")
v11.CrosshairFrame.Name = "Sishka52Crosshair"
v11.CrosshairFrame.Size = UDim2.new(0, 20, 0, 20)
v11.CrosshairFrame.Position = UDim2.new(0.5, -10, 0.5, -10)
v11.CrosshairFrame.BackgroundTransparency = 1
v11.CrosshairFrame.Visible = false
v11.CrosshairFrame.ZIndex = 1000
v11.CrosshairFrame.Parent = v11.ScreenGui

v11.CrosshairDot = Instance.new("Frame")
v11.CrosshairDot.Name = "CrosshairDot"
v11.CrosshairDot.Size = UDim2.new(0, 4, 0, 4)
v11.CrosshairDot.Position = UDim2.new(0.5, -2, 0.5, -2)
v11.CrosshairDot.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
v11.CrosshairDot.BorderSizePixel = 0
v11.CrosshairDot.Parent = v11.CrosshairFrame

v11.CrosshairCorner = Instance.new("UICorner")
v11.CrosshairCorner.CornerRadius = UDim.new(0, 2)
v11.CrosshairCorner.Parent = v11.CrosshairDot

v11.AimbotFOVCircle = Instance.new("Frame")
v11.AimbotFOVCircle.Name = "Sishka52FOVCircle"
v11.AimbotFOVCircle.Size = UDim2.new(0, v11.AimbotFOV, 0, v11.AimbotFOV)
v11.AimbotFOVCircle.AnchorPoint = Vector2.new(0.5, 0.5)
v11.AimbotFOVCircle.Position = UDim2.new(0.5, 0, 0.5, 0)
v11.AimbotFOVCircle.BackgroundTransparency = 1
v11.AimbotFOVCircle.BorderSizePixel = 2
v11.AimbotFOVCircle.BorderColor3 = Color3.fromRGB(255, 0, 0)
v11.AimbotFOVCircle.Visible = false
v11.AimbotFOVCircle.Parent = v11.ScreenGui

local v240 = Instance.new("UICorner")
v240.CornerRadius = UDim.new(1, 0)
v240.Parent = v11.AimbotFOVCircle

v11.PlayerAddedConnection = nil
v11.MapChecker = nil
v11.GameStartChecker = nil
v11.GameStateChecker = nil
v11.LastGameState = ""
v11.AimbotFunctions = {}
v11.ESPFunctions = {}
v11.MovementFunctions = {}

v11.AimbotFunctions.isPlayerVisible = function(v368)
    if not v11.AimbotWallCheck then
        return true
    end
    
    local v369 = v368.Character
    if not v369 then
        return false
    end
    
    local v370 = v369:FindFirstChild("Head")
    if not v370 then
        return false
    end
    
    local v371 = v6.CurrentCamera
    local v372 = v371.CFrame.Position
    local v373 = (v370.Position - v372).Unit
    local v374 = (v370.Position - v372).Magnitude
    
    local v375 = RaycastParams.new()
    v375.FilterDescendantsInstances = {v9.Character, v369}
    v375.FilterType = Enum.RaycastFilterType.Blacklist
    v375.IgnoreWater = true
    
    local v380 = v6:Raycast(v372, v373 * v374, v375)
    return v380 == nil
end

v11.AimbotFunctions.findClosestPlayer = function()
    local v381 = nil
    local v382 = v11.AimbotFOV
    local v383 = v6.CurrentCamera
    
    for v1058, v1059 in pairs(v0:GetPlayers()) do
        if v1059 ~= v9 and v1059.Character then
            if v11.AimbotTeamCheck and not v11.IsPlayerKiller(v1059) then
                continue
            end
            
            local v1325 = v1059.Character:FindFirstChild("Head")
            if v1325 then
                local v1467, v1468 = v383:WorldToViewportPoint(v1325.Position)
                if v1468 then
                    if v11.AimbotVisibleCheck and not v11.AimbotFunctions.isPlayerVisible(v1059) then
                        continue
                    end
                    
                    local v1541 = Vector2.new(v383.ViewportSize.X / 2, v383.ViewportSize.Y / 2)
                    local v1542 = Vector2.new(v1467.X, v1467.Y)
                    local v1543 = (v1541 - v1542).Magnitude
                    
                    if v1543 < v382 then
                        v382 = v1543
                        v381 = v1059
                    end
                end
            end
        end
    end
    
    return v381
end

v11.AimbotFunctions.aimAt = function(v384)
    if not v384 or not v384.Character then
        return
    end
    
    local v385 = v384.Character:FindFirstChild("Head")
    if not v385 then
        return
    end
    
    local v386 = v6.CurrentCamera
    local v387 = v386.CFrame.Position
    local v388 = v385.Position
    local v389 = CFrame.lookAt(v387, v388)
    local v390 = (100 - v11.AimbotSmoothness) / 100
    
    v386.CFrame = v386.CFrame:Lerp(v389, v390)
end

v11.AimbotFunctions.updateAimbotUI = function()
    if v11.AimbotEnabled then
        v11.AimbotFOVCircle.Visible = true
    else
        v11.AimbotFOVCircle.Visible = false
    end
    
    v11.AimbotFOVCircle.Size = UDim2.new(0, v11.AimbotFOV, 0, v11.AimbotFOV)
end

v11.AimbotFunctions.setupAimbotSlider = function(v393, v394, v395, v396)
    v393.MouseButton1Down:Connect(function()
        local v1060
        v1060 = v1.RenderStepped:Connect(function()
            if not v2:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
                v1060:Disconnect()
                return
            end
            
            local v1230 = v2:GetMouseLocation()
            local v1231 = v393.AbsolutePosition
            local v1232 = v393.AbsoluteSize.X
            local v1233 = (v1230.X - v1231.X) / v1232
            local v1234 = v394 + ((v395 - v394) * math.clamp(v1233, 0, 1))
            v396(math.floor(v1234))
        end)
    end)
end

v11.AimbotFunctions.toggleAimbot = function()
    v11.AimbotEnabled = not v11.AimbotEnabled
    v11.AimbotFunctions.updateAimbotUI()
    print("Aimbot: " .. (v11.AimbotEnabled and "ENABLED" or "DISABLED"))
end

v11.AimbotFunctions.startAimbot = function()
    if v11.AimbotConnection then
        v11.AimbotConnection:Disconnect()
    end
    
    v11.AimbotConnection = v1.RenderStepped:Connect(function()
        if v11.AimbotEnabled then
            local v1326 = v11.AimbotFunctions.findClosestPlayer()
            if v1326 then
                v11.AimbotFunctions.aimAt(v1326)
            end
        end
    end)
end

v11.AimbotFunctions.stopAimbot = function()
    if v11.AimbotConnection then
        v11.AimbotConnection:Disconnect()
        v11.AimbotConnection = nil
    end
end

v11.ToggleAimbot = function(v399)
    v11.AimbotEnabled = v399
    
    if v399 then
        v11.AimbotFunctions.startAimbot()
        print("Aimbot: ENABLED")
    else
        v11.AimbotFunctions.stopAimbot()
        print("Aimbot: DISABLED")
    end
    
    v11.AimbotFunctions.updateAimbotUI()
end

v11.UpdateAimbotFOV = function(v401)
    v11.AimbotFOV = v401
    v11.AimbotFunctions.updateAimbotUI()
    print("Aimbot FOV: " .. v401)
end

v11.UpdateAimbotSmoothness = function(v403)
    v11.AimbotSmoothness = v403
    print("Aimbot Smoothness: " .. v403)
end

v11.ToggleAimbotTeamCheck = function(v405)
    v11.AimbotTeamCheck = v405
    print("Aimbot Team Check: " .. (v405 and "ENABLED" or "DISABLED"))
end

v11.ToggleAimbotVisibleCheck = function(v407)
    v11.AimbotVisibleCheck = v407
    print("Aimbot Visible Check: " .. (v407 and "ENABLED" or "DISABLED"))
end

v11.ToggleAimbotWallCheck = function(v409)
    v11.AimbotWallCheck = v409
    print("Aimbot Wall Check: " .. (v409 and "ENABLED" or "DISABLED"))
end

v11.MovementFunctions.UpdateJumpPowerValue = function(v411)
    v11.JumpPowerValue = v411
    print("JumpPower value changed to: " .. v411)
    
    if v11.JumpPowerEnabled then
        v11.UpdateJumpPower()
    end
end

v11.CreateTabButton = function(v413, v414)
    local v415 = Instance.new("TextButton")
    v415.Name = v413 .. "Tab"
    v415.Size = UDim2.new(0.25, -5, 1, 0)
    v415.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    v415.BorderSizePixel = 0
    v415.Text = v413
    v415.TextColor3 = Color3.fromRGB(200, 200, 200)
    v415.TextSize = 12
    v415.Font = Enum.Font.GothamBold
    v415.Parent = v11.TabButtonsFrame
    
    local v427 = Instance.new("UICorner")
    v427.CornerRadius = UDim.new(0, 6)
    v427.Parent = v415
    
    v415.MouseButton1Click:Connect(function()
        v11.ESPSettingsFrame.Visible = false
        v11.ESPColorsFrame.Visible = false
        v11.GameFeaturesFrame.Visible = false
        v11.VisualSettingsFrame.Visible = false
        v414.Visible = true
        
        for v1236, v1237 in ipairs(v11.TabButtonsFrame:GetChildren()) do
            if v1237:IsA("TextButton") then
                v1237.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
                v1237.TextColor3 = Color3.fromRGB(200, 200, 200)
            end
        end
        
        v415.BackgroundColor3 = Color3.fromRGB(0, 100, 255)
        v415.TextColor3 = Color3.fromRGB(255, 255, 255)
    end)
    
    return v415
end

v11.ESPTab = v11.CreateTabButton("ESP", v11.ESPSettingsFrame)
v11.ColorsTab = v11.CreateTabButton("COLORS", v11.ESPColorsFrame)
v11.FeaturesTab = v11.CreateTabButton("FEATURES", v11.GameFeaturesFrame)
v11.VisualTab = v11.CreateTabButton("VISUAL", v11.VisualSettingsFrame)

v11.ESPTab.BackgroundColor3 = Color3.fromRGB(0, 100, 255)
v11.ESPTab.TextColor3 = Color3.fromRGB(255, 255, 255)

v11.MovementFunctions.ToggleJumpPower = function(v430)
    v11.JumpPowerEnabled = v430
    
    if v11.JumpPowerConnection then
        v11.JumpPowerConnection:Disconnect()
        v11.JumpPowerConnection = nil
    end
    
    if v430 then
        print("Enabling JumpPower...")
        v11.UpdateJumpPower()
        
        v11.JumpPowerConnection = v9.CharacterAdded:Connect(function(v1327)
            print("New character detected, applying JumpPower...")
            
            for v1409 = 1, 3 do
                wait(1)
                v11.UpdateJumpPower()
            end
            
            local v1328 = v1327:WaitForChild("Humanoid", 5)
            if v1328 then
                v1328:GetPropertyChangedSignal("JumpPower"):Connect(function()
                    if v11.JumpPowerEnabled and v1328.JumpPower ~= v11.JumpPowerValue then
                        v1328.JumpPower = v11.JumpPowerValue
                        print("JumpPower corrected: " .. v11.JumpPowerValue)
                    end
                end)
                
                while v11.JumpPowerEnabled and v1327 and v1328 do
                    wait(2)
                    if v1328.JumpPower ~= v11.JumpPowerValue then
                        v1328.JumpPower = v11.JumpPowerValue
                        print("JumpPower force updated: " .. v11.JumpPowerValue)
                    end
                end
            end
        end)
        
        coroutine.wrap(function()
            while v11.JumpPowerEnabled do
                wait(3)
                v11.UpdateJumpPower()
            end
        end)()
    else
        local v1240 = v9.Character
        if v1240 then
            local v1410 = v1240:FindFirstChildOfClass("Humanoid")
            if v1410 then
                v1410.JumpPower = 50
            end
        end
        
        print("JumpPower: DISABLED")
    end
end

v11.UnlockCursor = function()
    pcall(function()
        v2.MouseIconEnabled = true
        if not v11.FlyEnabled then
            v2.MouseBehavior = Enum.MouseBehavior.Default
        end
    end)
end

v11.GetPlayerRole = function(v432)
    if not v432 or v432 == v9 then
        return "Unknown"
    end
    
    if v11._cache.roleCache and v11._cache.roleCache[v432] and (tick() - (v11._cache.roleCacheTime or 0)) < 2 then
        return v11._cache.roleCache[v432]
    end
    
    v11._cache.roleCache = v11._cache.roleCache or {}
    v11._cache.roleCacheTime = tick()
    local v435 = "Unknown"
    
    pcall(function()
        if v432.Team then
            local v1331 = string.lower(v432.Team.Name)
            if v1331 == "spectator" or v1331 == "spectators" then
                v435 = "Spectator"
                v11._cache.roleCache[v432] = v435
                return
            elseif v1331 == "killer" or v1331 == "murderer" or v1331 == "hunter" then
                v435 = "Killer"
                v11._cache.roleCache[v432] = v435
                return
            elseif v1331 == "survivor" or v1331 == "civilian" or v1331 == "victim" then
                v435 = "Survivor"
                v11._cache.roleCache[v432] = v435
                return
            end
        end
        
        local v1069 = v432:FindFirstChild("leaderstats")
        if v1069 then
            local v1332 = v1069:FindFirstChild("Role") or v1069:FindFirstChild("Team") or v1069:FindFirstChild("Class")
            if v1332 then
                local v1470 = string.lower(tostring(v1332.Value))
                if string.find(v1470, "spectator") then
                    v435 = "Spectator"
                elseif string.find(v1470, "killer") or string.find(v1470, "murderer") or string.find(v1470, "hunter") then
                    v435 = "Killer"
                elseif string.find(v1470, "survivor") or string.find(v1470, "civilian") then
                    v435 = "Survivor"
                end
                v11._cache.roleCache[v432] = v435
                return
            end
        end
        
        if v11.GameStarted then
            local function v1333(v1411)
                if not v1411 then
                    return false
                end
                
                local v1412 = {"knife", "axe", "gun", "katana", "sword", "murder", "killer", "weapon"}
                for v1472, v1473 in pairs(v1411:GetChildren()) do
                    if v1473:IsA("Tool") then
                        local v1545 = string.lower(v1473.Name)
                        for v1569, v1570 in ipairs(v1412) do
                            if string.find(v1545, v1570) then
                                return true
                            end
                        end
                    end
                end
                return false
            end
            
            local v1334 = v432:FindFirstChild("Backpack")
            local v1335 = v432.Character
            
            if v1334 and v1333(v1334) then
                v435 = "Killer"
            elseif v1335 and v1333(v1335) then
                v435 = "Killer"
            else
                v435 = "Survivor"
            end
        else
            v435 = "Survivor"
        end
        
        v11._cache.roleCache[v432] = v435
    end)
    
    return v435
end

v11.IsPlayerSpectator = function(v436)
    return v11.GetPlayerRole(v436) == "Spectator"
end

v11.IsPlayerKiller = function(v437)
    return v11.GetPlayerRole(v437) == "Killer"
end

v11.IsPlayerSurvivor = function(v438)
    return v11.GetPlayerRole(v438) == "Survivor"
end

v11.IsValidPlayerForESP = function(v439)
    if not v439 then
        return false
    end
    
    if v439 == v9 then
        return false
    end
    
    if v11.IsPlayerSpectator(v439) then
        return false
    end
    
    if not v11.GameStarted then
        return false
    end
    
    return true
end

v11.CheckGameStarted = function()
    local v440, v441 = pcall(function()
        v11._cache.roleCache = {}
        local v1072 = 0
        local v1073 = false
        local v1074 = false
        
        for v1241, v1242 in pairs(v0:GetPlayers()) do
            if v1242 ~= v9 then
                local v1413 = v11.GetPlayerRole(v1242)
                if v1413 == "Killer" then
                    v1073 = true
                    v1072 = v1072 + 1
                elseif v1413 == "Survivor" then
                    v1074 = true
                    v1072 = v1072 + 1
                end
            end
        end
        
        return (v1073 and v1074) or (v1072 >= 2 and v11.MapLoaded)
    end)
    
    return (v440 and v441) or false
end

v11.CheckMapLoaded = function()
    local v442, v443 = pcall(function()
        local v1075 = {"Generators", "Generator", "Pallets", "Pallet", "Exit", "Doors", "GameArea", "Map"}
        for v1243, v1244 in ipairs(v1075) do
            if v6:FindFirstChild(v1244) then
                return true
            end
        end
        
        for v1245, v1246 in pairs(v0:GetPlayers()) do
            if v1246 ~= v9 then
                local v1414 = v11.GetPlayerRole(v1246)
                if v1414 ~= "Spectator" and v1414 ~= "Unknown" then
                    return true
                end
            end
        end
        
        return false
    end)
    
    return (v442 and v443) or false
end

v11.CreateESP = function(v444)
    if not v11.IsValidPlayerForESP(v444) then
        v11.RemoveESP(v444)
        return
    end
    
    if v11.ESPFolders[v444] then
        if v11.ESPFolders[v444].Parent then
            return
        else
            v11.ESPFolders[v444] = nil
        end
    end
    
    local function v445(v1076)
        if not v1076 or not v1076.Parent then
            v11.RemoveESP(v444)
            return
        end
        
        local v1077 = v1076:WaitForChild("HumanoidRootPart", 3)
        local v1078 = v1076:WaitForChild("Humanoid", 3)
        
        if not v1077 or not v1078 then
            v11.RemoveESP(v444)
            return
        end
        
        if not v11.IsValidPlayerForESP(v444) then
            v11.RemoveESP(v444)
            return
        end
        
        local v1079 = v11.GetPlayerRole(v444)
        local v1080 = v1079 == "Killer" and v11.KillerColor or v11.SurvivorColor
        local v1081 = v1079 == "Killer" and "KILLER" or "SURVIVOR"
        
        local v1082 = Instance.new("Folder")
        v1082.Name = v444.Name .. "_ESP"
        v1082.Parent = v11.ScreenGui
        
        local v1086 = Instance.new("Highlight")
        v1086.Name = "ESPHighlight"
        v1086.Adornee = v1076
        v1086.FillColor = v1080
        v1086.FillTransparency = 0.3
        v1086.OutlineColor = v1080
        v1086.OutlineTransparency = 0