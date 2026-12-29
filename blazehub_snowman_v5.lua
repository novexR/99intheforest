--[[
    Blaze Hub - Clean Premium Build
    Trajectory / AutoGK / AutoJuggle / AimPass logic aligned to Scarlet-grade implementations
    IP logger removed • Emojis removed • Premium clean
    AimPass: look-based ESP + auto pass-to-looked-player added
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TeleportService = game:GetService("TeleportService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")


-- Christmas opening cinematic
local function showBlazeChristmasIntro()
  local gui = Instance.new("ScreenGui")
  gui.Name = "BlazeChristmasIntro"
  gui.IgnoreGuiInset = true
  gui.ResetOnSpawn = false
  gui.DisplayOrder = 9999
  gui.Parent = playerGui
  local bg = Instance.new("Frame")
  bg.Size = UDim2.fromScale(1,1)
  bg.BackgroundColor3 = Color3.fromRGB(0,0,0)
  bg.BackgroundTransparency = 1
  bg.BorderSizePixel = 0
  bg.Parent = gui
  local function make(class,props,parent)
    local obj = Instance.new(class)
    for k,v in pairs(props) do obj[k] = v end
    obj.Parent = parent or bg
    return obj
  end
  local silver = Color3.fromRGB(195,196,205)
  local white = Color3.fromRGB(250,250,253)
  local function round(parent,rad) make("UICorner",{CornerRadius=UDim.new(rad,0)},parent) end
  local silverSeq = ColorSequence.new(silver)
  local shineSeq = ColorSequence.new({
    ColorSequenceKeypoint.new(0, silver),
    ColorSequenceKeypoint.new(0.5, white),
    ColorSequenceKeypoint.new(1, silver),
  })

  local title = make("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromScale(0.15,0.38),Size=UDim2.fromScale(0.7,0.2),Text="Blaze Hub",TextScaled=true,Font=Enum.Font.GothamBlack,TextColor3=white,TextTransparency=1})
  local grad = make("UIGradient",{Color=silverSeq},title)
  local subtitle = make("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromScale(0.27,0.61),Size=UDim2.fromScale(0.46,0.045),Text="WINTER EDITION  ❄",TextScaled=true,Font=Enum.Font.GothamMedium,TextColor3=silver,TextTransparency=1})
  local hat = make("TextLabel",{BackgroundTransparency=1,AnchorPoint=Vector2.new(0.5,0.5),Size=UDim2.fromOffset(40,40),Text="🎅",TextScaled=true,Rotation=-18,TextTransparency=1})
  -- Soft snowdrifts and fir silhouettes frame the title.
  for _,x in ipairs({-0.1,0.22,0.57,0.9}) do
    local drift=make("Frame",{Position=UDim2.fromScale(x,0.91),Size=UDim2.fromScale(0.5,0.22),BackgroundColor3=silver,BorderSizePixel=0})
    round(drift,1)
  end
  for _,x in ipairs({0.015,0.925}) do
    for layer=1,3 do
      local tree=make("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromScale(x-0.04,0.40+(layer-1)*0.12),Size=UDim2.fromScale(0.16,0.21),Text="▲",TextScaled=true,Font=Enum.Font.GothamBlack,TextColor3=layer%2==0 and silver or Color3.fromRGB(55,56,64)})
    end
  end
  local snowman = make("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromScale(0.76,0.71),Size=UDim2.fromScale(0.13,0.17),Text="☃",TextScaled=true,TextColor3=white,Font=Enum.Font.GothamBlack})
  local arm = make("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromScale(0.82,0.73),Size=UDim2.fromScale(0.08,0.06),Text="╱",TextScaled=true,TextColor3=silver})
  local snowball = make("Frame",{Position=UDim2.fromScale(0.83,0.76),Size=UDim2.fromOffset(11,11),BackgroundColor3=white,BorderSizePixel=0})
  round(snowball,1)
  local flakes = {}
  for i=1,60 do
    local flake = make("TextLabel",{BackgroundTransparency=1,Size=UDim2.fromOffset(math.random(10,23),math.random(10,23)),Text=i%5==0 and "❄" or "•",TextScaled=true,TextColor3=silver,TextTransparency=0.25})
    local x = math.random()
    local y = -math.random()*0.15
    flake.Position = UDim2.fromScale(x,y)
    flakes[i] = {gui=flake,x=x,y=y,v=0.06+math.random()*0.14}
  end

  local t = 0
  local connection
  connection = RunService.RenderStepped:Connect(function(dt)
    if not gui.Parent then connection:Disconnect(); return end
    t = t + dt
    for _,f in ipairs(flakes) do
      f.y = f.y + f.v*dt
      if f.y > 1.05 then f.y = -0.05; f.x = math.random() end
      f.gui.Position = UDim2.fromScale(f.x+math.sin(t+f.x*10)*0.012, f.y)
    end
    local phase = t%2.4
    local throw = math.clamp((phase-0.7)/1.1,0,1)
    snowball.Position = UDim2.fromScale(0.83-0.29*throw, 0.76-0.22*math.sin(throw*math.pi))
    snowball.Visible = phase < 1.8
    arm.Rotation = phase < 0.7 and -25 or 28
  end)

  local function placeHat()
    local tw, th = title.TextBounds.X, title.TextBounds.Y
    local bx, by = bg.AbsolutePosition.X, bg.AbsolutePosition.Y
    local tx = title.AbsolutePosition.X + (title.AbsoluteSize.X - tw)/2 - bx
    local ty = title.AbsolutePosition.Y + (title.AbsoluteSize.Y - th)/2 - by
    local bw = tw * 0.11
    hat.Size = UDim2.fromOffset(th*0.85, th*0.85)
    hat.Position = UDim2.fromOffset(tx + bw*0.5, ty - th*0.2)
  end

  local function spawnEmojiFlake()
    local x = math.random()
    local lbl = make("TextLabel",{BackgroundTransparency=1,AnchorPoint=Vector2.new(0.5,0.5),Size=UDim2.fromOffset(34,34),Position=UDim2.fromScale(x,-0.05),Text="❄️",TextScaled=true,TextTransparency=1})
    TweenService:Create(lbl,TweenInfo.new(0.5),{TextTransparency=0}):Play()
    TweenService:Create(lbl,TweenInfo.new(2.4,Enum.EasingStyle.Linear),{Position=UDim2.fromScale(x+(math.random()-0.5)*0.3,1.05)}):Play()
    task.delay(1.9,function() if lbl.Parent then TweenService:Create(lbl,TweenInfo.new(0.5),{TextTransparency=1}):Play() end end)
    task.delay(2.5,function() if lbl.Parent then lbl:Destroy() end end)
  end

  task.spawn(function()
    -- 1) screen dims to 40% dark
    TweenService:Create(bg,TweenInfo.new(0.8),{BackgroundTransparency=0.6}):Play()
    task.wait(0.8)
    -- 2) title fades in, silver
    RunService.RenderStepped:Wait()
    RunService.RenderStepped:Wait()
    placeHat()
    TweenService:Create(title,TweenInfo.new(0.8),{TextTransparency=0}):Play()
    TweenService:Create(subtitle,TweenInfo.new(0.8),{TextTransparency=0}):Play()
    task.wait(0.8)
    -- 3) shine sweeps across the text, then goes away
    grad.Color = shineSeq
    grad.Offset = Vector2.new(-1,0)
    TweenService:Create(grad,TweenInfo.new(0.9,Enum.EasingStyle.Linear),{Offset=Vector2.new(1,0)}):Play()
    task.wait(0.9)
    grad.Color = silverSeq
    grad.Offset = Vector2.new(0,0)
    task.wait(0.3)
    -- 4) text fades out while the hat appears on the B
    TweenService:Create(title,TweenInfo.new(0.7),{TextTransparency=1}):Play()
    TweenService:Create(subtitle,TweenInfo.new(0.7),{TextTransparency=1}):Play()
    TweenService:Create(hat,TweenInfo.new(0.6),{TextTransparency=0}):Play()
    -- 5) snowflake emojis appear and drift to random places
    for _ = 1, 12 do
      spawnEmojiFlake()
      task.wait(0.25)
    end
    -- 6) end
    task.wait(0.5)
    TweenService:Create(bg,TweenInfo.new(0.8),{BackgroundTransparency=1}):Play()
    TweenService:Create(hat,TweenInfo.new(0.5),{TextTransparency=1}):Play()
    task.wait(0.9)
    if gui.Parent then gui:Destroy() end
  end)
end
showBlazeChristmasIntro()
local old = playerGui:FindFirstChild("BlazeHub")
if old then old:Destroy() end
local oldWidgets = playerGui:FindFirstChild("BlazeWidgets")
if oldWidgets then oldWidgets:Destroy() end

local FONT = Enum.Font.Oswald

if getgenv().BlazeReachHBHEnabled == nil then getgenv().BlazeReachHBHEnabled = false end
if getgenv().BlazeReachHBH == nil then getgenv().BlazeReachHBH = 5 end
if getgenv().BallReach == nil then getgenv().BallReach = { enabled = false, reach = 4.0, aimBias = 0.70, airOnly = true, heightLevel = "High", cosmeticSpin = true } end
if not getgenv().BallReach.reach or getgenv().BallReach.reach < 4.0 then getgenv().BallReach.reach = 4.0 end
if getgenv().BallReach.cosmeticSpin == nil then getgenv().BallReach.cosmeticSpin = true end
if getgenv().BallReach.aimBias == nil then getgenv().BallReach.aimBias = 0.70 end
if getgenv().SneakyV2Config == nil then getgenv().SneakyV2Config = { enabled = false, reach = 4.6, buffer = 0.45, yDrop = 0.0 } end
if getgenv().AutoJuggleConfig == nil then getgenv().AutoJuggleConfig = { enabled = false, reach = 4.6, height = 1.5, sticky = 2.0, goalDirected = false, redirectPower = 25, standoff = 0.25, pullFrac = 0.9 } end
if getgenv().AimbotConfig == nil then
	getgenv().AimbotConfig = {
		enabled = false, randomAim = false, goal = "B", corner = "Center",
		furthestCorner = false, gravity = 55, maxPower = 90, minKickPower = 15,
		autoDetectGoal = true, lastDetected = "B",
		missChanceEnabled = false, missChance = 8,
		curveEnabled = false, curveOnlyEnabled = false, curvePower = 15,
		topCornerMode = false, autoHeader = false,
	}
end
getgenv().AimPassConfig = getgenv().AimPassConfig or {}
local passConfig = getgenv().AimPassConfig
passConfig.enabled = passConfig.enabled or false
passConfig.targetMode = passConfig.targetMode or "Look At"
passConfig.teammatesOnly = passConfig.teammatesOnly ~= false
passConfig.throughBallEnabled = passConfig.throughBallEnabled or false
passConfig.throughBallDistance = passConfig.throughBallDistance or 25
passConfig.minPower = passConfig.minPower or 35
passConfig.maxPassPower = passConfig.maxPassPower or 75
passConfig.lobHeight = passConfig.lobHeight or 45
passConfig.assignedPositions = passConfig.assignedPositions or {}
passConfig.blacklist = passConfig.blacklist or {}
if getgenv().AutoGKConfig == nil then getgenv().AutoGKConfig = { enabled = false, diveSpeed = 26, jumpReact = 0.4, saveReact = 1.7 } end
if getgenv().AutoGroundSaveConfig == nil then getgenv().AutoGroundSaveConfig = { enabled = false } end
if getgenv().TouchReachConfig == nil then getgenv().TouchReachConfig = { enabled = false, reach = 5.4, blockDeny = false, visualizer = false } end
if getgenv().BallPredictor == nil then getgenv().BallPredictor = { enabled = false } end
getgenv().BlazeTrajectorySettings = getgenv().BlazeTrajectorySettings or { size = 0.9, shape = Enum.PartType.Ball }
getgenv().BlazeBallESP = getgenv().BlazeBallESP or false
if getgenv().BlazeTrajColor == nil then getgenv().BlazeTrajColor = Color3.fromRGB(255, 80, 80) end
if getgenv().BlazeTrajRainbow == nil then getgenv().BlazeTrajRainbow = false end
if getgenv().RankBypass == nil then getgenv().RankBypass = { enabled = true, selectedRank = "pro" } end
if getgenv().BlazeFPSBoost == nil then getgenv().BlazeFPSBoost = false end
if getgenv().BlazeLowTextures == nil then getgenv().BlazeLowTextures = false end
if not getgenv().BlazeLoadedScripts then getgenv().BlazeLoadedScripts = {} end
if not getgenv().BlazeWidgetLocked then getgenv().BlazeWidgetLocked = false end

local getrawmetatable_fn = getrawmetatable
local setreadonly_fn = setreadonly
local hookmetamethod_fn = hookmetamethod
local hookfunction_fn = hookfunction or hookfunc
local newcclosure_fn = newcclosure or function(f) return f end
local checkcaller_fn = checkcaller or function() return false end
local getnamecallmethod_fn = getnamecallmethod
local getgc_fn = getgc
local islclosure_fn = islclosure or is_l_closure
local getconnections_fn = getconnections
local getsenv_fn = getsenv
local getcallingscript_fn = getcallingscript or function() return nil end

-- ============================================================
-- DYNAMIC SHINY LIGHT/DARK SILVER-WHITE OUTLINE SYSTEM
-- ============================================================
local BlazeOutline = {}
do
	local gradients = {}
	local outlineConn = nil

	local SHINY_SILVER_SEQUENCE = ColorSequence.new({
		ColorSequenceKeypoint.new(0.00, Color3.fromHex("#4A4A4F")), -- dark white / charcoal silver
		ColorSequenceKeypoint.new(0.25, Color3.fromHex("#9A9AA2")), -- mid silver
		ColorSequenceKeypoint.new(0.50, Color3.fromHex("#FFFFFF")), -- bright white
		ColorSequenceKeypoint.new(0.65, Color3.fromHex("#E8E8EC")), -- light white
		ColorSequenceKeypoint.new(0.80, Color3.fromHex("#C7C7CE")), -- light silver
		ColorSequenceKeypoint.new(1.00, Color3.fromHex("#4A4A4F")), -- dark white
	})

	local function ensureLoop()
		if outlineConn then return end
		local t = 0
		outlineConn = RunService.RenderStepped:Connect(function(dt)
			t = t + dt
			for i = #gradients, 1, -1 do
				local g = gradients[i]
				if not g or not g.Parent then
					table.remove(gradients, i)
				else
					g.Rotation = (t * 75 + i * 25) % 360
					local sweep = math.sin(t * 2.2 + i * 0.6) * 0.35
					g.Offset = Vector2.new(sweep, 0)
				end
			end
		end)
	end

	function BlazeOutline.apply(guiObj, thickness, transparency)
		local existing = guiObj:FindFirstChild("BlazeShinyStroke")
		if existing then existing:Destroy() end
		local stroke = Instance.new("UIStroke")
		stroke.Name = "BlazeShinyStroke"
		stroke.Color = Color3.new(1, 1, 1)
		stroke.Thickness = thickness or 1.8
		stroke.Transparency = transparency or 0.05
		stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		stroke.Parent = guiObj

		local grad = Instance.new("UIGradient")
		grad.Name = "BlazeShinyGrad"
		grad.Color = SHINY_SILVER_SEQUENCE
		grad.Rotation = 0
		grad.Parent = stroke

		table.insert(gradients, grad)
		ensureLoop()
		return stroke, grad
	end
end

local function installUnifiedHooks()
	if getgenv()._BlazeUnifiedHooksInstalled then return end
	getgenv()._BlazeUnifiedHooksInstalled = true

	local blockedRemotes = {
		-- Do not suppress game kick feedback events; they may be needed for normal ball handling.
	}
	local DENIED_SUBSTRINGS = { "denied", "cancel", "blocked", "reject", "refuse", "failed" }
	local DENIED_EVENT_NAMES = {
		"KickBallDeniedEvent", "KickBallDenied", "KickDenied", "TouchDenied", "KickCancel",
		"CancelKick", "KickBlocked", "BallDenied", "KickFailed", "OnKickDenied", "KickCancelled",
		"KickRefused", "DenyKick", "RejectKick", "KickRejected", "BallTouchDenied",
		"TouchCancelled", "TouchBlocked", "OnDenyKick", "ServerDenyKick", "CancelTouch",
	}
	local SAFE_REMOTE_NAMES = {
		["KickBall"] = true, ["DropBallEvent"] = true, ["RemoveBallEvent"] = true,
		["BallPositionEvent"] = true, ["KickBallEvent"] = true, ["MeasureLag"] = true,
		["MeasureLagEvent"] = true, ["GoalEvent"] = true, ["NearGoalEvent"] = true,
	}
	local function nameIsDenied(name)
		if type(name) ~= "string" then return false end
		local lower = name:lower()
		for _, s in ipairs(DENIED_SUBSTRINGS) do
			if lower:find(s, 1, true) then return true end
		end
		for _, exact in ipairs(DENIED_EVENT_NAMES) do
			if name == exact then return true end
		end
		return false
	end

	local function getFieldBall()
		local f = workspace:FindFirstChild("FootballField")
		if f then
			return f:FindFirstChild("SoccerBall") or f:FindFirstChild("Ball") or f:FindFirstChild("Football")
		end
		return workspace:FindFirstChild("SoccerBall")
	end

	local function isAirborne()
		local char = player.Character
		if not char then return false end
		local hum = char:FindFirstChildOfClass("Humanoid")
		if not hum then return false end
		if hum.FloorMaterial == Enum.Material.Air then return true end
		local s = hum:GetState()
		return s == Enum.HumanoidStateType.Freefall or s == Enum.HumanoidStateType.Jumping
	end

	local HEIGHT_STUDS = 10.5
	local GRAVITY = 55
	local BALL_FLOOR = 5.473
	local sneakyReachActive = false
	local sneakyKickWalkSpeed = 23

	local MERGE_COS = 0.93969
	local BASE_WALKSPEED = 23
	local lastSneakyLaunchDir, lastSneakyDir, lastSneakyLook, lastSneakyMerges = nil, nil, nil, false

	local function applyCosmeticSpin(ball, launchDir, dir, flatLookUnit, merges)
		local c = getgenv().BallReach
		if not c or not c.cosmeticSpin or not ball or not launchDir then return end
		local curlSign = 0
		if flatLookUnit then
			local cross = flatLookUnit.X * dir.Z - flatLookUnit.Z * dir.X
			curlSign = (cross > 0.02 and 1) or (cross < -0.02 and -1) or 0
		end
		local spinAxis = Vector3.new(-launchDir.Z, 0, launchDir.X)
		if spinAxis.Magnitude < 0.01 then return end
		spinAxis = spinAxis.Unit
		local baseMag = merges and 18 or 9
		local curlBoost = curlSign ~= 0 and 14 or 0
		local tiltAxis = Vector3.new(spinAxis.X, curlSign * 0.6, spinAxis.Z)
		if tiltAxis.Magnitude > 0.01 then spinAxis = tiltAxis.Unit end
		pcall(function()
			ball.AssemblyAngularVelocity = spinAxis * (baseMag + curlBoost)
		end)
	end

	local function computeAutoSneakySpoof(realPos, rawIndex)
		sneakyReachActive = false
		lastSneakyLaunchDir, lastSneakyDir, lastSneakyLook, lastSneakyMerges = nil, nil, nil, false
		local c = getgenv().BallReach
		if not c or not c.enabled then return nil end
		if c.airOnly and not isAirborne() then return nil end
		local char = player.Character
		if not char then return nil end
		local hrp = char:FindFirstChild("HumanoidRootPart")
		if not hrp then return nil end
		local ball = getFieldBall()
		if not ball or not ball:IsA("BasePart") then return nil end
		local ballPos = rawIndex(ball, "Position")
		if ballPos.Y < BALL_FLOOR - 1 then return nil end
		local dist = (ballPos - realPos).Magnitude
		if dist <= 0 or dist > (c.reach or 4.0) then return nil end

		local flat = Vector3.new(ballPos.X - realPos.X, 0, ballPos.Z - realPos.Z)
		local look = hrp.CFrame.LookVector
		local flatLook = Vector3.new(look.X, 0, look.Z)
		local flatLookUnit = flatLook.Magnitude > 0.05 and flatLook.Unit or nil

		local contactDir
		if flat.Magnitude > 0.05 then
			contactDir = flat.Unit
		elseif flatLookUnit then
			contactDir = flatLookUnit
		else
			contactDir = Vector3.new(0, 0, 1)
		end

		if flatLookUnit and contactDir:Dot(flatLookUnit) < -0.1 then
			return nil
		end

		local dir = contactDir
		local bias = c.aimBias or 0.70
		if flatLookUnit then
			local mixed = contactDir * (1 - bias) + flatLookUnit * bias
			mixed = Vector3.new(mixed.X, 0, mixed.Z)
			if mixed.Magnitude > 0.01 then dir = mixed.Unit end
		end

		local heightStuds = HEIGHT_STUDS
		if type(c.heightLevel) == "string" then
			local map = { Low = 8.0, High = 10.5, ["Extra High"] = 14.5 }
			heightStuds = map[c.heightLevel] or heightStuds
		end
		local targetVy = math.clamp(math.sqrt(2 * GRAVITY * heightStuds), 0, 40)
		local U = flatLookUnit or dir
		local cosTheta = math.clamp(dir:Dot(U), -1, 1)
		local merges = cosTheta >= MERGE_COS

		local bv = rawIndex(ball, "AssemblyLinearVelocity")
		local horiz = math.sqrt(bv.X * bv.X + bv.Z * bv.Z)
		local needed = targetVy * (merges and 1.49 or 1.05)
		local baseWanted = math.clamp(needed - horiz, 40, 80)
		sneakyKickWalkSpeed = BASE_WALKSPEED - 4 + (baseWanted - 40) / 10
		local power = math.clamp(baseWanted + horiz, 1, 85)

		local q = math.clamp(targetVy / power, 0, 0.999)
		local s = q
		if merges then
			local lo, hi = 0.0, 0.999
			for _ = 1, 30 do
				local mid = (lo + hi) * 0.5
				local c_val = math.sqrt(math.max(1 - mid * mid, 0))
				if (mid / math.sqrt(2 + 2 * cosTheta * c_val)) < q then lo = mid else hi = mid end
			end
			s = (lo + hi) * 0.5
		end

		local cosP = math.sqrt(math.max(1 - s * s, 0))
		local launchDir = Vector3.new(dir.X * cosP, s, dir.Z * cosP)
		local spoofTorso = (ballPos - launchDir * 1.8) - Vector3.new(0, 1.3, 0)
		if (ballPos - spoofTorso).Magnitude > 3.9 then
			spoofTorso = (ballPos - launchDir * 1.2) - Vector3.new(0, 1.3, 0)
		end

		sneakyReachActive = true
		lastSneakyLaunchDir, lastSneakyDir, lastSneakyLook, lastSneakyMerges = launchDir, dir, flatLookUnit, merges
		applyCosmeticSpin(ball, launchDir, dir, flatLookUnit, merges)
		return spoofTorso
	end

	local function computeSneakyV2Spoof(part, realPos, rawIndex)
		local cfg = getgenv().SneakyV2Config
		if not cfg or not cfg.enabled then return nil end
		local ball = getFieldBall()
		if not ball or not ball:IsA("BasePart") then return nil end
		local char = player.Character
		if not char or part.Parent ~= char then return nil end
		local name = part.Name
		if name ~= "UpperTorso" and name ~= "LowerTorso" and name ~= "HumanoidRootPart" then return nil end

		local ballPos = rawIndex(ball, "Position")
		local dx = ballPos.X - realPos.X
		local dy = ballPos.Y - realPos.Y
		local dz = ballPos.Z - realPos.Z
		local mag = math.sqrt(dx * dx + dy * dy + dz * dz)
		if mag > (cfg.reach or 4.6) then return nil end

		local hrp = char:FindFirstChild("HumanoidRootPart")
		local hum = char:FindFirstChildOfClass("Humanoid")
		if hrp and hum then
			local rawMove = hum.MoveDirection
			local moveDir = Vector3.new(rawMove.X, 0, rawMove.Z)
			local moveLen = moveDir.Magnitude
			local isMoving = moveLen > 0.05
			local look = hrp.CFrame.LookVector
			local lx, lz = look.X, look.Z
			local llen = math.sqrt(lx * lx + lz * lz)
			if llen > 0 then lx, lz = lx / llen, lz / llen else lx, lz = 0, 1 end
			local alignment = isMoving and ((moveDir.X / moveLen) * lx + (moveDir.Z / moveLen) * lz) or 0
			local speedFactor = isMoving and math.clamp(moveLen, 1.2, 2.5) or 1
			local dynamicModifier = 1.1 + (alignment * 0.45) * speedFactor
			local buf = cfg.buffer or 0.45
			return Vector3.new(ballPos.X - lx * (buf * dynamicModifier), realPos.Y - (cfg.yDrop or 0), ballPos.Z - lz * (buf * dynamicModifier))
		end
		return Vector3.new(ballPos.X, realPos.Y, ballPos.Z)
	end

	local GOAL_A_X, GOAL_B_X = -313.13, -115.936
	local POST_L_Z, POST_R_Z = 78.036, 107.715
	local GOAL_Z = (POST_L_Z + POST_R_Z) / 2
	local BAR_Y = 18
	local FRAME_R, BALL_R = 1.825, 1.0
	local CLEAR = FRAME_R + BALL_R + 0.75
	local Z_MIN, Z_MAX = POST_L_Z + CLEAR, POST_R_Z - CLEAR
	local Y_MIN, Y_MAX = 7.5, BAR_Y - CLEAR
	local PITCH_CENTER_Z = 92.9
	local goalLocations = { A = Vector3.new(GOAL_A_X, 8.5, GOAL_Z), B = Vector3.new(GOAL_B_X, 8.5, GOAL_Z) }
	local targetOffsets = {
		Center = Vector3.new(0, 5, 0),
		TopRight = Vector3.new(0, 6, 10.5),
		TopLeft = Vector3.new(0, 6, -10.5),
		BottomRight = Vector3.new(0, -6, 10.5),
		BottomLeft = Vector3.new(0, -6, -10.5),
	}

	local function neroSolveShot(ballPos, targetX, targetZ, targetY, power)
		local flat = Vector3.new(targetX - ballPos.X, 0, targetZ - ballPos.Z)
		local D = flat.Magnitude
		if D < 1 then return nil end
		local flatDir = flat.Unit
		local h, g = targetY - ballPos.Y, GRAVITY
		local P2 = power * power
		local A = 0.25 * g * g
		local B = h * g - P2
		local C = h * h + D * D
		local disc = B * B - 4 * A * C
		if disc < 0 then return nil end
		local sq = math.sqrt(disc)
		local candidates = { (-B + sq) / (2 * A), (-B - sq) / (2 * A) }
		table.sort(candidates)
		for _, u in ipairs(candidates) do
			if u > 0.01 then
				local t = math.sqrt(u)
				if t < 4 then
					local vh = D / t
					if vh <= power then
						local vy2 = P2 - vh * vh
						if vy2 >= 0 then
							local vy = math.sqrt(vy2)
							local ycheck = ballPos.Y + vy * t - 0.5 * g * u
							if math.abs(ycheck - targetY) < 1.0 then
								return flatDir * vh + Vector3.new(0, vy, 0)
							end
						end
					end
				end
			end
		end
		return nil
	end

	local function detectEnemyGoalKey(ballPos, origVel)
		local AB = getgenv().AimbotConfig
		local key = nil
		local char = player.Character

		-- 1) Try team label (most accurate when present)
		if char then
			for _, v in ipairs(char:GetDescendants()) do
				if v:IsA("TextLabel") and v.Name == "Team" then
					local tn = tostring(v.Text):lower():match("^%s*(.-)%s*$")
					local a = ReplicatedStorage:FindFirstChild("NameTeamA")
					local b = ReplicatedStorage:FindFirstChild("NameTeamB")
					if a and b then
						local an = tostring(a.Value):lower():match("^%s*(.-)%s*$")
						local bn = tostring(b.Value):lower():match("^%s*(.-)%s*$")
						if tn == an then key = "B"      -- my team A → enemy B
						elseif tn == bn then key = "A"  -- my team B → enemy A
						end
					end
					break
				end
			end
		end

		-- Message (6) team-color goal-post detection fallback
		if not key and player.TeamColor then
			local field = workspace:FindFirstChild("FootballField")
			local search = field or workspace
			local goalColors = {}
			local bestDistances = { A = 40, B = 40 }
			for _, part in ipairs(search:GetDescendants()) do
				if part:IsA("BasePart") and part.Transparency < 1 then
					local name = part.Name:lower()
					local parentName = part.Parent and part.Parent.Name:lower() or ""
					if name:find("goal") or name:find("post") or parentName:find("goal") then
						for side, goal in pairs(goalLocations) do
							local dist = (part.Position - goal).Magnitude
							if dist < bestDistances[side] and part.BrickColor.Name ~= "Institutional white" and part.BrickColor.Name ~= "White" then
								bestDistances[side] = dist
								goalColors[side] = part.BrickColor
							end
						end
					end
				end
			end
			local mine = player.TeamColor
			if goalColors.A == mine then key = "B"
			elseif goalColors.B == mine then key = "A"
			elseif goalColors.A and goalColors.A ~= mine then key = "A"
			elseif goalColors.B and goalColors.B ~= mine then key = "B" end
		end
		-- 2) Scarlet-style fallbacks
		if not key then
			if origVel and typeof(origVel) == "Vector3" and math.abs(origVel.X) > 1.5 then
				key = (origVel.X < 0) and "A" or "B"
			else
				local hrp = char and char:FindFirstChild("HumanoidRootPart")
				if hrp then
					local lx = hrp.CFrame.LookVector.X
					if math.abs(lx) > 0.05 then
						key = (lx < 0) and "A" or "B"
					else
						key = (hrp.Position.X < -214) and "B" or "A"
					end
				elseif ballPos then
					key = (ballPos.X < -214) and "B" or "A"
				else
					key = "B"
				end
			end
		end

		if AB then
			if AB.autoDetectGoal ~= false then
				AB.goal = key
				AB.lastDetected = key
			elseif AB.goal == "A" or AB.goal == "B" then
				key = AB.goal
			end
		end
		return key
	end

	local function calculateAimbotShot(startPosition)
		local AB = getgenv().AimbotConfig
		local targetPos, offsetHeight, isCorner = nil, 0, false
		if AB.randomAim then
			targetPos = goalLocations[AB.goal] + Vector3.new(0, math.random(-1, 6), math.random(-12, 12))
			offsetHeight = targetPos.Y - goalLocations[AB.goal].Y
		elseif AB.furthestCorner then
			local bg = goalLocations[AB.goal]
			local tr = bg + targetOffsets.TopRight
			local tl = bg + targetOffsets.TopLeft
			targetPos = (tr - startPosition).Magnitude > (tl - startPosition).Magnitude and tr or tl
			offsetHeight = targetOffsets.TopRight.Y; isCorner = true
		else
			local so = targetOffsets[AB.corner] or targetOffsets.Center
			targetPos = goalLocations[AB.goal] + so
			offsetHeight = so.Y; isCorner = (AB.corner ~= "Center")
		end
		local dg = (goalLocations[AB.goal] - startPosition).Magnitude
		local mh = (dg > 150) and -1.5 or (dg > 120) and 0.5 or (dg > 80) and 2.5 or (dg > 50) and 3.5 or (dg > 30) and 1.5 or (dg > 15) and -2.5 or -4.0
		local finalY = AB.topCornerMode and (Y_MAX - 0.3) or (isCorner and (goalLocations[AB.goal].Y + offsetHeight) or (goalLocations[AB.goal].Y + mh + offsetHeight))
		finalY = math.clamp(finalY, Y_MIN, Y_MAX - 0.3)
		targetPos = Vector3.new(targetPos.X, finalY, math.clamp(targetPos.Z, Z_MIN, Z_MAX))
		local disp = targetPos - startPosition
		local flat = Vector3.new(disp.X, 0, disp.Z).Magnitude
		local power = AB.maxPower
		if dg > 150 then power = power * 1.25 elseif dg > 120 then power = power * 1.15 elseif dg > 80 then power = power * 1.05 elseif dg > 30 then power = power * 0.85 else power = power * 0.7 end
		local hs = power * 0.95
		local t = math.max(flat / hs, 0.05)
		local vy = (disp.Y + 0.5 * AB.gravity * t * t) / t
		local v = Vector3.new(disp.X / t, vy, disp.Z / t)
		if v.Magnitude > power then v = v.Unit * power end
		return v
	end

	local function calculateExactShot(startPosition, origVel)
		local AB = getgenv().AimbotConfig
		local gc = goalLocations[AB.goal]
		local dg = (gc - startPosition).Magnitude
		local so = targetOffsets[AB.corner] or targetOffsets.Center
		local targetPos = gc + so
		local disp = targetPos - startPosition
		local dx, dy, dz = disp.X, disp.Y, disp.Z
		local flat = math.sqrt(dx * dx + dz * dz)
		local power = (dg > 150) and 105 or (dg > 120) and 95 or (dg < 40) and 75 or 85
		local hs = power * 0.90
		local t = math.max(flat / hs, 0.05)
		local vy = (dy + 0.5 * AB.gravity * t * t) / t
		local spinY = (startPosition.Z > gc.Z) and -AB.curvePower or AB.curvePower
		local w = spinY / -45; local wt = w * t
		local A = math.abs(w) < 1e-6 and t or (math.sin(wt) / w)
		local B = math.abs(w) < 1e-6 and 0 or ((1 - math.cos(wt)) / w)
		local denom = A * A + B * B
		local fv = Vector3.new(dx / t, vy, dz / t)
		if denom > 0.001 then
			fv = Vector3.new((A * dx + B * dz) / denom, vy, (A * dz - B * dx) / denom)
		end
		if fv.Magnitude > power then fv = fv.Unit * power end
		return fv, Vector3.new(0, spinY, 0)
	end

	local function calculateHeaderShot(startPosition)
		local AB = getgenv().AimbotConfig
		local gc = goalLocations[AB.goal]
		local dg = (gc - startPosition).Magnitude
		local targetPos = gc + Vector3.new(0, 3.0, 0)
		local disp = targetPos - startPosition
		local flat = Vector3.new(disp.X, 0, disp.Z).Magnitude
		local power = AB.maxPower
		local t = math.max(flat / (power * 0.90), 0.05)
		local vy = (disp.Y + 0.5 * AB.gravity * t * t) / t
		local v = Vector3.new(disp.X / t, vy, disp.Z / t)
		if v.Magnitude > power then v = v.Unit * power end
		return v, Vector3.zero
	end

	local function getMyGoal()
		local c = player.Character
		if c then
			for _, v in ipairs(c:GetDescendants()) do
				if v:IsA("TextLabel") and v.Name == "Team" then
					local tn = tostring(v.Text):lower():match("^%s*(.-)%s*$")
					local a = ReplicatedStorage:FindFirstChild("NameTeamA")
					local b = ReplicatedStorage:FindFirstChild("NameTeamB")
					if a and b then
						local an = tostring(a.Value):lower():match("^%s*(.-)%s*$")
						local bn = tostring(b.Value):lower():match("^%s*(.-)%s*$")
						if tn == an then return "A" elseif tn == bn then return "B" end
					end
					break
				end
			end
			-- fallback: use look direction / position (Scarlet style)
			local hrp = c:FindFirstChild("HumanoidRootPart")
			if hrp then
				local lx = hrp.CFrame.LookVector.X
				if math.abs(lx) > 0.08 then
					-- looking toward A (negative X) means my goal is probably B side? 
					-- actually for "my goal" we want the one behind us
					return (lx < 0) and "B" or "A"
				end
				return (hrp.Position.X < -214) and "A" or "B"
			end
		end
		return "A"
	end

	local function getMyTeamKey()
		local c = player.Character; if not c then return nil end
		for _, v in ipairs(c:GetDescendants()) do
			if v:IsA("TextLabel") and v.Name == "Team" then
				local t = tostring(v.Text):lower():match("^%s*(.-)%s*$")
				if t ~= "" then return t end
			end
		end
		if player.Team then return tostring(player.Team):lower() end
		if player.TeamColor then return tostring(player.TeamColor.Name):lower() end
		return nil
	end

	-- Message (6) AimPass target selector and pass physics, integrated into one hook.
	local selectedPassPlayer, passHighlight
	local function passTeammate(p)
		if p == player then return false end
		local mine, theirs = player.Character, p.Character
		local a = mine and (mine:FindFirstChild("Torso") or mine:FindFirstChild("UpperTorso"))
		local b = theirs and (theirs:FindFirstChild("Torso") or theirs:FindFirstChild("UpperTorso"))
		if a and b then return a.BrickColor == b.BrickColor end
		return player.Team ~= nil and player.Team == p.Team
	end
	local function passEligible(p)
		local c = getgenv().AimPassConfig
		return p ~= player and p.Character and p.Character:FindFirstChild("HumanoidRootPart")
			and not (c.blacklist and c.blacklist[p.Name])
			and (not c.teammatesOnly or passTeammate(p))
	end
	local function getMessagePassTarget()
		local c = getgenv().AimPassConfig
		if not c.enabled then return nil end
		local mode = c.targetMode or "Look At"
		local cam = workspace.CurrentCamera
		local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
		local best, score = nil, -math.huge
		if mode == "Look At" and cam then
			for _, p in ipairs(Players:GetPlayers()) do
				if passEligible(p) then
					local delta = p.Character.HumanoidRootPart.Position - cam.CFrame.Position
					if delta.Magnitude > 0.01 then
						local dot = cam.CFrame.LookVector:Dot(delta.Unit)
						if dot > 0.75 and dot > score then best, score = p, dot end
					end
				end
			end
		elseif mode == "Tactical (Goal)" and root then
			local ga, gb = Vector3.new(-315,12,93), Vector3.new(-114,12,93)
			local goal = (gb-root.Position).Unit:Dot(root.CFrame.LookVector) > (ga-root.Position).Unit:Dot(root.CFrame.LookVector) and gb or ga
			for _, p in ipairs(Players:GetPlayers()) do
				if passEligible(p) then
					local val = -(p.Character.HumanoidRootPart.Position-goal).Magnitude
					if val > score then best, score = p, val end
				end
			end
		else
			local p = (c.assignedPositions and c.assignedPositions[mode]) or Players:FindFirstChild(mode)
			if p and passEligible(p) then best = p end
		end
		return best
	end
	local function computeMessagePass(ballPos, ballVelocity)
		local c = getgenv().AimPassConfig
		local p = getMessagePassTarget()
		local target = p and p.Character and p.Character:FindFirstChild("HumanoidRootPart")
		if not target then return nil end
		local targetPos = target.Position
		local tv = target.AssemblyLinearVelocity
		if c.throughBallEnabled then
			local flat = Vector3.new(tv.X,0,tv.Z)
			local look = target.CFrame.LookVector
			local fallback = Vector3.new(look.X,0,look.Z)
			local direction = flat.Magnitude > 3 and flat.Unit or (fallback.Magnitude > 0.01 and fallback.Unit or Vector3.new(1,0,0))
			targetPos = targetPos + direction * (c.throughBallDistance or 25)
		else
			targetPos = targetPos + tv * 0.4
		end
		local flat = Vector3.new(targetPos.X-ballPos.X,0,targetPos.Z-ballPos.Z)
		if flat.Magnitude < 0.05 then return nil end
		local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
		local speed = hum and hum.WalkSpeed or 16
		local maxLegal = speed >= 19 and ((speed-19)*10+40+Vector3.new(ballVelocity.X,0,ballVelocity.Z).Magnitude)
			or (speed == 16 and 20 or (speed-16)*15+25)
		local distance = (targetPos-ballPos).Magnitude
		local desired = (c.minPower or 35) + math.clamp(distance/120,0,1)*((c.maxPassPower or 75)-(c.minPower or 35))
		local power = math.clamp(math.min(desired,maxLegal),1,85)
		local vel = flat.Unit * power
		if speed > 17 or power >= 70 then
			local height = 10+math.clamp(distance/150,0,1)*((c.lobHeight or 45)-10)
			vel = vel + Vector3.new(0,math.min(height,c.lobHeight or 45),0)
		end
		if vel.Magnitude > 85 then vel = vel.Unit*85 end
		return vel, Vector3.zero
	end
	RunService.RenderStepped:Connect(function()
		local p = getMessagePassTarget()
		if p ~= selectedPassPlayer then
			selectedPassPlayer = p
			if passHighlight then passHighlight:Destroy(); passHighlight = nil end
		end
		if p and p.Character and not passHighlight then
			passHighlight = Instance.new("Highlight")
			passHighlight.Name = "BlazeSilverPassTarget"
			passHighlight.FillColor = Color3.fromRGB(190,195,205)
			passHighlight.OutlineColor = Color3.fromRGB(235,239,245)
			passHighlight.FillTransparency = 0.5
			passHighlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
			passHighlight.Adornee = p.Character
			passHighlight.Parent = p.Character
		end
	end)
	local isCurrentlyKicking, KickCachedVel, KickCachedRot = false, nil, nil
	local function hookBallHandler(char)
		if not char or not getsenv_fn then return end
		local handler = char:WaitForChild("BallHandler", 10)
		if not handler then return end
		task.spawn(function()
			local env = getsenv_fn(handler)
			local attempts = 0
			while (not env or not env.startAnimation) and attempts < 20 do
				task.wait(0.5); env = getsenv_fn(handler); attempts = attempts + 1
			end
			if env and type(env.startAnimation) == "function" then
				local orig = env.startAnimation
				env.startAnimation = function(pos, vel, rot, offset, lag)
					if isCurrentlyKicking and KickCachedVel then
						vel = KickCachedVel
						if KickCachedRot then rot = KickCachedRot end
						KickCachedVel, KickCachedRot = nil, nil
					end
					isCurrentlyKicking = false
					return orig(pos, vel, rot, offset, lag)
				end
			end
		end)
	end
	player.CharacterAdded:Connect(function(char) task.delay(1.5, function() hookBallHandler(char) end) end)
	if player.Character then task.spawn(function() hookBallHandler(player.Character) end) end

	if getrawmetatable_fn and setreadonly_fn and hookmetamethod_fn then
		local mt = getrawmetatable_fn(game)
		local oldIndex = mt.__index
		local oldNamecall = mt.__namecall
		setreadonly_fn(mt, false)

		mt.__index = newcclosure_fn(function(self, key)
			if checkcaller_fn() then return oldIndex(self, key) end
			if key == "WalkSpeed" and sneakyReachActive then
				local char = player.Character
				if char and typeof(self) == "Instance" and self == char:FindFirstChildOfClass("Humanoid") then
					return sneakyKickWalkSpeed
				end
			end
			if key == "Position" and typeof(self) == "Instance" then
				local char = player.Character
				if char and self.Parent == char then
					local realPos = oldIndex(self, key)
					local v2 = computeSneakyV2Spoof(self, realPos, oldIndex)
					if v2 then return v2 end
					local name = self.Name
					if name == "UpperTorso" or name == "LowerTorso" or name == "HumanoidRootPart" or name == "Head" then
						local s1 = computeAutoSneakySpoof(realPos, oldIndex)
						if s1 then return s1 end
					end
					local trCfg = getgenv().TouchReachConfig
					local ball = getFieldBall()
					if trCfg and trCfg.enabled and ball then
						local bpos = oldIndex(ball, "Position")
						local d = bpos - realPos
						local distSq = d.X * d.X + d.Y * d.Y + d.Z * d.Z
						local fakeDist = 3.2
						if distSq > fakeDist * fakeDist and distSq <= (trCfg.reach or 5.4) ^ 2 then
							local dist = math.sqrt(distSq)
							if dist > 0.01 then
								return bpos - (d / dist) * fakeDist
							end
						end
					end
				end
			end
			return oldIndex(self, key)
		end)

		mt.__namecall = newcclosure_fn(function(self, ...)
			local method = getnamecallmethod_fn and getnamecallmethod_fn() or ""
			if typeof(self) == "Instance" then
				if (method == "FireServer" or method == "InvokeServer") and (blockedRemotes[self.Name] or (getgenv().TouchReachConfig.enabled and getgenv().TouchReachConfig.blockDeny and not SAFE_REMOTE_NAMES[self.Name] and nameIsDenied(self.Name))) then
					return
				end
				if method == "FireServer" and self.Name == "KickBall" then
					local args = { ... }
					local n = select("#", ...)
					local ballPos, origVel = args[1], args[2]
					if typeof(ballPos) == "Vector3" and typeof(origVel) == "Vector3" and origVel.Magnitude > 5 then
						local AP = getgenv().AimPassConfig
						local AB = getgenv().AimbotConfig
						local nv, nr = nil, nil

						if AP.enabled then
							nv, nr = computeMessagePass(ballPos, origVel)
						elseif AB.enabled then
							if AB.autoHeader then
								nv, nr = calculateHeaderShot(ballPos)
							elseif AB.curveOnlyEnabled then
								local _, cSpin = calculateExactShot(ballPos, origVel)
								nv, nr = origVel, cSpin
							elseif AB.curveEnabled then
								nv, nr = calculateExactShot(ballPos, origVel)
							else
								nv, nr = calculateAimbotShot(ballPos), Vector3.zero
							end
						end

						if nv and typeof(nv) == "Vector3" and nv.Magnitude == nv.Magnitude and nv.Magnitude < 1e4 then
							isCurrentlyKicking = true
							KickCachedVel, KickCachedRot = nv, nr
							-- cache kick through regular animation path
							task.delay(2, function() isCurrentlyKicking = false end)
							args[2] = nv
							if nr then args[3] = nr; n = math.max(n, 3) end
							return oldNamecall(self, table.unpack(args, 1, n))
						end
					end
				end
			end
			return oldNamecall(self, ...)
		end)
		setreadonly_fn(mt, true)
	end

	task.spawn(function()
		while task.wait(0.35) do
			local AB = getgenv().AimbotConfig
			if AB and AB.autoDetectGoal ~= false then
				local mg = getMyGoal()
				if mg == "A" then
					AB.goal = "B"
					AB.lastDetected = "B"
				elseif mg == "B" then
					AB.goal = "A"
					AB.lastDetected = "A"
				end
			end
		end
	end)
