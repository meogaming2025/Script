local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Stats = game:GetService("Stats")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local function safePath(root, ...)
	local current = root
	local path = {...}
	for _, name in ipairs(path) do
		if not current then return nil end
		current = current:FindFirstChild(name)
	end
	return current
end

local NetworkRemoteEvent = safePath(ReplicatedStorage, "Modules", "Network", "Network", "RemoteEvent")
local KillersFolder = safePath(workspace, "Players", "Killers")
local GameRerollCharges = safePath(PlayerGui, "MainUI", "AbilityContainer", "Reroll", "Charges")

local oldUI = safePath(PlayerGui, "ChanceAimbotUI")
if oldUI then
	oldUI:Destroy()
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "ChanceAimbotUI"
screenGui.ResetOnSpawn = false
screenGui.Parent = PlayerGui

local hideButton = Instance.new("TextButton")
hideButton.Size = UDim2.new(0, 40, 0, 40)
hideButton.Position = UDim2.new(0, 15, 0, 15)
hideButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
hideButton.TextColor3 = Color3.fromRGB(255, 255, 255)
hideButton.TextSize = 10
hideButton.Font = Enum.Font.GothamBold
hideButton.Text = "HIDE"
hideButton.Active = true
hideButton.Draggable = true
hideButton.Parent = screenGui

local hideButtonCorner = Instance.new("UICorner")
hideButtonCorner.CornerRadius = UDim.new(0, 6)
hideButtonCorner.Parent = hideButton

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 580, 0, 280)
mainFrame.Position = UDim2.new(0.5, -290, 0.5, -140)
mainFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
mainFrame.BorderSizePixel = 0
mainFrame.ClipsDescendants = true
mainFrame.Active = true
mainFrame.Parent = screenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 8)
mainCorner.Parent = mainFrame

local uiHidden = false
hideButton.MouseButton1Click:Connect(function()
	uiHidden = not uiHidden
	mainFrame.Visible = not uiHidden
	hideButton.Text = uiHidden and "UNHIDE" or "HIDE"
	hideButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
end)

local titleBar = Instance.new("Frame")
titleBar.Size = UDim2.new(1, 0, 0, 30)
titleBar.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
titleBar.BorderSizePixel = 0
titleBar.Parent = mainFrame

local titleBarCorner = Instance.new("UICorner")
titleBarCorner.CornerRadius = UDim.new(0, 8)
titleBarCorner.Parent = titleBar

local titleBarFix = Instance.new("Frame")
titleBarFix.Size = UDim2.new(1, 0, 0, 8)
titleBarFix.Position = UDim2.new(0, 0, 1, -8)
titleBarFix.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
titleBarFix.BorderSizePixel = 0
titleBarFix.Parent = titleBar

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -60, 1, 0)
titleLabel.Position = UDim2.new(0, 10, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "Chance aimbot V3"
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.TextScaled = true
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Font = Enum.Font.GothamBold
titleLabel.Parent = titleBar

local draggingMain = false
local dragInputMain = nil
local dragStartMain = Vector3.zero
local startPosMain = UDim2.new()

titleBar.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		draggingMain = true
		dragStartMain = input.Position
		startPosMain = mainFrame.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				draggingMain = false
			end
		end)
	end
end)

titleBar.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
		dragInputMain = input
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if input == dragInputMain and draggingMain then
		local delta = input.Position - dragStartMain
		mainFrame.Position = UDim2.new(
			startPosMain.X.Scale,
			startPosMain.X.Offset + delta.X,
			startPosMain.Y.Scale,
			startPosMain.Y.Offset + delta.Y
		)
	end
end)

local function createColumn(name, posX)
	local col = Instance.new("ScrollingFrame")
	col.Name = name
	col.Size = UDim2.new(0, 132, 1, -40)
	col.Position = UDim2.new(0, posX, 0, 35)
	col.BackgroundTransparency = 1
	col.BorderSizePixel = 0
	col.CanvasSize = UDim2.new(0, 0, 0, 0)
	col.AutomaticCanvasSize = Enum.AutomaticSize.Y
	col.ScrollBarThickness = 2
	col.Parent = mainFrame

	local layout = Instance.new("UIListLayout")
	layout.Padding = UDim.new(0, 5)
	layout.FillDirection = Enum.FillDirection.Vertical
	layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Parent = col

	return col
