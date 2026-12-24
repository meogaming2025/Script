local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local TweenService = game:GetService("TweenService")
local ContextActionService = game:GetService("ContextActionService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local currentCamera = Workspace.CurrentCamera or Workspace:WaitForChild("CurrentCamera")

local gui = playerGui:FindFirstChild("QuickMenu") or Instance.new("ScreenGui")
gui.Name = "QuickMenu"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local openBtn = gui:FindFirstChild("OpenBtn") or Instance.new("TextButton")
openBtn.Name = "OpenBtn"
openBtn.Size = UDim2.fromOffset(86, 32)
openBtn.Position = UDim2.fromOffset(16, 120)
openBtn.BackgroundColor3 = Color3.fromRGB(34, 197, 94)
openBtn.TextColor3 = Color3.fromRGB(15, 23, 18)
openBtn.Font = Enum.Font.GothamBold
openBtn.TextSize = 13
openBtn.Text = ":)"
openBtn.Visible = false
openBtn.Parent = gui
if not openBtn:FindFirstChildOfClass("UICorner") then
	Instance.new("UICorner", openBtn).CornerRadius = UDim.new(0, 8)
end
local openStroke = openBtn:FindFirstChildOfClass("UIStroke") or Instance.new("UIStroke")
openStroke.Color = Color3.fromRGB(0, 0, 0)
openStroke.Thickness = 2
openStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
openStroke.Parent = openBtn

local frame = gui:FindFirstChild("MainFrame") or Instance.new("Frame")
frame.Name = "MainFrame"
frame.Size = UDim2.fromOffset(224, 276)
frame.Position = UDim2.fromOffset(16, 160)
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
frame.BorderSizePixel = 0
frame.Visible = true
frame.Parent = gui
if not frame:FindFirstChildOfClass("UICorner") then
	Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)
end

local closeBtn = frame:FindFirstChild("CloseBtn") or Instance.new("TextButton")
closeBtn.Name = "CloseBtn"
closeBtn.Size = UDim2.fromOffset(28, 28)
closeBtn.Position = UDim2.new(1, -34, 0, 6)
closeBtn.BackgroundColor3 = Color3.fromRGB(220, 38, 38)
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 14
closeBtn.Text = "X"
closeBtn.Parent = frame
if not closeBtn:FindFirstChildOfClass("UICorner") then
	Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 7)
end

local usernameLabel = frame:FindFirstChild("UsernameLabel") or Instance.new("TextLabel")
usernameLabel.Name = "UsernameLabel"
usernameLabel.Size = UDim2.new(1, -50, 0, 22)
usernameLabel.Position = UDim2.fromOffset(10, 9)
usernameLabel.BackgroundTransparency = 1
usernameLabel.TextColor3 = Color3.fromRGB(225, 225, 232)
usernameLabel.Font = Enum.Font.GothamMedium
usernameLabel.TextSize = 12
usernameLabel.TextXAlignment = Enum.TextXAlignment.Left
usernameLabel.Text = "username"
usernameLabel.Parent = frame

local usernameBox = frame:FindFirstChild("UsernameBox") or Instance.new("TextBox")
usernameBox.Name = "UsernameBox"
usernameBox.Size = UDim2.new(1, -20, 0, 30)
usernameBox.Position = UDim2.fromOffset(10, 40)
usernameBox.BackgroundColor3 = Color3.fromRGB(32, 32, 40)
usernameBox.BorderSizePixel = 0
usernameBox.TextColor3 = Color3.fromRGB(245, 245, 250)
usernameBox.PlaceholderColor3 = Color3.fromRGB(140, 140, 155)
usernameBox.PlaceholderText = "Write username here"
usernameBox.Text = ""
usernameBox.ClearTextOnFocus = false
usernameBox.Font = Enum.Font.Gotham
usernameBox.TextSize = 12
usernameBox.Parent = frame
if not usernameBox:FindFirstChildOfClass("UICorner") then
	Instance.new("UICorner", usernameBox).CornerRadius = UDim.new(0, 7)
end

local targetParts = { "HumanoidRootPart", "Head" }
local targetIndex = 1
local partToggle = frame:FindFirstChild("PartToggle") or Instance.new("TextButton")
partToggle.Name = "PartToggle"
partToggle.Size = UDim2.new(1, -20, 0, 30)
partToggle.Position = UDim2.fromOffset(10, 78)
partToggle.BackgroundColor3 = Color3.fromRGB(38, 38, 48)
partToggle.TextColor3 = Color3.fromRGB(245, 245, 250)
partToggle.Font = Enum.Font.GothamBold
partToggle.TextSize = 12
partToggle.Text = "Target: HumanoidRootPart"
partToggle.Parent = frame
if not partToggle:FindFirstChildOfClass("UICorner") then
	Instance.new("UICorner", partToggle).CornerRadius = UDim.new(0, 7)
