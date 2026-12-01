-- ==============================================================================
--   GATITO HUB PREMIUM - MM2 (COM VOO SHERIFF, INOCENTE E TOUCH FLING)
-- ==============================================================================

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local Camera = Workspace.CurrentCamera
local VirtualUser = game:GetService("VirtualUser")

local env = (getgenv and getgenv()) or _G
if env.__GatitoHubMM2Cleanup then
	pcall(env.__GatitoHubMM2Cleanup)
end

-- Anti-AFK Blindado
pcall(function()
	LocalPlayer.Idled:Connect(function()
		VirtualUser:Button2Down(Vector2.new(0, 0), Camera.CFrame)
		task.wait(1)
		VirtualUser:Button2Up(Vector2.new(0, 0), Camera.CFrame)
	end)
end)

pcall(function()
	if LocalPlayer.PlayerGui:FindFirstChild("GatitoHubGui") then
		LocalPlayer.PlayerGui.GatitoHubGui:Destroy()
	end
	if LocalPlayer.PlayerGui:FindFirstChild("GatitoNotifications") then
		LocalPlayer.PlayerGui.GatitoNotifications:Destroy()
	end
end)

if not ReplicatedStorage:FindFirstChild("juisdfj0i32i0eidsuf0iok") then
	local detection = Instance.new("Decal")
	detection.Name = "juisdfj0i32i0eidsuf0iok"
	detection.Parent = ReplicatedStorage
end

-- Sistema de Notificações Toast
local NotificationHolder = Instance.new("ScreenGui")
NotificationHolder.Name = "GatitoNotifications"
NotificationHolder.Parent = LocalPlayer.PlayerGui
NotificationHolder.ResetOnSpawn = false

local function SendNotification(title, message, duration)
	task.spawn(function()
		duration = duration or 3
		local notif = Instance.new("Frame")
		notif.Size = UDim2.new(0, 240, 0, 45)
		notif.Position = UDim2.new(1, -250, 0.85, 0)
		notif.BackgroundColor3 = Color3.fromRGB(35, 12, 55)
		notif.BorderSizePixel = 0
		notif.Parent = NotificationHolder

		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(0, 6)
		corner.Parent = notif

		local stroke = Instance.new("UIStroke")
		stroke.Color = Color3.fromRGB(180, 70, 255)
		stroke.Thickness = 1.2
		stroke.Parent = notif

		local tLabel = Instance.new("TextLabel")
		tLabel.Size = UDim2.new(1, -8, 0, 18)
		tLabel.Position = UDim2.new(0, 4, 0, 3)
		tLabel.BackgroundTransparency = 1
		tLabel.Font = Enum.Font.GothamBold
		tLabel.Text = title
		tLabel.TextColor3 = Color3.fromRGB(240, 210, 255)
		tLabel.TextSize = 12
		tLabel.TextXAlignment = Enum.TextXAlignment.Left
		tLabel.Parent = notif

		local mLabel = Instance.new("TextLabel")
		mLabel.Size = UDim2.new(1, -8, 0, 18)
		mLabel.Position = UDim2.new(0, 4, 0, 22)
		mLabel.BackgroundTransparency = 1
		mLabel.Font = Enum.Font.Gotham
		mLabel.Text = message
		mLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
		mLabel.TextSize = 10
		mLabel.TextXAlignment = Enum.TextXAlignment.Left
		mLabel.Parent = notif

		task.wait(duration)
		pcall(function() notif:Destroy() end)
	end)
end

-- Interface Principal Estilizada
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GatitoHubGui"
ScreenGui.Parent = LocalPlayer.PlayerGui
ScreenGui.ResetOnSpawn = false

local ToggleButton = Instance.new("TextButton")
ToggleButton.Name = "ToggleButton"
ToggleButton.Parent = ScreenGui
ToggleButton.BackgroundColor3 = Color3.fromRGB(45, 0, 75)
ToggleButton.Position = UDim2.new(0.05, 0, 0.1, 0)
ToggleButton.Size = UDim2.new(0, 50, 0, 50)
ToggleButton.Font = Enum.Font.FredokaOne
ToggleButton.Text = "🐾"
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleButton.TextSize = 22
ToggleButton.Draggable = true
ToggleButton.Visible = false

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(1, 0)
ToggleCorner.Parent = ToggleButton

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 28)
MainFrame.Position = UDim2.new(0.25, 0, 0.15, 0)
MainFrame.Size = UDim2.new(0, 440, 0, 620)
MainFrame.Visible = false
MainFrame.Draggable = true
MainFrame.Active = true

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 10)
MainCorner.Parent = MainFrame