end

local col1 = createColumn("Column1", 8)
local col2 = createColumn("Column2", 150)
local col3 = createColumn("Column3", 292)
local col4 = createColumn("Column4", 434)

local function createButton(parent, text, order)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, 0, 0, 26)
	btn.LayoutOrder = order
	btn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.TextSize = 10
	btn.Font = Enum.Font.GothamMedium
	btn.Text = text
	btn.Parent = parent
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 5)
	corner.Parent = btn
	return btn
end

local function createTextBox(parent, placeholder, order, visible)
	local txt = Instance.new("TextBox")
	txt.Size = UDim2.new(1, 0, 0, 26)
	txt.LayoutOrder = order
	txt.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
	txt.TextColor3 = Color3.fromRGB(255, 255, 255)
	txt.PlaceholderText = placeholder
	txt.Text = ""
	txt.TextSize = 10
	txt.Font = Enum.Font.GothamMedium
	txt.ClearTextOnFocus = false
	txt.Visible = visible
	txt.Parent = parent
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 5)
	corner.Parent = txt
	return txt
end

local function createLabel(parent, text, order)
	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, 0, 0, 14)
	lbl.LayoutOrder = order
	lbl.BackgroundTransparency = 1
	lbl.TextColor3 = Color3.fromRGB(200, 200, 200)
	lbl.TextSize = 9
	lbl.Font = Enum.Font.GothamMedium
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.Text = text
	lbl.Parent = parent
	return lbl
end

local toggleButton = createButton(col1, "Chance Aim: OFF", 1)
local modeButton = createButton(col1, "Prediction Mode: Velocity", 2)
local predictionBox = createTextBox(col1, "Prediction (Velocity only)", 3, true)
predictionBox.Text = "4"

local aimModeButton = createButton(col1, "Aim Behavior: Normal", 4)
local spinSpeedBox = createTextBox(col1, "Spin Duration (sec)", 5, false)
spinSpeedBox.Text = "0.5"

local customAnimToggle = createButton(col1, "Custom Anim: OFF", 6)
local customAnimBox = createTextBox(col1, "Enter Anim ID", 7, false)

local autoCoinFlipButton = createButton(col2, "Auto Coin Flip: OFF", 1)
local chargesButton = createButton(col2, "Charges: 3", 2)
chargesButton.Visible = false

local safeModeButton = createButton(col2, "Safe Mode: OFF", 3)
local studsTextBox = createTextBox(col2, "Enter Studs", 4, false)
studsTextBox.Text = "50"

local espKillerButton = createButton(col2, "ESP Killer: OFF", 5)
espKillerButton.Visible = true 

createLabel(col3, "MaxStamina", 1)
local boxMaxStamina = createTextBox(col3, "MaxStamina", 2, true)
boxMaxStamina.Text = "110"

createLabel(col3, "StaminaLoss", 3)
local boxStaminaLoss = createTextBox(col3, "StaminaLoss", 4, true)
boxStaminaLoss.Text = "9.5"

local btnSurvivorStamina = createButton(col3, "Survivor stamina", 5)
local btnApplySettings = createButton(col3, "Apply Settings", 6)

createLabel(col4, "StaminaGain", 1)
local boxStaminaGain = createTextBox(col4, "StaminaGain", 2, true)
boxStaminaGain.Text = "27"

createLabel(col4, "SprintSpeed", 3)
local boxSprintSpeed = createTextBox(col4, "SprintSpeed", 4, true)
boxSprintSpeed.Text = "28"

local btnKillerStamina = createButton(col4, "Killer stamina", 5)
local toggleAutoApply = createButton(col4, "Auto Apply: OFF", 6)

local useCustomAnim = false
local loadedCustomAnimTrack = nil
local active = false
local autoCoinFlipActive = false
local safeModeActive = false
local espKillerActive = false
local coinFlipCharges = 3
local aimDuration = 1.5085
local spinDuration = tonumber(spinSpeedBox.Text) or 0.5
local Humanoid, HRP = nil, nil
local lastTriggerTime = 0
local aiming = false
local shooting = false
local originalWS, originalJP, originalAutoRotate = nil, nil, nil
local aimMode = "Normal"
local predictionMode = "Velocity"
local movementThreshold = 0.5
local prevFlintVisibleAim = false
local prevFlintVisibleShoot = false