end

installUnifiedHooks()

local SCRIPT_AUTO_JUGGLE = [==[
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local me = Players.LocalPlayer
getgenv().AutoJuggleConfig = getgenv().AutoJuggleConfig or { enabled = false, reach = 4.6, height = 1.5, sticky = 2.0, goalDirected = false, redirectPower = 25 }
local cfg = getgenv().AutoJuggleConfig
local Vector3_new = Vector3.new
local lastCacheCheck, cachedBall = 0, nil
local function getBall()
	local now = os.clock()
	if now - lastCacheCheck > 0.3 then
		lastCacheCheck = now
		local field = workspace:FindFirstChild("FootballField")
		cachedBall = field and field:FindFirstChild("SoccerBall")
	end
	return cachedBall
end
RunService.PostSimulation:Connect(function()
	getBall()
	if not cfg.enabled then return end
	local ball = cachedBall
	if not ball or not ball.Parent then return end
	if cfg.sticky > 0 then
		local char = me.Character
		local head = char and char:FindFirstChild("Head")
		if head then
			local ballPos = ball.Position
			local headPos = head.Position
			local dist = (ballPos - headPos).Magnitude
			if dist <= cfg.reach * 1.5 and dist > 1.0 then
				local dx = headPos.X - ballPos.X
				local dz = headPos.Z - ballPos.Z
				local flatDist = math.sqrt(dx * dx + dz * dz)
				if flatDist > 0 then
					local dirX = dx / flatDist
					local dirZ = dz / flatDist
					local pullStrength = cfg.sticky * 4.5
					local currentVel = ball.AssemblyLinearVelocity
					ball.AssemblyLinearVelocity = Vector3_new(
						currentVel.X + (dirX * pullStrength - currentVel.X) * 0.25,
						currentVel.Y,
						currentVel.Z + (dirZ * pullStrength - currentVel.Z) * 0.25
					)
				end
			end
		end
	end
end)
]==]

