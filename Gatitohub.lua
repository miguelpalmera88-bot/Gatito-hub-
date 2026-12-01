-- ============================================================
--  GATITO HUB - CANDY + ENVY EDITION
-- ============================================================
local GATITO_BRAND = "Gatito Hub"
local GATITO_SUB = "Candy + Envy Edition"

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")
local Camera = workspace.CurrentCamera

local LP = Players.LocalPlayer
local env = (getgenv and getgenv()) or _G

if env.__GatitoCandyEnvyCleanup then
	pcall(env.__GatitoCandyEnvyCleanup)
end

local Conns = {}
local function track(conn)
	if conn then
		table.insert(Conns, conn)
	end
	return conn
end

local IsMobile = UIS.TouchEnabled and not UIS.MouseEnabled
local GUI_W = IsMobile and 268 or 296
local GUI_H = IsMobile and 315 or 355
local HDR_H = IsMobile and 46 or 52
local PAD = IsMobile and 8 or 10
local ROW_H = IsMobile and 30 or 33
local SECTION_H = IsMobile and 15 or 17
local PAGE_TOP = HDR_H + (IsMobile and 7 or 9)
local PAGE_BOTTOM = PAGE_TOP + (IsMobile and 8 or 10)
local PROGRESS_H = 40

local GATITO_COLORS = {
	BG = Color3.fromRGB(0, 0, 0),
	PANEL = Color3.fromRGB(5, 5, 7),
	CARD = Color3.fromRGB(9, 9, 12),
	INPUT = Color3.fromRGB(255, 255, 255),
	ACCENT = Color3.fromRGB(255, 45, 145),
	ICE = Color3.fromRGB(95, 225, 255),
	SECONDARY = Color3.fromRGB(255, 210, 80),
	TEXT = Color3.fromRGB(255, 255, 255),
	MUTED = Color3.fromRGB(165, 175, 190),
	STROKE = Color3.fromRGB(32, 34, 44),
	OFF = Color3.fromRGB(24, 24, 30),
}

local NS = 28
local CS = 54
local LAGGER_SPEED = 24
local LAGGER_CARRY_SPEED = 46

local speedMode = false
local laggerToggled = false
local laggerPhase = 0
local uiLocked = false
local _anyKeyListening = false
local modeValLbl

local autoSwingEnabled = true
local batCounterEnabled = false
local medusaCounterEnabled = false
local autoBatEnabled = false
local aimbotKeyBtn
local setAutoBatVisual

local autoLeftEnabled = false
local autoRightEnabled = false
local autoLeftToggle
local autoRightToggle

local autoTPEnabled = false
local autoTPHeight = 18
local infJumpEnabled = false
local unwalkEnabled = false
local antiRagdollEnabled = false
local setAutoTPVisual
local setInfJumpVisual
local setUnwalkVisual
local setAntiRagVisual

local CONFIG_AUTO_STEAL = {
	AUTO_STEAL_ENABLED = false,
	STEAL_RANGE = 16,
	PRIME_RANGE = 45,
	HOLD_MIN = 0.08,
	HOLD_MAX = 1.35,
	ENTRY_DELAY = 0.03,
	COOLDOWN = 0.2,
}

local plots = workspace:FindFirstChild("Plots")
local AnimalsData = {}
local syncRemotes = nil
local plotAnimalSync = { caches = {}, connections = {} }
local allAnimalsCache = {}
local PromptMemoryCache = {}
local InternalStealCache = {}
local stealConnection = nil

local StealState = {
	active = false,
	startTime = 0,
	phase = "idle",
	label = "",
	lastResult = "",
	lastResultTime = 0,
}

local progressFill, progressPct, progressRadLbl
local progressLastFill = 0

local function getChar()
	return LP.Character
end

local function getHRP()
	local c = getChar()
	return c and c:FindFirstChild("HumanoidRootPart")
end

local function getHum()
	local c = getChar()
	return c and c:FindFirstChildOfClass("Humanoid")
end