local activeEsps = {}

local function clearEsp()
	for _, espObj in pairs(activeEsps) do
		if espObj then
			pcall(function() espObj:Destroy() end)
		end
	end
	activeEsps = {}
end

safeModeButton.MouseButton1Click:Connect(function()
	safeModeActive = not safeModeActive
	safeModeButton.Text = safeModeActive and "Safe Mode: ON" or "Safe Mode: OFF"
	studsTextBox.Visible = safeModeActive
end)

local autoApplyActive = false

local function applyStaminaSettings()
	local sprintingModule = safePath(ReplicatedStorage, "Systems", "Character", "Game", "Sprinting")
	if sprintingModule then
		local success, m = pcall(function()
			return require(sprintingModule)
		end)
		if success and type(m) == "table" then
			m.MaxStamina = tonumber(boxMaxStamina.Text) or m.MaxStamina
			m.StaminaGain = tonumber(boxStaminaGain.Text) or m.StaminaGain
			m.StaminaLoss = tonumber(boxStaminaLoss.Text) or m.StaminaLoss
			m.SprintSpeed = tonumber(boxSprintSpeed.Text) or m.SprintSpeed
		end
	end
end

btnSurvivorStamina.MouseButton1Click:Connect(function()
	boxMaxStamina.Text = "100"
	boxStaminaGain.Text = "20"
	boxStaminaLoss.Text = "10"
	boxSprintSpeed.Text = "26"
	applyStaminaSettings()
end)

btnKillerStamina.MouseButton1Click:Connect(function()
	boxMaxStamina.Text = "110"
	boxStaminaGain.Text = "27"
	boxStaminaLoss.Text = "9.5"
	boxSprintSpeed.Text = "28"
	applyStaminaSettings()
end)

btnApplySettings.MouseButton1Click:Connect(function()
	applyStaminaSettings()
end)

toggleAutoApply.MouseButton1Click:Connect(function()
	autoApplyActive = not autoApplyActive
	toggleAutoApply.Text = autoApplyActive and "Auto Apply: ON" or "Auto Apply: OFF"
end)

task.spawn(function()
	while true do
		task.wait(2)
		if autoApplyActive then
			pcall(function()
				applyStaminaSettings()
			end)
		end
	end
end)

customAnimToggle.MouseButton1Click:Connect(function()
	useCustomAnim = not useCustomAnim
	customAnimToggle.Text = useCustomAnim and "Custom Anim: ON" or "Custom Anim: OFF"
	customAnimBox.Visible = useCustomAnim
end)

autoCoinFlipButton.MouseButton1Click:Connect(function()
	autoCoinFlipActive = not autoCoinFlipActive
	autoCoinFlipButton.Text = autoCoinFlipActive and "Auto Coin Flip: ON" or "Auto Coin Flip: OFF"
	chargesButton.Visible = autoCoinFlipActive
end)

espKillerButton.MouseButton1Click:Connect(function()
	espKillerActive = not espKillerActive
	espKillerButton.Text = espKillerActive and "ESP Killer: ON" or "ESP Killer: OFF"
	if not espKillerActive then
		clearEsp()
	end
end)

chargesButton.MouseButton1Click:Connect(function()
	coinFlipCharges = coinFlipCharges + 1
	if coinFlipCharges > 3 then
		coinFlipCharges = 1
	end
	chargesButton.Text = "Charges: " .. coinFlipCharges
end)