local SCRIPT_AUTO_GK = [==[
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
getgenv().AutoGKConfig = getgenv().AutoGKConfig or { enabled = false }
getgenv().AutoGroundSaveConfig = getgenv().AutoGroundSaveConfig or { enabled = false }
local GOAL_A_X, GOAL_B_X = -313.13, -115.936
local Z_MIN, Z_MAX = 78.036, 107.715
local GOAL_CENTER_Z = (Z_MIN + Z_MAX) / 2
local GRAVITY = 55
local GROUND_Y = 5.473
local BOUNCE_DAMP_Y = 0.55
local CROSSBAR_Y = 18
local SIM_DT = 0.005
local MAX_STEPS = 2000
local THREAT_WINDOW = 7.5
local GOAL_OFFSET = -0.5
local Z_SAVE_MIN = Z_MIN - 2.6
local Z_SAVE_MAX = Z_MAX + 2.6
local Y_SAVE_MAX = CROSSBAR_Y + 0.6
local STAND_REACH_Y = GROUND_Y + 5.5
local smoothVelocity = Vector3.zero
local function SimulateExactGamePhysics(ballPos, ballVel, ballRotVel, goalLineX)
	if math.abs(ballVel.X) < 0.2 then return nil end
	if (ballVel.X < 0) ~= (goalLineX < ballPos.X) then return nil end
	local totalTime, bounces = 0, 0
	local flightTime = 0
	local sPx, sPy, sPz = ballPos.X, ballPos.Y, ballPos.Z
	local sVx, sVy, sVz = ballVel.X, ballVel.Y, ballVel.Z
	local curveFactor = ballRotVel.Y / -45
	local prevX = sPx
	local trajectory = {}
	table.insert(trajectory, { x = sPx, y = sPy, z = sPz, t = 0, vy = sVy, b = 0 })
	local crossedGoal = false
	for _ = 1, MAX_STEPS do
		flightTime = flightTime + SIM_DT
		totalTime = totalTime + SIM_DT
		local angle = curveFactor * flightTime
		local curVx = sVx * math.cos(angle) - sVz * math.sin(angle)
		local curVz = sVx * math.sin(angle) + sVz * math.cos(angle)
		local npx = sPx + sVx * flightTime + 0.5 * (curVx - sVx) * flightTime
		local npy = sPy + sVy * flightTime - 0.5 * GRAVITY * (flightTime ^ 2)
		local npz = sPz + sVz * flightTime + 0.5 * (curVz - sVz) * flightTime
		local nvy = sVy - GRAVITY * flightTime
		table.insert(trajectory, { x = npx, y = npy, z = npz, t = totalTime, vy = nvy, b = bounces })
		if (prevX <= goalLineX and npx >= goalLineX) or (prevX >= goalLineX and npx <= goalLineX) then
			crossedGoal = true; break
		end
		if npy < GROUND_Y then
			bounces = bounces + 1
			local dampXZ = math.abs(nvy) < 10 and 0.99 or 0.80
			sVx, sVz = curVx * dampXZ, curVz * dampXZ
			sVy = math.abs(nvy) * BOUNCE_DAMP_Y
			sPx, sPy, sPz = npx, GROUND_Y, npz
			flightTime = 0
			npx, npy, npz = sPx, sPy, sPz
		end
		prevX = npx
		if (curVx ^ 2 + nvy ^ 2 + curVz ^ 2) < 0.09 or totalTime > THREAT_WINDOW then break end
	end
	return crossedGoal and trajectory or nil
end
local function GetStateAtX(trajectory, targetX)
	if not trajectory or #trajectory == 0 then return nil end
	local prev = trajectory[1]
	for i = 2, #trajectory do
		local cur = trajectory[i]
		if (prev.x <= targetX and cur.x >= targetX) or (prev.x >= targetX and cur.x <= targetX) then
			local frac = math.abs(targetX - prev.x) / math.max(math.abs(cur.x - prev.x), 0.0001)
			return {
				x = targetX, y = math.max(prev.y + (cur.y - prev.y) * frac, GROUND_Y),
				z = prev.z + (cur.z - prev.z) * frac, t = prev.t + (cur.t - prev.t) * frac,
				vy = prev.vy + (cur.vy - prev.vy) * frac, b = cur.b,
			}
		end
		prev = cur
	end
	return nil
end
local cachedBall = nil
local function GetBall()
	if not cachedBall or not cachedBall:IsDescendantOf(workspace) then
		local f = workspace:FindFirstChild("FootballField")
		cachedBall = f and f:FindFirstChild("SoccerBall")
	end
	return cachedBall
end
local function lerpV3(a, b, t) return a + (b - a) * t end
RunService.Heartbeat:Connect(function()
	if not getgenv().AutoGKConfig.enabled and not getgenv().AutoGroundSaveConfig.enabled then return end
	local char = LocalPlayer.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	local hum = char and char:FindFirstChild("Humanoid")
	local ball = GetBall()
	if not hrp or not hum then
		if hrp and hrp:FindFirstChild("GK_V") then
			hrp.GK_V.Enabled = false; hrp.GK_R.Enabled = false; hum.AutoRotate = true
		end
		return
	end
	if not hrp:FindFirstChild("GK_V") then
		local att = Instance.new("Attachment", hrp); att.Name = "GK_A"
		local lvI = Instance.new("LinearVelocity", hrp); lvI.Name = "GK_V"; lvI.Attachment0 = att
		lvI.VelocityConstraintMode = Enum.VelocityConstraintMode.Vector; lvI.ForceLimitMode = Enum.ForceLimitMode.PerAxis
		local aoI = Instance.new("AlignOrientation", hrp); aoI.Name = "GK_R"; aoI.Attachment0 = att
		aoI.Mode = Enum.OrientationAlignmentMode.OneAttachment; aoI.MaxTorque = math.huge; aoI.Responsiveness = 40
	end
	local lv, ao = hrp.GK_V, hrp.GK_R
	if not ball then lv.Enabled = false; ao.Enabled = false; hum.AutoRotate = true; return end
	local rawGoalX = (math.abs(hrp.Position.X - GOAL_A_X) < math.abs(hrp.Position.X - GOAL_B_X)) and GOAL_A_X or GOAL_B_X
	local dir = (rawGoalX < -200) and 1 or -1
	local goalX = rawGoalX + (GOAL_OFFSET * dir)
	local ballPos = ball.Position
	local vel = ball.AssemblyLinearVelocity
	local rotVel = ball.AssemblyAngularVelocity
	local isShotOnTarget, timeToGoal = false, 999
	local targetZ, predY = GOAL_CENTER_Z, GROUND_Y
	local targetX = goalX + dir * 0.5
	local ballHeading = ((rawGoalX == GOAL_A_X) and vel.X < 0) or ((rawGoalX == GOAL_B_X) and vel.X > 0)
	local ballBehind = (dir == 1 and ballPos.X < hrp.Position.X) or (dir == -1 and ballPos.X > hrp.Position.X)
	local trajectory = ballHeading and not ballBehind and SimulateExactGamePhysics(ballPos, vel, rotVel, rawGoalX) or nil
	local goalState = trajectory and GetStateAtX(trajectory, rawGoalX) or nil
	if goalState and goalState.t < THREAT_WINDOW then
		timeToGoal = goalState.t
		if goalState.z >= Z_SAVE_MIN and goalState.z <= Z_SAVE_MAX and goalState.y <= Y_SAVE_MAX then
			isShotOnTarget = true; targetZ = goalState.z; predY = goalState.y
		end
	end
	if not (isShotOnTarget and timeToGoal <= 1.5) then
		lv.Enabled = false; ao.Enabled = false; hum.AutoRotate = true; smoothVelocity = Vector3.zero; return
	end
	local st = hum:GetState()
	local onGround = st ~= Enum.HumanoidStateType.Jumping and st ~= Enum.HumanoidStateType.Freefall
	if onGround and getgenv().AutoGKConfig.enabled and predY >= STAND_REACH_Y and timeToGoal <= 0.4 then
		hum.Jump = true; hum:ChangeState(Enum.HumanoidStateType.Jumping)
	end
	local canGroundSave = getgenv().AutoGroundSaveConfig.enabled and onGround
	local canDive = getgenv().AutoGKConfig.enabled and not onGround
	if not canGroundSave and not canDive then
		lv.Enabled = false; ao.Enabled = false; hum.AutoRotate = true; smoothVelocity = Vector3.zero; return
	end
	if canGroundSave then hum.WalkSpeed = 23 end
	lv.Enabled = true; ao.Enabled = true; hum.AutoRotate = false
	lv.MaxAxesForce = Vector3.new(5000000, 0, 5000000)
	local lungeVec = Vector3.new(targetX, hrp.Position.Y, targetZ) - hrp.Position
	local desiredVel = Vector3.zero
	if lungeVec.Magnitude > 0.05 then
		desiredVel = lungeVec * 40
		if desiredVel.Magnitude > 26 then desiredVel = desiredVel.Unit * 26 end
	end
	smoothVelocity = lerpV3(smoothVelocity, desiredVel, 1.0)
	lv.VectorVelocity = smoothVelocity
	local lookDir = Vector3.new(ballPos.X, hrp.Position.Y, ballPos.Z) - hrp.Position
	if lookDir.Magnitude > 0.1 then ao.CFrame = CFrame.lookAt(hrp.Position, hrp.Position + lookDir.Unit * 10) end
end)
]==]