local function refreshModeLabel()
	if not modeValLbl then return end
	if laggerToggled and laggerPhase == 1 then
		modeValLbl.Text = "Lagger Speed"
		modeValLbl.TextColor3 = GATITO_COLORS.SECONDARY
	elseif laggerToggled and laggerPhase == 2 then
		modeValLbl.Text = "Lagger Carry"
		modeValLbl.TextColor3 = GATITO_COLORS.ICE
	elseif speedMode then
		modeValLbl.Text = "Carry"
		modeValLbl.TextColor3 = GATITO_COLORS.ICE
	else
		modeValLbl.Text = "Normal"
		modeValLbl.TextColor3 = GATITO_COLORS.ACCENT
	end
end

local unwalkConn = nil
local function startUnwalk()
	if unwalkConn then return end
	unwalkConn = RunService.Stepped:Connect(function()
		local c = getChar()
		local hum = c and c:FindFirstChildOfClass("Humanoid")
		if hum then
			for _, trackAnim in ipairs(hum:GetPlayingAnimationTracks()) do
				trackAnim:Stop(0)
			end
		end
	end)
	track(unwalkConn)
end

local function stopUnwalk()
	if unwalkConn then
		unwalkConn:Disconnect()
		unwalkConn = nil
	end
end

local function setupMedusa(char)
	if not char or not medusaCounterEnabled then return end
	for _, part in ipairs(char:GetDescendants()) do
		if part:IsA("BasePart") then
			part.Anchored = false
		end
	end
end

local function startBatAimbot()
	autoBatEnabled = true
	if aimbotKeyBtn then
		aimbotKeyBtn.BackgroundColor3 = GATITO_COLORS.ICE
	end
	if setAutoBatVisual then
		setAutoBatVisual(true)
	end
end

local function stopBatAimbot()
	autoBatEnabled = false
	if aimbotKeyBtn then
		aimbotKeyBtn.BackgroundColor3 = GATITO_COLORS.INPUT
	end
	if setAutoBatVisual then
		setAutoBatVisual(false)
	end
end

local function startAutoLeft()
	autoLeftEnabled = true
end

local function stopAutoLeft()
	autoLeftEnabled = false
end

local function startAutoRight()
	autoRightEnabled = true
end

local function stopAutoRight()
	autoRightEnabled = false
end

local function runDrop()
	local hrp = getHRP()
	if hrp then
		hrp.CFrame = hrp.CFrame * CFrame.new(0, 3, 0)
	end
end

local function runTPFloor()
	local hrp = getHRP()
	if hrp then
		hrp.CFrame = hrp.CFrame * CFrame.new(0, -math.max(autoTPHeight, 4), 0)
	end
end

local prevFOV = Camera and Camera.FieldOfView or 70
local function enableStretchRez()
	if workspace.CurrentCamera then
		prevFOV = workspace.CurrentCamera.FieldOfView
		workspace.CurrentCamera.FieldOfView = 107
	end
end

local function disableStretchRez()
	if workspace.CurrentCamera then
		workspace.CurrentCamera.FieldOfView = prevFOV or 70
	end
end

local antiLagSaved = {}
local function enableAntiLag()
	antiLagSaved = {
		GlobalShadows = Lighting.GlobalShadows,
		FogEnd = Lighting.FogEnd,
	}
	Lighting.GlobalShadows = false
	Lighting.FogEnd = 1e6
	for _, v in ipairs(workspace:GetDescendants()) do
		if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Beam") then
			v.Enabled = false
		end
	end
end

local function disableAntiLag()
	if antiLagSaved.GlobalShadows ~= nil then
		Lighting.GlobalShadows = antiLagSaved.GlobalShadows
	end
	if antiLagSaved.FogEnd ~= nil then
		Lighting.FogEnd = antiLagSaved.FogEnd
	end
	for _, v in ipairs(workspace:GetDescendants()) do
		if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Beam") then
			v.Enabled = true
		end
	end
end

track(RunService.Heartbeat:Connect(function()
	local hum = getHum()
	if not hum then return end
	if laggerToggled and laggerPhase == 1 then
		hum.WalkSpeed = LAGGER_SPEED
	elseif laggerToggled and laggerPhase == 2 then
		hum.WalkSpeed = LAGGER_CARRY_SPEED
	elseif speedMode then
		hum.WalkSpeed = CS
	else
		hum.WalkSpeed = NS
	end
	if antiRagdollEnabled then
		hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
		hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
	end
end))