local TopBar = Instance.new("Frame")
TopBar.Parent = MainFrame
TopBar.BackgroundColor3 = Color3.fromRGB(35, 8, 60)
TopBar.Size = UDim2.new(1, 0, 0, 40)

local TopCorner = Instance.new("UICorner")
TopCorner.CornerRadius = UDim.new(0, 10)
TopCorner.Parent = TopBar

local Title = Instance.new("TextLabel")
Title.Parent = TopBar
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0.03, 0, 0, 0)
Title.Size = UDim2.new(0.75, 0, 1, 0)
Title.Font = Enum.Font.GothamBold
Title.Text = "🐾 Gatito Hub | MM2"
Title.TextColor3 = Color3.fromRGB(235, 210, 255)
Title.TextSize = 12
Title.TextXAlignment = Enum.TextXAlignment.Left

local CloseBtn = Instance.new("TextButton")
CloseBtn.Parent = TopBar
CloseBtn.BackgroundColor3 = Color3.fromRGB(180, 20, 40)
CloseBtn.Position = UDim2.new(0.92, 0, 0.2, 0)
CloseBtn.Size = UDim2.new(0, 24, 0, 24)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextSize = 12

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 6)
CloseCorner.Parent = CloseBtn

local Page = Instance.new("ScrollingFrame")
Page.Parent = MainFrame
Page.BackgroundTransparency = 1
Page.Position = UDim2.new(0.03, 0, 0.12, 0)
Page.Size = UDim2.new(0.94, 0, 0.85, 0)
Page.CanvasSize = UDim2.new(0, 0, 0, 840)
Page.ScrollBarThickness = 3

local UIList = Instance.new("UIListLayout")
UIList.Parent = Page
UIList.SortOrder = Enum.SortOrder.LayoutOrder
UIList.Padding = UDim.new(0, 10)

local function CreateBtn(text, color)
	local btn = Instance.new("TextButton")
	btn.Parent = Page
	btn.BackgroundColor3 = color or Color3.fromRGB(65, 20, 105)
	btn.Size = UDim2.new(1, 0, 0, 42)
	btn.Font = Enum.Font.GothamBold
	btn.Text = text
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.TextSize = 12

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 6)
	corner.Parent = btn

	return btn
end

-- ==============================================================================
--   SISTEMA DE TOUCH FLING (CORRIGIDO + FLING MURDER / FLING SHERIFF)
-- ==============================================================================
local hiddenfling = false
local activeRoleTarget = nil -- "Murder", "Sheriff" ou nil
local flingVelocityMult = 50000
local flingVerticalBoost = 50000
local flingAngularBoost = 50000
local movelStepSize = 0.35
local minHealthToAbort = 45
local maxSingleHitDrop = 35
local savedRoleOriginCFrame = nil
local flingRunToken = 0
local updateFlingButtonsUI = nil
local noclipActive = false

