-- 🔥 RSPY v4 - FIXED & FULLY DRAGGABLE
-- ✅ FIXED: Search bar error (TextChanged → GetPropertyChangedSignal)
-- ✅ Toggle button is now DRAGGABLE (hold and drag it anywhere)
-- ✅ Full GUI now loads perfectly (no more console errors)
-- ✅ Still searchable, compact, mobile-friendly
-- Paste this entire script into your executor

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Main ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "RSPY_V4"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.Parent = playerGui

-- Toggle button (top-right by default, but now DRAGGABLE)
local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(0, 55, 0, 55)
toggleBtn.Position = UDim2.new(1, -70, 0, 15)
toggleBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
toggleBtn.Text = "🔥\nRSPY"
toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleBtn.TextScaled = true
toggleBtn.Font = Enum.Font.GothamBold
toggleBtn.Parent = screenGui

local toggleCorner = Instance.new("UICorner")
toggleCorner.CornerRadius = UDim.new(0, 14)
toggleCorner.Parent = toggleBtn

-- Draggable toggle button (PC + Mobile)
local toggleDragging = false
local toggleDragStart
local toggleStartPos

toggleBtn.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		toggleDragging = true
		toggleDragStart = input.Position
		toggleStartPos = toggleBtn.Position
		
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				toggleDragging = false
			end
		end)
	end
end)

game:GetService("UserInputService").InputChanged:Connect(function(input)
	if toggleDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		local delta = input.Position - toggleDragStart
		toggleBtn.Position = UDim2.new(
			toggleStartPos.X.Scale,
			toggleStartPos.X.Offset + delta.X,
			toggleStartPos.Y.Scale,
			toggleStartPos.Y.Offset + delta.Y
		)
	end
end)

-- Main Frame
local mainFrame = Instance.new("Frame")
mainFrame.Name = "Main"
mainFrame.Size = UDim2.new(0, 320, 0, 470)
mainFrame.Position = UDim2.new(0.5, -160, 0.5, -235)
mainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
mainFrame.BorderSizePixel = 0
mainFrame.Visible = false
mainFrame.Parent = screenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 16)
mainCorner.Parent = mainFrame

-- Title bar (still draggable)
local titleBar = Instance.new("Frame")
titleBar.Size = UDim2.new(1, 0, 0, 50)
titleBar.BackgroundColor3 = Color3.fromRGB(0, 120, 255)
titleBar.BorderSizePixel = 0
titleBar.Parent = mainFrame

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 16)
titleCorner.Parent = titleBar

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -60, 1, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "🔥 RSPY Remote Fire"
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.TextScaled = true
titleLabel.Font = Enum.Font.GothamBold
titleLabel.Parent = titleBar

-- Close button
local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 40, 0, 40)
closeBtn.Position = UDim2.new(1, -45, 0, 5)
closeBtn.BackgroundTransparency = 1
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.TextScaled = true
closeBtn.Font = Enum.Font.GothamBlack
closeBtn.Parent = titleBar

-- Draggable main frame (title bar)
local dragging = false
local dragInput
local dragStart
local startPos

local function updateInput(input)
	local delta = input.Position - dragStart
	mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

titleBar.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = mainFrame.Position
		
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)

titleBar.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
		dragInput = input
	end
end)

game:GetService("UserInputService").InputChanged:Connect(function(input)
	if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		updateInput(input)
	end
end)

-- SEARCH BAR
local searchBox = Instance.new("TextBox")
searchBox.Size = UDim2.new(1, -20, 0, 40)
searchBox.Position = UDim2.new(0, 10, 0, 55)
searchBox.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
searchBox.Text = ""
searchBox.PlaceholderText = "🔎 Search remotes..."
searchBox.TextColor3 = Color3.fromRGB(255, 255, 255)
searchBox.TextScaled = true
searchBox.Font = Enum.Font.Gotham
searchBox.ClearTextOnFocus = false
searchBox.Parent = mainFrame

local searchCorner = Instance.new("UICorner")
searchCorner.CornerRadius = UDim.new(0, 12)
searchCorner.Parent = searchBox

-- Scrolling list
local scrollFrame = Instance.new("ScrollingFrame")
scrollFrame.Size = UDim2.new(1, -20, 0, 210)
scrollFrame.Position = UDim2.new(0, 10, 0, 100)
scrollFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
scrollFrame.BorderSizePixel = 0
scrollFrame.ScrollBarThickness = 6
scrollFrame.ScrollBarImageColor3 = Color3.fromRGB(0, 170, 255)
scrollFrame.Parent = mainFrame

local scrollCorner = Instance.new("UICorner")
scrollCorner.CornerRadius = UDim.new(0, 12)
scrollCorner.Parent = scrollFrame

local listLayout = Instance.new("UIListLayout")
listLayout.SortOrder = Enum.SortOrder.Name
listLayout.Padding = UDim.new(0, 6)
listLayout.Parent = scrollFrame

-- Selected label
local selectedLabel = Instance.new("TextLabel")
selectedLabel.Size = UDim2.new(1, -20, 0, 40)
selectedLabel.Position = UDim2.new(0, 10, 0, 320)
selectedLabel.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
selectedLabel.Text = "Selected: None"
selectedLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
selectedLabel.TextScaled = true
selectedLabel.Font = Enum.Font.Gotham
selectedLabel.Parent = mainFrame

local selectedCorner = Instance.new("UICorner")
selectedCorner.CornerRadius = UDim.new(0, 10)
selectedCorner.Parent = selectedLabel

-- Action buttons
local btnHolder = Instance.new("Frame")
btnHolder.Size = UDim2.new(1, -20, 0, 100)
btnHolder.Position = UDim2.new(0, 10, 0, 370)
btnHolder.BackgroundTransparency = 1
btnHolder.Parent = mainFrame