track(UIS.JumpRequest:Connect(function()
	if infJumpEnabled then
		local hum = getHum()
		if hum then
			hum:ChangeState(Enum.HumanoidStateType.Jumping)
		end
	end
end))
function initializeAutoStealSync()
	if not plots then plots = workspace:FindFirstChild("Plots") end
	local ok = pcall(function()
		local Packages = ReplicatedStorage:FindFirstChild("Packages")
		local Datas = ReplicatedStorage:FindFirstChild("Datas")
		if Packages and Datas then
			local animMod = Datas:FindFirstChild("Animals")
			if animMod then AnimalsData = require(animMod) end
			local folder = Packages:FindFirstChild("Synchronizer")
			if folder then
				syncRemotes = {
					channelFolder = folder:FindFirstChild("Channel"),
					routeRemote = folder:FindFirstChild("CommunicationRoute"),
					requestData = folder:FindFirstChild("RequestData"),
				}
			end
		end
	end)
	return ok and syncRemotes ~= nil
end

function splitSyncPath(path)
	if typeof(path) == "table" then return path end
	local out = {}
	for part in string.gmatch(tostring(path), "[^%.]+") do
		table.insert(out, tonumber(part) or part)
	end
	return out
end

function resolveSyncPath(path, root)
	local current, parent, key = root, nil, nil
	for _, part in ipairs(splitSyncPath(path)) do
		parent = current
		key = part
		current = current and current[part] or nil
	end
	return current, parent, key
end

function applyPlotSyncDiff(channelName, packet)
	local cache = plotAnimalSync.caches[channelName]
	if typeof(cache) ~= "table" or typeof(packet) ~= "table" then return end
	local path, action, a, b = packet[1], packet[2], packet[3], packet[4]
	local current, parent, key = resolveSyncPath(path, cache)
	if action == "Changed" and parent ~= nil then
		parent[key] = a
	elseif action == "ArrayInsert" and current ~= nil then
		table.insert(current, b, a)
	elseif action == "ArrayRemoved" and current ~= nil then
		table.remove(current, b)
	elseif action == "DictionaryInsert" and current ~= nil then
		current[b] = a
	elseif action == "DictionaryRemoved" and current ~= nil then
		current[b] = nil
	end
end

function attachPlotChannel(remote)
	if not syncRemotes or plotAnimalSync.connections[remote] or not plots then return end
	local channelName = tostring(remote.Name)
	if not plots:FindFirstChild(channelName) then return end
	if plotAnimalSync.caches[channelName] == nil then
		if syncRemotes.requestData then
			local ok, data = pcall(function() return syncRemotes.requestData:InvokeServer(channelName) end)
			plotAnimalSync.caches[channelName] = (ok and typeof(data) == "table") and data or {}
		else
			plotAnimalSync.caches[channelName] = {}
		end
	end
	plotAnimalSync.connections[remote] = track(remote.OnClientEvent:Connect(function(queue)
		if typeof(queue) == "table" then
			for _, packet in ipairs(queue) do applyPlotSyncDiff(channelName, packet) end
		end
	end))
end

function startAutoStealSync()
	if not initializeAutoStealSync() then return false end
	if syncRemotes.channelFolder then
		for _, child in ipairs(syncRemotes.channelFolder:GetChildren()) do
			if child:IsA("RemoteEvent") then attachPlotChannel(child) end
		end
		track(syncRemotes.channelFolder.ChildAdded:Connect(function(child)
			if child:IsA("RemoteEvent") then attachPlotChannel(child) end
		end))
	end
	return true
end

function getPlotOwner(plot)
	local sign = plot:FindFirstChild("PlotSign")
	if sign then
		local yb = sign:FindFirstChild("YourBase")
		if yb and yb:IsA("BillboardGui") and yb.Enabled == true then
			return LP.DisplayName
		end
		local frame = sign:FindFirstChild("SurfaceGui") and sign.SurfaceGui:FindFirstChild("Frame")
		local label = frame and frame:FindFirstChild("TextLabel")
		if label and label.Text ~= "" and label.Text ~= "Empty Base" then
			return label.Text:gsub("'s [Bb]ase$", ""):gsub("%s+$", "")
		end
	end
	return nil