local function getHRP(plr)
	local targetPlr = plr or LocalPlayer
	local char = targetPlr.Character
	return char and (char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso"))
end

local function getHum(plr)
	local targetPlr = plr or LocalPlayer
	local char = targetPlr.Character
	return char and char:FindFirstChildOfClass("Humanoid")
end

local function playerHasRoleTool(plr, roleName)
	local containers = { plr:FindFirstChildOfClass("Backpack"), plr.Character }
	for _, container in ipairs(containers) do
		if container then
			for _, item in ipairs(container:GetChildren()) do
				if item:IsA("Tool") then
					local n = item.Name:lower()
					if roleName == "Murder" and n:find("knife") then
						return true
					elseif roleName == "Sheriff" and (n:find("gun") or n:find("revolver")) then
						return true
					end
				end
			end
		end
	end
	return false
end

local function findRoleTarget(roleName)
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= LocalPlayer and p.Character then
			local hrp = getHRP(p)
			local hum = getHum(p)
			if hrp and hum and hum.Health > 0 and playerHasRoleTool(p, roleName) then
				return p
			end
		end
	end
	return nil
end

local function setCharacterCollide(char, state)
	if not char then return end
	for _, part in ipairs(char:GetDescendants()) do
		if part:IsA("BasePart") then
			part.CanCollide = state
		end
	end
end

local function zeroCharacterVelocities(char, hrp)
	if hrp then
		pcall(function()
			hrp.AssemblyAngularVelocity = Vector3.zero
			hrp.AssemblyLinearVelocity = Vector3.zero
			hrp.RotVelocity = Vector3.zero
			hrp.Velocity = Vector3.zero
		end)
	end
	if char then
		for _, part in ipairs(char:GetDescendants()) do
			if part:IsA("BasePart") then
				pcall(function()
					part.AssemblyAngularVelocity = Vector3.zero
					part.AssemblyLinearVelocity = Vector3.zero
					part.RotVelocity = Vector3.zero
					part.Velocity = Vector3.zero
				end)
			end
		end
	end
end

local function stopTouchOnly()
	local char = LocalPlayer.Character
	local hrp = getHRP(LocalPlayer)
	local hum = getHum(LocalPlayer)
	savedRoleOriginCFrame = nil
	zeroCharacterVelocities(char, hrp)
	if hum then
		pcall(function()
			hum.PlatformStand = false
			hum.Sit = false
			hum:Move(Vector3.zero, false)
		end)
	end
	if not noclipActive then
		setCharacterCollide(char, true)
	end
	if updateFlingButtonsUI then updateFlingButtonsUI() end
end

local function returnToRoleOriginAndStop()
	local char = LocalPlayer.Character
	local hrp = getHRP(LocalPlayer)
	local hum = getHum(LocalPlayer)
	local origin = savedRoleOriginCFrame
	savedRoleOriginCFrame = nil

	if char and hrp then
		pcall(function()
			hrp.Anchored = true
			if origin then
				hrp.CFrame = origin
			end
		end)

		for _ = 1, 5 do
			zeroCharacterVelocities(char, hrp)
			if origin then
				pcall(function()
					hrp.CFrame = origin
				end)
			end
			RunService.Heartbeat:Wait()
		end

		if hum then
			pcall(function()
				hum.PlatformStand = false
				hum.Sit = false
				hum:Move(Vector3.zero, false)
			end)
		end

		pcall(function()
			hrp.Anchored = false
			if origin then
				hrp.CFrame = origin
			end
		end)
		zeroCharacterVelocities(char, hrp)

		if not noclipActive then
			setCharacterCollide(char, true)
		end
	end

	if updateFlingButtonsUI then updateFlingButtonsUI() end
end

local function finishFlingMode(shouldReturnToOrigin, notifyMsg)
	flingRunToken += 1
	hiddenfling = false
	activeRoleTarget = nil

	if shouldReturnToOrigin then
		returnToRoleOriginAndStop()
	else
		stopTouchOnly()
	end

	if notifyMsg then
		SendNotification("Touch Fling", notifyMsg, 2)
	end
end

local function runTouchFlingLoop(myToken, roleFilter)
	local movel = movelStepSize
	local startHum = getHum(LocalPlayer)
	local lastHealth = startHum and startHum.Health or 100

	while hiddenfling and myToken == flingRunToken do
		RunService.Heartbeat:Wait()
		if not hiddenfling or myToken ~= flingRunToken then break end

		local c = LocalPlayer.Character
		local hrp = getHRP(LocalPlayer)
		local hum = getHum(LocalPlayer)
		if not c or not hrp or not hum or hum.Health <= 0 then break end

		local hpDrop = lastHealth - hum.Health
		lastHealth = hum.Health
		if hum.Health < minHealthToAbort or hpDrop >= maxSingleHitDrop then
			finishFlingMode(roleFilter ~= nil, "Defesa ativada por dano!")
			return
		end

		if roleFilter then
			local targetPlr = findRoleTarget(roleFilter)
			local targetHRP = targetPlr and getHRP(targetPlr)
			local targetHum = targetPlr and getHum(targetPlr)
			if not targetPlr or not targetHRP or not targetHum or targetHum.Health <= 0 then
				finishFlingMode(true, roleFilter .. " saiu ou morreu!")
				return
			end

			setCharacterCollide(c, false)
			local delta = targetHRP.Position - hrp.Position
			local dist = delta.Magnitude
			if dist > 2.2 then
				local nextPos = hrp.Position:Lerp(targetHRP.Position + Vector3.new(0, 0.4, 0), 0.55)
				hrp.CFrame = CFrame.new(nextPos, targetHRP.Position)
			else
				hrp.CFrame = CFrame.new(targetHRP.Position, targetHRP.Position + hrp.CFrame.LookVector)
			end
		end

		local vel = hrp.Velocity
		local angVel = hrp.AssemblyAngularVelocity
		hrp.Velocity = vel * flingVelocityMult + Vector3.new(0, flingVerticalBoost, 0)
		hrp.AssemblyAngularVelocity = Vector3.new(flingAngularBoost, flingAngularBoost, flingAngularBoost)

		RunService.RenderStepped:Wait()
		if not hiddenfling or myToken ~= flingRunToken then break end
		hrp = getHRP(LocalPlayer)
		if hrp then
			hrp.Velocity = vel
			hrp.AssemblyAngularVelocity = angVel
		end

		RunService.Stepped:Wait()
		if not hiddenfling or myToken ~= flingRunToken then break end
		hrp = getHRP(LocalPlayer)
		if hrp then
			hrp.Velocity = vel + Vector3.new(0, movel, 0)
			movel = -movel
		end
	end

	if myToken == flingRunToken and hiddenfling then
		finishFlingMode(roleFilter ~= nil)
	end
end

local touchFlingBtn = CreateBtn("💥 Touch Fling (Livre): OFF", Color3.fromRGB(75, 25, 125))
local flingMurderBtn = CreateBtn("🔪 Fling Murder (Touch): OFF", Color3.fromRGB(95, 22, 42))
local flingSheriffBtn = CreateBtn("🔫 Fling Sheriff (Touch): OFF", Color3.fromRGB(25, 52, 95))

updateFlingButtonsUI = function()
	local freeActive = hiddenfling and (activeRoleTarget == nil)
	touchFlingBtn.Text = freeActive and "💥 Touch Fling (Livre): ON" or "💥 Touch Fling (Livre): OFF"
	touchFlingBtn.BackgroundColor3 = freeActive and Color3.fromRGB(155, 55, 245) or Color3.fromRGB(75, 25, 125)

	local murderActive = activeRoleTarget == "Murder"
	flingMurderBtn.Text = murderActive and "🔪 Fling Murder (Touch): ON" or "🔪 Fling Murder (Touch): OFF"
	flingMurderBtn.BackgroundColor3 = murderActive and Color3.fromRGB(220, 45, 75) or Color3.fromRGB(95, 22, 42)

	local sheriffActive = activeRoleTarget == "Sheriff"
	flingSheriffBtn.Text = sheriffActive and "🔫 Fling Sheriff (Touch): ON" or "🔫 Fling Sheriff (Touch): OFF"
	flingSheriffBtn.BackgroundColor3 = sheriffActive and Color3.fromRGB(45, 125, 235) or Color3.fromRGB(25, 52, 95)
end

local function startFreeTouchFling()
	local hrp = getHRP(LocalPlayer)
	local hum = getHum(LocalPlayer)
	if not hrp or not hum or hum.Health <= 0 then
		SendNotification("Touch Fling", "Personagem indisponível!", 2)
		return
	end

	flingRunToken += 1
	local myToken = flingRunToken
	activeRoleTarget = nil
	savedRoleOriginCFrame = nil
	hiddenfling = true
	updateFlingButtonsUI()
	SendNotification("Touch Fling", "Touch Fling Livre ATIVADO (sem retorno)!", 2)

	local thread = coroutine.create(function()
		runTouchFlingLoop(myToken, nil)
	end)
	coroutine.resume(thread)
end

local function startRoleTouchFling(roleName)
	local hrp = getHRP(LocalPlayer)
	local hum = getHum(LocalPlayer)
	local targetPlr = findRoleTarget(roleName)

	if not hrp or not hum or hum.Health <= 0 or not targetPlr then
		SendNotification("Touch Fling", roleName .. " não encontrado!", 2)
		return
	end

	flingRunToken += 1
	local myToken = flingRunToken
	activeRoleTarget = roleName
	if not savedRoleOriginCFrame then
		savedRoleOriginCFrame = hrp.CFrame
	end
	hiddenfling = true
	updateFlingButtonsUI()
	SendNotification("Touch Fling", "Indo flingar " .. roleName .. " (" .. targetPlr.Name .. ")", 2)

	local thread = coroutine.create(function()
		runTouchFlingLoop(myToken, roleName)
	end)
	coroutine.resume(thread)
end

touchFlingBtn.MouseButton1Click:Connect(function()
	if hiddenfling and activeRoleTarget == nil then
		finishFlingMode(false, "Touch Fling Livre DESATIVADO.")
	else
		startFreeTouchFling()
	end
end)

flingMurderBtn.MouseButton1Click:Connect(function()
	if activeRoleTarget == "Murder" then
		finishFlingMode(true, "Voltou para onde estava!")
	else
		startRoleTouchFling("Murder")
	end
end)

flingSheriffBtn.MouseButton1Click:Connect(function()
	if activeRoleTarget == "Sheriff" then
		finishFlingMode(true, "Voltou para onde estava!")
	else
		startRoleTouchFling("Sheriff")
	end
end)

-- ==============================================================================
--   FUNÇÕES ORIGINAIS DO GATITO HUB MM2
-- ==============================================================================
local function MoveVerySlow(targetCF)
	local char = LocalPlayer.Character
	if not char or not char:FindFirstChild("HumanoidRootPart") then return end
	local hrp = char.HumanoidRootPart

	local dist = (hrp.Position - targetCF.Position).Magnitude
	local speed = 30
	local timeTake = dist / speed
	if timeTake < 0.6 then timeTake = 0.6 end

	pcall(function()
		local tw = TweenService:Create(hrp, TweenInfo.new(timeTake, Enum.EasingStyle.Linear), {CFrame = targetCF})
		tw:Play()
		tw.Completed:Wait()
	end)
end

-- 1. Auto Coleta de Candies / Moedas (Ultra Lento)
local autoCollect = false
local autoCollectBtn = CreateBtn("🍬 Ligar/Desligar Auto Coleta (Ultra Lento)")
autoCollectBtn.MouseButton1Click:Connect(function()
	autoCollect = not autoCollect
	if autoCollect then
		SendNotification("Farm", "Auto Coleta Lenta Ativada!", 2)
	else
		SendNotification("Farm", "Auto Coleta Desativada.", 2)
	end

	task.spawn(function()
		while autoCollect do
			task.wait(2.2)
			pcall(function()
				local container = Workspace:FindFirstChild("CoinContainer") or Workspace
				for _, obj in pairs(container:GetDescendants()) do
					if not autoCollect then break end
					local nameL = obj.Name:lower()
					if nameL == "coin" or nameL == "candy" or nameL:find("coin_") or nameL:find("candy_") then
						local part = obj:IsA("BasePart") and obj or (obj:IsA("Model") and obj.PrimaryPart) or obj:FindFirstChild("BasePart")
						if part then
							MoveVerySlow(part.CFrame + Vector3.new(0, 2, 0))
							task.wait(0.5)
						end
					end
				end
			end)
		end
	end)
end)

-- 2. ESP de Cargos (Murderer / Sheriff)
local espRoles = false
local espBtn = CreateBtn("👁️ Ligar/Desligar ESP Cargos")
espBtn.MouseButton1Click:Connect(function()
	espRoles = not espRoles
	if espRoles then
		SendNotification("ESP", "ESP de Cargos Ativado!", 2)
	else
		SendNotification("ESP", "ESP de Cargos Desativado.", 2)
	end

	task.spawn(function()
		while espRoles do
			task.wait(1)
			pcall(function()
				for _, p in pairs(Players:GetPlayers()) do
					if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
						local hrp = p.Character.HumanoidRootPart
						if not hrp:FindFirstChild("GatitoRoleESP") then
							local bb = Instance.new("BillboardGui")
							bb.Name = "GatitoRoleESP"
							bb.Size = UDim2.new(0, 160, 0, 45)
							bb.AlwaysOnTop = true
							bb.Adornee = hrp

							local lbl = Instance.new("TextLabel")
							lbl.Size = UDim2.new(1, 0, 1, 0)
							lbl.BackgroundTransparency = 1
							lbl.Text = p.Name
							lbl.TextColor3 = Color3.fromRGB(200, 200, 200)
							lbl.TextSize = 12
							lbl.Font = Enum.Font.GothamBold
							lbl.TextStrokeTransparency = 0
							lbl.Parent = bb
							bb.Parent = hrp
						else
							local lbl = hrp.GatitoRoleESP:FindFirstChildOfClass("TextLabel")
							if lbl then
								local role = "Inocente 🟢"
								local col = Color3.fromRGB(50, 255, 50)
								pcall(function()
									if playerHasRoleTool(p, "Murder") then
										role = "MURDERER 🔪"
										col = Color3.fromRGB(255, 40, 40)
									elseif playerHasRoleTool(p, "Sheriff") then
										role = "SHERIFF 🔫"
										col = Color3.fromRGB(40, 140, 255)
									end
								end)
								lbl.Text = p.Name .. "\n[" .. role .. "]"
								lbl.TextColor3 = col
							end
						end
					end
				end
			end)
		end
		if not espRoles then
			for _, p in pairs(Players:GetPlayers()) do
				if p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
					if p.Character.HumanoidRootPart:FindFirstChild("GatitoRoleESP") then
						p.Character.HumanoidRootPart.GatitoRoleESP:Destroy()
					end
				end
			end
		end
	end)
end)

-- 3. Aimbot para a Mira (Tranca no Murderer 🔪)
local aimbotActive = false
local aimbotBtn = CreateBtn("🎯 Ligar/Desligar Aimbot (Murderer)")
aimbotBtn.MouseButton1Click:Connect(function()
	aimbotActive = not aimbotActive
	if aimbotActive then
		SendNotification("Aimbot", "Aimbot de Murderer Ativado!", 2)
	else
		SendNotification("Aimbot","Aimbot Desativado.", 2)
	end
end)

local aimbotConn = RunService.RenderStepped:Connect(function()
	if aimbotActive then
		pcall(function()
			local targetPlr = findRoleTarget("Murder")
			if targetPlr and targetPlr.Character then
				local targetPart = targetPlr.Character:FindFirstChild("HumanoidRootPart") or targetPlr.Character:FindFirstChild("Head")
				if targetPart then
					Camera.CFrame = CFrame.new(Camera.CFrame.Position, targetPart.Position)
				end
			end
		end)
	end
end)

-- Função auxiliar para Voo Automático Direto até um Cargo Específico
local function FlyToRole(roleType)
	task.spawn(function()
		pcall(function()
			local char = LocalPlayer.Character
			local hrp = char and char:FindFirstChild("HumanoidRootPart")
			if not hrp then return end

			local targetHRP = nil
			for _, p in pairs(Players:GetPlayers()) do
				if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
					local humanoid = p.Character:FindFirstChildOfClass("Humanoid")
					if humanoid and humanoid.Health > 0 then
						if roleType == "Sheriff" and playerHasRoleTool(p, "Sheriff") then
							targetHRP = p.Character.HumanoidRootPart
							break
						elseif roleType == "Innocent" then
							if not playerHasRoleTool(p, "Murder") and not playerHasRoleTool(p, "Sheriff") then
								targetHRP = p.Character.HumanoidRootPart
								break
							end
						end
					end
				end
			end

			if targetHRP then
				SendNotification("Voo", "Voando até o " .. roleType .. "...", 1.5)
				local dist = (hrp.Position - targetHRP.Position).Magnitude
				local timeTake = math.clamp(dist / 100, 0.2, 2.5)
				local tw = TweenService:Create(hrp, TweenInfo.new(timeTake, Enum.EasingStyle.Linear), {CFrame = targetHRP.CFrame + Vector3.new(0, 3, 2)})
				tw:Play()
				tw.Completed:Wait()
				SendNotification("Voo", "Chegaste ao " .. roleType .. "!", 1.5)
			else
				SendNotification("Voo", roleType .. " não encontrado ou morto!", 2)
			end
		end)
	end)
end

local flySheriffBtn = CreateBtn("✈️ Voar até o Sheriff 🔫")
flySheriffBtn.MouseButton1Click:Connect(function()
	FlyToRole("Sheriff")
end)

local flyInnocentBtn = CreateBtn("✈️ Voar até um Inocente 🟢")
flyInnocentBtn.MouseButton1Click:Connect(function()
	FlyToRole("Innocent")
end)

-- 4. Voo Automático Dinâmico (Loop de Caça ao Mais Próximo)
local autoFlyNearest = false
local autoFlyBtn = CreateBtn("🚀 Ligar/Desligar Voo Automático (Loop de Caça)")
autoFlyBtn.MouseButton1Click:Connect(function()
	autoFlyNearest = not autoFlyNearest
	if autoFlyNearest then
		SendNotification("Voo", "Loop de Voo para o Mais Próximo Ativado!", 2)
	else
		SendNotification("Voo", "Loop de Voo Desativado.", 2)
	end

	task.spawn(function()
		while autoFlyNearest do
			task.wait(0.5)
			pcall(function()
				local char = LocalPlayer.Character
				local hrp = char and char:FindFirstChild("HumanoidRootPart")
				if not hrp then return end

				local nearestTarget = nil
				local shortestDist = math.huge

				for _, p in pairs(Players:GetPlayers()) do
					if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
						local targetHRP = p.Character.HumanoidRootPart
						local humanoid = p.Character:FindFirstChildOfClass("Humanoid")

						if humanoid and humanoid.Health > 0 then
							local dist = (hrp.Position - targetHRP.Position).Magnitude
							if dist < shortestDist then
								shortestDist = dist
								nearestTarget = targetHRP
							end
						end
					end
				end

				if nearestTarget and autoFlyNearest then
					local dist = (hrp.Position - nearestTarget.Position).Magnitude
					local flySpeed = 100
					local timeTake = dist / flySpeed
					if timeTake < 0.2 then timeTake = 0.2 end

					local tw = TweenService:Create(hrp, TweenInfo.new(timeTake, Enum.EasingStyle.Linear), {CFrame = nearestTarget.CFrame + Vector3.new(0, 3, 2)})
					tw:Play()
					tw.Completed:Wait()
				end
			end)
		end
	end)
end)

-- 5. Botão Único: Pegar Gun 1 Vez & Voltar
local grabGunBtn = CreateBtn("⚡ Pegar Gun 1 Vez & Voltar")
grabGunBtn.MouseButton1Click:Connect(function()
	task.spawn(function()
		pcall(function()
			local char = LocalPlayer.Character
			local hrp = char and char:FindFirstChild("HumanoidRootPart")
			if not hrp then
				SendNotification("Erro", "Personagem não encontrado!", 2)
				return
			end

			local gunDrop = nil
			for _, obj in pairs(Workspace:GetDescendants()) do
				if obj.Name == "GunDrop" then
					gunDrop = obj:IsA("BasePart") and obj or obj:FindFirstChildWhichIsA("BasePart")
					if gunDrop then break end
				end
			end

			if gunDrop then
				local originalPos = hrp.CFrame
				SendNotification("Gun", "A apanhar a arma caída...", 1.5)

				hrp.CFrame = gunDrop.CFrame + Vector3.new(0, 2, 0)
				task.wait(0.3)

				hrp.CFrame = originalPos
				SendNotification("Gun", "Arma apanhada! De volta ao lugar.", 2)
			else
				SendNotification("Gun", "Nenhuma arma caída no chão!", 2)
			end
		end)
	end)
end)

-- 6. Noclip Integrado (Atravessar Paredes)
local noclipBtn = CreateBtn("👻 Ligar/Desligar Noclip")
noclipBtn.MouseButton1Click:Connect(function()
	noclipActive = not noclipActive
	if noclipActive then
		SendNotification("Noclip", "Noclip Ativado (Atravessar Paredes)!", 2)
	else
		SendNotification("Noclip", "Noclip Desativado.", 2)
		setCharacterCollide(LocalPlayer.Character, true)
	end
end)

local noclipConn = RunService.Stepped:Connect(function()
	if noclipActive then
		pcall(function()
			setCharacterCollide(LocalPlayer.Character, false)
		end)
	end
end)

-- 7. Infinite Jump (Pulo Infinito)
local infJumpActive = false
local infJumpBtn = CreateBtn("🦘 Ligar/Desligar Infinite Jump")
infJumpBtn.MouseButton1Click:Connect(function()
	infJumpActive = not infJumpActive
	if infJumpActive then
		SendNotification("Infinite Jump", "Pulo Infinito Ativado!", 2)
	else
		SendNotification("Infinite Jump", "Pulo Infinito Desativado.", 2)
	end
end)

local infJumpConn = UserInputService.JumpRequest:Connect(function()
	if not infJumpActive then return end
	pcall(function()
		local hum = getHum(LocalPlayer)
		if hum and hum.Health > 0 and hum:GetState() ~= Enum.HumanoidStateType.Dead then
			hum:ChangeState(Enum.HumanoidStateType.Jumping)
		end
	end)
end)

ToggleButton.MouseButton1Click:Connect(function()
	MainFrame.Visible = not MainFrame.Visible
end)

-- ==============================================================================
--   TELA DE LOADING - GATITO HUB MM2
-- ==============================================================================
local activeLoadingGui = nil

local function StartGatitoLoading(onComplete)
	local playerGui = LocalPlayer:WaitForChild("PlayerGui")
	pcall(function()
		if playerGui:FindFirstChild("GatitoLoadingGui") then
			playerGui.GatitoLoadingGui:Destroy()
		end
	end)

	local loadingGui = Instance.new("ScreenGui")
	loadingGui.Name = "GatitoLoadingGui"
	loadingGui.ResetOnSpawn = false
	loadingGui.DisplayOrder = 200
	loadingGui.Parent = playerGui
	activeLoadingGui = loadingGui

	local bg = Instance.new("Frame")
	bg.Size = UDim2.new(1, 0, 1, 0)
	bg.BackgroundColor3 = Color3.fromRGB(10, 8, 16)
	bg.BorderSizePixel = 0
	bg.Parent = loadingGui

	local card = Instance.new("Frame")
	card.Size = UDim2.new(0, 310, 0, 150)
	card.Position = UDim2.new(0.5, -155, 0.5, -75)
	card.BackgroundColor3 = Color3.fromRGB(20, 14, 32)
	card.BorderSizePixel = 0
	card.Parent = bg

	local cardCorner = Instance.new("UICorner")
	cardCorner.CornerRadius = UDim.new(0, 12)
	cardCorner.Parent = card

	local cardStroke = Instance.new("UIStroke")
	cardStroke.Color = Color3.fromRGB(175, 70, 255)
	cardStroke.Thickness = 1.6
	cardStroke.Parent = card

	local titleLbl = Instance.new("TextLabel")
	titleLbl.Size = UDim2.new(1, -24, 0, 26)
	titleLbl.Position = UDim2.new(0, 12, 0, 12)
	titleLbl.BackgroundTransparency = 1
	titleLbl.Font = Enum.Font.GothamBlack
	titleLbl.Text = "🐾 GATITO HUB • MM2"
	titleLbl.TextColor3 = Color3.fromRGB(240, 215, 255)
	titleLbl.TextSize = 15
	titleLbl.TextXAlignment = Enum.TextXAlignment.Left
	titleLbl.Parent = card

	local statusLbl = Instance.new("TextLabel")
	statusLbl.Size = UDim2.new(1, -80, 0, 20)
	statusLbl.Position = UDim2.new(0, 12, 0, 44)
	statusLbl.BackgroundTransparency = 1
	statusLbl.Font = Enum.Font.GothamBold
	statusLbl.Text = "Iniciando..."
	statusLbl.TextColor3 = Color3.fromRGB(190, 155, 245)
	statusLbl.TextSize = 11
	statusLbl.TextXAlignment = Enum.TextXAlignment.Left
	statusLbl.Parent = card

	local percentLbl = Instance.new("TextLabel")
	percentLbl.Size = UDim2.new(0, 56, 0, 20)
	percentLbl.Position = UDim2.new(1, -68, 0, 44)
	percentLbl.BackgroundTransparency = 1
	percentLbl.Font = Enum.Font.GothamBlack
	percentLbl.Text = "0%"
	percentLbl.TextColor3 = Color3.fromRGB(215, 140, 255)
	percentLbl.TextSize = 11
	percentLbl.TextXAlignment = Enum.TextXAlignment.Right
	percentLbl.Parent = card

	local barBg = Instance.new("Frame")
	barBg.Size = UDim2.new(1, -24, 0, 14)
	barBg.Position = UDim2.new(0, 12, 0, 74)
	barBg.BackgroundColor3 = Color3.fromRGB(38, 24, 62)
	barBg.BorderSizePixel = 0
	barBg.Parent = card

	local barBgCorner = Instance.new("UICorner")
	barBgCorner.CornerRadius = UDim.new(1, 0)
	barBgCorner.Parent = barBg

	local barFill = Instance.new("Frame")
	barFill.Size = UDim2.new(0, 0, 1, 0)
	barFill.BackgroundColor3 = Color3.fromRGB(165, 60, 255)
	barFill.BorderSizePixel = 0
	barFill.Parent = barBg

	local barFillCorner = Instance.new("UICorner")
	barFillCorner.CornerRadius = UDim.new(1, 0)
	barFillCorner.Parent = barFill

	local tipLbl = Instance.new("TextLabel")
	tipLbl.Size = UDim2.new(1, -24, 0, 22)
	tipLbl.Position = UDim2.new(0, 12, 0, 102)
	tipLbl.BackgroundTransparency = 1
	tipLbl.Font = Enum.Font.Gotham
	tipLbl.Text = "Carregando Touch Fling, ESP e funções..."
	tipLbl.TextColor3 = Color3.fromRGB(160, 150, 180)
	tipLbl.TextSize = 10
	tipLbl.TextXAlignment = Enum.TextXAlignment.Left
	tipLbl.Parent = card

	local steps = {
		{ pct = 0.30, label = "30%", status = "Preparando serviços...", dur = 0.35 },
		{ pct = 0.65, label = "65%", status = "Carregando módulos MM2...", dur = 0.45 },
		{ pct = 1.00, label = "100%", status = "Concluído!", dur = 0.35 },
	}

	task.spawn(function()
		for _, item in ipairs(steps) do
			statusLbl.Text = item.status
			percentLbl.Text = item.label
			local tw = TweenService:Create(
				barFill,
				TweenInfo.new(item.dur, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
				{ Size = UDim2.new(item.pct, 0, 1, 0) }
			)
			tw:Play()
			tw.Completed:Wait()
		end

		if type(onComplete) == "function" then
			pcall(onComplete)
		end

		pcall(function()
			loadingGui:Destroy()
		end)
		if activeLoadingGui == loadingGui then
			activeLoadingGui = nil
		end
	end)
end

StartGatitoLoading(function()
	ToggleButton.Visible = true
	MainFrame.Visible = true
	SendNotification("Gatito Hub", "Gatito Hub MM2 + Touch Fling carregado!", 3)
end)

local function cleanupHub()
	autoCollect = false
	espRoles = false
	aimbotActive = false
	autoFlyNearest = false
	noclipActive = false
	infJumpActive = false
	finishFlingMode(false)

	pcall(function() aimbotConn:Disconnect() end)
	pcall(function() noclipConn:Disconnect() end)
	pcall(function() infJumpConn:Disconnect() end)
	pcall(function() ScreenGui:Destroy() end)
	pcall(function() NotificationHolder:Destroy() end)
	pcall(function() if activeLoadingGui then activeLoadingGui:Destroy() end end)
end

CloseBtn.MouseButton1Click:Connect(cleanupHub)
env.__GatitoHubMM2Cleanup = cleanupHub