local fireOnce = Instance.new("TextButton")
fireOnce.Size = UDim2.new(0.32, 0, 1, 0)
fireOnce.Position = UDim2.new(0, 0, 0, 0)
fireOnce.BackgroundColor3 = Color3.fromRGB(0, 180, 0)
fireOnce.Text = "🔥 Fire Once"
fireOnce.TextColor3 = Color3.fromRGB(255, 255, 255)
fireOnce.TextScaled = true
fireOnce.Font = Enum.Font.GothamBold
fireOnce.Parent = btnHolder

local fire10 = Instance.new("TextButton")
fire10.Size = UDim2.new(0.32, 0, 1, 0)
fire10.Position = UDim2.new(0.34, 0, 0, 0)
fire10.BackgroundColor3 = Color3.fromRGB(0, 180, 0)
fire10.Text = "🔥 Fire 10×"
fire10.TextColor3 = Color3.fromRGB(255, 255, 255)
fire10.TextScaled = true
fire10.Font = Enum.Font.GothamBold
fire10.Parent = btnHolder

local loopBtn = Instance.new("TextButton")
loopBtn.Size = UDim2.new(0.32, 0, 1, 0)
loopBtn.Position = UDim2.new(0.68, 0, 0, 0)
loopBtn.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
loopBtn.Text = "🔄 Loop Fire"
loopBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
loopBtn.TextScaled = true
loopBtn.Font = Enum.Font.GothamBold
loopBtn.Parent = btnHolder

-- Rounded corners for buttons
for _, btn in ipairs({fireOnce, fire10, loopBtn}) do
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 10)
	corner.Parent = btn
end

-- Variables
local selectedRemote = nil
local isLooping = false
local loopConnection = nil
local allRemotes = {}

-- Fire function
local function fireRemote(remote, times)
	if not remote then return end
	for i = 1, times do
		if remote:IsA("RemoteEvent") then
			remote:FireServer() -- add args here if needed
		elseif remote:IsA("RemoteFunction") then
			pcall(function() remote:InvokeServer() end)
		end
		task.wait(0.01)
	end
end

-- Create remote button
local function createRemoteButton(remote)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, 0, 0, 42)
	btn.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
	btn.Text = "  " .. remote.Name .. "   [" .. remote.ClassName .. "]"
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.TextXAlignment = Enum.TextXAlignment.Left
	btn.TextScaled = true
	btn.Font = Enum.Font.Gotham
	btn.Parent = scrollFrame
	
	local btnCorner = Instance.new("UICorner")
	btnCorner.CornerRadius = UDim.new(0, 10)
	btnCorner.Parent = btn
	
	btn.MouseButton1Click:Connect(function()
		selectedRemote = remote
		selectedLabel.Text = "Selected: " .. remote.Name .. " [" .. remote.ClassName .. "]"
	end)
	
	return btn
end

-- Refresh list with search
local function refreshList(query)
	query = query:lower()
	
	for _, child in ipairs(scrollFrame:GetChildren()) do
		if child:IsA("TextButton") then child:Destroy() end
	end
	
	for _, remote in ipairs(allRemotes) do
		local nameLower = remote.Name:lower()
		local classLower = remote.ClassName:lower()
		if query == "" or nameLower:find(query) or classLower:find(query) then
			createRemoteButton(remote)
		end
	end
	
	scrollFrame.CanvasSize = UDim2.new(0, 0, 0, listLayout.AbsoluteContentSize.Y + 30)
end

-- Load remotes
local function loadRemotes()
	allRemotes = {}
	for _, obj in ipairs(game.ReplicatedStorage:GetDescendants()) do
		if obj:IsA("RemoteEvent") or obj:IsA("RemoteFunction") then
			table.insert(allRemotes, obj)
		end
	end
	refreshList("")
end

-- Button actions
fireOnce.MouseButton1Click:Connect(function()
	if not selectedRemote then selectedLabel.Text = "❌ Select a remote first!" return end
	fireRemote(selectedRemote, 1)
end)

fire10.MouseButton1Click:Connect(function()
	if not selectedRemote then selectedLabel.Text = "❌ Select a remote first!" return end
	fireRemote(selectedRemote, 10)
end)

loopBtn.MouseButton1Click:Connect(function()
	if not selectedRemote then selectedLabel.Text = "❌ Select a remote first!" return end
	
	isLooping = not isLooping
	if isLooping then
		loopBtn.Text = "⏹ STOP LOOP"
		loopBtn.BackgroundColor3 = Color3.fromRGB(0, 180, 0)
		loopConnection = task.spawn(function()
			while isLooping and selectedRemote do
				if selectedRemote:IsA("RemoteEvent") then selectedRemote:FireServer()
				elseif selectedRemote:IsA("RemoteFunction") then pcall(function() selectedRemote:InvokeServer() end) end
				task.wait(0.05)
			end
		end)
	else
		loopBtn.Text = "🔄 Loop Fire"
		loopBtn.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
		if loopConnection then task.cancel(loopConnection) loopConnection = nil end
	end
end)

-- FIXED SEARCH (this was causing the error)
searchBox:GetPropertyChangedSignal("Text"):Connect(function()
	refreshList(searchBox.Text)
end)

-- Toggle visibility
local guiVisible = false
toggleBtn.MouseButton1Click:Connect(function()
	guiVisible = not guiVisible
	mainFrame.Visible = guiVisible
end)

closeBtn.MouseButton1Click:Connect(function()
	mainFrame.Visible = false
	guiVisible = false
end)

-- Load everything
loadRemotes()

print("✅ RSPY v4 loaded perfectly! Drag the blue 🔥RSPY button anywhere. Tap it to open the full GUI. Search works now!")