end

function isMyBaseAnimal(animalData)
	if not animalData or not animalData.plot or not plots then return false end
	local plot = plots:FindFirstChild(animalData.plot)
	if not plot then return false end
	local owner = getPlotOwner(plot)
	return owner == LP.DisplayName or owner == LP.Name
end

function findProximityPromptForAnimal(animalData)
	if not animalData or not plots then return nil end
	local cached = PromptMemoryCache[animalData.uid]
	if cached and cached.Parent then return cached end
	local plot = plots:FindFirstChild(animalData.plot)
	local podiums = plot and plot:FindFirstChild("AnimalPodiums")
	local podium = podiums and podiums:FindFirstChild(animalData.slot)
	local base = podium and podium:FindFirstChild("Base")
	local spawn = base and base:FindFirstChild("Spawn")
	local attach = spawn and spawn:FindFirstChild("PromptAttachment")
	if attach then
		for _, p in ipairs(attach:GetChildren()) do
			if p:IsA("ProximityPrompt") then
				PromptMemoryCache[animalData.uid] = p
				return p
			end
		end
	end
	return nil
end

function getAnimalPosition(animalData)
	if not animalData or not plots then return nil end
	local plot = plots:FindFirstChild(animalData.plot)
	local podiums = plot and plot:FindFirstChild("AnimalPodiums")
	local podium = podiums and podiums:FindFirstChild(animalData.slot)
	return podium and podium:GetPivot().Position or nil
end

function distToAnimal(animalData)
	local hrp = getHRP()
	if not hrp then return math.huge end
	local pos = getAnimalPosition(animalData)
	if not pos then return math.huge end
	return (hrp.Position - pos).Magnitude
end

function pickClosest()
	local hrp = getHRP()
	if not hrp then return nil end
	local best, bestDist = nil, math.huge
	for _, animalData in ipairs(allAnimalsCache) do
		if isMyBaseAnimal(animalData) then continue end
		local pos = getAnimalPosition(animalData)
		if not pos then continue end
		local dist = (hrp.Position - pos).Magnitude
		if dist > CONFIG_AUTO_STEAL.PRIME_RANGE then continue end
		if dist < bestDist then bestDist = dist; best = animalData end
	end
	return best
end

function buildStealCallbacks(prompt)
	if InternalStealCache[prompt] then return end
	local data = { holdCallbacks = {}, triggerCallbacks = {}, ready = true }
	if getconnections then
		pcall(function()
			for _, conn in ipairs(getconnections(prompt.PromptButtonHoldBegan)) do
				if type(conn.Function) == "function" then table.insert(data.holdCallbacks, conn.Function) end
			end
			for _, conn in ipairs(getconnections(prompt.Triggered)) do
				if type(conn.Function) == "function" then table.insert(data.triggerCallbacks, conn.Function) end
			end
		end)
	end
	InternalStealCache[prompt] = data
end

function executeStealAsync(prompt, animalData)
	local data = InternalStealCache[prompt]
	if not data or not data.ready then return false end
	data.ready = false
	local label = (animalData and animalData.name) or "Animal"
	StealState.active = true
	StealState.startTime = tick()
	StealState.phase = "holding"
	StealState.label = label
	task.spawn(function()
		pcall(function()
			for _, fn in ipairs(data.holdCallbacks) do task.spawn(fn) end
			if #data.holdCallbacks == 0 and prompt.InputHoldBegin then prompt:InputHoldBegin() end
		end)
		task.wait(CONFIG_AUTO_STEAL.HOLD_MIN)
		StealState.phase = "waitingRange"
		local alreadyInRange = animalData and (distToAnimal(animalData) <= CONFIG_AUTO_STEAL.STEAL_RANGE) or true
		local fired = false
		while true do
			local elapsed = tick() - StealState.startTime
			if elapsed > CONFIG_AUTO_STEAL.HOLD_MAX or not prompt.Parent then break end
			if not animalData or distToAnimal(animalData) <= CONFIG_AUTO_STEAL.STEAL_RANGE then
				if not alreadyInRange then task.wait(CONFIG_AUTO_STEAL.ENTRY_DELAY) end
				pcall(function()
					for _, fn in ipairs(data.triggerCallbacks) do task.spawn(fn) end
					if #data.triggerCallbacks == 0 and fireproximityprompt then fireproximityprompt(prompt) end
					if #data.holdCallbacks == 0 and prompt.InputHoldEnd then prompt:InputHoldEnd() end
				end)
				fired = true
				break
			end
			task.wait(0.05)
		end
		StealState.lastResult = fired and ("Stole " .. label) or ("Missed: " .. label)
		StealState.phase = fired and "success" or "failed"
		StealState.active = false
		StealState.lastResultTime = tick()
		task.wait(CONFIG_AUTO_STEAL.COOLDOWN)
		data.ready = true
	end)
	return true