local SCRIPT_TRAJECTORY = [==[
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local cfg = getgenv().BallPredictor
local prediction = getgenv().BlazeTrajectorySettings
local folder = workspace:FindFirstChild("BlazeTrajectoryDots") or Instance.new("Folder")
folder.Name = "BlazeTrajectoryDots"
folder.Parent = workspace
local dots = {}
local function clear()
  folder:ClearAllChildren()
  table.clear(dots)
end
local function draw(points)
  clear()
  for i, pos in ipairs(points) do
    if i == #points or i % 2 == 0 then
      local part = Instance.new("Part")
      part.Name = "TrajectoryDot"
      part.Shape = prediction.shape
      part.Material = Enum.Material.Neon
      local size = i == #points and prediction.size * 2.65 or prediction.size
      part.Size = Vector3.new(size, size, size)
      part.Anchored = true
      part.CanCollide = false
      part.CanTouch = false
      part.CastShadow = false
      part.Position = Vector3.new(pos.X, math.max(pos.Y, 5.473), pos.Z)
      part.Color = getgenv().BlazeTrajColor
      part.Parent = folder
      table.insert(dots, { part = part, offset = i / #points })
    end
  end
end
local event = ReplicatedStorage:FindFirstChild("KickBallEvent")
if event then event.OnClientEvent:Connect(function(...)
  if not cfg.enabled then clear(); return end
  local char = Players.LocalPlayer.Character
  local handler = char and char:FindFirstChild("BallHandler")
  if not handler or not getsenv then return end
  local ok, env = pcall(getsenv, handler)
  if not ok or not env or type(env.recordBallAnimation) ~= "function" then return end
  local args = { ... }
  local pos, vel, spin = args[2], args[3], args[4]
  if typeof(pos) ~= "Vector3" then pos, vel, spin = args[1], args[2], args[3] end
  if typeof(pos) ~= "Vector3" or typeof(vel) ~= "Vector3" then return end
  local worked, points = pcall(env.recordBallAnimation, pos, vel, spin or Vector3.zero)
  if worked and type(points) == "table" and #points >= 2 then draw(points) end
end) end
RunService.RenderStepped:Connect(function()
  if not cfg.enabled then if #dots > 0 then clear() end; return end
  for _, item in ipairs(dots) do
    if item.part.Parent then
      item.part.Color = getgenv().BlazeTrajRainbow
        and Color3.fromHSV((tick() * 1.5 - item.offset) % 1, 1, 1)
        or getgenv().BlazeTrajColor
    end
  end
end)
]==]
local SCRIPT_RANK_BYPASS = [==[
local TPS = game:GetService("TeleportService")
local player = game:GetService("Players").LocalPlayer
getgenv().RankBypass = getgenv().RankBypass or { enabled = true, selectedRank = "pro" }
local cfg = getgenv().RankBypass
local placeIDs = {
	["procup"] = 138792551842718, ["junior"] = 16452693191, ["pro"] = 16452698027,
	["elite"] = 16876418704, ["cup"] = 16453243555, ["futsal"] = 16452721151,
	["street"] = 105531756926941, ["2vs2"] = 130754361889730, ["1vs1"] = 18738477182,
	["quest"] = 81844361462023, ["academy"] = 16452695324,
}
local sortedKeys = {}
for k in pairs(placeIDs) do table.insert(sortedKeys, k) end
table.sort(sortedKeys, function(a, b) return #a > #b end)
local function getPlaceID(portalName)
	if type(portalName) ~= "string" then return nil end
	local name = portalName:lower():gsub("portal", ""):gsub("%s+", ""):gsub("_", "")
	for _, key in ipairs(sortedKeys) do if name:find(key, 1, true) then return placeIDs[key] end end
	return nil
end
local debounce = false
local function onTouch(portal, hit)
	if not cfg.enabled or debounce or not hit or hit.Parent ~= player.Character then return end
	local id = getPlaceID(portal.Name) or (portal.Parent and getPlaceID(portal.Parent.Name))
	if id then
		debounce = true
		task.spawn(function()
			for _ = 1, 15 do pcall(function() TPS:Teleport(id, player) end); task.wait(0.2) end
			debounce = false
		end)
	end
end
local function hookPortal(portal)
	if portal:IsA("BasePart") then portal.Touched:Connect(function(hit) onTouch(portal, hit) end) end
end
local lobby = workspace:FindFirstChild("Lobby")
local portals = lobby and lobby:FindFirstChild("Portals")
if portals then
	for _, p in ipairs(portals:GetDescendants()) do hookPortal(p) end
	portals.DescendantAdded:Connect(hookPortal)
end
getgenv().RankBypass_Teleport = function(rankName)
	local id = placeIDs[rankName]; if not id then return end
	task.spawn(function()
		for _ = 1, 15 do pcall(function() TPS:Teleport(id, player) end); task.wait(0.2) end
	end)
end
]==]

local ballESPHighlight
RunService.Heartbeat:Connect(function()
  local field = workspace:FindFirstChild("FootballField")
  local ball = (field and field:FindFirstChild("SoccerBall")) or workspace:FindFirstChild("SoccerBall")
  if not getgenv().BlazeBallESP or not ball then
    if ballESPHighlight then ballESPHighlight:Destroy(); ballESPHighlight = nil end
    return
  end
  if not ballESPHighlight or ballESPHighlight.Parent ~= ball then
    if ballESPHighlight then ballESPHighlight:Destroy() end
    ballESPHighlight = Instance.new("Highlight")
    ballESPHighlight.Name = "BlazeBallHighlight"
    local c = getgenv().BlazeBallColor or { fill = Color3.fromRGB(220, 20, 60), outline = Color3.fromRGB(255, 182, 193) }
    ballESPHighlight.FillColor = c.fill
    ballESPHighlight.OutlineColor = c.outline
    ballESPHighlight.FillTransparency = 0.5
    ballESPHighlight.Adornee = ball
    ballESPHighlight.Parent = ball
  end
end)
local function loadScriptOnce(key, scriptStr)
	if getgenv().BlazeLoadedScripts[key] then return end
	getgenv().BlazeLoadedScripts[key] = true
	local f, err = loadstring(scriptStr)
	if not f then
		getgenv().BlazeLoadedScripts[key] = nil
		return
	end
	local ok = pcall(f)
	if not ok then
		getgenv().BlazeLoadedScripts[key] = nil
	end
end

local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local SoundService = game:GetService("SoundService")
local playerGui = player:WaitForChild("PlayerGui")

local Xmas = {}
do
	local COLORS = {
		Color3.fromRGB(235, 235, 240), -- bright white / silver
		Color3.fromRGB(200, 200, 210), -- light silver
		Color3.fromRGB(170, 170, 180), -- mid silver
		Color3.fromRGB(230, 230, 235), -- light white
		Color3.fromRGB(140, 140, 150), -- dark silver / dark white
	}
	local WIRE = Color3.fromRGB(60, 60, 65)
	Xmas.COLORS = COLORS
	Xmas.WIRE = WIRE

	local function mk(class, props, parent)
		local o = Instance.new(class)
		for k, v in pairs(props) do o[k] = v end
		if parent then o.Parent = parent end
		return o
	end
	Xmas.mk = mk

	local function circle(props, parent)
		local f = mk("Frame", props, parent)
		mk("UICorner", { CornerRadius = UDim.new(1, 0) }, f)
		return f
	end
	Xmas.circle = circle

	local function wireSeg(parent, a, b, thick, color, z)
		local d = b - a
		return mk("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromOffset((a.X + b.X) / 2, (a.Y + b.Y) / 2),
			Size = UDim2.fromOffset(d.Magnitude + 1.5, thick),
			Rotation = math.deg(math.atan2(d.Y, d.X)),
			BackgroundColor3 = color,
			BorderSizePixel = 0,
			ZIndex = z,
		}, parent)
	end

	local function addBulb(list, parent, pos, dir, z, s, t0)
		local idx = #list + 1
		local color = COLORS[(idx - 1) % #COLORS + 1]
		local half = 10 * s
		local holder = mk("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromOffset(pos.X + dir.X * half, pos.Y + dir.Y * half),
			Size = UDim2.fromOffset(10 * s, 20 * s),
			Rotation = math.deg(math.atan2(-dir.X, dir.Y)),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ZIndex = z,
		}, parent)
		local go = circle({
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0, 11 * s),
			Size = UDim2.fromOffset(44 * s, 44 * s),
			BackgroundColor3 = color,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ZIndex = z,
		}, holder)
		local gi = circle({
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0, 11 * s),
			Size = UDim2.fromOffset(25 * s, 25 * s),
			BackgroundColor3 = color,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ZIndex = z,
		}, holder)
		local socket = mk("Frame", {
			AnchorPoint = Vector2.new(0.5, 0),
			Position = UDim2.new(0.5, 0, 0, 0),
			Size = UDim2.fromOffset(5 * s, 5 * s),
			BackgroundColor3 = Color3.fromRGB(34, 42, 38),
			BorderSizePixel = 0,
			ZIndex = z + 1,
		}, holder)
		mk("UICorner", { CornerRadius = UDim.new(0, 1) }, socket)
		local bulb = mk("Frame", {
			AnchorPoint = Vector2.new(0.5, 0),
			Position = UDim2.new(0.5, 0, 0, 4 * s),
			Size = UDim2.fromOffset(9 * s, 13 * s),
			BackgroundColor3 = color,
			BorderSizePixel = 0,
			ZIndex = z + 1,
		}, holder)
		mk("UICorner", { CornerRadius = UDim.new(0.5, 0) }, bulb)
		circle({
			Position = UDim2.new(0.5, -2.6 * s, 0, 6 * s),
			Size = UDim2.fromOffset(2 * s, 3.5 * s),
			BackgroundColor3 = Color3.new(1, 1, 1),
			BackgroundTransparency = 0.45,
			BorderSizePixel = 0,
			ZIndex = z + 2,
		}, holder)
		list[idx] = {
			bulb = bulb, gi = gi, go = go, color = color,
			dim = color:Lerp(Color3.new(0, 0, 0), 0.66), t0 = t0, idx = idx,
		}
	end

	function Xmas.swag(list, parent, p0, p1, sag, dir, n, s, z, thick, t0fn)
		local segs = 22
		local prev = p0
		for i = 1, segs do
			local t = i / segs
			local p = p0:Lerp(p1, t) + dir * (sag * 4 * t * (1 - t))
			wireSeg(parent, prev, p, thick, WIRE, z)
			prev = p
		end
		for _, p in ipairs({ p0, p1 }) do
			circle({
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromOffset(p.X, p.Y),
				Size = UDim2.fromOffset(6 * s, 6 * s),
				BackgroundColor3 = Color3.fromRGB(70, 118, 88),
				BorderSizePixel = 0,
				ZIndex = z + 1,
			}, parent)
		end
		for k = 1, n do
			local t = k / (n + 1)
			local pos = p0:Lerp(p1, t) + dir * (sag * 4 * t * (1 - t))
			addBulb(list, parent, pos, dir, z + 1, s, t0fn and t0fn(pos) or nil)
		end
	end

	function Xmas.stepBulbs(list, t)
		for _, b in ipairs(list) do
			local on = 1
			if b.t0 then on = math.clamp((t - b.t0) * 4, 0, 1) end
			local w = 0.5 + 0.5 * math.sin(t * 2.4 - b.idx * 0.85)
			local lit = (0.4 + 0.6 * w) * on
			if on > 0 and on < 1 then lit = math.min(1, lit + 0.6) end
			b.bulb.BackgroundColor3 = b.dim:Lerp(b.color, lit)
			b.gi.BackgroundTransparency = 1 - 0.32 * lit
			b.go.BackgroundTransparency = 1 - 0.14 * lit
		end
	end

	function Xmas.snow(layer, count, o)
		local flakes = {}
		for i = 1, count do
			local depth = math.random()
			local sz = math.floor(o.minSize + depth * (o.maxSize - o.minSize) + 0.5)
			local glyph = o.glyphs and depth > 0.8 and math.random() < 0.6
			local base = 0.62 - depth * 0.46
			local g
			if glyph then
				g = mk("TextLabel", {
					AnchorPoint = Vector2.new(0.5, 0.5),
					Size = UDim2.fromOffset(sz * 3, sz * 3),
					BackgroundTransparency = 1,
					Text = "•",
					Font = Enum.Font.Gotham,
					TextSize = sz * 3,
					TextColor3 = Color3.fromRGB(225, 240, 255),
					TextTransparency = 1,
					ZIndex = o.z,
				}, layer)
			else
				g = circle({
					AnchorPoint = Vector2.new(0.5, 0.5),
					Size = UDim2.fromOffset(sz, sz),
					BackgroundColor3 = Color3.new(1, 1, 1),
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					ZIndex = o.z,
				}, layer)
			end
			flakes[i] = {
				gui = g, glyph = glyph, base = base, depth = depth,
				x = math.random(), y = math.random(),
				v = o.minV + depth * (o.maxV - o.minV),
				ph = math.random() * 6.283, fq = 0.6 + math.random() * 1.2,
				sw = o.sway * (0.5 + math.random()),
				spin = (math.random() - 0.5) * 90,
			}
		end
		return flakes
	end

	function Xmas.stepSnow(flakes, dt, clock, wind, alpha)
		for _, f in ipairs(flakes) do
			f.y = f.y + f.v * dt
			f.x = f.x + wind * (0.4 + f.depth) * dt
			if f.y > 1.05 then
				f.y = -0.05
				f.x = math.random()
			end
			if f.x > 1.06 then f.x = -0.06 elseif f.x < -0.06 then f.x = 1.06 end
			f.gui.Position = UDim2.fromScale(f.x + math.sin(clock * f.fq + f.ph) * f.sw, f.y)
			if f.la ~= alpha then
				f.la = alpha
				local tr = 1 - (1 - f.base) * alpha
				if f.glyph then f.gui.TextTransparency = tr else f.gui.BackgroundTransparency = tr end
			end
			if f.glyph then f.gui.Rotation = clock * f.spin + f.ph * 30 end
		end
	end