end

partToggle.MouseButton1Click:Connect(function()
	targetIndex = targetIndex == 1 and 2 or 1
	partToggle.Text = "Target: " .. targetParts[targetIndex]
end)

local startEnabled = false
local startToggle = frame:FindFirstChild("StartToggle") or Instance.new("TextButton")
startToggle.Name = "StartToggle"
startToggle.Size = UDim2.new(1, -20, 0, 34)
startToggle.Position = UDim2.fromOffset(10, 116)
startToggle.BackgroundColor3 = Color3.fromRGB(45, 45, 56)
startToggle.TextColor3 = Color3.fromRGB(245, 245, 250)
startToggle.Font = Enum.Font.GothamBold
startToggle.TextSize = 13
startToggle.Text = "start: off"
startToggle.Parent = frame
if not startToggle:FindFirstChildOfClass("UICorner") then
	Instance.new("UICorner", startToggle).CornerRadius = UDim.new(0, 8)
end

local floatingStartBtn = gui:FindFirstChild("FloatingStartBtn") or Instance.new("TextButton")
floatingStartBtn.Name = "FloatingStartBtn"
floatingStartBtn.Size = UDim2.fromOffset(118, 36)
floatingStartBtn.Position = UDim2.fromOffset(250, 160)
floatingStartBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 56)
floatingStartBtn.TextColor3 = Color3.fromRGB(245, 245, 250)
floatingStartBtn.Font = Enum.Font.GothamBold
floatingStartBtn.TextSize = 13
floatingStartBtn.Text = "start: off"
floatingStartBtn.Visible = false
floatingStartBtn.Parent = gui
if not floatingStartBtn:FindFirstChildOfClass("UICorner") then
	Instance.new("UICorner", floatingStartBtn).CornerRadius = UDim.new(0, 8)
end

local function syncStartVisuals()
	local text = startEnabled and "start: on" or "start: off"
	local color = startEnabled and Color3.fromRGB(22, 163, 74) or Color3.fromRGB(45, 45, 56)
	startToggle.Text = text
	startToggle.BackgroundColor3 = color
	floatingStartBtn.Text = text
	floatingStartBtn.BackgroundColor3 = color
end

local function toggleStartState()
	startEnabled = not startEnabled
	syncStartVisuals()
end

startToggle.MouseButton1Click:Connect(toggleStartState)

local floatingVisible = false
local hideUnhideToggle = frame:FindFirstChild("HideUnhideStartToggle") or Instance.new("TextButton")
hideUnhideToggle.Name = "HideUnhideStartToggle"
hideUnhideToggle.Size = UDim2.new(1, -20, 0, 34)
hideUnhideToggle.Position = UDim2.fromOffset(10, 158)
hideUnhideToggle.BackgroundColor3 = Color3.fromRGB(38, 38, 48)
hideUnhideToggle.TextColor3 = Color3.fromRGB(245, 245, 250)
hideUnhideToggle.Font = Enum.Font.GothamBold
hideUnhideToggle.TextSize = 12
hideUnhideToggle.Text = "hide/unhide button \"start\""
hideUnhideToggle.Parent = frame
if not hideUnhideToggle:FindFirstChildOfClass("UICorner") then
	Instance.new("UICorner", hideUnhideToggle).CornerRadius = UDim.new(0, 8)
end

local startLocked = false
local lockStartToggle = frame:FindFirstChild("LockStartToggle") or Instance.new("TextButton")
lockStartToggle.Name = "LockStartToggle"
lockStartToggle.Size = UDim2.new(1, -20, 0, 34)
lockStartToggle.Position = UDim2.fromOffset(10, 200)
lockStartToggle.BackgroundColor3 = Color3.fromRGB(38, 38, 48)
lockStartToggle.TextColor3 = Color3.fromRGB(245, 245, 250)
lockStartToggle.Font = Enum.Font.GothamBold
lockStartToggle.TextSize = 12
lockStartToggle.Text = "Lock the start button"
lockStartToggle.Parent = frame
if not lockStartToggle:FindFirstChildOfClass("UICorner") then
	Instance.new("UICorner", lockStartToggle).CornerRadius = UDim.new(0, 8)