end

function attemptSteal(prompt, animalData)
	if not prompt or not prompt.Parent then return false end
	buildStealCallbacks(prompt)
	return executeStealAsync(prompt, animalData)
end

function scanAllPlots()
	if not plots then plots = workspace:FindFirstChild("Plots") end
	if not plots then return 0 end
	local newCache = {}
	for _, plot in ipairs(plots:GetChildren()) do
		local cache = plotAnimalSync.caches[plot.Name]
		local animalList = cache and cache.AnimalList
		if typeof(animalList) == "table" then
			for slot, animalData in pairs(animalList) do
				if typeof(animalData) == "table" then
					local animalName = animalData.Index
					local animalInfo = AnimalsData[animalName]
					table.insert(newCache, {
						name = (animalInfo and animalInfo.DisplayName) or tostring(animalName or "Animal"),
						plot = plot.Name,
						slot = tostring(slot),
						uid = plot.Name .. "_" .. tostring(slot),
					})
				end
			end
		end
	end
	allAnimalsCache = newCache
	return #allAnimalsCache
end

function startAutoSteal()
	if stealConnection then return end
	stealConnection = RunService.Heartbeat:Connect(function()
		if not CONFIG_AUTO_STEAL.AUTO_STEAL_ENABLED or StealState.active then return end
		local target = pickClosest()
		if target then
			local prompt = PromptMemoryCache[target.uid]
			if not prompt or not prompt.Parent then prompt = findProximityPromptForAnimal(target) end
			if prompt and prompt.Enabled then
				attemptSteal(prompt, target)
				return
			end
		end
		local hrp = getHRP()
		if hrp then
			for _, obj in ipairs(workspace:GetDescendants()) do
				if obj:IsA("ProximityPrompt") and obj.Enabled then
					local part = obj.Parent and obj.Parent:IsA("BasePart") and obj.Parent
						or (obj.Parent and obj.Parent.Parent and obj.Parent.Parent:IsA("BasePart") and obj.Parent.Parent)
					if part and (part.Position - hrp.Position).Magnitude <= CONFIG_AUTO_STEAL.STEAL_RANGE then
						attemptSteal(obj, nil)
						break
					end
				end
			end
		end
	end)
end

function stopAutoSteal()
	if stealConnection then stealConnection:Disconnect(); stealConnection = nil end
	StealState.active = false
	StealState.phase = "idle"
end

