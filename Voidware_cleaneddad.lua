-- Recovered helpers (were undefined in the deobfuscated source)
new2 = function(className) return Instance.new(className) end
luraph_constant2 = function(xs, xo, ys, yo) return UDim2.new(xs, xo, ys, yo) end
-- This Luraph v14.7 file was deobfuscated in https://discord.gg/CD3WtGvTU3


-- the script's constants and globals (Luraph hoists them into one table)
local luraph_constants = {
	[15] = false,
	[16] = true,
	[55] = "table",
	[86] = nil --[[ function ]],
	[93] = nil --[[ function ]],
	[95] = nil --[[ function ]],
}

while true do
	local n = 57
	local Frame = new2("Frame")
	local exitTo8 = nil

	while true do
		if not (n > 57) then
			if n > 22 then
				Frame.Position = luraph_constant2(0, 0, 0, 0)
				n = 68
				Frame.Size = luraph_constant2(0, 284, 0, 245)
				continue
			end

			break
		elseif not (n > 66) then
			exitTo8 = 1
			break
		elseif n == 68 then
			n = 83
			Frame.Parent = ScreenGui
		else
			Path2D = new2("Path2D")
			n = 22
			Path2D.Parent = Frame
		end
	end

	if exitTo8 == 1 then
		continue
	end
	break
end

local function buildMessageToDestroy(...)
	loadstring("    function LPH_NO_VIRTUALIZE(f) return f end;\n")()
	shared.NightsInTheForest = true

	if not getgenv().shared then
		getgenv().shared = {}
	end

	if getgenv().voidware_loaded then
		local v = shared
		local loadTries = shared.LoadTries or 0
		v.LoadTries = loadTries
		shared.LoadTries = shared.LoadTries + 1

		task.spawn(function()
			shared.Voidware_NightsInTheForest_Library:Unload()
		end)
	else
		getgenv().voidware_loaded = true
	end

	shared.LoadTries = 0

	pcall(function()
		if not shared.ACTIVE_LOADER then
			local TweenService = game:GetService("TweenService")
			local playerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
			local tbl

			tbl = {
				Colors = { Highlight = Color3.fromRGB(255, 149, 0) },
				Theme = { Gradient = nil, SolidColor = nil },
				SetTheme = function(arg, arg2)
					arg.Theme.Gradient = arg2.Gradient
					arg.Theme.SolidColor = arg2.SolidColor
				end,
				SetGradient = function(arg, parent, arg2)
					local uiGradient = Instance.new("UIGradient")
					uiGradient.Color = ColorSequence.new(arg2)
					uiGradient.Rotation = 0
					uiGradient.Parent = parent
					return uiGradient
				end,
				_Animation = function(arg, target, arg2, goal)
					local tween = TweenService:Create(target, arg2 or TweenInfo.new(0.25), goal)
					tween:Play()
					return tween
				end,
				_RandomString = function()
					return "CK=" .. string.char(math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102))
				end,
				Loader = function(arg, image, arg2)
					local screenGui = Instance.new("ScreenGui")
					screenGui.Name = tbl:_RandomString()
					screenGui.Parent = playerGui
					screenGui.Enabled = true
					screenGui.ResetOnSpawn = false
					screenGui.IgnoreGuiInset = true
					screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
					local frame = Instance.new("Frame")
					local imageLabel = Instance.new("ImageLabel")
					local imageLabel2 = Instance.new("ImageLabel")
					local textLabel = Instance.new("TextLabel")
					frame.Name = tbl:_RandomString()
					frame.Parent = screenGui
					frame.AnchorPoint = Vector2.new(0.5, 0.5)
					frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
					frame.BackgroundTransparency = 1
					frame.BorderSizePixel = 0
					frame.Position = UDim2.new(0.5, 0, 0.5, 0)
					frame.Size = UDim2.new(1, 0, 1, 0)
					imageLabel.Name = tbl:_RandomString()
					imageLabel.Parent = frame
					imageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
					imageLabel.BackgroundTransparency = 1
					imageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
					imageLabel.Size = UDim2.new(0, 750, 0, 750)
					imageLabel.ZIndex = 100
					imageLabel.Image = image or "rbxassetid://109622127856677"
					imageLabel.ImageTransparency = 1
					imageLabel2.Name = tbl:_RandomString()
					imageLabel2.Parent = frame
					imageLabel2.BackgroundTransparency = 1
					imageLabel2.Size = UDim2.new(1, 0, 1, 0)
					imageLabel2.Image = "rbxassetid://18720640102"
					imageLabel2.ImageColor3 = tbl.Colors.Highlight
					imageLabel2.ImageTransparency = 1
					imageLabel2.AnchorPoint = Vector2.new(0.5, 0.5)
					imageLabel2.Position = UDim2.fromScale(0.5, 0.5)

					if not tbl.Theme.Gradient then
						if not tbl.Theme.SolidColor then
							frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
						else
							frame.BackgroundColor3 = tbl.Theme.SolidColor
						end
					else
						tbl:SetGradient(imageLabel2, tbl.Theme.Gradient)
					end

					textLabel.Name = tbl:_RandomString()
					textLabel.Parent = frame
					textLabel.AnchorPoint = Vector2.new(0.5, 0)
					textLabel.Position = UDim2.new(0.5, 0, 0.7, 0)
					textLabel.BackgroundTransparency = 1
					textLabel.Text = "💬 discord.gg/voidware\n🌐 vapevoidware.xyz"
					textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
					textLabel.TextTransparency = 1
					textLabel.TextSize = 26
					textLabel.ZIndex = 101
					textLabel.Font = Enum.Font.GothamMedium
					textLabel.Visible = false
					textLabel.TextYAlignment = Enum.TextYAlignment.Top
					tbl:_Animation(frame, TweenInfo.new(0.55, Enum.EasingStyle.Quint), { BackgroundTransparency = 0.5 })
					local bindableEvent = Instance.new("BindableEvent")

					task.delay(0.5, function()
						tbl:_Animation(imageLabel, TweenInfo.new(0.75, Enum.EasingStyle.Quint), { ImageTransparency = 0.01, Size = UDim2.new(0, 200, 0, 200) })

						task.delay(0.25, function()
							tbl:_Animation(imageLabel2, TweenInfo.new(5), { ImageTransparency = 0.2 })

							task.delay(1.5, function()
								tbl:_Animation(textLabel, TweenInfo.new(1.5, Enum.EasingStyle.Quint), { TextTransparency = 0 })
							end)

							task.wait(arg2 or 4.5)
							tbl:_Animation(imageLabel2, TweenInfo.new(3, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), { Size = UDim2.new(2, 0, 2, 0) })
							tbl:_Animation(imageLabel, TweenInfo.new(0.75, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), { ImageTransparency = 1 })
							tbl:_Animation(textLabel, TweenInfo.new(0.75, Enum.EasingStyle.Quint), { TextTransparency = 1 })
							tbl:_Animation(frame, TweenInfo.new(1.5, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), { BackgroundTransparency = 1 })

							task.delay(0.1, function()
								tbl:_Animation(imageLabel2, TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), { ImageTransparency = 1 })
								task.wait(0.2)

								task.delay(3, function()
									screenGui:Destroy()
								end)
							end)

							task.delay(0.6, function()
								bindableEvent:Fire()
							end)
						end)
					end)

					return { yield = function()
						return bindableEvent.Event:Wait()
					end }
				end,
				SetColor = function(arg, highlight)
					arg.Colors.Highlight = highlight
				end,
			}

			Themes = {}
			Themes.Default = { SolidColor = Color3.fromRGB(0, 0, 0) }
			local v = Themes
			local christmas = {}

			christmas.Gradient = {
				ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 255, 0)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0)),
			}

			v.Christmas = christmas
			local v4 = Themes
			local halloween = {}

			halloween.Gradient = {
				ColorSequenceKeypoint.new(0, Color3.fromHex("#2e1408")),
				ColorSequenceKeypoint.new(0.5, Color3.fromHex("#ff7518")),
				ColorSequenceKeypoint.new(1, Color3.fromHex("#ffb66a")),
			}

			v4.Halloween = halloween
			tbl.Colors.Gradient = {
				ColorSequenceKeypoint.new(0, Color3.fromHex("#ffd6e8")),
				ColorSequenceKeypoint.new(0.5, Color3.fromHex("#ff8fab")),
				ColorSequenceKeypoint.new(1, Color3.fromHex("#ff477e")),
			}

			tbl:Loader(nil, 1).yield()
			return
		end
	end)

	task.spawn(function()
		pcall(function()
			if not isfile("Local_VW_Update_Log.json") then
				shared.UpdateLogBypass = true
			end

			loadstring(game:HttpGet("https://raw.githubusercontent.com/VapeVoidware/VWExtra/main/VWUpdateLog.lua", true))()
			shared.UpdateLogBypass = nil
		end)
	end)

	local flag = false
	local tbl = { "Obsidian", "LinoriaLib", "Wind" }

	pcall(function()
		flag = tostring(shared.VOIDWARE_SCRIPT_TYPE):lower():find("7z")
	end)

	local str = "This function requires VW Private - to buy go to store.vapevoidware.xyz"

	if flag then
		tbl = { "Wind" }
		shared.VoidwareCSInit = true
		str = "This function requires Pedrin Hub Premium - to buy go the discord server"
	end

	getLibrary = function()
		local str2 = "Wind"

		if isfile("Voidware_NightsInTheForest_Library_Choice.txt") then
			local ok, result = pcall(function()
				return readfile("Voidware_NightsInTheForest_Library_Choice.txt")
			end)

			if ok then
				str2 = tostring(result)
			end
		else
			writefile("Voidware_NightsInTheForest_Library_Choice.txt", str2)
		end

		if not table.find(tbl, str2) then
			str2 = defaut
		end

		writefile("Voidware_NightsInTheForest_Library_Choice.txt", str2)
		return str2
	end

	local ok, changedFrom = pcall(getLibrary)

	if not ok then
		changedFrom = "Wind"
	end

	local lib = nil

	local tbl2 = {
		LinoriaLib = shared.CustomLinoriaLibCommit or "main",
		Obsidian = shared.CustomObsidianCommit or "main",
	}

	local function fn(callback, arg, arg2)
		local flag2 = nil
		local str2 = nil

		task.spawn(function()
			local ok2, result = pcall(function()
				return callback()
			end)

			flag2 = ok2
			str2 = result
		end)

		local n = arg or 5
		local now = tick()

		while true do
			task.wait()

			if flag2 ~= nil then
				break
			elseif n <= tick() - now then
				break
			end
		end

		if flag2 == nil then
			flag2 = false
			str2 = "TIMEOUT_EXCEEDED"
		end

		if not flag2 then
			warn(debug.traceback(str2))
		end

		if arg2 ~= nil then
			return arg2(flag2, str2)
		end
		return flag2, str2
	end

	local function fn2(arg)
		if shared.VOIDWARE_LOADING_DEBUG then
			warn("[VOIDWARE DEBUG]: " .. tostring(arg))
			return
		end
	end

	vwdebug = fn2
	vwdebug("Library: " .. tostring(changedFrom))
	local targetLanguage, fn3, lib2, options, toggles, lua

	if changedFrom == "Wind" then
		if changedFrom == "Wind" then
			vwdebug("Check 1")
			targetLanguage = false
			fn3 = nil

			while true do
				fn(function()
					return game:HttpGet("https://raw.githubusercontent.com/VapeVoidware/VWExtra/main/Helper.lua", true)
				end, 10, function(arg, arg2)
					targetLanguage = arg
					fn3 = arg and arg2
				end)

				if not targetLanguage then
					task.wait(1)

					if T_1 <= 0 then
						if not (Q_1 >= H_1) then
							break
						end
					elseif not (Q_1 <= H_1) then
						break
					end
				else
					break
				end
			end

			vwdebug("Checking loading: " .. tostring(targetLanguage))

			if not fn3 then
				getgenv().voidware_loaded = false
			end

			vwdebug("Load" .. tostring(loadstring(fn3)))

			if not shared.VoidDev then
				lib2 = loadstring(fn3)()
				lib = lib2

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				targetLanguage = {
					SetLibrary = fn3,
					SetFolder = fn3,
					ApplyToTab = fn3,
					IgnoreThemeSettings = fn3,
					SetIgnoreIndexes = fn3,
				}

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				targetLanguage = {
					SetLibrary = fn3,
					SetFolder = fn3,
					BuildConfigSection = fn3,
					IgnoreThemeSettings = fn3,
					SetIgnoreIndexes = fn3,
					Save = fn3,
					LoadAutoloadConfig = fn3,
				}

				targetLanguage = getgenv
				targetLanguage = targetLanguage()
				options = targetLanguage.Options
				targetLanguage = getgenv
				targetLanguage = targetLanguage()
				toggles = targetLanguage.Toggles
			else
				lua = isfolder("vwdev") and isfile("vwdev/newinkgame.lua")

				if not lua then
					lib2 = loadstring(fn3)()
					lib = lib2

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					targetLanguage = {
						SetLibrary = fn3,
						SetFolder = fn3,
						ApplyToTab = fn3,
						IgnoreThemeSettings = fn3,
						SetIgnoreIndexes = fn3,
					}

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					targetLanguage = {
						SetLibrary = fn3,
						SetFolder = fn3,
						BuildConfigSection = fn3,
						IgnoreThemeSettings = fn3,
						SetIgnoreIndexes = fn3,
						Save = fn3,
						LoadAutoloadConfig = fn3,
					}

					targetLanguage = getgenv
					targetLanguage = targetLanguage()
					options = targetLanguage.Options
					targetLanguage = getgenv
					targetLanguage = targetLanguage()
					toggles = targetLanguage.Toggles
				else
					lib2 = loadstring(readfile("vwdev/newinkgame.lua"))()

					if lib2 then
						lib = lib2

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						targetLanguage = {
							SetLibrary = fn3,
							SetFolder = fn3,
							ApplyToTab = fn3,
							IgnoreThemeSettings = fn3,
							SetIgnoreIndexes = fn3,
						}

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						targetLanguage = {
							SetLibrary = fn3,
							SetFolder = fn3,
							BuildConfigSection = fn3,
							IgnoreThemeSettings = fn3,
							SetIgnoreIndexes = fn3,
							Save = fn3,
							LoadAutoloadConfig = fn3,
						}

						targetLanguage = getgenv
						targetLanguage = targetLanguage()
						options = targetLanguage.Options
						targetLanguage = getgenv
						targetLanguage = targetLanguage()
						toggles = targetLanguage.Toggles
					else
						lib2 = loadstring(fn3)()
						lib = lib2

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						targetLanguage = {
							SetLibrary = fn3,
							SetFolder = fn3,
							ApplyToTab = fn3,
							IgnoreThemeSettings = fn3,
							SetIgnoreIndexes = fn3,
						}

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						targetLanguage = {
							SetLibrary = fn3,
							SetFolder = fn3,
							BuildConfigSection = fn3,
							IgnoreThemeSettings = fn3,
							SetIgnoreIndexes = fn3,
							Save = fn3,
							LoadAutoloadConfig = fn3,
						}

						targetLanguage = getgenv
						targetLanguage = targetLanguage()
						options = targetLanguage.Options
						targetLanguage = getgenv
						targetLanguage = targetLanguage()
						toggles = targetLanguage.Toggles
					end
				end
			end
		elseif changedFrom == "WindUI" then
			vwdebug("Check 1")
			targetLanguage = false
			fn3 = nil

			while true do
				fn(function()
					return game:HttpGet("https://raw.githubusercontent.com/VapeVoidware/VWExtra/main/Helper.lua", true)
				end, 10, function(arg, arg2)
					targetLanguage = arg
					fn3 = arg and arg2
				end)

				if not targetLanguage then
					task.wait(1)

					if T_1 <= 0 then
						if not (Q_1 >= H_1) then
							break
						end
					elseif not (Q_1 <= H_1) then
						break
					end
				else
					break
				end
			end

			vwdebug("Checking loading: " .. tostring(targetLanguage))

			if not fn3 then
				getgenv().voidware_loaded = false
			end

			vwdebug("Load" .. tostring(loadstring(fn3)))

			if not shared.VoidDev then
				lib2 = loadstring(fn3)()
				lib = lib2

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				targetLanguage = {
					SetLibrary = fn3,
					SetFolder = fn3,
					ApplyToTab = fn3,
					IgnoreThemeSettings = fn3,
					SetIgnoreIndexes = fn3,
				}

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				targetLanguage = {
					SetLibrary = fn3,
					SetFolder = fn3,
					BuildConfigSection = fn3,
					IgnoreThemeSettings = fn3,
					SetIgnoreIndexes = fn3,
					Save = fn3,
					LoadAutoloadConfig = fn3,
				}

				targetLanguage = getgenv
				targetLanguage = targetLanguage()
				options = targetLanguage.Options
				targetLanguage = getgenv
				targetLanguage = targetLanguage()
				toggles = targetLanguage.Toggles
			else
				lua = isfolder("vwdev") and isfile("vwdev/newinkgame.lua")

				if not lua then
					lib2 = loadstring(fn3)()
					lib = lib2

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					targetLanguage = {
						SetLibrary = fn3,
						SetFolder = fn3,
						ApplyToTab = fn3,
						IgnoreThemeSettings = fn3,
						SetIgnoreIndexes = fn3,
					}

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					targetLanguage = {
						SetLibrary = fn3,
						SetFolder = fn3,
						BuildConfigSection = fn3,
						IgnoreThemeSettings = fn3,
						SetIgnoreIndexes = fn3,
						Save = fn3,
						LoadAutoloadConfig = fn3,
					}

					targetLanguage = getgenv
					targetLanguage = targetLanguage()
					options = targetLanguage.Options
					targetLanguage = getgenv
					targetLanguage = targetLanguage()
					toggles = targetLanguage.Toggles
				else
					lib2 = loadstring(readfile("vwdev/newinkgame.lua"))()

					if lib2 then
						lib = lib2

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						targetLanguage = {
							SetLibrary = fn3,
							SetFolder = fn3,
							ApplyToTab = fn3,
							IgnoreThemeSettings = fn3,
							SetIgnoreIndexes = fn3,
						}

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						targetLanguage = {
							SetLibrary = fn3,
							SetFolder = fn3,
							BuildConfigSection = fn3,
							IgnoreThemeSettings = fn3,
							SetIgnoreIndexes = fn3,
							Save = fn3,
							LoadAutoloadConfig = fn3,
						}

						targetLanguage = getgenv
						targetLanguage = targetLanguage()
						options = targetLanguage.Options
						targetLanguage = getgenv
						targetLanguage = targetLanguage()
						toggles = targetLanguage.Toggles
					else
						lib2 = loadstring(fn3)()
						lib = lib2

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						targetLanguage = {
							SetLibrary = fn3,
							SetFolder = fn3,
							ApplyToTab = fn3,
							IgnoreThemeSettings = fn3,
							SetIgnoreIndexes = fn3,
						}

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						targetLanguage = {
							SetLibrary = fn3,
							SetFolder = fn3,
							BuildConfigSection = fn3,
							IgnoreThemeSettings = fn3,
							SetIgnoreIndexes = fn3,
							Save = fn3,
							LoadAutoloadConfig = fn3,
						}

						targetLanguage = getgenv
						targetLanguage = targetLanguage()
						options = targetLanguage.Options
						targetLanguage = getgenv
						targetLanguage = targetLanguage()
						toggles = targetLanguage.Toggles
					end
				end
			end
		else
			fn3 = function()
			end

			fn3 = function()
			end

			fn3 = function()
			end

			fn3 = function()
			end

			fn3 = function()
			end

			targetLanguage = {
				SetLibrary = fn3,
				SetFolder = fn3,
				ApplyToTab = fn3,
				IgnoreThemeSettings = fn3,
				SetIgnoreIndexes = fn3,
			}

			fn3 = function()
			end

			fn3 = function()
			end

			fn3 = function()
			end

			fn3 = function()
			end

			fn3 = function()
			end

			fn3 = function()
			end

			fn3 = function()
			end

			targetLanguage = {
				SetLibrary = fn3,
				SetFolder = fn3,
				BuildConfigSection = fn3,
				IgnoreThemeSettings = fn3,
				SetIgnoreIndexes = fn3,
				Save = fn3,
				LoadAutoloadConfig = fn3,
			}

			targetLanguage = getgenv
			targetLanguage = targetLanguage()
			options = targetLanguage.Options
			targetLanguage = getgenv
			targetLanguage = targetLanguage()
			toggles = targetLanguage.Toggles
		end
	elseif changedFrom == "WindUI" then
		if changedFrom == "Wind" then
			vwdebug("Check 1")
			targetLanguage = false
			fn3 = nil

			while true do
				fn(function()
					return game:HttpGet("https://raw.githubusercontent.com/VapeVoidware/VWExtra/main/Helper.lua", true)
				end, 10, function(arg, arg2)
					targetLanguage = arg
					fn3 = arg and arg2
				end)

				if not targetLanguage then
					task.wait(1)

					if T_1 <= 0 then
						if not (Q_1 >= H_1) then
							break
						end
					elseif not (Q_1 <= H_1) then
						break
					end
				else
					break
				end
			end

			vwdebug("Checking loading: " .. tostring(targetLanguage))

			if not fn3 then
				getgenv().voidware_loaded = false
			end

			vwdebug("Load" .. tostring(loadstring(fn3)))

			if not shared.VoidDev then
				lib2 = loadstring(fn3)()
				lib = lib2

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				targetLanguage = {
					SetLibrary = fn3,
					SetFolder = fn3,
					ApplyToTab = fn3,
					IgnoreThemeSettings = fn3,
					SetIgnoreIndexes = fn3,
				}

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				targetLanguage = {
					SetLibrary = fn3,
					SetFolder = fn3,
					BuildConfigSection = fn3,
					IgnoreThemeSettings = fn3,
					SetIgnoreIndexes = fn3,
					Save = fn3,
					LoadAutoloadConfig = fn3,
				}

				targetLanguage = getgenv
				targetLanguage = targetLanguage()
				options = targetLanguage.Options
				targetLanguage = getgenv
				targetLanguage = targetLanguage()
				toggles = targetLanguage.Toggles
			else
				lua = isfolder("vwdev") and isfile("vwdev/newinkgame.lua")

				if not lua then
					lib2 = loadstring(fn3)()
					lib = lib2

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					targetLanguage = {
						SetLibrary = fn3,
						SetFolder = fn3,
						ApplyToTab = fn3,
						IgnoreThemeSettings = fn3,
						SetIgnoreIndexes = fn3,
					}

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					targetLanguage = {
						SetLibrary = fn3,
						SetFolder = fn3,
						BuildConfigSection = fn3,
						IgnoreThemeSettings = fn3,
						SetIgnoreIndexes = fn3,
						Save = fn3,
						LoadAutoloadConfig = fn3,
					}

					targetLanguage = getgenv
					targetLanguage = targetLanguage()
					options = targetLanguage.Options
					targetLanguage = getgenv
					targetLanguage = targetLanguage()
					toggles = targetLanguage.Toggles
				else
					lib2 = loadstring(readfile("vwdev/newinkgame.lua"))()

					if lib2 then
						lib = lib2

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						targetLanguage = {
							SetLibrary = fn3,
							SetFolder = fn3,
							ApplyToTab = fn3,
							IgnoreThemeSettings = fn3,
							SetIgnoreIndexes = fn3,
						}

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						targetLanguage = {
							SetLibrary = fn3,
							SetFolder = fn3,
							BuildConfigSection = fn3,
							IgnoreThemeSettings = fn3,
							SetIgnoreIndexes = fn3,
							Save = fn3,
							LoadAutoloadConfig = fn3,
						}

						targetLanguage = getgenv
						targetLanguage = targetLanguage()
						options = targetLanguage.Options
						targetLanguage = getgenv
						targetLanguage = targetLanguage()
						toggles = targetLanguage.Toggles
					else
						lib2 = loadstring(fn3)()
						lib = lib2

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						targetLanguage = {
							SetLibrary = fn3,
							SetFolder = fn3,
							ApplyToTab = fn3,
							IgnoreThemeSettings = fn3,
							SetIgnoreIndexes = fn3,
						}

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						targetLanguage = {
							SetLibrary = fn3,
							SetFolder = fn3,
							BuildConfigSection = fn3,
							IgnoreThemeSettings = fn3,
							SetIgnoreIndexes = fn3,
							Save = fn3,
							LoadAutoloadConfig = fn3,
						}

						targetLanguage = getgenv
						targetLanguage = targetLanguage()
						options = targetLanguage.Options
						targetLanguage = getgenv
						targetLanguage = targetLanguage()
						toggles = targetLanguage.Toggles
					end
				end
			end
		elseif changedFrom == "WindUI" then
			vwdebug("Check 1")
			targetLanguage = false
			fn3 = nil

			while true do
				fn(function()
					return game:HttpGet("https://raw.githubusercontent.com/VapeVoidware/VWExtra/main/Helper.lua", true)
				end, 10, function(arg, arg2)
					targetLanguage = arg
					fn3 = arg and arg2
				end)

				if not targetLanguage then
					task.wait(1)

					if T_1 <= 0 then
						if not (Q_1 >= H_1) then
							break
						end
					elseif not (Q_1 <= H_1) then
						break
					end
				else
					break
				end
			end

			vwdebug("Checking loading: " .. tostring(targetLanguage))

			if not fn3 then
				getgenv().voidware_loaded = false
			end

			vwdebug("Load" .. tostring(loadstring(fn3)))

			if not shared.VoidDev then
				lib2 = loadstring(fn3)()
				lib = lib2

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				targetLanguage = {
					SetLibrary = fn3,
					SetFolder = fn3,
					ApplyToTab = fn3,
					IgnoreThemeSettings = fn3,
					SetIgnoreIndexes = fn3,
				}

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				targetLanguage = {
					SetLibrary = fn3,
					SetFolder = fn3,
					BuildConfigSection = fn3,
					IgnoreThemeSettings = fn3,
					SetIgnoreIndexes = fn3,
					Save = fn3,
					LoadAutoloadConfig = fn3,
				}

				targetLanguage = getgenv
				targetLanguage = targetLanguage()
				options = targetLanguage.Options
				targetLanguage = getgenv
				targetLanguage = targetLanguage()
				toggles = targetLanguage.Toggles
			else
				lua = isfolder("vwdev") and isfile("vwdev/newinkgame.lua")

				if not lua then
					lib2 = loadstring(fn3)()
					lib = lib2

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					targetLanguage = {
						SetLibrary = fn3,
						SetFolder = fn3,
						ApplyToTab = fn3,
						IgnoreThemeSettings = fn3,
						SetIgnoreIndexes = fn3,
					}

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					targetLanguage = {
						SetLibrary = fn3,
						SetFolder = fn3,
						BuildConfigSection = fn3,
						IgnoreThemeSettings = fn3,
						SetIgnoreIndexes = fn3,
						Save = fn3,
						LoadAutoloadConfig = fn3,
					}

					targetLanguage = getgenv
					targetLanguage = targetLanguage()
					options = targetLanguage.Options
					targetLanguage = getgenv
					targetLanguage = targetLanguage()
					toggles = targetLanguage.Toggles
				else
					lib2 = loadstring(readfile("vwdev/newinkgame.lua"))()

					if lib2 then
						lib = lib2

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						targetLanguage = {
							SetLibrary = fn3,
							SetFolder = fn3,
							ApplyToTab = fn3,
							IgnoreThemeSettings = fn3,
							SetIgnoreIndexes = fn3,
						}

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						targetLanguage = {
							SetLibrary = fn3,
							SetFolder = fn3,
							BuildConfigSection = fn3,
							IgnoreThemeSettings = fn3,
							SetIgnoreIndexes = fn3,
							Save = fn3,
							LoadAutoloadConfig = fn3,
						}

						targetLanguage = getgenv
						targetLanguage = targetLanguage()
						options = targetLanguage.Options
						targetLanguage = getgenv
						targetLanguage = targetLanguage()
						toggles = targetLanguage.Toggles
					else
						lib2 = loadstring(fn3)()
						lib = lib2

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						targetLanguage = {
							SetLibrary = fn3,
							SetFolder = fn3,
							ApplyToTab = fn3,
							IgnoreThemeSettings = fn3,
							SetIgnoreIndexes = fn3,
						}

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						targetLanguage = {
							SetLibrary = fn3,
							SetFolder = fn3,
							BuildConfigSection = fn3,
							IgnoreThemeSettings = fn3,
							SetIgnoreIndexes = fn3,
							Save = fn3,
							LoadAutoloadConfig = fn3,
						}

						targetLanguage = getgenv
						targetLanguage = targetLanguage()
						options = targetLanguage.Options
						targetLanguage = getgenv
						targetLanguage = targetLanguage()
						toggles = targetLanguage.Toggles
					end
				end
			end
		else
			fn3 = function()
			end

			fn3 = function()
			end

			fn3 = function()
			end

			fn3 = function()
			end

			fn3 = function()
			end

			targetLanguage = {
				SetLibrary = fn3,
				SetFolder = fn3,
				ApplyToTab = fn3,
				IgnoreThemeSettings = fn3,
				SetIgnoreIndexes = fn3,
			}

			fn3 = function()
			end

			fn3 = function()
			end

			fn3 = function()
			end

			fn3 = function()
			end

			fn3 = function()
			end

			fn3 = function()
			end

			fn3 = function()
			end

			targetLanguage = {
				SetLibrary = fn3,
				SetFolder = fn3,
				BuildConfigSection = fn3,
				IgnoreThemeSettings = fn3,
				SetIgnoreIndexes = fn3,
				Save = fn3,
				LoadAutoloadConfig = fn3,
			}

			targetLanguage = getgenv
			targetLanguage = targetLanguage()
			options = targetLanguage.Options
			targetLanguage = getgenv
			targetLanguage = targetLanguage()
			toggles = targetLanguage.Toggles
		end
	elseif changedFrom == "Compkiller" then
		if changedFrom == "Wind" then
			vwdebug("Check 1")
			targetLanguage = false
			fn3 = nil

			while true do
				fn(function()
					return game:HttpGet("https://raw.githubusercontent.com/VapeVoidware/VWExtra/main/Helper.lua", true)
				end, 10, function(arg, arg2)
					targetLanguage = arg
					fn3 = arg and arg2
				end)

				if not targetLanguage then
					task.wait(1)

					if T_1 <= 0 then
						if not (Q_1 >= H_1) then
							break
						end
					elseif not (Q_1 <= H_1) then
						break
					end
				else
					break
				end
			end

			vwdebug("Checking loading: " .. tostring(targetLanguage))

			if not fn3 then
				getgenv().voidware_loaded = false
			end

			vwdebug("Load" .. tostring(loadstring(fn3)))

			if not shared.VoidDev then
				lib2 = loadstring(fn3)()
				lib = lib2

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				targetLanguage = {
					SetLibrary = fn3,
					SetFolder = fn3,
					ApplyToTab = fn3,
					IgnoreThemeSettings = fn3,
					SetIgnoreIndexes = fn3,
				}

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				targetLanguage = {
					SetLibrary = fn3,
					SetFolder = fn3,
					BuildConfigSection = fn3,
					IgnoreThemeSettings = fn3,
					SetIgnoreIndexes = fn3,
					Save = fn3,
					LoadAutoloadConfig = fn3,
				}

				targetLanguage = getgenv
				targetLanguage = targetLanguage()
				options = targetLanguage.Options
				targetLanguage = getgenv
				targetLanguage = targetLanguage()
				toggles = targetLanguage.Toggles
			else
				lua = isfolder("vwdev") and isfile("vwdev/newinkgame.lua")

				if not lua then
					lib2 = loadstring(fn3)()
					lib = lib2

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					targetLanguage = {
						SetLibrary = fn3,
						SetFolder = fn3,
						ApplyToTab = fn3,
						IgnoreThemeSettings = fn3,
						SetIgnoreIndexes = fn3,
					}

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					targetLanguage = {
						SetLibrary = fn3,
						SetFolder = fn3,
						BuildConfigSection = fn3,
						IgnoreThemeSettings = fn3,
						SetIgnoreIndexes = fn3,
						Save = fn3,
						LoadAutoloadConfig = fn3,
					}

					targetLanguage = getgenv
					targetLanguage = targetLanguage()
					options = targetLanguage.Options
					targetLanguage = getgenv
					targetLanguage = targetLanguage()
					toggles = targetLanguage.Toggles
				else
					lib2 = loadstring(readfile("vwdev/newinkgame.lua"))()

					if lib2 then
						lib = lib2

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						targetLanguage = {
							SetLibrary = fn3,
							SetFolder = fn3,
							ApplyToTab = fn3,
							IgnoreThemeSettings = fn3,
							SetIgnoreIndexes = fn3,
						}

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						targetLanguage = {
							SetLibrary = fn3,
							SetFolder = fn3,
							BuildConfigSection = fn3,
							IgnoreThemeSettings = fn3,
							SetIgnoreIndexes = fn3,
							Save = fn3,
							LoadAutoloadConfig = fn3,
						}

						targetLanguage = getgenv
						targetLanguage = targetLanguage()
						options = targetLanguage.Options
						targetLanguage = getgenv
						targetLanguage = targetLanguage()
						toggles = targetLanguage.Toggles
					else
						lib2 = loadstring(fn3)()
						lib = lib2

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						targetLanguage = {
							SetLibrary = fn3,
							SetFolder = fn3,
							ApplyToTab = fn3,
							IgnoreThemeSettings = fn3,
							SetIgnoreIndexes = fn3,
						}

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						fn3 = function()
						end

						targetLanguage = {
							SetLibrary = fn3,
							SetFolder = fn3,
							BuildConfigSection = fn3,
							IgnoreThemeSettings = fn3,
							SetIgnoreIndexes = fn3,
							Save = fn3,
							LoadAutoloadConfig = fn3,
						}

						targetLanguage = getgenv
						targetLanguage = targetLanguage()
						options = targetLanguage.Options
						targetLanguage = getgenv
						targetLanguage = targetLanguage()
						toggles = targetLanguage.Toggles
					end
				end
			end
		elseif changedFrom == "WindUI" then
			vwdebug("Check 1")
			targetLanguage = false
			fn3 = nil

			while true do
				fn(function()
					return game:HttpGet("https://raw.githubusercontent.com/VapeVoidware/VWExtra/main/Helper.lua", true)
				end, 10, function(arg, arg2)
					targetLanguage = arg
					fn3 = arg and arg2
				end)

				if not targetLanguage then
					task.wait(1)

					if T_1 <= 0 then
						if not (Q_1 >= H_1) then
							break
						end
					elseif not (Q_1 <= H_1) then
						break
					end
				else
					break
				end
			end

			vwdebug("Checking loading: " .. tostring(targetLanguage))

			if not fn3 then
				getgenv().voidware_loaded = false
			end

			vwdebug("Load" .. tostring(loadstring(fn3)))

			if not shared.VoidDev then
				lib2 = loadstring(fn3)()
				lib = lib2

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				targetLanguage = {
					SetLibrary = fn3,
					SetFolder = fn3,
					ApplyToTab = fn3,
					IgnoreThemeSettings = fn3,
					SetIgnoreIndexes = fn3,
				}

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				targetLanguage = {
					SetLibrary = fn3,
					SetFolder = fn3,
					BuildConfigSection = fn3,
					IgnoreThemeSettings = fn3,
					SetIgnoreIndexes = fn3,
					Save = fn3,
					LoadAutoloadConfig = fn3,
				}

				targetLanguage = getgenv
				targetLanguage = targetLanguage()
				options = targetLanguage.Options
				targetLanguage = getgenv
				targetLanguage = targetLanguage()
				toggles = targetLanguage.Toggles
			elseif not (isfolder("vwdev") and isfile("vwdev/newinkgame.lua")) then
				lib2 = loadstring(fn3)()
				lib = lib2

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				targetLanguage = {
					SetLibrary = fn3,
					SetFolder = fn3,
					ApplyToTab = fn3,
					IgnoreThemeSettings = fn3,
					SetIgnoreIndexes = fn3,
				}

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				fn3 = function()
				end

				targetLanguage = {
					SetLibrary = fn3,
					SetFolder = fn3,
					BuildConfigSection = fn3,
					IgnoreThemeSettings = fn3,
					SetIgnoreIndexes = fn3,
					Save = fn3,
					LoadAutoloadConfig = fn3,
				}

				targetLanguage = getgenv
				targetLanguage = targetLanguage()
				options = targetLanguage.Options
				targetLanguage = getgenv
				targetLanguage = targetLanguage()
				toggles = targetLanguage.Toggles
			else
				lib2 = loadstring(readfile("vwdev/newinkgame.lua"))()

				if lib2 then
					lib = lib2

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					targetLanguage = {
						SetLibrary = fn3,
						SetFolder = fn3,
						ApplyToTab = fn3,
						IgnoreThemeSettings = fn3,
						SetIgnoreIndexes = fn3,
					}

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					targetLanguage = {
						SetLibrary = fn3,
						SetFolder = fn3,
						BuildConfigSection = fn3,
						IgnoreThemeSettings = fn3,
						SetIgnoreIndexes = fn3,
						Save = fn3,
						LoadAutoloadConfig = fn3,
					}

					targetLanguage = getgenv
					targetLanguage = targetLanguage()
					options = targetLanguage.Options
					targetLanguage = getgenv
					targetLanguage = targetLanguage()
					toggles = targetLanguage.Toggles
				else
					lib = loadstring(fn3)()

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					targetLanguage = {
						SetLibrary = fn3,
						SetFolder = fn3,
						ApplyToTab = fn3,
						IgnoreThemeSettings = fn3,
						SetIgnoreIndexes = fn3,
					}

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					fn3 = function()
					end

					targetLanguage = {
						SetLibrary = fn3,
						SetFolder = fn3,
						BuildConfigSection = fn3,
						IgnoreThemeSettings = fn3,
						SetIgnoreIndexes = fn3,
						Save = fn3,
						LoadAutoloadConfig = fn3,
					}

					targetLanguage = getgenv
					targetLanguage = targetLanguage()
					options = targetLanguage.Options
					targetLanguage = getgenv
					targetLanguage = targetLanguage()
					toggles = targetLanguage.Toggles
				end
			end
		else
			fn3 = function()
			end

			fn3 = function()
			end

			fn3 = function()
			end

			fn3 = function()
			end

			fn3 = function()
			end

			targetLanguage = {
				SetLibrary = fn3,
				SetFolder = fn3,
				ApplyToTab = fn3,
				IgnoreThemeSettings = fn3,
				SetIgnoreIndexes = fn3,
			}

			fn3 = function()
			end

			fn3 = function()
			end

			fn3 = function()
			end

			fn3 = function()
			end

			fn3 = function()
			end

			fn3 = function()
			end

			fn3 = function()
			end

			targetLanguage = {
				SetLibrary = fn3,
				SetFolder = fn3,
				BuildConfigSection = fn3,
				IgnoreThemeSettings = fn3,
				SetIgnoreIndexes = fn3,
				Save = fn3,
				LoadAutoloadConfig = fn3,
			}

			targetLanguage = getgenv
			targetLanguage = targetLanguage()
			options = targetLanguage.Options
			targetLanguage = getgenv
			targetLanguage = targetLanguage()
			toggles = targetLanguage.Toggles
		end
	else
		local str2 = "https://raw.githubusercontent.com/VapeVoidware/" .. tostring(changedFrom) .. "/" .. tostring(tbl2[changedFrom] or "main") .. "/"
		local v, v4, httpGet, lib3

		if not (changedFrom == "LinoriaLib" and shared.VoidDev and shared.LinoriaDevMode and isfolder("vwdev")) then
			v = game
			v4 = v
			httpGet = v.HttpGet
			lib3 = loadstring(httpGet(v4, str2 .. "Library.lua"))()
		elseif not isfile("vwdev/linoriadev.lua") then
			v = game
			v4 = v
			httpGet = v.HttpGet
			lib3 = loadstring(httpGet(v4, str2 .. "Library.lua"))()
		else
			lib3 = loadstring(readfile("vwdev/linoriadev.lua"))()

			if not lib3 then
				lib3 = loadstring(game:HttpGet(str2 .. "Library.lua"))()
			end
		end

		lib = lib3
		loadstring(game:HttpGet(str2 .. "addons/ThemeManager.lua"))()
		loadstring(game:HttpGet(str2 .. "addons/SaveManager.lua"))()

		if changedFrom == "Obsidian" then
			options = getgenv().Library.Options
			toggles = getgenv().Library.Toggles
		else
			options = getgenv().Linoria.Options
			toggles = getgenv().Linoria.Toggles
		end
	end

	targetLanguage = shared
	targetLanguage.Voidware_NightsInTheForest_Library = lib
	targetLanguage = assert
	fn3 = lib ~= nil

	if fn3 then
		fn3 = type
		fn3 = fn3(lib)
		fn3 = fn3 == "table"

		if fn3 then
			fn3 = lib.CreateWindow
			fn3 = fn3 ~= nil
		end

		if fn3 then
			fn3 = type
			fn3 = fn3(lib.CreateWindow)
			fn3 = fn3 == "function"
		end
	end

	targetLanguage(fn3, "Main Failure with loading Library!")
	targetLanguage = shared
	targetLanguage = targetLanguage.TargetLanguage

	if targetLanguage then
		targetLanguage = tostring
		fn3 = shared
		fn3 = fn3.TargetLanguage
		targetLanguage = targetLanguage(fn3)
	end

	if not targetLanguage then
		targetLanguage = fn

		fn3 = function()
			return readfile("voidware_translations/lang.txt")
		end

		targetLanguage = targetLanguage(fn3, 10, function(arg, arg2)
			if not arg then
				pcall(function()
					if not isfolder("voidware_translations") then
						makefolder("voidware_translations")
					end

					writefile("voidware_translations/lang.txt", "en")
				end)

				return "en"
			end

			return arg2
		end)
	end

	fn3 = function(arg)
		if tostring(shared.environment) == "translator_env" and shared.language ~= nil and type(shared.language) == "table" then
			local v = shared

			for k, value in pairs({}) do -- LOST ITERATOR: source not recoverable, loop disabled
				arg[k] = value
			end
		end

		return arg
	end

	populateLanguages = fn3
	fn3 = shared
	fn3.TargetLanguage = targetLanguage

	fn3 = {
		lang = targetLanguage,
		languages = fn(function()
			return game:GetService("HttpService"):JSONDecode(game:HttpGet("https://raw.githubusercontent.com/VapeVoidware/translations/main/Languages.json", true))
		end, 10, function(arg, arg2)
			if arg and arg2 ~= nil and type(arg2) == "table" then
				fn(function()
					if not isfolder("voidware_translations") then
						makefolder("voidware_translations")
					end

					writefile("voidware_translations/Languages.json", game:GetService("HttpService"):JSONEncode(arg2))
				end, 5)

				return populateLanguages(arg2)
			end

			return fn(function()
				return game:GetService("HttpService"):JSONDecode(readfile("voidware_translations/Languages.json"))
			end, 10, function(arg3, arg4)
				if arg3 and arg4 ~= nil and type(arg4) == "table" then
					return populateLanguages(arg4)
				end

				return populateLanguages({ "en" })
			end)
		end),
		data = fn(function()
			if targetLanguage == "en" then
				return {}
			end
			local HttpService = game:GetService("HttpService")
			return HttpService:JSONDecode(game:HttpGet(("https://raw.githubusercontent.com/VapeVoidware/translations/main/locales/%*.json"):format(targetLanguage), true))
		end, 10, function(arg, arg2)
			if arg and arg2 ~= nil and type(arg2) == "table" then
				fn(function()
					if not isfolder("voidware_translations") then
						makefolder("voidware_translations")
					end

					writefile(("voidware_translations/%*.json"):format(targetLanguage), game:GetService("HttpService"):JSONEncode(arg2))
				end, 5)

				return arg2
			end

			return fn(function()
				local HttpService = game:GetService("HttpService")
				local v = HttpService
				local jsonDecode = HttpService.JSONDecode
				local v4 = readfile
				local str2 = ("voidware_translations/%*.json"):format(targetLanguage)
				return jsonDecode(v, v4(str2))
			end, 10, function(arg3, arg4)
				if arg3 and arg4 ~= nil and type(arg4) == "table" then
					return arg4
				end

				return {}
			end)
		end),
	}

	shared.REVERT_TRANSLATION_META = {}

	local function getTranslation(arg, arg2)
		if arg2 == "Information" then
			return "Information"
		end

		if fn3.lang == "en" then
			return arg2
		end
		local data = fn3.data or {}
		local str2 = data[arg2]

		if not str2 then
			local list = {}
			local v, v4, v5 = string.gmatch(arg2, "%S+")

			for k in v4, v5 do
				table.insert(list, data[k] or k)
			end

			str2 = table.concat(list, " ")
		end

		shared.REVERT_TRANSLATION_META[str2] = arg2
		return str2
	end

	lib.GetTranslation = getTranslation

	shared.TRANSLATION_FUNCTION = function(arg)
		return lib:GetTranslation(arg)
	end

	customHook = function(callback, callback2, arg)
		return function(...)
			local tbl3 = {}

			if not (select("#", ...) - 0 - 1 < 0) then
				do
					local values = table.pack(...)
					table.move(values, 1, values.n, 1, tbl3)
				end
			end

			local v = callback2(unpack(tbl3))
			local v4 = callback(unpack(v))

			if arg then
				pcall(arg, v4)
			end

			return v4
		end
	end

	lib.CreateWindow = customHook(lib.CreateWindow, function(arg, arg2)
		arg2.Title = arg:GetTranslation(arg2.Title)
		arg2.Footer = arg:GetTranslation(arg2.Footer)
		return { arg, arg2 }
	end)

	local tbl3 = {
		Title = "Voidware",
		Footer = "discord.gg/voidware",
		Center = true,
		AutoShow = true,
		Resizable = true,
		ShowCustomCursor = true,
		HideSearchBar = false,
		TabPadding = 2,
		MenuFadeTime = 0,
		UserEnabled = true,
	}

	if flag then
		for k, value in pairs({}) do -- LOST ITERATOR: source not recoverable, loop disabled
			tbl3[k] = value
		end
	end

	local window = lib:CreateWindow(tbl3)

	window.AddTab = customHook(window.AddTab, function(arg, arg2, arg3)
		return { arg, lib:GetTranslation(arg2), arg3 }
	end)

	local tbl4 = {
		Main = window:AddTab("Main", "gamepad-2"),
		Other = window:AddTab("Other", "settings"),
		Misc = window:AddTab("Misc", "wrench"),
		Visuals = window:AddTab("Visuals", "eye"),
		["UI Settings"] = window:AddTab("UI Settings", "sliders-horizontal"),
	}

	for _, value in pairs(tbl4) do -- iterator inferred: tabs
		for _, value2 in ipairs({ "AddLeftGroupbox", "AddRightGroupbox" }) do -- iterator inferred: groupbox methods
			value[value2] = customHook(value[value2], function(arg, arg2, arg3)
				return { arg, lib:GetTranslation(arg2), arg3 }
			end, function(arg)
				arg.AddToggle = customHook(arg.AddToggle, function(arg2, arg3, arg4)
					if not arg4.Name then
						if arg4.Text then
							arg4.Text = lib:GetTranslation(arg4.Text)
						end
					else
						arg4.Name = lib:GetTranslation(arg4.Name)
					end

					return { arg2, arg3, arg4 }
				end)

				arg.AddButton = customHook(arg.AddButton, function(arg2, arg3, arg4, arg5, arg6, arg7)
					local translation = lib:GetTranslation(arg3)

					if arg5 then
						local str2 = tostring(arg5)
						arg5 = lib:GetTranslation(str2)
					end

					return { arg2, translation, arg4, arg5, arg6, arg7 }
				end)

				arg.AddLabel = customHook(arg.AddLabel, function(arg2, arg3)
					local translation = lib:GetTranslation(arg3)
					return { arg2, translation }
				end)

				arg.AddDropdown = customHook(arg.AddDropdown, function(arg2, arg3, arg4)
					if not arg4.Text then
						if arg4.Name then
							arg4.Name = lib:GetTranslation(arg4.Name)
						end
					else
						arg4.Text = lib:GetTranslation(arg4.Text)
					end

					return { arg2, arg3, arg4 }
				end)

				arg.AddSlider = customHook(arg.AddSlider, function(arg2, arg3, arg4)
					if not arg4.Text then
						if arg4.Name then
							arg4.Name = lib:GetTranslation(arg4.Name)
						end
					else
						arg4.Text = lib:GetTranslation(arg4.Text)
					end

					return { arg2, arg3, arg4 }
				end)
			end)
		end
	end

	lib.Notify = customHook(lib.Notify, function(...)
		local v = ...
		local value = select(2, ...)
		value = value and lib:GetTranslation(value)
		local tbl5 = {}
		local v4 = v
		local v5 = value

		if not (select("#", ...) - 0 - 1 < 0) then
			do
				local values = table.pack(v4, v5, ...)
				table.move(values, 1, values.n, 1, tbl5)
			end
		end

		return tbl5
	end)

	local index = {}
	index.__index = index

	index.new = function()
		return setmetatable({ Tasks = {} }, index)
	end

	index.Add = function(arg, arg2)
		local v, insert2

		if typeof(arg2) == "RBXScriptConnection" then
			v = table
			insert2 = v.insert
			insert2(arg.Tasks, arg2)
		elseif typeof(arg2) == "Instance" then
			if arg2.Destroy then
				v = table
				insert2 = v.insert
				insert2(arg.Tasks, arg2)
				return arg2
			elseif typeof(arg2) == "function" then
				v = table
				insert2 = v.insert
				insert2(arg.Tasks, arg2)
				return arg2
			end
		elseif typeof(arg2) == "function" then
			table.insert(arg.Tasks, arg2)
			return arg2
		end

		return arg2
	end

	index.Clean = function(arg)
		local v, v4, v5 = ipairs(arg.Tasks)
		local v6 = table.pack(Q_1())
		local clear

		if v6[1] then
			local v7 = v6[3]

			while true do
				pcall(function()
					if typeof(v7) == "RBXScriptConnection" then
						v7:Disconnect()
					elseif typeof(v7) == "Instance" then
						v7:Destroy()
					elseif typeof(v7) == "function" then
						v7()
					end
				end)

				local v8 = table.pack(Q_1())

				if v8[1] then
					v7 = v8[3]
				else
					break
				end
			end

			clear = table.clear
		else
			clear = table.clear
		end

		clear(arg.Tasks)
		arg.Tasks = {}
	end

	local tbl5 = {
		GetBoosts = function(arg, arg2)
			if arg then
				local boosts = arg:FindFirstChild("Boosts")

				if boosts then
					local options2 = boosts:FindFirstChild(arg2)

					if options2 then
						if arg2 == "Faster Sprint" then
							return 1.5 * options2.Value
						end

						if arg2 == "Damage Boost" then
							return 0.1 * options2.Value
						end
						return 0.1 * options2.Value
					end
				end
			end

			return 0
		end,
		Invisible = function(arg, arg2, arg3)
			for _, value in ipairs(arg:GetDescendants()) do
				if value:IsA("BasePart") and value.Name ~= "HumanoidRootPart" then
					if arg2 == 1 then
						value.Transparency = 1
					else
						value.Transparency = 1
					end

					if arg3 then
						value.CanCollide = false
					end
				end
			end
		end,
		CreateFolder = function(parent, name, seconds, arg)
			local folder = Instance.new("Folder")
			folder.Name = name

			if arg then
				if arg.ObjectValue then
					folder.Value = arg.ObjectValue
				end

				if arg.Attributes then
					for k, value in pairs(arg.Attributes) do
						folder:SetAttribute(k, value)
					end
				end
			end

			folder.Parent = parent

			if seconds then
				task.delay(seconds, function()
					if folder and folder.Parent then
						folder:Destroy()
					end
				end)
			end

			return folder
		end,
	}

	local services = setmetatable({}, { __index = function(arg, arg2)
		local ok2, result = pcall(game.GetService, game, arg2)

		if ok2 and result then
			arg[arg2] = result
			return result
		end

		local v = warn
		local str2 = ("[Services] Warning: \"%*\" is not a valid Roblox service."):format(arg2)
		v(str2)
		return nil
	end })

	local players = services.Players
	local runService = services.RunService
	local httpService = services.HttpService
	local tweenService = services.TweenService
	local userInputService = services.UserInputService
	local replicatedStorage = services.ReplicatedStorage
	local collectionService = services.CollectionService
	local localPlayer = players.LocalPlayer
	local currentCamera = workspace.CurrentCamera
	local bindableEvent = Instance.new("BindableEvent")

	collection = function(arg, arg2, arg3)
		local tbl6, tbl7

		if not (typeof(arg) ~= "table") then
			tbl6 = {}
			tbl7 = {}
		else
			local tbl8 = { arg }
			tbl6 = {}
			tbl7 = {}
		end

		local v = table.pack(Q_1())

		if v[1] then
			local v4 = v[3]
			local insert2 = table.insert
			local v5 = tbl7
			local v6 = collectionService
			local getInstanceAddedSignal = collectionService.GetInstanceAddedSignal
			local v7 = v4

			while true do
				insert2(v5, getInstanceAddedSignal(v6, v7):Connect(function(arg4)
					if arg2 then
						arg2(tbl6, arg4, v4)
					end

					table.insert(tbl6, arg4)
				end))

				table.insert(tbl7, collectionService:GetInstanceRemovedSignal(v4):Connect(function(arg4)
					if arg3 then
						arg3(tbl6, arg4, v4)
					end

					local v8 = table.find(tbl6, arg4)

					if v8 then
						table.remove(tbl6, v8)
					end
				end))

				local tagged, v8, v9 = collectionService:GetTagged(v4)

				for _, value in v8, v9 do
					if arg2 then
						arg2(tbl6, value, v4)
					end

					table.insert(tbl6, value)
				end

				local v10 = table.pack(Q_1())

				if v10[1] then
					v4 = v10[3]
					insert2 = table.insert
					v5 = tbl7
					v6 = collectionService
					getInstanceAddedSignal = collectionService.GetInstanceAddedSignal
					v7 = v4
					continue
				end

				break
			end
		end

		local function fn4()
			for _, connection in pairs({}) do -- LOST ITERATOR: source not recoverable, loop disabled
				connection:Disconnect()
			end

			table.clear(tbl7)
			table.clear(tbl6)
		end

		bindableEvent.Event:Connect(fn4)
		return tbl6, fn4
	end

	local voidwareInternal = {
		GameStateChanged = Instance.new("BindableEvent"),
		GameState = "unknown",
		Services = services,
		Maid = index.new(),
		Connections = {},
		Functions = {},
		ESPTable = { Player = {} },
		Temp = {},
	}

	if shared.VoidDev then
		shared.VOIDWARE_INTERNAL = voidwareInternal
	end

	local obj = setmetatable({ __events = {} }, { __call = function(arg, key)
		if not arg.__events[key] then
			local obj = setmetatable({ __signals = {} }, { __index = function(arg2, arg3)
				if tostring(arg3) == "Connect" then
					return function(...)
						local signals = (...).__signals
						if not (select("#", ...) - 0 - 1 < 0) then
							return table.insert(signals, ...)
						end
						return table.insert()
					end
				end

				if tostring(arg3) == "Event" then
					return arg2
				end

				if tostring(arg3) == "Fire" then
					return function(...)
						for _, value in pairs((...).__signals) do
							local v = pcall
							local v4 = value

							if not (select("#", ...) - 0 - 1 < 0) then
								v(v4, ...)
							else
								v()
							end
						end
					end
				end
			end })

			arg.__events[key] = obj
			return obj
		end

		return arg.__events[key]
	end })

	local function fn4()
	end

	fn4 = setmetatable({ __monitors = {} }, { __call = function(arg, key)
		if not arg.__monitors[key] then
			arg.__monitors[key] = setmetatable({}, {
				__index = function(arg2, arg3)
					if arg3 ~= "Added" and arg3 ~= "Removed" then
						if arg3 == "addMiddleware" then
							return function(arg4, arg5)
								local v = fn4(arg4)

								local function fn5(arg6)
									local ok2, result = pcall(arg5, arg6)

									if ok2 then
										if result then
											v[#v + 1] = arg6
										end
									else
										warn(tostring(arg4) .. " __middleware ran into an err on checkFunc: " .. tostring(result))
									end
								end

								arg2.Added:Connect(fn5)

								arg2.Removed:Connect(function(arg6)
									local v4 = table.find(v, arg6)

									if v4 then
										table.remove(v, v4)
									end
								end)

								return v
							end
						end

						return
					end

					return obj(arg3)
				end,
				__newindex = function(arg2, arg3, arg4)
					local value = rawget(arg2, arg3)
					rawset(arg2, arg3, arg4)

					if arg4 ~= nil then
						arg2.Added:Fire(arg4)
					elseif value ~= nil and arg4 == nil then
						arg2.Removed:Fire(value)
					end
				end,
			})

			return arg.__monitors[key]
		end

		return arg.__monitors[key]
	end })

	fn(function()
		lib:GiveSignal(workspace:WaitForChild("Items").ChildAdded:Connect(function(W)pcall(function()W.ModelStreamingMode=Enum.ModelStreamingMode.Persistent;end);end))
		lib:GiveSignal(workspace:WaitForChild("Map"):WaitForChild("Landmarks").ChildAdded:Connect(function(W)pcall(function()W.ModelStreamingMode=Enum.ModelStreamingMode.Persistent;end);end))
	end, 10, function()
	end)

	fn(function()
		workspace:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("MainFire").ModelStreamingMode = Enum.ModelStreamingMode.Persistent
		;(function()for W,W in workspace:WaitForChild("Items"):GetChildren()do pcall(function()W.ModelStreamingMode=Enum.ModelStreamingMode.Persistent;end);end;end)()
		;(function()for W,W in workspace:WaitForChild("Map"):WaitForChild('Landmarks'):GetChildren()do pcall(function()W.ModelStreamingMode=Enum.ModelStreamingMode.Persistent;end);end;end)()
	end, 10, function()
	end)

	local tbl6 = {
		"Bolt",
		"Tyre",
		"Sheet Metal",
		"Old Radio",
		"Broken Fan",
		"Broken Microwave",
		"Washing Machine",
		"Old Car Engine",
		"UFO Scrap",
		"UFO Component",
		"UFO Junk",
		"Cultist Gem",
		"Gem of the Forest",
	}

	local tbl7 = {
		"Crossbow Cultist",
		"Cultist",
		"Sapling",
		"Feather",
		"Alien",
		"Log",
		"Chair",
		"Coal",
		"Fuel Canister",
		"Oil Barrel",
		"Biofuel",
	}

	local tbl8 = {
		"Carrot",
		"Mackerel",
		"Salmon",
		"Berry",
		"Ribs",
		"Stew",
		"Steak Dinner",
		"Morsel",
		"Steak",
		"Corn",
		"Cooked Morsel",
		"Cooked Steak",
		"Bandage",
		"MedKit",
		"Chilli",
		"Apple",
		"Cake",
	}

	local tbl9 = {
		"Infernal Sword",
		"Morningstar",
		"Crossbow",
		"Laser Sword",
		"Raygun",
		"Ice Axe",
		"Ice Sword",
		"Chainsaw",
		"Strong Axe",
		"Spear",
		"Good Axe",
		"Revolver",
		"Rifle",
		"Tactical Shotgun",
		"Revolver Ammo",
		"Rifle Ammo",
		"Alien Armour",
		"Frog Boots",
		"Leather Body",
		"Iron Body",
		"Thorn Body",
		"Riot Shield",
	}

	local tbl10 = {
		"Purple Fur Tuft",
		"Feather",
		"Wildfire",
		"Sacrifice Totem",
		"Old Rod",
		"Flower",
		"Coin Stack",
		"Giant Sack",
		"Good Sack",
		"Seed Box",
		"Chainsaw",
		"Old Flashlight",
		"Strong Flashlight",
		"Bunny Foot",
		"Wolf Pelt",
		"Bear Pelt",
		"Arctic Fox Pelt",
		"Alpha Wolf Pelt",
		"Polar Bear Pelt",
		"Bear Corpse",
		"Gem of the Forest Fragment",
		"Diamond",
		"Defense Blueprint",
	}

	local tbl11 = {
		"Frog",
		"Scorpion",
		"Hellephant",
		"Ram",
		"Naill",
		"FrogBlue",
		"FrogPurple",
		"Wolf",
		"Bear",
		"Bunny",
		"Arctic Fox",
		"Mammoth",
		"Cultist",
		"Crossbow Cultist",
		"Juggernaut Cultist",
		"Polar Bear",
		"Alpha Wolf",
		"Alien",
		"Alien Elite",
	}

	local tbl12 = { "White Lily", "Blue Orchid", "Purple Carnation", "Red Rose", "Yellow Peony", "Pink Tulip" }
	local tbl13 = { "Basic Egg" }
	local tbl14 = { "Ram", "Deer", "Owl" }

	local tbl15 = {
		"Jungle Cultist",
		"Darkstring Cultist",
		"Shadow Cultist",
		"Brutal Cultist",
		"Crossbow Cultist",
		"Juggernaut Cultist",
	}

	Check_Meta_Table = function(arg)
		return arg ~= nil and type(arg) == "table"
	end

	updateMeta = function(arg)
		if Check_Meta_Table(arg.Characters) then
			tbl11 = arg.Characters
		end

		if Check_Meta_Table(arg.Others) then
			tbl10 = arg.Others
		end

		if Check_Meta_Table(arg.Guns_Armor) then
			tbl9 = arg.Guns_Armor
		end

		if Check_Meta_Table(arg.Food_Healing) then
			tbl8 = arg.Food_Healing
		end

		if Check_Meta_Table(arg.Fuel) then
			tbl7 = arg.Fuel
		end

		if Check_Meta_Table(arg.Gears) then
			tbl6 = arg.Gears
		end

		if Check_Meta_Table(arg.Flowers) then
			tbl12 = arg.Flowers
		end

		if Check_Meta_Table(arg.MonstersMeta) then
			tbl14 = arg.MonstersMeta
		end

		if Check_Meta_Table(arg.CultistMeta) then
			tbl15 = arg.CultistMeta
		end

		if Check_Meta_Table(arg.Eggs) then
			tbl13 = arg.Eggs
		end
	end

	fn(function()
		return game:GetService("HttpService"):JSONDecode(game:HttpGet("https://raw.githubusercontent.com/VapeVoidware/VWMeta/main/NightsInTheForest.json", true))
	end, 10, function(arg, arg2)
		if arg and arg2 ~= nil and type(arg2) == "table" then
			fn(function()
				if not isfolder("voidware_meta") then
					makefolder("voidware_meta")
				end

				writefile("voidware_meta/NightsInTheForest.json", game:GetService("HttpService"):JSONEncode(arg2))
			end, 5)

			updateMeta(arg2)
			return
		end

		return fn(function()
			return game:GetService("HttpService"):JSONDecode(readfile("voidware_meta/NightsInTheForest.json"))
		end, 10, function(arg3, arg4)
			if arg3 and arg4 ~= nil and type(arg4) == "table" then
				updateMeta(arg4)
			end
		end)
	end)

	voidwareInternal.Children = collection("ChildNPC")
	voidwareInternal.CoinStacks = collection("Coins")
	voidwareInternal.Flowers = collection("Flower")
	voidwareInternal.Chests = collection("Chest")
	voidwareInternal.Monsters = {}

	for _, value in pairs({}) do -- LOST ITERATOR: source not recoverable, loop disabled
		voidwareInternal.Monsters[tostring(value)] = {}

		voidwareInternal[tostring(value) .. "_MonsterCollection"] = collection(value, function(arg, arg2)
			if not table.find(voidwareInternal.Monsters[tostring(value)], arg2) then
				table.insert(voidwareInternal.Monsters[tostring(value)], arg2)
			end
		end, function(arg, arg2)
			local v = table.find(voidwareInternal.Monsters[tostring(value)], arg2)

			if v then
				table.remove(voidwareInternal.Monsters[tostring(value)], v)
			end
		end)
	end

	voidwareInternal.Functions.FetchMonsterMetaObjects = function(arg)
		return voidwareInternal.Monsters[tostring(arg)]
	end

	voidwareInternal.Functions.FetchSearchedMonsters = function()
		return (function(Z,l) return function()local W=Z[2][Z[1]].AutoStunChoiceDropdown and Z[2][Z[1]].AutoStunChoiceDropdown.Value or{};local Z={};local n=0;for M,M in W do local W=l.Monsters[M];if not W then continue;end;for l,l in W do n=n+1;Z[n]=l;end;end;return Z;end end)((up0),(up1))()
	end

	voidwareInternal.Functions.StunEntity = function(arg)
		local monsterHitByTorch = game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):FindFirstChild("MonsterHitByTorch")

		if monsterHitByTorch then
			local ok2, result = pcall(function()
				monsterHitByTorch:InvokeServer(arg)
			end)

			if ok2 then
				voidwareInternal.Functions.Alert2("Auto Stun", "Stunned " .. tostring(arg) .. "!")
			end

			return
		end
	end

	voidwareInternal.Functions.StunFunction = function()
		return (function(player,l,Z) return function()if not player.Character then return;end;local W=player.Character:FindFirstChild('HumanoidRootPart');if not W then return;end;local n=l[2][l[1]].AutoStunRange and l[2][l[1]].AutoStunRange.Value or 50;n=tonumber(n);local l=Z.Functions.FetchSearchedMonsters();for M,M in pairs(l)do if not M.PrimaryPart then continue;end;local l=M.PrimaryPart and M:GetPrimaryPartCFrame().p;if l and(W.Position-l).Magnitude<=n then Z.Functions.StunEntity(M);end;end;end end)((up0),(up2),(up1))()
	end

	createChildrenMonitor = function(arg)
		game:GetService("RunService")
		;(function(M,arg2,Z,l) return function()local W=M:GetChildren();for M,p in pairs(W)do game:GetService("RunService").Heartbeat:Wait();if shared.VoidwareLoadingDebug then print(tostring(M).."/"..tostring(#W)..' | '..tostring(p));end;if table.find(arg2,p)then continue;end;if tostring(p)=="Snare Trap"then pcall(function()end);end;if Z then pcall(Z,p);end;if l[tostring(p)]and not table.find(l[tostring(p)],p)and p.ClassName=="Model"then table.insert(l[tostring(p)],p);end;arg2[#arg2+1]=p;end;end end)((r1),(v3),(str),(up0))()
		local connection = arg.ChildAdded:Connect((function(l,arg2,Z) return function(W)l[#l+1]=W;if arg2 then pcall(arg2,W);end;if tostring(W)=='Snare Trap'then pcall(function()end);end;if Z[tostring(W)]and not table.find(Z[tostring(W)],W)and W.ClassName=="Model"then table.insert(Z[tostring(W)],W);end;end end)((v3),(str),(up0)))
		table.insert(voidwareInternal.Connections, connection)
		local connection2 = arg.ChildRemoved:Connect((function(Z,l) return function(W)local v=table.find(Z,W);if v then table.remove(Z,v);end;if l then pcall(l,W);end;end end)((v3),(str)))
		table.insert(voidwareInternal.Connections, connection2)
		return { added = connection, removed = connection2 }
	end

	local tbl16 = { AUTOMATICALLY_BRING_LOGS_TO_FIRE = false }
	voidwareInternal.Landmarks = fn4("Landmarks")
	voidwareInternal.Items = fn4("Items")
	local v, v4, v5 = pairs({ tbl6, tbl7, tbl8, tbl9, tbl10, tbl12, tbl13 })
	local v6 = table.pack(Q_1())

	if v6[1] then
		local v7 = v6[3]

		while true do
			for _, value in pairs(v7) do
				if not voidwareInternal[value] then
					voidwareInternal[value] = {}
				end
			end

			local v8 = table.pack(Q_1())
			if v8[1] then
				v7 = v8[3]
				continue
			end
			break
		end
	end

	voidwareInternal.Sapling = {}
	voidwareInternal.Craters = {}

	task.spawn(function()
		task.spawn(createChildrenMonitor, workspace:WaitForChild("Map"):WaitForChild("Landmarks"), voidwareInternal.Landmarks, (function(l,Z) return function(W)if W.ClassName~='Model'then return;end;local list=l[tostring(W)];if list and not table.find(list,W)then table.insert(list,W);if tostring(W)=="Snare Trap"then pcall(function()end);end;if tostring(W)=="Log"and Z.AUTOMATICALLY_BRING_LOGS_TO_FIRE then local Z=W;if Z and Z.Parent and Z:IsDescendantOf(workspace)and Z.PrimaryPart then local v7=l.Functions.RequestDrag(Z);if not v7 then return;end;Z:PivotTo(workspace:WaitForChild('Map'):WaitForChild('Campground'):WaitForChild("MainFire"):GetPrimaryPartCFrame());Z.PrimaryPart.Anchored=true;task.delay(0.1,function()if Z and Z.Parent then Z.PrimaryPart.Anchored=false;end;end);l.Functions.StopDrag(Z);end;end;else if string.find(string.lower(tostring(W)),'crater')then if W.ClassName=="Model"and W.PrimaryPart~=nil and W:FindFirstChild("OreNodes")and not table.find(l.Craters,W)then table.insert(l.Craters,W);end;end;end;end end)((up0),(up1)))
		task.spawn(createChildrenMonitor, workspace:WaitForChild("Items"), voidwareInternal.Items, (function(Z,l) return function(W)if W.ClassName~='Model'then return;end;local list=Z[tostring(W)];if list and not table.find(list,W)then table.insert(list,W);if tostring(W)=="Snare Trap"then pcall(function()end);end;if tostring(W)=='Log'and l.AUTOMATICALLY_BRING_LOGS_TO_FIRE then local l=W;if l and l.Parent and l:IsDescendantOf(workspace)and l.PrimaryPart then local W=Z.Functions.RequestDrag(l);if not W then return;end;l:PivotTo(workspace:WaitForChild('Map'):WaitForChild('Campground'):WaitForChild("MainFire"):GetPrimaryPartCFrame());l.PrimaryPart.Anchored=true;task.delay(0.1,function()if l and l.Parent then l.PrimaryPart.Anchored=false;end;end);Z.Functions.StopDrag(l);end;end;end;end end)((up0),(up1)))
		voidwareInternal.SmallTrees = {}
		voidwareInternal.SnowyTrees = {}
		voidwareInternal.LightTrees = {}
		voidwareInternal.BigTrees = {}

		local function fn5(arg)
			if arg.ClassName == "Model" and arg.PrimaryPart ~= nil then
				local v7, find2

				if not string.find(string.lower(tostring(arg)), "treebig") then
					if arg.Name == "Small Tree" then
						if table.find(voidwareInternal.SmallTrees, arg) then
							if arg.Name == "Snowy Small Tree" then
								v7 = table
								find2 = v7.find

								if not find2(voidwareInternal.SnowyTrees, arg) then
									table.insert(voidwareInternal.SnowyTrees, arg)

									if arg:GetAttribute("HasLights") then
										table.insert(voidwareInternal.LightTrees, arg)
									end
								end
							elseif arg.Name == "Northern Pine" then
								v7 = table
								find2 = v7.find

								if not find2(voidwareInternal.SnowyTrees, arg) then
									table.insert(voidwareInternal.SnowyTrees, arg)

									if arg:GetAttribute("HasLights") then
										table.insert(voidwareInternal.LightTrees, arg)
									end
								end
							end
						else
							table.insert(voidwareInternal.SmallTrees, arg)
						end
					elseif arg.Name == "Snowy Small Tree" then
						v7 = table
						find2 = v7.find

						if not find2(voidwareInternal.SnowyTrees, arg) then
							table.insert(voidwareInternal.SnowyTrees, arg)

							if arg:GetAttribute("HasLights") then
								table.insert(voidwareInternal.LightTrees, arg)
							end
						end
					elseif arg.Name == "Northern Pine" then
						v7 = table
						find2 = v7.find

						if not find2(voidwareInternal.SnowyTrees, arg) then
							table.insert(voidwareInternal.SnowyTrees, arg)

							if arg:GetAttribute("HasLights") then
								table.insert(voidwareInternal.LightTrees, arg)
							end
						end
					end
				elseif table.find(voidwareInternal.BigTrees, arg) then
					if arg.Name == "Small Tree" then
						if table.find(voidwareInternal.SmallTrees, arg) then
							if arg.Name == "Snowy Small Tree" then
								v7 = table
								find2 = v7.find

								if not find2(voidwareInternal.SnowyTrees, arg) then
									table.insert(voidwareInternal.SnowyTrees, arg)

									if arg:GetAttribute("HasLights") then
										table.insert(voidwareInternal.LightTrees, arg)
									end
								end
							elseif arg.Name == "Northern Pine" then
								v7 = table
								find2 = v7.find

								if not find2(voidwareInternal.SnowyTrees, arg) then
									table.insert(voidwareInternal.SnowyTrees, arg)

									if arg:GetAttribute("HasLights") then
										table.insert(voidwareInternal.LightTrees, arg)
									end
								end
							end
						else
							table.insert(voidwareInternal.SmallTrees, arg)
						end
					elseif arg.Name == "Snowy Small Tree" then
						v7 = table
						find2 = v7.find

						if not find2(voidwareInternal.SnowyTrees, arg) then
							table.insert(voidwareInternal.SnowyTrees, arg)

							if arg:GetAttribute("HasLights") then
								table.insert(voidwareInternal.LightTrees, arg)
							end
						end
					elseif arg.Name == "Northern Pine" and not table.find(voidwareInternal.SnowyTrees, arg) then
						table.insert(voidwareInternal.SnowyTrees, arg)

						if arg:GetAttribute("HasLights") then
							table.insert(voidwareInternal.LightTrees, arg)
						end
					end
				else
					table.insert(voidwareInternal.BigTrees, arg)
				end
			end
		end

		handleTree = fn5
		local foliage = workspace:WaitForChild("Map"):WaitForChild("Foliage")
		lib:GiveSignal(foliage.ChildAdded:Connect(handleTree))
		for _, value in pairs(foliage:GetChildren()) do
			handleTree(value)
		end

		lib:GiveSignal(foliage.ChildRemoved:Connect(function(child)
			if child.ClassName == "Model" then
				local v7, remove

				if not string.find(string.lower(tostring(child)), "treebig") then
					if child.Name == "Small Tree" then
						if not table.find(voidwareInternal.SmallTrees, child) then
							if child.Name == "Snowy Small Tree" and table.find(voidwareInternal.SnowyTrees, child) then
								v7 = table
								remove = v7.remove
								remove(voidwareInternal.SnowyTrees, table.find(voidwareInternal.SnowyTrees, child))
							end
						else
							local smallTrees = voidwareInternal.SmallTrees
							local smallTrees2 = voidwareInternal.SmallTrees
							local v8 = child
							table.remove(smallTrees, table.find(smallTrees2, v8))
						end
					elseif child.Name == "Snowy Small Tree" and table.find(voidwareInternal.SnowyTrees, child) then
						v7 = table
						remove = v7.remove
						remove(voidwareInternal.SnowyTrees, table.find(voidwareInternal.SnowyTrees, child))
						return
					end
				elseif not table.find(voidwareInternal.BigTrees, child) then
					if child.Name == "Small Tree" then
						if not table.find(voidwareInternal.SmallTrees, child) then
							if child.Name == "Snowy Small Tree" and table.find(voidwareInternal.SnowyTrees, child) then
								v7 = table
								remove = v7.remove
								remove(voidwareInternal.SnowyTrees, table.find(voidwareInternal.SnowyTrees, child))
								return
							end
						else
							table.remove(voidwareInternal.SmallTrees, table.find(voidwareInternal.SmallTrees, child))
							return
						end
					elseif child.Name == "Snowy Small Tree" and table.find(voidwareInternal.SnowyTrees, child) then
						table.remove(voidwareInternal.SnowyTrees, table.find(voidwareInternal.SnowyTrees, child))
						return
					end
				else
					table.remove(voidwareInternal.BigTrees, table.find(voidwareInternal.BigTrees, child))
				end
			end
		end))
	end)

	voidwareInternal.Store = { Wood = 0, Gems = 0, Candy = 0, Scraps = 0 }

	voidwareInternal.StoreChanged = {
		__conns = {},
		Connect = function(arg, key, arg2)
			if not arg.__conns[key] then
				arg.__conns[key] = {}
			end

			assert(arg2 ~= nil and type(arg2) == "function", "req not met")
			table.insert(arg.__conns[key], arg2)
		end,
		Fire = function(arg, key, arg2)
			if arg.__conns[key] then
				for _, value in pairs({}) do -- LOST ITERATOR: source not recoverable, loop disabled
					pcall(value, arg2)
				end

				return
			end
		end,
	}

	hookItemCount = function(arg, arg2)
		voidwareInternal.Store[arg2] = voidwareInternal.Store[arg2] or 0
		local store = voidwareInternal.Store
		local n

		if not (arg.Text ~= nil) then
			n = 0
		else
			n = tonumber(arg.Text) ~= nil and tonumber(arg.Text)

			if not n then
				n = 0
				store[arg2] = n

				lib:GiveSignal(arg:GetPropertyChangedSignal("Text"):Connect(function()
					local store2 = voidwareInternal.Store
					local v7 = arg2
					local n2

					if not (arg.Text ~= nil) then
						n2 = 0
					else
						n2 = tonumber(arg.Text) ~= nil and tonumber(arg.Text) or 0
					end

					store2[v7] = n2
					voidwareInternal.StoreChanged:Fire(arg2, voidwareInternal.Store[arg2])
					print("change", voidwareInternal.Store[arg2], arg2)
				end))

				print(voidwareInternal.Store[arg2], arg2)
				return
			end
		end

		store[arg2] = n

		lib:GiveSignal(arg:GetPropertyChangedSignal("Text"):Connect(function()
			local store2 = voidwareInternal.Store
			local v7 = arg2
			local n2

			if not (arg.Text ~= nil) then
				n2 = 0
			else
				n2 = tonumber(arg.Text) ~= nil and tonumber(arg.Text) or 0
			end

			store2[v7] = n2
			voidwareInternal.StoreChanged:Fire(arg2, voidwareInternal.Store[arg2])
			print("change", voidwareInternal.Store[arg2], arg2)
		end))

		print(voidwareInternal.Store[arg2], arg2)
	end

	handlePcall = function(arg, arg2, arg3)
		local str2 = arg3 or ""

		if not arg then
			warn(debug.traceback("[" .. tostring(str2) .. "] Pcall Error: " .. tostring(arg2)))
		end
	end

	task.spawn(function()
		handlePcall(pcall(function()
			local materials = localPlayer:WaitForChild("PlayerGui"):WaitForChild("Interface"):WaitForChild("CraftingTable"):WaitForChild("Materials")
			handlePcall(pcall(hookItemCount, materials:WaitForChild("GemAmount"), "Gems"), "GemItemCountHook")
			handlePcall(pcall(hookItemCount, materials:WaitForChild("WoodAmount"), "Wood"), "WoodItemCountHook")
			handlePcall(pcall(hookItemCount, materials:WaitForChild("ScrapAmount"), "Scraps"), "ScrapsItemCountHook")
		end), "CoreItemCountHook")
	end)

	task.spawn(function()
		handlePcall(pcall(hookItemCount, localPlayer:WaitForChild("PlayerGui"):WaitForChild("Interface"):WaitForChild("CandyCount"):WaitForChild("Count"), "Candy"), "CandyCountHook")
	end)

	voidwareInternal.Functions.Alert = function(arg, arg2)
		local v7 = lib
		local notify = lib.Notify
		local v8 = arg
		local v9 = arg2
		notify(v7, v8, v9 or 5)
		local sound = Instance.new("Sound", workspace)
		sound.SoundId = "rbxassetid://4590662766"
		sound.Volume = 2
		sound.PlayOnRemove = true
		sound:Destroy()
	end

	voidwareInternal.Functions.Alert2 = function(arg, arg2, arg3)
		if changedFrom == "Wind" or changedFrom == "WindUI" then
			lib:Notify(arg, arg2, arg3 or 5, true)
			local sound = Instance.new("Sound", workspace)
			sound.SoundId = "rbxassetid://4590662766"
			sound.Volume = 2
			sound.PlayOnRemove = true
			sound:Destroy()
			return
		end

		return voidwareInternal.Functions.Alert(arg2, arg3)
	end

	voidwareInternal.Functions.Warn = function(arg)
		warn("WARN - voidware:", arg)
	end

	local tbl17 = { ["Water Hole1"] = "Water Hole" }

	voidwareInternal.Functions.ESP = function(arg)
		if arg.Object then
			local object = { Object = arg.Object, Text = arg.Text or "No Text", TextParent = arg.TextParent }
			local color = arg.Color
			local n, billboardGui, textParent, highlight

			if color then
				object.Color = color
				object.Offset = arg.Offset or Vector3.zero
				object.IsEntity = arg.IsEntity or false
				object.Type = arg.Type or "None"
				object.Highlights = {}
				object.Humanoid = nil
				object.RSConnection = nil
				object.Connections = {}
				object.Text = tbl17[object.Text] or object.Text
				n = #voidwareInternal.ESPTable[object.Type] + 1
				local highlight2

				if not object.IsEntity then
					highlight2 = Instance.new("Highlight")
					highlight2.Adornee = object.Object
					highlight2.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
					highlight2.FillColor = object.Color
					highlight2.FillTransparency = options.ESPFillTransparency.Value
					highlight2.OutlineColor = object.Color
					highlight2.OutlineTransparency = options.ESPOutlineTransparency.Value
					highlight2.Enabled = toggles.ESPHighlight.Value
					highlight2.Parent = object.Object
					table.insert(object.Highlights, highlight2)
					billboardGui = Instance.new("BillboardGui")
					textParent = object.TextParent or object.Object
				elseif object.Object.PrimaryPart.Transparency == 1 then
					object.Object:SetAttribute("Transparency", object.Object.PrimaryPart.Transparency)
					object.Humanoid = Instance.new("Humanoid", object.Object)
					object.Object.PrimaryPart.Transparency = 0.99
					highlight = Instance.new("Highlight")
					highlight.Adornee = object.Object
					highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
					highlight.FillColor = object.Color
					highlight.FillTransparency = options.ESPFillTransparency.Value
					highlight.OutlineColor = object.Color
					highlight.OutlineTransparency = options.ESPOutlineTransparency.Value
					highlight.Enabled = toggles.ESPHighlight.Value
					highlight.Parent = object.Object
					table.insert(object.Highlights, highlight)
					billboardGui = Instance.new("BillboardGui")
					textParent = object.TextParent or object.Object
				else
					highlight2 = Instance.new("Highlight")
					highlight2.Adornee = object.Object
					highlight2.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
					highlight2.FillColor = object.Color
					highlight2.FillTransparency = options.ESPFillTransparency.Value
					highlight2.OutlineColor = object.Color
					highlight2.OutlineTransparency = options.ESPOutlineTransparency.Value
					highlight2.Enabled = toggles.ESPHighlight.Value
					highlight2.Parent = object.Object
					table.insert(object.Highlights, highlight2)
					billboardGui = Instance.new("BillboardGui")
					textParent = object.TextParent or object.Object
				end
			else
				object.Color = Color3.new()
				object.Offset = arg.Offset or Vector3.zero
				object.IsEntity = arg.IsEntity or false
				object.Type = arg.Type or "None"
				object.Highlights = {}
				object.Humanoid = nil
				object.RSConnection = nil
				object.Connections = {}
				object.Text = tbl17[object.Text] or object.Text
				n = #voidwareInternal.ESPTable[object.Type] + 1

				if not object.IsEntity then
					highlight = Instance.new("Highlight")
					highlight.Adornee = object.Object
					highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
					highlight.FillColor = object.Color
					highlight.FillTransparency = options.ESPFillTransparency.Value
					highlight.OutlineColor = object.Color
					highlight.OutlineTransparency = options.ESPOutlineTransparency.Value
					highlight.Enabled = toggles.ESPHighlight.Value
					highlight.Parent = object.Object
					table.insert(object.Highlights, highlight)
					billboardGui = Instance.new("BillboardGui")
					textParent = object.TextParent or object.Object
				elseif object.Object.PrimaryPart.Transparency == 1 then
					object.Object:SetAttribute("Transparency", object.Object.PrimaryPart.Transparency)
					object.Humanoid = Instance.new("Humanoid", object.Object)
					object.Object.PrimaryPart.Transparency = 0.99
					highlight = Instance.new("Highlight")
					highlight.Adornee = object.Object
					highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
					highlight.FillColor = object.Color
					highlight.FillTransparency = options.ESPFillTransparency.Value
					highlight.OutlineColor = object.Color
					highlight.OutlineTransparency = options.ESPOutlineTransparency.Value
					highlight.Enabled = toggles.ESPHighlight.Value
					highlight.Parent = object.Object
					table.insert(object.Highlights, highlight)
					billboardGui = Instance.new("BillboardGui")
					textParent = object.TextParent or object.Object
				else
					highlight = Instance.new("Highlight")
					highlight.Adornee = object.Object
					highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
					highlight.FillColor = object.Color
					highlight.FillTransparency = options.ESPFillTransparency.Value
					highlight.OutlineColor = object.Color
					highlight.OutlineTransparency = options.ESPOutlineTransparency.Value
					highlight.Enabled = toggles.ESPHighlight.Value
					highlight.Parent = object.Object
					table.insert(object.Highlights, highlight)
					billboardGui = Instance.new("BillboardGui")
					textParent = object.TextParent or object.Object
				end
			end

			billboardGui.Adornee = textParent
			billboardGui.AlwaysOnTop = true
			billboardGui.ClipsDescendants = false
			billboardGui.Size = UDim2.new(0, 1, 0, 1)
			billboardGui.StudsOffset = object.Offset
			billboardGui.Parent = object.TextParent or object.Object
			local textLabel = Instance.new("TextLabel")
			textLabel.BackgroundTransparency = 1
			textLabel.Font = Enum.Font.Oswald
			textLabel.Size = UDim2.new(1, 0, 1, 0)
			textLabel.Text = object.Text
			textLabel.TextColor3 = object.Color
			textLabel.TextSize = options.ESPTextSize.Value
			textLabel.TextStrokeColor3 = Color3.new(0, 0, 0)
			textLabel.TextStrokeTransparency = 0.75
			textLabel.Parent = billboardGui

			object.SetColor = function(color2)
				object.Color = color2
				for _, value in pairs(object.Highlights) do
					value.FillColor = color2
					value.OutlineColor = color2
				end

				textLabel.TextColor3 = color2
			end

			object.Destroy = function()
				if object.RSConnection then
					pcall(function()
						object.RSConnection:Disconnect()
					end)
				end

				if object.IsEntity and object.Object then
					if object.Object.PrimaryPart then
						object.Object.PrimaryPart.Transparency = object.Object.PrimaryPart:GetAttribute("Transparency")
					end

					if object.Humanoid then
						object.Humanoid:Destroy()
					end
				end

				for _, value in pairs(object.Highlights) do
					value:Destroy()
				end

				if billboardGui then
					billboardGui:Destroy()
				end

				if voidwareInternal.ESPTable[object.Type][n] then
					voidwareInternal.ESPTable[object.Type][n] = nil
				end

				for _, connection in pairs(object.Connections) do
					pcall(function()
						connection:Disconnect()
					end)
				end

				object.Connections = {}
			end

			object.RSConnection = runService.RenderStepped:Connect((function(Z,l,p,guiObject,M) return function()if not Z.Object or not Z.Object:IsDescendantOf(workspace)then Z.Destroy();return;end;for W,W in pairs(Z.Highlights)do W.Enabled=l[2][l[1]].ESPHighlight.Value;W.FillTransparency=p[2][p[1]].ESPFillTransparency.Value;W.OutlineTransparency=p[2][p[1]].ESPOutlineTransparency.Value;end;guiObject.TextSize=p[2][p[1]].ESPTextSize.Value;if l[2][l[1]].ESPDistance.Value then guiObject.Text=string.format("%s\n[%s]",Z.Text,math.floor(M.Functions.DistanceFromCharacter(Z.Object)));else guiObject.Text=Z.Text;end;end end)((v3),(up3),(up2),(changedFrom),(up0)))

			object.GiveSignal = function(arg2)
				table.insert(object.Connections, arg2)
			end

			voidwareInternal.ESPTable[object.Type][n] = object
			return object
		end

		return voidwareInternal.Functions.Warn("ESP Object is nil")
	end

	voidwareInternal.Functions.PlayerESP = function(player)
		if player.Character and player.Character.PrimaryPart and player.Character:FindFirstChild("Humanoid") and player.Character.Humanoid.Health > 0 then
			local v7 = voidwareInternal.Functions.ESP({
				Type = "Player",
				Object = player.Character,
				Text = string.format("%s [%s]", player.DisplayName, math.floor(player.Character.Humanoid.Health)),
				TextParent = player.Character.PrimaryPart,
				Color = options.PlayerEspColor.Value,
			})

			v7.GiveSignal(player.Character.Humanoid.HealthChanged:Connect(function(health)
				if not (health > 0) then
					v7.Destroy()
				else
					v7.Text = string.format("%s [%s]", player.DisplayName, math.floor(health))
				end
			end))

			return
		end
	end

	voidwareInternal.Functions.SafeRequire = function(arg)
		if not voidwareInternal.Temp[tostring(arg)] then
			local ok2, result = pcall(function()
				return require(arg)
			end)

			local v7

			if ok2 then
				voidwareInternal.Temp[tostring(arg)] = result
				v7 = result
			else
				warn("[SafeRequire]: Failure loading " .. tostring(arg) .. " (" .. tostring(result) .. ")")
				v7 = ok2
			end

			return v7
		end

		return voidwareInternal.Temp[tostring(arg)]
	end

	local safeRequire = voidwareInternal.Functions.SafeRequire
	local playerScripts = localPlayer:WaitForChild("PlayerScripts", 10)

	if playerScripts then
		playerScripts = localPlayer:WaitForChild("PlayerScripts", 10):WaitForChild("Client", 10)
	end

	local tbl18 = safeRequire(playerScripts)
	local remoteEvents = replicatedStorage:WaitForChild("RemoteEvents", 15)

	local events = setmetatable({}, { __index = function(arg, arg2)
		if remoteEvents then
			local v7 = remoteEvents:FindFirstChild(arg2)
			if not v7 then
				return v7
			end
			rawset(arg, arg2, v7)
			return rawget(arg, arg2)
		end
	end })

	local tbl19 = { CheckCollectCurrency = function(arg)
		arg:GetAttribute("QueuedToTake")

		if not arg:HasTag("Coins") then
			if not arg:HasTag("Flower") then
				if not arg:GetAttribute("Diamonds") then
					return
				end
				events.RequestTakeDiamonds:FireServer(arg)
				return true
			end

			events.RequestPickFlower:InvokeServer(arg)
			return "flower"
		end

		events.RequestCollectCoints:InvokeServer(arg)
		return true
	end }

	local n, n2, n3

	if not tbl18 then
		warn("GameClient failed to init")

		local function fn5(arg, text)
			return table.find(arg, text) and true or false
		end

		local function fn6(arg, text)
			for i = 1, #arg do
				if arg[i] ~= text then
					continue
				end
				table.remove(arg, i)
				return
			end
		end

		local tbl20 = {}

		local tbl21 = { GetAnimationLength = function(arg)
			local animationId = arg.AnimationId

			if not tbl20[animationId] then
				local keyframeSequenceAsync = game:GetService("KeyframeSequenceProvider"):GetKeyframeSequenceAsync(animationId)
				local keyframes = keyframeSequenceAsync:GetKeyframes()
				local n4 = 0

				for i = 1, #keyframes do
					local time_ = keyframes[i].Time

					if n4 < time_ then
						while true do
							n4 = time_
							local exitTo = nil
							local exitTo2 = nil
							local v7

							while true do
								if T_1 <= 0 then
									exitTo2 = 1
									break
								else
									if Q_1 <= H_1 then
										v7 = Q_1
										time_ = keyframes[v7].Time

										if not (n4 < time_) then
											continue
										else
											exitTo2 = 2
											break
										end
									end

									break
								end
							end

							if exitTo2 == 1 then
								if Q_1 >= H_1 then
									v7 = Q_1

									while true do
										time_ = keyframes[v7].Time

										if not (n4 < time_) then
											local exitTo3 = nil

											while true do
												if T_1 <= 0 then
													exitTo3 = 1
													break
												else
													if Q_1 <= H_1 then
														v7 = Q_1
														time_ = keyframes[v7].Time

														if not (n4 < time_) then
															continue
														else
															exitTo3 = 2
															break
														end
													end

													break
												end
											end

											if exitTo3 == 1 then
												if Q_1 >= H_1 then
													v7 = Q_1
													continue
												end
											else
												if exitTo3 == 2 then
													exitTo = 1
												end

												break
											end

											break
										else
											exitTo = 1
											break
										end
									end
								end
							elseif exitTo2 == 2 then
								exitTo = 1
							end

							if exitTo == 1 then
								continue
							end
							break
						end

						keyframeSequenceAsync:Destroy()
						tbl20[animationId] = n4
						return n4
					end
				end

				keyframeSequenceAsync:Destroy()
				tbl20[animationId] = n4
				return n4
			end

			return tbl20[animationId]
		end }

		local flowerAmount = localPlayer:WaitForChild("PlayerGui"):WaitForChild("Interface").FlowerAmount
		local coinAmount = localPlayer:WaitForChild("PlayerGui"):WaitForChild("Interface").CoinAmount
		local animation = Instance.new("Animation")
		animation.AnimationId = "rbxassetid://105026852273857"
		n = tbl21.GetAnimationLength(animation) / 2
		v_u_11 = Instance.new("Animation")
		v_u_11.AnimationId = "rbxassetid://83991600543889"
		n2 = 0
		n3 = 0

		UpdateFlowers = function(text, arg)
			if arg then
				flowerAmount.FlowerLabel.Size = UDim2.new(0.524, 0, 1.358, 0)
				tweenService:Create(flowerAmount.FlowerLabel, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), { Size = UDim2.new(0.385, 0, 1, 0) }):Play()
			end

			n2 += 1
			local v7 = n2
			flowerAmount:WaitForChild("TextLabel").Text = text
			flowerAmount.Visible = true
			tbl18.Interface.Flower.FlowerAmount.Text = text

			if text <= 0 then
				flowerAmount.Visible = false
			end

			task.spawn(function()
				wait(10)

				if n2 == v7 then
					flowerAmount.Visible = false
					flowerAmount.TextLabel.Text = v_u_4:GetAttribute("Coins") or 0
				end
			end)
		end

		UpdateCoins = function(text, arg)
			local spawn2, fn7

			if not arg then
				n3 += 1
				local v7 = n3
				coinAmount.TextLabel.Text = text
				coinAmount.Visible = true

				if text <= 0 then
					coinAmount.Visible = false
				end

				spawn2 = task.spawn

				fn7 = function()
					wait(10)

					if n3 == v7 then
						coinAmount.Visible = false
					end
				end
			else
				coinAmount.CoinLabel.Size = UDim2.new(0.524, 0, 1.358, 0)
				tweenService:Create(coinAmount.CoinLabel, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), { Size = UDim2.new(0.385, 0, 1, 0) }):Play()
				n3 += 1
				local v7 = n3
				coinAmount.TextLabel.Text = text
				coinAmount.Visible = true

				if text <= 0 then
					coinAmount.Visible = false
				end

				spawn2 = task.spawn

				fn7 = function()
					wait(10)

					if n3 == v7 then
						coinAmount.Visible = false
					end
				end
			end

			spawn2(fn7)
		end

		tbl18 = {
			Events = events,
			Sound = { Play = function()
			end },
			FlowerAndCoinsClient = {
				FlowerAmount = tonumber(flowerAmount.TextLabel.Text),
				CoinAmount = tonumber(coinAmount.TextLabel.Text),
				PullFlower = function(arg)
					local flowerAndCoinsClient = tbl18.FlowerAndCoinsClient

					task.spawn(function()
						if arg then
							local clone = arg:Clone()
							clone:RemoveTag("Interaction")
							clone.Parent = arg.Parent

							if clone and clone.Parent and clone:FindFirstChild("AnimationController") then
								clone.AnimationController.Animator:LoadAnimation(animation):Play(0.1, 1, 2)
								wait(n)
								tbl18.Sound.Play("FlowerPick", { Duplicate = true })
								flowerAndCoinsClient.FlowerAmount = flowerAndCoinsClient.FlowerAmount + 1
								UpdateFlowers(flowerAndCoinsClient.FlowerAmount, true)
								clone:Destroy()
							end
						end
					end)
				end,
				PickupCoins = function(arg)
					local flowerAndCoinsClient = tbl18.FlowerAndCoinsClient

					task.spawn(function()
						if arg then
							local attribute = arg:GetAttribute("CoinAmount")
							local clone = arg:Clone()
							clone:RemoveTag("Interaction")

							pcall(function()
								clone.PrimaryPart = clone.HumanoidRootPart
							end)

							clone:RemoveTag("Coins")
							clone.PrimaryPart.Anchored = true
							clone.Parent = arg.Parent

							if arg then
								arg:Destroy()
							end

							if clone and clone.Parent and clone:FindFirstChild("AnimationController") then
								clone.AnimationController.Animator:LoadAnimation(v_u_11):Play(0.1, 1, 2)

								task.spawn(function()
									local mossyCoin3 = clone["Mossy Coin3"]
									wait()
									for _, value in pairs(mossyCoin3:GetChildren()) do
										if value:IsA("BasePart") then
											tweenService:Create(value, TweenInfo.new(0.13, Enum.EasingStyle.Linear), { Transparency = 1 }):Play()
										end
									end
								end)

								task.spawn(function()
									local mossyCoin4 = clone["Mossy Coin4"]
									wait(0.05)
									for _, value in pairs(mossyCoin4:GetChildren()) do
										if value:IsA("BasePart") then
											tweenService:Create(value, TweenInfo.new(0.16, Enum.EasingStyle.Linear), { Transparency = 1 }):Play()
										end
									end
								end)

								task.spawn(function()
									local mossyCoin5 = clone["Mossy Coin5"]
									wait(0.1)
									for _, value in pairs(mossyCoin5:GetChildren()) do
										if value:IsA("BasePart") then
											tweenService:Create(value, TweenInfo.new(0.21, Enum.EasingStyle.Linear), { Transparency = 1 }):Play()
										end
									end
								end)

								task.spawn(function()
									local mossyCoin2 = clone["Mossy Coin2"]
									wait(0.2)
									for _, value in pairs(mossyCoin2:GetChildren()) do
										if value:IsA("BasePart") then
											tweenService:Create(value, TweenInfo.new(0.17, Enum.EasingStyle.Linear), { Transparency = 1 }):Play()
										end
									end
								end)

								task.spawn(function()
									local mossyCoin = clone["Mossy Coin"]
									wait(0.3)
									for _, value in pairs(mossyCoin:GetChildren()) do
										if value:IsA("BasePart") then
											tweenService:Create(value, TweenInfo.new(0.25, Enum.EasingStyle.Linear), { Transparency = 1 }):Play()
										end
									end
								end)

								tbl18.Sound.Play("CoinPickup", { Duplicate = true })
								wait(0.5)
								flowerAndCoinsClient.CoinAmount = flowerAndCoinsClient.CoinAmount + attribute
								UpdateCoins(flowerAndCoinsClient.CoinAmount, true)
								clone:Destroy()
								local response = tbl18.Events.RequestCollectCoints:InvokeServer(arg)

								if not response then
									flowerAndCoinsClient.CoinAmount = flowerAndCoinsClient.CoinAmount - attribute
								elseif not response.Success then
									flowerAndCoinsClient.CoinAmount = flowerAndCoinsClient.CoinAmount - attribute
									return
								end
							end
						end
					end)
				end,
			},
			InteractionHandler = {
				CheckCollectCurrency = function(arg)
					arg:GetAttribute("QueuedToTake")

					if not arg:HasTag("Coins") then
						if not arg:HasTag("Flower") then
							if not arg:GetAttribute("Diamonds") then
								return
							end
							events.RequestTakeDiamonds:FireServer(arg)
							return true
						end

						events.RequestPickFlower:InvokeServer(arg)
						return "flower"
					end

					task.spawn(function()
						events.RequestCollectCoints:InvokeServer(arg)
					end)

					return true
				end,
				PlayerHandler = setmetatable({}, { __index = function(arg, arg2)
					if arg2 == "Alive" then
						return localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid") and localPlayer.Character:FindFirstChildOfClass("Humanoid").Health > 0
					end
				end }),
				PopUpUI = { AddPopUp = function(text, arg, arg2, arg3)
					local background = nil

					task.spawn(function()
						background = localPlayer:WaitForChild("PlayerGui"):WaitForChild("NotificationsMenu").NotificationsMenu.NotificationsMenu.Background
					end)

					task.spawn(function()
						arg3 = arg3 or {}

						if arg == "note" then
							if fn5(v_u_12, text) then
								return
							end
							table.insert(v_u_12, text)

							task.spawn(function()
								wait(20)
								fn6(v_u_12, text)
							end)

							local clone = background.NoteTemplate:Clone()
							v_u_11 = v_u_11 + 1
							clone.Name = "MessageToDestroy"
							clone.LayoutOrder = v_u_11
							clone.TextLabel.Text = text
							clone.TextLabel.MaxVisibleGraphemes = 0
							clone.ImageLabel.ImageTransparency = 1

							clone.ImageLabel.MouseButton1Down:Connect(function()
								if clone then
									clone:Destroy()
								end
							end)

							clone.Visible = true
							clone.Parent = background
							tweenService:Create(clone.ImageLabel, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), { ImageTransparency = 0.3 }):Play()

							task.spawn(function()
								local state = 1
								local clone2, n4, n5, n6, v7, str2, v8, str3, v9, str4, v10, v11, v12, v13, n7

								while true do
									if state < 30 then
										if state < 15 then
											if state == 1 then
												wait(0.3)

												if not clone then
													state = 58
												else
													state = 2
												end
											elseif state == 2 then
												local n8 = #clone.TextLabel.Text
												clone2 = flowerAmount.Core.Sounds.Typewriter:Clone()
												clone2.Parent = flowerAmount.Core.Sounds
												n4 = 1
												n5 = n8 + 0
												n6 = 1 - n4
												state = 3
											elseif state == 3 then
												n6 += n4

												if n4 <= 0 then
													state = 6
												else
													state = 4
												end
											elseif state == 4 then
												if n6 <= n5 then
													state = 5
												else
													state = 50
												end
											elseif state == 5 then
												v7 = n6
												state = 8
											elseif state == 6 then
												if n6 >= n5 then
													state = 7
												else
													state = 50
												end
											elseif state == 7 then
												v7 = n6
												state = 8
											elseif state == 8 then
												state = 9
											elseif state == 9 then
												if not clone then
													state = 46
												else
													state = 10
												end
											elseif state == 10 then
												if not clone.Parent then
													state = 46
												else
													state = 11
												end
											elseif state == 11 then
												clone.TextLabel.MaxVisibleGraphemes = v7
												clone2:Resume()
												str2 = string.sub(clone.TextLabel.Text, v7, v7)

												if str2 == "." then
													state = 14
												else
													state = 12
												end
											elseif state == 12 then
												if str2 == "," then
													state = 13
												else
													state = 25
												end
											elseif state == 13 then
												clone2:Pause()
												task.wait(0.5)
												state = 3
											elseif state == 14 then
												state = 15
											end
										elseif state == 15 then
											clone2:Pause()
											task.wait(1)
											state = 16
										elseif state == 16 then
											n6 += n4

											if n4 <= 0 then
												state = 19
											else
												state = 17
											end
										elseif state == 17 then
											if n6 <= n5 then
												state = 18
											else
												state = 50
											end
										elseif state == 18 then
											v8 = n6
											state = 21
										elseif state == 19 then
											if n6 >= n5 then
												state = 20
											else
												state = 50
											end
										elseif state == 20 then
											v8 = n6
											state = 21
										elseif state == 21 then
											if not clone then
												state = 16
											else
												state = 22
											end
										elseif state == 22 then
											if not clone.Parent then
												state = 16
											else
												state = 23
											end
										elseif state == 23 then
											clone.TextLabel.MaxVisibleGraphemes = v8
											clone2:Resume()
											str3 = string.sub(clone.TextLabel.Text, v8, v8)

											if str3 == "." then
												state = 15
											else
												state = 24
											end
										elseif state == 24 then
											if str3 == "," then
												state = 37
											else
												state = 25
											end
										elseif state == 25 then
											task.wait(0.03)
											state = 26
										elseif state == 26 then
											n6 += n4

											if n4 <= 0 then
												state = 29
											else
												state = 27
											end
										elseif state == 27 then
											if n6 <= n5 then
												state = 28
											else
												state = 50
											end
										elseif state == 28 then
											v9 = n6
											state = 31
										elseif state == 29 then
											if n6 >= n5 then
												state = 30
											else
												state = 50
											end
										end
									elseif state < 44 then
										if state == 30 then
											v9 = n6
											state = 31
										elseif state == 31 then
											if not clone then
												state = 26
											else
												state = 32
											end
										elseif state == 32 then
											if not clone.Parent then
												state = 26
											else
												state = 33
											end
										elseif state == 33 then
											clone.TextLabel.MaxVisibleGraphemes = v9
											clone2:Resume()
											str4 = string.sub(clone.TextLabel.Text, v9, v9)

											if str4 == "." then
												state = 36
											else
												state = 34
											end
										elseif state == 34 then
											if str4 == "," then
												state = 35
											else
												state = 25
											end
										elseif state == 35 then
											clone2:Pause()
											task.wait(0.5)
											state = 26
										elseif state == 36 then
											clone2:Pause()
											task.wait(1)
											state = 26
										elseif state == 37 then
											clone2:Pause()
											task.wait(0.5)
											state = 38
										elseif state == 38 then
											n6 += n4

											if n4 <= 0 then
												state = 41
											else
												state = 39
											end
										elseif state == 39 then
											if n6 <= n5 then
												state = 40
											else
												state = 42
											end
										elseif state == 40 then
											v8 = n6
											state = 44
										elseif state == 41 then
											if n6 >= n5 then
												state = 43
											else
												state = 42
											end
										elseif state == 42 then
											state = 50
										elseif state == 43 then
											v8 = n6
											state = 44
										end
									elseif state == 44 then
										if not clone then
											state = 38
										else
											state = 45
										end
									elseif state == 45 then
										if not clone.Parent then
											state = 38
										else
											state = 23
										end
									elseif state == 46 then
										n6 += n4

										if n4 <= 0 then
											state = 49
										else
											state = 47
										end
									elseif state == 47 then
										if n6 <= n5 then
											state = 48
										else
											state = 50
										end
									elseif state == 48 then
										v7 = n6
										state = 9
									elseif state == 49 then
										if n6 >= n5 then
											state = 57
										else
											state = 50
										end
									elseif state == 50 then
										n6 = v10
										n5 = v11
										n4 = v12
										clone2:Pause()
										v13 = wait
										n7 = arg2

										if n7 then
											state = 52
										else
											state = 51
										end
									elseif state == 51 then
										n7 = 8.5
										state = 52
									elseif state == 52 then
										v13(n7)

										if not clone then
											state = 55
										else
											state = 53
										end
									elseif state == 53 then
										if not clone.Parent then
											state = 55
										else
											state = 54
										end
									elseif state == 54 then
										clone:Destroy()
										state = 55
									elseif state == 55 then
										if not clone2 then
											state = 58
										else
											state = 56
										end
									elseif state == 56 then
										clone2:Destroy()
										state = 58
									elseif state == 57 then
										v7 = n6
										state = 9
									elseif state == 58 then
										return
									end
								end
							end)
						else
							local clone = background.Template:Clone()
							clone.Name = "MessageToDestroy"

							if not arg then
								if not arg then
									if not arg then
										if not arg then
											if not arg then
												if not arg then
													if not arg then
														if arg and arg == "orange" then
															clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
														end
													elseif arg == "blue" then
														tbl18.Sound.Play("Error")
														clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
													elseif arg and arg == "orange" then
														clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
													end
												elseif arg == "alien" then
													clone.TextLabel.TextColor3 = Color3.fromRGB(37, 134, 22)
												elseif not arg then
													if arg and arg == "orange" then
														clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
													end
												elseif arg == "blue" then
													tbl18.Sound.Play("Error")
													clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
												elseif arg and arg == "orange" then
													clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
												end
											elseif arg == "diamond" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(0, 199, 217)
											elseif not arg then
												if not arg then
													if arg and arg == "orange" then
														clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
													end
												elseif arg == "blue" then
													tbl18.Sound.Play("Error")
													clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
												elseif arg and arg == "orange" then
													clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
												end
											elseif arg == "alien" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(37, 134, 22)
											elseif not arg then
												if arg and arg == "orange" then
													clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
												end
											elseif arg == "blue" then
												tbl18.Sound.Play("Error")
												clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
											elseif arg and arg == "orange" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
											end
										elseif arg == "green" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(0, 217, 0)
										elseif not arg then
											if not arg then
												if not arg then
													if arg and arg == "orange" then
														clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
													end
												elseif arg == "blue" then
													tbl18.Sound.Play("Error")
													clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
												elseif arg and arg == "orange" then
													clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
												end
											elseif arg == "alien" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(37, 134, 22)
											elseif not arg then
												if arg and arg == "orange" then
													clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
												end
											elseif arg == "blue" then
												tbl18.Sound.Play("Error")
												clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
											elseif arg and arg == "orange" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
											end
										elseif arg == "diamond" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(0, 199, 217)
										elseif not arg then
											if not arg then
												if arg and arg == "orange" then
													clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
												end
											elseif arg == "blue" then
												tbl18.Sound.Play("Error")
												clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
											elseif arg and arg == "orange" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
											end
										elseif arg == "alien" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(37, 134, 22)
										elseif not arg then
											if arg and arg == "orange" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
											end
										elseif arg == "blue" then
											tbl18.Sound.Play("Error")
											clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
										elseif arg and arg == "orange" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
										end
									elseif arg == "yellow" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(255, 217, 0)
									elseif not arg then
										if not arg then
											if not arg then
												if not arg then
													if arg and arg == "orange" then
														clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
													end
												elseif arg == "blue" then
													tbl18.Sound.Play("Error")
													clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
												elseif arg and arg == "orange" then
													clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
												end
											elseif arg == "alien" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(37, 134, 22)
											elseif not arg then
												if arg and arg == "orange" then
													clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
												end
											elseif arg == "blue" then
												tbl18.Sound.Play("Error")
												clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
											elseif arg and arg == "orange" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
											end
										elseif arg == "diamond" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(0, 199, 217)
										elseif not arg then
											if not arg then
												if arg and arg == "orange" then
													clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
												end
											elseif arg == "blue" then
												tbl18.Sound.Play("Error")
												clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
											elseif arg and arg == "orange" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
											end
										elseif arg == "alien" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(37, 134, 22)
										elseif not arg then
											if arg and arg == "orange" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
											end
										elseif arg == "blue" then
											tbl18.Sound.Play("Error")
											clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
										elseif arg and arg == "orange" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
										end
									elseif arg == "green" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(0, 217, 0)
									elseif not arg then
										if not arg then
											if not arg then
												if arg and arg == "orange" then
													clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
												end
											elseif arg == "blue" then
												tbl18.Sound.Play("Error")
												clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
											elseif arg and arg == "orange" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
											end
										elseif arg == "alien" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(37, 134, 22)
										elseif not arg then
											if arg and arg == "orange" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
											end
										elseif arg == "blue" then
											tbl18.Sound.Play("Error")
											clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
										elseif arg and arg == "orange" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
										end
									elseif arg == "diamond" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(0, 199, 217)
									elseif not arg then
										if not arg then
											if arg and arg == "orange" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
											end
										elseif arg == "blue" then
											tbl18.Sound.Play("Error")
											clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
										elseif arg and arg == "orange" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
										end
									elseif arg == "alien" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(37, 134, 22)
									elseif not arg then
										if arg and arg == "orange" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
										end
									elseif arg == "blue" then
										tbl18.Sound.Play("Error")
										clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
									elseif arg and arg == "orange" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
									end
								elseif arg == "night" then
									clone.TextLabel.TextColor3 = Color3.fromRGB(72, 48, 120)
								elseif not arg then
									if not arg then
										if not arg then
											if not arg then
												if not arg then
													if arg and arg == "orange" then
														clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
													end
												elseif arg == "blue" then
													tbl18.Sound.Play("Error")
													clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
												elseif arg and arg == "orange" then
													clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
												end
											elseif arg == "alien" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(37, 134, 22)
											elseif not arg then
												if arg and arg == "orange" then
													clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
												end
											elseif arg == "blue" then
												tbl18.Sound.Play("Error")
												clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
											elseif arg and arg == "orange" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
											end
										elseif arg == "diamond" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(0, 199, 217)
										elseif not arg then
											if not arg then
												if arg and arg == "orange" then
													clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
												end
											elseif arg == "blue" then
												tbl18.Sound.Play("Error")
												clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
											elseif arg and arg == "orange" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
											end
										elseif arg == "alien" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(37, 134, 22)
										elseif not arg then
											if arg and arg == "orange" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
											end
										elseif arg == "blue" then
											tbl18.Sound.Play("Error")
											clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
										elseif arg and arg == "orange" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
										end
									elseif arg == "green" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(0, 217, 0)
									elseif not arg then
										if not arg then
											if not arg then
												if arg and arg == "orange" then
													clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
												end
											elseif arg == "blue" then
												tbl18.Sound.Play("Error")
												clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
											elseif arg and arg == "orange" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
											end
										elseif arg == "alien" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(37, 134, 22)
										elseif not arg then
											if arg and arg == "orange" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
											end
										elseif arg == "blue" then
											tbl18.Sound.Play("Error")
											clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
										elseif arg and arg == "orange" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
										end
									elseif arg == "diamond" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(0, 199, 217)
									elseif not arg then
										if not arg then
											if arg and arg == "orange" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
											end
										elseif arg == "blue" then
											tbl18.Sound.Play("Error")
											clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
										elseif arg and arg == "orange" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
										end
									elseif arg == "alien" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(37, 134, 22)
									elseif not arg then
										if arg and arg == "orange" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
										end
									elseif arg == "blue" then
										tbl18.Sound.Play("Error")
										clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
									elseif arg and arg == "orange" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
									end
								elseif arg == "yellow" then
									clone.TextLabel.TextColor3 = Color3.fromRGB(255, 217, 0)
								elseif not arg then
									if not arg then
										if not arg then
											if not arg then
												if arg and arg == "orange" then
													clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
												end
											elseif arg == "blue" then
												tbl18.Sound.Play("Error")
												clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
											elseif arg and arg == "orange" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
											end
										elseif arg == "alien" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(37, 134, 22)
										elseif not arg then
											if arg and arg == "orange" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
											end
										elseif arg == "blue" then
											tbl18.Sound.Play("Error")
											clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
										elseif arg and arg == "orange" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
										end
									elseif arg == "diamond" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(0, 199, 217)
									elseif not arg then
										if not arg then
											if arg and arg == "orange" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
											end
										elseif arg == "blue" then
											tbl18.Sound.Play("Error")
											clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
										elseif arg and arg == "orange" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
										end
									elseif arg == "alien" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(37, 134, 22)
									elseif not arg then
										if arg and arg == "orange" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
										end
									elseif arg == "blue" then
										tbl18.Sound.Play("Error")
										clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
									elseif arg and arg == "orange" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
									end
								elseif arg == "green" then
									clone.TextLabel.TextColor3 = Color3.fromRGB(0, 217, 0)
								elseif not arg then
									if not arg then
										if not arg then
											if arg and arg == "orange" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
											end
										elseif arg == "blue" then
											tbl18.Sound.Play("Error")
											clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
										elseif arg and arg == "orange" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
										end
									elseif arg == "alien" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(37, 134, 22)
									elseif not arg then
										if arg and arg == "orange" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
										end
									elseif arg == "blue" then
										tbl18.Sound.Play("Error")
										clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
									elseif arg and arg == "orange" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
									end
								elseif arg == "diamond" then
									clone.TextLabel.TextColor3 = Color3.fromRGB(0, 199, 217)
								elseif not arg then
									if not arg then
										if arg and arg == "orange" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
										end
									elseif arg == "blue" then
										tbl18.Sound.Play("Error")
										clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
									elseif arg and arg == "orange" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
									end
								elseif arg == "alien" then
									clone.TextLabel.TextColor3 = Color3.fromRGB(37, 134, 22)
								elseif not arg then
									if arg and arg == "orange" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
									end
								elseif arg == "blue" then
									tbl18.Sound.Play("Error")
									clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
								elseif arg and arg == "orange" then
									clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
								end
							elseif arg == "warning" then
								tbl18.Sound.Play("Error")
								clone.TextLabel.TextColor3 = Color3.fromRGB(255, 12, 0)
							elseif not arg then
								if not arg then
									if not arg then
										if not arg then
											if not arg then
												if not arg then
													if arg and arg == "orange" then
														clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
													end
												elseif arg == "blue" then
													tbl18.Sound.Play("Error")
													clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
												elseif arg and arg == "orange" then
													clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
												end
											elseif arg == "alien" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(37, 134, 22)
											elseif not arg then
												if arg and arg == "orange" then
													clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
												end
											elseif arg == "blue" then
												tbl18.Sound.Play("Error")
												clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
											elseif arg and arg == "orange" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
											end
										elseif arg == "diamond" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(0, 199, 217)
										elseif not arg then
											if not arg then
												if arg and arg == "orange" then
													clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
												end
											elseif arg == "blue" then
												tbl18.Sound.Play("Error")
												clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
											elseif arg and arg == "orange" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
											end
										elseif arg == "alien" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(37, 134, 22)
										elseif not arg then
											if arg and arg == "orange" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
											end
										elseif arg == "blue" then
											tbl18.Sound.Play("Error")
											clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
										elseif arg and arg == "orange" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
										end
									elseif arg == "green" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(0, 217, 0)
									elseif not arg then
										if not arg then
											if not arg then
												if arg and arg == "orange" then
													clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
												end
											elseif arg == "blue" then
												tbl18.Sound.Play("Error")
												clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
											elseif arg and arg == "orange" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
											end
										elseif arg == "alien" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(37, 134, 22)
										elseif not arg then
											if arg and arg == "orange" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
											end
										elseif arg == "blue" then
											tbl18.Sound.Play("Error")
											clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
										elseif arg and arg == "orange" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
										end
									elseif arg == "diamond" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(0, 199, 217)
									elseif not arg then
										if not arg then
											if arg and arg == "orange" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
											end
										elseif arg == "blue" then
											tbl18.Sound.Play("Error")
											clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
										elseif arg and arg == "orange" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
										end
									elseif arg == "alien" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(37, 134, 22)
									elseif not arg then
										if arg and arg == "orange" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
										end
									elseif arg == "blue" then
										tbl18.Sound.Play("Error")
										clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
									elseif arg and arg == "orange" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
									end
								elseif arg == "yellow" then
									clone.TextLabel.TextColor3 = Color3.fromRGB(255, 217, 0)
								elseif not arg then
									if not arg then
										if not arg then
											if not arg then
												if arg and arg == "orange" then
													clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
												end
											elseif arg == "blue" then
												tbl18.Sound.Play("Error")
												clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
											elseif arg and arg == "orange" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
											end
										elseif arg == "alien" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(37, 134, 22)
										elseif not arg then
											if arg and arg == "orange" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
											end
										elseif arg == "blue" then
											tbl18.Sound.Play("Error")
											clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
										elseif arg and arg == "orange" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
										end
									elseif arg == "diamond" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(0, 199, 217)
									elseif not arg then
										if not arg then
											if arg and arg == "orange" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
											end
										elseif arg == "blue" then
											tbl18.Sound.Play("Error")
											clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
										elseif arg and arg == "orange" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
										end
									elseif arg == "alien" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(37, 134, 22)
									elseif not arg then
										if arg and arg == "orange" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
										end
									elseif arg == "blue" then
										tbl18.Sound.Play("Error")
										clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
									elseif arg and arg == "orange" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
									end
								elseif arg == "green" then
									clone.TextLabel.TextColor3 = Color3.fromRGB(0, 217, 0)
								elseif not arg then
									if not arg then
										if not arg then
											if arg and arg == "orange" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
											end
										elseif arg == "blue" then
											tbl18.Sound.Play("Error")
											clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
										elseif arg and arg == "orange" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
										end
									elseif arg == "alien" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(37, 134, 22)
									elseif not arg then
										if arg and arg == "orange" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
										end
									elseif arg == "blue" then
										tbl18.Sound.Play("Error")
										clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
									elseif arg and arg == "orange" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
									end
								elseif arg == "diamond" then
									clone.TextLabel.TextColor3 = Color3.fromRGB(0, 199, 217)
								elseif not arg then
									if not arg then
										if arg and arg == "orange" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
										end
									elseif arg == "blue" then
										tbl18.Sound.Play("Error")
										clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
									elseif arg and arg == "orange" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
									end
								elseif arg == "alien" then
									clone.TextLabel.TextColor3 = Color3.fromRGB(37, 134, 22)
								elseif not arg then
									if arg and arg == "orange" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
									end
								elseif arg == "blue" then
									tbl18.Sound.Play("Error")
									clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
								elseif arg and arg == "orange" then
									clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
								end
							elseif arg == "night" then
								clone.TextLabel.TextColor3 = Color3.fromRGB(72, 48, 120)
							elseif not arg then
								if not arg then
									if not arg then
										if not arg then
											if not arg then
												if arg and arg == "orange" then
													clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
												end
											elseif arg == "blue" then
												tbl18.Sound.Play("Error")
												clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
											elseif arg and arg == "orange" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
											end
										elseif arg == "alien" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(37, 134, 22)
										elseif not arg then
											if arg and arg == "orange" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
											end
										elseif arg == "blue" then
											tbl18.Sound.Play("Error")
											clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
										elseif arg and arg == "orange" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
										end
									elseif arg == "diamond" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(0, 199, 217)
									elseif not arg then
										if not arg then
											if arg and arg == "orange" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
											end
										elseif arg == "blue" then
											tbl18.Sound.Play("Error")
											clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
										elseif arg and arg == "orange" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
										end
									elseif arg == "alien" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(37, 134, 22)
									elseif not arg then
										if arg and arg == "orange" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
										end
									elseif arg == "blue" then
										tbl18.Sound.Play("Error")
										clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
									elseif arg and arg == "orange" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
									end
								elseif arg == "green" then
									clone.TextLabel.TextColor3 = Color3.fromRGB(0, 217, 0)
								elseif not arg then
									if not arg then
										if not arg then
											if arg and arg == "orange" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
											end
										elseif arg == "blue" then
											tbl18.Sound.Play("Error")
											clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
										elseif arg and arg == "orange" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
										end
									elseif arg == "alien" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(37, 134, 22)
									elseif not arg then
										if arg and arg == "orange" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
										end
									elseif arg == "blue" then
										tbl18.Sound.Play("Error")
										clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
									elseif arg and arg == "orange" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
									end
								elseif arg == "diamond" then
									clone.TextLabel.TextColor3 = Color3.fromRGB(0, 199, 217)
								elseif not arg then
									if not arg then
										if arg and arg == "orange" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
										end
									elseif arg == "blue" then
										tbl18.Sound.Play("Error")
										clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
									elseif arg and arg == "orange" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
									end
								elseif arg == "alien" then
									clone.TextLabel.TextColor3 = Color3.fromRGB(37, 134, 22)
								elseif not arg then
									if arg and arg == "orange" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
									end
								elseif arg == "blue" then
									tbl18.Sound.Play("Error")
									clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
								elseif arg and arg == "orange" then
									clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
								end
							elseif arg == "yellow" then
								clone.TextLabel.TextColor3 = Color3.fromRGB(255, 217, 0)
							elseif not arg then
								if not arg then
									if not arg then
										if not arg then
											if arg and arg == "orange" then
												clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
											end
										elseif arg == "blue" then
											tbl18.Sound.Play("Error")
											clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
										elseif arg and arg == "orange" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
										end
									elseif arg == "alien" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(37, 134, 22)
									elseif not arg then
										if arg and arg == "orange" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
										end
									elseif arg == "blue" then
										tbl18.Sound.Play("Error")
										clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
									elseif arg and arg == "orange" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
									end
								elseif arg == "diamond" then
									clone.TextLabel.TextColor3 = Color3.fromRGB(0, 199, 217)
								elseif not arg then
									if not arg then
										if arg and arg == "orange" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
										end
									elseif arg == "blue" then
										tbl18.Sound.Play("Error")
										clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
									elseif arg and arg == "orange" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
									end
								elseif arg == "alien" then
									clone.TextLabel.TextColor3 = Color3.fromRGB(37, 134, 22)
								elseif not arg then
									if arg and arg == "orange" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
									end
								elseif arg == "blue" then
									tbl18.Sound.Play("Error")
									clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
								elseif arg and arg == "orange" then
									clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
								end
							elseif arg == "green" then
								clone.TextLabel.TextColor3 = Color3.fromRGB(0, 217, 0)
							elseif not arg then
								if not arg then
									if not arg then
										if arg and arg == "orange" then
											clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
										end
									elseif arg == "blue" then
										tbl18.Sound.Play("Error")
										clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
									elseif arg and arg == "orange" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
									end
								elseif arg == "alien" then
									clone.TextLabel.TextColor3 = Color3.fromRGB(37, 134, 22)
								elseif not arg then
									if arg and arg == "orange" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
									end
								elseif arg == "blue" then
									tbl18.Sound.Play("Error")
									clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
								elseif arg and arg == "orange" then
									clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
								end
							elseif arg == "diamond" then
								clone.TextLabel.TextColor3 = Color3.fromRGB(0, 199, 217)
							elseif not arg then
								if not arg then
									if arg and arg == "orange" then
										clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
									end
								elseif arg == "blue" then
									tbl18.Sound.Play("Error")
									clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
								elseif arg and arg == "orange" then
									clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
								end
							elseif arg == "alien" then
								clone.TextLabel.TextColor3 = Color3.fromRGB(37, 134, 22)
							elseif not arg then
								if arg and arg == "orange" then
									clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
								end
							elseif arg == "blue" then
								tbl18.Sound.Play("Error")
								clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
							elseif arg and arg == "orange" then
								clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
							end

							clone.TextLabel.Text = text
							clone.Visible = true
							clone.Parent = background
							wait(arg2 or 6.5)

							if clone then
								clone:Destroy()
							end
						end
					end)
				end },
				AttemptPlantSeeds = function(arg)
					tbl18.Events.RequestPlantSeeds:InvokeServer(arg)
				end,
				CameraCutscenesClient = { OpenSeedBox = function(key)
					local tbl22 = {
						Berries = { image = "rbxassetid://127897066286794", seedColour = Color3.fromRGB(255, 102, 204) },
						Chillis = { image = "rbxassetid://98791318764973", seedColour = Color3.fromRGB(255, 0, 0) },
						Fireflies = {
							image = "rbxassetid://132715578501814",
							seedColour = Color3.fromRGB(255, 245, 112),
							seedMaterial = Enum.Material.Neon,
						},
						Flowers = { image = "rbxassetid://98690991388845", seedColour = Color3.fromRGB(255, 102, 204) },
					}

					task.spawn(function()
						local clone = replicatedStorage.Assets.Seeds.SeedBox:Clone()
						local currentCamera2, v7, connection, v8, animator

						if not tbl22[key] then
							currentCamera2 = workspace.CurrentCamera
							tbl21.GetAnimationLength(clone.Animation)
							clone.Parent = workspace
							n += 1
							v7 = n
							connection = nil
							v8 = nil
							animator = clone.AnimationController.Animator
						else
							clone.Back.Decal.Texture = tbl22[key].image
							clone.Body.Decal.Texture = tbl22[key].image
							local n4 = 1

							while true do
								local seedColour = tbl22[key].seedColour
								clone:FindFirstChild("Seed" .. n4).Color = seedColour

								if tbl22[key].seedMaterial then
									local seedMaterial = tbl22[key].seedMaterial
									clone:FindFirstChild("Seed" .. n4).Material = seedMaterial
								end

								if T_1 <= 0 then
									if Q_1 >= H_1 then
										n4 = Q_1
										continue
									end
								elseif Q_1 <= H_1 then
									n4 = Q_1
									continue
								end

								break
							end

							currentCamera2 = workspace.CurrentCamera
							tbl21.GetAnimationLength(clone.Animation)
							clone.Parent = workspace
							n += 1
							v7 = n
							connection = nil
							v8 = nil
							animator = clone.AnimationController.Animator
						end

						local v9 = animator:LoadAnimation(clone.Animation)

						task.spawn(function()
							wait(1.4)
							tbl18.Sound.Play("SeedBox", { Duplicate = true })
						end)

						task.spawn(function()
							connection = runService.Heartbeat:Connect(function()
								if n ~= v7 then
									if not clone then
										connection:Disconnect()
									else
										clone:Destroy()
									end

									return
								end

								clone:PivotTo(workspace.CurrentCamera.CFrame * CFrame.new(0.00186538696, 0.00748920441, -0.145399094, -1, 0, 0, 0, 1, 0, 0, 0, -1))
							end)

							v8 = workspace.CurrentCamera.Changed:connect(function()
								if clone then
									clone:PivotTo(workspace.CurrentCamera.CFrame * CFrame.new(0.00186538696, 0.00748920441, -0.145399094, -1, 0, 0, 0, 1, 0, 0, 0, -1))
								end
							end)
						end)

						v9:Play()

						task.spawn(function()
							wait(2.65)

							if not clone then
								wait(3)

								if n ~= v7 then
									if n == v7 then
										n += 1
									end
								else
									currentCamera2.CameraType = v_u_11

									if n == v7 then
										n += 1
									end
								end
							else
								if clone:FindFirstChild("Top") then
									clone.Top.Transparency = 1
								end

								wait(3)

								if n ~= v7 then
									if n == v7 then
										n += 1
									end
								else
									currentCamera2.CameraType = v_u_11

									if n == v7 then
										n += 1
									end
								end
							end

							if clone then
								clone:Destroy()
							end

							v8:Disconnect()
						end)
					end)
				end },
			},
		}
	end

	voidwareInternal.HooksData = {}

	voidwareInternal.HooksData.CoreIndexHook = function()
		return voidwareInternal.hookmetamethod.APPROVED_CONSTANT
	end

	voidwareInternal.HooksData.CoreNewIndexHook = function()
		return voidwareInternal.hookmetamethod.APPROVED_CONSTANT
	end

	voidwareInternal.HooksData.CoreNamecallHook = function(...)
		if not (getnamecallmethod and getnamecallmethod()) then
		end

		local tbl20 = {}

		if not (select("#", ...) - 0 - 1 < 0) then
			do
				local values = table.pack(...)
				table.move(values, 1, values.n, 1, tbl20)
			end
		end

		return voidwareInternal.hookmetamethod.APPROVED_CONSTANT
	end

	voidwareInternal.Functions.InitHooks = function()
	end

	voidwareInternal.Functions.GetAmountOfItemsInBag = function()
		return localPlayer:FindFirstChild("ItemBag") and #localPlayer.ItemBag:GetChildren() or 0
	end

	voidwareInternal.Functions.GetCurrentSackCapacity = function()
		local v7 = voidwareInternal.Functions.GetSack()
		if v7 then
			return v7:GetAttribute("Capacity")
		end
		return 0
	end

	voidwareInternal.Functions.OpenChest = function(arg, arg2)
		local tbl20 = { arg }

		if arg2 then
			voidwareInternal.Functions.Alert("Opened " .. tostring(arg), 1)
		end

		game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestOpenItemChest"):FireServer(unpack(tbl20))
	end

	voidwareInternal.Functions.IsChestOpened = function(arg)
		arg:GetAttributes()

		for k in pairs({}) do -- LOST ITERATOR: source not recoverable, loop disabled
			if not string.find(tostring(k), "Opened") then
				continue
			end
			return true
		end

		return false
	end

	voidwareInternal.Functions.IsSackFull = function()
		return voidwareInternal.Functions.GetAmountOfItemsInBag() >= voidwareInternal.Functions.GetCurrentSackCapacity()
	end

	voidwareInternal.Functions.SearchClosestItem = function(arg, callback, arg2, arg3)
		local n4 = arg3 or 5

		if arg and arg.Position then
			local position = arg.Position

			local tbl20 = {
				Vector3.new(1, 0, 0),
				Vector3.new(-1, 0, 0),
				Vector3.new(0, 0, 1),
				Vector3.new(0, 0, -1),
				Vector3.new(1, 0, 1).Unit,
				Vector3.new(-1, 0, 1).Unit,
				Vector3.new(1, 0, -1).Unit,
				Vector3.new(-1, 0, -1).Unit,
				Vector3.new(0, 1, 0),
				Vector3.new(0, -1, 0),
			}

			local raycastParams = RaycastParams.new()
			raycastParams.FilterType = Enum.RaycastFilterType.Blacklist
			raycastParams.FilterDescendantsInstances = { arg.Parent }
			local n5 = 0

			while n5 <= arg2 do
				for _, value in ipairs(tbl20) do
					local hit = workspace:Raycast(position, value * n4, raycastParams)
					if not hit then
						continue
					end

					if not hit.Instance then
						continue
					end
					local v7 = callback(hit.Instance)
					if not v7 then
						continue
					end
					return v7
				end

				n5 += n4
				position += Vector3.new(0, 0, 0)
			end

			return nil
		end

		return nil
	end

	voidwareInternal.Functions.VerifyAsInteraction = function(arg, arg2)
		if type(arg2) == "table" then
			for _, value in pairs({}) do -- LOST ITERATOR: source not recoverable, loop disabled
				if tostring(arg:GetAttribute("Interaction")) ~= value then
					continue
				end
				return true
			end

			return
		end

		return tostring(arg:GetAttribute("Interaction")) == arg2
	end

	voidwareInternal.Functions.GetDropsFromChest = function(arg)
		local list = {}
		local v7 = voidwareInternal.Functions.GetCurrentSackCapacity()

		if arg ~= nil then
			local itemDrop = arg:IsA("Model") and arg:FindFirstChild("ItemDrop")

			if itemDrop then
				while true do
					local v8 = voidwareInternal.Functions.SearchClosestItem(itemDrop, function(arg2)
						local parent = nil

						if not voidwareInternal.Functions.VerifyAsInteraction(arg2, { "Item", "Tool" }) then
							if not voidwareInternal.Functions.VerifyAsInteraction(arg2.Parent, { "Item", "Tool" }) then
								if not voidwareInternal.Functions.VerifyAsInteraction(arg2.Parent.Parent, { "Item", "Tool" }) then
									if parent ~= nil and tostring(parent:GetAttribute("Interaction")) == "Tool" then
										voidwareInternal.Functions.PickupStoreItem(parent)
										parent = nil
									end
								else
									parent = arg2.Parent.Parent

									if parent ~= nil and tostring(parent:GetAttribute("Interaction")) == "Tool" then
										voidwareInternal.Functions.PickupStoreItem(parent)
										parent = nil
									end
								end
							else
								parent = arg2.Parent

								if parent ~= nil and tostring(parent:GetAttribute("Interaction")) == "Tool" then
									voidwareInternal.Functions.PickupStoreItem(parent)
									parent = nil
								end
							end
						else
							parent = arg2

							if parent ~= nil and tostring(parent:GetAttribute("Interaction")) == "Tool" then
								voidwareInternal.Functions.PickupStoreItem(parent)
								parent = nil
							end
						end

						return parent
					end, 35, 5)

					if not v8 then
						if T_1 <= 0 then
							if Q_1 >= H_1 then
								continue
							end
						elseif Q_1 <= H_1 then
							continue
						end

						break
					else
						if not table.find(list, v8) and #list < v7 then
							table.insert(list, v8)
							task.wait()

							if T_1 <= 0 then
								if Q_1 >= H_1 then
									continue
								end
							elseif Q_1 <= H_1 then
								continue
							end
						end

						break
					end
				end

				return list
			end
		end

		return list
	end

	voidwareInternal.Functions.DropSackItem = function(arg)
		local v7 = voidwareInternal.Functions.GetSack()

		if v7 then
			local n4 = localPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(1, 0, -3)
			arg:SetAttribute("LastOwner", localPlayer.UserId)
			arg:SetAttribute("LastDropTime", time())
			arg:PivotTo(n4)
			arg.Parent = workspace.Items
			local tbl20 = {}
			local flag2 = voidwareInternal.Functions.GetAmountOfItemsInBag() <= 1
			tbl20[1] = v7
			tbl20[2] = arg
			tbl20[3] = flag2
			game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestBagDropItem"):FireServer(unpack(tbl20))
			return
		end
	end

	voidwareInternal.Functions.DropAllSackItems = function()
		local children, v7, v8 = localPlayer:WaitForChild("ItemBag"):GetChildren()

		for _, value in v7, v8 do
			voidwareInternal.Functions.DropSackItem(value)
		end
	end

	voidwareInternal.Functions.LootChest = function(arg, arg2)
		if arg ~= nil and arg:IsA("Model") and arg.PrimaryPart ~= nil then
			local Sack, v7 = voidwareInternal.Functions.GetEquippedTool("Sack")

			if v7 == "Sack" then
				voidwareInternal.Functions.ToggleNoclip(false)
				localPlayer.Character:PivotTo(arg:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))

				if not voidwareInternal.Functions.IsChestOpened(arg) then
					voidwareInternal.Functions.OpenChest(arg)
				end

				if #voidwareInternal.Functions.GetDropsFromChest(arg) > 0 then
					for _, value in pairs({}) do -- LOST ITERATOR: source not recoverable, loop disabled
						if not voidwareInternal.Functions.IsSackFull() then
							voidwareInternal.Functions.SackItem(value, Sack)
							continue
						end
						voidwareInternal.Functions.ToggleNoclip(false)
						localPlayer.Character:PivotTo(arg2)
						voidwareInternal.Functions.DropAllSackItems()
						return
					end
				end

				voidwareInternal.Functions.ToggleNoclip(false)
				localPlayer.Character:PivotTo(arg2)
				voidwareInternal.Functions.DropAllSackItems()
				return
			end

			voidwareInternal.Functions.Alert("Please equip your sack before looting this chest")
			return
		end
	end

	shared.LootChestFunction = voidwareInternal.Functions.LootChest

	voidwareInternal.Functions.OnLoad = function()
		task.spawn(function()
			pcall(function()
				getItemBagAmount = function()
					return voidwareInternal.Functions.GetAmountOfItemsInBag()
				end

				updateBagLabel = function()
					if localPlayer.Character then
						local toolHandle = localPlayer.Character:FindFirstChild("ToolHandle")

						if toolHandle then
							task.spawn(function()
								local sack = toolHandle:FindFirstChild("Sack")

								if sack then
									sack:WaitForChild("BagAmount", 10):WaitForChild("TextLabel", 10).Text = tostring(getItemBagAmount()) .. "/" .. tostring(toolHandle:GetAttribute("Capacity"))
								end
							end)
						end
					end
				end

				lib:GiveSignal(localPlayer:WaitForChild("ItemBag").ChildAdded:Connect(updateBagLabel))
				lib:GiveSignal(localPlayer:WaitForChild("ItemBag").ChildRemoved:Connect(updateBagLabel))
			end)
		end)
	end

	voidwareInternal.Functions.GetRootPart = function()
		if localPlayer.Character then
			return (localPlayer.Character:WaitForChild("HumanoidRootPart", 10))
		end
	end

	voidwareInternal.Functions.GetHumanoid = function()
		if localPlayer.Character then
			return (localPlayer.Character:WaitForChild("Humanoid", 10))
		end
	end

	voidwareInternal.Functions.JoinDiscordServer = function()
		local function fn5(arg)
			for i = #arg, 1, -1 do
				if arg:sub(i, i) == "/" then
					return arg:sub(i + 1, #arg)
				end
			end

			return arg
		end

		getInviteCode = fn5

		getInviteData = function(arg)
			local function jSONDecode()
				return httpService:JSONDecode(request({ Url = "https://ptb.discord.com/api/invites/" .. getInviteCode(arg), Method = "GET" }).Body)
			end

			local ok2, failedToGetInviteData = pcall(jSONDecode)
			if ok2 then
				return ok2, failedToGetInviteData
			end
			warn("Failed to get invite data:\n" .. failedToGetInviteData)
		end

		local voidware, v7 = getInviteData("https://discord.com/invite/voidware")

		if voidware then
			if not v7 then
				pcall(function()
					setclipboard("discord.gg/voidware")
				end)

				game:GetService("StarterGui"):SetCore("SendNotification", {
					Title = "Voidware Discord - discord.gg/voidware",
					Text = "Copied to clipboard (discord.gg/voidware)",
					Duration = 10,
				})

				return
			else
				request({
					Url = "http://127.0.0.1:6463/rpc?v=1",
					Method = "POST",
					Headers = { ["Content-Type"] = "application/json", Origin = "https://discord.com" },
					Body = httpService:JSONEncode({ cmd = "INVITE_BROWSER", args = { code = v7.code }, nonce = httpService:GenerateGUID(false) }),
				})
			end
		end

		pcall(function()
			setclipboard("discord.gg/voidware")
		end)

		game:GetService("StarterGui"):SetCore("SendNotification", {
			Title = "Voidware Discord - discord.gg/voidware",
			Text = "Copied to clipboard (discord.gg/voidware)",
			Duration = 10,
		})
	end

	voidwareInternal.Functions.DistanceFromCharacter = function(arg)
		if typeof(arg) == "Instance" then
			arg = arg:GetPivot().Position

			if alive then
				local v7 = rootPart
				return (v7.Position - arg).Magnitude
			end
		elseif alive then
			return (rootPart.Position - arg).Magnitude
		end

		return (currentCamera.CFrame.Position - arg).Magnitude
	end

	voidwareInternal.Functions.FixCamera = function()
		local camera, character

		if not workspace.CurrentCamera then
			camera = Instance.new("Camera")
			camera.Parent = workspace
			workspace.CurrentCamera = camera
			camera.CameraType = Enum.CameraType.Custom
			character = localPlayer.Character
		else
			pcall(function()
				workspace.CurrentCamera:Destroy()
			end)

			camera = Instance.new("Camera")
			camera.Parent = workspace
			workspace.CurrentCamera = camera
			camera.CameraType = Enum.CameraType.Custom
			character = localPlayer.Character
		end

		camera.CameraSubject = character.Humanoid
	end

	voidwareInternal.Functions.SetupOtherPlayerConnection = function(player)
		if player.Character and toggles.PlayerESP.Value then
			voidwareInternal.Functions.PlayerESP(player)
		end

		lib:GiveSignal(player.CharacterAdded:Connect(function()
			task.delay(0.1, function()
				if toggles.PlayerESP.Value then
					voidwareInternal.Functions.PlayerESP(player)
				end
			end)
		end))
	end

	voidwareInternal.Functions.FailSafeTP = function(arg)
		if localPlayer.Character then
			local value = toggles.AntiFlingToggle.Value
			voidwareInternal.Functions.DisableAntiFling()
			localPlayer.Character:PivotTo(CFrame.new(arg))

			if value then
				task.delay(0.5, voidwareInternal.Functions.EnableAntiFling)
			end

			return
		end
	end

	RevealMap2 = function()
		local list = {}

		for i = 0, 69 do
			for i2 = 0, 69 do
				table.insert(list, { CellId = i .. "_" .. i2 })
			end
		end

		local updateMapCells = replicatedStorage:FindFirstChild("RemoteEvents") and replicatedStorage.RemoteEvents:FindFirstChild("UpdateMapCells")

		if not updateMapCells then
			warn("UpdateMapCells RemoteEvent not found at ReplicatedStorage.RemoteEvents.UpdateMapCells")
		elseif not updateMapCells:IsA("RemoteEvent") then
			warn("UpdateMapCells RemoteEvent not found at ReplicatedStorage.RemoteEvents.UpdateMapCells")
		else
			updateMapCells:FireServer(list)
		end

		local landmarks = Workspace:FindFirstChild("Map") and Workspace.Map:FindFirstChild("Landmarks")

		if not landmarks then
			warn("Map.Landmarks not found")
		else
			local radar = replicatedStorage:FindFirstChild("Shops") and replicatedStorage.Shops:FindFirstChild("Radar")

			if not radar then
				warn("Shops.Radar not found")
			else
				for k in pairs(landmarks:GetAttributes()) do
					local str2 = k

					if type(str2) == "string" then
						if str2:sub(1, 7) == "Static_" then
							str2 = str2:sub(8)
						elseif str2:sub(1, 8) == "Dynamic_" then
							str2 = str2:sub(9)
						end

						local v7 = string.gsub(str2, " ", "_")

						if v7 and v7 ~= "" then
							radar:SetAttribute(v7, true)
						end
					end
				end
			end
		end
	end

	voidwareInternal.Functions.RevealMap = luraph_undecrypted_function

	local function fn5(...)
		if shared.EquippedToolDebug then
			local v7 = warn

			if not (select("#", ...) - 0 - 1 < 0) then
				v7(...)
			else
				v7()
			end
		end
	end

	local flag2 = true

	voidwareInternal.Functions.FetchItemType = function(arg)
		return (arg:GetAttribute("WeaponDamage") ~= nil or arg:GetAttribute("WeaponResourceDamage") ~= nil) and "MeleeWeapon" or arg:GetAttribute("Capacity") and "Sack" or "Unknown"
	end

	voidwareInternal.Functions.ForceFindTool = function(arg)
		if shared.VoidDev and shared.ForceFindDebug then
			print("forcefind", arg)
		end

		local v7 = nil
		local n4 = 0
		local children, v8, v9 = localPlayer:WaitForChild("Inventory"):GetChildren()
		local exitTo = nil

		for _, value in v8, v9 do
			if voidwareInternal.Functions.FetchItemType(value) == arg then
				if arg == "MeleeWeapon" then
					local attribute = value:GetAttribute("WeaponDamage")

					if attribute then
						local num = tonumber(attribute)

						if num and n4 < num then
							n4 = num
							v7 = value
						end
					end
				else
					exitTo = 1
					break
				end
			end
		end

		if exitTo == 1 then
			v7 = s7_1

			if v7 ~= nil then
				game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("EquipItemHandle"):FireServer("FireAllClients", v7)

				if shared.VoidDev and shared.ForceFindDebug then
					print("forcefind FOUND", v7, arg)
				end
			end
		elseif v7 ~= nil then
			game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("EquipItemHandle"):FireServer("FireAllClients", v7)

			if shared.VoidDev and shared.ForceFindDebug then
				print("forcefind FOUND", v7, arg)
			end
		end

		return v7, arg
	end

	voidwareInternal.Functions.GetEquippedTool = function(arg)
		local state = 1
		local v7, toolHandle, originalItem, flag3, value, v8

		while true do
			if state < 31 then
				if state < 16 then
					if state == 1 then
						v7 = arg

						if localPlayer.Character then
							state = 3
						else
							state = 2
						end
					elseif state == 2 then
						return
					elseif state == 3 then
						if not shared.VoidDev then
							state = 14
						else
							state = 4
						end
					elseif state == 4 then
						if not shared.ForceFindDebug then
							state = 14
						else
							state = 5
						end
					elseif state == 5 then
						print("forcefind", flag2)
						toolHandle = localPlayer.Character:FindFirstChild("ToolHandle")

						if toolHandle then
							state = 7
						else
							state = 6
						end
					elseif state == 6 then
						fn5("exit1")

						if flag2 then
							state = 9
						else
							state = 16
						end
					elseif state == 7 then
						if toolHandle.ClassName == "Model" then
							state = 10
						else
							state = 8
						end
					elseif state == 8 then
						fn5("exit 2")

						if flag2 then
							state = 9
						else
							state = 19
						end
					elseif state == 9 then
						originalItem = toolHandle

						if not originalItem then
							state = 12
						else
							state = 11
						end
					elseif state == 10 then
						state = 11
					elseif state == 11 then
						originalItem = toolHandle:FindFirstChild("OriginalItem")

						if originalItem then
							state = 13
						else
							state = 12
						end
					elseif state == 12 then
						fn5("exit 3")

						if flag2 then
							state = 30
						else
							state = 24
						end
					elseif state == 13 then
						if originalItem.Value then
							state = 30
						else
							state = 28
						end
					elseif state == 14 then
						toolHandle = localPlayer.Character:FindFirstChild("ToolHandle")

						if toolHandle then
							state = 17
						else
							state = 15
						end
					elseif state == 15 then
						fn5("exit1")

						if flag2 then
							state = 20
						else
							state = 16
						end
					end
				elseif state == 16 then
					return
				elseif state == 17 then
					if toolHandle.ClassName == "Model" then
						state = 21
					else
						state = 18
					end
				elseif state == 18 then
					fn5("exit 2")

					if flag2 then
						state = 20
					else
						state = 19
					end
				elseif state == 19 then
					return
				elseif state == 20 then
					originalItem = toolHandle

					if not originalItem then
						state = 23
					else
						state = 22
					end
				elseif state == 21 then
					state = 22
				elseif state == 22 then
					originalItem = toolHandle:FindFirstChild("OriginalItem")

					if originalItem then
						state = 27
					else
						state = 23
					end
				elseif state == 23 then
					fn5("exit 3")

					if flag2 then
						state = 25
					else
						state = 24
					end
				elseif state == 24 then
					return
				elseif state == 25 then
					if toolHandle ~= nil then
						state = 26
					else
						state = 32
					end
				elseif state == 26 then
					if originalItem ~= nil then
						state = 47
					else
						state = 32
					end
				elseif state == 27 then
					if originalItem.Value then
						state = 38
					else
						state = 28
					end
				elseif state == 28 then
					fn5("exit 4")

					if flag2 then
						state = 30
					else
						state = 29
					end
				elseif state == 29 then
					return
				elseif state == 30 then
					if toolHandle ~= nil then
						state = 31
					else
						state = 32
					end
				end
			elseif state < 46 then
				if state == 31 then
					if originalItem ~= nil then
						state = 33
					else
						state = 32
					end
				elseif state == 32 then
					if v7 then
						state = 44
					else
						state = 42
					end
				elseif state == 33 then
					flag3 = toolHandle:GetAttribute("WeaponDamage") ~= nil

					if flag3 then
						state = 35
					else
						state = 34
					end
				elseif state == 34 then
					flag3 = toolHandle:GetAttribute("WeaponResourceDamage") ~= nil
					state = 35
				elseif state == 35 then
					if not flag3 then
						state = 37
					else
						state = 36
					end
				elseif state == 36 then
					flag3 = "MeleeWeapon"
					state = 37
				elseif state == 37 then
					if flag3 then
						state = 55
					else
						state = 53
					end
				elseif state == 38 then
					if toolHandle ~= nil then
						state = 39
					else
						state = 40
					end
				elseif state == 39 then
					if originalItem ~= nil then
						state = 47
					else
						state = 40
					end
				elseif state == 40 then
					if v7 then
						state = 43
					else
						state = 41
					end
				elseif state == 41 then
					state = 42
				elseif state == 42 then
					return
				elseif state == 43 then
					state = 44
				elseif state == 44 then
					value, v8 = voidwareInternal.Functions.ForceFindTool(v7)

					if not shared.VoidDev then
						state = 61
					else
						state = 45
					end
				elseif state == 45 then
					if not shared.ForceFindDebug then
						state = 61
					else
						state = 46
					end
				end
			elseif state == 46 then
				print("forcefind result", value, v8)
				state = 61
			elseif state == 47 then
				flag3 = toolHandle:GetAttribute("WeaponDamage") ~= nil

				if flag3 then
					state = 49
				else
					state = 48
				end
			elseif state == 48 then
				flag3 = toolHandle:GetAttribute("WeaponResourceDamage") ~= nil
				state = 49
			elseif state == 49 then
				if not flag3 then
					state = 51
				else
					state = 50
				end
			elseif state == 50 then
				flag3 = "MeleeWeapon"
				state = 51
			elseif state == 51 then
				if flag3 then
					state = 57
				else
					state = 52
				end
			elseif state == 52 then
				state = 53
			elseif state == 53 then
				flag3 = toolHandle:GetAttribute("Capacity")

				if not flag3 then
					state = 55
				else
					state = 54
				end
			elseif state == 54 then
				flag3 = "Sack"
				state = 55
			elseif state == 55 then
				if flag3 then
					state = 57
				else
					state = 56
				end
			elseif state == 56 then
				flag3 = "Unknown"
				state = 57
			elseif state == 57 then
				if v7 ~= nil then
					state = 58
				else
					state = 59
				end
			elseif state == 58 then
				if flag3 ~= v7 then
					state = 60
				else
					state = 59
				end
			elseif state == 59 then
				value = originalItem.Value
				v8 = flag3
				state = 61
			elseif state == 60 then
				value, v8 = voidwareInternal.Functions.ForceFindTool(v7)
				state = 61
			elseif state == 61 then
				return value, v8
			end
		end
	end

	local n4 = 0
	local tbl20 = { tool = nil, toolType = nil }
	local str2 = "GetInventoryTool"

	n = function()
		local now = tick()
		local MeleeWeapon, v7

		if not (now - n4 >= 1) then
			if not tbl20.tool then
				n4 = now
				MeleeWeapon, v7 = voidwareInternal.Functions.GetEquippedTool("MeleeWeapon")
				tbl20.tool = MeleeWeapon
				tbl20.toolType = v7
			end
		else
			n4 = now
			MeleeWeapon, v7 = voidwareInternal.Functions.GetEquippedTool("MeleeWeapon")
			tbl20.tool = MeleeWeapon
			tbl20.toolType = v7
			return tbl20.tool, tbl20.toolType
		end

		return tbl20.tool, tbl20.toolType
	end

	voidwareInternal.Functions[str2] = n
	local str3 = "GetSack"

	n = function()
		for _, value in pairs(localPlayer:WaitForChild("Inventory"):GetChildren()) do
			if not string.find(value.Name, "Sack") then
				continue
			end
			return value
		end
	end

	voidwareInternal.Functions[str3] = n
	local str4 = "FindFromInventory"

	n = function(arg, arg2)
		local str5 = tostring(arg)
		for _, value in pairs(localPlayer:WaitForChild("Inventory"):GetChildren()) do
			if arg2 and value.Name == str5 then
				return value
			end

			if not string.find(value.Name, str5) then
				continue
			end
			return value
		end
	end

	voidwareInternal.Functions[str4] = n
	local str5 = "SackItem"

	n = function(arg, arg2)
		local tbl21 = { arg2, arg }
		game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestBagStoreItem"):InvokeServer(unpack(tbl21))
	end

	voidwareInternal.Functions[str5] = n
	local str6 = "GetFireStatus"

	n = function()
		local mainFire = workspace:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("MainFire")
		return tonumber(math.floor(mainFire:GetAttribute("FuelRemaining") / mainFire:GetAttribute("FuelTarget") * 100))
	end

	voidwareInternal.Functions[str6] = n

	local tbl21 = {
		en = "🇺🇸",
		["en-GB"] = "🇬🇧",
		["en-CA"] = "🇨🇦",
		fr = "🇫🇷",
		["fr-CA"] = "🇨🇦",
		es = "🇪🇸",
		["es-CA"] = "🇪🇸",
		ca = "🇪🇸",
		da = "🇩🇰",
		["es-MX"] = "🇲🇽",
		pt = "🇵🇹",
		["pt-BR"] = "🇧🇷",
		de = "🇩🇪",
		it = "🇮🇹",
		nl = "🇳🇱",
		ru = "🇷🇺",
		uk = "🇺🇦",
		pl = "🇵🇱",
		cs = "🇨🇿",
		sk = "🇸🇰",
		sl = "🇸🇮",
		hr = "🇭🇷",
		sr = "🇷🇸",
		bs = "🇧🇦",
		mk = "🇲🇰",
		bg = "🇧🇬",
		ro = "🇷🇴",
		hu = "🇭🇺",
		tr = "🇹🇷",
		el = "🇬🇷",
		he = "🇮🇱",
		ar = "🇸🇦",
		fa = "🇮🇷",
		ur = "🇵🇰",
		hi = "🇮🇳",
		bn = "🇧🇩",
		ta = "🇮🇳",
		te = "🇮🇳",
		ml = "🇮🇳",
		kn = "🇮🇳",
		pa = "🇮🇳",
		gu = "🇮🇳",
		ne = "🇳🇵",
		si = "🇱🇰",
		th = "🇹🇭",
		lo = "🇱🇦",
		km = "🇰🇭",
		vi = "🇻🇳",
		id = "🇮🇩",
		ms = "🇲🇾",
		fil = "🇵🇭",
		zh = "🇨🇳",
		["zh-CN"] = "🇨🇳",
		["zh-Hans"] = "🇨🇳",
		["zh-TW"] = "🇹🇼",
		["zh-HK"] = "🇭🇰",
		ja = "🇯🇵",
		ko = "🇰🇷",
		mn = "🇲🇳",
		am = "🇪🇹",
		sw = "🇰🇪",
		zu = "🇿🇦",
		xh = "🇿🇦",
		st = "🇿🇦",
		af = "🇿🇦",
		yo = "🇳🇬",
		ig = "🇳🇬",
		ha = "🇳🇬",
		so = "🇸🇴",
		no = "🇳🇴",
	}

	local main = tbl4.Main
	n = main
	local addRightGroupbox = main.AddRightGroupbox
	n2 = "Information"
	n3 = "info"
	local v7 = addRightGroupbox(n, n2, n3)

	if changedFrom == "Wind" and not flag then
		n2 = v7
		n = v7.AddButton
		n3 = "Join Discord Server"
		n(n2, n3, voidwareInternal.Functions.JoinDiscordServer)
	end

	if flag then
		n2 = v7
		n = v7.AddLabel
		n3 = "Welcome to Pedrin Hub!"
		n(n2, n3)
	else
		n2 = v7
		n = v7.AddLabel
		n3 = "Welcome to Voidware!"
		n(n2, n3)
		n2 = v7
		n = v7.AddLabel
		n3 = "Make sure to join our discord \n server for updates!"
		n(n2, n3)
	end

	if changedFrom ~= "Wind" then
		n2 = v7
		n = v7.AddLabel
		n3 = ""
		n(n2, n3)
	end

	if changedFrom ~= "Wind" and not flag then
		n2 = v7
		n = v7.AddButton
		n3 = "Join Discord Server"
		n(n2, n3, voidwareInternal.Functions.JoinDiscordServer)
	end

	n2 = v7
	n = v7.AddButton
	n3 = "Unload"

	n(n2, n3, function()
		lib:Unload()
	end)

	n = {}
	n2 = {}
	n3 = pcall

	n3(function()
		for k, value in pairs(fn3.languages) do
			local str7 = tostring(k)
			local v8 = str7
			local v9 = tbl21[str7]

			if not v9 then
				if value.EnglishName then
					v8 ..= " (" .. tostring(value.EnglishName) .. ")"
				end
			else
				v8 ..= " " .. tostring(v9)

				if value.EnglishName then
					v8 ..= " (" .. tostring(value.EnglishName) .. ")"
					n2[v8] = str7
					table.insert(n, v8)
					continue
				end
			end

			n2[v8] = str7
			table.insert(n, v8)
		end
	end)

	n3 = v7.AddDivider
	n3(v7)
	n3 = v7.AddDropdown
	local v8 = tostring

	n3(v7, "LanguageChoice", {
		Text = "Language Choice",
		Values = n,
		Default = tostring(fn3.lang) .. " " .. v8(tbl21[tostring(fn3.lang)]),
	})

	n3 = options.LanguageChoice
	local v9 = n3
	n3 = n3.OnChanged

	n3(v9, function(key)
		if n2[key] then
			if shared.TargetLanguage ~= n2[key] then
				voidwareInternal.Functions.Alert("Restart the script for the language to change", 3)
			end

			shared.TargetLanguage = n2[key]

			pcall(function()
				if not isfolder("voidware_translations") then
					makefolder("voidware_translations")
				end

				writefile("voidware_translations/lang.txt", tostring(shared.TargetLanguage))
			end)
		end
	end)

	n3 = v7.AddDivider
	n3(v7)
	n3 = v7.AddDropdown
	n3(v7, "LibraryChoice", { Text = "Library Choice", Values = tbl, Default = changedFrom })
	n3 = 0

	options.LibraryChoice:OnChanged(function(arg)
		if arg ~= changedFrom then
			if shared.ChangedFrom ~= arg then
				if arg ~= changedFrom and n3 < 1 then
					n3 += 1
					voidwareInternal.Functions.Alert("Tap again to switch to " .. tostring(arg) .. " library")
					return
				end

				shared.ChangedFrom = changedFrom
				writefile("Voidware_NightsInTheForest_Library_Choice.txt", arg)
				lib:Unload()

				if not shared.VoidDev then
					loadstring(game:HttpGet("https://raw.githubusercontent.com/VapeVoidware/VW-Add/main/nightsintheforest.lua", true))()
				elseif not isfile("vwdev/NightsInTheForest.lua") then
					loadstring(game:HttpGet("https://raw.githubusercontent.com/VapeVoidware/VW-Add/main/nightsintheforest.lua", true))()
					return
				else
					loadstring(readfile("vwdev/NightsInTheForest.lua"))()
				end

				return
			end

			return
		end
	end)

	options.LibraryChoice:SetValue(changedFrom)
	v7:AddDivider()

	n = function()
		local playerGui = localPlayer:WaitForChild("PlayerGui")

		pcall(function()
			playerGui:FindFirstChild("ExplorationProgressUI"):Destroy()
		end)

		local screenGui = Instance.new("ScreenGui")
		screenGui.Name = "ExplorationProgressUI"
		screenGui.Parent = playerGui
		screenGui.ResetOnSpawn = false
		local frame = Instance.new("Frame")
		frame.Size = UDim2.new(0.25, 0, 0.05, 0)
		frame.Position = UDim2.new(0.375, 0, 0.9, 0)
		frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
		frame.BackgroundTransparency = 0.3
		frame.BorderSizePixel = 0
		frame.AnchorPoint = Vector2.new(0, 0)
		frame.Parent = screenGui
		frame.AutomaticSize = Enum.AutomaticSize.None
		frame.Visible = true
		local uiCorner = Instance.new("UICorner")
		uiCorner.CornerRadius = UDim.new(0, 10)
		uiCorner.Parent = frame
		local frame2 = Instance.new("Frame")
		frame2.Size = UDim2.new(0, 0, 1, 0)
		frame2.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
		frame2.BorderSizePixel = 0
		frame2.Parent = frame
		local uiCorner2 = Instance.new("UICorner")
		uiCorner2.CornerRadius = UDim.new(0, 10)
		uiCorner2.Parent = frame2
		local textLabel = Instance.new("TextLabel")
		textLabel.Size = UDim2.new(1, 0, 1, 0)
		textLabel.BackgroundTransparency = 1
		textLabel.Text = "Exploration: 0%"
		textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
		textLabel.TextScaled = true
		textLabel.Font = Enum.Font.GothamBold
		textLabel.Parent = frame
		local uiStroke = Instance.new("UIStroke")
		uiStroke.Thickness = 2
		uiStroke.Color = Color3.fromRGB(255, 255, 255)
		uiStroke.Transparency = 0.7
		uiStroke.Parent = textLabel
		return textLabel, screenGui, frame2
	end

	createExplorationUI = n
	n = nil
	n2 = nil
	n3 = nil
	local thread = nil
	local v10 = math.rad(360)
	local humanoidRootPart = nil
	local vector_ = nil

	updateProgressGUI = function(arg)
		local n5 = math.clamp(arg, 0, 100)
		local out = Enum.EasingDirection.Out
		n3:TweenSize(UDim2.new(n5 / 100, 0, 1, 0), out, Enum.EasingStyle.Sine, 0.2, true)
		n.Text = string.format("Exploration: %d%%", n5)
	end

	smoothMove = function(arg, arg2)
		local cFrame = humanoidRootPart.CFrame
		local n5 = 1
		local v11 = arg2
		local v12, exitTo

		if 1 <= 0 then
			if n5 >= v11 then
				while true do
					v12 = n5
					exitTo = nil

					while true do
						humanoidRootPart.CFrame = cFrame:Lerp(arg, v12 / arg2)
						game:GetService("RunService").Heartbeat:Wait()

						if T_1 <= 0 then
							exitTo = 1
							break
						else
							if Q_1 <= H_1 then
								v12 = n5
								continue
							end
							break
						end
					end

					if exitTo == 1 and Q_1 >= H_1 then
						continue
					end

					break
				end
			end
		elseif n5 <= v11 then
			local exitTo2 = nil

			while true do
				v12 = n5
				humanoidRootPart.CFrame = cFrame:Lerp(arg, v12 / arg2)
				game:GetService("RunService").Heartbeat:Wait()

				if T_1 <= 0 then
					exitTo2 = 1
					break
				elseif Q_1 <= H_1 then
					continue
				end

				break
			end

			if exitTo2 == 1 and Q_1 >= H_1 then
				while true do
					v12 = n5
					exitTo = nil

					while true do
						humanoidRootPart.CFrame = cFrame:Lerp(arg, v12 / arg2)
						game:GetService("RunService").Heartbeat:Wait()

						if T_1 <= 0 then
							exitTo = 1
							break
						else
							if Q_1 <= H_1 then
								v12 = n5
								continue
							end
							break
						end
					end

					if exitTo == 1 and Q_1 >= H_1 then
						continue
					end

					break
				end
			end

			return
		end
	end

	CleanExplorationUI = function()
		if not thread then
			pcall(function()
				n2:Destroy()
			end)

			n2 = nil
			n = nil
			n3 = nil
		else
			pcall(function()
				task.cancel(thread)
			end)

			thread = nil

			pcall(function()
				n2:Destroy()
			end)

			n2 = nil
			n = nil
			n3 = nil
		end
	end

	local handlers = {
		Fire = function()
			return workspace:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("MainFire"):GetPrimaryPartCFrame()
		end,
		Workbench = function()
			return workspace:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("CraftingBench"):GetPrimaryPartCFrame()
		end,
	}

	ExploreMap = function()
		CleanExplorationUI()
		local v11, v12, v13 = createExplorationUI()
		n = v11
		n2 = v12
		n3 = v13
		local n5 = 50
		local n6 = 0
		local n7 = math.floor(16)
		local count = 0

		pcall(function()
			if not options.BringSettingsLocation then
				if toggles.NoBringLimit and not toggles.NoBringLimit.Value then
					toggles.NoBringLimit:SetValue(true)
				end
			elseif options.BringSettingsLocation.Value == "Fire" then
				if toggles.NoBringLimit and not toggles.NoBringLimit.Value then
					toggles.NoBringLimit:SetValue(true)
				end
			else
				options.BringSettingsLocation:SetValue("Fire")

				if toggles.NoBringLimit and not toggles.NoBringLimit.Value then
					toggles.NoBringLimit:SetValue(true)
				end
			end

			if toggles.AutoCampfireToggle and not toggles.AutoCampfireToggle.Value then
				toggles.AutoCampfireToggle:SetValue(true)
			end
		end)

		thread = task.spawn(function()
			local color

			if n5 <= 800 then
				humanoidRootPart = localPlayer.Character:WaitForChild("HumanoidRootPart")

				if humanoidRootPart then
					vector_ = Vector3.new(0, humanoidRootPart.Position.Y + 45, 0)
					local n8 = 1
					local n9 = n6 + n8 / 15 * v10
					local n10 = math.cos(n9) * n5
					local n11 = math.sin(n9) * n5

					while true do
						local n12 = vector_ + Vector3.new(n10, 0, n11)
						smoothMove(CFrame.lookAt(n12, n12 + Vector3.new(-math.sin(n9), 0, math.cos(n9))), 10, 0.001)
						task.wait(0.001)
						local v14

						if T_1 <= 0 then
							if Q_1 >= H_1 then
								v14 = n8
								n9 = n6 + v14 / 15 * v10
								n10 = math.cos(n9) * n5
								n11 = math.sin(n9) * n5
								continue
							end
						elseif Q_1 <= H_1 then
							v14 = n8
							n9 = n6 + v14 / 15 * v10
							n10 = math.cos(n9) * n5
							n11 = math.sin(n9) * n5
							continue
						end

						n5 += 50
						n6 += v10 / 2
						count += 1
						updateProgressGUI(count / n7 * 100)

						if n5 <= 800 then
							humanoidRootPart = localPlayer.Character:WaitForChild("HumanoidRootPart")

							if humanoidRootPart then
								vector_ = Vector3.new(0, humanoidRootPart.Position.Y + 45, 0)
								v14 = n8
								n9 = n6 + v14 / 15 * v10
								n10 = math.cos(n9) * n5
								n11 = math.sin(n9) * n5
								continue
							end

							updateProgressGUI(100)
							n.Text = "✅ Exploration Complete!"
							color = Color3.fromRGB(0, 255, 100)
							n3.BackgroundColor3 = color

							pcall(function()
								voidwareInternal.Functions.Alert("Successfully revealed all places on the map ✅")
							end)

							pcall(function()
								localPlayer.Character:PivotTo(handlers.Fire() + Vector3.new(0, 10, 0))
							end)

							task.delay(0.5, function()
								pcall(CleanExplorationUI)
							end)

							return
						end

						break
					end

					updateProgressGUI(100)
					n.Text = "✅ Exploration Complete!"
					color = Color3.fromRGB(0, 255, 100)
				else
					updateProgressGUI(100)
					n.Text = "✅ Exploration Complete!"
					color = Color3.fromRGB(0, 255, 100)
					n3.BackgroundColor3 = color

					pcall(function()
						voidwareInternal.Functions.Alert("Successfully revealed all places on the map ✅")
					end)

					pcall(function()
						localPlayer.Character:PivotTo(handlers.Fire() + Vector3.new(0, 10, 0))
					end)

					task.delay(0.5, function()
						pcall(CleanExplorationUI)
					end)

					return
				end
			else
				updateProgressGUI(100)
				n.Text = "✅ Exploration Complete!"
				color = Color3.fromRGB(0, 255, 100)
				n3.BackgroundColor3 = color

				pcall(function()
					voidwareInternal.Functions.Alert("Successfully revealed all places on the map ✅")
				end)

				pcall(function()
					localPlayer.Character:PivotTo(handlers.Fire() + Vector3.new(0, 10, 0))
				end)

				task.delay(0.5, function()
					pcall(CleanExplorationUI)
				end)

				return
			end

			n3.BackgroundColor3 = color

			pcall(function()
				voidwareInternal.Functions.Alert("Successfully revealed all places on the map ✅")
			end)

			pcall(function()
				localPlayer.Character:PivotTo(handlers.Fire() + Vector3.new(0, 10, 0))
			end)

			task.delay(0.5, function()
				pcall(CleanExplorationUI)
			end)
		end)
	end

	local leftGroupbox = tbl4.Main:AddLeftGroupbox("Fun", "star")

	leftGroupbox:AddButton("Reveal Map", function()
		local ok2, result = pcall(function()
			ExploreMap()
		end)

		if ok2 then
			if not toggles.AutoTPTargets then
				if toggles.AutoCampfireToggle and toggles.AutoCampfireToggle.Value then
					toggles.AutoCampfireToggle:SetValue(false)
				end
			elseif not toggles.AutoTPTargets.Value then
				if toggles.AutoCampfireToggle and toggles.AutoCampfireToggle.Value then
					toggles.AutoCampfireToggle:SetValue(false)
					voidwareInternal.Functions.Alert("Successfully started the reveal map process ✅")
					return
				end
			else
				toggles.AutoTPTargets:SetValue(false)

				if toggles.AutoCampfireToggle and toggles.AutoCampfireToggle.Value then
					toggles.AutoCampfireToggle:SetValue(false)
					voidwareInternal.Functions.Alert("Successfully started the reveal map process ✅")
					return
				end
			end

			voidwareInternal.Functions.Alert("Successfully started the reveal map process ✅")
		else
			voidwareInternal.Functions.Alert("Failed to reveal all places on the map ❌ (most likely executor issue)")
		end
	end, "Loops you in circle around the map to let everything load 🔥 \nMust upgrade the fire constantly or the map won't load!")

	leftGroupbox:AddButton("Teleport All Trees", function()
		for _, value in pairs(game.workspace.Map.Foliage:GetChildren()) do
			if string.find(value.Name, "Small Tree") and value.PrimaryPart then
				value:PivotTo(localPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 1, 0))
			end
		end

		for _, value in pairs(game.workspace.Map.Landmarks:GetChildren()) do
			if string.find(value.Name, "Small Tree") and value.PrimaryPart then
				value:PivotTo(localPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 1, 0))
			end
		end
	end, nil, nil, true)

	leftGroupbox:AddButton("Teleport All BIG Trees", function()
		for _, value in pairs(game.workspace.Map.Foliage:GetChildren()) do
			if string.find(value.Name, "TreeBig") and value.ClassName == "Model" and value.PrimaryPart then
				value:PivotTo(localPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 1, 0))
			end
		end

		for _, value in pairs(game.workspace.Map.Landmarks:GetChildren()) do
			if string.find(value.Name, "TreeBig") and value.ClassName == "Model" and value.PrimaryPart then
				value:PivotTo(localPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 1, 0))
			end
		end
	end, nil, nil, true)

	leftGroupbox:AddButton("Teleport All Chests", function()
		for _, value in pairs(voidwareInternal.Chests) do
			if string.find(value.Name, "Chest") and value.ClassName == "Model" then
				value:PivotTo(localPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 1, 0))
			end
		end
	end)

	leftGroupbox:AddButton("Teleport All Children [BETA]", function()
		local children = game.workspace.Characters:GetChildren()
		local primaryPartCFrame = localPlayer.Character:GetPrimaryPartCFrame()
		local Sack, v11 = voidwareInternal.Functions.GetEquippedTool("Sack")
		local v12 = voidwareInternal.Functions.GetSack()

		if v11 == "Sack" and v12 then
			for _, value in pairs(children) do
				if string.find(value.Name, "Child") then
					while true do
						pcall(function()
							value.PrimaryPart.Anchored = true
							localPlayer.Character:PivotTo(value:GetPrimaryPartCFrame() + Vector3.new(-10, 5, 0))
							voidwareInternal.Functions.SackItem(value, v12)
							localPlayer.Character:PivotTo(primaryPartCFrame)
						end)

						local exitTo = nil

						while true do
							local v13 = table.pack(Q_1())

							if v13[1] then
								value = v13[3]
								if string.find(value.Name, "Child") then
									exitTo = 1
									break
								end
							else
								break
							end
						end

						if exitTo == 1 then
							continue
						end
						break
					end

					return
				end
			end

			return
		end

		voidwareInternal.Functions.Alert("Please equip your sack before using this!")
	end)

	leftGroupbox:AddDropdown("TPCharacters", { Text = "Teleport Entities", Values = tbl11, Multi = true })
	leftGroupbox:AddButton("Teleport The Entities", luraph_undecrypted_function, nil, nil, true)
	leftGroupbox:AddDropdown("FreezeCharacters", { Text = "Freeze the movement of something :3", Values = tbl11, Multi = true })

	leftGroupbox:AddButton("Freeze The Thingys", function()
		local state = 1
		local tbl22, v11, v12, v13, v14, v15, name, n5, name2, n6

		while true do
			local v16, v17

			if state < 13 then
				if state == 1 then
					local children = game.workspace.Characters:GetChildren()
					tbl22 = {}
					local v18, v19, v20 = pairs(children)
					v11 = geniter(v18, v19, v20)
					state = 2
				elseif state == 2 then
					local v18 = table.pack(v11())

					if v18[1] then
						state = 6
					else
						state = 3
					end
				elseif state == 3 then
					v11 = v12
					v16 = v13
					v17 = v14
					local v18, v19, v20 = pairs(tbl22)
					v11 = geniter(v18, v19, v20)
					state = 4
				elseif state == 4 then
					local v18 = table.pack(v11())

					if v18[1] then
						state = 5
					else
						state = 16
					end
				elseif state == 5 then
					local v18 = t47_216_1[2]
					voidwareInternal.Functions.Alert("Freezed " .. tostring(t47_216_1[3]) .. " " .. tostring(v18) .. "!")
					state = 4
				elseif state == 6 then
					v15 = t88_17_1[3]

					if not string.find(v15.Name, "Child") then
						state = 8
					else
						state = 7
					end
				elseif state == 7 then
					if not table.find(options.FreezeCharacters.Value, "Children") then
						state = 8
					else
						state = 20
					end
				elseif state == 8 then
					if not table.find(options.FreezeCharacters.Value, v15.Name) then
						state = 2
					else
						state = 9
					end
				elseif state == 9 then
					if v15.PrimaryPart then
						state = 10
					else
						state = 2
					end
				elseif state == 10 then
					pcall(function()
						v15.PrimaryPart.Anchored = true
					end)

					name = v15.Name
					n5 = tbl22[v15.Name]

					if n5 then
						state = 12
					else
						state = 11
					end
				elseif state == 11 then
					n5 = 0
					state = 12
				elseif state == 12 then
					tbl22[name] = n5
					local name3 = v15.Name
					tbl22[name3] = tbl22[name3] + 1
					state = 13
				end
			elseif state == 13 then
				local v18 = table.pack(v11())

				if v18[1] then
					state = 18
				else
					state = 14
				end
			elseif state == 14 then
				v11 = v12
				v16 = v13
				v17 = v14
				local v18, v19, v20 = pairs(tbl22)
				v11 = geniter(v18, v19, v20)
				state = 15
			elseif state == 15 then
				local v18 = table.pack(v11())

				if v18[1] then
					state = 17
				else
					state = 16
				end
			elseif state == 16 then
				v11 = v12
				v16 = v13
				v17 = v14
				return
			elseif state == 17 then
				local v18 = t47_139_1[2]
				voidwareInternal.Functions.Alert("Freezed " .. tostring(t47_139_1[3]) .. " " .. tostring(v18) .. "!")
				state = 15
			elseif state == 18 then
				v15 = t88_63_1[3]

				if not string.find(v15.Name, "Child") then
					state = 23
				else
					state = 19
				end
			elseif state == 19 then
				if not table.find(options.FreezeCharacters.Value, "Children") then
					state = 23
				else
					state = 20
				end
			elseif state == 20 then
				pcall(function()
					v15.PrimaryPart.Anchored = true
				end)

				name2 = v15.Name
				n6 = tbl22[v15.Name]

				if n6 then
					state = 22
				else
					state = 21
				end
			elseif state == 21 then
				n6 = 0
				state = 22
			elseif state == 22 then
				tbl22[name2] = n6
				local name3 = v15.Name
				tbl22[name3] = tbl22[name3] + 1
				state = 13
			elseif state == 23 then
				if not table.find(options.FreezeCharacters.Value, v15.Name) then
					state = 13
				else
					state = 24
				end
			elseif state == 24 then
				if v15.PrimaryPart then
					state = 10
				else
					state = 13
				end
			end
		end
	end)

	leftGroupbox:AddButton("UnFreeze The Thingys", function()
		local state = 1
		local tbl22, v11, v12, name, n5, v13, v14, v15, name2, n6

		while true do
			local v16, v17

			if state < 12 then
				if state == 1 then
					local children = game.workspace.Characters:GetChildren()
					tbl22 = {}
					local v18, v19, v20 = pairs(children)
					v11 = geniter(v18, v19, v20)
					state = 2
				elseif state == 2 then
					local v18 = table.pack(v11())

					if v18[1] then
						state = 3
					else
						state = 11
					end
				elseif state == 3 then
					v12 = t116_28_1[3]

					if not string.find(v12.Name, "Child") then
						state = 5
					else
						state = 4
					end
				elseif state == 4 then
					if not table.find(options.FreezeCharacters.Value, "Children") then
						state = 5
					else
						state = 18
					end
				elseif state == 5 then
					if not table.find(options.FreezeCharacters.Value, v12.Name) then
						state = 2
					else
						state = 6
					end
				elseif state == 6 then
					if v12.PrimaryPart then
						state = 7
					else
						state = 2
					end
				elseif state == 7 then
					pcall(function()
						v12.PrimaryPart.Anchored = true
					end)

					name = v12.Name
					n5 = tbl22[v12.Name]

					if n5 then
						state = 9
					else
						state = 8
					end
				elseif state == 8 then
					n5 = 0
					state = 9
				elseif state == 9 then
					tbl22[name] = n5
					local name3 = v12.Name
					tbl22[name3] = tbl22[name3] + 1
					state = 10
				elseif state == 10 then
					local v18 = table.pack(v11())

					if v18[1] then
						state = 15
					else
						state = 11
					end
				elseif state == 11 then
					v11 = v13
					v16 = v14
					v17 = v15
					local v18, v19, v20 = pairs(tbl22)
					v11 = geniter(v18, v19, v20)
					state = 12
				end
			elseif state == 12 then
				local v18 = table.pack(v11())

				if v18[1] then
					state = 14
				else
					state = 13
				end
			elseif state == 13 then
				v11 = v13
				v16 = v14
				v17 = v15
				return
			elseif state == 14 then
				local v18 = t69_185_1[2]
				voidwareInternal.Functions.Alert("UnFreezed " .. tostring(t69_185_1[3]) .. " " .. tostring(v18) .. "!")
				state = 12
			elseif state == 15 then
				v12 = t116_77_1[3]

				if not string.find(v12.Name, "Child") then
					state = 21
				else
					state = 16
				end
			elseif state == 16 then
				if not table.find(options.FreezeCharacters.Value, "Children") then
					state = 21
				else
					state = 17
				end
			elseif state == 17 then
				state = 18
			elseif state == 18 then
				pcall(function()
					v12.PrimaryPart.Anchored = true
				end)

				name2 = v12.Name
				n6 = tbl22[v12.Name]

				if n6 then
					state = 20
				else
					state = 19
				end
			elseif state == 19 then
				n6 = 0
				state = 20
			elseif state == 20 then
				tbl22[name2] = n6
				local name3 = v12.Name
				tbl22[name3] = tbl22[name3] + 1
				state = 10
			elseif state == 21 then
				if not table.find(options.FreezeCharacters.Value, v12.Name) then
					state = 10
				else
					state = 22
				end
			elseif state == 22 then
				if v12.PrimaryPart then
					state = 7
				else
					state = 23
				end
			elseif state == 23 then
				state = 10
			end
		end
	end)

	splitIntoBatches = function(arg, arg2)
		local list = {}
		local v11 = math.ceil(#arg / arg2)

		for i = 1, arg2 do
			local list2 = {}

			for i2 = 1, v11 do
				local n5 = (i - 1) * v11 + i2

				if n5 <= #arg then
					table.insert(list2, arg[n5])
				end
			end

			table.insert(list, list2)
		end

		return list
	end

	cleanupLogs = function()
		local list = {}
		for _, value in pairs(workspace.Items:GetChildren()) do
			if value.Name == "Log" and value.ClassName == "Model" and value.PrimaryPart ~= nil then
				table.insert(list, value)
			end
		end

		local primaryPartCFrame, v11 = voidwareInternal.Functions.GetBringLocation()

		if primaryPartCFrame then
			scrap = function(arg)
				local tbl22 = { workspace:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("CraftingBench"), arg }
				game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestScrapItem"):InvokeServer(unpack(tbl22))
			end

			fire = function(arg)
				local tbl22 = { workspace:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("MainFire"), arg }
				game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestBurnItem"):FireServer(unpack(tbl22))
			end

			if options.BringSettingsLocation.Value == "Workbench" then
				primaryPartCFrame = workspace:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("CraftingBench"):GetPrimaryPartCFrame()
			elseif options.BringSettingsLocation.Value == "Fire" then
				primaryPartCFrame = workspace:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("MainFire"):GetPrimaryPartCFrame()
			end

			processBatch = function(list2)
				for _, value in ipairs(list2) do
					if value and value.Parent and value:IsDescendantOf(workspace) and value.PrimaryPart then
						runService.Heartbeat:Wait()

						if voidwareInternal.Functions.RequestDrag(v2) then
							runService.Heartbeat:Wait()
							value:PivotTo(primaryPartCFrame)
							runService.Heartbeat:Wait()
							voidwareInternal.Functions.StopDrag(value)
							runService.Heartbeat:Wait()

							if options.BringSettingsLocation.Value == "Workbench" then
								scrap(value)
							elseif options.BringSettingsLocation.Value == "Fire" then
								fire(value)
							end
						end
					end
				end
			end

			local n5

			if not (options.LogCleanupBatches and options.LogCleanupBatches.Value) then
				n5 = 5
			else
				n5 = tonumber(options.LogCleanupBatches.Value) or 5
			end

			local v12 = splitIntoBatches(list, n5)
			local tbl22 = {}
			local v13, v14, v15 = ipairs(v12)
			local v16 = table.pack(Q_1())

			if v16[1] then
				local v17 = v16[2]
				local v18 = v16[3]

				while true do
					tbl22[v17] = coroutine.create(function()
						processBatch(v18)
					end)

					local v19 = table.pack(Q_1())

					if v19[1] then
						v17 = v19[2]
						v18 = v19[3]
					else
						break
					end
				end

				options.BringSettingsLocation = options.BringSettingsLocation or { Value = "Workbench" }
				local alert, v19, n6

				if options.BringSettingsLocation.Value == "Player" then
					options.BringSettingsLocation:SetValue("Workbench")
					primaryPartCFrame = workspace:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("CraftingBench"):GetPrimaryPartCFrame()
					alert = voidwareInternal.Functions.Alert
					v19 = tostring
					n6 = #list
				else
					alert = voidwareInternal.Functions.Alert
					v19 = tostring
					n6 = #list
				end

				alert("Cleaning up " .. v19(n6) .. " logs to " .. tostring(options.BringSettingsLocation.Value) .. "!", 5)
				for _, value in ipairs(tbl22) do
					coroutine.resume(value)
				end
			else
				options.BringSettingsLocation = options.BringSettingsLocation or { Value = "Workbench" }

				if options.BringSettingsLocation.Value == "Player" then
					options.BringSettingsLocation:SetValue("Workbench")
					primaryPartCFrame = workspace:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("CraftingBench"):GetPrimaryPartCFrame()
				end

				voidwareInternal.Functions.Alert("Cleaning up " .. tostring(#list) .. " logs to " .. tostring(options.BringSettingsLocation.Value) .. "!", 5)
				for _, value in ipairs(tbl22) do
					coroutine.resume(value)
				end
			end

			return
		end
	end

	getModelCenter = function(arg)
		local list = {}
		for _, value in pairs(arg:GetDescendants()) do
			if value:IsA("BasePart") then
				table.insert(list, value)
			end
		end

		if #list == 0 then
			return nil
		end
		local vector_2 = Vector3.new(0, 0, 0)
		for _, value in pairs(list) do
			vector_2 += value.Position
		end

		return vector_2 / #list
	end

	local TweenService = game:GetService("TweenService")

	local tbl22 = {
		tweens = {},
		tweenstwo = {},
		Tween = function(arg, target, arg2, goal, arg3)
			local tweens = arg3 or arg.tweens

			if tweens[target] then
				tweens[target]:Cancel()
			end

			if not target.Parent then
				for k, value in pairs({}) do -- LOST ITERATOR: source not recoverable, loop disabled
					target[k] = value
				end
			else
				tweens[target] = TweenService:Create(target, arg2, goal)

				tweens[target].Completed:Once(function()
					if tweens then
						tweens[target] = nil
						tweens = nil
					end
				end)

				tweens[target]:Play()
			end
		end,
		Cancel = function(arg, key)
			if arg.tweens[key] then
				arg.tweens[key]:Cancel()
				arg.tweens[key] = nil
			end
		end,
	}

	voidwareInternal.Temp.SaplingCache = { Saplings = {}, LastUpdate = 0, CacheTimeout = 180, CurrentIndex = 1, CurrentRadius = 0 }

	voidwareInternal.Functions.PlantSapling = function(arg, arg2)
		local alecCircle = workspace.Map:WaitForChild("Campground"):WaitForChild("alecCircle")

		if alecCircle then
			if arg2 ~= nil then
				if typeof(arg2) == "Vector3" then
					plantPos = arg2
				else
					arg2 = nil
				end
			end

			local v11 = getModelCenter(alecCircle)

			if v11 then
				local flag3 = shared.ISE_ACTIVE and voidwareInternal.Functions.ISEFunction ~= nil

				if flag3 then
					arg = { Parent = true, PrimaryPart = true, Name = "Sapling", ClassName = "Model" }
				end

				local n5, value, n6, n7, n8, tbl23, obj2, currentIndex, currentRadius, flag4, n9, n10, n11, y, value2, n12, n13, vector_2, currentIndex2, n14, y2, value3, n15

				if flag3 then
					if arg.Parent and arg.PrimaryPart and arg.Name == "Sapling" and arg.ClassName == "Model" then
						local value4 = options.InitialRadius and options.InitialRadius.Value

						if not value4 then
							n5 = 130
							value = options.AngleIncrement and options.AngleIncrement.Value

							if not value then
								n6 = 2
							else
								n6 = tonumber(options.AngleIncrement.Value) or 2
							end

							n7 = math.pi / 180 / n6
							n8 = n5 + 100
							tbl23 = { __index = task }

							obj2 = setmetatable({ wait = function()
							end }, tbl23)

							currentIndex = voidwareInternal.Temp.SaplingCache.CurrentIndex
							currentRadius = voidwareInternal.Temp.SaplingCache.CurrentRadius > 0 and voidwareInternal.Temp.SaplingCache.CurrentRadius or n5

							if not (n8 < currentRadius) then
								flag4 = arg2 and localPlayer.Character ~= nil

								if not flag4 then
									n9 = currentIndex * n7
									n10 = v11.X + currentRadius * math.cos(n9)
									n11 = v11.Z + currentRadius * math.sin(n9)
									y = v11.Y
									value2 = options.PlantHeight and options.PlantHeight.Value

									if not value2 then
										n12 = 0
										n13 = y + n12
										vector_2 = Vector3.new(n10, n13, n11)

										if arg2 ~= nil then
											if type(arg2) == "boolean" then
												if not flag3 then
													game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
												else
													voidwareInternal.Functions.ISEFunction(vector_2)
												end

												warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

												obj2.spawn(function()
													local part = Instance.new("Part")
													part.Shape = Enum.PartType.Ball
													part.Size = Vector3.new(3, 3, 3)
													part.Anchored = true
													part.CanCollide = false
													part.Material = Enum.Material.Neon
													part.Color = Color3.fromRGB(0, 255, 0)
													part.Transparency = 0.2
													part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
													part.Parent = workspace
													tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
													obj2.wait(1)

													if part then
														part:Destroy()
													end
												end)

												if not flag4 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
													currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

													if math.floor(2 * math.pi / n7) <= currentIndex2 then
														voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
														voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
													end
												end

												obj2.wait(0.1)
												return
											end

											if type(arg2) == "vector" then
												vector_2 = arg2

												if not flag3 then
													game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
												else
													voidwareInternal.Functions.ISEFunction(vector_2)
												end

												warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

												obj2.spawn(function()
													local part = Instance.new("Part")
													part.Shape = Enum.PartType.Ball
													part.Size = Vector3.new(3, 3, 3)
													part.Anchored = true
													part.CanCollide = false
													part.Material = Enum.Material.Neon
													part.Color = Color3.fromRGB(0, 255, 0)
													part.Transparency = 0.2
													part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
													part.Parent = workspace
													tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
													obj2.wait(1)

													if part then
														part:Destroy()
													end
												end)

												if not flag4 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
													currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

													if math.floor(2 * math.pi / n7) <= currentIndex2 then
														voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
														voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
													end
												end

												obj2.wait(0.1)
												return
											end

											if not flag3 then
												game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
											else
												voidwareInternal.Functions.ISEFunction(vector_2)
											end

											warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

											obj2.spawn(function()
												local part = Instance.new("Part")
												part.Shape = Enum.PartType.Ball
												part.Size = Vector3.new(3, 3, 3)
												part.Anchored = true
												part.CanCollide = false
												part.Material = Enum.Material.Neon
												part.Color = Color3.fromRGB(0, 255, 0)
												part.Transparency = 0.2
												part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
												part.Parent = workspace
												tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
												obj2.wait(1)

												if part then
													part:Destroy()
												end
											end)

											if not flag4 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
												currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

												if math.floor(2 * math.pi / n7) <= currentIndex2 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
													voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
												end
											end

											obj2.wait(0.1)
											return
										end

										if not flag3 then
											game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
										else
											voidwareInternal.Functions.ISEFunction(vector_2)
										end

										warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

										obj2.spawn(function()
											local part = Instance.new("Part")
											part.Shape = Enum.PartType.Ball
											part.Size = Vector3.new(3, 3, 3)
											part.Anchored = true
											part.CanCollide = false
											part.Material = Enum.Material.Neon
											part.Color = Color3.fromRGB(0, 255, 0)
											part.Transparency = 0.2
											part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
											part.Parent = workspace
											tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
											obj2.wait(1)

											if part then
												part:Destroy()
											end
										end)

										if not flag4 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
											currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

											if math.floor(2 * math.pi / n7) <= currentIndex2 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
												voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
											end
										end

										obj2.wait(0.1)
										return
									end

									n12 = tonumber(options.PlantHeight.Value)

									if n12 then
										n13 = y + n12
										vector_2 = Vector3.new(n10, n13, n11)

										if arg2 ~= nil then
											if type(arg2) == "boolean" then
												if not flag3 then
													game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
												else
													voidwareInternal.Functions.ISEFunction(vector_2)
												end

												warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

												obj2.spawn(function()
													local part = Instance.new("Part")
													part.Shape = Enum.PartType.Ball
													part.Size = Vector3.new(3, 3, 3)
													part.Anchored = true
													part.CanCollide = false
													part.Material = Enum.Material.Neon
													part.Color = Color3.fromRGB(0, 255, 0)
													part.Transparency = 0.2
													part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
													part.Parent = workspace
													tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
													obj2.wait(1)

													if part then
														part:Destroy()
													end
												end)

												if not flag4 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
													currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

													if math.floor(2 * math.pi / n7) <= currentIndex2 then
														voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
														voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
													end
												end

												obj2.wait(0.1)
												return
											end

											if type(arg2) == "vector" then
												vector_2 = arg2

												if not flag3 then
													game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
												else
													voidwareInternal.Functions.ISEFunction(vector_2)
												end

												warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

												obj2.spawn(function()
													local part = Instance.new("Part")
													part.Shape = Enum.PartType.Ball
													part.Size = Vector3.new(3, 3, 3)
													part.Anchored = true
													part.CanCollide = false
													part.Material = Enum.Material.Neon
													part.Color = Color3.fromRGB(0, 255, 0)
													part.Transparency = 0.2
													part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
													part.Parent = workspace
													tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
													obj2.wait(1)

													if part then
														part:Destroy()
													end
												end)

												if not flag4 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
													currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

													if math.floor(2 * math.pi / n7) <= currentIndex2 then
														voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
														voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
													end
												end

												obj2.wait(0.1)
												return
											end

											if not flag3 then
												game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
											else
												voidwareInternal.Functions.ISEFunction(vector_2)
											end

											warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

											obj2.spawn(function()
												local part = Instance.new("Part")
												part.Shape = Enum.PartType.Ball
												part.Size = Vector3.new(3, 3, 3)
												part.Anchored = true
												part.CanCollide = false
												part.Material = Enum.Material.Neon
												part.Color = Color3.fromRGB(0, 255, 0)
												part.Transparency = 0.2
												part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
												part.Parent = workspace
												tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
												obj2.wait(1)

												if part then
													part:Destroy()
												end
											end)

											if not flag4 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
												currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

												if math.floor(2 * math.pi / n7) <= currentIndex2 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
													voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
												end
											end

											obj2.wait(0.1)
											return
										end

										if not flag3 then
											game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
										else
											voidwareInternal.Functions.ISEFunction(vector_2)
										end

										warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

										obj2.spawn(function()
											local part = Instance.new("Part")
											part.Shape = Enum.PartType.Ball
											part.Size = Vector3.new(3, 3, 3)
											part.Anchored = true
											part.CanCollide = false
											part.Material = Enum.Material.Neon
											part.Color = Color3.fromRGB(0, 255, 0)
											part.Transparency = 0.2
											part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
											part.Parent = workspace
											tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
											obj2.wait(1)

											if part then
												part:Destroy()
											end
										end)

										if not flag4 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
											currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

											if math.floor(2 * math.pi / n7) <= currentIndex2 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
												voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
											end
										end

										obj2.wait(0.1)
										return
									end

									n12 = 0
									n13 = y + n12
									vector_2 = Vector3.new(n10, n13, n11)

									if arg2 ~= nil then
										if type(arg2) == "boolean" then
											if not flag3 then
												game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
											else
												voidwareInternal.Functions.ISEFunction(vector_2)
											end

											warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

											obj2.spawn(function()
												local part = Instance.new("Part")
												part.Shape = Enum.PartType.Ball
												part.Size = Vector3.new(3, 3, 3)
												part.Anchored = true
												part.CanCollide = false
												part.Material = Enum.Material.Neon
												part.Color = Color3.fromRGB(0, 255, 0)
												part.Transparency = 0.2
												part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
												part.Parent = workspace
												tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
												obj2.wait(1)

												if part then
													part:Destroy()
												end
											end)

											if not flag4 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
												currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

												if math.floor(2 * math.pi / n7) <= currentIndex2 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
													voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
												end
											end

											obj2.wait(0.1)
											return
										end

										if type(arg2) == "vector" then
											vector_2 = arg2

											if not flag3 then
												game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
											else
												voidwareInternal.Functions.ISEFunction(vector_2)
											end

											warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

											obj2.spawn(function()
												local part = Instance.new("Part")
												part.Shape = Enum.PartType.Ball
												part.Size = Vector3.new(3, 3, 3)
												part.Anchored = true
												part.CanCollide = false
												part.Material = Enum.Material.Neon
												part.Color = Color3.fromRGB(0, 255, 0)
												part.Transparency = 0.2
												part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
												part.Parent = workspace
												tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
												obj2.wait(1)

												if part then
													part:Destroy()
												end
											end)

											if not flag4 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
												currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

												if math.floor(2 * math.pi / n7) <= currentIndex2 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
													voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
												end
											end

											obj2.wait(0.1)
											return
										end

										if not flag3 then
											game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
										else
											voidwareInternal.Functions.ISEFunction(vector_2)
										end

										warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

										obj2.spawn(function()
											local part = Instance.new("Part")
											part.Shape = Enum.PartType.Ball
											part.Size = Vector3.new(3, 3, 3)
											part.Anchored = true
											part.CanCollide = false
											part.Material = Enum.Material.Neon
											part.Color = Color3.fromRGB(0, 255, 0)
											part.Transparency = 0.2
											part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
											part.Parent = workspace
											tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
											obj2.wait(1)

											if part then
												part:Destroy()
											end
										end)

										if not flag4 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
											currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

											if math.floor(2 * math.pi / n7) <= currentIndex2 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
												voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
											end
										end

										obj2.wait(0.1)
										return
									end

									if not flag3 then
										game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
									else
										voidwareInternal.Functions.ISEFunction(vector_2)
									end

									warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

									obj2.spawn(function()
										local part = Instance.new("Part")
										part.Shape = Enum.PartType.Ball
										part.Size = Vector3.new(3, 3, 3)
										part.Anchored = true
										part.CanCollide = false
										part.Material = Enum.Material.Neon
										part.Color = Color3.fromRGB(0, 255, 0)
										part.Transparency = 0.2
										part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
										part.Parent = workspace
										tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
										obj2.wait(1)

										if part then
											part:Destroy()
										end
									end)

									if not flag4 then
										voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
										currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

										if math.floor(2 * math.pi / n7) <= currentIndex2 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
											voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
										end
									end

									obj2.wait(0.1)
									return
								end

								flag4 = localPlayer.Character:FindFirstChild("Humanoid") and localPlayer.Character:FindFirstChild("Humanoid").Health > 0

								if not flag4 then
									n14 = currentIndex * n7
									n10 = v11.X + currentRadius * math.cos(n14)
									n11 = v11.Z + currentRadius * math.sin(n14)
									y2 = v11.Y
									value3 = options.PlantHeight and options.PlantHeight.Value

									if not value3 then
										n15 = 0
										n13 = y2 + n15
										vector_2 = Vector3.new(n10, n13, n11)

										if arg2 ~= nil then
											if type(arg2) == "boolean" then
												if not flag3 then
													game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
												else
													voidwareInternal.Functions.ISEFunction(vector_2)
												end

												warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

												obj2.spawn(function()
													local part = Instance.new("Part")
													part.Shape = Enum.PartType.Ball
													part.Size = Vector3.new(3, 3, 3)
													part.Anchored = true
													part.CanCollide = false
													part.Material = Enum.Material.Neon
													part.Color = Color3.fromRGB(0, 255, 0)
													part.Transparency = 0.2
													part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
													part.Parent = workspace
													tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
													obj2.wait(1)

													if part then
														part:Destroy()
													end
												end)

												if not flag4 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
													currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

													if math.floor(2 * math.pi / n7) <= currentIndex2 then
														voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
														voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
													end
												end

												obj2.wait(0.1)
												return
											end

											if type(arg2) == "vector" then
												vector_2 = arg2

												if not flag3 then
													game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
												else
													voidwareInternal.Functions.ISEFunction(vector_2)
												end

												warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

												obj2.spawn(function()
													local part = Instance.new("Part")
													part.Shape = Enum.PartType.Ball
													part.Size = Vector3.new(3, 3, 3)
													part.Anchored = true
													part.CanCollide = false
													part.Material = Enum.Material.Neon
													part.Color = Color3.fromRGB(0, 255, 0)
													part.Transparency = 0.2
													part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
													part.Parent = workspace
													tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
													obj2.wait(1)

													if part then
														part:Destroy()
													end
												end)

												if not flag4 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
													currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

													if math.floor(2 * math.pi / n7) <= currentIndex2 then
														voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
														voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
													end
												end

												obj2.wait(0.1)
												return
											end

											if not flag3 then
												game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
											else
												voidwareInternal.Functions.ISEFunction(vector_2)
											end

											warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

											obj2.spawn(function()
												local part = Instance.new("Part")
												part.Shape = Enum.PartType.Ball
												part.Size = Vector3.new(3, 3, 3)
												part.Anchored = true
												part.CanCollide = false
												part.Material = Enum.Material.Neon
												part.Color = Color3.fromRGB(0, 255, 0)
												part.Transparency = 0.2
												part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
												part.Parent = workspace
												tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
												obj2.wait(1)

												if part then
													part:Destroy()
												end
											end)

											if not flag4 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
												currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

												if math.floor(2 * math.pi / n7) <= currentIndex2 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
													voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
												end
											end

											obj2.wait(0.1)
											return
										end

										if not flag3 then
											game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
										else
											voidwareInternal.Functions.ISEFunction(vector_2)
										end

										warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

										obj2.spawn(function()
											local part = Instance.new("Part")
											part.Shape = Enum.PartType.Ball
											part.Size = Vector3.new(3, 3, 3)
											part.Anchored = true
											part.CanCollide = false
											part.Material = Enum.Material.Neon
											part.Color = Color3.fromRGB(0, 255, 0)
											part.Transparency = 0.2
											part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
											part.Parent = workspace
											tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
											obj2.wait(1)

											if part then
												part:Destroy()
											end
										end)

										if not flag4 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
											currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

											if math.floor(2 * math.pi / n7) <= currentIndex2 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
												voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
											end
										end

										obj2.wait(0.1)
										return
									end

									n15 = tonumber(options.PlantHeight.Value)

									if n15 then
										n13 = y2 + n15
										vector_2 = Vector3.new(n10, n13, n11)

										if arg2 ~= nil then
											if type(arg2) == "boolean" then
												if not flag3 then
													game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
												else
													voidwareInternal.Functions.ISEFunction(vector_2)
												end

												warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

												obj2.spawn(function()
													local part = Instance.new("Part")
													part.Shape = Enum.PartType.Ball
													part.Size = Vector3.new(3, 3, 3)
													part.Anchored = true
													part.CanCollide = false
													part.Material = Enum.Material.Neon
													part.Color = Color3.fromRGB(0, 255, 0)
													part.Transparency = 0.2
													part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
													part.Parent = workspace
													tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
													obj2.wait(1)

													if part then
														part:Destroy()
													end
												end)

												if not flag4 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
													currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

													if math.floor(2 * math.pi / n7) <= currentIndex2 then
														voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
														voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
													end
												end

												obj2.wait(0.1)
												return
											end

											if type(arg2) == "vector" then
												vector_2 = arg2

												if not flag3 then
													game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
												else
													voidwareInternal.Functions.ISEFunction(vector_2)
												end

												warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

												obj2.spawn(function()
													local part = Instance.new("Part")
													part.Shape = Enum.PartType.Ball
													part.Size = Vector3.new(3, 3, 3)
													part.Anchored = true
													part.CanCollide = false
													part.Material = Enum.Material.Neon
													part.Color = Color3.fromRGB(0, 255, 0)
													part.Transparency = 0.2
													part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
													part.Parent = workspace
													tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
													obj2.wait(1)

													if part then
														part:Destroy()
													end
												end)

												if not flag4 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
													currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

													if math.floor(2 * math.pi / n7) <= currentIndex2 then
														voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
														voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
													end
												end

												obj2.wait(0.1)
												return
											end

											if not flag3 then
												game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
											else
												voidwareInternal.Functions.ISEFunction(vector_2)
											end

											warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

											obj2.spawn(function()
												local part = Instance.new("Part")
												part.Shape = Enum.PartType.Ball
												part.Size = Vector3.new(3, 3, 3)
												part.Anchored = true
												part.CanCollide = false
												part.Material = Enum.Material.Neon
												part.Color = Color3.fromRGB(0, 255, 0)
												part.Transparency = 0.2
												part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
												part.Parent = workspace
												tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
												obj2.wait(1)

												if part then
													part:Destroy()
												end
											end)

											if not flag4 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
												currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

												if math.floor(2 * math.pi / n7) <= currentIndex2 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
													voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
												end
											end

											obj2.wait(0.1)
											return
										end

										if not flag3 then
											game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
										else
											voidwareInternal.Functions.ISEFunction(vector_2)
										end

										warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

										obj2.spawn(function()
											local part = Instance.new("Part")
											part.Shape = Enum.PartType.Ball
											part.Size = Vector3.new(3, 3, 3)
											part.Anchored = true
											part.CanCollide = false
											part.Material = Enum.Material.Neon
											part.Color = Color3.fromRGB(0, 255, 0)
											part.Transparency = 0.2
											part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
											part.Parent = workspace
											tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
											obj2.wait(1)

											if part then
												part:Destroy()
											end
										end)

										if not flag4 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
											currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

											if math.floor(2 * math.pi / n7) <= currentIndex2 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
												voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
											end
										end

										obj2.wait(0.1)
										return
									end

									n15 = 0
									n13 = y2 + n15
									vector_2 = Vector3.new(n10, n13, n11)

									if arg2 ~= nil then
										if type(arg2) == "boolean" then
											if not flag3 then
												game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
											else
												voidwareInternal.Functions.ISEFunction(vector_2)
											end

											warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

											obj2.spawn(function()
												local part = Instance.new("Part")
												part.Shape = Enum.PartType.Ball
												part.Size = Vector3.new(3, 3, 3)
												part.Anchored = true
												part.CanCollide = false
												part.Material = Enum.Material.Neon
												part.Color = Color3.fromRGB(0, 255, 0)
												part.Transparency = 0.2
												part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
												part.Parent = workspace
												tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
												obj2.wait(1)

												if part then
													part:Destroy()
												end
											end)

											if not flag4 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
												currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

												if math.floor(2 * math.pi / n7) <= currentIndex2 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
													voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
												end
											end

											obj2.wait(0.1)
											return
										end

										if type(arg2) == "vector" then
											vector_2 = arg2

											if not flag3 then
												game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
											else
												voidwareInternal.Functions.ISEFunction(vector_2)
											end

											warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

											obj2.spawn(function()
												local part = Instance.new("Part")
												part.Shape = Enum.PartType.Ball
												part.Size = Vector3.new(3, 3, 3)
												part.Anchored = true
												part.CanCollide = false
												part.Material = Enum.Material.Neon
												part.Color = Color3.fromRGB(0, 255, 0)
												part.Transparency = 0.2
												part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
												part.Parent = workspace
												tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
												obj2.wait(1)

												if part then
													part:Destroy()
												end
											end)

											if not flag4 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
												currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

												if math.floor(2 * math.pi / n7) <= currentIndex2 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
													voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
												end
											end

											obj2.wait(0.1)
											return
										end

										if not flag3 then
											game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
										else
											voidwareInternal.Functions.ISEFunction(vector_2)
										end

										warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

										obj2.spawn(function()
											local part = Instance.new("Part")
											part.Shape = Enum.PartType.Ball
											part.Size = Vector3.new(3, 3, 3)
											part.Anchored = true
											part.CanCollide = false
											part.Material = Enum.Material.Neon
											part.Color = Color3.fromRGB(0, 255, 0)
											part.Transparency = 0.2
											part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
											part.Parent = workspace
											tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
											obj2.wait(1)

											if part then
												part:Destroy()
											end
										end)

										if not flag4 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
											currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

											if math.floor(2 * math.pi / n7) <= currentIndex2 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
												voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
											end
										end

										obj2.wait(0.1)
										return
									end

									if not flag3 then
										game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
									else
										voidwareInternal.Functions.ISEFunction(vector_2)
									end

									warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

									obj2.spawn(function()
										local part = Instance.new("Part")
										part.Shape = Enum.PartType.Ball
										part.Size = Vector3.new(3, 3, 3)
										part.Anchored = true
										part.CanCollide = false
										part.Material = Enum.Material.Neon
										part.Color = Color3.fromRGB(0, 255, 0)
										part.Transparency = 0.2
										part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
										part.Parent = workspace
										tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
										obj2.wait(1)

										if part then
											part:Destroy()
										end
									end)

									if not flag4 then
										voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
										currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

										if math.floor(2 * math.pi / n7) <= currentIndex2 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
											voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
										end
									end

									obj2.wait(0.1)
									return
								end

								vector_2 = localPlayer.Character.HumanoidRootPart.Position
								n10 = 1
								n13 = 1
								n11 = 1

								if arg2 ~= nil then
									if type(arg2) == "boolean" then
										if not flag3 then
											game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
										else
											voidwareInternal.Functions.ISEFunction(vector_2)
										end

										warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

										obj2.spawn(function()
											local part = Instance.new("Part")
											part.Shape = Enum.PartType.Ball
											part.Size = Vector3.new(3, 3, 3)
											part.Anchored = true
											part.CanCollide = false
											part.Material = Enum.Material.Neon
											part.Color = Color3.fromRGB(0, 255, 0)
											part.Transparency = 0.2
											part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
											part.Parent = workspace
											tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
											obj2.wait(1)

											if part then
												part:Destroy()
											end
										end)

										if not flag4 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
											currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

											if math.floor(2 * math.pi / n7) <= currentIndex2 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
												voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
											end
										end

										obj2.wait(0.1)
										return
									end

									if type(arg2) == "vector" then
										vector_2 = arg2

										if not flag3 then
											game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
										else
											voidwareInternal.Functions.ISEFunction(vector_2)
										end

										warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

										obj2.spawn(function()
											local part = Instance.new("Part")
											part.Shape = Enum.PartType.Ball
											part.Size = Vector3.new(3, 3, 3)
											part.Anchored = true
											part.CanCollide = false
											part.Material = Enum.Material.Neon
											part.Color = Color3.fromRGB(0, 255, 0)
											part.Transparency = 0.2
											part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
											part.Parent = workspace
											tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
											obj2.wait(1)

											if part then
												part:Destroy()
											end
										end)

										if not flag4 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
											currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

											if math.floor(2 * math.pi / n7) <= currentIndex2 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
												voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
											end
										end

										obj2.wait(0.1)
										return
									end

									if not flag3 then
										game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
									else
										voidwareInternal.Functions.ISEFunction(vector_2)
									end

									warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

									obj2.spawn(function()
										local part = Instance.new("Part")
										part.Shape = Enum.PartType.Ball
										part.Size = Vector3.new(3, 3, 3)
										part.Anchored = true
										part.CanCollide = false
										part.Material = Enum.Material.Neon
										part.Color = Color3.fromRGB(0, 255, 0)
										part.Transparency = 0.2
										part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
										part.Parent = workspace
										tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
										obj2.wait(1)

										if part then
											part:Destroy()
										end
									end)

									if not flag4 then
										voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
										currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

										if math.floor(2 * math.pi / n7) <= currentIndex2 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
											voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
										end
									end

									obj2.wait(0.1)
									return
								end

								if not flag3 then
									game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
								else
									voidwareInternal.Functions.ISEFunction(vector_2)
								end

								warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

								obj2.spawn(function()
									local part = Instance.new("Part")
									part.Shape = Enum.PartType.Ball
									part.Size = Vector3.new(3, 3, 3)
									part.Anchored = true
									part.CanCollide = false
									part.Material = Enum.Material.Neon
									part.Color = Color3.fromRGB(0, 255, 0)
									part.Transparency = 0.2
									part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
									part.Parent = workspace
									tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
									obj2.wait(1)

									if part then
										part:Destroy()
									end
								end)

								if not flag4 then
									voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
									currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

									if math.floor(2 * math.pi / n7) <= currentIndex2 then
										voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
										voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
									end
								end

								obj2.wait(0.1)
								return
							end

							voidwareInternal.Functions.Alert("Reached maximum radius for planting!", 5)
							return
						end

						n5 = tonumber(options.InitialRadius.Value)

						if n5 then
							value = options.AngleIncrement and options.AngleIncrement.Value

							if not value then
								n6 = 2
							else
								n6 = tonumber(options.AngleIncrement.Value) or 2
							end

							n7 = math.pi / 180 / n6
							n8 = n5 + 100
							tbl23 = { __index = task }

							obj2 = setmetatable({ wait = function()
							end }, tbl23)

							currentIndex = voidwareInternal.Temp.SaplingCache.CurrentIndex
							currentRadius = voidwareInternal.Temp.SaplingCache.CurrentRadius > 0 and voidwareInternal.Temp.SaplingCache.CurrentRadius or n5

							if not (n8 < currentRadius) then
								flag4 = arg2 and localPlayer.Character ~= nil

								if not flag4 then
									n9 = currentIndex * n7
									n10 = v11.X + currentRadius * math.cos(n9)
									n11 = v11.Z + currentRadius * math.sin(n9)
									y = v11.Y
									value2 = options.PlantHeight and options.PlantHeight.Value

									if not value2 then
										n12 = 0
										n13 = y + n12
										vector_2 = Vector3.new(n10, n13, n11)

										if arg2 ~= nil then
											if type(arg2) == "boolean" then
												if not flag3 then
													game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
												else
													voidwareInternal.Functions.ISEFunction(vector_2)
												end

												warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

												obj2.spawn(function()
													local part = Instance.new("Part")
													part.Shape = Enum.PartType.Ball
													part.Size = Vector3.new(3, 3, 3)
													part.Anchored = true
													part.CanCollide = false
													part.Material = Enum.Material.Neon
													part.Color = Color3.fromRGB(0, 255, 0)
													part.Transparency = 0.2
													part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
													part.Parent = workspace
													tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
													obj2.wait(1)

													if part then
														part:Destroy()
													end
												end)

												if not flag4 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
													currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

													if math.floor(2 * math.pi / n7) <= currentIndex2 then
														voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
														voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
													end
												end

												obj2.wait(0.1)
												return
											end

											if type(arg2) == "vector" then
												vector_2 = arg2

												if not flag3 then
													game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
												else
													voidwareInternal.Functions.ISEFunction(vector_2)
												end

												warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

												obj2.spawn(function()
													local part = Instance.new("Part")
													part.Shape = Enum.PartType.Ball
													part.Size = Vector3.new(3, 3, 3)
													part.Anchored = true
													part.CanCollide = false
													part.Material = Enum.Material.Neon
													part.Color = Color3.fromRGB(0, 255, 0)
													part.Transparency = 0.2
													part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
													part.Parent = workspace
													tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
													obj2.wait(1)

													if part then
														part:Destroy()
													end
												end)

												if not flag4 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
													currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

													if math.floor(2 * math.pi / n7) <= currentIndex2 then
														voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
														voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
													end
												end

												obj2.wait(0.1)
												return
											end

											if not flag3 then
												game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
											else
												voidwareInternal.Functions.ISEFunction(vector_2)
											end

											warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

											obj2.spawn(function()
												local part = Instance.new("Part")
												part.Shape = Enum.PartType.Ball
												part.Size = Vector3.new(3, 3, 3)
												part.Anchored = true
												part.CanCollide = false
												part.Material = Enum.Material.Neon
												part.Color = Color3.fromRGB(0, 255, 0)
												part.Transparency = 0.2
												part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
												part.Parent = workspace
												tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
												obj2.wait(1)

												if part then
													part:Destroy()
												end
											end)

											if not flag4 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
												currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

												if math.floor(2 * math.pi / n7) <= currentIndex2 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
													voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
												end
											end

											obj2.wait(0.1)
											return
										end

										if not flag3 then
											game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
										else
											voidwareInternal.Functions.ISEFunction(vector_2)
										end

										warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

										obj2.spawn(function()
											local part = Instance.new("Part")
											part.Shape = Enum.PartType.Ball
											part.Size = Vector3.new(3, 3, 3)
											part.Anchored = true
											part.CanCollide = false
											part.Material = Enum.Material.Neon
											part.Color = Color3.fromRGB(0, 255, 0)
											part.Transparency = 0.2
											part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
											part.Parent = workspace
											tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
											obj2.wait(1)

											if part then
												part:Destroy()
											end
										end)

										if not flag4 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
											currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

											if math.floor(2 * math.pi / n7) <= currentIndex2 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
												voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
											end
										end

										obj2.wait(0.1)
										return
									end

									n12 = tonumber(options.PlantHeight.Value)

									if n12 then
										n13 = y + n12
										vector_2 = Vector3.new(n10, n13, n11)

										if arg2 ~= nil then
											if type(arg2) == "boolean" then
												if not flag3 then
													game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
												else
													voidwareInternal.Functions.ISEFunction(vector_2)
												end

												warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

												obj2.spawn(function()
													local part = Instance.new("Part")
													part.Shape = Enum.PartType.Ball
													part.Size = Vector3.new(3, 3, 3)
													part.Anchored = true
													part.CanCollide = false
													part.Material = Enum.Material.Neon
													part.Color = Color3.fromRGB(0, 255, 0)
													part.Transparency = 0.2
													part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
													part.Parent = workspace
													tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
													obj2.wait(1)

													if part then
														part:Destroy()
													end
												end)

												if not flag4 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
													currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

													if math.floor(2 * math.pi / n7) <= currentIndex2 then
														voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
														voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
													end
												end

												obj2.wait(0.1)
												return
											end

											if type(arg2) == "vector" then
												vector_2 = arg2

												if not flag3 then
													game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
												else
													voidwareInternal.Functions.ISEFunction(vector_2)
												end

												warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

												obj2.spawn(function()
													local part = Instance.new("Part")
													part.Shape = Enum.PartType.Ball
													part.Size = Vector3.new(3, 3, 3)
													part.Anchored = true
													part.CanCollide = false
													part.Material = Enum.Material.Neon
													part.Color = Color3.fromRGB(0, 255, 0)
													part.Transparency = 0.2
													part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
													part.Parent = workspace
													tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
													obj2.wait(1)

													if part then
														part:Destroy()
													end
												end)

												if not flag4 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
													currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

													if math.floor(2 * math.pi / n7) <= currentIndex2 then
														voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
														voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
													end
												end

												obj2.wait(0.1)
												return
											end

											if not flag3 then
												game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
											else
												voidwareInternal.Functions.ISEFunction(vector_2)
											end

											warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

											obj2.spawn(function()
												local part = Instance.new("Part")
												part.Shape = Enum.PartType.Ball
												part.Size = Vector3.new(3, 3, 3)
												part.Anchored = true
												part.CanCollide = false
												part.Material = Enum.Material.Neon
												part.Color = Color3.fromRGB(0, 255, 0)
												part.Transparency = 0.2
												part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
												part.Parent = workspace
												tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
												obj2.wait(1)

												if part then
													part:Destroy()
												end
											end)

											if not flag4 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
												currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

												if math.floor(2 * math.pi / n7) <= currentIndex2 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
													voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
												end
											end

											obj2.wait(0.1)
											return
										end

										if not flag3 then
											game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
										else
											voidwareInternal.Functions.ISEFunction(vector_2)
										end

										warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

										obj2.spawn(function()
											local part = Instance.new("Part")
											part.Shape = Enum.PartType.Ball
											part.Size = Vector3.new(3, 3, 3)
											part.Anchored = true
											part.CanCollide = false
											part.Material = Enum.Material.Neon
											part.Color = Color3.fromRGB(0, 255, 0)
											part.Transparency = 0.2
											part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
											part.Parent = workspace
											tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
											obj2.wait(1)

											if part then
												part:Destroy()
											end
										end)

										if not flag4 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
											currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

											if math.floor(2 * math.pi / n7) <= currentIndex2 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
												voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
											end
										end

										obj2.wait(0.1)
										return
									end

									n12 = 0
									n13 = y + n12
									vector_2 = Vector3.new(n10, n13, n11)

									if arg2 ~= nil then
										if type(arg2) == "boolean" then
											if not flag3 then
												game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
											else
												voidwareInternal.Functions.ISEFunction(vector_2)
											end

											warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

											obj2.spawn(function()
												local part = Instance.new("Part")
												part.Shape = Enum.PartType.Ball
												part.Size = Vector3.new(3, 3, 3)
												part.Anchored = true
												part.CanCollide = false
												part.Material = Enum.Material.Neon
												part.Color = Color3.fromRGB(0, 255, 0)
												part.Transparency = 0.2
												part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
												part.Parent = workspace
												tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
												obj2.wait(1)

												if part then
													part:Destroy()
												end
											end)

											if not flag4 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
												currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

												if math.floor(2 * math.pi / n7) <= currentIndex2 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
													voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
												end
											end

											obj2.wait(0.1)
											return
										end

										if type(arg2) == "vector" then
											vector_2 = arg2

											if not flag3 then
												game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
											else
												voidwareInternal.Functions.ISEFunction(vector_2)
											end

											warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

											obj2.spawn(function()
												local part = Instance.new("Part")
												part.Shape = Enum.PartType.Ball
												part.Size = Vector3.new(3, 3, 3)
												part.Anchored = true
												part.CanCollide = false
												part.Material = Enum.Material.Neon
												part.Color = Color3.fromRGB(0, 255, 0)
												part.Transparency = 0.2
												part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
												part.Parent = workspace
												tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
												obj2.wait(1)

												if part then
													part:Destroy()
												end
											end)

											if not flag4 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
												currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

												if math.floor(2 * math.pi / n7) <= currentIndex2 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
													voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
												end
											end

											obj2.wait(0.1)
											return
										end

										if not flag3 then
											game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
										else
											voidwareInternal.Functions.ISEFunction(vector_2)
										end

										warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

										obj2.spawn(function()
											local part = Instance.new("Part")
											part.Shape = Enum.PartType.Ball
											part.Size = Vector3.new(3, 3, 3)
											part.Anchored = true
											part.CanCollide = false
											part.Material = Enum.Material.Neon
											part.Color = Color3.fromRGB(0, 255, 0)
											part.Transparency = 0.2
											part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
											part.Parent = workspace
											tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
											obj2.wait(1)

											if part then
												part:Destroy()
											end
										end)

										if not flag4 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
											currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

											if math.floor(2 * math.pi / n7) <= currentIndex2 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
												voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
											end
										end

										obj2.wait(0.1)
										return
									end

									if not flag3 then
										game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
									else
										voidwareInternal.Functions.ISEFunction(vector_2)
									end

									warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

									obj2.spawn(function()
										local part = Instance.new("Part")
										part.Shape = Enum.PartType.Ball
										part.Size = Vector3.new(3, 3, 3)
										part.Anchored = true
										part.CanCollide = false
										part.Material = Enum.Material.Neon
										part.Color = Color3.fromRGB(0, 255, 0)
										part.Transparency = 0.2
										part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
										part.Parent = workspace
										tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
										obj2.wait(1)

										if part then
											part:Destroy()
										end
									end)

									if not flag4 then
										voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
										currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

										if math.floor(2 * math.pi / n7) <= currentIndex2 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
											voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
										end
									end

									obj2.wait(0.1)
									return
								end

								flag4 = localPlayer.Character:FindFirstChild("Humanoid") and localPlayer.Character:FindFirstChild("Humanoid").Health > 0

								if not flag4 then
									n14 = currentIndex * n7
									n10 = v11.X + currentRadius * math.cos(n14)
									n11 = v11.Z + currentRadius * math.sin(n14)
									y2 = v11.Y
									value3 = options.PlantHeight and options.PlantHeight.Value

									if not value3 then
										n15 = 0
										n13 = y2 + n15
										vector_2 = Vector3.new(n10, n13, n11)

										if arg2 ~= nil then
											if type(arg2) == "boolean" then
												if not flag3 then
													game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
												else
													voidwareInternal.Functions.ISEFunction(vector_2)
												end

												warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

												obj2.spawn(function()
													local part = Instance.new("Part")
													part.Shape = Enum.PartType.Ball
													part.Size = Vector3.new(3, 3, 3)
													part.Anchored = true
													part.CanCollide = false
													part.Material = Enum.Material.Neon
													part.Color = Color3.fromRGB(0, 255, 0)
													part.Transparency = 0.2
													part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
													part.Parent = workspace
													tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
													obj2.wait(1)

													if part then
														part:Destroy()
													end
												end)

												if not flag4 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
													currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

													if math.floor(2 * math.pi / n7) <= currentIndex2 then
														voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
														voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
													end
												end

												obj2.wait(0.1)
												return
											end

											if type(arg2) == "vector" then
												vector_2 = arg2

												if not flag3 then
													game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
												else
													voidwareInternal.Functions.ISEFunction(vector_2)
												end

												warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

												obj2.spawn(function()
													local part = Instance.new("Part")
													part.Shape = Enum.PartType.Ball
													part.Size = Vector3.new(3, 3, 3)
													part.Anchored = true
													part.CanCollide = false
													part.Material = Enum.Material.Neon
													part.Color = Color3.fromRGB(0, 255, 0)
													part.Transparency = 0.2
													part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
													part.Parent = workspace
													tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
													obj2.wait(1)

													if part then
														part:Destroy()
													end
												end)

												if not flag4 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
													currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

													if math.floor(2 * math.pi / n7) <= currentIndex2 then
														voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
														voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
													end
												end

												obj2.wait(0.1)
												return
											end

											if not flag3 then
												game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
											else
												voidwareInternal.Functions.ISEFunction(vector_2)
											end

											warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

											obj2.spawn(function()
												local part = Instance.new("Part")
												part.Shape = Enum.PartType.Ball
												part.Size = Vector3.new(3, 3, 3)
												part.Anchored = true
												part.CanCollide = false
												part.Material = Enum.Material.Neon
												part.Color = Color3.fromRGB(0, 255, 0)
												part.Transparency = 0.2
												part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
												part.Parent = workspace
												tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
												obj2.wait(1)

												if part then
													part:Destroy()
												end
											end)

											if not flag4 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
												currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

												if math.floor(2 * math.pi / n7) <= currentIndex2 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
													voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
												end
											end

											obj2.wait(0.1)
											return
										end

										if not flag3 then
											game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
										else
											voidwareInternal.Functions.ISEFunction(vector_2)
										end

										warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

										obj2.spawn(function()
											local part = Instance.new("Part")
											part.Shape = Enum.PartType.Ball
											part.Size = Vector3.new(3, 3, 3)
											part.Anchored = true
											part.CanCollide = false
											part.Material = Enum.Material.Neon
											part.Color = Color3.fromRGB(0, 255, 0)
											part.Transparency = 0.2
											part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
											part.Parent = workspace
											tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
											obj2.wait(1)

											if part then
												part:Destroy()
											end
										end)

										if not flag4 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
											currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

											if math.floor(2 * math.pi / n7) <= currentIndex2 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
												voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
											end
										end

										obj2.wait(0.1)
										return
									end

									n15 = tonumber(options.PlantHeight.Value)

									if n15 then
										n13 = y2 + n15
										vector_2 = Vector3.new(n10, n13, n11)

										if arg2 ~= nil then
											if type(arg2) == "boolean" then
												if not flag3 then
													game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
												else
													voidwareInternal.Functions.ISEFunction(vector_2)
												end

												warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

												obj2.spawn(function()
													local part = Instance.new("Part")
													part.Shape = Enum.PartType.Ball
													part.Size = Vector3.new(3, 3, 3)
													part.Anchored = true
													part.CanCollide = false
													part.Material = Enum.Material.Neon
													part.Color = Color3.fromRGB(0, 255, 0)
													part.Transparency = 0.2
													part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
													part.Parent = workspace
													tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
													obj2.wait(1)

													if part then
														part:Destroy()
													end
												end)

												if not flag4 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
													currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

													if math.floor(2 * math.pi / n7) <= currentIndex2 then
														voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
														voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
													end
												end

												obj2.wait(0.1)
												return
											end

											if type(arg2) == "vector" then
												vector_2 = arg2

												if not flag3 then
													game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
												else
													voidwareInternal.Functions.ISEFunction(vector_2)
												end

												warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

												obj2.spawn(function()
													local part = Instance.new("Part")
													part.Shape = Enum.PartType.Ball
													part.Size = Vector3.new(3, 3, 3)
													part.Anchored = true
													part.CanCollide = false
													part.Material = Enum.Material.Neon
													part.Color = Color3.fromRGB(0, 255, 0)
													part.Transparency = 0.2
													part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
													part.Parent = workspace
													tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
													obj2.wait(1)

													if part then
														part:Destroy()
													end
												end)

												if not flag4 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
													currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

													if math.floor(2 * math.pi / n7) <= currentIndex2 then
														voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
														voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
													end
												end

												obj2.wait(0.1)
												return
											end

											if not flag3 then
												game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
											else
												voidwareInternal.Functions.ISEFunction(vector_2)
											end

											warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

											obj2.spawn(function()
												local part = Instance.new("Part")
												part.Shape = Enum.PartType.Ball
												part.Size = Vector3.new(3, 3, 3)
												part.Anchored = true
												part.CanCollide = false
												part.Material = Enum.Material.Neon
												part.Color = Color3.fromRGB(0, 255, 0)
												part.Transparency = 0.2
												part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
												part.Parent = workspace
												tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
												obj2.wait(1)

												if part then
													part:Destroy()
												end
											end)

											if not flag4 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
												currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

												if math.floor(2 * math.pi / n7) <= currentIndex2 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
													voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
												end
											end

											obj2.wait(0.1)
											return
										end

										if not flag3 then
											game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
										else
											voidwareInternal.Functions.ISEFunction(vector_2)
										end

										warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

										obj2.spawn(function()
											local part = Instance.new("Part")
											part.Shape = Enum.PartType.Ball
											part.Size = Vector3.new(3, 3, 3)
											part.Anchored = true
											part.CanCollide = false
											part.Material = Enum.Material.Neon
											part.Color = Color3.fromRGB(0, 255, 0)
											part.Transparency = 0.2
											part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
											part.Parent = workspace
											tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
											obj2.wait(1)

											if part then
												part:Destroy()
											end
										end)

										if not flag4 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
											currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

											if math.floor(2 * math.pi / n7) <= currentIndex2 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
												voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
											end
										end

										obj2.wait(0.1)
										return
									end

									n15 = 0
									n13 = y2 + n15
									vector_2 = Vector3.new(n10, n13, n11)

									if arg2 ~= nil then
										if type(arg2) == "boolean" then
											if not flag3 then
												game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
											else
												voidwareInternal.Functions.ISEFunction(vector_2)
											end

											warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

											obj2.spawn(function()
												local part = Instance.new("Part")
												part.Shape = Enum.PartType.Ball
												part.Size = Vector3.new(3, 3, 3)
												part.Anchored = true
												part.CanCollide = false
												part.Material = Enum.Material.Neon
												part.Color = Color3.fromRGB(0, 255, 0)
												part.Transparency = 0.2
												part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
												part.Parent = workspace
												tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
												obj2.wait(1)

												if part then
													part:Destroy()
												end
											end)

											if not flag4 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
												currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

												if math.floor(2 * math.pi / n7) <= currentIndex2 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
													voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
												end
											end

											obj2.wait(0.1)
											return
										end

										if type(arg2) == "vector" then
											vector_2 = arg2

											if not flag3 then
												game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
											else
												voidwareInternal.Functions.ISEFunction(vector_2)
											end

											warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

											obj2.spawn(function()
												local part = Instance.new("Part")
												part.Shape = Enum.PartType.Ball
												part.Size = Vector3.new(3, 3, 3)
												part.Anchored = true
												part.CanCollide = false
												part.Material = Enum.Material.Neon
												part.Color = Color3.fromRGB(0, 255, 0)
												part.Transparency = 0.2
												part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
												part.Parent = workspace
												tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
												obj2.wait(1)

												if part then
													part:Destroy()
												end
											end)

											if not flag4 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
												currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

												if math.floor(2 * math.pi / n7) <= currentIndex2 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
													voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
												end
											end

											obj2.wait(0.1)
											return
										end

										if not flag3 then
											game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
										else
											voidwareInternal.Functions.ISEFunction(vector_2)
										end

										warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

										obj2.spawn(function()
											local part = Instance.new("Part")
											part.Shape = Enum.PartType.Ball
											part.Size = Vector3.new(3, 3, 3)
											part.Anchored = true
											part.CanCollide = false
											part.Material = Enum.Material.Neon
											part.Color = Color3.fromRGB(0, 255, 0)
											part.Transparency = 0.2
											part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
											part.Parent = workspace
											tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
											obj2.wait(1)

											if part then
												part:Destroy()
											end
										end)

										if not flag4 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
											currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

											if math.floor(2 * math.pi / n7) <= currentIndex2 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
												voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
											end
										end

										obj2.wait(0.1)
										return
									end

									if not flag3 then
										game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
									else
										voidwareInternal.Functions.ISEFunction(vector_2)
									end

									warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

									obj2.spawn(function()
										local part = Instance.new("Part")
										part.Shape = Enum.PartType.Ball
										part.Size = Vector3.new(3, 3, 3)
										part.Anchored = true
										part.CanCollide = false
										part.Material = Enum.Material.Neon
										part.Color = Color3.fromRGB(0, 255, 0)
										part.Transparency = 0.2
										part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
										part.Parent = workspace
										tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
										obj2.wait(1)

										if part then
											part:Destroy()
										end
									end)

									if not flag4 then
										voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
										currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

										if math.floor(2 * math.pi / n7) <= currentIndex2 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
											voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
										end
									end

									obj2.wait(0.1)
									return
								end

								vector_2 = localPlayer.Character.HumanoidRootPart.Position
								n10 = 1
								n13 = 1
								n11 = 1

								if arg2 ~= nil then
									if type(arg2) == "boolean" then
										if not flag3 then
											game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
										else
											voidwareInternal.Functions.ISEFunction(vector_2)
										end

										warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

										obj2.spawn(function()
											local part = Instance.new("Part")
											part.Shape = Enum.PartType.Ball
											part.Size = Vector3.new(3, 3, 3)
											part.Anchored = true
											part.CanCollide = false
											part.Material = Enum.Material.Neon
											part.Color = Color3.fromRGB(0, 255, 0)
											part.Transparency = 0.2
											part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
											part.Parent = workspace
											tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
											obj2.wait(1)

											if part then
												part:Destroy()
											end
										end)

										if not flag4 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
											currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

											if math.floor(2 * math.pi / n7) <= currentIndex2 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
												voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
											end
										end

										obj2.wait(0.1)
										return
									end

									if type(arg2) == "vector" then
										vector_2 = arg2

										if not flag3 then
											game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
										else
											voidwareInternal.Functions.ISEFunction(vector_2)
										end

										warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

										obj2.spawn(function()
											local part = Instance.new("Part")
											part.Shape = Enum.PartType.Ball
											part.Size = Vector3.new(3, 3, 3)
											part.Anchored = true
											part.CanCollide = false
											part.Material = Enum.Material.Neon
											part.Color = Color3.fromRGB(0, 255, 0)
											part.Transparency = 0.2
											part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
											part.Parent = workspace
											tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
											obj2.wait(1)

											if part then
												part:Destroy()
											end
										end)

										if not flag4 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
											currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

											if math.floor(2 * math.pi / n7) <= currentIndex2 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
												voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
											end
										end

										obj2.wait(0.1)
										return
									end

									if not flag3 then
										game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
									else
										voidwareInternal.Functions.ISEFunction(vector_2)
									end

									warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

									obj2.spawn(function()
										local part = Instance.new("Part")
										part.Shape = Enum.PartType.Ball
										part.Size = Vector3.new(3, 3, 3)
										part.Anchored = true
										part.CanCollide = false
										part.Material = Enum.Material.Neon
										part.Color = Color3.fromRGB(0, 255, 0)
										part.Transparency = 0.2
										part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
										part.Parent = workspace
										tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
										obj2.wait(1)

										if part then
											part:Destroy()
										end
									end)

									if not flag4 then
										voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
										currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

										if math.floor(2 * math.pi / n7) <= currentIndex2 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
											voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
										end
									end

									obj2.wait(0.1)
									return
								end

								if not flag3 then
									game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
								else
									voidwareInternal.Functions.ISEFunction(vector_2)
								end

								warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

								obj2.spawn(function()
									local part = Instance.new("Part")
									part.Shape = Enum.PartType.Ball
									part.Size = Vector3.new(3, 3, 3)
									part.Anchored = true
									part.CanCollide = false
									part.Material = Enum.Material.Neon
									part.Color = Color3.fromRGB(0, 255, 0)
									part.Transparency = 0.2
									part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
									part.Parent = workspace
									tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
									obj2.wait(1)

									if part then
										part:Destroy()
									end
								end)

								if not flag4 then
									voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
									currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

									if math.floor(2 * math.pi / n7) <= currentIndex2 then
										voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
										voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
									end
								end

								obj2.wait(0.1)
								return
							end

							voidwareInternal.Functions.Alert("Reached maximum radius for planting!", 5)
							return
						end

						n5 = 130
						value = options.AngleIncrement and options.AngleIncrement.Value

						if not value then
							n6 = 2
						else
							n6 = tonumber(options.AngleIncrement.Value) or 2
						end

						n7 = math.pi / 180 / n6
						n8 = n5 + 100
						tbl23 = { __index = task }

						obj2 = setmetatable({ wait = function()
						end }, tbl23)

						currentIndex = voidwareInternal.Temp.SaplingCache.CurrentIndex
						currentRadius = voidwareInternal.Temp.SaplingCache.CurrentRadius > 0 and voidwareInternal.Temp.SaplingCache.CurrentRadius or n5

						if not (n8 < currentRadius) then
							flag4 = arg2 and localPlayer.Character ~= nil

							if not flag4 then
								n9 = currentIndex * n7
								n10 = v11.X + currentRadius * math.cos(n9)
								n11 = v11.Z + currentRadius * math.sin(n9)
								y = v11.Y
								value2 = options.PlantHeight and options.PlantHeight.Value

								if not value2 then
									n12 = 0
									n13 = y + n12
									vector_2 = Vector3.new(n10, n13, n11)

									if arg2 ~= nil then
										if type(arg2) == "boolean" then
											if not flag3 then
												game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
											else
												voidwareInternal.Functions.ISEFunction(vector_2)
											end

											warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

											obj2.spawn(function()
												local part = Instance.new("Part")
												part.Shape = Enum.PartType.Ball
												part.Size = Vector3.new(3, 3, 3)
												part.Anchored = true
												part.CanCollide = false
												part.Material = Enum.Material.Neon
												part.Color = Color3.fromRGB(0, 255, 0)
												part.Transparency = 0.2
												part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
												part.Parent = workspace
												tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
												obj2.wait(1)

												if part then
													part:Destroy()
												end
											end)

											if not flag4 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
												currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

												if math.floor(2 * math.pi / n7) <= currentIndex2 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
													voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
												end
											end

											obj2.wait(0.1)
											return
										end

										if type(arg2) == "vector" then
											vector_2 = arg2

											if not flag3 then
												game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
											else
												voidwareInternal.Functions.ISEFunction(vector_2)
											end

											warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

											obj2.spawn(function()
												local part = Instance.new("Part")
												part.Shape = Enum.PartType.Ball
												part.Size = Vector3.new(3, 3, 3)
												part.Anchored = true
												part.CanCollide = false
												part.Material = Enum.Material.Neon
												part.Color = Color3.fromRGB(0, 255, 0)
												part.Transparency = 0.2
												part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
												part.Parent = workspace
												tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
												obj2.wait(1)

												if part then
													part:Destroy()
												end
											end)

											if not flag4 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
												currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

												if math.floor(2 * math.pi / n7) <= currentIndex2 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
													voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
												end
											end

											obj2.wait(0.1)
											return
										end

										if not flag3 then
											game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
										else
											voidwareInternal.Functions.ISEFunction(vector_2)
										end

										warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

										obj2.spawn(function()
											local part = Instance.new("Part")
											part.Shape = Enum.PartType.Ball
											part.Size = Vector3.new(3, 3, 3)
											part.Anchored = true
											part.CanCollide = false
											part.Material = Enum.Material.Neon
											part.Color = Color3.fromRGB(0, 255, 0)
											part.Transparency = 0.2
											part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
											part.Parent = workspace
											tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
											obj2.wait(1)

											if part then
												part:Destroy()
											end
										end)

										if not flag4 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
											currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

											if math.floor(2 * math.pi / n7) <= currentIndex2 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
												voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
											end
										end

										obj2.wait(0.1)
										return
									end

									if not flag3 then
										game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
									else
										voidwareInternal.Functions.ISEFunction(vector_2)
									end

									warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

									obj2.spawn(function()
										local part = Instance.new("Part")
										part.Shape = Enum.PartType.Ball
										part.Size = Vector3.new(3, 3, 3)
										part.Anchored = true
										part.CanCollide = false
										part.Material = Enum.Material.Neon
										part.Color = Color3.fromRGB(0, 255, 0)
										part.Transparency = 0.2
										part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
										part.Parent = workspace
										tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
										obj2.wait(1)

										if part then
											part:Destroy()
										end
									end)

									if not flag4 then
										voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
										currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

										if math.floor(2 * math.pi / n7) <= currentIndex2 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
											voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
										end
									end

									obj2.wait(0.1)
									return
								end

								n12 = tonumber(options.PlantHeight.Value)

								if n12 then
									n13 = y + n12
									vector_2 = Vector3.new(n10, n13, n11)

									if arg2 ~= nil then
										if type(arg2) == "boolean" then
											if not flag3 then
												game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
											else
												voidwareInternal.Functions.ISEFunction(vector_2)
											end

											warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

											obj2.spawn(function()
												local part = Instance.new("Part")
												part.Shape = Enum.PartType.Ball
												part.Size = Vector3.new(3, 3, 3)
												part.Anchored = true
												part.CanCollide = false
												part.Material = Enum.Material.Neon
												part.Color = Color3.fromRGB(0, 255, 0)
												part.Transparency = 0.2
												part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
												part.Parent = workspace
												tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
												obj2.wait(1)

												if part then
													part:Destroy()
												end
											end)

											if not flag4 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
												currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

												if math.floor(2 * math.pi / n7) <= currentIndex2 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
													voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
												end
											end

											obj2.wait(0.1)
											return
										end

										if type(arg2) == "vector" then
											vector_2 = arg2

											if not flag3 then
												game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
											else
												voidwareInternal.Functions.ISEFunction(vector_2)
											end

											warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

											obj2.spawn(function()
												local part = Instance.new("Part")
												part.Shape = Enum.PartType.Ball
												part.Size = Vector3.new(3, 3, 3)
												part.Anchored = true
												part.CanCollide = false
												part.Material = Enum.Material.Neon
												part.Color = Color3.fromRGB(0, 255, 0)
												part.Transparency = 0.2
												part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
												part.Parent = workspace
												tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
												obj2.wait(1)

												if part then
													part:Destroy()
												end
											end)

											if not flag4 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
												currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

												if math.floor(2 * math.pi / n7) <= currentIndex2 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
													voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
												end
											end

											obj2.wait(0.1)
											return
										end

										if not flag3 then
											game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
										else
											voidwareInternal.Functions.ISEFunction(vector_2)
										end

										warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

										obj2.spawn(function()
											local part = Instance.new("Part")
											part.Shape = Enum.PartType.Ball
											part.Size = Vector3.new(3, 3, 3)
											part.Anchored = true
											part.CanCollide = false
											part.Material = Enum.Material.Neon
											part.Color = Color3.fromRGB(0, 255, 0)
											part.Transparency = 0.2
											part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
											part.Parent = workspace
											tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
											obj2.wait(1)

											if part then
												part:Destroy()
											end
										end)

										if not flag4 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
											currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

											if math.floor(2 * math.pi / n7) <= currentIndex2 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
												voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
											end
										end

										obj2.wait(0.1)
										return
									end

									if not flag3 then
										game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
									else
										voidwareInternal.Functions.ISEFunction(vector_2)
									end

									warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

									obj2.spawn(function()
										local part = Instance.new("Part")
										part.Shape = Enum.PartType.Ball
										part.Size = Vector3.new(3, 3, 3)
										part.Anchored = true
										part.CanCollide = false
										part.Material = Enum.Material.Neon
										part.Color = Color3.fromRGB(0, 255, 0)
										part.Transparency = 0.2
										part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
										part.Parent = workspace
										tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
										obj2.wait(1)

										if part then
											part:Destroy()
										end
									end)

									if not flag4 then
										voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
										currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

										if math.floor(2 * math.pi / n7) <= currentIndex2 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
											voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
										end
									end

									obj2.wait(0.1)
									return
								end

								n12 = 0
								n13 = y + n12
								vector_2 = Vector3.new(n10, n13, n11)

								if arg2 ~= nil then
									if type(arg2) == "boolean" then
										if not flag3 then
											game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
										else
											voidwareInternal.Functions.ISEFunction(vector_2)
										end

										warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

										obj2.spawn(function()
											local part = Instance.new("Part")
											part.Shape = Enum.PartType.Ball
											part.Size = Vector3.new(3, 3, 3)
											part.Anchored = true
											part.CanCollide = false
											part.Material = Enum.Material.Neon
											part.Color = Color3.fromRGB(0, 255, 0)
											part.Transparency = 0.2
											part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
											part.Parent = workspace
											tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
											obj2.wait(1)

											if part then
												part:Destroy()
											end
										end)

										if not flag4 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
											currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

											if math.floor(2 * math.pi / n7) <= currentIndex2 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
												voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
											end
										end

										obj2.wait(0.1)
										return
									end

									if type(arg2) == "vector" then
										vector_2 = arg2

										if not flag3 then
											game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
										else
											voidwareInternal.Functions.ISEFunction(vector_2)
										end

										warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

										obj2.spawn(function()
											local part = Instance.new("Part")
											part.Shape = Enum.PartType.Ball
											part.Size = Vector3.new(3, 3, 3)
											part.Anchored = true
											part.CanCollide = false
											part.Material = Enum.Material.Neon
											part.Color = Color3.fromRGB(0, 255, 0)
											part.Transparency = 0.2
											part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
											part.Parent = workspace
											tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
											obj2.wait(1)

											if part then
												part:Destroy()
											end
										end)

										if not flag4 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
											currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

											if math.floor(2 * math.pi / n7) <= currentIndex2 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
												voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
											end
										end

										obj2.wait(0.1)
										return
									end

									if not flag3 then
										game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
									else
										voidwareInternal.Functions.ISEFunction(vector_2)
									end

									warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

									obj2.spawn(function()
										local part = Instance.new("Part")
										part.Shape = Enum.PartType.Ball
										part.Size = Vector3.new(3, 3, 3)
										part.Anchored = true
										part.CanCollide = false
										part.Material = Enum.Material.Neon
										part.Color = Color3.fromRGB(0, 255, 0)
										part.Transparency = 0.2
										part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
										part.Parent = workspace
										tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
										obj2.wait(1)

										if part then
											part:Destroy()
										end
									end)

									if not flag4 then
										voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
										currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

										if math.floor(2 * math.pi / n7) <= currentIndex2 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
											voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
										end
									end

									obj2.wait(0.1)
									return
								end

								if not flag3 then
									game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
								else
									voidwareInternal.Functions.ISEFunction(vector_2)
								end

								warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

								obj2.spawn(function()
									local part = Instance.new("Part")
									part.Shape = Enum.PartType.Ball
									part.Size = Vector3.new(3, 3, 3)
									part.Anchored = true
									part.CanCollide = false
									part.Material = Enum.Material.Neon
									part.Color = Color3.fromRGB(0, 255, 0)
									part.Transparency = 0.2
									part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
									part.Parent = workspace
									tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
									obj2.wait(1)

									if part then
										part:Destroy()
									end
								end)

								if not flag4 then
									voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
									currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

									if math.floor(2 * math.pi / n7) <= currentIndex2 then
										voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
										voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
									end
								end

								obj2.wait(0.1)
								return
							end

							flag4 = localPlayer.Character:FindFirstChild("Humanoid") and localPlayer.Character:FindFirstChild("Humanoid").Health > 0

							if not flag4 then
								n14 = currentIndex * n7
								n10 = v11.X + currentRadius * math.cos(n14)
								n11 = v11.Z + currentRadius * math.sin(n14)
								y2 = v11.Y
								value3 = options.PlantHeight and options.PlantHeight.Value

								if not value3 then
									n15 = 0
									n13 = y2 + n15
									vector_2 = Vector3.new(n10, n13, n11)

									if arg2 ~= nil then
										if type(arg2) == "boolean" then
											if not flag3 then
												game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
											else
												voidwareInternal.Functions.ISEFunction(vector_2)
											end

											warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

											obj2.spawn(function()
												local part = Instance.new("Part")
												part.Shape = Enum.PartType.Ball
												part.Size = Vector3.new(3, 3, 3)
												part.Anchored = true
												part.CanCollide = false
												part.Material = Enum.Material.Neon
												part.Color = Color3.fromRGB(0, 255, 0)
												part.Transparency = 0.2
												part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
												part.Parent = workspace
												tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
												obj2.wait(1)

												if part then
													part:Destroy()
												end
											end)

											if not flag4 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
												currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

												if math.floor(2 * math.pi / n7) <= currentIndex2 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
													voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
												end
											end

											obj2.wait(0.1)
											return
										end

										if type(arg2) == "vector" then
											vector_2 = arg2

											if not flag3 then
												game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
											else
												voidwareInternal.Functions.ISEFunction(vector_2)
											end

											warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

											obj2.spawn(function()
												local part = Instance.new("Part")
												part.Shape = Enum.PartType.Ball
												part.Size = Vector3.new(3, 3, 3)
												part.Anchored = true
												part.CanCollide = false
												part.Material = Enum.Material.Neon
												part.Color = Color3.fromRGB(0, 255, 0)
												part.Transparency = 0.2
												part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
												part.Parent = workspace
												tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
												obj2.wait(1)

												if part then
													part:Destroy()
												end
											end)

											if not flag4 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
												currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

												if math.floor(2 * math.pi / n7) <= currentIndex2 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
													voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
												end
											end

											obj2.wait(0.1)
											return
										end

										if not flag3 then
											game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
										else
											voidwareInternal.Functions.ISEFunction(vector_2)
										end

										warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

										obj2.spawn(function()
											local part = Instance.new("Part")
											part.Shape = Enum.PartType.Ball
											part.Size = Vector3.new(3, 3, 3)
											part.Anchored = true
											part.CanCollide = false
											part.Material = Enum.Material.Neon
											part.Color = Color3.fromRGB(0, 255, 0)
											part.Transparency = 0.2
											part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
											part.Parent = workspace
											tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
											obj2.wait(1)

											if part then
												part:Destroy()
											end
										end)

										if not flag4 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
											currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

											if math.floor(2 * math.pi / n7) <= currentIndex2 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
												voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
											end
										end

										obj2.wait(0.1)
										return
									end

									if not flag3 then
										game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
									else
										voidwareInternal.Functions.ISEFunction(vector_2)
									end

									warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

									obj2.spawn(function()
										local part = Instance.new("Part")
										part.Shape = Enum.PartType.Ball
										part.Size = Vector3.new(3, 3, 3)
										part.Anchored = true
										part.CanCollide = false
										part.Material = Enum.Material.Neon
										part.Color = Color3.fromRGB(0, 255, 0)
										part.Transparency = 0.2
										part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
										part.Parent = workspace
										tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
										obj2.wait(1)

										if part then
											part:Destroy()
										end
									end)

									if not flag4 then
										voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
										currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

										if math.floor(2 * math.pi / n7) <= currentIndex2 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
											voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
										end
									end

									obj2.wait(0.1)
									return
								end

								n15 = tonumber(options.PlantHeight.Value)

								if n15 then
									n13 = y2 + n15
									vector_2 = Vector3.new(n10, n13, n11)

									if arg2 ~= nil then
										if type(arg2) == "boolean" then
											if not flag3 then
												game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
											else
												voidwareInternal.Functions.ISEFunction(vector_2)
											end

											warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

											obj2.spawn(function()
												local part = Instance.new("Part")
												part.Shape = Enum.PartType.Ball
												part.Size = Vector3.new(3, 3, 3)
												part.Anchored = true
												part.CanCollide = false
												part.Material = Enum.Material.Neon
												part.Color = Color3.fromRGB(0, 255, 0)
												part.Transparency = 0.2
												part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
												part.Parent = workspace
												tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
												obj2.wait(1)

												if part then
													part:Destroy()
												end
											end)

											if not flag4 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
												currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

												if math.floor(2 * math.pi / n7) <= currentIndex2 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
													voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
												end
											end

											obj2.wait(0.1)
											return
										end

										if type(arg2) == "vector" then
											vector_2 = arg2

											if not flag3 then
												game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
											else
												voidwareInternal.Functions.ISEFunction(vector_2)
											end

											warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

											obj2.spawn(function()
												local part = Instance.new("Part")
												part.Shape = Enum.PartType.Ball
												part.Size = Vector3.new(3, 3, 3)
												part.Anchored = true
												part.CanCollide = false
												part.Material = Enum.Material.Neon
												part.Color = Color3.fromRGB(0, 255, 0)
												part.Transparency = 0.2
												part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
												part.Parent = workspace
												tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
												obj2.wait(1)

												if part then
													part:Destroy()
												end
											end)

											if not flag4 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
												currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

												if math.floor(2 * math.pi / n7) <= currentIndex2 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
													voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
												end
											end

											obj2.wait(0.1)
											return
										end

										if not flag3 then
											game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
										else
											voidwareInternal.Functions.ISEFunction(vector_2)
										end

										warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

										obj2.spawn(function()
											local part = Instance.new("Part")
											part.Shape = Enum.PartType.Ball
											part.Size = Vector3.new(3, 3, 3)
											part.Anchored = true
											part.CanCollide = false
											part.Material = Enum.Material.Neon
											part.Color = Color3.fromRGB(0, 255, 0)
											part.Transparency = 0.2
											part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
											part.Parent = workspace
											tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
											obj2.wait(1)

											if part then
												part:Destroy()
											end
										end)

										if not flag4 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
											currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

											if math.floor(2 * math.pi / n7) <= currentIndex2 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
												voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
											end
										end

										obj2.wait(0.1)
										return
									end

									if not flag3 then
										game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
									else
										voidwareInternal.Functions.ISEFunction(vector_2)
									end

									warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

									obj2.spawn(function()
										local part = Instance.new("Part")
										part.Shape = Enum.PartType.Ball
										part.Size = Vector3.new(3, 3, 3)
										part.Anchored = true
										part.CanCollide = false
										part.Material = Enum.Material.Neon
										part.Color = Color3.fromRGB(0, 255, 0)
										part.Transparency = 0.2
										part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
										part.Parent = workspace
										tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
										obj2.wait(1)

										if part then
											part:Destroy()
										end
									end)

									if not flag4 then
										voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
										currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

										if math.floor(2 * math.pi / n7) <= currentIndex2 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
											voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
										end
									end

									obj2.wait(0.1)
									return
								end

								n15 = 0
								n13 = y2 + n15
								vector_2 = Vector3.new(n10, n13, n11)

								if arg2 ~= nil then
									if type(arg2) == "boolean" then
										if not flag3 then
											game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
										else
											voidwareInternal.Functions.ISEFunction(vector_2)
										end

										warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

										obj2.spawn(function()
											local part = Instance.new("Part")
											part.Shape = Enum.PartType.Ball
											part.Size = Vector3.new(3, 3, 3)
											part.Anchored = true
											part.CanCollide = false
											part.Material = Enum.Material.Neon
											part.Color = Color3.fromRGB(0, 255, 0)
											part.Transparency = 0.2
											part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
											part.Parent = workspace
											tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
											obj2.wait(1)

											if part then
												part:Destroy()
											end
										end)

										if not flag4 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
											currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

											if math.floor(2 * math.pi / n7) <= currentIndex2 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
												voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
											end
										end

										obj2.wait(0.1)
										return
									end

									if type(arg2) == "vector" then
										vector_2 = arg2

										if not flag3 then
											game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
										else
											voidwareInternal.Functions.ISEFunction(vector_2)
										end

										warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

										obj2.spawn(function()
											local part = Instance.new("Part")
											part.Shape = Enum.PartType.Ball
											part.Size = Vector3.new(3, 3, 3)
											part.Anchored = true
											part.CanCollide = false
											part.Material = Enum.Material.Neon
											part.Color = Color3.fromRGB(0, 255, 0)
											part.Transparency = 0.2
											part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
											part.Parent = workspace
											tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
											obj2.wait(1)

											if part then
												part:Destroy()
											end
										end)

										if not flag4 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
											currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

											if math.floor(2 * math.pi / n7) <= currentIndex2 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
												voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
											end
										end

										obj2.wait(0.1)
										return
									end

									if not flag3 then
										game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
									else
										voidwareInternal.Functions.ISEFunction(vector_2)
									end

									warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

									obj2.spawn(function()
										local part = Instance.new("Part")
										part.Shape = Enum.PartType.Ball
										part.Size = Vector3.new(3, 3, 3)
										part.Anchored = true
										part.CanCollide = false
										part.Material = Enum.Material.Neon
										part.Color = Color3.fromRGB(0, 255, 0)
										part.Transparency = 0.2
										part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
										part.Parent = workspace
										tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
										obj2.wait(1)

										if part then
											part:Destroy()
										end
									end)

									if not flag4 then
										voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
										currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

										if math.floor(2 * math.pi / n7) <= currentIndex2 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
											voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
										end
									end

									obj2.wait(0.1)
									return
								end

								if not flag3 then
									game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
								else
									voidwareInternal.Functions.ISEFunction(vector_2)
								end

								warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

								obj2.spawn(function()
									local part = Instance.new("Part")
									part.Shape = Enum.PartType.Ball
									part.Size = Vector3.new(3, 3, 3)
									part.Anchored = true
									part.CanCollide = false
									part.Material = Enum.Material.Neon
									part.Color = Color3.fromRGB(0, 255, 0)
									part.Transparency = 0.2
									part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
									part.Parent = workspace
									tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
									obj2.wait(1)

									if part then
										part:Destroy()
									end
								end)

								if not flag4 then
									voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
									currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

									if math.floor(2 * math.pi / n7) <= currentIndex2 then
										voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
										voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
									end
								end

								obj2.wait(0.1)
								return
							end

							vector_2 = localPlayer.Character.HumanoidRootPart.Position
							n10 = 1
							n13 = 1
							n11 = 1

							if arg2 ~= nil then
								if type(arg2) == "boolean" then
									if not flag3 then
										game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
									else
										voidwareInternal.Functions.ISEFunction(vector_2)
									end

									warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

									obj2.spawn(function()
										local part = Instance.new("Part")
										part.Shape = Enum.PartType.Ball
										part.Size = Vector3.new(3, 3, 3)
										part.Anchored = true
										part.CanCollide = false
										part.Material = Enum.Material.Neon
										part.Color = Color3.fromRGB(0, 255, 0)
										part.Transparency = 0.2
										part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
										part.Parent = workspace
										tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
										obj2.wait(1)

										if part then
											part:Destroy()
										end
									end)

									if not flag4 then
										voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
										currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

										if math.floor(2 * math.pi / n7) <= currentIndex2 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
											voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
										end
									end

									obj2.wait(0.1)
									return
								end

								if type(arg2) == "vector" then
									vector_2 = arg2

									if not flag3 then
										game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
									else
										voidwareInternal.Functions.ISEFunction(vector_2)
									end

									warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

									obj2.spawn(function()
										local part = Instance.new("Part")
										part.Shape = Enum.PartType.Ball
										part.Size = Vector3.new(3, 3, 3)
										part.Anchored = true
										part.CanCollide = false
										part.Material = Enum.Material.Neon
										part.Color = Color3.fromRGB(0, 255, 0)
										part.Transparency = 0.2
										part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
										part.Parent = workspace
										tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
										obj2.wait(1)

										if part then
											part:Destroy()
										end
									end)

									if not flag4 then
										voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
										currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

										if math.floor(2 * math.pi / n7) <= currentIndex2 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
											voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
										end
									end

									obj2.wait(0.1)
									return
								end

								if not flag3 then
									game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
								else
									voidwareInternal.Functions.ISEFunction(vector_2)
								end

								warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

								obj2.spawn(function()
									local part = Instance.new("Part")
									part.Shape = Enum.PartType.Ball
									part.Size = Vector3.new(3, 3, 3)
									part.Anchored = true
									part.CanCollide = false
									part.Material = Enum.Material.Neon
									part.Color = Color3.fromRGB(0, 255, 0)
									part.Transparency = 0.2
									part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
									part.Parent = workspace
									tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
									obj2.wait(1)

									if part then
										part:Destroy()
									end
								end)

								if not flag4 then
									voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
									currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

									if math.floor(2 * math.pi / n7) <= currentIndex2 then
										voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
										voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
									end
								end

								obj2.wait(0.1)
								return
							end

							if not flag3 then
								game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
							else
								voidwareInternal.Functions.ISEFunction(vector_2)
							end

							warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

							obj2.spawn(function()
								local part = Instance.new("Part")
								part.Shape = Enum.PartType.Ball
								part.Size = Vector3.new(3, 3, 3)
								part.Anchored = true
								part.CanCollide = false
								part.Material = Enum.Material.Neon
								part.Color = Color3.fromRGB(0, 255, 0)
								part.Transparency = 0.2
								part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
								part.Parent = workspace
								tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
								obj2.wait(1)

								if part then
									part:Destroy()
								end
							end)

							if not flag4 then
								voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
								currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

								if math.floor(2 * math.pi / n7) <= currentIndex2 then
									voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
									voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
								end
							end

							obj2.wait(0.1)
							return
						end

						voidwareInternal.Functions.Alert("Reached maximum radius for planting!", 5)
						return
					end
				elseif arg and arg.Parent and arg.PrimaryPart and arg.Name == "Sapling" and arg.ClassName == "Model" then
					if not (options.InitialRadius and options.InitialRadius.Value) then
						n5 = 130
					else
						n5 = tonumber(options.InitialRadius.Value)

						if not n5 then
							n5 = 130
							value = options.AngleIncrement and options.AngleIncrement.Value

							if not value then
								n6 = 2
							else
								n6 = tonumber(options.AngleIncrement.Value) or 2
							end

							n7 = math.pi / 180 / n6
							n8 = n5 + 100
							tbl23 = { __index = task }

							obj2 = setmetatable({ wait = function()
							end }, tbl23)

							currentIndex = voidwareInternal.Temp.SaplingCache.CurrentIndex
							currentRadius = voidwareInternal.Temp.SaplingCache.CurrentRadius > 0 and voidwareInternal.Temp.SaplingCache.CurrentRadius or n5

							if not (n8 < currentRadius) then
								flag4 = arg2 and localPlayer.Character ~= nil

								if not flag4 then
									n9 = currentIndex * n7
									n10 = v11.X + currentRadius * math.cos(n9)
									n11 = v11.Z + currentRadius * math.sin(n9)
									y = v11.Y
									value2 = options.PlantHeight and options.PlantHeight.Value

									if not value2 then
										n12 = 0
										n13 = y + n12
										vector_2 = Vector3.new(n10, n13, n11)

										if arg2 ~= nil then
											if type(arg2) == "boolean" then
												if not flag3 then
													game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
												else
													voidwareInternal.Functions.ISEFunction(vector_2)
												end

												warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

												obj2.spawn(function()
													local part = Instance.new("Part")
													part.Shape = Enum.PartType.Ball
													part.Size = Vector3.new(3, 3, 3)
													part.Anchored = true
													part.CanCollide = false
													part.Material = Enum.Material.Neon
													part.Color = Color3.fromRGB(0, 255, 0)
													part.Transparency = 0.2
													part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
													part.Parent = workspace
													tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
													obj2.wait(1)

													if part then
														part:Destroy()
													end
												end)

												if not flag4 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
													currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

													if math.floor(2 * math.pi / n7) <= currentIndex2 then
														voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
														voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
													end
												end

												obj2.wait(0.1)
												return
											end

											if type(arg2) == "vector" then
												vector_2 = arg2

												if not flag3 then
													game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
												else
													voidwareInternal.Functions.ISEFunction(vector_2)
												end

												warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

												obj2.spawn(function()
													local part = Instance.new("Part")
													part.Shape = Enum.PartType.Ball
													part.Size = Vector3.new(3, 3, 3)
													part.Anchored = true
													part.CanCollide = false
													part.Material = Enum.Material.Neon
													part.Color = Color3.fromRGB(0, 255, 0)
													part.Transparency = 0.2
													part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
													part.Parent = workspace
													tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
													obj2.wait(1)

													if part then
														part:Destroy()
													end
												end)

												if not flag4 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
													currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

													if math.floor(2 * math.pi / n7) <= currentIndex2 then
														voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
														voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
													end
												end

												obj2.wait(0.1)
												return
											end

											if not flag3 then
												game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
											else
												voidwareInternal.Functions.ISEFunction(vector_2)
											end

											warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

											obj2.spawn(function()
												local part = Instance.new("Part")
												part.Shape = Enum.PartType.Ball
												part.Size = Vector3.new(3, 3, 3)
												part.Anchored = true
												part.CanCollide = false
												part.Material = Enum.Material.Neon
												part.Color = Color3.fromRGB(0, 255, 0)
												part.Transparency = 0.2
												part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
												part.Parent = workspace
												tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
												obj2.wait(1)

												if part then
													part:Destroy()
												end
											end)

											if not flag4 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
												currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

												if math.floor(2 * math.pi / n7) <= currentIndex2 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
													voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
												end
											end

											obj2.wait(0.1)
											return
										end

										if not flag3 then
											game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
										else
											voidwareInternal.Functions.ISEFunction(vector_2)
										end

										warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

										obj2.spawn(function()
											local part = Instance.new("Part")
											part.Shape = Enum.PartType.Ball
											part.Size = Vector3.new(3, 3, 3)
											part.Anchored = true
											part.CanCollide = false
											part.Material = Enum.Material.Neon
											part.Color = Color3.fromRGB(0, 255, 0)
											part.Transparency = 0.2
											part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
											part.Parent = workspace
											tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
											obj2.wait(1)

											if part then
												part:Destroy()
											end
										end)

										if not flag4 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
											currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

											if math.floor(2 * math.pi / n7) <= currentIndex2 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
												voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
											end
										end

										obj2.wait(0.1)
										return
									end

									n12 = tonumber(options.PlantHeight.Value)

									if n12 then
										n13 = y + n12
										vector_2 = Vector3.new(n10, n13, n11)

										if arg2 ~= nil then
											if type(arg2) == "boolean" then
												if not flag3 then
													game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
												else
													voidwareInternal.Functions.ISEFunction(vector_2)
												end

												warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

												obj2.spawn(function()
													local part = Instance.new("Part")
													part.Shape = Enum.PartType.Ball
													part.Size = Vector3.new(3, 3, 3)
													part.Anchored = true
													part.CanCollide = false
													part.Material = Enum.Material.Neon
													part.Color = Color3.fromRGB(0, 255, 0)
													part.Transparency = 0.2
													part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
													part.Parent = workspace
													tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
													obj2.wait(1)

													if part then
														part:Destroy()
													end
												end)

												if not flag4 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
													currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

													if math.floor(2 * math.pi / n7) <= currentIndex2 then
														voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
														voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
													end
												end

												obj2.wait(0.1)
												return
											end

											if type(arg2) == "vector" then
												vector_2 = arg2

												if not flag3 then
													game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
												else
													voidwareInternal.Functions.ISEFunction(vector_2)
												end

												warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

												obj2.spawn(function()
													local part = Instance.new("Part")
													part.Shape = Enum.PartType.Ball
													part.Size = Vector3.new(3, 3, 3)
													part.Anchored = true
													part.CanCollide = false
													part.Material = Enum.Material.Neon
													part.Color = Color3.fromRGB(0, 255, 0)
													part.Transparency = 0.2
													part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
													part.Parent = workspace
													tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
													obj2.wait(1)

													if part then
														part:Destroy()
													end
												end)

												if not flag4 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
													currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

													if math.floor(2 * math.pi / n7) <= currentIndex2 then
														voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
														voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
													end
												end

												obj2.wait(0.1)
												return
											end

											if not flag3 then
												game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
											else
												voidwareInternal.Functions.ISEFunction(vector_2)
											end

											warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

											obj2.spawn(function()
												local part = Instance.new("Part")
												part.Shape = Enum.PartType.Ball
												part.Size = Vector3.new(3, 3, 3)
												part.Anchored = true
												part.CanCollide = false
												part.Material = Enum.Material.Neon
												part.Color = Color3.fromRGB(0, 255, 0)
												part.Transparency = 0.2
												part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
												part.Parent = workspace
												tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
												obj2.wait(1)

												if part then
													part:Destroy()
												end
											end)

											if not flag4 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
												currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

												if math.floor(2 * math.pi / n7) <= currentIndex2 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
													voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
												end
											end

											obj2.wait(0.1)
											return
										end

										if not flag3 then
											game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
										else
											voidwareInternal.Functions.ISEFunction(vector_2)
										end

										warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

										obj2.spawn(function()
											local part = Instance.new("Part")
											part.Shape = Enum.PartType.Ball
											part.Size = Vector3.new(3, 3, 3)
											part.Anchored = true
											part.CanCollide = false
											part.Material = Enum.Material.Neon
											part.Color = Color3.fromRGB(0, 255, 0)
											part.Transparency = 0.2
											part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
											part.Parent = workspace
											tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
											obj2.wait(1)

											if part then
												part:Destroy()
											end
										end)

										if not flag4 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
											currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

											if math.floor(2 * math.pi / n7) <= currentIndex2 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
												voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
											end
										end

										obj2.wait(0.1)
										return
									end

									n12 = 0
									n13 = y + n12
									vector_2 = Vector3.new(n10, n13, n11)

									if arg2 ~= nil then
										if type(arg2) == "boolean" then
											if not flag3 then
												game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
											else
												voidwareInternal.Functions.ISEFunction(vector_2)
											end

											warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

											obj2.spawn(function()
												local part = Instance.new("Part")
												part.Shape = Enum.PartType.Ball
												part.Size = Vector3.new(3, 3, 3)
												part.Anchored = true
												part.CanCollide = false
												part.Material = Enum.Material.Neon
												part.Color = Color3.fromRGB(0, 255, 0)
												part.Transparency = 0.2
												part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
												part.Parent = workspace
												tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
												obj2.wait(1)

												if part then
													part:Destroy()
												end
											end)

											if not flag4 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
												currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

												if math.floor(2 * math.pi / n7) <= currentIndex2 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
													voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
												end
											end

											obj2.wait(0.1)
											return
										end

										if type(arg2) == "vector" then
											vector_2 = arg2

											if not flag3 then
												game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
											else
												voidwareInternal.Functions.ISEFunction(vector_2)
											end

											warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

											obj2.spawn(function()
												local part = Instance.new("Part")
												part.Shape = Enum.PartType.Ball
												part.Size = Vector3.new(3, 3, 3)
												part.Anchored = true
												part.CanCollide = false
												part.Material = Enum.Material.Neon
												part.Color = Color3.fromRGB(0, 255, 0)
												part.Transparency = 0.2
												part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
												part.Parent = workspace
												tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
												obj2.wait(1)

												if part then
													part:Destroy()
												end
											end)

											if not flag4 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
												currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

												if math.floor(2 * math.pi / n7) <= currentIndex2 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
													voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
												end
											end

											obj2.wait(0.1)
											return
										end

										if not flag3 then
											game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
										else
											voidwareInternal.Functions.ISEFunction(vector_2)
										end

										warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

										obj2.spawn(function()
											local part = Instance.new("Part")
											part.Shape = Enum.PartType.Ball
											part.Size = Vector3.new(3, 3, 3)
											part.Anchored = true
											part.CanCollide = false
											part.Material = Enum.Material.Neon
											part.Color = Color3.fromRGB(0, 255, 0)
											part.Transparency = 0.2
											part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
											part.Parent = workspace
											tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
											obj2.wait(1)

											if part then
												part:Destroy()
											end
										end)

										if not flag4 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
											currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

											if math.floor(2 * math.pi / n7) <= currentIndex2 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
												voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
											end
										end

										obj2.wait(0.1)
										return
									end

									if not flag3 then
										game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
									else
										voidwareInternal.Functions.ISEFunction(vector_2)
									end

									warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

									obj2.spawn(function()
										local part = Instance.new("Part")
										part.Shape = Enum.PartType.Ball
										part.Size = Vector3.new(3, 3, 3)
										part.Anchored = true
										part.CanCollide = false
										part.Material = Enum.Material.Neon
										part.Color = Color3.fromRGB(0, 255, 0)
										part.Transparency = 0.2
										part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
										part.Parent = workspace
										tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
										obj2.wait(1)

										if part then
											part:Destroy()
										end
									end)

									if not flag4 then
										voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
										currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

										if math.floor(2 * math.pi / n7) <= currentIndex2 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
											voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
										end
									end

									obj2.wait(0.1)
									return
								end

								flag4 = localPlayer.Character:FindFirstChild("Humanoid") and localPlayer.Character:FindFirstChild("Humanoid").Health > 0

								if not flag4 then
									n14 = currentIndex * n7
									n10 = v11.X + currentRadius * math.cos(n14)
									n11 = v11.Z + currentRadius * math.sin(n14)
									y2 = v11.Y
									value3 = options.PlantHeight and options.PlantHeight.Value

									if not value3 then
										n15 = 0
										n13 = y2 + n15
										vector_2 = Vector3.new(n10, n13, n11)

										if arg2 ~= nil then
											if type(arg2) == "boolean" then
												if not flag3 then
													game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
												else
													voidwareInternal.Functions.ISEFunction(vector_2)
												end

												warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

												obj2.spawn(function()
													local part = Instance.new("Part")
													part.Shape = Enum.PartType.Ball
													part.Size = Vector3.new(3, 3, 3)
													part.Anchored = true
													part.CanCollide = false
													part.Material = Enum.Material.Neon
													part.Color = Color3.fromRGB(0, 255, 0)
													part.Transparency = 0.2
													part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
													part.Parent = workspace
													tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
													obj2.wait(1)

													if part then
														part:Destroy()
													end
												end)

												if not flag4 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
													currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

													if math.floor(2 * math.pi / n7) <= currentIndex2 then
														voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
														voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
													end
												end

												obj2.wait(0.1)
												return
											end

											if type(arg2) == "vector" then
												vector_2 = arg2

												if not flag3 then
													game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
												else
													voidwareInternal.Functions.ISEFunction(vector_2)
												end

												warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

												obj2.spawn(function()
													local part = Instance.new("Part")
													part.Shape = Enum.PartType.Ball
													part.Size = Vector3.new(3, 3, 3)
													part.Anchored = true
													part.CanCollide = false
													part.Material = Enum.Material.Neon
													part.Color = Color3.fromRGB(0, 255, 0)
													part.Transparency = 0.2
													part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
													part.Parent = workspace
													tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
													obj2.wait(1)

													if part then
														part:Destroy()
													end
												end)

												if not flag4 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
													currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

													if math.floor(2 * math.pi / n7) <= currentIndex2 then
														voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
														voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
													end
												end

												obj2.wait(0.1)
												return
											end

											if not flag3 then
												game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
											else
												voidwareInternal.Functions.ISEFunction(vector_2)
											end

											warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

											obj2.spawn(function()
												local part = Instance.new("Part")
												part.Shape = Enum.PartType.Ball
												part.Size = Vector3.new(3, 3, 3)
												part.Anchored = true
												part.CanCollide = false
												part.Material = Enum.Material.Neon
												part.Color = Color3.fromRGB(0, 255, 0)
												part.Transparency = 0.2
												part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
												part.Parent = workspace
												tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
												obj2.wait(1)

												if part then
													part:Destroy()
												end
											end)

											if not flag4 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
												currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

												if math.floor(2 * math.pi / n7) <= currentIndex2 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
													voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
												end
											end

											obj2.wait(0.1)
											return
										end

										if not flag3 then
											game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
										else
											voidwareInternal.Functions.ISEFunction(vector_2)
										end

										warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

										obj2.spawn(function()
											local part = Instance.new("Part")
											part.Shape = Enum.PartType.Ball
											part.Size = Vector3.new(3, 3, 3)
											part.Anchored = true
											part.CanCollide = false
											part.Material = Enum.Material.Neon
											part.Color = Color3.fromRGB(0, 255, 0)
											part.Transparency = 0.2
											part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
											part.Parent = workspace
											tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
											obj2.wait(1)

											if part then
												part:Destroy()
											end
										end)

										if not flag4 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
											currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

											if math.floor(2 * math.pi / n7) <= currentIndex2 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
												voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
											end
										end

										obj2.wait(0.1)
										return
									end

									n15 = tonumber(options.PlantHeight.Value)

									if n15 then
										n13 = y2 + n15
										vector_2 = Vector3.new(n10, n13, n11)

										if arg2 ~= nil then
											if type(arg2) == "boolean" then
												if not flag3 then
													game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
												else
													voidwareInternal.Functions.ISEFunction(vector_2)
												end

												warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

												obj2.spawn(function()
													local part = Instance.new("Part")
													part.Shape = Enum.PartType.Ball
													part.Size = Vector3.new(3, 3, 3)
													part.Anchored = true
													part.CanCollide = false
													part.Material = Enum.Material.Neon
													part.Color = Color3.fromRGB(0, 255, 0)
													part.Transparency = 0.2
													part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
													part.Parent = workspace
													tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
													obj2.wait(1)

													if part then
														part:Destroy()
													end
												end)

												if not flag4 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
													currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

													if math.floor(2 * math.pi / n7) <= currentIndex2 then
														voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
														voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
													end
												end

												obj2.wait(0.1)
												return
											end

											if type(arg2) == "vector" then
												vector_2 = arg2

												if not flag3 then
													game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
												else
													voidwareInternal.Functions.ISEFunction(vector_2)
												end

												warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

												obj2.spawn(function()
													local part = Instance.new("Part")
													part.Shape = Enum.PartType.Ball
													part.Size = Vector3.new(3, 3, 3)
													part.Anchored = true
													part.CanCollide = false
													part.Material = Enum.Material.Neon
													part.Color = Color3.fromRGB(0, 255, 0)
													part.Transparency = 0.2
													part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
													part.Parent = workspace
													tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
													obj2.wait(1)

													if part then
														part:Destroy()
													end
												end)

												if not flag4 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
													currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

													if math.floor(2 * math.pi / n7) <= currentIndex2 then
														voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
														voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
													end
												end

												obj2.wait(0.1)
												return
											end

											if not flag3 then
												game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
											else
												voidwareInternal.Functions.ISEFunction(vector_2)
											end

											warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

											obj2.spawn(function()
												local part = Instance.new("Part")
												part.Shape = Enum.PartType.Ball
												part.Size = Vector3.new(3, 3, 3)
												part.Anchored = true
												part.CanCollide = false
												part.Material = Enum.Material.Neon
												part.Color = Color3.fromRGB(0, 255, 0)
												part.Transparency = 0.2
												part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
												part.Parent = workspace
												tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
												obj2.wait(1)

												if part then
													part:Destroy()
												end
											end)

											if not flag4 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
												currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

												if math.floor(2 * math.pi / n7) <= currentIndex2 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
													voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
												end
											end

											obj2.wait(0.1)
											return
										end

										if not flag3 then
											game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
										else
											voidwareInternal.Functions.ISEFunction(vector_2)
										end

										warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

										obj2.spawn(function()
											local part = Instance.new("Part")
											part.Shape = Enum.PartType.Ball
											part.Size = Vector3.new(3, 3, 3)
											part.Anchored = true
											part.CanCollide = false
											part.Material = Enum.Material.Neon
											part.Color = Color3.fromRGB(0, 255, 0)
											part.Transparency = 0.2
											part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
											part.Parent = workspace
											tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
											obj2.wait(1)

											if part then
												part:Destroy()
											end
										end)

										if not flag4 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
											currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

											if math.floor(2 * math.pi / n7) <= currentIndex2 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
												voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
											end
										end

										obj2.wait(0.1)
										return
									end

									n15 = 0
									n13 = y2 + n15
									vector_2 = Vector3.new(n10, n13, n11)

									if arg2 ~= nil then
										if type(arg2) == "boolean" then
											if not flag3 then
												game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
											else
												voidwareInternal.Functions.ISEFunction(vector_2)
											end

											warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

											obj2.spawn(function()
												local part = Instance.new("Part")
												part.Shape = Enum.PartType.Ball
												part.Size = Vector3.new(3, 3, 3)
												part.Anchored = true
												part.CanCollide = false
												part.Material = Enum.Material.Neon
												part.Color = Color3.fromRGB(0, 255, 0)
												part.Transparency = 0.2
												part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
												part.Parent = workspace
												tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
												obj2.wait(1)

												if part then
													part:Destroy()
												end
											end)

											if not flag4 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
												currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

												if math.floor(2 * math.pi / n7) <= currentIndex2 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
													voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
												end
											end

											obj2.wait(0.1)
											return
										end

										if type(arg2) == "vector" then
											vector_2 = arg2

											if not flag3 then
												game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
											else
												voidwareInternal.Functions.ISEFunction(vector_2)
											end

											warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

											obj2.spawn(function()
												local part = Instance.new("Part")
												part.Shape = Enum.PartType.Ball
												part.Size = Vector3.new(3, 3, 3)
												part.Anchored = true
												part.CanCollide = false
												part.Material = Enum.Material.Neon
												part.Color = Color3.fromRGB(0, 255, 0)
												part.Transparency = 0.2
												part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
												part.Parent = workspace
												tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
												obj2.wait(1)

												if part then
													part:Destroy()
												end
											end)

											if not flag4 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
												currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

												if math.floor(2 * math.pi / n7) <= currentIndex2 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
													voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
												end
											end

											obj2.wait(0.1)
											return
										end

										if not flag3 then
											game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
										else
											voidwareInternal.Functions.ISEFunction(vector_2)
										end

										warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

										obj2.spawn(function()
											local part = Instance.new("Part")
											part.Shape = Enum.PartType.Ball
											part.Size = Vector3.new(3, 3, 3)
											part.Anchored = true
											part.CanCollide = false
											part.Material = Enum.Material.Neon
											part.Color = Color3.fromRGB(0, 255, 0)
											part.Transparency = 0.2
											part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
											part.Parent = workspace
											tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
											obj2.wait(1)

											if part then
												part:Destroy()
											end
										end)

										if not flag4 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
											currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

											if math.floor(2 * math.pi / n7) <= currentIndex2 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
												voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
											end
										end

										obj2.wait(0.1)
										return
									end

									if not flag3 then
										game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
									else
										voidwareInternal.Functions.ISEFunction(vector_2)
									end

									warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

									obj2.spawn(function()
										local part = Instance.new("Part")
										part.Shape = Enum.PartType.Ball
										part.Size = Vector3.new(3, 3, 3)
										part.Anchored = true
										part.CanCollide = false
										part.Material = Enum.Material.Neon
										part.Color = Color3.fromRGB(0, 255, 0)
										part.Transparency = 0.2
										part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
										part.Parent = workspace
										tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
										obj2.wait(1)

										if part then
											part:Destroy()
										end
									end)

									if not flag4 then
										voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
										currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

										if math.floor(2 * math.pi / n7) <= currentIndex2 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
											voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
										end
									end

									obj2.wait(0.1)
									return
								end

								vector_2 = localPlayer.Character.HumanoidRootPart.Position
								n10 = 1
								n13 = 1
								n11 = 1

								if arg2 ~= nil then
									if type(arg2) == "boolean" then
										if not flag3 then
											game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
										else
											voidwareInternal.Functions.ISEFunction(vector_2)
										end

										warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

										obj2.spawn(function()
											local part = Instance.new("Part")
											part.Shape = Enum.PartType.Ball
											part.Size = Vector3.new(3, 3, 3)
											part.Anchored = true
											part.CanCollide = false
											part.Material = Enum.Material.Neon
											part.Color = Color3.fromRGB(0, 255, 0)
											part.Transparency = 0.2
											part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
											part.Parent = workspace
											tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
											obj2.wait(1)

											if part then
												part:Destroy()
											end
										end)

										if not flag4 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
											currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

											if math.floor(2 * math.pi / n7) <= currentIndex2 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
												voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
											end
										end

										obj2.wait(0.1)
										return
									end

									if type(arg2) == "vector" then
										vector_2 = arg2

										if not flag3 then
											game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
										else
											voidwareInternal.Functions.ISEFunction(vector_2)
										end

										warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

										obj2.spawn(function()
											local part = Instance.new("Part")
											part.Shape = Enum.PartType.Ball
											part.Size = Vector3.new(3, 3, 3)
											part.Anchored = true
											part.CanCollide = false
											part.Material = Enum.Material.Neon
											part.Color = Color3.fromRGB(0, 255, 0)
											part.Transparency = 0.2
											part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
											part.Parent = workspace
											tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
											obj2.wait(1)

											if part then
												part:Destroy()
											end
										end)

										if not flag4 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
											currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

											if math.floor(2 * math.pi / n7) <= currentIndex2 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
												voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
											end
										end

										obj2.wait(0.1)
										return
									end

									if not flag3 then
										game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
									else
										voidwareInternal.Functions.ISEFunction(vector_2)
									end

									warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

									obj2.spawn(function()
										local part = Instance.new("Part")
										part.Shape = Enum.PartType.Ball
										part.Size = Vector3.new(3, 3, 3)
										part.Anchored = true
										part.CanCollide = false
										part.Material = Enum.Material.Neon
										part.Color = Color3.fromRGB(0, 255, 0)
										part.Transparency = 0.2
										part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
										part.Parent = workspace
										tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
										obj2.wait(1)

										if part then
											part:Destroy()
										end
									end)

									if not flag4 then
										voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
										currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

										if math.floor(2 * math.pi / n7) <= currentIndex2 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
											voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
										end
									end

									obj2.wait(0.1)
									return
								end

								if not flag3 then
									game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
								else
									voidwareInternal.Functions.ISEFunction(vector_2)
								end

								warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

								obj2.spawn(function()
									local part = Instance.new("Part")
									part.Shape = Enum.PartType.Ball
									part.Size = Vector3.new(3, 3, 3)
									part.Anchored = true
									part.CanCollide = false
									part.Material = Enum.Material.Neon
									part.Color = Color3.fromRGB(0, 255, 0)
									part.Transparency = 0.2
									part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
									part.Parent = workspace
									tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
									obj2.wait(1)

									if part then
										part:Destroy()
									end
								end)

								if not flag4 then
									voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
									currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

									if math.floor(2 * math.pi / n7) <= currentIndex2 then
										voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
										voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
									end
								end

								obj2.wait(0.1)
								return
							end

							voidwareInternal.Functions.Alert("Reached maximum radius for planting!", 5)
							return
						end
					end

					if not (options.AngleIncrement and options.AngleIncrement.Value) then
						n6 = 2
					else
						n6 = tonumber(options.AngleIncrement.Value) or 2
					end

					n7 = math.pi / 180 / n6
					n8 = n5 + 100
					tbl23 = { __index = task }

					obj2 = setmetatable({ wait = function()
					end }, tbl23)

					currentIndex = voidwareInternal.Temp.SaplingCache.CurrentIndex
					currentRadius = voidwareInternal.Temp.SaplingCache.CurrentRadius > 0 and voidwareInternal.Temp.SaplingCache.CurrentRadius or n5

					if not (n8 < currentRadius) then
						flag4 = arg2 and localPlayer.Character ~= nil

						if not flag4 then
							n9 = currentIndex * n7
							n10 = v11.X + currentRadius * math.cos(n9)
							n11 = v11.Z + currentRadius * math.sin(n9)
							y = v11.Y

							if not (options.PlantHeight and options.PlantHeight.Value) then
								n12 = 0
							else
								n12 = tonumber(options.PlantHeight.Value)

								if not n12 then
									n12 = 0
									n13 = y + n12
									vector_2 = Vector3.new(n10, n13, n11)

									if arg2 ~= nil then
										if type(arg2) == "boolean" then
											if not flag3 then
												game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
											else
												voidwareInternal.Functions.ISEFunction(vector_2)
											end

											warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

											obj2.spawn(function()
												local part = Instance.new("Part")
												part.Shape = Enum.PartType.Ball
												part.Size = Vector3.new(3, 3, 3)
												part.Anchored = true
												part.CanCollide = false
												part.Material = Enum.Material.Neon
												part.Color = Color3.fromRGB(0, 255, 0)
												part.Transparency = 0.2
												part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
												part.Parent = workspace
												tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
												obj2.wait(1)

												if part then
													part:Destroy()
												end
											end)

											if not flag4 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
												currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

												if math.floor(2 * math.pi / n7) <= currentIndex2 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
													voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
												end
											end

											obj2.wait(0.1)
											return
										end

										if type(arg2) == "vector" then
											vector_2 = arg2

											if not flag3 then
												game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
											else
												voidwareInternal.Functions.ISEFunction(vector_2)
											end

											warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

											obj2.spawn(function()
												local part = Instance.new("Part")
												part.Shape = Enum.PartType.Ball
												part.Size = Vector3.new(3, 3, 3)
												part.Anchored = true
												part.CanCollide = false
												part.Material = Enum.Material.Neon
												part.Color = Color3.fromRGB(0, 255, 0)
												part.Transparency = 0.2
												part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
												part.Parent = workspace
												tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
												obj2.wait(1)

												if part then
													part:Destroy()
												end
											end)

											if not flag4 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
												currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

												if math.floor(2 * math.pi / n7) <= currentIndex2 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
													voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
												end
											end

											obj2.wait(0.1)
											return
										end

										if not flag3 then
											game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
										else
											voidwareInternal.Functions.ISEFunction(vector_2)
										end

										warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

										obj2.spawn(function()
											local part = Instance.new("Part")
											part.Shape = Enum.PartType.Ball
											part.Size = Vector3.new(3, 3, 3)
											part.Anchored = true
											part.CanCollide = false
											part.Material = Enum.Material.Neon
											part.Color = Color3.fromRGB(0, 255, 0)
											part.Transparency = 0.2
											part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
											part.Parent = workspace
											tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
											obj2.wait(1)

											if part then
												part:Destroy()
											end
										end)

										if not flag4 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
											currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

											if math.floor(2 * math.pi / n7) <= currentIndex2 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
												voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
											end
										end

										obj2.wait(0.1)
										return
									end

									if not flag3 then
										game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
									else
										voidwareInternal.Functions.ISEFunction(vector_2)
									end

									warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

									obj2.spawn(function()
										local part = Instance.new("Part")
										part.Shape = Enum.PartType.Ball
										part.Size = Vector3.new(3, 3, 3)
										part.Anchored = true
										part.CanCollide = false
										part.Material = Enum.Material.Neon
										part.Color = Color3.fromRGB(0, 255, 0)
										part.Transparency = 0.2
										part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
										part.Parent = workspace
										tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
										obj2.wait(1)

										if part then
											part:Destroy()
										end
									end)

									if not flag4 then
										voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
										currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

										if math.floor(2 * math.pi / n7) <= currentIndex2 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
											voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
										end
									end

									obj2.wait(0.1)
									return
								end
							end

							n13 = y + n12
							vector_2 = Vector3.new(n10, n13, n11)

							if arg2 ~= nil then
								if type(arg2) == "boolean" then
									if not flag3 then
										game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
									else
										voidwareInternal.Functions.ISEFunction(vector_2)
									end

									warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

									obj2.spawn(function()
										local part = Instance.new("Part")
										part.Shape = Enum.PartType.Ball
										part.Size = Vector3.new(3, 3, 3)
										part.Anchored = true
										part.CanCollide = false
										part.Material = Enum.Material.Neon
										part.Color = Color3.fromRGB(0, 255, 0)
										part.Transparency = 0.2
										part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
										part.Parent = workspace
										tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
										obj2.wait(1)

										if part then
											part:Destroy()
										end
									end)

									if not flag4 then
										voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
										currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

										if math.floor(2 * math.pi / n7) <= currentIndex2 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
											voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
										end
									end

									obj2.wait(0.1)
									return
								end

								if type(arg2) == "vector" then
									vector_2 = arg2

									if not flag3 then
										game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
									else
										voidwareInternal.Functions.ISEFunction(vector_2)
									end

									warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

									obj2.spawn(function()
										local part = Instance.new("Part")
										part.Shape = Enum.PartType.Ball
										part.Size = Vector3.new(3, 3, 3)
										part.Anchored = true
										part.CanCollide = false
										part.Material = Enum.Material.Neon
										part.Color = Color3.fromRGB(0, 255, 0)
										part.Transparency = 0.2
										part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
										part.Parent = workspace
										tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
										obj2.wait(1)

										if part then
											part:Destroy()
										end
									end)

									if not flag4 then
										voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
										currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

										if math.floor(2 * math.pi / n7) <= currentIndex2 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
											voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
										end
									end

									obj2.wait(0.1)
									return
								end

								if not flag3 then
									game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
								else
									voidwareInternal.Functions.ISEFunction(vector_2)
								end

								warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

								obj2.spawn(function()
									local part = Instance.new("Part")
									part.Shape = Enum.PartType.Ball
									part.Size = Vector3.new(3, 3, 3)
									part.Anchored = true
									part.CanCollide = false
									part.Material = Enum.Material.Neon
									part.Color = Color3.fromRGB(0, 255, 0)
									part.Transparency = 0.2
									part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
									part.Parent = workspace
									tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
									obj2.wait(1)

									if part then
										part:Destroy()
									end
								end)

								if not flag4 then
									voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
									currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

									if math.floor(2 * math.pi / n7) <= currentIndex2 then
										voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
										voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
									end
								end

								obj2.wait(0.1)
								return
							end
						else
							flag4 = localPlayer.Character:FindFirstChild("Humanoid") and localPlayer.Character:FindFirstChild("Humanoid").Health > 0

							if not flag4 then
								n14 = currentIndex * n7
								n10 = v11.X + currentRadius * math.cos(n14)
								n11 = v11.Z + currentRadius * math.sin(n14)
								y2 = v11.Y

								if not (options.PlantHeight and options.PlantHeight.Value) then
									n15 = 0
								else
									n15 = tonumber(options.PlantHeight.Value)

									if not n15 then
										n15 = 0
										n13 = y2 + n15
										vector_2 = Vector3.new(n10, n13, n11)

										if arg2 ~= nil then
											if type(arg2) == "boolean" then
												if not flag3 then
													game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
												else
													voidwareInternal.Functions.ISEFunction(vector_2)
												end

												warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

												obj2.spawn(function()
													local part = Instance.new("Part")
													part.Shape = Enum.PartType.Ball
													part.Size = Vector3.new(3, 3, 3)
													part.Anchored = true
													part.CanCollide = false
													part.Material = Enum.Material.Neon
													part.Color = Color3.fromRGB(0, 255, 0)
													part.Transparency = 0.2
													part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
													part.Parent = workspace
													tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
													obj2.wait(1)

													if part then
														part:Destroy()
													end
												end)

												if not flag4 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
													currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

													if math.floor(2 * math.pi / n7) <= currentIndex2 then
														voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
														voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
													end
												end

												obj2.wait(0.1)
												return
											end

											if type(arg2) == "vector" then
												vector_2 = arg2

												if not flag3 then
													game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
												else
													voidwareInternal.Functions.ISEFunction(vector_2)
												end

												warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

												obj2.spawn(function()
													local part = Instance.new("Part")
													part.Shape = Enum.PartType.Ball
													part.Size = Vector3.new(3, 3, 3)
													part.Anchored = true
													part.CanCollide = false
													part.Material = Enum.Material.Neon
													part.Color = Color3.fromRGB(0, 255, 0)
													part.Transparency = 0.2
													part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
													part.Parent = workspace
													tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
													obj2.wait(1)

													if part then
														part:Destroy()
													end
												end)

												if not flag4 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
													currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

													if math.floor(2 * math.pi / n7) <= currentIndex2 then
														voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
														voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
													end
												end

												obj2.wait(0.1)
												return
											end

											if not flag3 then
												game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
											else
												voidwareInternal.Functions.ISEFunction(vector_2)
											end

											warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

											obj2.spawn(function()
												local part = Instance.new("Part")
												part.Shape = Enum.PartType.Ball
												part.Size = Vector3.new(3, 3, 3)
												part.Anchored = true
												part.CanCollide = false
												part.Material = Enum.Material.Neon
												part.Color = Color3.fromRGB(0, 255, 0)
												part.Transparency = 0.2
												part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
												part.Parent = workspace
												tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
												obj2.wait(1)

												if part then
													part:Destroy()
												end
											end)

											if not flag4 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
												currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

												if math.floor(2 * math.pi / n7) <= currentIndex2 then
													voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
													voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
												end
											end

											obj2.wait(0.1)
											return
										end

										if not flag3 then
											game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
										else
											voidwareInternal.Functions.ISEFunction(vector_2)
										end

										warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

										obj2.spawn(function()
											local part = Instance.new("Part")
											part.Shape = Enum.PartType.Ball
											part.Size = Vector3.new(3, 3, 3)
											part.Anchored = true
											part.CanCollide = false
											part.Material = Enum.Material.Neon
											part.Color = Color3.fromRGB(0, 255, 0)
											part.Transparency = 0.2
											part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
											part.Parent = workspace
											tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
											obj2.wait(1)

											if part then
												part:Destroy()
											end
										end)

										if not flag4 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
											currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

											if math.floor(2 * math.pi / n7) <= currentIndex2 then
												voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
												voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
											end
										end

										obj2.wait(0.1)
										return
									end
								end

								n13 = y2 + n15
								vector_2 = Vector3.new(n10, n13, n11)
							else
								vector_2 = localPlayer.Character.HumanoidRootPart.Position
								n10 = 1
								n13 = 1
								n11 = 1
							end

							if arg2 ~= nil and type(arg2) ~= "boolean" then
								if type(arg2) ~= "vector" then
									if not flag3 then
										game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
									else
										voidwareInternal.Functions.ISEFunction(vector_2)
									end

									warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

									obj2.spawn(function()
										local part = Instance.new("Part")
										part.Shape = Enum.PartType.Ball
										part.Size = Vector3.new(3, 3, 3)
										part.Anchored = true
										part.CanCollide = false
										part.Material = Enum.Material.Neon
										part.Color = Color3.fromRGB(0, 255, 0)
										part.Transparency = 0.2
										part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
										part.Parent = workspace
										tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
										obj2.wait(1)

										if part then
											part:Destroy()
										end
									end)

									if not flag4 then
										voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
										currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

										if math.floor(2 * math.pi / n7) <= currentIndex2 then
											voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
											voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
										end
									end

									obj2.wait(0.1)
									return
								end

								vector_2 = arg2
							end
						end

						if not flag3 then
							game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({ arg, vector_2 }))
						else
							voidwareInternal.Functions.ISEFunction(vector_2)
						end

						warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n10, n13, n11), 3)

						obj2.spawn(function()
							local part = Instance.new("Part")
							part.Shape = Enum.PartType.Ball
							part.Size = Vector3.new(3, 3, 3)
							part.Anchored = true
							part.CanCollide = false
							part.Material = Enum.Material.Neon
							part.Color = Color3.fromRGB(0, 255, 0)
							part.Transparency = 0.2
							part.CFrame = CFrame.new(vector_2 + Vector3.new(0, 2, 0))
							part.Parent = workspace
							tbl22:Tween(part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 })
							obj2.wait(1)

							if part then
								part:Destroy()
							end
						end)

						if not flag4 then
							voidwareInternal.Temp.SaplingCache.CurrentIndex = currentIndex + 1
							currentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

							if math.floor(2 * math.pi / n7) <= currentIndex2 then
								voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
								voidwareInternal.Temp.SaplingCache.CurrentRadius = currentRadius + 10
							end
						end

						obj2.wait(0.1)
						return
					end

					voidwareInternal.Functions.Alert("Reached maximum radius for planting!", 5)
					return
				end

				voidwareInternal.Functions.Alert("Invalid sapling provided!", 5)
				return
			end

			voidwareInternal.Functions.Alert("AlecCircle has no parts to determine center!", 5)
			return
		end

		voidwareInternal.Functions.Alert("AlecCircle not found!", 5)
	end

	voidwareInternal.Functions.PlantSaplingsSpiral = luraph_undecrypted_function
	local fn6 = nil

	PickupFlowers = function(arg)
		pickup = function(arg2)
			return tbl19.CheckCollectCurrency(arg2)
		end

		local primaryPartCFrame = localPlayer.Character:GetPrimaryPartCFrame()
		local flag3 = true
		voidwareInternal.Functions.ToggleNoclip(false)

		local v11 = voidwareInternal.Functions.CreateStopButton(function(arg2)
			flag3 = false

			if arg2 and arg ~= nil and toggles[arg] ~= nil then
				arg = toggles[arg]
				arg:SetValue(false)
			end
		end)

		fn6 = function()
			flag3 = false
			v11:Clean()
			voidwareInternal.Functions.ToggleNoclip(false)
			localPlayer.Character:PivotTo(primaryPartCFrame + Vector3.new(0, 5, 0))
			fn6 = nil
		end

		for _, value in pairs(voidwareInternal.Flowers) do
			if flag3 then
				if value.PrimaryPart then
					localPlayer.Character:PivotTo(value:GetPrimaryPartCFrame())
					pickup(value)
				end

				continue
			end

			break
		end

		v11:Clean()
		voidwareInternal.Functions.ToggleNoclip(false)
		localPlayer.Character:PivotTo(primaryPartCFrame + Vector3.new(0, 5, 0))
		fn6 = nil
	end

	local fn7 = nil

	CollectGoldStacks = function(arg)
		pickup = function(arg2)
			return tbl19.CheckCollectCurrency(arg2)
		end

		local primaryPartCFrame = localPlayer.Character:GetPrimaryPartCFrame()
		local flag3 = true
		voidwareInternal.Functions.ToggleNoclip(false)

		local v11 = voidwareInternal.Functions.CreateStopButton(function(arg2)
			flag3 = false

			if arg2 and arg ~= nil and toggles[arg] ~= nil then
				arg = toggles[arg]
				arg:SetValue(false)
			end
		end)

		fn7 = function()
			flag3 = false
			v11:Clean()
			voidwareInternal.Functions.ToggleNoclip(false)
			localPlayer.Character:PivotTo(primaryPartCFrame + Vector3.new(0, 5, 0))
			fn7 = nil
		end

		for _, value in pairs(voidwareInternal.CoinStacks) do
			if value.PrimaryPart then
				localPlayer.Character:PivotTo(value:GetPrimaryPartCFrame())
				pickup(value)
			end
		end

		v11:Clean()
		voidwareInternal.Functions.ToggleNoclip(false)
		localPlayer.Character:PivotTo(primaryPartCFrame + Vector3.new(0, 5, 0))
		fn7 = nil
	end

	createCustomSignal = function(arg, arg2)
		local str7 = arg or "Unknown"

		return {
			__conns = {},
			__args = true,
			__delay = arg2 or 0,
			__lastFire = nil,
			Connect = function(arg3, arg4)
				if not lib.Unloaded then
					assert(arg4 ~= nil and type(arg4) == "function", "req not met")
					table.insert(arg3.__conns, arg4)
					return arg3
				end
			end,
			Fire = function(arg3, arg4, arg5)
				if not lib.Unloaded then
					if arg3.__conns then
						if not arg3.__args then
							arg5 = arg4
						end

						local delay2 = arg3.__delay

						if not arg5 and arg3.__lastFire ~= nil then
							if tick() - arg3.__lastFire < delay2 then
								if shared.VoidDev and shared.VoidwareNetworkingDebug then
									local v11 = warn
									local str8 = ("[Events]: Fire dropped for %*!"):format(tostring(str7))
									v11(str8)
								end

								return
							end
						end

						arg3.__lastFire = tick()

						if #arg3.__conns < 1 and shared.VoidDev then
							local v11 = warn
							local str8 = ("[Events]: Fired with no conns for %*!"):format(tostring(str7))
							v11(str8)
						end

						for _, value in pairs({}) do -- LOST ITERATOR: source not recoverable, loop disabled
							pcall(value, arg4)
						end

						return arg3
					end

					return
				end
			end,
			SetCooldown = function(arg3, delay2)
				arg3.__delay = delay2
				return arg3
			end,
			ArgCheck = function(arg3, args)
				if args == nil then
					args = not arg3.__args
				end

				arg3.__args = args
				return arg3
			end,
		}
	end

	mprint = function(arg, arg2, arg3)
		local n5 = arg2 or 0
		local tbl23 = arg3 or {}

		if not tbl23[arg] then
			tbl23[arg] = true
			for k, value in pairs(arg) do
				local str7 = string.rep(" ", n5)

				if type(value) == "table" then
					print(str7 .. tostring(k) .. " = {")
					mprint(value, n5 + 4, tbl23)
					print(str7 .. "}")
				else
					print(str7 .. tostring(k) .. " = " .. tostring(value))
				end
			end

			local v11 = getmetatable(arg)

			if v11 then
				print(string.rep(" ", n5) .. "Metatable:")

				if type(v11) == "table" then
					for k, value in pairs(v11) do
						local str7 = string.rep(" ", n5 + 4)

						if type(value) == "function" then
							print(str7 .. tostring(k) .. " = <function>")
						elseif type(value) == "table" then
							print(str7 .. tostring(k) .. " = {")
							mprint(value, n5 + 8, tbl23)
							print(str7 .. "}")
						else
							print(str7 .. tostring(k) .. " = " .. tostring(value))
						end
					end
				else
					print(string.rep(" ", n5) .. "Metatable is not a table: " .. tostring(v11))
				end
			end

			return
		end

		print(string.rep(" ", n5) .. "<Cyclic Reference>")
	end

	local flag3 = false
	local tbl23 = { InventoryChanged = 0.1 }

	voidwareInternal.Events = setmetatable({}, { __index = function(arg, arg2, arg3)
		local v11, v12, v13

		if arg3 then
			v11 = arg3
			v12 = createCustomSignal
			v13 = arg2
		else
			v11 = tbl23[tostring(arg2)]
			v12 = createCustomSignal
			v13 = arg2
		end

		arg[arg2] = v12(v13, v11)
		return arg[arg2]
	end })

	local leftGroupbox2 = tbl4.Main:AddLeftGroupbox("Infintie Saplings", "sprout")
	local tbl24 = nil
	local iseActive = false

	checkSapling = function(arg, arg2)
		if flag3 then
			shared.ISE_ACTIVE = iseActive

			if not arg2 and iseActive then
				return
			end

			if arg.Name == "Sapling" and arg.ClassName == "Model" then
				if not tbl24 then
					voidwareInternal.Functions.Alert("You can now place as many saplings as you want with the \n Plant Stuff menu!", 3)
				end

				tbl24 = { arg }
				iseActive = true
				shared.ISE_ACTIVE = iseActive
				game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(arg, localPlayer.Character.HumanoidRootPart.Position + Vector3.new(0, 100, 0))
				return true
			end

			return
		end
	end

	lib:GiveSignal(workspace.Items.ChildAdded:Connect(checkSapling))

	leftGroupbox2:AddToggle("INFSaplings", { Text = "Infinite Saplings Exploit!", Default = false }):OnChanged(function(arg)
		if arg then
			if not flag3 then
				voidwareInternal.Functions.Alert(str, 3)

				pcall(function()
					setclipboard("https://voidware.mysellauth.com")
				end)

				toggles.InfiniteSaplings:SetValue(false)
				return
			end

			local children, v11, v12 = workspace.Items:GetChildren()

			for _, value in v11, v12 do
				if checkSapling(value) then
					break
				end
			end

			if iseActive then
				voidwareInternal.Functions.Alert("You can now place as many saplings as you want with the \n Plant Stuff menu!", 3)
			else
				voidwareInternal.Functions.Alert("Break 1 tree for this to work!", 10)
			end

			voidwareInternal.Functions.ISEFunction = function(arg2)
				if iseActive then
					game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(tbl24[1], arg2)
				end
			end
		end
	end)

	local thread2 = nil

	leftGroupbox2:AddToggle("StartSpamPlanting", { Text = "Spam Plant", Default = false }):OnChanged(function(arg)
		if not arg then
			pcall(function()
				task.cancel(thread2)
			end)

			thread2 = nil
		else
			if toggles.INFSaplings and toggles.INFSaplings.Value then
				local children, v11, v12 = workspace.Items:GetChildren()

				for _, value in v11, v12 do
					if checkSapling(value, true) then
						break
					end
				end

				thread2 = task.spawn(function()
					task.wait(0.01)

					if localPlayer.Character ~= nil then
						while localPlayer.Character:FindFirstChild("HumanoidRootPart") ~= nil do
							if localPlayer.Character:FindFirstChild("Humanoid") ~= nil then
								if localPlayer.Character:FindFirstChild("Humanoid").Health > 0 then
									voidwareInternal.Functions.ISEFunction(localPlayer.Character.HumanoidRootPart.Position + Vector3.new(0, 1, 0))
									if lib.Unloaded then
										return
									end

									if not toggles.INFSaplings.Value then
										return
									end

									if toggles.StartSpamPlanting.Value then
										task.wait(0.01)
										if localPlayer.Character ~= nil then
											continue
										end
										break
									end

									return
								end

								break
							end

							break
						end
					end
				end)

				return
			end

			voidwareInternal.Functions.Alert("The INF Saplings Exploit needs to be toggled on before this!", 3)
			toggles.StartSpamPlanting:SetValue(false)
			return
		end
	end)

	leftGroupbox2:AddButton("Restart Exploit", function()
		if toggles.INFSaplings and toggles.INFSaplings.Value then
			local children, v11, v12 = workspace.Items:GetChildren()

			for _, value in v11, v12 do
				if checkSapling(value, true) then
					break
				end
			end

			return
		end

		voidwareInternal.Functions.Alert("The INF Saplings Exploit needs to be toggled on before this!", 3)
	end, "This fixes most bugs in case the inf saplings bugs out :D")

	tbl24 = tbl4.Main
	local v11 = tbl24
	tbl24 = tbl24.AddLeftGroupbox
	iseActive = "Auto"
	thread2 = "refresh-cw"
	tbl24 = tbl24(v11, iseActive, thread2)
	iseActive = tbl24
	thread2 = "Pickup All Flowers"

	tbl24.AddButton(iseActive, thread2, function()
		PickupFlowers()
	end)

	iseActive = tbl24
	thread2 = "Collect All Gold Stacks"

	tbl24.AddButton(iseActive, thread2, function()
		CollectGoldStacks()
	end)

	iseActive = CollectGoldStacks
	voidwareInternal.Functions.ClaimAllGoldStacks = iseActive
	iseActive = "CreateCustomDropdown"

	thread2 = function(arg, arg2, options2, arg3)
		if options2.Multi then
			if type(options2.Values) == "function" then
				warn("Forgot to execute the function for values in " .. tostring(arg2) .. "?")
				options2.Values = options2.Values()
			end

			if arg3 ~= nil and type(arg3) ~= "function" then
				local v12 = warn
				local v13 = tostring
				local str7 = ("resMiddleware can only be function got %* for %*}!"):format(tostring(type(arg3)), v13(arg2))
				v12(str7)
				arg3 = nil
			end

			local function fn8(arg4)
				if arg3 then
					arg4 = arg3(arg4)
				end

				options[arg2] = arg4
			end

			options[arg2] = { Value = {} }
			local v12 = table.clone(options2.Values)
			options2.Values = { { Title = "All", Icon = "circle-check" } }

			for _, value in pairs({}) do -- LOST ITERATOR: source not recoverable, loop disabled
				table.insert(options2.Values, value)
			end

			if options2.Default and options2.Default == "ALL_OPTIONS" then
				options2.Default = v12
			end

			local dropdown = arg:AddDropdown(arg2 .. "_CUSTOM", { Text = options2.Text, Values = options2.Values, Multi = options2.Multi, Default = options2.Default })

			if options2.Default then
				fn8({ Value = options2.Default })
			end

			local tbl25 = {}

			dropdown:OnChanged(function(value)
				local exitTo = nil

				for _, value2 in pairs({}) do -- LOST ITERATOR: source not recoverable, loop disabled
					if type(value2) == "table" then
						exitTo = 1
						break
					else
						fn8({ Value = value })
					end
				end

				if exitTo == 1 then
					fn8({ Value = v12 })

					if not tbl25 then
						voidwareInternal.Functions.Alert("All items successfully selected in " .. tostring(options2.Text) .. " dropdown!", 1.5)
					elseif #tbl25 < #value then
						voidwareInternal.Functions.Alert("All items successfully selected in " .. tostring(options2.Text) .. " dropdown!", 1.5)
						tbl25 = value
						return
					end

					tbl25 = value
				else
					tbl25 = {}
				end
			end)

			return dropdown
		end

		return arg:AddDropdown(arg2, options2)
	end

	voidwareInternal.Functions[iseActive] = thread2

	iseActive = function()
		print("crockpot old func :c")
	end

	iseActive = function()
		print("cleanup big trees old func :c")
	end

	iseActive = function()
		print("find nearby trees old func :c")
	end

	iseActive = function()
		print("damage character old func :c")
	end

	local tbl25 = {
		CROCKPOT_FUNCTION = iseActive,
		CLEANUP_BIG_TREES = iseActive,
		FIND_NEARBY_TREES = iseActive,
		DAMAGE_CHARACTER = iseActive,
	}

	iseActive = tbl4.Main
	thread2 = iseActive
	iseActive = iseActive.AddRightGroupbox
	iseActive = iseActive(thread2, "Auto Stun", "flashlight")
	thread2 = iseActive.AddSlider
	thread2(iseActive, "AutoStunRange", { Text = "Range", Default = 50, Min = 1, Max = 300, Rounding = 1 })
	thread2 = voidwareInternal.Functions
	thread2 = thread2.CreateCustomDropdown
	thread2(iseActive, "AutoStunChoiceDropdown", { Text = "Monster Choice", Values = tbl14, Multi = true, Default = "ALL_OPTIONS" })
	thread2 = nil

	iseActive:AddToggle("AutoStunToggle", { Text = "Enable", Default = false }):OnChanged(function(arg)
		if thread2 ~= nil then
			pcall(function()
				task.cancel(thread2)
			end)

			thread2 = nil

			if arg then
				task.wait()
				local v12 = task
				thread2 = v12.spawn((function(arg2,Z,l) return function()repeat task.wait(0.5);l.Functions.StunFunction();until arg2[2][arg2[1]].Unloaded or not Z[2][Z[1]].AutoStunToggle.Value;end end)((up2),(up1),(up3)))
			end
		elseif arg then
			task.wait()
			thread2 = task.spawn((function(arg2,Z,l) return function()repeat task.wait(0.5);l.Functions.StunFunction();until arg2[2][arg2[1]].Unloaded or not Z[2][Z[1]].AutoStunToggle.Value;end end)((up2),(up1),(up3)))
			return
		end
	end)

	iseActive:AddButton("Bring Flashlights", function()
		voidwareInternal.Functions.BringItems("AutoStunBring", { "Old Flashlight", "Strong Flashlight" }, nil, nil, nil, localPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))
	end)

	thread2 = tbl4.Main
	local v12 = thread2
	thread2 = thread2.AddLeftGroupbox
	thread2 = thread2(v12, "Auto Crock Pot", "cooking-pot")
	local tbl26 = { "Carrot", "Apple", "Cake" }
	thread2:AddDropdown("CrockPotFoodDropdown", { Text = "Food Choice", Values = tbl26, Multi = true, Default = tbl26 })
	local v13 = index.new()
	local tbl27 = { Cooking = false, Done = false, Ingredients = false }
	tbl27.Pot = workspace:WaitForChild("Structures"):FindFirstChild("Crock Pot")

	initAttribute = function(arg, arg2, arg3, arg4)
		if arg:GetAttribute(arg2) ~= nil then
			local attribute

			if not (arg4 ~= nil) then
				attribute = arg:GetAttribute(arg2)
			else
				attribute = arg4(arg:GetAttribute(arg2))

				if not attribute then
					attribute = arg:GetAttribute(arg2)
					tbl27[arg3] = attribute

					v13:Add(arg:GetAttributeChangedSignal(arg2):Connect(function()
						local v14 = arg3
						local v15, v16, str7, str8, v17

						if not (arg4 ~= nil) then
							tbl27[v14] = arg:GetAttribute(arg2)
							v15 = tbl27[arg3]
							v16 = warn
							str7 = tostring(arg3)
							str8 = tostring(v15)
							v17 = tostring
						else
							tbl27[v14] = arg4(arg:GetAttribute(arg2)) or arg:GetAttribute(arg2)
							v15 = tbl27[arg3]
							v16 = warn
							str7 = tostring(arg3)
							str8 = tostring(v15)
							v17 = tostring
						end

						v16("[STATUS CHANGED | " .. str7 .. "]: " .. str8 .. " (type: " .. v17(type(v15)) .. ")")
					end))

					return
				end
			end

			tbl27[arg3] = attribute
		end

		v13:Add(arg:GetAttributeChangedSignal(arg2):Connect(function()
			local v14 = arg3
			local v15, v16, str7, str8, v17

			if not (arg4 ~= nil) then
				tbl27[v14] = arg:GetAttribute(arg2)
				v15 = tbl27[arg3]
				v16 = warn
				str7 = tostring(arg3)
				str8 = tostring(v15)
				v17 = tostring
			else
				tbl27[v14] = arg4(arg:GetAttribute(arg2)) or arg:GetAttribute(arg2)
				v15 = tbl27[arg3]
				v16 = warn
				str7 = tostring(arg3)
				str8 = tostring(v15)
				v17 = tostring
			end

			v16("[STATUS CHANGED | " .. str7 .. "]: " .. str8 .. " (type: " .. v17(type(v15)) .. ")")
		end))
	end

	initStatus = function(pot)
		v13:Clean()
		tbl27.Pot = pot
		initAttribute(pot, "CanTake", "Done")
		initAttribute(pot, "Cooking", "Cooking")

		initAttribute(pot, "Ingredients", "Ingredients", function(ingredients)
			return tonumber(ingredients)
		end)

		warn("[STATUS INIT FOR CROCK POT]")
		for k, value in pairs(tbl27) do
			warn("[STATUS | " .. tostring(k) .. "]: " .. tostring(value) .. " (type: " .. tostring(type(value)) .. ")")
		end
	end

	if tbl27.Pot then
		initStatus(tbl27.Pot)
	end

	lib.GiveSignal(lib, workspace:WaitForChild("Structures").ChildAdded:Connect(function(W)if W.Name=="Crock Pot"and W:IsA("Model")then initStatus(W);end;end))

	local function crockpotFunction()
		if not shared.VoidDev then
			if tbl27.Pot then
				voidwareInternal.Functions.BringItems(nil, options.CrockPotFoodDropdown.Value, nil, nil, nil, CFrame.new(tbl27.Pot.TouchZone.Position))
				return
			end
		else
			print("crockpot func", tbl27.Pot)
			if tbl27.Pot then
				voidwareInternal.Functions.BringItems(nil, options.CrockPotFoodDropdown.Value, nil, nil, nil, CFrame.new(tbl27.Pot.TouchZone.Position))
				return
			end
		end

		if not nodebug then
			voidwareInternal.Functions.Alert("Crock Pot not found", 3)
		end
	end

	tbl25.CROCKPOT_FUNCTION = crockpotFunction
	thread2:AddButton("Bring Food To Cook Pot", crockpotFunction)
	local v14 = nil
	local rightGroupbox = tbl4.Main:AddRightGroupbox("Auto Campfire", "fire-extinguisher")

	rightGroupbox:AddDropdown("BringFuelDropdown2", {
		Text = "Fuel Type",
		Values = tbl7,
		Multi = true,
		Default = { "Coal", "Biofuel", "Oil Barrel", "Fuel Canister" },
	})

	rightGroupbox:AddToggle("AutoCampfireToggle", { Text = "Auto Fill Campfire", Default = false })
	rightGroupbox:AddSlider("AutoCampfireSlider", { Text = "Start Fueling when (Fire HP)", Default = 50, Min = 1, Max = 100, Rounding = 1 })
	local thread3 = nil

	rightGroupbox:AddToggle("AutoScrapLogsToggle", { Text = "Auto Scrap Logs", Default = false }):OnChanged(function(arg)
		if not arg then
			pcall(function()
				task.cancel(thread3)
			end)

			thread3 = nil
		else
			thread3 = task.spawn(function()
				task.wait(1)

				while true do
					(function(Z,l) return function()local W={};local str7='Log';if not Z['Log']then warn("Not found: "..tostring('Log'));return;end;for _,value in pairs(Z['Log'])do if value and value.Parent and value:IsDescendantOf(workspace)and value.PrimaryPart then table.insert(W,value);end;end;if#W>0 then Z.Functions.BringItems("AutoScrapLogs",{'Log'},nil,nil,function()end,l.Workbench());end;end end)((up0),(up1))()

					if lib.Unloaded then
						break
					else
						if toggles.AutoScrapLogsToggle.Value then
							task.wait(1)
							continue
						end
						break
					end
				end
			end)
		end
	end)

	local thread4 = nil

	rightGroupbox:AddToggle("AutoScrapGearsToggle", { Text = "Auto Scrap Gears", Default = false }):OnChanged(function(arg)
		if not arg then
			if thread4 then
				pcall(function()
					task.cancel(thread4)
				end)
			end

			thread4 = nil
		else
			thread4 = task.spawn(function()
				while true do
					task.wait(1)
					;(function(Z,l,arg2) return function()local W={};for M,M in Z[2][Z[1]]do if not l[M]then warn("Not found: "..tostring(M));continue;end;for p,p in pairs(l[M])do if p and p.Parent and p:IsDescendantOf(workspace)and p.PrimaryPart then table.insert(W,p);end;end;end;if#W>0 then l.Functions.BringItems('AutoScrapGears',Z[2][Z[1]],nil,nil,function()end,arg2.Workbench());end;end end)((up0),(up1),(up2))()

					if lib.Unloaded then
						break
					elseif not toggles.AutoScrapGearsToggle.Value then
						break
					end
				end
			end)
		end
	end)

	local function fn8()
	end

	local flag4 = false

	toggles.AutoCampfireToggle:OnChanged(function(arg)
		if not arg then
			pcall(fn8)
		else
			if options.BringSettingsLocation and options.BringSettingsLocation.Value ~= "Fire" then
				options.BringSettingsLocation:SetValue("Fire")
			end

			flag4 = true

			task.spawn(function()
				while true do
					task.wait(1)

					if not toggles.AutoCampfireToggle.Value then
						return
					else
						if not lib.Unloaded then
							task.spawn(function()
								local v15 = voidwareInternal.Functions.GetFireStatus()
								local value, n5, v16, str7, v17, n6

								if not v14 then
									if not shared.FireTesting then
										value = options.AutoCampfireSlider and options.AutoCampfireSlider.Value

										if not value then
											n5 = 50
										else
											n5 = tonumber(options.AutoCampfireSlider.Value)

											if not n5 then
												n5 = 50

												if v15 < n5 then
													fn8 = voidwareInternal.Functions.BringItems("Fuel", options.BringFuelDropdown2.Value, nil, true, function()
														flag4 = false
													end)
												end

												return
											end
										end

										if v15 < n5 then
											fn8 = voidwareInternal.Functions.BringItems("Fuel", options.BringFuelDropdown2.Value, nil, true, function()
												flag4 = false
											end)
										end

										return
									end

									v16 = print
									str7 = tostring(v15)
									v17 = tostring
									local value2 = options.AutoCampfireSlider and options.AutoCampfireSlider.Value

									if not value2 then
										n6 = 50
									else
										n6 = tonumber(options.AutoCampfireSlider.Value) or 50
									end

									v16("CurrentFire: " .. str7 .. " | Target: " .. v17(n6))
									value = options.AutoCampfireSlider and options.AutoCampfireSlider.Value

									if not value then
										n5 = 50
									else
										n5 = tonumber(options.AutoCampfireSlider.Value)

										if not n5 then
											n5 = 50

											if v15 < n5 then
												fn8 = voidwareInternal.Functions.BringItems("Fuel", options.BringFuelDropdown2.Value, nil, true, function()
													flag4 = false
												end)
											end

											return
										end
									end

									if v15 < n5 then
										fn8 = voidwareInternal.Functions.BringItems("Fuel", options.BringFuelDropdown2.Value, nil, true, function()
											flag4 = false
										end)
									end

									return
								end

								if not fn8 then
									if not shared.FireTesting then
										value = options.AutoCampfireSlider and options.AutoCampfireSlider.Value

										if not value then
											n5 = 50

											if v15 < n5 then
												fn8 = voidwareInternal.Functions.BringItems("Fuel", options.BringFuelDropdown2.Value, nil, true, function()
													flag4 = false
												end)
											end

											return
										end

										n5 = tonumber(options.AutoCampfireSlider.Value)

										if n5 then
											if v15 < n5 then
												fn8 = voidwareInternal.Functions.BringItems("Fuel", options.BringFuelDropdown2.Value, nil, true, function()
													flag4 = false
												end)
											end

											return
										end

										n5 = 50

										if v15 < n5 then
											fn8 = voidwareInternal.Functions.BringItems("Fuel", options.BringFuelDropdown2.Value, nil, true, function()
												flag4 = false
											end)
										end

										return
									end

									v16 = print
									str7 = tostring(v15)
									v17 = tostring

									if not (options.AutoCampfireSlider and options.AutoCampfireSlider.Value) then
										n6 = 50
									else
										n6 = tonumber(options.AutoCampfireSlider.Value) or 50
									end

									v16("CurrentFire: " .. str7 .. " | Target: " .. v17(n6))

									if not (options.AutoCampfireSlider and options.AutoCampfireSlider.Value) then
										n5 = 50
									else
										n5 = tonumber(options.AutoCampfireSlider.Value)

										if not n5 then
											n5 = 50

											if v15 < n5 then
												fn8 = voidwareInternal.Functions.BringItems("Fuel", options.BringFuelDropdown2.Value, nil, true, function()
													flag4 = false
												end)
											end

											return
										end
									end

									if v15 < n5 then
										fn8 = voidwareInternal.Functions.BringItems("Fuel", options.BringFuelDropdown2.Value, nil, true, function()
											flag4 = false
										end)
									end

									return
								end

								local n7

								if not (options.AutoCampfireSlider and options.AutoCampfireSlider.Value) then
									n7 = 50
								else
									n7 = tonumber(options.AutoCampfireSlider.Value) or 50
								end

								if n7 <= v15 then
									pcall(fn8)
								end
							end)

							if not toggles.AutoCampfireToggle.Value then
								break
							end

							if lib.Unloaded then
								break
							end

							if flag4 then
								continue
							end
							break
						end

						return
					end
				end

				if not flag4 and toggles.AutoCampfireToggle.Value then
					toggles.AutoCampfireToggle:SetValue(false)
				end
			end)
		end
	end)

	thread3 = voidwareInternal.Functions
	thread4 = "InitiateAutoCollect"

	fn8 = function(arg, arg2, callback)
		pickup = function(arg3)
			return tbl19.CheckCollectCurrency(arg3)
		end

		local connection = arg2.ChildAdded:Connect(function(child)
			if callback(child) then
				local character = localPlayer.Character

				if character and character.PrimaryPart then
					local primaryPartCFrame = character:GetPrimaryPartCFrame()
					character:PivotTo(child:GetPrimaryPartCFrame())
					local ok2, result = pcall(pickup, child)
					character:PivotTo(primaryPartCFrame)

					if not ok2 then
						warn("Error collecting " .. arg .. ": " .. tostring(result))
					end

					return
				end

				return
			end
		end)

		collectInitial = function()
			local list = {}
			for _, value in pairs(arg2:GetDescendants()) do
				if callback(value) then
					table.insert(list, value)
				end
			end

			if #list > 0 then
				voidwareInternal.Functions.Alert("Collecting " .. #list .. " " .. arg .. tostring(#list > 1 and "s" or ""))
				local character = localPlayer.Character

				if character and character.PrimaryPart then
					local primaryPartCFrame = character:GetPrimaryPartCFrame()
					for _, value in pairs(list) do
						local ok2, result

						if arg == "Flower" then
							if toggles.AutoCollectFlowers and toggles.AutoCollectFlowers.Value then
								if arg == "Coin Stack" then
									if toggles.AutoCollectGoldStacks and toggles.AutoCollectGoldStacks.Value then
										if value.Parent and value.PrimaryPart then
											character:PivotTo(value:GetPrimaryPartCFrame())
											ok2, result = pcall(pickup, value)

											if not ok2 then
												warn("Error collecting " .. arg .. ": " .. tostring(result))
											end

											task.wait(0.1)
										end

										continue
									end
								else
									if value.Parent and value.PrimaryPart then
										character:PivotTo(value:GetPrimaryPartCFrame())
										ok2, result = pcall(pickup, value)

										if not ok2 then
											warn("Error collecting " .. arg .. ": " .. tostring(result))
										end

										task.wait(0.1)
									end

									continue
								end
							end
						elseif arg == "Coin Stack" then
							if toggles.AutoCollectGoldStacks and toggles.AutoCollectGoldStacks.Value then
								if value.Parent and value.PrimaryPart then
									character:PivotTo(value:GetPrimaryPartCFrame())
									ok2, result = pcall(pickup, value)

									if not ok2 then
										warn("Error collecting " .. arg .. ": " .. tostring(result))
									end

									task.wait(0.1)
								end

								continue
							end
						else
							if value.Parent and value.PrimaryPart then
								character:PivotTo(value:GetPrimaryPartCFrame())
								ok2, result = pcall(pickup, value)

								if not ok2 then
									warn("Error collecting " .. arg .. ": " .. tostring(result))
								end

								task.wait(0.1)
							end

							continue
						end

						break
					end

					character:PivotTo(primaryPartCFrame)
					return
				end

				return
			end
		end

		task.spawn(collectInitial)

		return function()
			if connection then
				connection:Disconnect()
				connection = nil
			end
		end
	end

	thread3[thread4] = fn8

	thread3 = function()
	end

	thread4 = function()
	end

	fn8 = function()
	end

	flag4 = function()
	end

	local v15 = game
	local Players = v15:GetService("Players")
	local RunService = game:GetService("RunService")
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local Workspace_ = game:GetService("Workspace")
	local localPlayer2 = Players.LocalPlayer
	local remoteEvents2 = ReplicatedStorage:WaitForChild("RemoteEvents")
	local tbl28 = ScriptAutoItemHandler or {}
	tbl28.Functions = tbl28.Functions or {}
	tbl28.Store = { Wood = 0, Gems = 0, Scraps = 0 }

	tbl28.Functions.Alert = function()
	end

	tbl28.Functions.GetBringLocation = function()
		if localPlayer2.Character and localPlayer2.Character.PrimaryPart then
			return localPlayer2.Character.PrimaryPart.CFrame
		end

		return nil
	end

	tbl28.Functions.BringItems = luraph_undecrypted_function
	local vector_2 = Vector3.new(0, 20, 0)

	local tbl29 = {
		Fire = function()
			return Workspace_:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("MainFire"):GetPrimaryPartCFrame() + vector_2
		end,
		Workbench = function()
			return Workspace_:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("CraftingBench"):GetPrimaryPartCFrame() + vector_2
		end,
	}

	isLog = function(arg)
		local primaryPart = arg:IsA("Model") and arg.PrimaryPart
		return primaryPart and arg.Name:lower():find("log") and true
	end

	isFuel = function(arg)
		if arg:IsA("Model") and arg.PrimaryPart then
			if not isLog(arg) then
				local attribute = arg:GetAttribute("BurnFuel")
				if attribute ~= nil then
					return tonumber(attribute) ~= nil
				end
				return false
			end

			return false
		end

		return false
	end

	isScrap = function(arg)
		if arg:IsA("Model") and arg.PrimaryPart then
			if not isLog(arg) then
				if not table.find(tbl6, tostring(arg)) then
					local attribute = arg:GetAttribute("Scrappable")
					if attribute ~= nil then
						return tonumber(attribute) ~= nil
					end
					return false
				end

				return true
			end

			return true
		end

		return false
	end

	shouldIgnore = function(arg)
		if arg.Name then
			local str7 = arg.Name:lower()
			return str7:find("sapling") or str7:find("sampling")
		end
		return false
	end

	hookItemCount = function(arg, arg2)
		local store = tbl28.Store
		local n5

		if not (arg.Text ~= nil) then
			n5 = 0
		else
			n5 = tonumber(arg.Text)

			if not n5 then
				n5 = 0
				store[arg2] = n5

				lib:GiveSignal(arg:GetPropertyChangedSignal("Text"):Connect(function()
					local store2 = tbl28.Store
					local v16 = arg2
					local n6

					if not (arg.Text ~= nil) then
						n6 = 0
					else
						n6 = tonumber(arg.Text)

						if not n6 then
							n6 = 0
							store2[v16] = n6
							return
						end
					end

					store2[v16] = n6
				end))

				return
			end
		end

		store[arg2] = n5

		lib:GiveSignal(arg:GetPropertyChangedSignal("Text"):Connect(function()
			local store2 = tbl28.Store
			local v16 = arg2
			local n6

			if not (arg.Text ~= nil) then
				n6 = 0
			else
				n6 = tonumber(arg.Text)

				if not n6 then
					n6 = 0
					store2[v16] = n6
					return
				end
			end

			store2[v16] = n6
		end))
	end

	handlePcall = function(arg, arg2, arg3)
		local str7 = arg3 or ""

		if not arg then
			warn(debug.traceback("[" .. tostring(str7) .. "] Pcall Error: " .. tostring(arg2)))
		end
	end

	task.spawn(function()
		handlePcall(pcall(function()
			local materials = localPlayer2:WaitForChild("PlayerGui"):WaitForChild("Interface"):WaitForChild("CraftingTable"):WaitForChild("Materials")
			handlePcall(pcall(hookItemCount, materials:WaitForChild("GemAmount"), "Gems"), "GemItemCountHook")
			handlePcall(pcall(hookItemCount, materials:WaitForChild("WoodAmount"), "Wood"), "WoodItemCountHook")
			handlePcall(pcall(hookItemCount, materials:WaitForChild("ScrapAmount"), "Scraps"), "ScrapsItemCountHook")
		end), "CoreItemCountHook")
	end)

	local items = Workspace_:WaitForChild("Items")
	local list = {}
	local flag5 = false

	thread4 = function()
		for _, connection in ipairs(list) do
			connection:Disconnect()
		end

		table.clear(list)
	end

	processItem = function(arg)
		if arg and arg.Parent then
			if not shouldIgnore(arg) then
				pcall(function()
					arg.ModelStreamingMode = Enum.ModelStreamingMode.Persistent
				end)

				local list2 = {}
				local list3 = {}
				local list4 = {}

				if not isFuel(arg) then
					if isScrap(arg) then
						table.insert(list4, arg)
					end
				elseif not isLog(arg) then
					table.insert(list2, arg)
				else
					table.insert(list3, arg)
				end

				if #list2 + #list3 + #list4 == 0 then
					return
				end

				if shared.VoidDev then
					local v16 = print
					local str7 = "Processing Item: %* | Type: %*"
					local format2 = ("Processing Item: %* | Type: %*").format
					local name = arg.Name
					local str8 = isFuel(arg) and "Fuel"
					local v17 = format2(str7, name, str8 or isLog(arg) and "Log" or isScrap(arg) and "Scrap" or "Unknown")
					v16(v17)
				end

				task.spawn(function()
					flag5 = true

					if not (#list2 > 0) then
						if not (#list3 > 0) then
							if #list4 > 0 then
								pcall(function()
									tbl28.Functions.BringItems("Scrap", list4, true, true, nil, tbl29.Workbench())
								end)
							end
						else
							pcall(function()
								tbl28.Functions.BringItems("Log", list3, true, true, nil, tbl29.Fire())
							end)

							if #list4 > 0 then
								pcall(function()
									tbl28.Functions.BringItems("Scrap", list4, true, true, nil, tbl29.Workbench())
								end)

								task.wait(0.5)
								flag5 = false
								return
							end
						end
					else
						pcall(function()
							tbl28.Functions.BringItems("Fuel", list2, true, true, nil, tbl29.Fire())
						end)

						if not (#list3 > 0) then
							if #list4 > 0 then
								pcall(function()
									tbl28.Functions.BringItems("Scrap", list4, true, true, nil, tbl29.Workbench())
								end)

								task.wait(0.5)
								flag5 = false
								return
							end
						else
							pcall(function()
								tbl28.Functions.BringItems("Log", list3, true, true, nil, tbl29.Fire())
							end)

							if #list4 > 0 then
								pcall(function()
									tbl28.Functions.BringItems("Scrap", list4, true, true, nil, tbl29.Workbench())
								end)

								task.wait(0.5)
								flag5 = false
								return
							end
						end
					end

					task.wait(0.5)
					flag5 = false
				end)

				return
			end

			return
		end
	end

	fn8 = function()
		pcall(function()
			task.cancel(newTask)
		end)

		newTask = task.spawn(function()
			(function(Z) return function()for W,W in ipairs(Z:GetChildren())do task.spawn(pcall,processItem,W);end;end end)((up0))()
		end)
	end

	thread3 = function()
		thread4()
		flag4()

		table.insert(list, items.ChildAdded:Connect(function(child)
			task.defer(processItem, child)
		end))

		tbl28.Functions.Alert("Item watcher started (auto bring with ULTRA + height offset)")

		local thread5 = task.spawn(function()
		end)

		task.spawn(function()
		end)

		local thread6 = task.spawn(function()
			repeat
				fn8()
				task.wait(10)
			until lib.Unloaded

			if lib.Unloaded then
				thread4()
			end
		end)

		flag4 = function()
			pcall(function()
				task.cancel(thread6)
			end)

			pcall(function()
				task.cancel(thread5)
			end)
		end
	end

	local function takeDiamond(arg)
		local tbl30 = { arg }
		game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestTakeDiamonds"):FireServer(unpack(tbl30))
	end

	voidwareInternal.Functions.TakeDiamond = takeDiamond

	if changedFrom == "Wind" then
		tbl4.Main:AddLeftGroupbox("Update Focused", "egg")
	end

	local function fn9()
	end

	local function fn10()
	end

	local v16 = fn(function()
		return game:HttpGet("https://pastebin.com/raw/ubegMTZ7", true)
	end, 5, function(arg, arg2)
		local str7

		if not arg then
			str7 = "11"
		else
			str7 = tostring(arg2)
			if not str7 then
				str7 = "11"
				return str7
			end
		end

		return str7
	end)

	local parts = tostring(v16):split("")
	local leftGroupbox3, leftGroupbox4, spawn2

	if parts[1] == "1" then
		leftGroupbox3 = tbl4.Main:AddLeftGroupbox("Day Farm", "sun")
		leftGroupbox4 = tbl4.Main:AddLeftGroupbox("Auto Stronghold", "castle")
		voidwareInternal.Events.WhitelistEvent:SetCooldown(0):ArgCheck(false)
		spawn2 = tostring(parts[2]) == "1" and fn or task.spawn
	else
		spawn2 = nil

		spawn2 = setmetatable({}, {
			__index = function()
				return spawn2
			end,
			__call = function()
				return spawn2
			end,
		})

		leftGroupbox3 = spawn2
		leftGroupbox4 = spawn2
		spawn2 = voidwareInternal.Events
		spawn2 = spawn2.WhitelistEvent
		local v17 = spawn2
		spawn2 = spawn2.SetCooldown
		spawn2 = spawn2(v17, 0)
		local v18 = spawn2
		spawn2 = spawn2.ArgCheck
		spawn2(v18, false)
		spawn2 = tostring
		spawn2 = spawn2(parts[2])
		spawn2 = spawn2 == "1" and fn

		if not spawn2 then
			spawn2 = task
			spawn2 = spawn2.spawn
		end
	end

	spawn2(luraph_undecrypted_function)
	local leftGroupbox5 = tbl4.Main:AddLeftGroupbox("Auto Collect", "baggage-claim")
	flag5 = { Text = "Auto Pickup Flowers", Default = false }

	leftGroupbox5:AddToggle("AutoCollectFlowers", flag5):OnChanged(function(arg)
		if not arg then
			if fn6 then
				pcall(fn6)
			end
		else
			task.spawn(function()
				while true do
					task.wait(1)

					if not fn6 and #voidwareInternal.Flowers > 3 then
						PickupFlowers("AutoCollectFlowers")
					end

					if not lib.Unloaded and toggles.AutoCollectFlowers.Value then
						continue
					end

					break
				end
			end)
		end
	end)

	flag5 = { Text = "Auto Collect Coin Stacks", Default = false }

	leftGroupbox5:AddToggle("AutoCollectGoldStacks", flag5):OnChanged(function(arg)
		if not arg then
			if fn7 then
				pcall(fn7)
			end
		else
			task.spawn(function()
				while true do
					task.wait(1)

					if not fn7 and #voidwareInternal.CoinStacks > 3 then
						CollectGoldStacks("AutoCollectGoldStacks")
					end

					if not lib.Unloaded and toggles.AutoCollectGoldStacks.Value then
						continue
					end

					break
				end
			end)
		end
	end)

	local main2 = tbl4.Main
	local v17 = main2
	local addLeftGroupbox = main2.AddLeftGroupbox
	flag5 = "boxes"
	local autoOpenSeedBoxes = addLeftGroupbox(v17, "Auto Open Seed Boxes", flag5)

	openbox = function(arg)
		return tbl18.InteractionHandler.AttemptPlantSeeds(arg)
	end

	flag5 = "AutoOpenSeedBox"
	local toggle = autoOpenSeedBoxes:AddToggle(flag5, { Text = "Auto Open Seed Boxes", Default = false })
	local v18 = toggle
	local onChanged = toggle.OnChanged

	flag5 = function(arg)
		if not arg then
			if voidwareInternal.Connections.AutoPlantBoxes then
				pcall(function()
					voidwareInternal.Connections.AutoPlantBoxes:Disconnect()
					voidwareInternal.Connections.AutoPlantBoxes = nil
				end)
			end
		else
			local list2 = {}
			for _, value in pairs(workspace.Items:GetChildren()) do
				if value.Name == "Seed Box" and value.ClassName == "Model" and value.PrimaryPart ~= nil then
					table.insert(list2, value)
				end
			end

			if #list2 > 0 then
				voidwareInternal.Functions.Alert("Opening " .. tostring(#list2) .. " seed boxes!")
				local primaryPartCFrame = localPlayer.Character:GetPrimaryPartCFrame()
				for _, value in pairs(list2) do
					localPlayer.Character:PivotTo(value:GetPrimaryPartCFrame())
					openbox(value)
					openbox(value)
					task.wait(0.1)
				end

				localPlayer.Character:PivotTo(primaryPartCFrame)
			end

			voidwareInternal.Connections.AutoPlantBoxes = workspace:WaitForChild("Items").ChildAdded:Connect((function(l,Z) return function(W)if not l[2][l[1]].AutoOpenSeedBox.Value then return;end;if W.Name=="Seed Box"and W.ClassName=="Model"and W.PrimaryPart~=nil then local l=Z.Character:GetPrimaryPartCFrame();Z.Character:PivotTo(W:GetPrimaryPartCFrame());openbox(W);openbox(W);Z.Character:PivotTo(l);end;end end)((up2),(up1)))
		end
	end

	onChanged(v18, flag5)

	getMethod = function()
		local str7 = options.BringMethodValue and options.BringMethodValue.Value or "New"
		if str7 == "Ultra Fast" then
			return "ULTRA"
		end

		if str7 == "Fast" then
			return "FAST"
		end
		return str7
	end

	local main3 = tbl4.Main
	local v19 = main3
	local addLeftGroupbox2 = main3.AddLeftGroupbox
	flag5 = "Auto Chest"
	local v20 = addLeftGroupbox2(v19, flag5, "inbox")
	flag5 = v20
	v20.AddDropdown(flag5, "AutoChestLocation", { Text = "Bring Location", Values = { "Player", "Workbench" }, Default = "Player" })
	flag5 = v20
	v20.AddDropdown(flag5, "AutoChestMode", { Text = "Loot Mode", Values = { "Simple", "Safe" }, Default = "Safe" })
	flag5 = v20
	v20.AddSlider(flag5, "AutoChestRadius", { Text = "Loot Radius", Default = 5, Min = 3, Max = 10, Rounding = 1 })
	flag5 = v20
	v20.AddSlider(flag5, "AutoChestDelay", { Text = "Chest Delay (sec)", Default = 0.1, Min = 0.05, Max = 1, Rounding = 2 })
	flag5 = v20
	local v21 = v20.AddToggle(flag5, "AutoChestToggle", { Text = "Enabled", Default = false })
	flag5 = v21

	v21.OnChanged(flag5, function(arg)
		if not arg then
			local primaryPartCFrame = nil

			if localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") then
				if options.AutoChestLocation.Value == "Player" then
					primaryPartCFrame = localPlayer.Character:GetPrimaryPartCFrame()

					if primaryPartCFrame then
						localPlayer.Character:PivotTo(primaryPartCFrame)
					end
				else
					if options.AutoChestLocation.Value == "Workbench" then
						primaryPartCFrame = handlers.Workbench
					end

					if primaryPartCFrame then
						localPlayer.Character:PivotTo(primaryPartCFrame)
						return
					end
				end
			end
		else
			task.wait()
			local primaryPartCFrame = nil
			local alert, str7

			if not localPlayer.Character then
				alert = voidwareInternal.Functions.Alert
				str7 = "Player not alive, cannot start AutoChest!"
			else
				if localPlayer.Character:FindFirstChild("HumanoidRootPart") then
					if options.AutoChestLocation.Value == "Player" then
						primaryPartCFrame = localPlayer.Character:GetPrimaryPartCFrame()
					elseif options.AutoChestLocation.Value == "Workbench" then
						primaryPartCFrame = handlers.Workbench
					end

					task.spawn(function()
						if toggles.AutoChestToggle.Value and not lib.Unloaded then
							local exitTo = nil

							while true do
								local character = localPlayer.Character

								if not character then
									exitTo = 1
									break
								else
									local humanoid = character:FindFirstChild("Humanoid")

									if not humanoid then
										exitTo = 1
										break
									elseif humanoid.Health <= 0 then
										exitTo = 1
										break
									elseif options.AutoChestMode.Value == "Simple" then
										exitTo = 2
										break
									elseif options.AutoChestMode.Value == "Safe" then
										exitTo = 3
										break
									else
										task.wait(1)

										if toggles.AutoChestToggle.Value and not lib.Unloaded then
											continue
										end
									end

									break
								end
							end

							local v22, setValue

							if exitTo == 1 then
								voidwareInternal.Functions.Alert("Player died, disabling AutoChest", 3)
								local autoChestToggle = toggles.AutoChestToggle
								v22 = autoChestToggle
								setValue = autoChestToggle.SetValue
								setValue(v22, false)
							else
								local v23, v24, v25, exitTo2, character, humanoid, v26, v27, v28, autoChestToggle

								if exitTo == 2 then
									while true do
										v23, v24, v25 = pairs(voidwareInternal.Chests)

										for _, value in v24, v25 do
											if not value then
												continue
											elseif not value:IsA("Model") then
												continue
											elseif value.PrimaryPart then
												if not voidwareInternal.Functions.IsChestOpened(value) then
													voidwareInternal.Functions.LootChest_Simple(value, primaryPartCFrame, tonumber(options.AutoChestRadius.Value))
													task.wait(options.AutoChestDelay.Value)
													if toggles.AutoChestToggle.Value then
														continue
													end
												else
													continue
												end
											else
												continue
											end

											break
										end

										exitTo2 = nil

										while true do
											task.wait(1)

											if not toggles.AutoChestToggle.Value then
												break
											else
												if not lib.Unloaded then
													character = localPlayer.Character

													if not character then
														exitTo2 = 1
														break
													else
														humanoid = character:FindFirstChild("Humanoid")

														if not humanoid then
															exitTo2 = 1
															break
														elseif humanoid.Health <= 0 then
															exitTo2 = 1
															break
														elseif options.AutoChestMode.Value == "Simple" then
															exitTo2 = 2
															break
														else
															if options.AutoChestMode.Value == "Safe" then
																v26, v27, v28 = pairs(voidwareInternal.Chests)

																for _, value in v27, v28 do
																	if value and value:IsA("Model") and value.PrimaryPart and not voidwareInternal.Functions.IsChestOpened(value) then
																		voidwareInternal.Functions.Alert("[Auto Chest]: Looting " .. tostring(value), 1)
																		voidwareInternal.Functions.OpenChest(value)
																		task.wait(0.1)
																	end
																end

																task.wait(1)
																voidwareInternal.Functions.CollectItems(primaryPartCFrame, tonumber(options.AutoChestRadius.Value))
															end

															continue
														end
													end
												end

												break
											end
										end

										if exitTo2 == 1 then
											voidwareInternal.Functions.Alert("Player died, disabling AutoChest", 3)
											autoChestToggle = toggles.AutoChestToggle
											v22 = autoChestToggle
											setValue = autoChestToggle.SetValue
											setValue(v22, false)
											break
										elseif exitTo2 == 2 then
											continue
										end

										break
									end
								elseif exitTo == 3 then
									local exitTo4 = nil

									while true do
										v26, v27, v28 = pairs(voidwareInternal.Chests)

										for _, value in v27, v28 do
											if value and value:IsA("Model") and value.PrimaryPart and not voidwareInternal.Functions.IsChestOpened(value) then
												voidwareInternal.Functions.Alert("[Auto Chest]: Looting " .. tostring(value), 1)
												voidwareInternal.Functions.OpenChest(value)
												task.wait(0.1)
											end
										end

										task.wait(1)
										voidwareInternal.Functions.CollectItems(primaryPartCFrame, tonumber(options.AutoChestRadius.Value))
										local exitTo3 = nil

										while true do
											task.wait(1)

											if not toggles.AutoChestToggle.Value then
												break
											else
												if not lib.Unloaded then
													character = localPlayer.Character

													if not character then
														exitTo3 = 1
														break
													else
														humanoid = character:FindFirstChild("Humanoid")

														if not humanoid then
															exitTo3 = 1
															break
														elseif humanoid.Health <= 0 then
															exitTo3 = 1
															break
														elseif options.AutoChestMode.Value == "Simple" then
															exitTo3 = 2
															break
														elseif options.AutoChestMode.Value == "Safe" then
															exitTo3 = 3
															break
														else
															continue
														end
													end
												end

												break
											end
										end

										if exitTo3 == 1 then
											exitTo4 = 1
											break
										elseif exitTo3 == 2 then
											exitTo4 = 2
											break
										elseif exitTo3 == 3 then
											continue
										end

										break
									end

									if exitTo4 == 1 then
										voidwareInternal.Functions.Alert("Player died, disabling AutoChest", 3)
										autoChestToggle = toggles.AutoChestToggle
										v22 = autoChestToggle
										setValue = autoChestToggle.SetValue
										setValue(v22, false)
										return
									elseif exitTo4 == 2 then
										while true do
											v23, v24, v25 = pairs(voidwareInternal.Chests)

											for _, value in v24, v25 do
												if not value then
													continue
												end

												if not value:IsA("Model") then
													continue
												end

												if value.PrimaryPart and not voidwareInternal.Functions.IsChestOpened(value) then
													voidwareInternal.Functions.LootChest_Simple(value, primaryPartCFrame, tonumber(options.AutoChestRadius.Value))
													task.wait(options.AutoChestDelay.Value)
													if toggles.AutoChestToggle.Value then
														continue
													end
													break
												end
											end

											exitTo2 = nil

											while true do
												task.wait(1)

												if not toggles.AutoChestToggle.Value then
													break
												else
													if not lib.Unloaded then
														character = localPlayer.Character

														if not character then
															exitTo2 = 1
															break
														else
															humanoid = character:FindFirstChild("Humanoid")

															if not humanoid then
																exitTo2 = 1
																break
															elseif humanoid.Health <= 0 then
																exitTo2 = 1
																break
															elseif options.AutoChestMode.Value == "Simple" then
																exitTo2 = 2
																break
															else
																if options.AutoChestMode.Value == "Safe" then
																	v26, v27, v28 = pairs(voidwareInternal.Chests)

																	for _, value in v27, v28 do
																		if value and value:IsA("Model") and value.PrimaryPart and not voidwareInternal.Functions.IsChestOpened(value) then
																			voidwareInternal.Functions.Alert("[Auto Chest]: Looting " .. tostring(value), 1)
																			voidwareInternal.Functions.OpenChest(value)
																			task.wait(0.1)
																		end
																	end

																	task.wait(1)
																	voidwareInternal.Functions.CollectItems(primaryPartCFrame, tonumber(options.AutoChestRadius.Value))
																end

																continue
															end
														end
													end

													break
												end
											end

											if exitTo2 == 1 then
												voidwareInternal.Functions.Alert("Player died, disabling AutoChest", 3)
												toggles.AutoChestToggle:SetValue(false)
												break
											elseif exitTo2 == 2 then
												continue
											end

											break
										end
									end
								end
							end
						end
					end)

					return
				end

				alert = voidwareInternal.Functions.Alert
				str7 = "Player not alive, cannot start AutoChest!"
			end

			alert(str7, 3)
			toggles.AutoChestToggle:SetValue(false)
			return
		end
	end)

	flag5 = "SafePivot"

	voidwareInternal.Functions[flag5] = function(arg, cFrame)
		pcall(function()
			if not arg:IsA("Model") then
				if arg:IsA("BasePart") then
					arg.CFrame = cFrame
				end
			else
				arg:PivotTo(cFrame)
			end
		end)
	end

	flag5 = "GetPosition"

	voidwareInternal.Functions[flag5] = function(arg)
		if not arg:IsA("Model") then
			if arg:IsA("BasePart") then
				return arg.Position
			end
		else
			local ok2, result = pcall(function()
				return arg:GetPivot()
			end)

			if ok2 and result then
				return result.p
			end

			local basePart = arg:FindFirstChildWhichIsA("BasePart", true)
			if basePart then
				return basePart.Position
			end
		end

		return nil
	end

	flag5 = "GetCFrame"

	voidwareInternal.Functions[flag5] = function(arg)
		if not arg:IsA("Model") then
			if arg:IsA("BasePart") then
				return arg.CFrame
			end
		else
			local ok2, result = pcall(function()
				return arg:GetPivot()
			end)

			if ok2 and result then
				return result
			end

			local basePart = arg:FindFirstChildWhichIsA("BasePart", true)
			if basePart then
				return basePart.CFrame
			end
		end

		return nil
	end

	flag5 = "LootChest_Simple"

	voidwareInternal.Functions[flag5] = function(arg, arg2, arg3)
		voidwareInternal.Functions.Alert("[Auto Chest]: Looting " .. tostring(arg), 1)
		local localPlayer3 = game:GetService("Players").LocalPlayer

		if localPlayer3.Character then
			local humanoidRootPart2 = localPlayer3.Character:FindFirstChild("HumanoidRootPart")

			if humanoidRootPart2 then
				local cFrame = humanoidRootPart2.CFrame
				getMethod()

				if arg.PrimaryPart then
					humanoidRootPart2.CFrame = arg.PrimaryPart.CFrame + Vector3.new(0, 20, 0)
					voidwareInternal.Functions.OpenChest(arg)
					task.wait(0.1)
				end

				local itemDrop = arg:FindFirstChild("ItemDrop")

				if itemDrop and itemDrop:IsA("BasePart") then
					local v22, v23, v24 = ipairs(workspace.Items:GetChildren())
					local exitTo = nil
					local v25

					for _, value in v23, v24 do
						if not value.Name:lower():find("chest") then
							local v26 = voidwareInternal.Functions.GetPosition(value)

							if v26 and (v26 - itemDrop.Position).Magnitude <= arg3 then
								exitTo = 1
								break
							end
						end
					end

					if exitTo == 1 then
						while true do
							pcall(function()
								game:GetService("ReplicatedStorage").RemoteEvents.RequestStartDraggingItem:FireServer(v25)
							end)

							task.wait(0.1)
							voidwareInternal.Functions.SafePivot(v25, arg2)
							humanoidRootPart2.CFrame = cFrame
							voidwareInternal.Functions.StopDrag(v25)
							local exitTo2 = nil

							while true do
								local v26 = table.pack(Q_1())

								if v26[1] then
									v25 = v26[3]

									if not v25.Name:lower():find("chest") then
										local v27 = voidwareInternal.Functions.GetPosition(v25)

										if v27 and (v27 - itemDrop.Position).Magnitude <= arg3 then
											exitTo2 = 1
											break
										end
									end
								else
									break
								end
							end

							if exitTo2 == 1 then
								continue
							end
							break
						end
					end
				end

				humanoidRootPart2.CFrame = cFrame
				return
			end
		end
	end

	flag5 = "CollectItems"
	voidwareInternal.Functions[flag5] = luraph_undecrypted_function
	flag5 = "CreateSliderInputMiddleware"

	voidwareInternal.Functions[flag5] = function(arg, arg2)
		local metaName = arg2.metaName
		local name = arg2.name
		local default = arg2.default
		local tbl30 = {}

		local obj2 = setmetatable({ __listeners = {}, Value = 0 }, {
			__index = function(arg3, arg4)
				if arg4 == "OnChanged" then
					return function(arg5, arg6)
						table.insert(arg5.__listeners, arg6)
						arg6(arg5.Value)
					end
				end

				if arg4 == "SetValue" then
					return function(arg5, arg6)
						return tbl30:SetValue(arg6)
					end
				end
			end,
			__call = function(arg3, arg4)
				if tonumber(arg4) then
					local num = tonumber(arg4)

					if arg2.max ~= nil and tonumber(arg2.max) ~= nil and arg2.max < num then
						voidwareInternal.Functions.Alert("Its not recommended for the value to be over " .. tostring(arg2.max) .. "!")
					end

					for _, value in pairs(arg3.__listeners) do
						pcall(value, num)
					end

					return
				end

				voidwareInternal.Functions.Alert("Invalid value for " .. tostring(name))
				arg3:SetValue(arg3.Value)
			end,
		})

		tbl30 = arg:AddInput(metaName, { Text = name, Default = tostring(default) }):OnChanged(function(arg3)
			obj2(arg3)
		end)

		return obj2
	end

	local main4 = tbl4.Main
	flag5 = main4
	local v22 = main4.AddLeftGroupbox(flag5, "Plant & Build Stuff", "leaf")
	flag5 = game
	local v23 = flag5
	flag5 = flag5.GetService
	flag5 = flag5(v23, "TweenService")
	local tbl30 = {}
	local n5 = 300

	initializeParts = function()
		for i = 1, n5 do
			if n5 <= #tbl30 then
				break
			else
				local part = Instance.new("Part")
				part.Name = "BlueprintVisualizer"
				part.Size = Vector3.new(2, 0.5, 2)
				part.Color = Color3.fromRGB(0, 255, 0)
				part.Material = Enum.Material.Neon
				part.Anchored = true
				part.CanCollide = false
				part.Transparency = 1
				part.Parent = workspace
				table.insert(tbl30, part)
			end
		end
	end

	cleanVisualiser = function(arg)
		for _, value in ipairs(tbl30) do
			if value then
				if not arg then
					flag5:Create(value, TweenInfo.new(0.35, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), { Transparency = 1 }):Play()
				else
					value:Destroy()
				end
			end
		end

		if arg then
			tbl30 = {}
		end
	end

	voidwareInternal.Temp.cleanVisualiser = cleanVisualiser

	movePart = function(target, arg)
		flag5:Create(target, TweenInfo.new(0.35, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), { CFrame = CFrame.new(arg), Transparency = 0.3 }):Play()
	end

	local n6 = 1

	createVisPart = function(arg)
		if not (#tbl30 < n6) then
			local v24 = tbl30[n6]
			n6 += 1
			movePart(v24, arg)
			return
		end
	end

	visualisePlacement = luraph_undecrypted_function

	v22:AddSlider("InitialRadius", { Text = "Plant/Build Radius", Default = 130, Min = 10, Max = 300, Rounding = 1 }):OnChanged(function()
		if toggles.ShowBlueprint and toggles.ShowBlueprint.Value then
			cleanVisualiser()
			task.delay(0.1, visualisePlacement)
		end
	end)

	v22:AddSlider("AngleIncrement", { Text = "Angle Increment", Default = 2, Min = 1, Max = 180, Rounding = 1 }):OnChanged(function()
		if toggles.ShowBlueprint and toggles.ShowBlueprint.Value then
			cleanVisualiser()
			task.delay(0.1, visualisePlacement)
		end
	end)

	v22:AddSlider("PlantHeight", { Text = "Plant Height", Default = 0, Min = 0, Max = 50, Rounding = 1 }):OnChanged(function()
		if toggles.ShowBlueprint and toggles.ShowBlueprint.Value then
			cleanVisualiser()
			task.delay(0.1, visualisePlacement)
		end
	end)

	voidwareInternal.Functions.CreateSliderInputMiddleware(v22, { metaName = "PlantLimit", name = "Plant/Build Limit", default = 250, max = 1000 }):OnChanged(function()
		n5 = tonumber(options.PlantLimit.Value)

		if toggles.ShowBlueprint and toggles.ShowBlueprint.Value then
			cleanVisualiser(true)
			task.delay(0.1, visualisePlacement)
		end
	end)

	n5 = tonumber(options.PlantLimit.Value)
	v22:AddToggle("ShowBlueprint", { Text = "Show Blueprint", Default = false, Type = "Checkbox" })
	toggles.ShowBlueprint:OnChanged(function(arg)
		if not arg then
			cleanVisualiser()
		else
			visualisePlacement()
		end
	end)

	v22:AddDropdown("PlantMethod", {
		Text = "Placement Method",
		Default = "Circle",
		Values = { "Circle", "Square", "One Place" },
		Multi = false,
	}):OnChanged(function()
		if toggles.ShowBlueprint and toggles.ShowBlueprint.Value then
			cleanVisualiser()
			task.delay(0.1, visualisePlacement)
		end
	end)

	v22:AddButton("Plant Saplings", function()
		local value = options.PlantMethod and options.PlantMethod.Value
		voidwareInternal.Functions.PlantSaplingsSpiral((value or "Circle") == "One Place")
	end)

	local function fn11()
		local inventory = game.Players.LocalPlayer:WaitForChild("Inventory")
		local n7

		if not (options.PlantLimit ~= nil and options.PlantLimit.Value) then
			n7 = 250
		else
			n7 = tonumber(options.PlantLimit.Value) or 250
		end

		ensureWallBlueprint = function()
			local list2 = {}
			for _, value in pairs(inventory:GetChildren()) do
				if value.Name == "Log Wall Blueprint" then
					if value.ClassName == "Model" and value.PrimaryPart then
						table.insert(list2, value)
						if n7 <= #list2 then
							voidwareInternal.Functions.Alert("Limit reached! Stopping the gathering of blueprints...")
							break
						end
					end
				elseif value.Name == "Farm Plot Blueprint" and value.ClassName == "Model" and value.PrimaryPart then
					table.insert(list2, value)
					if n7 <= #list2 then
						voidwareInternal.Functions.Alert("Limit reached! Stopping the gathering of blueprints...")
						break
					end
				end
			end

			return list2
		end

		local alecCircle = workspace.Map:WaitForChild("Campground"):WaitForChild("alecCircle")

		if alecCircle then
			local v24 = getModelCenter(alecCircle)

			if v24 then
				local n8

				if not (options.InitialRadius and options.InitialRadius.Value) then
					n8 = 80
				else
					n8 = tonumber(options.InitialRadius.Value) or 80

					if n8 > 80 then
						voidwareInternal.Functions.Alert("Set initial radius to 80 (Max)", 3)
						n8 = 80
					end
				end

				local n9 = n8 + 100

				placeWall = function(arg, arg2, arg3)
					print("Attempting to place at", arg2)
					local tbl31 = {}
					local tbl32 = { Valid = true, CFrame = CFrame.new(arg2) * arg3, Position = Vector3.new(arg2.X, arg2.Y, arg2.Z) }
					tbl31[1] = arg
					tbl31[2] = tbl32
					tbl31[3] = arg3
					local response = game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlaceStructure"):InvokeServer(unpack(tbl31))

					if not response then
						local v25 = warn
						local error_ = response and response.Error or "Unknown error"
						v25("Failed to place wall: " .. error_)
					elseif not response.Success then
						warn("Failed to place wall: " .. (response and response.Error or "Unknown error"))
					else
						warn(string.format("Placed wall at (%.1f, %.1f, %.1f)", arg2.X, arg2.Y, arg2.Z))
					end
				end

				local v25 = ensureWallBlueprint()
				voidwareInternal.Functions.Alert("Placing " .. tostring(#v25) .. " blueprints in square...")

				task.spawn(function()
					local v26 = n8

					while v26 <= n9 do
						if not lib.Unloaded then
							if #v25 == 0 then
								voidwareInternal.Functions.Alert("No Log Wall Blueprints available!", 5)
								break
							else
								local n10 = v26 * 2
								local n11 = math.floor(n10 / 10)

								if n11 < 2 then
									n11 = 2
								end

								local vector_3 = Vector3.new(0, 0, -1)
								local cframe = CFrame.lookAlong(Vector3.new(0, 0, 0), vector_3)

								for i = 1, n11 do
									local n12 = v24.Z - v26
									local n13 = v24.X - v26 + (i - 1) / (n11 - 1) * n10
									local y = v24.Y
									local n14

									if not (options.PlantHeight and options.PlantHeight.Value) then
										n14 = 0
									else
										n14 = tonumber(options.PlantHeight.Value) or 0
									end

									local vector_4 = Vector3.new(n13, y + n14, n12)
									local v27 = table.remove(v25, 1)

									if v27 and v27.Parent and v27.PrimaryPart then
										placeWall(v27, vector_4, cframe)
										task.wait(0.1)

										if #v25 == 0 then
											v25 = ensureWallBlueprint()
											if #v25 == 0 then
												voidwareInternal.Functions.Alert("No more Log Wall Blueprints available!", 5)
												break
											end
										end
									end
								end

								local vector_4 = Vector3.new(1, 0, 0)
								local cframe2 = CFrame.lookAlong(Vector3.new(0, 0, 0), vector_4)
								local exitTo = nil

								for i = 1, n11 - 1 do
									local n12 = v24.Z - v26 + (i - 1) / (n11 - 2) * n10
									local n13 = v24.X + v26
									local y = v24.Y
									local n14

									if not (options.PlantHeight and options.PlantHeight.Value) then
										n14 = 0
									else
										n14 = tonumber(options.PlantHeight.Value) or 0
									end

									local vector_5 = Vector3.new(n13, y + n14, n12)
									local v27 = table.remove(v25, 1)

									if v27 and v27.Parent and v27.PrimaryPart then
										placeWall(v27, vector_5, cframe2)
										task.wait(0.1)

										if #v25 == 0 then
											v25 = ensureWallBlueprint()
											if #v25 == 0 then
												exitTo = 1
												break
											end
										end
									end
								end

								local vector_5, n12, n13, n14

								if exitTo == 1 then
									voidwareInternal.Functions.Alert("No more Log Wall Blueprints available!", 5)
									vector_5 = Vector3.new
									n12 = 0
									n13 = 0
									n14 = 1
								else
									vector_5 = Vector3.new
									n12 = 0
									n13 = 0
									n14 = 1
								end

								local v27 = vector_5(n12, n13, n14)
								local cframe3 = CFrame.lookAlong(Vector3.new(0, 0, 0), v27)

								for i = n11, 2, -1 do
									local n15 = v24.Z + v26
									local n16 = v24.X - v26 + (n11 - i) / (n11 - 1) * n10
									local y = v24.Y
									local n17

									if not (options.PlantHeight and options.PlantHeight.Value) then
										n17 = 0
									else
										n17 = tonumber(options.PlantHeight.Value) or 0
									end

									local vector_6 = Vector3.new(n16, y + n17, n15)
									local v28 = table.remove(v25, 1)

									if v28 and v28.Parent and v28.PrimaryPart then
										placeWall(v28, vector_6, cframe3)
										task.wait(0.1)

										if #v25 == 0 then
											v25 = ensureWallBlueprint()
											if #v25 == 0 then
												voidwareInternal.Functions.Alert("No more Log Wall Blueprints available!", 5)
												break
											end
										end
									end
								end

								local vector_6 = Vector3.new(-1, 0, 0)
								local cframe4 = CFrame.lookAlong(Vector3.new(0, 0, 0), vector_6)
								local exitTo2 = nil

								for i = n11 - 1, 2, -1 do
									local n15 = v24.Z - v26 + (n11 - i) / (n11 - 2) * n10
									local n16 = v24.X - v26
									local y = v24.Y
									local n17

									if not (options.PlantHeight and options.PlantHeight.Value) then
										n17 = 0
									else
										n17 = tonumber(options.PlantHeight.Value) or 0
									end

									local vector_7 = Vector3.new(n16, y + n17, n15)
									local v28 = table.remove(v25, 1)

									if v28 and v28.Parent and v28.PrimaryPart then
										placeWall(v28, vector_7, cframe4)
										task.wait(0.1)

										if #v25 == 0 then
											v25 = ensureWallBlueprint()
											if #v25 == 0 then
												exitTo2 = 1
												break
											end
										end
									end
								end

								local wait_2

								if exitTo2 == 1 then
									voidwareInternal.Functions.Alert("No more Log Wall Blueprints available!", 5)
									v26 += 10
									wait_2 = task.wait
								else
									v26 += 10
									wait_2 = task.wait
								end

								wait_2(1)
								continue
							end
						end

						break
					end

					if n9 < v26 then
						voidwareInternal.Functions.Alert("Reached maximum radius for placing walls!", 5)
					end
				end)

				return
			end

			voidwareInternal.Functions.Alert("AlecCircle has no parts to determine center!", 5)
			return
		end

		voidwareInternal.Functions.Alert("AlecCircle not found!", 5)
	end

	local function fn12()
		if (options.PlantMethod and options.PlantMethod.Value or "Circle") == "Square" then
			fn11()
			return
		end
		local inventory = game.Players.LocalPlayer:WaitForChild("Inventory")
		local n7

		if not (options.PlantLimit ~= nil and options.PlantLimit.Value) then
			n7 = 250
		else
			n7 = tonumber(options.PlantLimit.Value) or 250
		end

		ensureWallBlueprint = function()
			local list2 = {}
			for _, value in pairs(inventory:GetChildren()) do
				if value.Name == "Log Wall Blueprint" then
					if value.ClassName == "Model" and value.PrimaryPart then
						table.insert(list2, value)
						if n7 <= #list2 then
							voidwareInternal.Functions.Alert("Limit reached! Stopping the gathering of blueprints...")
							break
						end
					end
				elseif value.Name == "Farm Plot Blueprint" and value.ClassName == "Model" and value.PrimaryPart then
					table.insert(list2, value)
					if n7 <= #list2 then
						voidwareInternal.Functions.Alert("Limit reached! Stopping the gathering of blueprints...")
						break
					end
				end
			end

			return list2
		end

		local alecCircle = workspace.Map:WaitForChild("Campground"):WaitForChild("alecCircle")

		if alecCircle then
			local v24 = getModelCenter(alecCircle)

			if v24 then
				local n8

				if not (options.InitialRadius and options.InitialRadius.Value) then
					n8 = 80
				else
					n8 = tonumber(options.InitialRadius.Value) or 80

					if n8 > 80 then
						voidwareInternal.Functions.Alert("Set initial radius to 80 (Max)", 3)
						n8 = 80
					end
				end

				local n9 = n8 + 100

				placeWall = function(arg, arg2, arg3)
					print("Attempting to place at", arg2)
					local tbl31 = {}
					local tbl32 = { Valid = true, CFrame = CFrame.new(arg2) * arg3, Position = vector.create(arg2.X, arg2.Y, arg2.Z) }
					tbl31[1] = arg
					tbl31[2] = tbl32
					tbl31[3] = arg3
					local response = game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlaceStructure"):InvokeServer(unpack(tbl31))

					if not response then
						local v25 = warn
						local error_ = response and response.Error or "Unknown error"
						v25("Failed to place wall: " .. error_)
					elseif not response.Success then
						warn("Failed to place wall: " .. (response and response.Error or "Unknown error"))
					else
						warn(string.format("Placed wall at (%.1f, %.1f, %.1f)", arg2.X, arg2.Y, arg2.Z))
					end
				end

				local v25 = ensureWallBlueprint()
				voidwareInternal.Functions.Alert("Placing " .. tostring(#v25) .. " blueprints...")

				task.spawn(function()
					local v26 = n8

					while v26 <= n9 do
						if not lib.Unloaded then
							if #v25 == 0 then
								voidwareInternal.Functions.Alert("No Log Wall Blueprints available!", 5)
								break
							else
								local n10 = math.floor(2 * math.pi * v26 / 10)
								local n11 = 2 * math.pi / n10

								for i = 1, n10 do
									local n12 = i * n11
									local n13 = v24.X + v26 * math.cos(n12)
									local n14 = v24.Z + v26 * math.sin(n12)
									local v27 = n13
									local y = v24.Y
									local n15

									if not (options.PlantHeight and options.PlantHeight.Value) then
										n15 = 0
									else
										n15 = tonumber(options.PlantHeight.Value) or 0
									end

									local vector_3 = Vector3.new(v27, y + n15, n14)

									if not vector_3 then
										local alert = voidwareInternal.Functions.Alert
										local str7 = "Invalid ground at (%.1f, %.1f, %.1f)"
										local v28 = n13
										local y2 = v24.Y
										local n16

										if not (options.PlantHeight and options.PlantHeight.Value) then
											n16 = 0
										else
											n16 = tonumber(options.PlantHeight.Value)

											if not n16 then
												n16 = 0
												alert(string.format(str7, v28, y2 + n16, n14), 3)
												continue
											end
										end

										alert(string.format(str7, v28, y2 + n16, n14), 3)
									else
										local v28 = table.remove(v25, 1)

										if v28 and v28.Parent and v28.PrimaryPart then
											local unit = (Vector3.new(n13, 0, n14) - Vector3.new(v24.X, 0, v24.Z)).Unit
											local cframe = CFrame.lookAlong(Vector3.new(0, 0, 0), unit)
											placeWall(v28, vector_3, cframe)
											task.wait(0.1)

											if #v25 == 0 then
												v25 = ensureWallBlueprint()
												if #v25 == 0 then
													voidwareInternal.Functions.Alert("No more Log Wall Blueprints available!", 5)
													break
												end
											end
										end
									end
								end

								v26 += 10
								task.wait(1)
								continue
							end
						end

						break
					end

					if n9 < v26 then
						voidwareInternal.Functions.Alert("Reached maximum radius for placing walls!", 5)
					end
				end)

				return
			end

			voidwareInternal.Functions.Alert("AlecCircle has no parts to determine center!", 5)
			return
		end

		voidwareInternal.Functions.Alert("AlecCircle not found!", 5)
	end

	v22:AddButton("Build Log Walls in Circle", function()
		fn12()
	end)

	flag5 = tbl4.Main
	tbl30 = flag5
	flag5 = flag5.AddLeftGroupbox
	n5 = "Bring Settings"
	flag5 = flag5(tbl30, n5, "settings")
	n5 = flag5
	tbl30 = flag5.AddToggle
	n6 = { Text = "Use Freecam for Bring Items", Default = true }
	tbl30(n5, "UseFreecamForBring", n6)
	n5 = flag5
	tbl30 = flag5.AddToggle

	n6 = {
		Text = "Untouchable by Others",
		Default = false,
		Desc = "Makes the brought items untouchable by other players",
	}

	tbl30(n5, "DontStopDrag", n6)
	n5 = flag5
	tbl30 = flag5.AddDropdown

	n6 = {
		Text = "Bring Method",
		Default = "Ultra Fast",
		Values = { "Slow", "Fast", "Ultra Fast" },
		Multi = false,
	}

	tbl30(n5, "BringMethodValue", n6)
	n5 = flag5
	tbl30 = flag5.AddDropdown
	n6 = { Text = "Bring Location", Values = { "Player", "Workbench", "Fire" }, Default = "Player" }
	tbl30 = tbl30(n5, "BringSettingsLocation", n6)
	n5 = voidwareInternal.Functions
	local str7 = "CreateBringSettingsDropdown"

	n6 = function()
	end

	n5[str7] = n6
	n5 = voidwareInternal.Functions
	n5 = n5.CreateSliderInputMiddleware
	n6 = { metaName = "MaxPerItem", name = "Max Per Item", default = 100, max = 500 }
	n5(flag5, n6)
	n5 = voidwareInternal.Functions
	n5 = n5.CreateSliderInputMiddleware
	n6 = { metaName = "BringCooldown", name = "Bring Cooldown", default = 1, max = 10 }
	n5(flag5, n6)
	n5 = flag5.AddToggle
	n6 = "NoBringLimit"
	n5 = n5(flag5, n6, { Text = "No Bring Amount Limit", Default = false })
	local v24 = n5
	n5 = n5.OnChanged

	n6 = function(arg)
		if arg then
			voidwareInternal.Functions.Alert("Warning this might result into lag spikes/fps drops!", 3)
		end
	end

	n5(v24, n6)
	n5 = voidwareInternal.Functions
	n5 = n5.CreateSliderInputMiddleware
	n6 = { metaName = "BringHeight", name = "Bring Height", default = 20, max = 100 }
	n5(flag5, n6)
	tbl30 = voidwareInternal.Functions
	n5 = "GetNetworkStatus"

	tbl30[n5] = function(arg)
		local ok2, result = pcall(function()
			if arg.PrimaryPart then
				return isnetworkowner(arg.PrimaryPart)
			end
			return false
		end)

		return ok2 and result
	end

	tbl30 = voidwareInternal.Functions
	n5 = "RequestDrag"

	tbl30[n5] = function(arg)
		game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(arg)

		local ok2, result = pcall(function()
			if arg.PrimaryPart then
				return isnetworkowner(arg.PrimaryPart)
			end
			return false
		end)

		if ok2 then
			task.spawn(function()
				local wait_2 = task.wait
				local n7 = 0.1

				while true do
					wait_2(n7)

					pcall(function()
						game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(arg)
					end)

					if T_1 <= 0 then
						if Q_1 >= H_1 then
							wait_2 = task.wait
							continue
						end
						break
					else
						if Q_1 <= H_1 then
							wait_2 = task.wait
							continue
						end
						break
					end
				end
			end)

			return result
		end

		print(arg, result)
		return true
	end

	tbl30 = voidwareInternal.Functions
	n5 = "StopDrag"

	tbl30[n5] = function(arg)
		if toggles.DontStopDrag ~= nil and toggles.DontStopDrag.Value then
			return
		end

		game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("StopDraggingItem"):FireServer(arg)
	end

	tbl30 = voidwareInternal.Functions
	n5 = "GetBringLocation"

	tbl30[n5] = function()
		local str8 = options.BringSettingsLocation and options.BringSettingsLocation.Value or "Player"
		local n7

		if str8 == "Player" then
			local n8

			if not localPlayer.Character then
				n8 = currentCamera.CFrame + Vector3.new(0, 10, 0)
			else
				n8 = localPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0) or currentCamera.CFrame + Vector3.new(0, 10, 0)
			end

			n7 = n8
			if n7 then
				return n7
			end
		else
			local v25 = handlers[str8]()

			if v25 then
				local n8 = 0
				local n9

				if not (options.BringHeight and options.BringHeight.Value) then
					n9 = 0
				else
					n9 = tonumber(options.BringHeight.Value) or 0
				end

				n7 = v25 + Vector3.new(n8, n9, 0)
				if n7 then
					return n7
				end
			end
		end

		voidwareInternal.Functions.Alert("Critical error in finding a location to bring the items â��")
	end

	tbl30 = function(arg)
		local translation

		if not (lib.GetTranslation ~= nil) then
			translation = arg
		elseif not (type(lib.GetTranslation) == "function") then
			translation = arg
			return translation
		else
			translation = lib:GetTranslation(arg)
			if not translation then
				translation = arg
				return translation
			end
		end

		return translation
	end

	translate = tbl30
	tbl30 = nil
	n5 = voidwareInternal.Functions
	local str8 = "CreateStopButton"

	n6 = function(arg)
		if tbl30 then
			pcall(function()
				tbl30:Clean()
			end)
		end

		assert(arg ~= nil and type(arg) == "function", "cancelFunc not set or not 'function'")
		local localPlayer3 = players.LocalPlayer
		local v25 = index.new()

		pcall(function()
			local children, v26, v27 = localPlayer3.PlayerGui:GetChildren()

			for _, value in v26, v27 do
				if value.Name == "StopButtonGUI" then
					value:Destroy()
				end
			end
		end)

		local screenGui = Instance.new("ScreenGui")
		screenGui.Name = "StopButtonGUI"
		screenGui.ResetOnSpawn = false
		screenGui.Parent = localPlayer3:WaitForChild("PlayerGui")
		local textButton = Instance.new("TextButton")
		textButton.Size = UDim2.new(0, 100, 0, 40)
		textButton.Position = UDim2.new(0.5, 0, 1, -60)
		textButton.AnchorPoint = Vector2.new(0.5, 1)
		textButton.Text = translate("Stop")
		textButton.TextSize = 24
		textButton.Font = Enum.Font.FredokaOne
		textButton.TextColor3 = Color3.fromRGB(255, 255, 255)
		textButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
		textButton.BorderSizePixel = 0
		local uiCorner = Instance.new("UICorner")
		uiCorner.CornerRadius = UDim.new(0, 12)
		uiCorner.Parent = textButton
		textButton.Parent = screenGui
		local textLabel, uiCorner2

		if not userInputService.TouchEnabled then
			textLabel = Instance.new("TextLabel")
			textLabel.Size = UDim2.new(0, 24, 0, 24)
			textLabel.Position = UDim2.new(1, -12, 0, -12)
			textLabel.AnchorPoint = Vector2.new(0.5, 0.5)
			textLabel.Text = "P"
			textLabel.TextSize = 18
			textLabel.Font = Enum.Font.FredokaOne
			textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
			textLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
			textLabel.BorderSizePixel = 0
			uiCorner2 = Instance.new("UICorner")
			uiCorner2.CornerRadius = UDim.new(0.5, 0)
			uiCorner2.Parent = textLabel
			textLabel.Parent = textButton
		elseif userInputService.MouseEnabled then
			textLabel = Instance.new("TextLabel")
			textLabel.Size = UDim2.new(0, 24, 0, 24)
			textLabel.Position = UDim2.new(1, -12, 0, -12)
			textLabel.AnchorPoint = Vector2.new(0.5, 0.5)
			textLabel.Text = "P"
			textLabel.TextSize = 18
			textLabel.Font = Enum.Font.FredokaOne
			textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
			textLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
			textLabel.BorderSizePixel = 0
			uiCorner2 = Instance.new("UICorner")
			uiCorner2.CornerRadius = UDim.new(0.5, 0)
			uiCorner2.Parent = textLabel
			textLabel.Parent = textButton
			tbl30 = v25

			v25:Add(function()
				pcall(arg)
			end)

			v25:Add(function()
				pcall(function()
					local children, v26, v27 = localPlayer3.PlayerGui:GetChildren()

					for _, value in v26, v27 do
						if value.Name == "StopButtonGUI" then
							value:Destroy()
						end
					end
				end)
			end)

			v25:Add(textButton.Activated:Connect(function()
				local ok2, result = pcall(function()
					screenGui:Destroy()
				end)

				if not ok2 then
					warn(result)
				end

				v25:Clean()
				pcall(arg, true)
				tbl30 = nil

				pcall(function()
					local children, v26, v27 = localPlayer3.PlayerGui:GetChildren()

					for _, value in v26, v27 do
						if value.Name == "StopButtonGUI" then
							value:Destroy()
						end
					end
				end)

				voidwareInternal.Functions.Alert("Process stopped by Stop button!", 3)
			end))

			v25:Add(userInputService.InputBegan:Connect(function(input, gameProcessed)
				if not gameProcessed and input.KeyCode == Enum.KeyCode.P then
					pcall(function()
						screenGui:Destroy()
					end)

					v25:Clean()
					pcall(arg, true)
					tbl30 = nil

					pcall(function()
						local children, v26, v27 = localPlayer3.PlayerGui:GetChildren()

						for _, value in v26, v27 do
							if value.Name == "StopButtonGUI" then
								value:Destroy()
							end
						end
					end)

					voidwareInternal.Functions.Alert("Process stopped by keybind (P)!", 3)
				end
			end))

			v25:Add(function()
				pcall(function()
					screenGui:Destroy()
				end)
			end)

			return v25
		end

		tbl30 = v25

		v25:Add(function()
			pcall(arg)
		end)

		v25:Add(function()
			pcall(function()
				local children, v26, v27 = localPlayer3.PlayerGui:GetChildren()

				for _, value in v26, v27 do
					if value.Name == "StopButtonGUI" then
						value:Destroy()
					end
				end
			end)
		end)

		v25:Add(textButton.Activated:Connect(function()
			local ok2, result = pcall(function()
				screenGui:Destroy()
			end)

			if not ok2 then
				warn(result)
			end

			v25:Clean()
			pcall(arg, true)
			tbl30 = nil

			pcall(function()
				local children, v26, v27 = localPlayer3.PlayerGui:GetChildren()

				for _, value in v26, v27 do
					if value.Name == "StopButtonGUI" then
						value:Destroy()
					end
				end
			end)

			voidwareInternal.Functions.Alert("Process stopped by Stop button!", 3)
		end))

		v25:Add(userInputService.InputBegan:Connect(function(input, gameProcessed)
			if not gameProcessed and input.KeyCode == Enum.KeyCode.P then
				pcall(function()
					screenGui:Destroy()
				end)

				v25:Clean()
				pcall(arg, true)
				tbl30 = nil

				pcall(function()
					local children, v26, v27 = localPlayer3.PlayerGui:GetChildren()

					for _, value in v26, v27 do
						if value.Name == "StopButtonGUI" then
							value:Destroy()
						end
					end
				end)

				voidwareInternal.Functions.Alert("Process stopped by keybind (P)!", 3)
			end
		end))

		v25:Add(function()
			pcall(function()
				screenGui:Destroy()
			end)
		end)

		return v25
	end

	n5[str8] = n6
	n5 = game
	local v25 = n5
	n5 = n5.GetService
	n6 = "UserInputService"
	n5 = n5(v25, n6)
	local v26 = game
	n6 = v26
	v26.GetService(n6, "Players")
	n6 = game
	local v27 = n6
	n6 = n6.GetService
	n6 = n6(v27, "RunService")
	local remoteEvents3 = game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents")
	voidwareInternal.Functions.BringItems = luraph_undecrypted_function
	local leftGroupbox6 = tbl4.Main:AddLeftGroupbox("Bring Cultists", "person-standing")
	voidwareInternal.Functions.CreateCustomDropdown(leftGroupbox6, "BringCultistDropdown", { Text = "Cultist Choice", Values = tbl15, Multi = true, Default = "ALL_OPTIONS" })

	leftGroupbox6:AddButton("Bring Cultists", function()
		voidwareInternal.Functions.BringItems("Cultists", options.BringCultistDropdown.Value)
	end)

	local leftGroupbox7 = tbl4.Main:AddLeftGroupbox("Bring Meteor Items", "asterisk")
	local tbl31 = { "Raw Obsidiron Ore", "Meteor Shard", "Scalding Obsidiron Ingot" }
	voidwareInternal.Functions.CreateCustomDropdown(leftGroupbox7, "MeteorItemsDropdown", { Text = "Items Choice", Values = tbl31, Multi = true, Default = tbl31 })

	leftGroupbox7:AddButton("Bring Meteor Items", function()
		voidwareInternal.Functions.BringItems("MeteorItems", options.MeteorItemsDropdown.Value)
	end)

	local leftGroupbox8 = tbl4.Main:AddLeftGroupbox("Bring Fuel [BETA]", "flame")
	voidwareInternal.Functions.CreateBringSettingsDropdown(leftGroupbox8)

	voidwareInternal.Functions.CreateCustomDropdown(leftGroupbox8, "BringFuelDropdown", {
		Text = "Fuel",
		Values = tbl7,
		Multi = true,
		Default = { "Coal", "Biofuel", "Oil Barrel", "Fuel Canister", "Log", "Chair" },
	})

	leftGroupbox8:AddButton("Bring Fuel [BETA]", function()
		voidwareInternal.Functions.BringItems("Fuel", options.BringFuelDropdown.Value, nil, true)
	end)

	leftGroupbox8:AddButton("Bring Logs [BETA]", function()
		voidwareInternal.Functions.BringItems("Fuel", { "Log" }, true)
	end)

	local leftGroupbox9 = tbl4.Main:AddLeftGroupbox("Bring Food", "carrot")
	voidwareInternal.Functions.CreateBringSettingsDropdown(leftGroupbox9)
	local values = tbl8

	pcall(function()
		table.remove(values, table.find(values, "MedKit"))
		table.remove(values, table.find(values, "Bandage"))
	end)

	voidwareInternal.Functions.CreateCustomDropdown(leftGroupbox9, "BringFoodDropdown", { Text = "Food", Values = values, Multi = true, Default = { "Carrot", "Apple", "Cake" } })

	leftGroupbox9:AddButton("Bring Food", function()
		voidwareInternal.Functions.BringItems("Food", options.BringFoodDropdown.Value)
	end)

	local leftGroupbox10 = tbl4.Main:AddLeftGroupbox("Bring Healing", "cross")
	voidwareInternal.Functions.CreateBringSettingsDropdown(leftGroupbox10)
	voidwareInternal.Functions.CreateCustomDropdown(leftGroupbox10, "BringHealingDropdown", { Text = "Healing", Values = { "MedKit", "Bandage" }, Multi = true, Default = {} })

	leftGroupbox10:AddButton("Bring Healing", function()
		voidwareInternal.Functions.BringItems("Healing", options.BringHealingDropdown.Value)
	end)

	local leftGroupbox11 = tbl4.Main:AddLeftGroupbox("Bring Gears", "cog")
	voidwareInternal.Functions.CreateBringSettingsDropdown(leftGroupbox11)
	voidwareInternal.Functions.CreateCustomDropdown(leftGroupbox11, "BringGearsDropdown", { Text = "Gears", Values = tbl6, Multi = true, Default = tbl6 })

	leftGroupbox11:AddButton("Bring Gears", function()
		voidwareInternal.Functions.BringItems("Gears", options.BringGearsDropdown.Value)
	end)

	local leftGroupbox12 = tbl4.Main:AddLeftGroupbox("Bring Guns & Armor", "biceps-flexed")
	voidwareInternal.Functions.CreateBringSettingsDropdown(leftGroupbox12)

	voidwareInternal.Functions.CreateCustomDropdown(leftGroupbox12, "BringGunsArmorDropdown", {
		Text = "Guns & Armor",
		Values = tbl9,
		Multi = true,
		Default = {
			"Laser Sword",
			"Raygun",
			"Ice Axe",
			"Ice Sword",
			"Chainsaw",
			"Strong Axe",
			"Good Axe",
			"Spear",
			"Leather Body",
			"Iron Body",
			"Riot Shield",
		},
	})

	leftGroupbox12:AddButton("Bring Guns & Armor", function()
		voidwareInternal.Functions.BringItems("Guns & Armor", options.BringGunsArmorDropdown.Value)
	end)

	local leftGroupbox13 = tbl4.Main:AddLeftGroupbox("Bring Others", "circle-question-mark")
	voidwareInternal.Functions.CreateBringSettingsDropdown(leftGroupbox13)

	voidwareInternal.Functions.CreateCustomDropdown(leftGroupbox13, "BringOthersDropdown", {
		Text = "Others",
		Values = tbl10,
		Multi = true,
		Default = { "Diamond", "Gem of the Forest Fragment" },
	})

	leftGroupbox13:AddButton("Bring Others", function()
		voidwareInternal.Functions.BringItems("Others", options.BringOthersDropdown.Value)
	end)

	local leftGroupbox14 = tbl4.Main:AddLeftGroupbox("Entity Godmode", "brick-wall-shield")

	leftGroupbox14:AddButton("Become Invincible", function()
		if flag3 then
			voidwareInternal.Functions.Alert("You are now invincible 🔥 You also can't die from hunger!", 3)
			local damagePlayer = game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):FindFirstChild("DamagePlayer")

			if damagePlayer then
				damagePlayer:FireServer(-math.huge)
			end

			return
		end

		voidwareInternal.Functions.Alert(str, 3)
	end, "Makes you unhitable by other entities \n You also can't die from hunger 🔥")

	leftGroupbox14:AddToggle("EntityGodmode", { Text = "Enabled", Default = false })
	leftGroupbox14:AddSlider("HipHeightChanger", { Text = "Hip Height Changer", Default = 20, Min = 1, Max = 50, Rounding = 1 })

	toggles.EntityGodmode:OnChanged(function(arg)
		if not arg then
			pcall(function()
				task.canel(nil)
			end)

			localPlayer.Character:FindFirstChildOfClass("Humanoid").HipHeight = 0
		else
			voidwareInternal.Functions.Alert("Its recommended for the hip height to be at least 25", 2)

			lib:GiveSignal(localPlayer.Character:FindFirstChildOfClass("Humanoid"):GetPropertyChangedSignal("HipHeight"):Connect(function()
				if toggles.EntityGodmode and toggles.EntityGodmode.Value then
					localPlayer.Character:FindFirstChildOfClass("Humanoid").HipHeight = tonumber(options.HipHeightChanger.Value)
					return
				end
			end))

			localPlayer.Character:FindFirstChildOfClass("Humanoid").HipHeight = tonumber(options.HipHeightChanger.Value)
		end
	end)

	options.HipHeightChanger:OnChanged(function()
		if toggles.EntityGodmode.Value then
			localPlayer.Character:FindFirstChildOfClass("Humanoid").HipHeight = tonumber(options.HipHeightChanger.Value)
			return
		end
	end)

	local leftGroupbox15 = tbl4.Main:AddLeftGroupbox("Aura", "sword")
	leftGroupbox15:AddToggle("KillAuraToggle", { Text = "Kill Aura", Default = false })
	leftGroupbox15:AddToggle("IceAuraToggle", { Text = "Ice Aura", Default = false })
	leftGroupbox15:AddToggle("OreAuraToggle", { Text = "Ore Aura", Default = false })
	leftGroupbox15:AddToggle("RangeCircleToggle", { Text = "Range Circle", Default = false }):AddColorPicker("RangeCircleColor", { Default = Color3.fromRGB(255, 149, 0) })
	local meshPart = nil

	createRangeCircle = function()
		local ok2, result = pcall(function()
			meshPart = Instance.new("MeshPart")
			meshPart.Name = "RangeCircle"
			meshPart.MeshId = "rbxassetid://3726303797"
			meshPart.Color = Color3.fromRGB(255, 255, 255)
			meshPart.CanCollide = false
			meshPart.CanQuery = false
			meshPart.Anchored = true
			meshPart.Material = Enum.Material.Neon
			meshPart.Size = Vector3.new(0.7, 0.01, 0.7)
			meshPart.Parent = currentCamera
		end)

		if not ok2 then
			pcall(function()
				if meshPart then
					meshPart:Destroy()
					meshPart = nil
				end

				voidwareInternal.Functions.Alert("There was an error creating the circle. Disabling...", 2)
			end)
		end

		return ok2, meshPart
	end

	local tbl32 = {
		Range = 10,
		RangeType = "Aura",
		Object = meshPart,
		Color = Color3.fromRGB(255, 255, 255),
		update = function()
			(function(Z,l,arg,M) return function()if Z~=nil and Z==true and not(l.Object~=nil and l.Object.Parent~=nil)and not(arg[2][arg[1]]~=nil and arg[2][arg[1]].Parent~=nil)and not M[2][M[1]]:FindFirstChild("RangeCircle")then print("creation");local W,p=createRangeCircle();if W then l.Object=p;arg[2][arg[1]]=p;end;elseif Z==false then l.Object=nil;pcall(function()arg[2][arg[1]]:Destroy();end);else l.Object=l.Object or M[2][M[1]]:FindFirstChild("RangeCircle");arg[2][arg[1]]=l.Object;end;if not arg[2][arg[1]]then return;end;l:colorSync();arg[2][arg[1]].Color=l.Color;l:syncRangeType();l:rangeSync();l:syncLocation(true);end end)((v3),(r1),(up0),(up1))()
		end,
		syncRangeType = function(arg)
			if not toggles.AutoChopTrees then
				if not toggles.KillAuraToggle then
					arg.RangeType = ""
				elseif not toggles.KillAuraToggle.Value then
					arg.RangeType = ""
					return
				else
					arg.RangeType = "Aura"
				end
			elseif not toggles.AutoChopTrees.Value then
				if not toggles.KillAuraToggle then
					arg.RangeType = ""
				elseif not toggles.KillAuraToggle.Value then
					arg.RangeType = ""
					return
				else
					arg.RangeType = "Aura"
				end
			else
				arg.RangeType = "TreeFarm"
			end
		end,
		syncLocation = function(options2, arg)
			if localPlayer.Character ~= nil then
				if meshPart ~= nil and meshPart.Parent ~= nil then
					local humanoidRootPart2 = localPlayer.Character:FindFirstChild("HumanoidRootPart")
					local humanoid = localPlayer.Character:FindFirstChild("Humanoid")

					if humanoidRootPart2 ~= nil and humanoid ~= nil then
						meshPart.Parent = currentCamera

						tbl22:Tween(meshPart, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
							Position = humanoidRootPart2.Position - Vector3.new(0, humanoid.HipHeight, 0),
							Size = Vector3.new(options2.Range * 0.7, 0.01, options2.Range * 0.7),
						})

						return
					end

					return warn("[syncLocation]: Ignoring due to no hrp/hum!")
				end

				if not arg then
					warn("[syncLocation]: Ignoring due to no circle part!")
				end

				return
			end

			return warn("[syncLocation]: Ignoring due to no character!")
		end,
		rangeSync = function(arg)
			if arg.RangeType == "TreeFarm" then
				if options.AutoChopTreesRange ~= nil then
					arg.Range = tonumber(options.AutoChopTreesRange.Value)
				elseif arg.RangeType == "Aura" then
					if options.KillAuraRange ~= nil then
						arg.Range = tonumber(options.KillAuraRange.Value)
					else
						arg.Range = 0
					end
				else
					arg.Range = 0
					arg.Range = arg.Range / 3
					return
				end
			elseif arg.RangeType == "Aura" then
				if options.KillAuraRange ~= nil then
					arg.Range = tonumber(options.KillAuraRange.Value)
				else
					arg.Range = 0
				end
			else
				arg.Range = 0
				arg.Range = arg.Range / 3
				return
			end

			arg.Range = arg.Range / 3
		end,
		colorSync = function(arg)
			if options.RangeCircleColor then
				arg.Color = options.RangeCircleColor.Value
				return
			end
		end,
	}

	voidwareInternal.Other = voidwareInternal.Other or {}
	local heartbeat = n6.Heartbeat
	error("devirt: value <LuaFunc> in an expression (at 0:2825)")
end

local function recovered_proto_p_1(arg, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, ...)
	return ({
		[152] = bit32.countlz,
		[121] = "Folder",
		[37] = "delay",
		[82] = "setfenv",
		[113] = "ClassName",
		[3] = string,
		[54] = identifyexecutor,
		[151] = ":(%d+)[:\r\n]",
		[14] = "rep",
		[107] = "Scale",
		[160] = "xXHrTJfVT",
		[159] = " --[[%s]] return setfenv(function(...) return %s(...) end, setmetatable({ [\"%s\"] = ... }, { __index = getfenv((...)) })) ",
		[133] = Enum,
		[65] = "lastlinedefined",
		[85] = "pcall",
		[35] = "insert",
		[150] = "Clone",
		[125] = "RequestAsync",
		[148] = "NextInteger",
		[106] = "X",
		[156] = bit32.band,
		[76] = "rawget",
		[84] = "type",
		[88] = "gmatch",
		[116] = "Destroying",
		[143] = "FromName",
		[117] = "Connected",
		[16] = true,
		[127] = "RunService",
		[135] = "Wedge",
		[140] = "IsA",
		[93] = UDim2.new,
		[9] = task,
		[73] = "getmetatable",
		[24] = "create",
		[64] = "[C]",
		[22] = "running",
		nil,
		[4] = error,
		[12] = "sub",
		[63] = "short_src",
		[27] = "cancel",
		[62] = "linedefined",
		[122] = "WaitForChild",
		[56] = "getinfo",
		[77] = "assert",
		[136] = "EnumType",
		[144] = "FromValue",
		[119] = "The metatable is locked",
		[52] = "wait",
		[29] = typeof,
		[149] = "Shuffle",
		[19] = "concat",
		[163] = "Your Lua environment does not support load or loadstring, therefore you are unable to use Luraph's 'LPH_NO_UPVALUES' macro.",
		[86] = UDim.new,
		[58] = "currentline",
		[137] = "CornerWedge",
		[83] = "typeof",
		[26] = "status",
		[129] = "IsClient",
		[69] = "what",
		[42] = debug,
		[33] = select,
		[126] = "PostAsync",
		[49] = CFrame,
		[55] = "table",
		[114] = "ChildAdded",
		[154] = bit32.bxor,
		[100] = "ScreenGui",
		[70] = "C",
		[17] = getmetatable,
		[32] = "close",
		[112] = "Name",
		[15] = false,
		[5] = "match",
		[40] = "new",
		[34] = tonumber,
		[128] = "IsStudio",
		[39] = assert,
		[142] = "number",
		[80] = "error",
		[123] = "HttpService",
		[7] = "find",
		[47] = Vector3,
		[13] = table,
		[61] = "",
		[30] = Vector2,
		[66] = "source",
		[157] = bit32,
		[81] = "getfenv",
		[99] = "횡뇘먘혳쓴",
		[104] = "Position",
		[8] = "byte",
		[92] = game,
		[89] = workspace,
		[147] = "NextNumber",
		[11] = "gsub",
		[161] = "Luraph",
		[97] = utf8.nfcnormalize,
		[23] = "isyieldable",
		[18] = math,
		[111] = "string",
		[43] = "The debug library is required on Luau platforms. Please open a support ticket.",
		[132] = "GetChildren",
		[6] = "format",
		[57] = getfenv,
		[146] = "NextUnitVector",
		[145] = "Random",
		[41] = type,
		[95] = Path2DControlPoint.new,
		[105] = "Size",
		[48] = "pack",
		[0] = function()
			local v = nil
			v = string
			local v4 = rawget
			local v5 = tostring
			local gmatch2 = nil
			local format2 = nil
			local match2 = nil
			gmatch2 = v.gmatch
			format2 = v.format
			match2 = v.match
			local v6 = error
			local find2 = v.find
			local v7 = nil
			local char2 = nil
			v7 = task
			char2 = v.char
			local byte2 = v.byte
			local gsub2 = v.gsub
			local v8 = nil
			local sub2 = nil
			local rep2 = nil
			local v9 = nil
			v8 = table
			sub2 = v.sub
			rep2 = v.rep
			v9 = rawset
			local unpack_2 = v.unpack
			local tbl = { [false] = true, [true] = false }
			local v10 = nil
			v10 = getmetatable
			local v11 = math
			local concat2 = v8.concat
			local v12 = coroutine
			local isyieldable2 = nil
			local v13 = nil
			local fn = nil
			local n = 94
			local exitTo9 = nil

			while true do
				if not (n > 37) then
					if n < 64 then
						if not (n > 31) then
							exitTo9 = 2
							break
						else
							v13 = Instance
							n = 64
							continue
						end
					elseif not (n < 37) then
						if n > 64 then
							isyieldable2 = v12.isyieldable
							n = 37
						end

						continue
					end

					break
				else
					if n < 94 then
						exitTo9 = 1
						break
					elseif n < 64 then
						if not (n > 31) then
							if not (n < 37) then
								if n > 64 then
									isyieldable2 = v12.isyieldable
									n = 37
								end

								continue
							end
						else
							v13 = Instance
							n = 64
							continue
						end
					elseif not (n < 37) then
						if n > 64 then
							isyieldable2 = v12.isyieldable
							n = 37
						end

						continue
					end

					break
				end
			end

			if exitTo9 == 1 then
				fn = function()
				end
			elseif exitTo9 == 2 then
				while not (n < 37) do
					if not (n > 64) then
						local exitTo10 = nil

						while true do
							if not (n > 37) then
								if n < 64 then
									if not (n > 31) then
										exitTo10 = 2
										break
									else
										v13 = Instance
										n = 64
										continue
									end
								elseif not (n < 37) then
									if n > 64 then
										isyieldable2 = v12.isyieldable
										n = 37
									end

									continue
								end

								break
							else
								if n < 94 then
									exitTo10 = 1
									break
								elseif n < 64 then
									if not (n > 31) then
										if not (n < 37) then
											if n > 64 then
												isyieldable2 = v12.isyieldable
												n = 37
											end

											continue
										end
									else
										v13 = Instance
										n = 64
										continue
									end
								elseif not (n < 37) then
									if n > 64 then
										isyieldable2 = v12.isyieldable
										n = 37
									end

									continue
								end

								break
							end
						end

						if exitTo10 == 1 then
							fn = function()
							end

							break
						elseif exitTo10 == 2 then
							continue
						end
					else
						isyieldable2 = v12.isyieldable
						n = 37
						local exitTo11 = nil

						while true do
							if not (n > 37) then
								if n < 64 then
									if not (n > 31) then
										exitTo11 = 2
										break
									else
										v13 = Instance
										n = 64
										continue
									end
								elseif not (n < 37) then
									if n > 64 then
										isyieldable2 = v12.isyieldable
										n = 37
									end

									continue
								end

								break
							else
								if n < 94 then
									exitTo11 = 1
									break
								elseif n < 64 then
									if not (n > 31) then
										if not (n < 37) then
											if n > 64 then
												isyieldable2 = v12.isyieldable
												n = 37
											end

											continue
										end
									else
										v13 = Instance
										n = 64
										continue
									end
								elseif not (n < 37) then
									if n > 64 then
										isyieldable2 = v12.isyieldable
										n = 37
									end

									continue
								end

								break
							end
						end

						if exitTo11 == 1 then
							fn = function()
							end

							break
						elseif exitTo11 == 2 then
							continue
						end
					end

					break
				end
			end

			local running2 = v12.running
			local create2 = v12.create
			local cancel2 = nil
			local v14 = nil
			local resume2 = nil
			cancel2 = v7.cancel
			v14 = next
			resume2 = v12.resume
			local status2 = v12.status
			local yield2 = nil
			local n2 = 110

			while not (n2 > 110) do
				yield2 = v12.yield
				n2 = 117
			end

			local v15 = typeof
			local v16 = nil
			local v17 = nil
			v16 = Vector2
			v17 = setmetatable
			local close2 = nil
			local fn2 = nil
			close2 = v12.close

			fn2 = function(arg12)
							local luraph_constant4 = luraph_constants[1]
							local n3 = 27

							while n3 ~= 62 do
								luraph_constant4 = tbl
								arg12 = not arg12
								n3 = 62
							end

							return luraph_constant4[arg12]
						end

			local v18 = select
			local v19 = tonumber
			local insert2 = nil
			local spawn2 = nil
			local defer2 = nil
			insert2 = v8.insert
			spawn2 = v7.spawn
			defer2 = v7.defer
			local delay2 = v7.delay
			local v20 = assert
			local v21 = nil
			local n3 = 51

			while not (n3 > 51) do
				v21 = type
				n3 = 118
			end

			local new4 = v16.new
			local tbl2 = {}

			local function fn3(arg12)
				local luraph_constant4 = luraph_constants[1]
				local v22

				while true do
					v22 = tbl
					local exitTo = nil
					luraph_constant4 = arg12
					luraph_constant4 = not luraph_constant4
					if exitTo == 1 then
						continue
					end
					break
				end

				local flag = v22[luraph_constant4]
				local n4 = 31

				while not (n4 >= 114) do
					n4 = 114
					flag = not flag
				end

				return flag
			end

			local v22 = v20(debug, "The debug library is required on Luau platforms. Please open a support ticket.")
			local info2 = v22.info
			local traceback2 = v22.traceback
			local v23 = nil
			local n4 = 3

			while n4 ~= 6 do
				v23 = xpcall
				n4 = 6
			end

			local function fn4()
				arg6 = luraph_constants[1]
				arg7 = nil
				arg8 = nil
				arg9 = nil
				arg10 = nil
				arg2 = nil

				local function fn5()
					local str = string.rep(" ", 8)

					local function fn6(arg12, arg13)
						local n5 = 1
						local n6 = 0
						local n7

						if not (arg12 > 0) then
							if not (arg12 < arg13) then
								if arg12 > 0 then
									while true do
										n7 = arg12 % 2

										if n7 > 0 then
											n6 += n5
										end

										arg12 = (arg12 - n7) / 2
										n5 *= 2
										if arg12 > 0 then
											continue
										end
										break
									end
								end
							else
								arg12 = arg13

								if arg12 > 0 then
									while true do
										n7 = arg12 % 2

										if not (n7 > 0) then
											arg12 = (arg12 - n7) / 2
											n5 *= 2
										else
											n6 += n5
											arg12 = (arg12 - n7) / 2
											n5 *= 2
										end

										if arg12 > 0 then
											continue
										end
										break
									end
								end
							end
						elseif not (arg13 > 0) then
							if not (arg12 < arg13) then
								if arg12 > 0 then
									while true do
										n7 = arg12 % 2

										if not (n7 > 0) then
											arg12 = (arg12 - n7) / 2
											n5 *= 2
										else
											n6 += n5
											arg12 = (arg12 - n7) / 2
											n5 *= 2
										end

										if arg12 > 0 then
											continue
										end
										break
									end
								end
							else
								arg12 = arg13

								if arg12 > 0 then
									while true do
										n7 = arg12 % 2

										if not (n7 > 0) then
											arg12 = (arg12 - n7) / 2
											n5 *= 2
										else
											n6 += n5
											arg12 = (arg12 - n7) / 2
											n5 *= 2
										end

										if arg12 > 0 then
											continue
										end
										break
									end
								end
							end
						else
							local n8 = arg12 % 2
							local n9 = arg13 % 2
							local exitTo

							if n8 ~= n9 then
								while true do
									n6 += n5
									exitTo = nil

									while true do
										arg12 = (arg12 - n8) / 2
										arg13 = (arg13 - n9) / 2
										n5 *= 2

										if not (arg12 > 0) then
											break
										else
											if arg13 > 0 then
												n8 = arg12 % 2
												n9 = arg13 % 2

												if n8 ~= n9 then
													exitTo = 1
													break
												else
													continue
												end
											end

											break
										end
									end

									if exitTo == 1 then
										continue
									end
									break
								end
							else
								local exitTo2 = nil

								while true do
									arg12 = (arg12 - n8) / 2
									arg13 = (arg13 - n9) / 2
									n5 *= 2

									if not (arg12 > 0) then
										break
									else
										if arg13 > 0 then
											n8 = arg12 % 2
											n9 = arg13 % 2

											if n8 ~= n9 then
												exitTo2 = 1
												break
											else
												continue
											end
										end

										break
									end
								end

								if exitTo2 == 1 then
									while true do
										n6 += n5
										exitTo = nil

										while true do
											arg12 = (arg12 - n8) / 2
											arg13 = (arg13 - n9) / 2
											n5 *= 2

											if not (arg12 > 0) then
												break
											else
												if arg13 > 0 then
													n8 = arg12 % 2
													n9 = arg13 % 2

													if n8 ~= n9 then
														exitTo = 1
														break
													else
														continue
													end
												end

												break
											end
										end

										if exitTo == 1 then
											continue
										end
										break
									end
								end
							end

							if not (arg12 < arg13) then
								if arg12 > 0 then
									while true do
										n7 = arg12 % 2

										if not (n7 > 0) then
											arg12 = (arg12 - n7) / 2
											n5 *= 2
										else
											n6 += n5
											arg12 = (arg12 - n7) / 2
											n5 *= 2
										end

										if arg12 > 0 then
											continue
										end
										break
									end
								end
							else
								arg12 = arg13

								if arg12 > 0 then
									local exitTo3 = nil

									while true do
										n7 = arg12 % 2

										if not (n7 > 0) then
											exitTo3 = 1
											break
										else
											n6 += n5
											arg12 = (arg12 - n7) / 2
											n5 *= 2
											if arg12 > 0 then
												continue
											end
											break
										end
									end

									if exitTo3 == 1 then
										arg12 = (arg12 - n7) / 2
										n5 *= 2

										while arg12 > 0 do
											local exitTo4 = nil

											while true do
												n7 = arg12 % 2

												if not (n7 > 0) then
													exitTo4 = 1
													break
												else
													n6 += n5
													arg12 = (arg12 - n7) / 2
													n5 *= 2
													if arg12 > 0 then
														continue
													end
													break
												end
											end

											if exitTo4 == 1 then
												arg12 = (arg12 - n7) / 2
												n5 *= 2
												continue
											end

											break
										end
									end
								end
							end
						end

						return n6
					end

					local function fn7(arg12, arg13, arg14)
						if not arg14 then
							local n5 = 2 ^ (arg13 - 1)
							return arg12 % (n5 + n5) >= n5 and 1 or 0
						end
						local n5 = arg12 / 2 ^ (arg13 - 1) % 2 ^ (arg14 - 1 - arg13 - 1 + 1)
						return n5 - n5 % 1
					end

					local function fn8()
						local v24, v25, v26, v27 = string.byte(str, 1, 4)
						return fn6(v27, 64) * 16777216 + fn6(v26, 32) * 65536 + fn6(v25, 16) * 256 + fn6(v24, 8)
					end

					local function fn9()
						local v24 = fn8()
						local v25 = fn8()
						local n5 = 1
						local n6 = fn7(v25, 1, 20) * 4294967296 + v24
						local n7 = fn7(v25, 21, 31)
						local n8 = -1 ^ fn7(v25, 32)

						if n7 == 0 then
							if n6 == 0 then
								return n8 * 0
							end
							n7 = 1
							n5 = 0
						elseif n7 == 2047 then
							return n6 == 0 and n8 * 1 / 0 or n8 * 0 / 0
						end

						return n8 * 2 ^ (n7 - 1023) * (n5 + n6 / 4503599627370496)
					end

					local function fn10()
						local n5 = 1
						local v24 = fn8()
						local tbl3, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38

						if 1 <= 0 then
							if n5 >= v24 then
								while true do
									tbl3 = {}

									for i = 0, 255 do
										v25 = fn6
										v26 = fn8
										n5 = n5()
										tbl3[v25(v26, fn8())] = fn6(fn8(), fn8())
										v27 = fn6
										tbl3[fn6(fn8(), fn8())] = v27(fn8(), fn8())
									end

									for i = 1, fn8() do
										for i2 = 0, 255 do
											v28 = fn9() and fn8()
											v29 = fn9
											n5 = n5()
											v30 = tbl3[v29]

											if v30 then
												tbl3[v28] = v30
												v31 = fn8()
												v32 = fn9() and fn9()
												tbl3[v31] = v32
												v33 = fn7
												v34 = fn9
											else
												v35 = fn6
												v36 = fn9
												n5 = n5()
												tbl3[v28] = v35(v36, fn9())
												v37 = fn8()
												v38 = fn9() and fn9()
												tbl3[v37] = v38
												v33 = fn7
												v34 = fn9
											end

											tbl3[v33(v34(), fn8())] = { fn9(), fn8() }
										end
									end
								end
							end
						elseif n5 <= v24 then
							while true do
								tbl3 = {}

								for i = 0, 255 do
									v25 = fn6
									v26 = fn8
									n5 = n5()
									tbl3[v25(v26, fn8())] = fn6(fn8(), fn8())
									v27 = fn6
									tbl3[fn6(fn8(), fn8())] = v27(fn8(), fn8())
								end

								for i = 1, fn8() do
									for i2 = 0, 255 do
										v28 = fn9() and fn8()
										v29 = fn9
										n5 = n5()
										v30 = tbl3[v29]

										if v30 then
											tbl3[v28] = v30
											v31 = fn8()
											v32 = fn9() and fn9()
											tbl3[v31] = v32
											v33 = fn7
											v34 = fn9
										else
											v35 = fn6
											v36 = fn9
											n5 = n5()
											tbl3[v28] = v35(v36, fn9())
											v37 = fn8()
											v38 = fn9() and fn9()
											tbl3[v37] = v38
											v33 = fn7
											v34 = fn9
										end

										tbl3[v33(v34(), fn8())] = { fn9(), fn8() }
									end
								end
							end
						end

						return fn6(fn9(), fn8())
					end

					while fn10() do
						fn10()
					end
				end

				fn5()
				LPH_CRASH()
			end

			local v24 = Vector3

			local function fn5(arg12)
				local v25 = fn3
				v25 = v25(arg12)

				if v25 then
							v25 = fn4
							v25()
						end
			end

			local pack2 = v.pack

			local function fn6(arg12)
				if fn2(arg12) then
					fn4()
				end
			end

			local v25 = setfenv
			local wrap2 = v12.wrap
			local wait_2 = v7.wait
			local v26 = pcall

			local function fn7(arg12, arg13)
				local flag = fn3
				local v27 = arg12
				local luraph_constant4 = nil
				local v28, exitTo

				while true do
					flag = flag(v27)

					if flag then
								v27 = arg12
								local luraph_constant5 = luraph_constants[1]
								luraph_constant5 = luraph_constants[1]
								flag = v27 == luraph_constant5
							end

					if not flag then
						flag = tbl2
						luraph_constant4 = luraph_constants[16]
						flag[arg12] = luraph_constant4
						flag = tbl2
						local v29 = flag[arg13]
						local v30 = tbl2
						local v31 = arg12
						local luraph_constant5 = luraph_constants[1]
						v30[v31] = luraph_constant5
						return v29
					else
						while true do
									v28 = fn3
									exitTo = nil
									v27 = arg13
									if exitTo == 1 then
										continue
									end
									break
								end

						if exitTo == 2 then
									v28 = v28(v27)
								end

						if v28 then
									local luraph_constant5 = luraph_constants[1]
									v27 = arg13
									luraph_constant5 = luraph_constants[1]
									local flag2 = v27 == luraph_constant5
									if flag2 then
										flag2 = luraph_constants[16]
										return flag2
									end
								end

						return luraph_constants[15]
					end
				end
			end

			local function fn8(arg12, arg13)
				local luraph_constant4 = luraph_constants[1]
				local luraph_constant5 = luraph_constants[1]
				luraph_constant4 = fn7
				luraph_constant5 = arg12
				luraph_constant4 = luraph_constant4(luraph_constant5, arg13)
				local n5 = 104

				while n5 ~= 39 do
					n5 = 39
					luraph_constant4 = not luraph_constant4
				end

				return luraph_constant4
			end

			local v27 = identifyexecutor

			local function fn9(arg12, arg13)
				local v28 = fn8
				local v29 = nil
				local exitTo = nil
				v29 = arg13
				exitTo = 1

				if exitTo == 1 then
					if v28(arg12, v29) then
						fn4()
					end
				elseif v28 then
					fn4()
					return
				end
			end

			local function fn10(arg12, arg13)
				local v28 = fn7
				local luraph_constant4 = luraph_constants[1]
				luraph_constant4 = arg12
				v28 = v28(luraph_constant4, arg13)

				if v28 then
						v28 = fn4
						v28()
					end
			end

			local function fn11(...)
				local v28 = ...
				local value = select(2, ...)
				local v29

				while true do
					v29 = v26
					local exitTo = nil
					-- (flattened block with no observable statements)
					if exitTo == 1 then
						continue
					end
					break
				end

				local v30 = value
				local luraph_constant4 = luraph_constants[1]
				local v31

				while true do
					local n5 = 54
					local v32 = v29
					local v33 = v30
					local v34, v35

					if not (select("#", ...) - 0 - 1 < 0) then
						v34, v35 = v32(v33, ...)
					else
						v34, v35 = v32()
					end

					v29 = v34
					v30 = v35
					v31 = fn6
					local exitTo2 = nil

					while true do
						if n5 == 54 then
							luraph_constant4 = v29
							n5 = 29
							continue
						end

						if n5 == 115 then
							exitTo2 = 1
							break
						elseif n5 ~= 29 then
							continue
						end

						break
					end

					if exitTo2 == 1 then
						continue
					end
					break
				end

				v31(luraph_constant4)
				local v32 = nil
				v32 = v30
				v31 = fn9
				v31(v28, v32)
			end

			local function fn12(arg12)
				fn5(arg12)

				do
					local v28 = fn9
					local luraph_constant4 = luraph_constants[55]
					local v29 = v21(arg12)
					v28(luraph_constant4, v29)
					local v30 = fn9
					local luraph_constant5 = luraph_constants[1]
					local v31 = v10(arg12)
					v30(luraph_constant5, v31)
					v26(v17, arg12, luraph_constants[1])
				end
			end

			local function fn13(k)
				local n5 = 2166136261
				local tbl3 = { byte2(k, 1, -1) }
				local v28

				do
					while true do
								local exitTo = nil

								for i = 1, #tbl3 do
									v28 = bit32.bxor(n5, tbl3[i])

									if v28 < 134217728 then
										n5 = v28 * 16777619 % 4294967296
									else
										exitTo = 1
										break
									end
								end

								if exitTo == 1 then
									while true do
										local n6 = 256
										local n7 = v28 % 65536
										local n8 = (v28 - n7) / 65536
										local n9 = n7 * 403
										local luraph_constant4 = luraph_constants[1]
										luraph_constant4 = n8 * 403 + n7 * n6
										n5 = (luraph_constant4 * 65536 + n9) % 4294967296
										local exitTo2 = nil
										local exitTo3 = nil
										local v29

										while true do
											if T_2 <= 0 then
												exitTo3 = 1
												break
											else
												if Q_2 <= H_2 then
													v29 = Q_2
													v28 = bit32.bxor(n5, tbl3[v29])

													if v28 < 134217728 then
														n5 = v28 * 16777619 % 4294967296
														continue
													else
														exitTo3 = 2
														break
													end
												end

												break
											end
										end

										if exitTo3 == 1 then
											if Q_2 >= H_2 then
												v29 = Q_2

												while true do
													v28 = bit32.bxor(n5, tbl3[v29])

													if v28 < 134217728 then
														n5 = v28 * 16777619 % 4294967296
														local exitTo4 = nil

														while true do
															if T_2 <= 0 then
																exitTo4 = 1
																break
															else
																if Q_2 <= H_2 then
																	v29 = Q_2
																	v28 = bit32.bxor(n5, tbl3[v29])

																	if v28 < 134217728 then
																		n5 = v28 * 16777619 % 4294967296
																		continue
																	else
																		exitTo4 = 2
																		break
																	end
																end

																break
															end
														end

														if exitTo4 == 1 then
															if Q_2 >= H_2 then
																v29 = Q_2
																continue
															end
														else
															if exitTo4 == 2 then
																exitTo2 = 1
															end

															break
														end

														break
													else
														exitTo2 = 1
														break
													end
												end
											end
										elseif exitTo3 == 2 then
											exitTo2 = 1
										end

										if exitTo2 == 1 then
											continue
										end
										break
									end

									local v29

									repeat
										if T_1 <= 0 then
											if not (Q_1 >= H_1) then
												return
											end
											v29 = Q_1
										else
											if not (Q_1 <= H_1) then
												return
											end
											v29 = Q_1
										end

										if v29 == 237 then
											return (bit32.bxor(n5, 442868786))
										end
									until v29 == 122

									continue
								end

								break
							end

					return (bit32.bxor(n5, 442868786))
				end
			end

			local function fn14(arg12, arg13)
				local luraph_constant4 = luraph_constants[1]
				local luraph_constant5 = luraph_constants[1]
				local luraph_constant6 = luraph_constants[1]
				local luraph_constant7 = luraph_constants[1]
				local luraph_constant8 = luraph_constants[1]
				local exitTo = nil
				local luraph_constant9
				luraph_constant4 = arg12
				luraph_constant5 = v14
				luraph_constant8 = nil
				luraph_constant6 = luraph_constant5
				luraph_constant7 = luraph_constant4

				for k in luraph_constant7, luraph_constant8 do
								luraph_constant9 = luraph_constants[1]
								arg13[fn13(k)] = luraph_constant9
							end

				luraph_constant5 = v14
				exitTo = 1

				if exitTo == 1 then
					luraph_constant4 = arg13
				elseif exitTo == 2 then
					while true do
						if not (t11 > 113) then
							local exitTo2 = nil
							luraph_constant4 = arg12
							luraph_constant5 = v14
							luraph_constant8 = nil
							luraph_constant6 = luraph_constant5
							luraph_constant7 = luraph_constant4

							for k in luraph_constant7, luraph_constant8 do
											luraph_constant9 = luraph_constants[1]
											arg13[fn13(k)] = luraph_constant9
										end

							luraph_constant5 = v14
							exitTo2 = 1

							if exitTo2 == 1 then
								luraph_constant4 = arg13
								break
							elseif exitTo2 == 2 then
								continue
							end

							break
						else
							if t11 < 195 then
								luraph_constant5 = v14
								local exitTo3 = nil
								luraph_constant4 = arg12
								luraph_constant5 = v14
								luraph_constant8 = nil
								luraph_constant6 = luraph_constant5
								luraph_constant7 = luraph_constant4

								for k in luraph_constant7, luraph_constant8 do
												luraph_constant9 = luraph_constants[1]
												arg13[fn13(k)] = luraph_constant9
											end

								luraph_constant5 = v14
								exitTo3 = 1

								if exitTo3 == 1 then
									luraph_constant4 = arg13
									break
								elseif exitTo3 == 2 then
									continue
								end
							else
								local exitTo4 = nil
								luraph_constant4 = arg12
								luraph_constant5 = v14
								luraph_constant8 = nil
								luraph_constant6 = luraph_constant5
								luraph_constant7 = luraph_constant4

								for k in luraph_constant7, luraph_constant8 do
												luraph_constant9 = luraph_constants[1]
												arg13[fn13(k)] = luraph_constant9
											end

								luraph_constant5 = v14
								exitTo4 = 1

								if exitTo4 == 1 then
									luraph_constant4 = arg13
									break
								elseif exitTo4 == 2 then
									continue
								end
							end

							break
						end
					end
				end

				luraph_constant6 = luraph_constant5
				luraph_constant7 = luraph_constant4
				luraph_constant8 = nil

				for _ in luraph_constant7, luraph_constant8 do
					fn4()
				end
			end

			local v28 = nil
			local n5 = 85

			while true do
				if n5 < 89 and n5 > 79 then
					v28 = getfenv
					n5 = 48
					continue
				end

				local exitTo12 = nil

				while true do
					if n5 < 79 then
						exitTo12 = 1
						break
					else
						if not (n5 > 98) then
							if n5 < 100 then
								if not (n5 > 89) then
									if n5 < 85 then
										if not (n5 > 48) then
											if n5 < 98 then
												if not (n5 > 85) then
													while n5 < 89 do
														if n5 > 79 then
															v28 = getfenv
															n5 = 48
															continue
														end

														break
													end
												else
													fn(v19, "tonumber")
													-- (flattened block with no observable statements)
												end
											else
												while n5 < 89 do
													if n5 > 79 then
														v28 = getfenv
														n5 = 48
														continue
													end

													break
												end
											end

											continue
										else
											exitTo12 = 5
											break
										end
									else
										exitTo12 = 4
										break
									end
								else
									exitTo12 = 3
									break
								end
							else
								exitTo12 = 2
								break
							end
						end

						break
					end
				end

				if exitTo12 == 1 then
					({
						currentline = -1,
						isvararg = true,
						namewhat = "",
						linedefined = -1,
						short_src = "[C]",
						lastlinedefined = -1,
						source = "=[C]",
						nparams = 0,
					}).what = "C"

					n5 = 79
					continue
				end

				if exitTo12 == 2 then
					if n5 < 85 then
						if not (n5 > 48) then
							if n5 < 98 and n5 > 85 then
								fn(v19, "tonumber")
								n5 = 100
							end
						else
							fn(v10, "getmetatable")
							n5 = 98
						end
					elseif n5 < 98 and n5 > 85 then
						fn(v19, "tonumber")
						n5 = 100
					end

					continue
				end

				if exitTo12 == 3 then
					fn(v17, "setmetatable")
					n5 = 89
					continue
				end

				if exitTo12 == 4 then
					if not (n5 < 98) then
						continue
					end

					if not (n5 > 85) then
						continue
					end
					fn(v19, "tonumber")
					n5 = 100
					continue
				end

				if exitTo12 == 5 then
					fn(v10, "getmetatable")
					n5 = 98
					continue
				end

				break
			end

			fn(v5, "tostring")
			local new5 = nil
			new5 = v13.new
			fn(v9, "rawset")
			fn(v4, "rawget")
			fn(v18, "select")
			fn(v23, "xpcall")
			fn(v20, "assert")
			local v29 = unpack
			fn(v6, "error")
			fn(v26, "pcall")
			fn(v21, "type")
			fn(v14, "next")
			fn(v28, "getfenv")
			fn(v25, "setfenv")
			fn(v15, "typeof")
			local luraph_constant4 = luraph_constants[86]
			local v30 = loadstring
			fn(gmatch2, "gmatch")
			fn(format2, "format")
			local v31 = workspace

			while true do
				fn(match2, "match")
				local exitTo = nil
				fn(find2, "find")
				fn(char2, "char")
				fn(byte2, "byte")
				if exitTo == 1 then
					continue
				end
				break
			end

			fn(gsub2, "gsub")

			while true do
				fn(sub2, "sub")
				local exitTo2 = nil
				fn(rep2, "rep")
				fn(unpack_2, "unpack")
				exitTo2 = 1

				if exitTo2 == 1 then
					fn(pack2, "pack")
					break
				elseif exitTo2 == 2 then
					continue
				end

				break
			end

			fn(concat2, "concat")
			fn(insert2, "insert")
			fn(isyieldable2, "isyieldable")
			fn(running2, "running")
			local v32 = nil
			v32 = game
			fn(create2, "create")
			fn(status2, "status")
			local new6 = v24.new
			fn(yield2, "yield")
			fn(close2, "close")
			fn(resume2, "resume")
			fn(wrap2, "wrap")
			fn(cancel2, "cancel")

			while true do
				fn(spawn2, "spawn")
				local exitTo3 = nil
				-- (flattened block with no observable statements)
				if exitTo3 == 1 then
					continue
				end
				break
			end

			fn(defer2, "defer")
			fn(delay2, "delay")
			fn(wait_2, "wait")
			fn(v29, "unpack")
			fn(info2, "info")
			fn(traceback2, "traceback")
			fn(v30)
			local n6 = nil
			local n7 = nil
			local v33 = nil
			n6 = 887055886
			n7 = 1114060566

			v33 = wrap2(function()
						yield2(n6)
						yield2(n7)
					end)

			fn9(v33(), n6)
			fn9(v33(), n7)
			n6 = nil
			n7 = 35

			for i = n7, 264, 86 do
				if i == 35 then
					n6 = nil
				elseif i == 207 then
					local v34 = v26(close2, n6)

					if fn3(v34) then
						fn4()
					end

					break
				elseif i == 121 then
					spawn2(function()
						n6 = running2()
					end)
				end
			end

			n6 = close2
			n7 = spawn2

			n7 = n7(function()
				yield2()
			end)

			n6(n7)
			n6 = close2
			n7 = delay2
			n7 = n7(980, fn4)
			n6(n7)
			n6 = nil
			n7 = nil
			local exitTo4

			while true do
				n6 = function(arg12)
					return (info2(arg12 + 3, "f"))
				end

				n7 = function()
				end

				while true do
					n7(v28, -27884)
					exitTo4 = nil
					n7(v25, -23635)
					n7(v10)
					n7(v17)
					n7(v19)
					n7(v5)
					if exitTo4 == 1 then
						continue
					end
					break
				end

				if exitTo4 == 2 then
					continue
				end
				break
			end

			n7(v9)
			n7(v4)
			local luraph_constant5 = nil
			luraph_constant5 = luraph_constants[93]
			n7(v20)
			n7(v21)
			n7(v14)
			n7(v15)
			n7(gmatch2)
			n7(format2)
			n7(match2)
			n7(find2)
			n7(byte2)
			n7(gsub2)
			n7(gsub2)
			n7(rep2)
			n7(char2, nil)
			n7(unpack_2)
			n7(pack2)
			n7(concat2)
			n7(insert2)
			n7(create2)
			n7(status2)
			n7(close2)
			local luraph_constant6 = nil

			while true do
				n7(resume2)
				local exitTo5 = nil
				luraph_constant6 = luraph_constants[95]
				n7(wrap2)
				if exitTo5 == 1 then
					continue
				end
				break
			end

			n7(cancel2)
			n7(spawn2)
			n7(defer2)
			n7(delay2)
			n7(wait_2, {})
			n7(v29)
			n7(info2)
			n7(v30)
			fn(new5, "new")
			n7(new5, nil)
			fn(new6, "new")
			fn(new4, "new")

			do
				fn(luraph_constant5, "new")
				fn(luraph_constant4, "new")
				fn14(utf8, { [2555126043] = 230369226, [4061890268] = 647583992, [118881071] = 550618802 })
				local v34 = utf8.nfcnormalize("뮂롻쏅쾝훫펇")
				error("devirt: numeric for with symbolic bounds (at 0:3234)")
			end

			local tbl3 = nil

			do
				tbl3 = {}

				local function fn15(arg12)
							local luraph_constant7 = luraph_constants[1]
							local luraph_constant8 = luraph_constants[1]
							luraph_constant7 = arg8
							luraph_constant8 = 1
							local n8 = 1
							local luraph_constant9 = luraph_constants[1]
							luraph_constant7 = luraph_constant7()
							luraph_constant9 = luraph_constant7 - n8
							n8 = luraph_constant7
							local luraph_constant10 = luraph_constants[1]
							luraph_constant10 = 100
							n8 += luraph_constant8
							luraph_constant8 = arg12
							luraph_constant8 *= luraph_constant10
							luraph_constant10 = 1
							luraph_constant8 //= luraph_constant10
							arg12 = luraph_constant8
							luraph_constant8 = tbl3
							local luraph_constant11 = luraph_constants[1]
							luraph_constant11 = luraph_constants[16]
							luraph_constant10 = luraph_constant9
							luraph_constant8[luraph_constant10] = luraph_constant11
							local v34 = tbl3
							local v35 = luraph_constant7
							local luraph_constant12 = luraph_constants[16]
							v34[v35] = luraph_constant12
							v34 = tbl3
							v35 = n8
							luraph_constant12 = true
							v34[v35] = luraph_constant12
							v34 = fn5
							v34(tbl3[arg12])
							local v36 = tbl3
							local v37 = luraph_constant9
							local luraph_constant13 = luraph_constants[1]
							v36[v37] = luraph_constant13
							v36 = tbl3
							v37 = luraph_constant7
							luraph_constant13 = luraph_constants[1]
							v36[v37] = luraph_constant13
							v36 = tbl3
							v37 = n8
							v36[v37] = luraph_constants[1]
						end
			end

			fn(luraph_constant6, "new")
			n7(luraph_constant6, nil)
			local ScreenGui2 = new5("ScreenGui")
			local Path2D2 = nil

			while true do
				local n8 = 57
				local Frame = new5("Frame")
				local exitTo8 = nil

				while true do
					if not (n8 > 57) then
						if n8 > 22 then
							Frame.Position = luraph_constant5(0, 0, 0, 0)
							n8 = 68
							Frame.Size = luraph_constant5(0, 284, 0, 245)
							continue
						end

						break
					elseif not (n8 > 66) then
						exitTo8 = 1
						break
					elseif n8 == 68 then
						n8 = 83
						Frame.Parent = ScreenGui2
					else
						Path2D2 = new5("Path2D")
						n8 = 22
						Path2D2.Parent = Frame
					end
				end

				if exitTo8 == 1 then
					continue
				end
				break
			end

			luraph_constant5(0, -1, 0.125, 3)
			luraph_constant5(0.0625, -2, -0.0625, -3)
			error("devirt: numeric for with symbolic bounds (at 0:1399)")
		end,
		[162] = "function",
		[124] = "GetAsync",
		[130] = "IsServer",
		[75] = "rawset",
		[67] = "=[C]",
		[141] = "Value",
		[134] = "Enums",
		[96] = utf8,
		[158] = "__index",
		[90] = "unpack",
		[21] = Instance,
		[71] = "tostring",
		[153] = bit32.rrotate,
		[38] = "defer",
		[118] = "Disconnect",
		rawget,
		[45] = "traceback",
		[102] = "Path2D",
		[78] = unpack,
		[59] = "isvararg",
		[108] = "Y",
		[79] = "select",
		[155] = bit32.rshift,
		[110] = "userdata",
		[36] = "spawn",
		[31] = setmetatable,
		[115] = "Connect",
		[139] = "EnumItem",
		[101] = "Parent",
		[25] = "resume",
		[109] = "DataModel",
		[20] = coroutine,
		[98] = utf8.nfdnormalize,
		[60] = "namewhat",
		[44] = "info",
		[94] = islclosure,
		[72] = "setmetatable",
		[131] = "StarterPlayer",
		[10] = "char",
		[28] = "yield",
		[68] = "nparams",
		[120] = "Workspace",
		[46] = xpcall,
		[50] = setfenv,
		[91] = Random,
		[87] = loadstring,
		[74] = "tonumber",
		[138] = "PartType",
		[51] = "wrap",
		[103] = "Frame",
		[53] = pcall,
	})[0]({
		[152] = bit32.countlz,
		[121] = "Folder",
		[37] = "delay",
		[82] = "setfenv",
		[113] = "ClassName",
		[3] = string,
		[54] = identifyexecutor,
		[151] = ":(%d+)[:\r\n]",
		[14] = "rep",
		[107] = "Scale",
		[160] = "xXHrTJfVT",
		[159] = " --[[%s]] return setfenv(function(...) return %s(...) end, setmetatable({ [\"%s\"] = ... }, { __index = getfenv((...)) })) ",
		[133] = Enum,
		[65] = "lastlinedefined",
		[85] = "pcall",
		[35] = "insert",
		[150] = "Clone",
		[125] = "RequestAsync",
		[148] = "NextInteger",
		[106] = "X",
		[156] = bit32.band,
		[76] = "rawget",
		[84] = "type",
		[88] = "gmatch",
		[116] = "Destroying",
		[143] = "FromName",
		[117] = "Connected",
		[16] = true,
		[127] = "RunService",
		[135] = "Wedge",
		[140] = "IsA",
		[93] = UDim2.new,
		[9] = task,
		[73] = "getmetatable",
		[24] = "create",
		[64] = "[C]",
		[22] = "running",
		nil,
		[4] = error,
		[12] = "sub",
		[63] = "short_src",
		[27] = "cancel",
		[62] = "linedefined",
		[122] = "WaitForChild",
		[56] = "getinfo",
		[77] = "assert",
		[136] = "EnumType",
		[144] = "FromValue",
		[119] = "The metatable is locked",
		[52] = "wait",
		[29] = typeof,
		[149] = "Shuffle",
		[19] = "concat",
		[163] = "Your Lua environment does not support load or loadstring, therefore you are unable to use Luraph's 'LPH_NO_UPVALUES' macro.",
		[86] = UDim.new,
		[58] = "currentline",
		[137] = "CornerWedge",
		[83] = "typeof",
		[26] = "status",
		[129] = "IsClient",
		[69] = "what",
		[42] = debug,
		[33] = select,
		[126] = "PostAsync",
		[49] = CFrame,
		[55] = "table",
		[114] = "ChildAdded",
		[154] = bit32.bxor,
		[100] = "ScreenGui",
		[70] = "C",
		[17] = getmetatable,
		[32] = "close",
		[112] = "Name",
		[15] = false,
		[5] = "match",
		[40] = "new",
		[34] = tonumber,
		[128] = "IsStudio",
		[39] = assert,
		[142] = "number",
		[80] = "error",
		[123] = "HttpService",
		[7] = "find",
		[47] = Vector3,
		[13] = table,
		[61] = "",
		[30] = Vector2,
		[66] = "source",
		[157] = bit32,
		[81] = "getfenv",
		[99] = "횡뇘먘혳쓴",
		[104] = "Position",
		[8] = "byte",
		[92] = game,
		[89] = workspace,
		[147] = "NextNumber",
		[11] = "gsub",
		[161] = "Luraph",
		[97] = utf8.nfcnormalize,
		[23] = "isyieldable",
		[18] = math,
		[111] = "string",
		[43] = "The debug library is required on Luau platforms. Please open a support ticket.",
		[132] = "GetChildren",
		[6] = "format",
		[57] = getfenv,
		[146] = "NextUnitVector",
		[145] = "Random",
		[41] = type,
		[95] = Path2DControlPoint.new,
		[105] = "Size",
		[48] = "pack",
		[0] = function()
			local v = nil
			v = string
			local v4 = rawget
			local v5 = tostring
			local gmatch2 = nil
			local format2 = nil
			local match2 = nil
			gmatch2 = v.gmatch
			format2 = v.format
			match2 = v.match
			local v6 = error
			local find2 = v.find
			local v7 = nil
			local char2 = nil
			v7 = task
			char2 = v.char
			local byte2 = v.byte
			local gsub2 = v.gsub
			local v8 = nil
			local sub2 = nil
			local rep2 = nil
			local v9 = nil
			v8 = table
			sub2 = v.sub
			rep2 = v.rep
			v9 = rawset
			local unpack_2 = v.unpack
			local tbl = { [false] = true, [true] = false }
			local v10 = nil
			v10 = getmetatable
			local v11 = math
			local concat2 = v8.concat
			local v12 = coroutine
			local isyieldable2 = nil
			local v13 = nil
			local fn = nil
			local n = 94
			local exitTo9 = nil

			while true do
				if not (n > 37) then
					if n < 64 then
						if not (n > 31) then
							exitTo9 = 2
							break
						else
							v13 = Instance
							n = 64
							continue
						end
					elseif not (n < 37) then
						if n > 64 then
							isyieldable2 = v12.isyieldable
							n = 37
						end

						continue
					end

					break
				else
					if n < 94 then
						exitTo9 = 1
						break
					elseif n < 64 then
						if not (n > 31) then
							if not (n < 37) then
								if n > 64 then
									isyieldable2 = v12.isyieldable
									n = 37
								end

								continue
							end
						else
							v13 = Instance
							n = 64
							continue
						end
					elseif not (n < 37) then
						if n > 64 then
							isyieldable2 = v12.isyieldable
							n = 37
						end

						continue
					end

					break
				end
			end

			if exitTo9 == 1 then
				fn = function()
				end
			elseif exitTo9 == 2 then
				while not (n < 37) do
					if not (n > 64) then
						local exitTo10 = nil

						while true do
							if not (n > 37) then
								if n < 64 then
									if not (n > 31) then
										exitTo10 = 2
										break
									else
										v13 = Instance
										n = 64
										continue
									end
								elseif not (n < 37) then
									if n > 64 then
										isyieldable2 = v12.isyieldable
										n = 37
									end

									continue
								end

								break
							else
								if n < 94 then
									exitTo10 = 1
									break
								elseif n < 64 then
									if not (n > 31) then
										if not (n < 37) then
											if n > 64 then
												isyieldable2 = v12.isyieldable
												n = 37
											end

											continue
										end
									else
										v13 = Instance
										n = 64
										continue
									end
								elseif not (n < 37) then
									if n > 64 then
										isyieldable2 = v12.isyieldable
										n = 37
									end

									continue
								end

								break
							end
						end

						if exitTo10 == 1 then
							fn = function()
							end

							break
						elseif exitTo10 == 2 then
							continue
						end
					else
						isyieldable2 = v12.isyieldable
						n = 37
						local exitTo11 = nil

						while true do
							if not (n > 37) then
								if n < 64 then
									if not (n > 31) then
										exitTo11 = 2
										break
									else
										v13 = Instance
										n = 64
										continue
									end
								elseif not (n < 37) then
									if n > 64 then
										isyieldable2 = v12.isyieldable
										n = 37
									end

									continue
								end

								break
							else
								if n < 94 then
									exitTo11 = 1
									break
								elseif n < 64 then
									if not (n > 31) then
										if not (n < 37) then
											if n > 64 then
												isyieldable2 = v12.isyieldable
												n = 37
											end

											continue
										end
									else
										v13 = Instance
										n = 64
										continue
									end
								elseif not (n < 37) then
									if n > 64 then
										isyieldable2 = v12.isyieldable
										n = 37
									end

									continue
								end

								break
							end
						end

						if exitTo11 == 1 then
							fn = function()
							end

							break
						elseif exitTo11 == 2 then
							continue
						end
					end

					break
				end
			end

			local running2 = v12.running
			local create2 = v12.create
			local cancel2 = nil
			local v14 = nil
			local resume2 = nil
			cancel2 = v7.cancel
			v14 = next
			resume2 = v12.resume
			local status2 = v12.status
			local yield2 = nil
			local n2 = 110

			while not (n2 > 110) do
				yield2 = v12.yield
				n2 = 117
			end

			local v15 = typeof
			local v16 = nil
			local v17 = nil
			v16 = Vector2
			v17 = setmetatable
			local close2 = nil
			local fn2 = nil
			close2 = v12.close

			fn2 = function(arg12)
							local luraph_constant4 = luraph_constants[1]
							local n3 = 27

							while n3 ~= 62 do
								luraph_constant4 = tbl
								arg12 = not arg12
								n3 = 62
							end

							return luraph_constant4[arg12]
						end

			local v18 = select
			local v19 = tonumber
			local insert2 = nil
			local spawn2 = nil
			local defer2 = nil
			insert2 = v8.insert
			spawn2 = v7.spawn
			defer2 = v7.defer
			local delay2 = v7.delay
			local v20 = assert
			local v21 = nil
			local n3 = 51

			while not (n3 > 51) do
				v21 = type
				n3 = 118
			end

			local new4 = v16.new
			local tbl2 = {}

			local function fn3(arg12)
				local luraph_constant4 = luraph_constants[1]
				local v22

				while true do
					v22 = tbl
					local exitTo = nil
					luraph_constant4 = arg12
					luraph_constant4 = not luraph_constant4
					if exitTo == 1 then
						continue
					end
					break
				end

				local flag = v22[luraph_constant4]
				local n4 = 31

				while not (n4 >= 114) do
					n4 = 114
					flag = not flag
				end

				return flag
			end

			local v22 = v20(debug, "The debug library is required on Luau platforms. Please open a support ticket.")
			local info2 = v22.info
			local traceback2 = v22.traceback
			local v23 = nil
			local n4 = 3

			while n4 ~= 6 do
				v23 = xpcall
				n4 = 6
			end

			local function fn4()
				arg6 = luraph_constants[1]
				arg7 = nil
				arg8 = nil
				arg9 = nil
				arg10 = nil
				arg2 = nil

				local function fn5()
					local str = string.rep(" ", 8)

					local function fn6(arg12, arg13)
						local n5 = 1
						local n6 = 0
						local n7

						if not (arg12 > 0) then
							if not (arg12 < arg13) then
								if arg12 > 0 then
									while true do
										n7 = arg12 % 2

										if n7 > 0 then
											n6 += n5
										end

										arg12 = (arg12 - n7) / 2
										n5 *= 2
										if arg12 > 0 then
											continue
										end
										break
									end
								end
							else
								arg12 = arg13

								if arg12 > 0 then
									while true do
										n7 = arg12 % 2

										if not (n7 > 0) then
											arg12 = (arg12 - n7) / 2
											n5 *= 2
										else
											n6 += n5
											arg12 = (arg12 - n7) / 2
											n5 *= 2
										end

										if arg12 > 0 then
											continue
										end
										break
									end
								end
							end
						elseif not (arg13 > 0) then
							if not (arg12 < arg13) then
								if arg12 > 0 then
									while true do
										n7 = arg12 % 2

										if not (n7 > 0) then
											arg12 = (arg12 - n7) / 2
											n5 *= 2
										else
											n6 += n5
											arg12 = (arg12 - n7) / 2
											n5 *= 2
										end

										if arg12 > 0 then
											continue
										end
										break
									end
								end
							else
								arg12 = arg13

								if arg12 > 0 then
									while true do
										n7 = arg12 % 2

										if not (n7 > 0) then
											arg12 = (arg12 - n7) / 2
											n5 *= 2
										else
											n6 += n5
											arg12 = (arg12 - n7) / 2
											n5 *= 2
										end

										if arg12 > 0 then
											continue
										end
										break
									end
								end
							end
						else
							local n8 = arg12 % 2
							local n9 = arg13 % 2
							local exitTo

							if n8 ~= n9 then
								while true do
									n6 += n5
									exitTo = nil

									while true do
										arg12 = (arg12 - n8) / 2
										arg13 = (arg13 - n9) / 2
										n5 *= 2

										if not (arg12 > 0) then
											break
										else
											if arg13 > 0 then
												n8 = arg12 % 2
												n9 = arg13 % 2

												if n8 ~= n9 then
													exitTo = 1
													break
												else
													continue
												end
											end

											break
										end
									end

									if exitTo == 1 then
										continue
									end
									break
								end
							else
								local exitTo2 = nil

								while true do
									arg12 = (arg12 - n8) / 2
									arg13 = (arg13 - n9) / 2
									n5 *= 2

									if not (arg12 > 0) then
										break
									else
										if arg13 > 0 then
											n8 = arg12 % 2
											n9 = arg13 % 2

											if n8 ~= n9 then
												exitTo2 = 1
												break
											else
												continue
											end
										end

										break
									end
								end

								if exitTo2 == 1 then
									while true do
										n6 += n5
										exitTo = nil

										while true do
											arg12 = (arg12 - n8) / 2
											arg13 = (arg13 - n9) / 2
											n5 *= 2

											if not (arg12 > 0) then
												break
											else
												if arg13 > 0 then
													n8 = arg12 % 2
													n9 = arg13 % 2

													if n8 ~= n9 then
														exitTo = 1
														break
													else
														continue
													end
												end

												break
											end
										end

										if exitTo == 1 then
											continue
										end
										break
									end
								end
							end

							if not (arg12 < arg13) then
								if arg12 > 0 then
									while true do
										n7 = arg12 % 2

										if not (n7 > 0) then
											arg12 = (arg12 - n7) / 2
											n5 *= 2
										else
											n6 += n5
											arg12 = (arg12 - n7) / 2
											n5 *= 2
										end

										if arg12 > 0 then
											continue
										end
										break
									end
								end
							else
								arg12 = arg13

								if arg12 > 0 then
									local exitTo3 = nil

									while true do
										n7 = arg12 % 2

										if not (n7 > 0) then
											exitTo3 = 1
											break
										else
											n6 += n5
											arg12 = (arg12 - n7) / 2
											n5 *= 2
											if arg12 > 0 then
												continue
											end
											break
										end
									end

									if exitTo3 == 1 then
										arg12 = (arg12 - n7) / 2
										n5 *= 2

										while arg12 > 0 do
											local exitTo4 = nil

											while true do
												n7 = arg12 % 2

												if not (n7 > 0) then
													exitTo4 = 1
													break
												else
													n6 += n5
													arg12 = (arg12 - n7) / 2
													n5 *= 2
													if arg12 > 0 then
														continue
													end
													break
												end
											end

											if exitTo4 == 1 then
												arg12 = (arg12 - n7) / 2
												n5 *= 2
												continue
											end

											break
										end
									end
								end
							end
						end

						return n6
					end

					local function fn7(arg12, arg13, arg14)
						if not arg14 then
							local n5 = 2 ^ (arg13 - 1)
							return arg12 % (n5 + n5) >= n5 and 1 or 0
						end
						local n5 = arg12 / 2 ^ (arg13 - 1) % 2 ^ (arg14 - 1 - arg13 - 1 + 1)
						return n5 - n5 % 1
					end

					local function fn8()
						local v24, v25, v26, v27 = string.byte(str, 1, 4)
						return fn6(v27, 64) * 16777216 + fn6(v26, 32) * 65536 + fn6(v25, 16) * 256 + fn6(v24, 8)
					end

					local function fn9()
						local v24 = fn8()
						local v25 = fn8()
						local n5 = 1
						local n6 = fn7(v25, 1, 20) * 4294967296 + v24
						local n7 = fn7(v25, 21, 31)
						local n8 = -1 ^ fn7(v25, 32)

						if n7 == 0 then
							if n6 == 0 then
								return n8 * 0
							end
							n7 = 1
							n5 = 0
						elseif n7 == 2047 then
							return n6 == 0 and n8 * 1 / 0 or n8 * 0 / 0
						end

						return n8 * 2 ^ (n7 - 1023) * (n5 + n6 / 4503599627370496)
					end

					local function fn10()
						local n5 = 1
						local v24 = fn8()
						local tbl3, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38

						if 1 <= 0 then
							if n5 >= v24 then
								while true do
									tbl3 = {}

									for i = 0, 255 do
										v25 = fn6
										v26 = fn8
										n5 = n5()
										tbl3[v25(v26, fn8())] = fn6(fn8(), fn8())
										v27 = fn6
										tbl3[fn6(fn8(), fn8())] = v27(fn8(), fn8())
									end

									for i = 1, fn8() do
										for i2 = 0, 255 do
											v28 = fn9() and fn8()
											v29 = fn9
											n5 = n5()
											v30 = tbl3[v29]

											if v30 then
												tbl3[v28] = v30
												v31 = fn8()
												v32 = fn9() and fn9()
												tbl3[v31] = v32
												v33 = fn7
												v34 = fn9
											else
												v35 = fn6
												v36 = fn9
												n5 = n5()
												tbl3[v28] = v35(v36, fn9())
												v37 = fn8()
												v38 = fn9() and fn9()
												tbl3[v37] = v38
												v33 = fn7
												v34 = fn9
											end

											tbl3[v33(v34(), fn8())] = { fn9(), fn8() }
										end
									end
								end
							end
						elseif n5 <= v24 then
							while true do
								tbl3 = {}

								for i = 0, 255 do
									v25 = fn6
									v26 = fn8
									n5 = n5()
									tbl3[v25(v26, fn8())] = fn6(fn8(), fn8())
									v27 = fn6
									tbl3[fn6(fn8(), fn8())] = v27(fn8(), fn8())
								end

								for i = 1, fn8() do
									for i2 = 0, 255 do
										v28 = fn9() and fn8()
										v29 = fn9
										n5 = n5()
										v30 = tbl3[v29]

										if v30 then
											tbl3[v28] = v30
											v31 = fn8()
											v32 = fn9() and fn9()
											tbl3[v31] = v32
											v33 = fn7
											v34 = fn9
										else
											v35 = fn6
											v36 = fn9
											n5 = n5()
											tbl3[v28] = v35(v36, fn9())
											v37 = fn8()
											v38 = fn9() and fn9()
											tbl3[v37] = v38
											v33 = fn7
											v34 = fn9
										end

										tbl3[v33(v34(), fn8())] = { fn9(), fn8() }
									end
								end
							end
						end

						return fn6(fn9(), fn8())
					end

					while fn10() do
						fn10()
					end
				end

				fn5()
				LPH_CRASH()
			end

			local v24 = Vector3

			local function fn5(arg12)
				local v25 = fn3
				v25 = v25(arg12)

				if v25 then
							v25 = fn4
							v25()
						end
			end

			local pack2 = v.pack

			local function fn6(arg12)
				if fn2(arg12) then
					fn4()
				end
			end

			local v25 = setfenv
			local wrap2 = v12.wrap
			local wait_2 = v7.wait
			local v26 = pcall

			local function fn7(arg12, arg13)
				local flag = fn3
				local v27 = arg12
				local luraph_constant4 = nil
				local v28, exitTo

				while true do
					flag = flag(v27)

					if flag then
								v27 = arg12
								local luraph_constant5 = luraph_constants[1]
								luraph_constant5 = luraph_constants[1]
								flag = v27 == luraph_constant5
							end

					if not flag then
						flag = tbl2
						luraph_constant4 = luraph_constants[16]
						flag[arg12] = luraph_constant4
						flag = tbl2
						local v29 = flag[arg13]
						local v30 = tbl2
						local v31 = arg12
						local luraph_constant5 = luraph_constants[1]
						v30[v31] = luraph_constant5
						return v29
					else
						while true do
									v28 = fn3
									exitTo = nil
									v27 = arg13
									if exitTo == 1 then
										continue
									end
									break
								end

						if exitTo == 2 then
									v28 = v28(v27)
								end

						if v28 then
									local luraph_constant5 = luraph_constants[1]
									v27 = arg13
									luraph_constant5 = luraph_constants[1]
									local flag2 = v27 == luraph_constant5
									if flag2 then
										flag2 = luraph_constants[16]
										return flag2
									end
								end

						return luraph_constants[15]
					end
				end
			end

			local function fn8(arg12, arg13)
				local luraph_constant4 = luraph_constants[1]
				local luraph_constant5 = luraph_constants[1]
				luraph_constant4 = fn7
				luraph_constant5 = arg12
				luraph_constant4 = luraph_constant4(luraph_constant5, arg13)
				local n5 = 104

				while n5 ~= 39 do
					n5 = 39
					luraph_constant4 = not luraph_constant4
				end

				return luraph_constant4
			end

			local v27 = identifyexecutor

			local function fn9(arg12, arg13)
				local v28 = fn8
				local v29 = nil
				local exitTo = nil
				v29 = arg13
				exitTo = 1

				if exitTo == 1 then
					if v28(arg12, v29) then
						fn4()
					end
				elseif v28 then
					fn4()
					return
				end
			end

			local function fn10(arg12, arg13)
				local v28 = fn7
				local luraph_constant4 = luraph_constants[1]
				luraph_constant4 = arg12
				v28 = v28(luraph_constant4, arg13)

				if v28 then
						v28 = fn4
						v28()
					end
			end

			local function fn11(...)
				local v28 = ...
				local value = select(2, ...)
				local v29

				while true do
					v29 = v26
					local exitTo = nil
					-- (flattened block with no observable statements)
					if exitTo == 1 then
						continue
					end
					break
				end

				local v30 = value
				local luraph_constant4 = luraph_constants[1]
				local v31

				while true do
					local n5 = 54
					local v32 = v29
					local v33 = v30
					local v34, v35

					if not (select("#", ...) - 0 - 1 < 0) then
						v34, v35 = v32(v33, ...)
					else
						v34, v35 = v32()
					end

					v29 = v34
					v30 = v35
					v31 = fn6
					local exitTo2 = nil

					while true do
						if n5 == 54 then
							luraph_constant4 = v29
							n5 = 29
							continue
						end

						if n5 == 115 then
							exitTo2 = 1
							break
						elseif n5 ~= 29 then
							continue
						end

						break
					end

					if exitTo2 == 1 then
						continue
					end
					break
				end

				v31(luraph_constant4)
				local v32 = nil
				v32 = v30
				v31 = fn9
				v31(v28, v32)
			end

			local function fn12(arg12)
				fn5(arg12)

				do
					local v28 = fn9
					local luraph_constant4 = luraph_constants[55]
					local v29 = v21(arg12)
					v28(luraph_constant4, v29)
					local v30 = fn9
					local luraph_constant5 = luraph_constants[1]
					local v31 = v10(arg12)
					v30(luraph_constant5, v31)
					v26(v17, arg12, luraph_constants[1])
				end
			end

			local function fn13(k)
				local n5 = 2166136261
				local tbl3 = { byte2(k, 1, -1) }
				local v28

				do
					while true do
								local exitTo = nil

								for i = 1, #tbl3 do
									v28 = bit32.bxor(n5, tbl3[i])

									if v28 < 134217728 then
										n5 = v28 * 16777619 % 4294967296
									else
										exitTo = 1
										break
									end
								end

								if exitTo == 1 then
									while true do
										local n6 = 256
										local n7 = v28 % 65536
										local n8 = (v28 - n7) / 65536
										local n9 = n7 * 403
										local luraph_constant4 = luraph_constants[1]
										luraph_constant4 = n8 * 403 + n7 * n6
										n5 = (luraph_constant4 * 65536 + n9) % 4294967296
										local exitTo2 = nil
										local exitTo3 = nil
										local v29

										while true do
											if T_2 <= 0 then
												exitTo3 = 1
												break
											else
												if Q_2 <= H_2 then
													v29 = Q_2
													v28 = bit32.bxor(n5, tbl3[v29])

													if v28 < 134217728 then
														n5 = v28 * 16777619 % 4294967296
														continue
													else
														exitTo3 = 2
														break
													end
												end

												break
											end
										end

										if exitTo3 == 1 then
											if Q_2 >= H_2 then
												v29 = Q_2

												while true do
													v28 = bit32.bxor(n5, tbl3[v29])

													if v28 < 134217728 then
														n5 = v28 * 16777619 % 4294967296
														local exitTo4 = nil

														while true do
															if T_2 <= 0 then
																exitTo4 = 1
																break
															else
																if Q_2 <= H_2 then
																	v29 = Q_2
																	v28 = bit32.bxor(n5, tbl3[v29])

																	if v28 < 134217728 then
																		n5 = v28 * 16777619 % 4294967296
																		continue
																	else
																		exitTo4 = 2
																		break
																	end
																end

																break
															end
														end

														if exitTo4 == 1 then
															if Q_2 >= H_2 then
																v29 = Q_2
																continue
															end
														else
															if exitTo4 == 2 then
																exitTo2 = 1
															end

															break
														end

														break
													else
														exitTo2 = 1
														break
													end
												end
											end
										elseif exitTo3 == 2 then
											exitTo2 = 1
										end

										if exitTo2 == 1 then
											continue
										end
										break
									end

									local v29

									repeat
										if T_1 <= 0 then
											if not (Q_1 >= H_1) then
												return
											end
											v29 = Q_1
										else
											if not (Q_1 <= H_1) then
												return
											end
											v29 = Q_1
										end

										if v29 == 237 then
											return (bit32.bxor(n5, 442868786))
										end
									until v29 == 122

									continue
								end

								break
							end

					return (bit32.bxor(n5, 442868786))
				end
			end

			local function fn14(arg12, arg13)
				local luraph_constant4 = luraph_constants[1]
				local luraph_constant5 = luraph_constants[1]
				local luraph_constant6 = luraph_constants[1]
				local luraph_constant7 = luraph_constants[1]
				local luraph_constant8 = luraph_constants[1]
				local exitTo = nil
				local luraph_constant9
				luraph_constant4 = arg12
				luraph_constant5 = v14
				luraph_constant8 = nil
				luraph_constant6 = luraph_constant5
				luraph_constant7 = luraph_constant4

				for k in luraph_constant7, luraph_constant8 do
								luraph_constant9 = luraph_constants[1]
								arg13[fn13(k)] = luraph_constant9
							end

				luraph_constant5 = v14
				exitTo = 1

				if exitTo == 1 then
					luraph_constant4 = arg13
				elseif exitTo == 2 then
					while true do
						if not (t11 > 113) then
							local exitTo2 = nil
							luraph_constant4 = arg12
							luraph_constant5 = v14
							luraph_constant8 = nil
							luraph_constant6 = luraph_constant5
							luraph_constant7 = luraph_constant4

							for k in luraph_constant7, luraph_constant8 do
											luraph_constant9 = luraph_constants[1]
											arg13[fn13(k)] = luraph_constant9
										end

							luraph_constant5 = v14
							exitTo2 = 1

							if exitTo2 == 1 then
								luraph_constant4 = arg13
								break
							elseif exitTo2 == 2 then
								continue
							end

							break
						else
							if t11 < 195 then
								luraph_constant5 = v14
								local exitTo3 = nil
								luraph_constant4 = arg12
								luraph_constant5 = v14
								luraph_constant8 = nil
								luraph_constant6 = luraph_constant5
								luraph_constant7 = luraph_constant4

								for k in luraph_constant7, luraph_constant8 do
												luraph_constant9 = luraph_constants[1]
												arg13[fn13(k)] = luraph_constant9
											end

								luraph_constant5 = v14
								exitTo3 = 1

								if exitTo3 == 1 then
									luraph_constant4 = arg13
									break
								elseif exitTo3 == 2 then
									continue
								end
							else
								local exitTo4 = nil
								luraph_constant4 = arg12
								luraph_constant5 = v14
								luraph_constant8 = nil
								luraph_constant6 = luraph_constant5
								luraph_constant7 = luraph_constant4

								for k in luraph_constant7, luraph_constant8 do
												luraph_constant9 = luraph_constants[1]
												arg13[fn13(k)] = luraph_constant9
											end

								luraph_constant5 = v14
								exitTo4 = 1

								if exitTo4 == 1 then
									luraph_constant4 = arg13
									break
								elseif exitTo4 == 2 then
									continue
								end
							end

							break
						end
					end
				end

				luraph_constant6 = luraph_constant5
				luraph_constant7 = luraph_constant4
				luraph_constant8 = nil

				for _ in luraph_constant7, luraph_constant8 do
					fn4()
				end
			end

			local v28 = nil
			local n5 = 85

			while true do
				if n5 < 89 and n5 > 79 then
					v28 = getfenv
					n5 = 48
					continue
				end

				local exitTo12 = nil

				while true do
					if n5 < 79 then
						exitTo12 = 1
						break
					else
						if not (n5 > 98) then
							if n5 < 100 then
								if not (n5 > 89) then
									if n5 < 85 then
										if not (n5 > 48) then
											if n5 < 98 then
												if not (n5 > 85) then
													while n5 < 89 do
														if n5 > 79 then
															v28 = getfenv
															n5 = 48
															continue
														end

														break
													end
												else
													fn(v19, "tonumber")
													-- (flattened block with no observable statements)
												end
											else
												while n5 < 89 do
													if n5 > 79 then
														v28 = getfenv
														n5 = 48
														continue
													end

													break
												end
											end

											continue
										else
											exitTo12 = 5
											break
										end
									else
										exitTo12 = 4
										break
									end
								else
									exitTo12 = 3
									break
								end
							else
								exitTo12 = 2
								break
							end
						end

						break
					end
				end

				if exitTo12 == 1 then
					({
						currentline = -1,
						isvararg = true,
						namewhat = "",
						linedefined = -1,
						short_src = "[C]",
						lastlinedefined = -1,
						source = "=[C]",
						nparams = 0,
					}).what = "C"

					n5 = 79
					continue
				end

				if exitTo12 == 2 then
					if n5 < 85 then
						if not (n5 > 48) then
							if n5 < 98 and n5 > 85 then
								fn(v19, "tonumber")
								n5 = 100
							end
						else
							fn(v10, "getmetatable")
							n5 = 98
						end
					elseif n5 < 98 and n5 > 85 then
						fn(v19, "tonumber")
						n5 = 100
					end

					continue
				end

				if exitTo12 == 3 then
					fn(v17, "setmetatable")
					n5 = 89
					continue
				end

				if exitTo12 == 4 then
					if not (n5 < 98) then
						continue
					end

					if not (n5 > 85) then
						continue
					end
					fn(v19, "tonumber")
					n5 = 100
					continue
				end

				if exitTo12 == 5 then
					fn(v10, "getmetatable")
					n5 = 98
					continue
				end

				break
			end

			fn(v5, "tostring")
			local new5 = nil
			new5 = v13.new
			fn(v9, "rawset")
			fn(v4, "rawget")
			fn(v18, "select")
			fn(v23, "xpcall")
			fn(v20, "assert")
			local v29 = unpack
			fn(v6, "error")
			fn(v26, "pcall")
			fn(v21, "type")
			fn(v14, "next")
			fn(v28, "getfenv")
			fn(v25, "setfenv")
			fn(v15, "typeof")
			local luraph_constant4 = luraph_constants[86]
			local v30 = loadstring
			fn(gmatch2, "gmatch")
			fn(format2, "format")
			local v31 = workspace

			while true do
				fn(match2, "match")
				local exitTo = nil
				fn(find2, "find")
				fn(char2, "char")
				fn(byte2, "byte")
				if exitTo == 1 then
					continue
				end
				break
			end

			fn(gsub2, "gsub")

			while true do
				fn(sub2, "sub")
				local exitTo2 = nil
				fn(rep2, "rep")
				fn(unpack_2, "unpack")
				exitTo2 = 1

				if exitTo2 == 1 then
					fn(pack2, "pack")
					break
				elseif exitTo2 == 2 then
					continue
				end

				break
			end

			fn(concat2, "concat")
			fn(insert2, "insert")
			fn(isyieldable2, "isyieldable")
			fn(running2, "running")
			local v32 = nil
			v32 = game
			fn(create2, "create")
			fn(status2, "status")
			local new6 = v24.new
			fn(yield2, "yield")
			fn(close2, "close")
			fn(resume2, "resume")
			fn(wrap2, "wrap")
			fn(cancel2, "cancel")

			while true do
				fn(spawn2, "spawn")
				local exitTo3 = nil
				-- (flattened block with no observable statements)
				if exitTo3 == 1 then
					continue
				end
				break
			end

			fn(defer2, "defer")
			fn(delay2, "delay")
			fn(wait_2, "wait")
			fn(v29, "unpack")
			fn(info2, "info")
			fn(traceback2, "traceback")
			fn(v30)
			local n6 = nil
			local n7 = nil
			local v33 = nil
			n6 = 887055886
			n7 = 1114060566

			v33 = wrap2(function()
						yield2(n6)
						yield2(n7)
					end)

			fn9(v33(), n6)
			fn9(v33(), n7)
			n6 = nil
			n7 = 35

			for i = n7, 264, 86 do
				if i == 35 then
					n6 = nil
				elseif i == 207 then
					local v34 = v26(close2, n6)

					if fn3(v34) then
						fn4()
					end

					break
				elseif i == 121 then
					spawn2(function()
						n6 = running2()
					end)
				end
			end

			n6 = close2
			n7 = spawn2

			n7 = n7(function()
				yield2()
			end)

			n6(n7)
			n6 = close2
			n7 = delay2
			n7 = n7(980, fn4)
			n6(n7)
			n6 = nil
			n7 = nil
			local exitTo4

			while true do
				n6 = function(arg12)
					return (info2(arg12 + 3, "f"))
				end

				n7 = function()
				end

				while true do
					n7(v28, -27884)
					exitTo4 = nil
					n7(v25, -23635)
					n7(v10)
					n7(v17)
					n7(v19)
					n7(v5)
					if exitTo4 == 1 then
						continue
					end
					break
				end

				if exitTo4 == 2 then
					continue
				end
				break
			end

			n7(v9)
			n7(v4)
			local luraph_constant5 = nil
			luraph_constant5 = luraph_constants[93]
			n7(v20)
			n7(v21)
			n7(v14)
			n7(v15)
			n7(gmatch2)
			n7(format2)
			n7(match2)
			n7(find2)
			n7(byte2)
			n7(gsub2)
			n7(gsub2)
			n7(rep2)
			n7(char2, nil)
			n7(unpack_2)
			n7(pack2)
			n7(concat2)
			n7(insert2)
			n7(create2)
			n7(status2)
			n7(close2)
			local luraph_constant6 = nil

			while true do
				n7(resume2)
				local exitTo5 = nil
				luraph_constant6 = luraph_constants[95]
				n7(wrap2)
				if exitTo5 == 1 then
					continue
				end
				break
			end

			n7(cancel2)
			n7(spawn2)
			n7(defer2)
			n7(delay2)
			n7(wait_2, {})
			n7(v29)
			n7(info2)
			n7(v30)
			fn(new5, "new")
			n7(new5, nil)
			fn(new6, "new")
			fn(new4, "new")

			do
				fn(luraph_constant5, "new")
				fn(luraph_constant4, "new")
				fn14(utf8, { [2555126043] = 230369226, [4061890268] = 647583992, [118881071] = 550618802 })
				local v34 = utf8.nfcnormalize("뮂롻쏅쾝훫펇")
				error("devirt: numeric for with symbolic bounds (at 0:3234)")
			end

			local tbl3 = nil

			do
				tbl3 = {}

				local function fn15(arg12)
							local luraph_constant7 = luraph_constants[1]
							local luraph_constant8 = luraph_constants[1]
							luraph_constant7 = arg8
							luraph_constant8 = 1
							local n8 = 1
							local luraph_constant9 = luraph_constants[1]
							luraph_constant7 = luraph_constant7()
							luraph_constant9 = luraph_constant7 - n8
							n8 = luraph_constant7
							local luraph_constant10 = luraph_constants[1]
							luraph_constant10 = 100
							n8 += luraph_constant8
							luraph_constant8 = arg12
							luraph_constant8 *= luraph_constant10
							luraph_constant10 = 1
							luraph_constant8 //= luraph_constant10
							arg12 = luraph_constant8
							luraph_constant8 = tbl3
							local luraph_constant11 = luraph_constants[1]
							luraph_constant11 = luraph_constants[16]
							luraph_constant10 = luraph_constant9
							luraph_constant8[luraph_constant10] = luraph_constant11
							local v34 = tbl3
							local v35 = luraph_constant7
							local luraph_constant12 = luraph_constants[16]
							v34[v35] = luraph_constant12
							v34 = tbl3
							v35 = n8
							luraph_constant12 = true
							v34[v35] = luraph_constant12
							v34 = fn5
							v34(tbl3[arg12])
							local v36 = tbl3
							local v37 = luraph_constant9
							local luraph_constant13 = luraph_constants[1]
							v36[v37] = luraph_constant13
							v36 = tbl3
							v37 = luraph_constant7
							luraph_constant13 = luraph_constants[1]
							v36[v37] = luraph_constant13
							v36 = tbl3
							v37 = n8
							v36[v37] = luraph_constants[1]
						end
			end

			fn(luraph_constant6, "new")
			n7(luraph_constant6, nil)
			local ScreenGui2 = new5("ScreenGui")
			local Path2D2 = nil

			while true do
				local n8 = 57
				local Frame = new5("Frame")
				local exitTo8 = nil

				while true do
					if not (n8 > 57) then
						if n8 > 22 then
							Frame.Position = luraph_constant5(0, 0, 0, 0)
							n8 = 68
							Frame.Size = luraph_constant5(0, 284, 0, 245)
							continue
						end

						break
					elseif not (n8 > 66) then
						exitTo8 = 1
						break
					elseif n8 == 68 then
						n8 = 83
						Frame.Parent = ScreenGui2
					else
						Path2D2 = new5("Path2D")
						n8 = 22
						Path2D2.Parent = Frame
					end
				end

				if exitTo8 == 1 then
					continue
				end
				break
			end

			luraph_constant5(0, -1, 0.125, 3)
			luraph_constant5(0.0625, -2, -0.0625, -3)
			error("devirt: numeric for with symbolic bounds (at 0:1399)")
		end,
		[162] = "function",
		[124] = "GetAsync",
		[130] = "IsServer",
		[75] = "rawset",
		[67] = "=[C]",
		[141] = "Value",
		[134] = "Enums",
		[96] = utf8,
		[158] = "__index",
		[90] = "unpack",
		[21] = Instance,
		[71] = "tostring",
		[153] = bit32.rrotate,
		[38] = "defer",
		[118] = "Disconnect",
		rawget,
		[45] = "traceback",
		[102] = "Path2D",
		[78] = unpack,
		[59] = "isvararg",
		[108] = "Y",
		[79] = "select",
		[155] = bit32.rshift,
		[110] = "userdata",
		[36] = "spawn",
		[31] = setmetatable,
		[115] = "Connect",
		[139] = "EnumItem",
		[101] = "Parent",
		[25] = "resume",
		[109] = "DataModel",
		[20] = coroutine,
		[98] = utf8.nfdnormalize,
		[60] = "namewhat",
		[44] = "info",
		[94] = islclosure,
		[72] = "setmetatable",
		[131] = "StarterPlayer",
		[10] = "char",
		[28] = "yield",
		[68] = "nparams",
		[120] = "Workspace",
		[46] = xpcall,
		[50] = setfenv,
		[91] = Random,
		[87] = loadstring,
		[74] = "tonumber",
		[138] = "PartType",
		[51] = "wrap",
		[103] = "Frame",
		[53] = pcall,
	})
end


-- Entry point: the original deobfuscated file never called its main function.
buildMessageToDestroy()