end

local lockedFloatingPos = floatingStartBtn.Position
local floatingDragConnBegan, floatingDragConnChanged, floatingInputConnChanged, floatingInputConnEnded
local floatingMoved = false

local function disconnectFloatingDrag()
	if floatingDragConnBegan then floatingDragConnBegan:Disconnect() floatingDragConnBegan = nil end
	if floatingDragConnChanged then floatingDragConnChanged:Disconnect() floatingDragConnChanged = nil end
	if floatingInputConnChanged then floatingInputConnChanged:Disconnect() floatingInputConnChanged = nil end
	if floatingInputConnEnded then floatingInputConnEnded:Disconnect() floatingInputConnEnded = nil end
end

local function bindFloatingStartDrag()
	disconnectFloatingDrag()
	if startLocked then return end

	local dragging = false
	local dragInput = nil
	local dragStart = Vector2.zero
	local startPos = floatingStartBtn.Position

	floatingDragConnBegan = floatingStartBtn.InputBegan:Connect(function(input)
		if startLocked then return end
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			floatingMoved = false
			dragStart = input.Position
			startPos = floatingStartBtn.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
					lockedFloatingPos = floatingStartBtn.Position
				end
			end)
		end
	end)

	floatingDragConnChanged = floatingStartBtn.InputChanged:Connect(function(input)
		if startLocked then return end
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			dragInput = input
		end
	end)

	floatingInputConnChanged = UserInputService.InputChanged:Connect(function(input)
		if startLocked then return end
		if input == dragInput and dragging then
			local delta = input.Position - dragStart
			if delta.Magnitude > 4 then
				floatingMoved = true
			end
			floatingStartBtn.Position = UDim2.fromOffset(startPos.X.Offset + delta.X, startPos.Y.Offset + delta.Y)
			lockedFloatingPos = floatingStartBtn.Position
		end
	end)

	floatingInputConnEnded = UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end)
end

floatingStartBtn.MouseButton1Click:Connect(function()
	if floatingMoved then
		floatingMoved = false
		return
	end
	toggleStartState()
end)

hideUnhideToggle.MouseButton1Click:Connect(function()
	floatingVisible = not floatingVisible
	floatingStartBtn.Visible = floatingVisible
	hideUnhideToggle.BackgroundColor3 = floatingVisible and Color3.fromRGB(37, 99, 235) or Color3.fromRGB(38, 38, 48)
end)

local function applyFloatingLockState()
	if startLocked then
		lockedFloatingPos = floatingStartBtn.Position
		disconnectFloatingDrag()
		floatingStartBtn.Active = true
		floatingStartBtn.Draggable = false
		lockStartToggle.BackgroundColor3 = Color3.fromRGB(185, 28, 28)
		lockStartToggle.Text = "Lock the start button (ON)"
	else
		floatingStartBtn.Active = true
		floatingStartBtn.Draggable = false
		bindFloatingStartDrag()
		lockStartToggle.BackgroundColor3 = Color3.fromRGB(38, 38, 48)
		lockStartToggle.Text = "Lock the start button"
	end
end

lockStartToggle.MouseButton1Click:Connect(function()
	startLocked = not startLocked
	applyFloatingLockState()
end)

bindFloatingStartDrag()

closeBtn.MouseButton1Click:Connect(function()
	frame.Visible = false
	openBtn.Position = UDim2.fromOffset(frame.Position.X.Offset, frame.Position.Y.Offset - 40)
	openBtn.Visible = true
end)

openBtn.MouseButton1Click:Connect(function()
	frame.Position = UDim2.fromOffset(openBtn.Position.X.Offset, openBtn.Position.Y.Offset + 40)
	frame.Visible = true
	openBtn.Visible = false
end)

local dragging, dragInput, dragStart, frameStartPos, openStartPos
local function bindDrag(target)
	target.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			frameStartPos = frame.Position
			openStartPos = openBtn.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)
	target.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			dragInput = input
		end
	end)
end

bindDrag(frame)
bindDrag(openBtn)

UserInputService.InputChanged:Connect(function(input)
	if input == dragInput and dragging then
		local delta = input.Position - dragStart
		frame.Position = UDim2.fromOffset(frameStartPos.X.Offset + delta.X, frameStartPos.Y.Offset + delta.Y)
		openBtn.Position = UDim2.fromOffset(openStartPos.X.Offset + delta.X, openStartPos.Y.Offset + delta.Y)
	end
end)