function updateGatitoStealBar(dt)
	if not progressFill or not progressPct then return end
	local recent = StealState.lastResultTime > 0 and (tick() - StealState.lastResultTime) < 1.4
	local targetPct, targetColor, status = 0, GATITO_COLORS.ACCENT, CONFIG_AUTO_STEAL.AUTO_STEAL_ENABLED and "READY" or "IDLE"
	if StealState.active then
		targetPct = math.clamp((tick() - StealState.startTime) / CONFIG_AUTO_STEAL.HOLD_MAX, 0, 1)
		if StealState.phase == "waitingRange" then
			status = "WAITING RANGE"
			targetColor = GATITO_COLORS.ICE
		else
			status = "STEALING"
			targetColor = GATITO_COLORS.ACCENT
		end
	elseif recent then
		local success = StealState.phase == "success"
		targetPct = 1
		status = success and "SUCCESS" or "FAILED"
		targetColor = success and Color3.fromRGB(120, 255, 190) or Color3.fromRGB(255, 90, 120)
	elseif StealState.phase ~= "idle" then
		StealState.phase = "idle"
	end
	progressLastFill = progressLastFill + (targetPct - progressLastFill) * math.min((dt or 0.016) * 14, 1)
	progressFill.Size = UDim2.new(progressLastFill, 0, 1, 0)
	progressFill.BackgroundColor3 = progressFill.BackgroundColor3:Lerp(targetColor, math.min((dt or 0.016) * 8, 1))
	progressPct.Text = status .. " |"
	progressPct.TextColor3 = targetColor
end

task.spawn(function()
	if startAutoStealSync() then
		scanAllPlots()
		while task.wait(5) do scanAllPlots() end
	end
end)
track(RunService.RenderStepped:Connect(updateGatitoStealBar))
local function getGuiParent()
	local ok, res = pcall(function()
		return gethui and gethui()
	end)
	if ok and res then
		return res
	end
	return CoreGui
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "GatitoHubCandyEnvy"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = getGuiParent()

local toggleBtn = Instance.new("ImageButton")
toggleBtn.Name = "GatitoToggle"
toggleBtn.Size = UDim2.new(0, IsMobile and 46 or 52, 0, IsMobile and 46 or 52)
toggleBtn.Position = UDim2.new(0, 14, 0.5, -26)
toggleBtn.BackgroundColor3 = GATITO_COLORS.PANEL
toggleBtn.Image = "rbxassetid://12848047580"
toggleBtn.ScaleType = Enum.ScaleType.Fit
toggleBtn.Parent = screenGui
Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(1, 0)

local toggleStroke = Instance.new("UIStroke", toggleBtn)
toggleStroke.Color = GATITO_COLORS.ACCENT
toggleStroke.Thickness = 2

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, GUI_W, 0, GUI_H)
mainFrame.Position = UDim2.new(0.5, -GUI_W / 2, 0.5, -GUI_H / 2)
mainFrame.BackgroundColor3 = GATITO_COLORS.BG
mainFrame.BorderSizePixel = 0
mainFrame.Parent = screenGui
Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 12)

local mainStroke = Instance.new("UIStroke", mainFrame)
mainStroke.Color = GATITO_COLORS.ACCENT
mainStroke.Thickness = 1.6

local hdr = Instance.new("Frame")
hdr.Name = "Header"
hdr.Size = UDim2.new(1, 0, 0, HDR_H)
hdr.BackgroundColor3 = GATITO_COLORS.PANEL
hdr.BorderSizePixel = 0
hdr.Parent = mainFrame
Instance.new("UICorner", hdr).CornerRadius = UDim.new(0, 12)

local titleLbl = Instance.new("TextLabel")
titleLbl.Size = UDim2.new(1, -85, 0, 22)
titleLbl.Position = UDim2.new(0, PAD, 0, 5)
titleLbl.BackgroundTransparency = 1
titleLbl.Text = GATITO_BRAND
titleLbl.TextColor3 = GATITO_COLORS.TEXT
titleLbl.TextXAlignment = Enum.TextXAlignment.Left
titleLbl.Font = Enum.Font.GothamBold
titleLbl.TextSize = IsMobile and 14 or 16
titleLbl.Parent = hdr

local subLbl = Instance.new("TextLabel")
subLbl.Size = UDim2.new(1, -85, 0, 16)
subLbl.Position = UDim2.new(0, PAD, 0, 25)
subLbl.BackgroundTransparency = 1
subLbl.Text = GATITO_SUB
subLbl.TextColor3 = GATITO_COLORS.ICE
subLbl.TextXAlignment = Enum.TextXAlignment.Left
subLbl.Font = Enum.Font.Gotham
subLbl.TextSize = IsMobile and 11 or 12
subLbl.Parent = hdr

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, IsMobile and 23 or 26, 0, IsMobile and 23 or 26)
closeBtn.Position = UDim2.new(1, IsMobile and -32 or -38, 0, IsMobile and 11 or 14)
closeBtn.BackgroundColor3 = GATITO_COLORS.CARD
closeBtn.Text = "-"
closeBtn.TextColor3 = GATITO_COLORS.ACCENT
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = IsMobile and 17 or 20
closeBtn.Parent = hdr
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(1, 0)