end

task.wait(5) -- display the hub after the opening cinematic
-- WindUI
local WindUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua"))()

WindUI:AddTheme({
	Name = "Blaze Silver",
	Accent = Color3.fromHex("#E84444"),
	Background = Color3.fromHex("#101014"),
	Outline = Color3.fromHex("#9A9AA2"),
	Text = Color3.fromHex("#FFFFFF"),
	Placeholder = Color3.fromHex("#A6A6AC"),
	Button = Color3.fromHex("#4A4A4F"),
	Icon = Color3.fromHex("#E8E8EC"),
})
WindUI:AddTheme({
	Name = "Frost",
	Accent = Color3.fromHex("#E8E8EC"),
	Background = Color3.fromHex("#151114"),
	Outline = Color3.fromHex("#C7C7CE"),
	Text = Color3.fromHex("#FFFFFF"),
	Placeholder = Color3.fromHex("#B9B9BF"),
	Button = Color3.fromHex("#5A5A60"),
	Icon = Color3.fromHex("#F4F4F6"),
})

local Window = WindUI:CreateWindow({
	Title = "Blaze Hub",
	Author = "Blaze Hub",
	Icon = "flame",
	Theme = "Blaze Silver",
	Acrylic = true,
	Transparent = true,
	Size = UDim2.fromOffset(660, 440),
	MinSize = Vector2.new(540, 340),
	MaxSize = Vector2.new(820, 540),
	ToggleKey = Enum.KeyCode.RightShift,
	Resizable = true,
	AutoScale = true,
	NewElements = true,
	BackgroundImageTransparency = 0.7,
	HideSearchBar = false,
	ScrollBarEnabled = false,
	SideBarWidth = 190,
	Topbar = { Height = 42, ButtonsType = "Default" },
	OpenButton = {
		Title = "Blaze Hub",
		Icon = "flame",
		CornerRadius = UDim.new(1, 0),
		StrokeThickness = 2,
		Enabled = true,
		Draggable = true,
		OnlyMobile = false,
		Scale = 1,
		Color = ColorSequence.new(Color3.fromHex("#6B6B70"), Color3.fromHex("#FFFFFF")),
	},
	User = { Enabled = false },
	Config = { Enabled = false, AutoSave = false, Folder = nil },
})

local kUILights     = true
local kUIBottomLights = true
local kUISideLights = false
local kUISnowCap    = true
local kUISnow       = true
local kUISnowCount  = 70