local function findTargetPlayer(query)
	local clean = string.lower(string.match(query or "", "^%s*(.-)%s*$") or "")
	if clean == "" then return nil end
	local list = Players:GetPlayers()
	for _, p in ipairs(list) do
		if string.lower(p.Name) == clean then
			return p
		end
	end
	for _, p in ipairs(list) do
		if string.sub(string.lower(p.Name), 1, #clean) == clean then
			return p
		end
	end
	for _, p in ipairs(list) do
		if string.find(string.lower(p.Name), clean, 1, true) then
			return p
		end
	end
	return nil
end

local camState = {
	cameraType = nil,
	subject = nil,
	fov = 70,
	lockProperties = false
}

local camConns = {}
local function clearCamConns()
	for _, c in ipairs(camConns) do
		c:Disconnect()
	end
	table.clear(camConns)
end

local function attachCurrentCamera(cam)
	if not cam then return end
	currentCamera = cam
	clearCamConns()
	table.insert(camConns, cam:GetPropertyChangedSignal("CameraType"):Connect(function()
		if camState.lockProperties and camState.cameraType and cam.CameraType ~= camState.cameraType then
			cam.CameraType = camState.cameraType
		end
	end))
	table.insert(camConns, cam:GetPropertyChangedSignal("CameraSubject"):Connect(function()
		if camState.lockProperties and camState.subject and cam.CameraSubject ~= camState.subject then
			cam.CameraSubject = camState.subject
		end
	end))
	table.insert(camConns, cam:GetPropertyChangedSignal("FieldOfView"):Connect(function()
		if camState.lockProperties and camState.fov and math.abs(cam.FieldOfView - camState.fov) > 0.01 then
			cam.FieldOfView = camState.fov
		end
	end))
end

local function setCameraMode(camType, subject, lock)
	local cam = Workspace.CurrentCamera
	if not cam then return end
	attachCurrentCamera(cam)
	camState.cameraType = camType
	camState.subject = subject
	camState.lockProperties = lock == true
	if camType then cam.CameraType = camType end
	if subject then cam.CameraSubject = subject end
end

local function tweenCameraFov(targetFov, duration, lockAfter)
	local cam = Workspace.CurrentCamera
	if not cam then return end
	attachCurrentCamera(cam)
	camState.fov = targetFov
	local tw = TweenService:Create(cam, TweenInfo.new(duration or 0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		FieldOfView = targetFov
	})
	tw.Completed:Connect(function()
		if lockAfter then
			camState.lockProperties = true
		end
	end)
	tw:Play()
end

local function setCameraCFrame(cf)
	local cam = Workspace.CurrentCamera
	if not cam then return end
	attachCurrentCamera(cam)
	cam.CameraType = Enum.CameraType.Scriptable
	camState.cameraType = Enum.CameraType.Scriptable
	cam.CFrame = cf
end

local function lockCameraAction(actionName, bind, ...)
	if bind then
		ContextActionService:BindAction(actionName, function()
			return Enum.ContextActionResult.Sink
		end, false, ...)
	else
		ContextActionService:UnbindAction(actionName)
	end
end

Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
	local newCam = Workspace.CurrentCamera
	if newCam then
		attachCurrentCamera(newCam)
		if camState.cameraType then newCam.CameraType = camState.cameraType end
		if camState.subject then newCam.CameraSubject = camState.subject end
		if camState.lockProperties and camState.fov then newCam.FieldOfView = camState.fov end
	end
end)

attachCurrentCamera(currentCamera)

player.CharacterAdded:Connect(function(char)
	gui.Parent = playerGui
	local hum = char:WaitForChild("Humanoid", 5)
	if hum and Workspace.CurrentCamera then
		camState.subject = hum
		if camState.cameraType ~= Enum.CameraType.Scriptable then
			Workspace.CurrentCamera.CameraSubject = hum
		end
	end
end)

RunService.RenderStepped:Connect(function()
	local cam = Workspace.CurrentCamera
	if cam and cam ~= currentCamera then
		attachCurrentCamera(cam)
	end
	if startLocked and floatingStartBtn.Position ~= lockedFloatingPos then
		floatingStartBtn.Position = lockedFloatingPos
	end
	if not startEnabled or not cam then return end
	local targetPlayer = findTargetPlayer(usernameBox.Text)
	local char = targetPlayer and targetPlayer.Character
	local part = char and char:FindFirstChild(targetParts[targetIndex])
	if part and part:IsA("BasePart") then
		cam.CFrame = CFrame.lookAt(cam.CFrame.Position, part.Position)
	end
end)