local lockBtn = Instance.new("TextButton")
lockBtn.Size = UDim2.new(0, IsMobile and 34 or 42, 0, IsMobile and 23 or 26)
lockBtn.Position = UDim2.new(1, IsMobile and -70 or -84, 0, IsMobile and 11 or 14)
lockBtn.BackgroundColor3 = GATITO_COLORS.CARD
lockBtn.Text = "Unlock"
lockBtn.TextColor3 = GATITO_COLORS.ICE
lockBtn.Font = Enum.Font.GothamBold
lockBtn.TextSize = IsMobile and 10 or 11
lockBtn.Parent = hdr
Instance.new("UICorner", lockBtn).CornerRadius = UDim.new(0, 6)

local contentFrame = Instance.new("ScrollingFrame")
contentFrame.Name = "Content"
contentFrame.Size = UDim2.new(1, -PAD * 2, 1, -(PAGE_TOP + PROGRESS_H + PAD * 2))
contentFrame.Position = UDim2.new(0, PAD, 0, PAGE_TOP)
contentFrame.BackgroundTransparency = 1
contentFrame.ScrollBarThickness = 3
contentFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
contentFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
contentFrame.Parent = mainFrame

local listLayout = Instance.new("UIListLayout", contentFrame)
listLayout.Padding = UDim.new(0, 6)
listLayout.SortOrder = Enum.SortOrder.LayoutOrder

modeValLbl = Instance.new("TextLabel")
modeValLbl.Size = UDim2.new(1, 0, 0, SECTION_H)
modeValLbl.BackgroundTransparency = 1
modeValLbl.Font = Enum.Font.GothamBold
modeValLbl.TextSize = 12
modeValLbl.TextXAlignment = Enum.TextXAlignment.Left
modeValLbl.LayoutOrder = 1
modeValLbl.Parent = contentFrame
refreshModeLabel()

local function makeToggleRow(order, labelText, initialState, onChanged)
	local row = Instance.new("Frame")
	row.Size = UDim2.new(1, 0, 0, ROW_H)
	row.BackgroundColor3 = GATITO_COLORS.CARD
	row.LayoutOrder = order
	row.Parent = contentFrame
	Instance.new("UICorner", row).CornerRadius = UDim.new(0, 8)

	local stroke = Instance.new("UIStroke", row)
	stroke.Color = GATITO_COLORS.STROKE
	stroke.Thickness = 1

	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, -64, 1, 0)
	lbl.Position = UDim2.new(0, 10, 0, 0)
	lbl.BackgroundTransparency = 1
	lbl.Text = labelText
	lbl.TextColor3 = GATITO_COLORS.TEXT
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.Font = Enum.Font.GothamMedium
	lbl.TextSize = 12
	lbl.Parent = row

	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0, 44, 0, 22)
	btn.Position = UDim2.new(1, -54, 0.5, -11)
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 11
	btn.Parent = row
	Instance.new("UICorner", btn).CornerRadius = UDim.new(1, 0)

	local state = initialState
	local function applyVisual(val)
		state = val
		btn.Text = val and "ON" or "OFF"
		btn.BackgroundColor3 = val and GATITO_COLORS.ACCENT or GATITO_COLORS.OFF
		btn.TextColor3 = val and GATITO_COLORS.INPUT or GATITO_COLORS.MUTED
	end
	applyVisual(state)

	track(btn.MouseButton1Click:Connect(function()
		state = not state
		applyVisual(state)
		if onChanged then
			onChanged(state)
		end
	end))

	return applyVisual
end

makeToggleRow(2, "Auto Steal", CONFIG_AUTO_STEAL.AUTO_STEAL_ENABLED, function(v)
	CONFIG_AUTO_STEAL.AUTO_STEAL_ENABLED = v
	if v then
		startAutoSteal()
	else
		stopAutoSteal()
	end
end)