task.spawn(function()
	while true do
		task.wait(0.1)
		if autoCoinFlipActive then
			pcall(function()
				if safeModeActive and HRP then
					local safeStuds = tonumber(studsTextBox.Text) or 50
					local killers = safePath(workspace, "Players", "Killers") or KillersFolder
					local allowBySafeMode = true
					
					if killers then
						for _, child in ipairs(killers:GetChildren()) do
							local killerHRP = child:FindFirstChild("HumanoidRootPart")
							if killerHRP then
								local dist = (killerHRP.Position - HRP.Position).Magnitude
								if dist < safeStuds then
									allowBySafeMode = false
									break
								end
							end
						end
					end
					
					if not allowBySafeMode then
						return
					end
				end

				local targetChargesUI = safePath(PlayerGui, "MainUI", "AbilityContainer", "Reroll", "Charges") or GameRerollCharges
				if targetChargesUI and NetworkRemoteEvent then
					local currentCharges = tonumber(targetChargesUI.Text) or tonumber(targetChargesUI.Value)
					if currentCharges and currentCharges < coinFlipCharges then
						NetworkRemoteEvent:FireServer(
							"UseActorAbility",
							{
								(function(bytes)
									local b = buffer.create(#bytes)
									for i = 1, #bytes do
										buffer.writeu8(b, i - 1, bytes[i])
									end
									return b
								end)({ 3, 8, 0, 0, 0, 67, 111, 105, 110, 70, 108, 105, 112 })
							}
						)
					end
				end
			end)
		end
	end
end)

RunService.RenderStepped:Connect(function()
	if not espKillerActive then return end

	local killers = safePath(workspace, "Players", "Killers") or KillersFolder
	if not killers then 
		clearEsp()
		return 
	end

	local currentActive = {}
	for _, child in ipairs(killers:GetChildren()) do
		if child:IsA("Model") and child:FindFirstChild("HumanoidRootPart") then
			currentActive[child] = true
			
			local highlight = child:FindFirstChild("ChanceEspHighlight")
			if not highlight then
				highlight = Instance.new("Highlight")
				highlight.Name = "ChanceEspHighlight"
				highlight.Adornee = child
				highlight.FillColor = Color3.fromRGB(255, 50, 50)
				highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
				highlight.FillTransparency = 0.5
				highlight.OutlineTransparency = 0
				highlight.Parent = child
				table.insert(activeEsps, highlight)
			end

			local billboard = child.HumanoidRootPart:FindFirstChild("ChanceEspBillboard")
			if not billboard then
				billboard = Instance.new("BillboardGui")
				billboard.Name = "ChanceEspBillboard"
				billboard.Size = UDim2.new(0, 100, 0, 30)
				billboard.StudsOffset = Vector3.new(0, 3, 0)
				billboard.AlwaysOnTop = true
				billboard.Adornee = child.HumanoidRootPart
				billboard.Parent = child.HumanoidRootPart

				local textLabel = Instance.new("TextLabel")
				textLabel.Size = UDim2.new(1, 0, 1, 0)
				textLabel.BackgroundTransparency = 1
				textLabel.Text = child.Name
				textLabel.TextColor3 = Color3.fromRGB(255, 50, 50)
				textLabel.TextStrokeTransparency = 0
				textLabel.TextSize = 12
				textLabel.Font = Enum.Font.GothamBold
				textLabel.Parent = billboard

				table.insert(activeEsps, billboard)
			end
		end
	end

	for i = #activeEsps, 1, -1 do
		local obj = activeEsps[i]
		if not obj or not obj.Parent or (obj.Adornee and not obj.Adornee.Parent) then
			pcall(function() obj:Destroy() end)
			table.remove(activeEsps, i)
		end
	end
end)

local function playCustomShootAnim()
	if not useCustomAnim or not Humanoid then return end
	local animId = tonumber(customAnimBox.Text)
	if not animId then return end
	
	local animator = safePath(Humanoid, "Animator")
	if not animator then return end

	for _, track in ipairs(animator:GetPlayingAnimationTracks()) do
		track:Stop()
	end
	local anim = Instance.new("Animation")
	anim.AnimationId = "rbxassetid://" .. animId
	local track = animator:LoadAnimation(anim)
	loadedCustomAnimTrack = track
	track:Play()
	if track.Looped then
		delay(1.7, function()
			if track.IsPlaying then track:Stop() end
		end)
	end
end

toggleButton.MouseButton1Click:Connect(function()
	active = not active
	toggleButton.Text = active and "Chance Aim: ON" or "Chance Aim: OFF"
end)

modeButton.MouseButton1Click:Connect(function()
	if predictionMode == "Velocity" then
		predictionMode = "Ping"
		modeButton.Text = "Prediction: Velocity (Ping)"
		predictionBox.Visible = false
	elseif predictionMode == "Ping" then
		predictionMode = "Infront HRP"
		modeButton.Text = "Prediction: Infront HRP"
		predictionBox.Visible = true
		predictionBox.PlaceholderText = "Studs Infront"
	elseif predictionMode == "Infront HRP" then
		predictionMode = "Infront HRP (Ping Adjust)"
		modeButton.Text = "Prediction: Infront (Ping)"
		predictionBox.Visible = false
	else
		predictionMode = "Velocity"
		modeButton.Text = "Prediction Mode: Velocity"
		predictionBox.Visible = true
		predictionBox.PlaceholderText = "Prediction (Velocity only)"
	end
end)

aimModeButton.MouseButton1Click:Connect(function()
	if aimMode == "Normal" then
		aimMode = "360"
		aimModeButton.Text = "Aim Behavior: 360"
		spinSpeedBox.Visible = true
	else
		aimMode = "Normal"
		aimModeButton.Text = "Aim Behavior: Normal"
		spinSpeedBox.Visible = false
	end
end)

spinSpeedBox.FocusLost:Connect(function()
	spinDuration = tonumber(spinSpeedBox.Text) or 0.5
end)

local function getValidTarget()
	local killers = safePath(workspace, "Players", "Killers") or KillersFolder
	if killers then
		for _, child in ipairs(killers:GetChildren()) do
			local targetHRP = child:FindFirstChild("HumanoidRootPart")
			local targetHum = child:FindFirstChild("Humanoid")
			if targetHRP then
				return targetHRP, targetHum
			end
		end
	end
	return nil, nil
end

local function setupCharacter(char)
	Humanoid = char:WaitForChild("Humanoid")
	HRP = char:WaitForChild("HumanoidRootPart")
end

if LocalPlayer.Character then
	setupCharacter(LocalPlayer.Character)
end
LocalPlayer.CharacterAdded:Connect(setupCharacter)

local function getPingSeconds()
	local pingStat = safePath(Stats, "Network", "ServerStatsItem", "Data Ping")
	if pingStat then
		return pingStat:GetValue() / 1000
	end
	return 0.1
end

local function getPredictedAimPosPing(targetHRP, killerHumanoid)
	local ping = getPingSeconds()
	local velocity = targetHRP.Velocity
	if velocity.Magnitude <= movementThreshold then
		return targetHRP.Position
	end
	return targetHRP.Position + (velocity * ping)
end

local function getPredictedAimPosInfrontHRPPing(targetHRP)
	local ping = getPingSeconds()
	local studs = ping * 60
	if targetHRP.Velocity.Magnitude <= movementThreshold then
		return targetHRP.Position
	end
	return targetHRP.Position + (targetHRP.CFrame.LookVector * studs)
end

local function isFlintlockVisible()
	if not LocalPlayer.Character then return false end
	local flint = LocalPlayer.Character:FindFirstChild("Flintlock", true)
	if not flint then return false end
	if not (flint:IsA("BasePart") or flint:IsA("MeshPart") or flint:IsA("UnionOperation")) then
		flint = flint:FindFirstChildWhichIsA("BasePart", true)
		if not flint then return false end
	end
	if flint.Transparency >= 1 then return false end
	return true
end

RunService.RenderStepped:Connect(function()
	if not active or not Humanoid or not HRP then return end

	local isVisible = isFlintlockVisible()
	if isVisible and not prevFlintVisibleAim and not aiming then
		lastTriggerTime = tick()
		aiming = true
	end
	prevFlintVisibleAim = isVisible

	if aiming then
		local elapsed = tick() - lastTriggerTime
		if aimMode == "360" then
			if elapsed <= spinDuration then
				local spinProgress = elapsed / spinDuration
				local spinAngle = math.rad(360 * spinProgress)
				HRP.CFrame = CFrame.new(HRP.Position) * CFrame.Angles(0, spinAngle, 0)
			elseif elapsed <= spinDuration + 0.7 then
				if not originalWS then
					originalWS = Humanoid.WalkSpeed
					originalJP = Humanoid.JumpPower
					originalAutoRotate = Humanoid.AutoRotate
				end
				Humanoid.AutoRotate = false
				HRP.AssemblyAngularVelocity = Vector3.zero
				local targetHRP, killerHumanoid = getValidTarget()
				if targetHRP then
					local aimPos
					if predictionMode == "Ping" then
						aimPos = getPredictedAimPosPing(targetHRP, killerHumanoid)
					elseif predictionMode == "Infront HRP" then
						local studs = tonumber(predictionBox.Text) or 0
						if targetHRP.Velocity.Magnitude > movementThreshold then
							aimPos = targetHRP.Position + (targetHRP.CFrame.LookVector * studs)
						else
							aimPos = targetHRP.Position
						end
					elseif predictionMode == "Infront HRP (Ping Adjust)" then
						aimPos = getPredictedAimPosInfrontHRPPing(targetHRP)
					else
						local prediction = tonumber(predictionBox.Text) or 0
						if targetHRP.Velocity.Magnitude <= movementThreshold then
							aimPos = targetHRP.Position
						else
							aimPos = targetHRP.Position + (targetHRP.Velocity * (prediction / 60))
						end
					end
					if aimPos then
						local direction = (aimPos - HRP.Position).Unit
						local yRot = math.atan2(-direction.X, -direction.Z)
						HRP.CFrame = CFrame.new(HRP.Position) * CFrame.Angles(0, yRot, 0)
					end
				end
			else
				aiming = false
				if originalWS and originalJP and originalAutoRotate ~= nil then
					Humanoid.WalkSpeed = originalWS
					Humanoid.JumpPower = originalJP
					Humanoid.AutoRotate = originalAutoRotate
					originalWS, originalJP, originalAutoRotate = nil, nil, nil
				end
			end
		else
			if elapsed <= aimDuration then
				if not originalWS then
					originalWS = Humanoid.WalkSpeed
					originalJP = Humanoid.JumpPower
					originalAutoRotate = Humanoid.AutoRotate
				end
				Humanoid.AutoRotate = false
				HRP.AssemblyAngularVelocity = Vector3.zero
				local targetHRP, killerHumanoid = getValidTarget()
				if targetHRP then
					local aimPos
					if predictionMode == "Ping" then
						aimPos = getPredictedAimPosPing(targetHRP, killerHumanoid)
					elseif predictionMode == "Infront HRP" then
						local studs = tonumber(predictionBox.Text) or 0
						if targetHRP.Velocity.Magnitude > movementThreshold then
							aimPos = targetHRP.Position + (targetHRP.CFrame.LookVector * studs)
						else
							aimPos = targetHRP.Position
						end
					elseif predictionMode == "Infront HRP (Ping Adjust)" then
						aimPos = getPredictedAimPosInfrontHRPPing(targetHRP)
					else
						local prediction = tonumber(predictionBox.Text) or 0
						if targetHRP.Velocity.Magnitude <= movementThreshold then
							aimPos = targetHRP.Position
						else
							aimPos = targetHRP.Position + (targetHRP.Velocity * (prediction / 60))
						end
					end
					if aimPos then
						local direction = (aimPos - HRP.Position).Unit
						local yRot = math.atan2(-direction.X, -direction.Z)
						HRP.CFrame = CFrame.new(HRP.Position) * CFrame.Angles(0, yRot, 0)
					end
				end
			else
				aiming = false
				if originalWS and originalJP and originalAutoRotate ~= nil then
					Humanoid.WalkSpeed = originalWS
					Humanoid.JumpPower = originalJP
					Humanoid.AutoRotate = originalAutoRotate
					originalWS, originalJP, originalAutoRotate = nil, nil, nil
				end
			end
		end
	end
end)

RunService.RenderStepped:Connect(function()
	local isVisible = isFlintlockVisible()
	if isVisible and not prevFlintVisibleShoot and not shooting then
		lastTriggerTime = tick()
		shooting = true
	end
	prevFlintVisibleShoot = isVisible

	if shooting then
		if useCustomAnim then
			playCustomShootAnim()
		end
		shooting = false
	end
end)