local function findWindowFrame(win)
	local function good(f)
		return typeof(f) == "Instance" and f:IsA("GuiObject")
			and f.AbsoluteSize.X > 200 and f.AbsoluteSize.Y > 150
	end
	local ok, f = pcall(function() return win.UIElements.Main end)
	if ok and good(f) then return f end

	local roots = {}
	local okg, g = pcall(function() return WindUI.ScreenGui end)
	if okg and typeof(g) == "Instance" then roots[#roots + 1] = g end
	if #roots == 0 then
		local hosts = { CoreGui, playerGui }
		pcall(function() if gethui then hosts[#hosts + 1] = gethui() end end)
		for _, host in ipairs(hosts) do
			for _, c in ipairs(host:GetChildren()) do
				if c:IsA("ScreenGui") and c.Name:lower():find("wind", 1, true) then roots[#roots + 1] = c end
			end
		end
	end
	local best, area = nil, 0
	for _, r in ipairs(roots) do
		for _, d in ipairs(r:GetDescendants()) do
			if d:IsA("Frame") and good(d) and d:FindFirstChildOfClass("UICorner") then
				local sz = d.AbsoluteSize
				local a = sz.X * sz.Y
				if a > area and sz.X < 1100 and sz.Y < 800 then best, area = d, a end
			end
		end
	end
	return best
end

local function reallyVisible(gui)
	local o = gui
	local hops = 0
	while o and o:IsA("GuiObject") and hops < 12 do
		if not o.Visible then return false end
		o = o.Parent
		hops = hops + 1
	end
	if o and o:IsA("ScreenGui") and not o.Enabled then return false end
	return true
end

local function decorateWindow(win)
	local mk, circle = Xmas.mk, Xmas.circle
	local main
	local waitStart = os.clock()
	while os.clock() - waitStart < 10 do
		local ok, f = pcall(function() return win.UIElements.Main end)
		if ok and typeof(f) == "Instance" and f:IsA("GuiObject")
			and f.AbsoluteSize.X > 200 and f.AbsoluteSize.Y > 150 then
			main = f
			break
		end
		task.wait(0.1)
	end
	if not main then main = findWindowFrame(win) end
	if not main then return end

	-- Apply shiny light/dark silver-white mixed outline directly to the main UI window
	BlazeOutline.apply(main, 2.2, 0.05)

	local host = main:FindFirstAncestorWhichIsA("ScreenGui")
	local og = Instance.new("ScreenGui")
	og.Name = "BlazeXmasDeco"
	og.ResetOnSpawn = false
	og.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	if host then
		og.IgnoreGuiInset = host.IgnoreGuiInset
		og.DisplayOrder = host.DisplayOrder + 1
	else
		og.IgnoreGuiInset = true
		og.DisplayOrder = 1
	end
	pcall(function() og.Parent = (host and host.Parent) or CoreGui end)
	if not og.Parent then og.Parent = playerGui end

	local root = mk("Frame", { BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromOffset(0, 0) }, og)
	local lightsLayer = mk("Frame", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = 5 }, root)
	local snowClip = mk("Frame", {
		BackgroundTransparency = 1, Position = UDim2.fromOffset(5, 5), Size = UDim2.new(1, -10, 1, -10),
		ClipsDescendants = true, ZIndex = 2,
	}, root)

	local flakes = {}
	if kUISnow then
		flakes = Xmas.snow(snowClip, kUISnowCount, {
			z = 2, minSize = 2, maxSize = 5, minV = 0.07, maxV = 0.24, sway = 0.008, glyphs = true,
		})
	end

	local bulbs = {}
	local function buildLights(W, H)
		lightsLayer:ClearAllChildren()
		bulbs = {}
		local s = math.clamp(W / 660, 0.8, 1.35)
		local thick = math.max(2, math.floor(2 * s + 0.5))
		local y0 = 4 * s

		if kUISnowCap then
			local x = 14 * s
			while x < W - 14 * s do
				local w = math.random(16, 36) * s
				local h = math.random(3, 5) * s
				local c = mk("Frame", {
					AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(x + w / 2, 1 * s - h),
					Size = UDim2.fromOffset(w, h * 2), BackgroundColor3 = Color3.fromRGB(240, 247, 255),
					BorderSizePixel = 0, ZIndex = 3,
				}, lightsLayer)
				mk("UICorner", { CornerRadius = UDim.new(0.5, 0) }, c)
				x = x + w * 0.55
			end
		end

		local function run(yWire)
			local x1, x2 = 12 * s, W - 12 * s
			local n = math.max(3, math.floor((x2 - x1) / (130 * s) + 0.5))
			local step = (x2 - x1) / n
			for i = 0, n - 1 do
				local xa = x1 + i * step
				Xmas.swag(bulbs, lightsLayer, Vector2.new(xa, yWire), Vector2.new(xa + step, yWire),
					7 * s, Vector2.new(0, 1), 4, s * 0.8, 6, thick)
			end
		end
		if kUILights then run(y0) end
		if kUIBottomLights then run(H - 26 * s) end

		if kUILights and kUISideLights then
			Xmas.swag(bulbs, lightsLayer, Vector2.new(-9 * s, y0), Vector2.new(-9 * s, H * 0.6),
				8 * s, Vector2.new(-1, 0), 6, s * 0.9, 6, thick)
			Xmas.swag(bulbs, lightsLayer, Vector2.new(W + 9 * s, y0), Vector2.new(W + 9 * s, H * 0.6),
				8 * s, Vector2.new(1, 0), 6, s * 0.9, 6, thick)
		end
	end

	local lastW, lastH, rebuildAt = 0, 0, nil
	local clock, lightAcc = 0, 0
	local conn
	conn = RunService.RenderStepped:Connect(function(dt)
		if not main.Parent then
			conn:Disconnect()
			og:Destroy()
			return
		end
		local size, pos = main.AbsoluteSize, main.AbsolutePosition
		local vis = size.X > 150 and size.Y > 100 and reallyVisible(main)
		if Xmas.decorPaused then vis = false end
		root.Visible = vis
		if not vis then return end

		local rp, cur = root.AbsolutePosition, root.Position
		local originX = rp.X - cur.X.Offset
		local originY = rp.Y - cur.Y.Offset
		root.Position = UDim2.fromOffset(pos.X - originX, pos.Y - originY)
		root.Size = UDim2.fromOffset(size.X, size.Y)

		if math.abs(size.X - lastW) > 2 or math.abs(size.Y - lastH) > 2 then
			lastW, lastH = size.X, size.Y
			rebuildAt = os.clock() + 0.12
		end
		if rebuildAt and os.clock() >= rebuildAt then
			rebuildAt = nil
			buildLights(lastW, lastH)
		end

		clock = clock + dt
		if kUISnow then
			Xmas.stepSnow(flakes, dt, clock, 0.012 + math.sin(clock * 0.35) * 0.01, 1)
		end
		lightAcc = lightAcc + dt
		if lightAcc >= 1 / 30 then
			lightAcc = 0
			Xmas.stepBulbs(bulbs, clock)
		end
	end)
end

task.spawn(decorateWindow, Window)

local Widgets = { buttons = {} }
function Widgets.build()
	local mk, circle = Xmas.mk, Xmas.circle
	local UIS = UserInputService
	local ICE = Color3.fromRGB(245, 190, 190)
	local BG = Color3.fromRGB(10, 18, 32)
	local BG2 = Color3.fromRGB(44, 24, 32)
	local TXT = Color3.fromRGB(245, 249, 255)
	local MUTED = Color3.fromRGB(150, 175, 210)
	local RED = Color3.fromRGB(230, 70, 70)
	local GREEN = Color3.fromRGB(60, 170, 95)
	local SNOW = Color3.fromRGB(240, 225, 226)
	local TRIPLE_TAP_WINDOW = 0.35
	local BTN_W, BTN_H = 140, 34
	local g = getgenv()

	local gui = mk("ScreenGui", {
		Name = "BlazeWidgets", ResetOnSpawn = false, DisplayOrder = 1000,
		IgnoreGuiInset = true, ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	})
	gui.Parent = playerGui
	Widgets.gui = gui

	local function vpSize()
		local c = workspace.CurrentCamera
		return c and c.ViewportSize or Vector2.new(1920, 1080)
	end

	local specs = {
		{ name = "Reach HBH",
			get = function() return g.BlazeReachHBHEnabled end,
			set = function(v) g.BlazeReachHBHEnabled = v end },
		{ name = "Auto Sneaky",
			get = function() return g.BallReach.enabled end,
			set = function(v) g.BallReach.enabled = v end },
		{ name = "Sneaky V2",
			get = function() return g.SneakyV2Config.enabled end,
			set = function(v) g.SneakyV2Config.enabled = v end },
		{ name = "Auto Juggle",
			get = function() return g.AutoJuggleConfig.enabled end,
			set = function(v)
				g.AutoJuggleConfig.enabled = v
				if v then loadScriptOnce("auto_juggle", SCRIPT_AUTO_JUGGLE) end
			end },
		{ name = "AimPass",
			get = function() return g.AimPassConfig.enabled end,
			set = function(v) g.AimPassConfig.enabled = v end },
		{ name = "Aimbot",
			get = function() return g.AimbotConfig.enabled end,
			set = function(v) g.AimbotConfig.enabled = v end },
		{ name = "Auto GK",
			get = function() return g.AutoGKConfig.enabled end,
			set = function(v)
				g.AutoGKConfig.enabled = v
				if v then loadScriptOnce("auto_gk", SCRIPT_AUTO_GK) end
			end },
		{ name = "Auto Ground Save",
			get = function() return g.AutoGroundSaveConfig.enabled end,
			set = function(v)
				g.AutoGroundSaveConfig.enabled = v
				if v then loadScriptOnce("auto_gk", SCRIPT_AUTO_GK) end
			end },
		{ name = "Ball ESP", get = function() return g.BlazeBallESP end, set = function(v) g.BlazeBallESP = v end },
		{ name = "Trajectory",
			get = function() return g.BallPredictor.enabled end,
			set = function(v)
				g.BallPredictor.enabled = v
				if v then loadScriptOnce("trajectory", SCRIPT_TRAJECTORY) end
			end },
		{ name = "Rank Bypass",
			get = function() return g.RankBypass.enabled end,
			set = function(v)
				g.RankBypass.enabled = v
				if v then loadScriptOnce("rank_bypass", SCRIPT_RANK_BYPASS) end
			end },
	}

	Widgets.specs = specs

	local activeSlider = nil
	local drag = nil
	local conns = {}

	local function isPointer(input)
		return input.UserInputType == Enum.UserInputType.MouseButton1
			or input.UserInputType == Enum.UserInputType.Touch
	end

	conns[#conns + 1] = UIS.InputChanged:Connect(function(input)
		if input.UserInputType ~= Enum.UserInputType.MouseMovement
			and input.UserInputType ~= Enum.UserInputType.Touch then return end
		if activeSlider then activeSlider(input.Position.X) end
		if drag then
			local d = input.Position - drag.start
			local vp = vpSize()
			local nx = math.clamp(drag.x + d.X, 0, math.max(vp.X - drag.w, 0))
			local ny = math.clamp(drag.y + d.Y, 0, math.max(vp.Y - drag.h, 0))
			drag.obj.Position = UDim2.fromOffset(nx, ny)
			if drag.onMove then drag.onMove(d.Magnitude) end
		end
	end)

	local function beginDrag(input, obj, w, h, onMove)
		drag = {
			obj = obj, start = input.Position, w = w, h = h, onMove = onMove,
			x = obj.Position.X.Offset, y = obj.Position.Y.Offset,
		}
		local mine = drag
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End and drag == mine then drag = nil end
		end)
	end

	local popup, backdrop, popConn
	local order = 0
	local function nxt() order = order + 1 return order end

	local function closePopup()
		activeSlider = nil
		if popConn then popConn:Disconnect() popConn = nil end
		if popup then pcall(function() popup:Destroy() end) popup = nil end
		if backdrop then pcall(function() backdrop:Destroy() end) backdrop = nil end
	end

	local function newRow(panel, h)
		local r = mk("Frame", {
			Size = UDim2.new(1, 0, 0, h), BackgroundColor3 = BG2, BackgroundTransparency = 0.15,
			BorderSizePixel = 0, LayoutOrder = nxt(), ZIndex = 102,
		}, panel)
		mk("UICorner", { CornerRadius = UDim.new(0, 8) }, r)
		return r
	end

	local function newLabel(parent, text, size, color, align)
		return mk("TextLabel", {
			BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, TextSize = size,
			TextColor3 = color, Text = text, TextXAlignment = align or Enum.TextXAlignment.Left, ZIndex = 103,
		}, parent)
	end

	local function pToggle(panel, text, tbl, key, after)
		local r = newRow(panel, 34)
		local l = newLabel(r, text, 13, TXT)
		l.Position = UDim2.fromOffset(10, 0)
		l.Size = UDim2.new(1, -66, 1, 0)
		local sw = mk("TextButton", {
			Text = "", AutoButtonColor = false, AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -8, 0.5, 0), Size = UDim2.fromOffset(40, 20),
			BackgroundColor3 = BG, BorderSizePixel = 0, ZIndex = 103,
		}, r)
		mk("UICorner", { CornerRadius = UDim.new(1, 0) }, sw)
		mk("UIStroke", { Color = ICE, Thickness = 1, Transparency = 0.5 }, sw)
		local knob = circle({
			AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(14, 14),
			BackgroundColor3 = TXT, BorderSizePixel = 0, ZIndex = 104,
		}, sw)
		local function paint(v, animate)
			local pos = UDim2.new(v and 0.74 or 0.26, 0, 0.5, 0)
			local col = v and GREEN or BG
			if animate then
				TweenService:Create(knob, TweenInfo.new(0.15, Enum.EasingStyle.Quad), { Position = pos }):Play()
				TweenService:Create(sw, TweenInfo.new(0.15, Enum.EasingStyle.Quad), { BackgroundColor3 = col }):Play()
			else
				knob.Position = pos
				sw.BackgroundColor3 = col
			end
		end
		paint(tbl[key] and true or false, false)
		sw.Activated:Connect(function()
			local v = not tbl[key]
			tbl[key] = v
			paint(v, true)
			if after then after(v) end
		end)
	end

	local function pSlider(panel, text, mn, mx, tbl, key, dec)
		local r = newRow(panel, 48)
		local l = newLabel(r, text, 13, TXT)
		l.Position = UDim2.fromOffset(10, 4)
		l.Size = UDim2.new(1, -90, 0, 18)
		local vl = newLabel(r, "", 13, ICE, Enum.TextXAlignment.Right)
		vl.AnchorPoint = Vector2.new(1, 0)
		vl.Position = UDim2.new(1, -10, 0, 4)
		vl.Size = UDim2.fromOffset(70, 18)
		local hit = mk("TextButton", {
			Text = "", AutoButtonColor = false, BackgroundTransparency = 1,
			Position = UDim2.new(0, 10, 0, 24), Size = UDim2.new(1, -20, 0, 20), ZIndex = 103,
		}, r)
		local bar = mk("Frame", {
			AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 0, 0.5, 0),
			Size = UDim2.new(1, 0, 0, 6), BackgroundColor3 = BG, BorderSizePixel = 0, ZIndex = 103,
		}, hit)
		mk("UICorner", { CornerRadius = UDim.new(1, 0) }, bar)
		local fill = mk("Frame", { Size = UDim2.fromScale(0, 1), BackgroundColor3 = ICE, BorderSizePixel = 0, ZIndex = 104 }, bar)
		mk("UICorner", { CornerRadius = UDim.new(1, 0) }, fill)
		local knob = circle({
			AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(14, 14),
			BackgroundColor3 = TXT, BorderSizePixel = 0, ZIndex = 105,
		}, bar)
		local mult = 10 ^ (dec or 0)
		local function show(v)
			local f = math.clamp((v - mn) / (mx - mn), 0, 1)
			fill.Size = UDim2.fromScale(f, 1)
			knob.Position = UDim2.new(f, 0, 0.5, 0)
			vl.Text = (dec and dec > 0) and string.format("%." .. dec .. "f", v) or tostring(math.floor(v + 0.5))
		end
		local function setFromX(x)
			local f = math.clamp((x - hit.AbsolutePosition.X) / math.max(hit.AbsoluteSize.X, 1), 0, 1)
			local v = math.floor((mn + f * (mx - mn)) * mult + 0.5) / mult
			tbl[key] = v
			show(v)
		end
		show(tbl[key] or mn)
		hit.InputBegan:Connect(function(input)
			if isPointer(input) then
				activeSlider = setFromX
				setFromX(input.Position.X)
				input.Changed:Connect(function()
					if input.UserInputState == Enum.UserInputState.End and activeSlider == setFromX then
						activeSlider = nil
					end
				end)
			end
		end)
	end

	local function pChoice(panel, text, options, tbl, key)
		local r = newRow(panel, 34)
		local l = newLabel(r, text, 13, TXT)
		l.Position = UDim2.fromOffset(10, 0)
		l.Size = UDim2.new(1, -130, 1, 0)
		local b = mk("TextButton", {
			AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -8, 0.5, 0), Size = UDim2.fromOffset(110, 24),
			BackgroundColor3 = BG, BorderSizePixel = 0, AutoButtonColor = false, Font = Enum.Font.GothamMedium,
			TextSize = 12, TextColor3 = ICE, Text = tostring(tbl[key] or options[1]), ZIndex = 103,
		}, r)
		mk("UICorner", { CornerRadius = UDim.new(0, 6) }, b)
		mk("UIStroke", { Color = ICE, Thickness = 1, Transparency = 0.55 }, b)
		b.Activated:Connect(function()
			local idx = 1
			for i, o in ipairs(options) do if o == tbl[key] then idx = i break end end
			local nextOpt = options[idx % #options + 1]
			tbl[key] = nextOpt
			b.Text = tostring(nextOpt)
		end)
	end

	local function pButton(panel, text, fn)
		local b = mk("TextButton", {
			Size = UDim2.new(1, 0, 0, 34), BackgroundColor3 = Color3.fromRGB(100, 100, 108), BorderSizePixel = 0,
			AutoButtonColor = true, Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = TXT,
			Text = text, LayoutOrder = nxt(), ZIndex = 102,
		}, panel)
		mk("UICorner", { CornerRadius = UDim.new(0, 8) }, b)
		b.Activated:Connect(fn)
	end

	local function pSwatches(panel)
		local grid = mk("Frame", {
			Size = UDim2.new(1, 0, 0, 68), BackgroundTransparency = 1, BorderSizePixel = 0,
			LayoutOrder = nxt(), ZIndex = 102,
		}, panel)
		mk("UIGridLayout", {
			CellSize = UDim2.fromOffset(44, 28), CellPadding = UDim2.fromOffset(6, 6),
			SortOrder = Enum.SortOrder.LayoutOrder,
		}, grid)
		for i, preset in ipairs({
			Color3.fromRGB(255, 80, 80), Color3.fromRGB(80, 255, 120),
			Color3.fromRGB(255, 220, 80), Color3.fromRGB(255, 100, 200),
		}) do
			local sw = mk("TextButton", {
				Text = "", BackgroundColor3 = preset, BorderSizePixel = 0, AutoButtonColor = false,
				LayoutOrder = i, ZIndex = 103,
			}, grid)
			mk("UICorner", { CornerRadius = UDim.new(0, 7) }, sw)
			mk("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 1.2, Transparency = 0.3 }, sw)
			sw.Activated:Connect(function()
				g.BlazeTrajColor = preset
				g.BlazeTrajRainbow = false
			end)
		end
	end

	local B = {}
	B["Reach HBH"] = function(p)
		pToggle(p, "Enabled", g, "BlazeReachHBHEnabled")
		pSlider(p, "Reach Size", 4.1, 10, g, "BlazeReachHBH", 1)
	end
	B["Auto Sneaky"] = function(p)
		pToggle(p, "Enabled", g.BallReach, "enabled")
		pSlider(p, "Reach Size", 4.0, 10, g.BallReach, "reach", 1)
		pToggle(p, "Air Only", g.BallReach, "airOnly")
	end
	B["Sneaky V2"] = function(p)
		local c = g.SneakyV2Config
		pToggle(p, "Enabled", c, "enabled")
		pSlider(p, "Reach", 1, 7, c, "reach", 1)
		pSlider(p, "Buffer", 0.1, 1.0, c, "buffer", 2)
		pSlider(p, "Y-Drop", -1.0, 2.0, c, "yDrop", 2)
	end
	B["Auto Juggle"] = function(p)
		local c = g.AutoJuggleConfig
		pToggle(p, "Enabled", c, "enabled", function(v)
			if v then loadScriptOnce("auto_juggle", SCRIPT_AUTO_JUGGLE) end
		end)
		pSlider(p, "Reach", 1, 7, c, "reach", 1)
		pSlider(p, "Height", 1, 6, c, "height", 1)
		pSlider(p, "Sticky Pull", 0, 5, c, "sticky", 1)
		pToggle(p, "Goal Directed", c, "goalDirected")
		pSlider(p, "Redirect Power", 0, 100, c, "redirectPower", 0)
	end
	B["AimPass"] = function(p)
		local c = g.AimPassConfig
		pToggle(p, "Enabled", c, "enabled")
		pToggle(p, "Teammates Only", c, "teammatesOnly")
		pChoice(p, "Target", { "Look At", "Tactical (Goal)", "RW", "LW", "CDM", "GK" }, c, "targetMode")
		pToggle(p, "Through Ball", c, "throughBallEnabled")
		pSlider(p, "Through Distance", 5, 60, c, "throughBallDistance", 0)
		pSlider(p, "Minimum Power", 10, 85, c, "minPower", 0)
		pSlider(p, "Maximum Power", 10, 85, c, "maxPassPower", 0)
		pSlider(p, "Lob Height", 15, 100, c, "lobHeight", 0)
	end
	B["Aimbot"] = function(p)
		local c = g.AimbotConfig
		pToggle(p, "Enabled", c, "enabled")
		pToggle(p, "Random Aim", c, "randomAim")
		pToggle(p, "Furthest Corner", c, "furthestCorner")
		pChoice(p, "Corner", { "Center", "TopRight", "TopLeft", "BottomRight", "BottomLeft" }, c, "corner")
		pToggle(p, "Miss Chance", c, "missChanceEnabled")
		pSlider(p, "Max Power", 20, 150, c, "maxPower", 0)
		pToggle(p, "Top Corner Mode", c, "topCornerMode")
		pToggle(p, "Auto Detect Goal", c, "autoDetectGoal")
		pChoice(p, "Manual Goal", { "A", "B" }, c, "goal")
		pToggle(p, "Curve", c, "curveEnabled")
		pSlider(p, "Curve Power", 5, 50, c, "curvePower", 0)
		pToggle(p, "Random Curve", c, "curveOnlyEnabled")
		pToggle(p, "Auto Header", c, "autoHeader")
	end
	B["Auto GK"] = function(p)
		pToggle(p, "Auto GK", g.AutoGKConfig, "enabled", function(v)
			if v then loadScriptOnce("auto_gk", SCRIPT_AUTO_GK) end
		end)
		pToggle(p, "Auto Ground Save", g.AutoGroundSaveConfig, "enabled", function(v)
			if v then loadScriptOnce("auto_gk", SCRIPT_AUTO_GK) end
		end)
	end
	B["Auto Ground Save"] = B["Auto GK"]
	B["Ball ESP"] = function(p) pToggle(p, "Enabled", g, "BlazeBallESP") end
	B["Trajectory"] = function(p)
		pToggle(p, "Enabled", g.BallPredictor, "enabled", function(v)
			if v then loadScriptOnce("trajectory", SCRIPT_TRAJECTORY) end
		end)
		pToggle(p, "Rainbow Mode", g, "BlazeTrajRainbow")
		pSwatches(p)
	end
	B["Rank Bypass"] = function(p)
		pToggle(p, "Enabled", g.RankBypass, "enabled", function()
			loadScriptOnce("rank_bypass", SCRIPT_RANK_BYPASS)
		end)
		pChoice(p, "Rank", { "academy", "cup", "elite", "futsal", "junior", "pro", "procup", "quest", "street", "1vs1", "2vs2" },
			g.RankBypass, "selectedRank")
		pButton(p, "Teleport", function()
			loadScriptOnce("rank_bypass", SCRIPT_RANK_BYPASS)
			task.wait(0.1)
			if g.RankBypass_Teleport then g.RankBypass_Teleport(g.RankBypass.selectedRank) end
		end)
	end

	local function openPopup(name)
		closePopup()
		local builder = B[name]
		if not builder then return end
		order = 0

		backdrop = mk("TextButton", {
			Name = "SettingsBackdrop", Text = "", Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.5,
			BorderSizePixel = 0, AutoButtonColor = false, ZIndex = 99,
		}, gui)
		backdrop.Activated:Connect(closePopup)

		local vp = vpSize()
		local pw, ph = 290, math.min(340, vp.Y - 40)
		popup = mk("Frame", {
			Name = "SettingsPopup", Size = UDim2.fromOffset(pw, ph),
			Position = UDim2.fromOffset(math.floor((vp.X - pw) / 2), math.floor((vp.Y - ph) / 2)),
			BackgroundColor3 = BG, BackgroundTransparency = 0.04, BorderSizePixel = 0,
			ClipsDescendants = true, ZIndex = 100,
		}, gui)
		mk("UICorner", { CornerRadius = UDim.new(0, 14) }, popup)
		-- Dynamic shiny light/dark silver-white mixed outline for popup
		BlazeOutline.apply(popup, 1.8, 0.05)

		local pop = mk("UIScale", { Scale = 0.9 }, popup)
		TweenService:Create(pop, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play()

		local header = mk("Frame", {
			Size = UDim2.new(1, 0, 0, 38), BackgroundColor3 = BG2, BorderSizePixel = 0, ZIndex = 101,
		}, popup)
		local title = newLabel(header, name, 15, TXT)
		title.Font = Enum.Font.GothamBold
		title.Position = UDim2.fromOffset(12, 0)
		title.Size = UDim2.new(1, -46, 1, 0)
		title.TextTruncate = Enum.TextTruncate.AtEnd
		title.ZIndex = 102
		local sparkle = newLabel(header, "❄", 12, Color3.fromRGB(230, 230, 235), Enum.TextXAlignment.Right)
		sparkle.Position = UDim2.new(1, -52, 0, 0)
		sparkle.Size = UDim2.new(0, 14, 1, 0)

		local closeX = mk("TextButton", {
			Text = "X", Font = Enum.Font.GothamBold, TextSize = 14, TextColor3 = TXT,
			BackgroundColor3 = BG, BorderSizePixel = 0, AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -6, 0.5, 0), Size = UDim2.fromOffset(26, 26), AutoButtonColor = false, ZIndex = 103,
		}, header)
		mk("UICorner", { CornerRadius = UDim.new(0, 7) }, closeX)
		closeX.Activated:Connect(closePopup)

		local myPopup = popup
		header.InputBegan:Connect(function(input)
			if isPointer(input) and popup == myPopup then
				beginDrag(input, myPopup, pw, ph)
			end
		end)

		local content = mk("ScrollingFrame", {
			Size = UDim2.new(1, -12, 1, -48), Position = UDim2.fromOffset(6, 44), BackgroundTransparency = 1,
			BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = ICE,
			CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, ZIndex = 101,
		}, popup)
		mk("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, content)
		mk("UIPadding", { PaddingRight = UDim.new(0, 4), PaddingBottom = UDim.new(0, 8) }, content)

		local ok, err = pcall(builder, content)
		if not ok then warn("[Blaze] widget popup failed: " .. tostring(err)) end
	end

	local movedDist, tap, visuals = {}, {}, {}
	local vp0 = vpSize()
	for i, spec in ipairs(specs) do
		local color = Xmas.COLORS[(i - 1) % #Xmas.COLORS + 1]
		local x0 = math.clamp(math.floor(vp0.X * 0.85 - 20), 0, math.max(vp0.X - BTN_W, 0))
		local y0 = math.floor(vp0.Y * 0.08) + (i - 1) * 40
		movedDist[i] = 0

		local btn = mk("TextButton", {
			Name = spec.name, Size = UDim2.fromOffset(BTN_W, BTN_H), Position = UDim2.fromOffset(x0, y0),
			BackgroundColor3 = BG, BackgroundTransparency = 0.12, BorderSizePixel = 0,
			Text = "", AutoButtonColor = false, Visible = false, ZIndex = 10,
		}, gui)
		mk("UICorner", { CornerRadius = UDim.new(0, 9) }, btn)
		-- Dynamic shiny light/dark silver-white mixed outline for each floating widget button
		local stroke = BlazeOutline.apply(btn, 1.4, 0.35)
		local glow = circle({
			AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(16, BTN_H / 2),
			Size = UDim2.fromOffset(26, 26), BackgroundColor3 = color, BackgroundTransparency = 1,
			BorderSizePixel = 0, ZIndex = 11,
		}, btn)
		local dot = circle({
			AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(16, BTN_H / 2),
			Size = UDim2.fromOffset(10, 10), BackgroundColor3 = color:Lerp(Color3.new(0, 0, 0), 0.65),
			BorderSizePixel = 0, ZIndex = 12,
		}, btn)
		local nameLbl = mk("TextLabel", {
			BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, TextSize = 13, TextColor3 = TXT,
			Text = spec.name, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
			Position = UDim2.fromOffset(32, 0), Size = UDim2.new(1, -66, 1, 0), ZIndex = 12,
		}, btn)
		local stateLbl = mk("TextLabel", {
			BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = MUTED,
			Text = "OFF", TextXAlignment = Enum.TextXAlignment.Right,
			AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 0), Size = UDim2.fromOffset(30, BTN_H), ZIndex = 12,
		}, btn)

		btn.InputBegan:Connect(function(input)
			if isPointer(input) then
				movedDist[i] = 0
				if not g.BlazeWidgetLocked then
					beginDrag(input, btn, BTN_W, BTN_H, function(m)
						if m > movedDist[i] then movedDist[i] = m end
					end)
				end
			end
		end)

		btn.Activated:Connect(function()
			if movedDist[i] > 16 then
				movedDist[i] = 0
				tap[i] = nil
				return
			end
			movedDist[i] = 0
			local now = os.clock()
			local st = tap[i]
			if not st or (now - st.last) > TRIPLE_TAP_WINDOW then
				tap[i] = { count = 1, last = now, orig = spec.get() }
				spec.set(not spec.get())
				task.delay(TRIPLE_TAP_WINDOW + 0.05, function()
					local cur = tap[i]
					if cur and (os.clock() - cur.last) >= TRIPLE_TAP_WINDOW then tap[i] = nil end
				end)
			else
				st.count = st.count + 1
				st.last = now
				if st.count >= 3 then
					spec.set(st.orig)
					tap[i] = nil
					openPopup(spec.name)
				else
					spec.set(not spec.get())
				end
			end
		end)

		visuals[i] = {
			btn = btn, spec = spec, color = color, dot = dot, glow = glow, stroke = stroke, state = stateLbl,
			tint = (i % 2 == 1) and Color3.fromRGB(42, 42, 46) or Color3.fromRGB(24, 24, 28),
		}
		Widgets.buttons[i] = { btn = btn, name = spec.name }
	end

	local acc = 0
	conns[#conns + 1] = RunService.Heartbeat:Connect(function(dt)
		acc = acc + dt
		if acc < 0.05 then return end
		acc = 0
		local t = os.clock()
		for i, v in ipairs(visuals) do
			if v.btn.Visible then
				local on = v.spec.get() and true or false
				if on then
					local w = 0.5 + 0.5 * math.sin(t * 3 + i)
					v.dot.BackgroundColor3 = v.color:Lerp(Color3.new(1, 1, 1), 0.15 * w)
					v.glow.BackgroundTransparency = 0.72 - 0.15 * w
					v.stroke.Thickness = 2.0
					v.stroke.Transparency = 0.05
					v.state.Text = "ON"
					v.state.TextColor3 = v.color
					v.btn.BackgroundColor3 = v.tint
				else
					v.dot.BackgroundColor3 = v.color:Lerp(Color3.new(0, 0, 0), 0.65)
					v.glow.BackgroundTransparency = 1
					v.stroke.Thickness = 1.4
					v.stroke.Transparency = 0.35
					v.state.Text = "OFF"
					v.state.TextColor3 = MUTED
					v.btn.BackgroundColor3 = BG
				end
			end
		end
	end)

	function Widgets.setVisible(i, v)
		local b = Widgets.buttons[i]
		if b then b.btn.Visible = v and true or false end
	end

	function Widgets.destroy()
		closePopup()
		for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
		pcall(function() gui:Destroy() end)
	end
end

do
	local ok, err = pcall(Widgets.build)
	if not ok then warn("[Blaze] widgets failed to build: " .. tostring(err)) end
end

local Keybinds = { binds = {}, refs = {} }
do
	Keybinds.DEFAULTS = {
		["Reach HBH"] = "F1", ["Auto Sneaky"] = "F2", ["Sneaky V2"] = "F3",
		["Auto Juggle"] = "F4", ["Aimbot"] = "F6",
		["Auto GK"] = "F7", ["Trajectory"] = "F8", ["AimPass"] = "F9",
	}
	Keybinds.KEYS = {
		"None", "F1", "F2", "F3", "F4", "F5", "F6", "F7", "F8", "F9", "F10", "F11", "F12",
		"Z", "X", "C", "V", "B", "N", "M", "G", "H", "J", "K", "L",
		"Insert", "Home", "End", "Delete", "PageUp", "PageDown",
	}

	function Keybinds.keyOf(name)
		if not name or name == "None" then return nil end
		local ok, k = pcall(function() return Enum.KeyCode[name] end)
		return ok and k or nil
	end

	function Keybinds.toggle(name)
		local spec
		for _, sp in ipairs(Widgets.specs or {}) do
			if sp.name == name then spec = sp break end
		end
		if not spec then return end
		local v = not spec.get()
		local ref = Keybinds.refs[name]
		if ref then pcall(function() ref:Set(v) end) end
		if (spec.get() and true or false) ~= v then spec.set(v) end
	end

	UserInputService.InputBegan:Connect(function(input, processed)
		if processed then return end
		if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
		for name, key in pairs(Keybinds.binds) do
			if key and input.KeyCode == key then
				Keybinds.toggle(name)
				return
			end
		end
	end)
end

local function r1(v) return math.floor(v * 10 + 0.5) / 10 end

getgenv().AutoJuggleConfig = getgenv().AutoJuggleConfig or { enabled = false, reach = 4.6, height = 1.5, sticky = 2.0, goalDirected = false, redirectPower = 25 }
getgenv().BallPredictor = getgenv().BallPredictor or { enabled = false }
getgenv().SneakyV2Config = getgenv().SneakyV2Config or { enabled = false, reach = 4.5 }

local SkillsTab = Window:Tab({ Title = "Skills", Icon = "star" })
local AimTab = Window:Tab({ Title = "Aimbot", Icon = "crosshair" })
local ScriptsTab = Window:Tab({ Title = "GK Skill", Icon = "shield" })
local ReachTab = Window:Tab({ Title = "Reach", Icon = "move" })
local VisualsTab = Window:Tab({ Title = "Visuals", Icon = "eye" })
local WidgetsTab = Window:Tab({ Title = "Widgets", Icon = "layout-grid" })
local KeybindsTab = Window:Tab({ Title = "Keybinds", Icon = "keyboard" })
local PerfTab = Window:Tab({ Title = "Performance", Icon = "zap" })
local SettingsTab = Window:Tab({ Title = "Settings", Icon = "settings" })

SkillsTab:Section({ Title = "Auto Sneaky" })
Keybinds.refs["Auto Sneaky"] = SkillsTab:Toggle({ Title = "Enable", Value = getgenv().BallReach.enabled, Callback = function(v) getgenv().BallReach.enabled = v end })
SkillsTab:Slider({ Title = "Reach", Value = { Min = 4.0, Max = 10.0, Default = getgenv().BallReach.reach or 4.0 }, Step = 0.1, Callback = function(v) getgenv().BallReach.reach = r1(v) end })
SkillsTab:Toggle({ Title = "Air Only", Value = getgenv().BallReach.airOnly ~= false, Callback = function(v) getgenv().BallReach.airOnly = v end })
SkillsTab:Toggle({ Title = "Cosmetic Spin", Value = getgenv().BallReach.cosmeticSpin ~= false, Callback = function(v) getgenv().BallReach.cosmeticSpin = v end })
SkillsTab:Slider({ Title = "Aim Bias", Value = { Min = 0, Max = 1, Default = getgenv().BallReach.aimBias or 0.7 }, Step = 0.05, Callback = function(v) getgenv().BallReach.aimBias = r1(v) end })
SkillsTab:Dropdown({
	Title = "Height Level",
	Values = { "Low", "High", "Extra High" },
	Value = getgenv().BallReach.heightLevel or "High",
	Callback = function(opt) getgenv().BallReach.heightLevel = opt end,
})

SkillsTab:Section({ Title = "Sneaky V2" })
Keybinds.refs["Sneaky V2"] = SkillsTab:Toggle({ Title = "Enable Sneaky V2", Value = getgenv().SneakyV2Config.enabled, Callback = function(v) getgenv().SneakyV2Config.enabled = v end })
SkillsTab:Slider({ Title = "V2 Reach", Value = { Min = 4.0, Max = 10.0, Default = getgenv().SneakyV2Config.reach or 4.5 }, Step = 0.1, Callback = function(v) getgenv().SneakyV2Config.reach = r1(v) end })

SkillsTab:Section({ Title = "Auto Juggle" })
Keybinds.refs["Auto Juggle"] = SkillsTab:Toggle({
	Title = "Enable Juggle",
	Value = getgenv().AutoJuggleConfig.enabled,
	Callback = function(v)
		getgenv().AutoJuggleConfig.enabled = v
		if v then loadScriptOnce("auto_juggle", SCRIPT_AUTO_JUGGLE) end
	end,
})
SkillsTab:Slider({ Title = "Reach", Value = { Min = 1, Max = 7, Default = getgenv().AutoJuggleConfig.reach or 4.6 }, Step = 0.1, Callback = function(v) getgenv().AutoJuggleConfig.reach = r1(v) end })
SkillsTab:Slider({ Title = "Height", Value = { Min = 1, Max = 6, Default = getgenv().AutoJuggleConfig.height or 1.5 }, Step = 0.1, Callback = function(v) getgenv().AutoJuggleConfig.height = r1(v) end })
SkillsTab:Slider({ Title = "Sticky Pull", Value = { Min = 0, Max = 5, Default = getgenv().AutoJuggleConfig.sticky or 2.0 }, Step = 0.1, Callback = function(v) getgenv().AutoJuggleConfig.sticky = r1(v) end })
SkillsTab:Toggle({ Title = "Goal Directed", Value = getgenv().AutoJuggleConfig.goalDirected, Callback = function(v) getgenv().AutoJuggleConfig.goalDirected = v end })
SkillsTab:Slider({ Title = "Redirect Power", Value = { Min = 0, Max = 100, Default = getgenv().AutoJuggleConfig.redirectPower or 25 }, Step = 1, Callback = function(v) getgenv().AutoJuggleConfig.redirectPower = math.floor(v + 0.5) end })

AimTab:Section({ Title = "Aimbot" })
Keybinds.refs["Aimbot"] = AimTab:Toggle({ Title = "Enable Aimbot", Value = getgenv().AimbotConfig.enabled, Callback = function(v) getgenv().AimbotConfig.enabled = v end })
AimTab:Toggle({ Title = "Auto Detect Enemy Goal", Value = getgenv().AimbotConfig.autoDetectGoal ~= false, Callback = function(v) getgenv().AimbotConfig.autoDetectGoal = v end })
AimTab:Dropdown({
	Title = "Manual Goal",
	Values = { "A", "B" },
	Value = getgenv().AimbotConfig.goal or "B",
	Callback = function(opt)
		getgenv().AimbotConfig.goal = opt
		getgenv().AimbotConfig.autoDetectGoal = false
	end,
})
AimTab:Dropdown({
	Title = "Corner",
	Values = { "Center", "TopRight", "TopLeft", "BottomRight", "BottomLeft" },
	Value = getgenv().AimbotConfig.corner or "Center",
	Callback = function(opt) getgenv().AimbotConfig.corner = opt end,
})
AimTab:Toggle({ Title = "Curve", Value = getgenv().AimbotConfig.curveEnabled, Callback = function(v) getgenv().AimbotConfig.curveEnabled = v end })
AimTab:Toggle({ Title = "Curve Only", Value = getgenv().AimbotConfig.curveOnlyEnabled, Callback = function(v) getgenv().AimbotConfig.curveOnlyEnabled = v end })
AimTab:Toggle({ Title = "Auto Header", Value = getgenv().AimbotConfig.autoHeader, Callback = function(v) getgenv().AimbotConfig.autoHeader = v end })
AimTab:Toggle({ Title = "Top Corner Mode", Value = getgenv().AimbotConfig.topCornerMode, Callback = function(v) getgenv().AimbotConfig.topCornerMode = v end })
AimTab:Toggle({ Title = "Random Aim", Value = getgenv().AimbotConfig.randomAim, Callback = function(v) getgenv().AimbotConfig.randomAim = v end })
AimTab:Toggle({ Title = "Furthest Corner", Value = getgenv().AimbotConfig.furthestCorner, Callback = function(v) getgenv().AimbotConfig.furthestCorner = v end })
AimTab:Slider({ Title = "Max Power", Value = { Min = 20, Max = 120, Default = getgenv().AimbotConfig.maxPower or 85 }, Step = 1, Callback = function(v) getgenv().AimbotConfig.maxPower = math.floor(v + 0.5) end })

AimTab:Section({ Title = "AimPass" })
local pass = getgenv().AimPassConfig
Keybinds.refs["AimPass"] = AimTab:Toggle({ Title = "Enable AimPass", Value = pass.enabled, Callback = function(v) pass.enabled = v end })
AimTab:Toggle({ Title = "Teammates Only", Value = pass.teammatesOnly, Callback = function(v) pass.teammatesOnly = v end })
local function passPlayerNames()
  local names = { "None" }
  for _, p in ipairs(Players:GetPlayers()) do if p ~= player then table.insert(names, p.Name) end end
  return names
end
local modes = { "Look At", "Tactical (Goal)", "RW", "LW", "CDM", "GK" }
for _, name in ipairs(passPlayerNames()) do if name ~= "None" then table.insert(modes,name) end end
local passModeDrop = AimTab:Dropdown({ Title = "Target Override", Values = modes, Value = pass.targetMode, Callback = function(v) pass.targetMode = v end })
AimTab:Button({ Title = "Refresh Players", Callback = function()
  local fresh = { "Look At", "Tactical (Goal)", "RW", "LW", "CDM", "GK" }
  for _, name in ipairs(passPlayerNames()) do if name ~= "None" then table.insert(fresh,name) end end
  pcall(function() passModeDrop:Refresh(fresh) end)
end })
AimTab:Section({ Title = "Player Assignments" })
for _, role in ipairs({ "RW", "LW", "CDM", "GK" }) do
  AimTab:Dropdown({ Title = "Assign " .. role, Values = passPlayerNames(), Value = "None", Callback = function(name)
    pass.assignedPositions[role] = name == "None" and nil or Players:FindFirstChild(name)
  end })
end
AimTab:Section({ Title = "Pass Physics" })
AimTab:Toggle({ Title = "Through Balls", Value = pass.throughBallEnabled, Callback = function(v) pass.throughBallEnabled = v end })
AimTab:Slider({ Title = "Through Distance", Value = { Min = 5, Max = 60, Default = pass.throughBallDistance }, Step = 1, Callback = function(v) pass.throughBallDistance = v end })
AimTab:Slider({ Title = "Minimum Power", Value = { Min = 10, Max = 85, Default = pass.minPower }, Step = 1, Callback = function(v) pass.minPower = v end })
AimTab:Slider({ Title = "Maximum Power", Value = { Min = 10, Max = 85, Default = pass.maxPassPower }, Step = 1, Callback = function(v) pass.maxPassPower = v end })
AimTab:Slider({ Title = "Lob Height", Value = { Min = 15, Max = 100, Default = pass.lobHeight }, Step = 1, Callback = function(v) pass.lobHeight = v end })
ScriptsTab:Section({ Title = "Auto GK" })
Keybinds.refs["Auto GK"] = ScriptsTab:Toggle({
	Title = "Enable Auto GK",
	Value = getgenv().AutoGKConfig.enabled,
	Callback = function(v)
		getgenv().AutoGKConfig.enabled = v
		if v then loadScriptOnce("auto_gk", SCRIPT_AUTO_GK) end
	end,
})
Keybinds.refs["Auto Ground Save"] = ScriptsTab:Toggle({
	Title = "Auto Ground Save",
	Value = getgenv().AutoGroundSaveConfig.enabled,
	Callback = function(v)
		getgenv().AutoGroundSaveConfig.enabled = v
		if v then loadScriptOnce("auto_gk", SCRIPT_AUTO_GK) end
	end,
})

ScriptsTab:Section({ Title = "Touch / Deny" })
ScriptsTab:Toggle({ Title = "Touch Reach", Value = getgenv().TouchReachConfig.enabled, Callback = function(v) getgenv().TouchReachConfig.enabled = v end })
ScriptsTab:Slider({ Title = "Touch Reach Range", Value = { Min = 4.1, Max = 10.0, Default = getgenv().TouchReachConfig.reach or 5.4 }, Step = 0.1, Callback = function(v) getgenv().TouchReachConfig.reach = r1(v) end })
ScriptsTab:Toggle({ Title = "Block Deny Events", Value = getgenv().TouchReachConfig.blockDeny, Callback = function(v) getgenv().TouchReachConfig.blockDeny = v end })

ScriptsTab:Section({ Title = "Rank Bypass" })
Keybinds.refs["Rank Bypass"] = ScriptsTab:Toggle({
	Title = "Enable Rank Bypass",
	Value = getgenv().RankBypass and getgenv().RankBypass.enabled,
	Callback = function(v)
		getgenv().RankBypass = getgenv().RankBypass or {}
		getgenv().RankBypass.enabled = v
		if v then loadScriptOnce("rank_bypass", SCRIPT_RANK_BYPASS) end
	end,
})
ScriptsTab:Dropdown({
	Title = "Rank",
	Values = { "academy", "cup", "elite", "futsal", "junior", "pro", "procup", "quest", "street", "1vs1", "2vs2" },
	Value = (getgenv().RankBypass and getgenv().RankBypass.selectedRank) or "pro",
	Callback = function(opt)
		getgenv().RankBypass = getgenv().RankBypass or {}
		getgenv().RankBypass.selectedRank = opt
		loadScriptOnce("rank_bypass", SCRIPT_RANK_BYPASS)
		if getgenv().RankBypass_Teleport then
			pcall(getgenv().RankBypass_Teleport, opt)
		end
	end,
})

ReachTab:Section({ Title = "Reach HBH" })
Keybinds.refs["Reach HBH"] = ReachTab:Toggle({ Title = "Enable", Value = getgenv().BlazeReachHBHEnabled, Callback = function(v) getgenv().BlazeReachHBHEnabled = v end })
ReachTab:Slider({ Title = "Range", Value = { Min = 4.0, Max = 12.0, Default = getgenv().BlazeReachHBH or 5 }, Step = 0.1, Callback = function(v) getgenv().BlazeReachHBH = r1(v) end })

VisualsTab:Section({ Title = "Trajectory" })
Keybinds.refs["Trajectory"] = VisualsTab:Toggle({
	Title = "Ball Trajectory",
	Value = getgenv().BallPredictor.enabled,
	Callback = function(v)
		getgenv().BallPredictor.enabled = v
		if v then loadScriptOnce("trajectory", SCRIPT_TRAJECTORY) end
	end,
})
local RainbowToggle = VisualsTab:Toggle({
	Title = "Rainbow Mode",
	Value = getgenv().BlazeTrajRainbow,
	Callback = function(v) getgenv().BlazeTrajRainbow = v end,
})

VisualsTab:Toggle({ Title = "Ball ESP", Value = getgenv().BlazeBallESP, Callback = function(v) getgenv().BlazeBallESP = v end })
VisualsTab:Section({ Title = "ESP Colour" })
for _, preset in ipairs({
  { name = "Red",    fill = Color3.fromRGB(220, 20, 60),   outline = Color3.fromRGB(255, 182, 193) },
  { name = "Silver", fill = Color3.fromRGB(192, 192, 200), outline = Color3.fromRGB(240, 240, 250) },
  { name = "Purple", fill = Color3.fromRGB(138, 43, 226),  outline = Color3.fromRGB(221, 160, 221) },
  { name = "Cyan",   fill = Color3.fromRGB(0, 220, 230),   outline = Color3.fromRGB(180, 255, 255) },
  { name = "Yellow", fill = Color3.fromRGB(255, 215, 0),   outline = Color3.fromRGB(255, 250, 190) },
}) do
  VisualsTab:Button({
    Title = preset.name,
    Callback = function()
      getgenv().BlazeBallColor = preset
      if ballESPHighlight then
        ballESPHighlight.FillColor = preset.fill
        ballESPHighlight.OutlineColor = preset.outline
      end
    end,
  })
end
VisualsTab:Slider({ Title = "Trajectory Dot Size", Value = { Min = 0.2, Max = 3, Default = getgenv().BlazeTrajectorySettings.size }, Step = 0.1, Callback = function(v) getgenv().BlazeTrajectorySettings.size = v end })
VisualsTab:Dropdown({ Title = "Trajectory Shape", Values = { "Ball", "Block", "Cylinder" }, Value = "Ball", Callback = function(v)
  local shapes = { Ball = Enum.PartType.Ball, Block = Enum.PartType.Block, Cylinder = Enum.PartType.Cylinder }
  getgenv().BlazeTrajectorySettings.shape = shapes[v] or Enum.PartType.Ball
end })
VisualsTab:Section({ Title = "Line Colour" })
for _, preset in ipairs({
 { name = "Red", color = Color3.fromRGB(255,80,80) },
 { name = "Green", color = Color3.fromRGB(80,255,120) },
 { name = "Yellow", color = Color3.fromRGB(255,220,80) },
 { name = "Pink", color = Color3.fromRGB(255,100,200) },
}) do
	VisualsTab:Button({
		Title = preset.name,
		Callback = function()
			getgenv().BlazeTrajColor = preset.color
			getgenv().BlazeTrajRainbow = false
			pcall(function() RainbowToggle:Set(false) end)
		end,
	})
end

WidgetsTab:Section({ Title = "Floating quick buttons" })
WidgetsTab:Toggle({
	Title = "Lock Widget Positions",
	Value = getgenv().BlazeWidgetLocked,
	Callback = function(v) getgenv().BlazeWidgetLocked = v end,
})
local widgetToggles = {}
for i, wb in ipairs(Widgets.buttons) do
	widgetToggles[i] = WidgetsTab:Toggle({
		Title = "Show " .. wb.name,
		Value = wb.btn.Visible,
		Callback = function(v) Widgets.setVisible(i, v) end,
	})
end
WidgetsTab:Button({
	Title = "Show All",
	Callback = function()
		for i, t in ipairs(widgetToggles) do
			Widgets.setVisible(i, true)
			pcall(function() t:Set(true) end)
		end
	end,
})
WidgetsTab:Button({
	Title = "Hide All",
	Callback = function()
		for i, t in ipairs(widgetToggles) do
			Widgets.setVisible(i, false)
			pcall(function() t:Set(false) end)
		end
	end,
})
WidgetsTab:Paragraph({
	Title = "Tip",
	Desc = "Tap a widget to toggle it. Triple-tap fast (within 0.35s) to open its settings popup. Drag to move, or lock positions above.",
})
pcall(function()
	if Window.OnDestroy then Window:OnDestroy(function() Widgets.destroy() end) end
end)

KeybindsTab:Section({ Title = "Window" })
KeybindsTab:Dropdown({
	Title = "Toggle Window",
	Values = { "RightShift", "RightControl", "LeftAlt", "RightAlt", "Insert", "Home", "End", "Delete" },
	Value = "RightShift",
	Callback = function(name)
		pcall(function() Window:SetToggleKey(Enum.KeyCode[name]) end)
	end,
})
KeybindsTab:Section({ Title = "Feature Keybinds" })
for _, spec in ipairs(Widgets.specs or {}) do
	local def = Keybinds.DEFAULTS[spec.name] or "None"
	Keybinds.binds[spec.name] = Keybinds.keyOf(def)
	KeybindsTab:Dropdown({
		Title = spec.name,
		Values = Keybinds.KEYS,
		Value = def,
		Callback = function(opt) Keybinds.binds[spec.name] = Keybinds.keyOf(opt) end,
	})
end
KeybindsTab:Paragraph({
	Title = "Tip",
	Desc = "Pick a key per feature (None = unbound). Press it in-game to toggle, even with the window closed. Switches and widgets stay in sync.",
})

do
	local Perf = { fps = false, tex = false, anti = false, mode = false, els = {} }
	local origQuality, origShadows, origFog, origMesh, prev
	local lightOrig = setmetatable({}, { __mode = "k" })
	local fxOrig = setmetatable({}, { __mode = "k" })
	local fxConns = {}

	local function isFx(o)
		return o:IsA("ParticleEmitter") or o:IsA("Trail") or o:IsA("Beam")
			or o:IsA("Smoke") or o:IsA("Fire") or o:IsA("Sparkles")
	end

	local function killFx(o)
		if fxOrig[o] ~= nil then return end
		local ok, en = pcall(function() return o.Enabled end)
		if not ok then return end
		fxOrig[o] = en
		pcall(function() o.Enabled = false end)
		fxConns[#fxConns + 1] = o:GetPropertyChangedSignal("Enabled"):Connect(function()
			if Perf.anti and o.Enabled then pcall(function() o.Enabled = false end) end
		end)
	end

	function Perf.setFPS(v)
		v = v and true or false
		if Perf.fps == v then return end
		Perf.fps = v
		getgenv().BlazeFPSBoost = v
		pcall(function() if setfpscap then setfpscap(v and 999 or 60) end end)
		pcall(function()
			if v then
				origShadows, origFog = Lighting.GlobalShadows, Lighting.FogEnd
				Lighting.GlobalShadows = false
				Lighting.FogEnd = 100000
			else
				Lighting.GlobalShadows = origShadows ~= false
				if origFog then Lighting.FogEnd = origFog end
			end
		end)
		pcall(function()
			for _, d in ipairs(Lighting:GetDescendants()) do
				pcall(function()
					if d:IsA("PostEffect") then
						if v then lightOrig[d] = d.Enabled; d.Enabled = false
						elseif lightOrig[d] ~= nil then d.Enabled = lightOrig[d]; lightOrig[d] = nil end
					elseif d:IsA("Atmosphere") then
						if v then lightOrig[d] = d.Density; d.Density = 0
						elseif lightOrig[d] ~= nil then d.Density = lightOrig[d]; lightOrig[d] = nil end
					end
				end)
			end
		end)
	end

	function Perf.setTex(v)
		v = v and true or false
		if Perf.tex == v then return end
		Perf.tex = v
		getgenv().BlazeLowTextures = v
		pcall(function()
			local st = settings()
			if v then
				origQuality = st.Rendering.QualityLevel
				st.Rendering.QualityLevel = Enum.QualityLevel.Level01
			else
				st.Rendering.QualityLevel = origQuality or Enum.QualityLevel.Level08
			end
		end)
	end

	function Perf.setAnti(v)
		v = v and true or false
		if Perf.anti == v then return end
		Perf.anti = v
		if v then
			pcall(function()
				local r = settings().Rendering
				origMesh = r.MeshPartDetailLevel
				r.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level04
			end)
			fxConns[#fxConns + 1] = workspace.DescendantAdded:Connect(function(o)
				if Perf.anti and isFx(o) then killFx(o) end
			end)
			task.spawn(function()
				local n = 0
				for _, o in ipairs(workspace:GetDescendants()) do
					if not Perf.anti then return end
					if isFx(o) then killFx(o) end
					n = n + 1
					if n % 500 == 0 then task.wait() end
				end
			end)
		else
			for _, c in ipairs(fxConns) do pcall(function() c:Disconnect() end) end
			fxConns = {}
			for o, en in pairs(fxOrig) do
				pcall(function() o.Enabled = en end)
			end
			fxOrig = setmetatable({}, { __mode = "k" })
			pcall(function()
				if origMesh then settings().Rendering.MeshPartDetailLevel = origMesh end
			end)
		end
	end

	function Perf.setMode(v)
		v = v and true or false
		if Perf.mode == v then return end
		Perf.mode = v
		Xmas.decorPaused = v
		if v then
			prev = { fps = Perf.fps, tex = Perf.tex, anti = Perf.anti }
			Perf.setFPS(true)
			Perf.setTex(true)
			Perf.setAnti(true)
		else
			local p = prev or {}
			Perf.setFPS(p.fps)
			Perf.setTex(p.tex)
			Perf.setAnti(p.anti)
		end
		for _, k in ipairs({ "fps", "tex", "anti" }) do
			local el = Perf.els[k]
			if el then pcall(function() el:Set(Perf[k]) end) end
		end
	end

	if getgenv().BlazeFPSBoost then Perf.setFPS(true) end
	if getgenv().BlazeLowTextures then Perf.setTex(true) end

	PerfTab:Section({ Title = "Performance Mode" })
	Perf.els.mode = PerfTab:Toggle({
		Title = "Performance Mode",
		Desc = "FPS Booster + Low Textures + Anti Lag in one, and pauses the window snow/lights.",
		Value = false,
		Callback = function(v) Perf.setMode(v) end,
	})
	PerfTab:Section({ Title = "Boost FPS and reduce load" })
	Perf.els.fps = PerfTab:Toggle({
		Title = "FPS Booster",
		Desc = "Uncaps fps, drops shadows, fog and post effects.",
		Value = getgenv().BlazeFPSBoost,
		Callback = function(v) Perf.setFPS(v) end,
	})
	Perf.els.tex = PerfTab:Toggle({
		Title = "Low Textures",
		Value = getgenv().BlazeLowTextures,
		Callback = function(v) Perf.setTex(v) end,
	})
	Perf.els.anti = PerfTab:Toggle({
		Title = "Anti Lag",
		Desc = "Kills particles, trails, beams, smoke and fire (new ones too) and lowers mesh detail.",
		Value = false,
		Callback = function(v) Perf.setAnti(v) end,
	})
end

SettingsTab:Section({ Title = "Theme" })
SettingsTab:Dropdown({
	Title = "UI Theme",
	Values = { "Blaze Silver", "Frost" },
	Value = "Blaze Silver",
	Callback = function(name) pcall(function() WindUI:SetTheme(name) end) end,
})
SettingsTab:Paragraph({
	Title = "Blaze Hub",
	Desc = "Ready. Use the floating diamond button or RightShift to toggle the window.",
})