setAutoBatVisual = makeToggleRow(3, "Bat Aimbot", autoBatEnabled, function(v)
	if v then
		startBatAimbot()
	else
		stopBatAimbot()
	end
end)

makeToggleRow(4, "Carry Speed", speedMode, function(v)
	speedMode = v
	refreshModeLabel()
end)

setInfJumpVisual = makeToggleRow(5, "Infinite Jump", infJumpEnabled, function(v)
	infJumpEnabled = v
end)

setUnwalkVisual = makeToggleRow(6, "Unwalk", unwalkEnabled, function(v)
	unwalkEnabled = v
	if v then
		startUnwalk()
	else
		stopUnwalk()
	end
end)

setAntiRagVisual = makeToggleRow(7, "Anti Ragdoll", antiRagdollEnabled, function(v)
	antiRagdollEnabled = v
end)

local progressBg = Instance.new("Frame")
progressBg.Name = "StealProgress"
progressBg.Size = UDim2.new(1, -PAD * 2, 0, PROGRESS_H - 10)
progressBg.Position = UDim2.new(0, PAD, 1, -(PROGRESS_H))
progressBg.BackgroundColor3 = GATITO_COLORS.CARD
progressBg.ClipsDescendants = true
progressBg.Parent = mainFrame
Instance.new("UICorner", progressBg).CornerRadius = UDim.new(0, 8)

progressFill = Instance.new("Frame")
progressFill.Size = UDim2.new(0, 0, 1, 0)
progressFill.BackgroundColor3 = GATITO_COLORS.ACCENT
progressFill.BorderSizePixel = 0
progressFill.Parent = progressBg

progressPct = Instance.new("TextLabel")
progressPct.Size = UDim2.new(1, -12, 1, 0)
progressPct.Position = UDim2.new(0, 6, 0, 0)
progressPct.BackgroundTransparency = 1
progressPct.Text = "IDLE |"
progressPct.TextColor3 = GATITO_COLORS.TEXT
progressPct.TextXAlignment = Enum.TextXAlignment.Left
progressPct.Font = Enum.Font.GothamBold
progressPct.TextSize = 11
progressPct.Parent = progressBg

local dragging = false
local dragStart, startPos

track(hdr.InputBegan:Connect(function(input)
	if uiLocked then return end
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = mainFrame.Position
	end
end))

track(UIS.InputChanged:Connect(function(input)
	if not dragging then return end
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
		local delta = input.Position - dragStart
		mainFrame.Position = UDim2.new(
			startPos.X.Scale,
			startPos.X.Offset + delta.X,
			startPos.Y.Scale,
			startPos.Y.Offset + delta.Y
		)
	end
end))

track(UIS.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = false
	end
end))

track(closeBtn.MouseButton1Click:Connect(function()
	mainFrame.Visible = not mainFrame.Visible
end))

track(toggleBtn.MouseButton1Click:Connect(function()
	mainFrame.Visible = not mainFrame.Visible
end))

track(lockBtn.MouseButton1Click:Connect(function()
	uiLocked = not uiLocked
	lockBtn.Text = uiLocked and "Locked" or "Unlock"
	lockBtn.TextColor3 = uiLocked and GATITO_COLORS.SECONDARY or GATITO_COLORS.ICE
end))

track(LP.CharacterAdded:Connect(function(char)
	setupMedusa(char)
	if unwalkEnabled then
		stopUnwalk()
		startUnwalk()
	end
end))

track(UIS.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed or _anyKeyListening then return end
	if input.KeyCode == Enum.KeyCode.RightShift then
		mainFrame.Visible = not mainFrame.Visible
	end
end))

local function cleanupGatitoHub()
	stopAutoSteal()
	stopUnwalk()
	disableStretchRez()
	disableAntiLag()
	for _, conn in ipairs(Conns) do
		pcall(function()
			conn:Disconnect()
		end)
	end
	table.clear(Conns)
	if screenGui then
		pcall(function()
			screenGui:Destroy()
		end)
	end
end

env.__GatitoCandyEnvyCleanup = cleanupGatitoHub
