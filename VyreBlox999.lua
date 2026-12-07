-- ===== VyreBlox bootstrap =====
-- Voidware helper (WindUI bridge), inlined. Provides the Toggles/Options/AddToggle API.
local VyreBloxHelper = (function()
local timedFunction = function(call, timeout, resFunction)
	timeout = timeout or 3
	local suc, err
	task.spawn(function()
		suc, err = pcall(function()
			return call()
		end)
	end)
	local start = tick()
	repeat
		task.wait()
	until suc ~= nil or tick() - start >= timeout
	if not suc then
		warn(debug.traceback(err))
	end
	if resFunction ~= nil then
		return resFunction(suc, err)
	end
	return suc, err
end

local WindUI

local commit = shared.WIND_UI_CUSTOM_COMMIT or "99445a5dd2bcb48c06dbe53b251522739a7ea2ff"

local approved, res = false, nil
for i = 1, 5 do
	timedFunction(
		function()
			return shared.WindUIDevMode
					and isfolder("vwdev")
					and isfile("vwdev/windui.lua")
					and readfile("vwdev/windui.lua")
				or game:HttpGet(
					"https://raw.githubusercontent.com/VapeVoidware/WindUI/" .. tostring(commit) .. "/dist/main.lua",
					true
				)
		end,
		5,
		function(suc, err)
			approved = suc
			res = suc and err
		end
	)
	if approved then
		break
	end
	task.wait(1)
end

WindUI = loadstring(res)()

getgenv().Toggles = getgenv().Toggles or {}
getgenv().Options = getgenv().Options or {}

for _, v in
	{
		"NightsInTheForest",
		"VoidwareForsaken",
		"VoidwareDoors",
		"VoidwareHypershot",
		"VoidwareInkGame",
		"PlantsVSBrainrots",
		"TheForge",
		"LavaBrainrots",
		"GardenHorizons",
	}
do
	if shared[v] then
		shared.VoidwareCustom = true
		break
	end
end

local WindUIAdapter = {}

local function wrapElement(name, element, isToggle)
	local mt = {
		__index = function(self, k)
			if k == "Value" then
				return self:Get()
			elseif k == "Set" then
				return function(_, v)
					self:Set(v)
				end
			else
				return rawget(self, k) or element[k]
			end
		end,
	}
	local wrapper = setmetatable({
		_element = element,
		Get = function(self)
			if
				tostring(self._element.__type) == "Slider"
				and type(self._element.Value) == "table"
				and self._element.Value.Default ~= nil
			then
				return self._element.Value.Default
			elseif tostring(self._element.__type) == "Colorpicker" and self._element.Default ~= nil then
				return self._element.Default
			else
				return self._element.Value
			end
		end,
		Set = function(self, v)
			if self._element.Set then
				self._element:Set(v)
			elseif self._element.Select then
				self._element:Select(v)
			else
				self._element.Value = v
			end
		end,
		SetValue = function(self, v)
			return self:Set(v)
		end,
		SetVisible = function(self, vis)
			if not (self._element ~= nil and self._element.Visible ~= nil) then
				return
			end
			if vis == nil then
				vis = not self._element.Visible
			end
			self._element.Visible = vis
		end,
	}, mt)
	if isToggle then
		wrapper.Get = function(self)
			return self._element.Value
		end
		wrapper.Set = function(self, v)
			self._element:Set(v)
		end
	end
	return wrapper
end

local HttpService = game:GetService("HttpService")

local folderPath = "WindUI"
if not isfolder(folderPath) then
	makefolder(folderPath)
end

local function SaveFile(fileName, data)
	local filePath = folderPath .. "/" .. fileName .. ".json"
	local jsonData = HttpService:JSONEncode(data)
	writefile(filePath, jsonData)
end

local function LoadFile(fileName)
	local filePath = folderPath .. "/" .. fileName .. ".json"
	if isfile(filePath) then
		local jsonData = readfile(filePath)
		return HttpService:JSONDecode(jsonData)
	end
end

local function ListFiles()
	local files = {}
	for _, file in ipairs(listfiles(folderPath)) do
		local fileName = file:match("([^/]+)%.json$")
		if fileName then
			table.insert(files, fileName)
		end
	end
	return files
end

local Section_Meta = {
	main = {
		"fun",
		"automation",
		"bring stuff",
		"main",
		"teleport",
		"visuals",
		"local player",
	},
	other = {
		"information",
		"misc",
		"theme",
		"config",
	},
}

local section = setmetatable({
	_cache = {},
	register = function(self, _win)
		self._win = _win
	end,
}, {
	__call = function(self, name)
		if self._cache[name] then
			return self._cache[name]
		end
		self._cache[name] = self._win:Section({
			Title = name,
			Opened = true,
		})
		return self._cache[name]
	end,
})

local LanguageFlags = {
	["en"] = "🇺🇸", -- English (United States default)
	["en-GB"] = "🇬🇧", -- English (United Kingdom)
	["en-CA"] = "🇨🇦", -- English (Canada)
	["fr"] = "🇫🇷", -- French
	["fr-CA"] = "🇨🇦", -- French (Canada)
	["es"] = "🇪🇸", -- Spanish (Spain)
	["es-CA"] = "🇪🇸", -- Spanish (Catalan)
	["ca"] = "🇪🇸", -- Spanish (Catalan)
	["da"] = "🇩🇰", -- Danish
	["es-MX"] = "🇲🇽", -- Spanish (Mexico)
	["pt"] = "🇵🇹", -- Portuguese
	["pt-BR"] = "🇧🇷", -- Portuguese (Brazil)
	["de"] = "🇩🇪", -- German
	["it"] = "🇮🇹", -- Italian
	["nl"] = "🇳🇱", -- Dutch
	["ru"] = "🇷🇺", -- Russian
	["uk"] = "🇺🇦", -- Ukrainian
	["pl"] = "🇵🇱", -- Polish
	["cs"] = "🇨🇿", -- Czech
	["sk"] = "🇸🇰", -- Slovak
	["sl"] = "🇸🇮", -- Slovenian
	["hr"] = "🇭🇷", -- Croatian
	["sr"] = "🇷🇸", -- Serbian
	["bs"] = "🇧🇦", -- Bosnian
	["mk"] = "🇲🇰", -- Macedonian
	["bg"] = "🇧🇬", -- Bulgarian
	["ro"] = "🇷🇴", -- Romanian
	["hu"] = "🇭🇺", -- Hungarian
	["tr"] = "🇹🇷", -- Turkish
	["el"] = "🇬🇷", -- Greek
	["he"] = "🇮🇱", -- Hebrew
	["ar"] = "🇸🇦", -- Arabic (default: Saudi Arabia)
	["fa"] = "🇮🇷", -- Persian
	["ur"] = "🇵🇰", -- Urdu
	["hi"] = "🇮🇳", -- Hindi
	["bn"] = "🇧🇩", -- Bengali
	["ta"] = "🇮🇳", -- Tamil (India)
	["te"] = "🇮🇳", -- Telugu
	["ml"] = "🇮🇳", -- Malayalam
	["kn"] = "🇮🇳", -- Kannada
	["pa"] = "🇮🇳", -- Punjabi
	["gu"] = "🇮🇳", -- Gujarati
	["ne"] = "🇳🇵", -- Nepali
	["si"] = "🇱🇰", -- Sinhala
	["th"] = "🇹🇭", -- Thai
	["lo"] = "🇱🇦", -- Lao
	["km"] = "🇰🇭", -- Khmer
	["vi"] = "🇻🇳", -- Vietnamese
	["id"] = "🇮🇩", -- Indonesian
	["ms"] = "🇲🇾", -- Malay
	["fil"] = "🇵🇭", -- Filipino
	["zh"] = "🇨🇳", -- Chinese (Simplified default: China)
	["zh-CN"] = "🇨🇳", -- Simplified Chinese
	["zh-Hans"] = "🇨🇳", -- Simplified Chinese
	["zh-TW"] = "🇹🇼", -- Traditional Chinese (Taiwan)
	["zh-HK"] = "🇭🇰", -- Traditional Chinese (Hong Kong)
	["ja"] = "🇯🇵", -- Japanese
	["ko"] = "🇰🇷", -- Korean
	["mn"] = "🇲🇳", -- Mongolian
	["am"] = "🇪🇹", -- Amharic
	["sw"] = "🇰🇪", -- Swahili
	["zu"] = "🇿🇦", -- Zulu
	["xh"] = "🇿🇦", -- Xhosa
	["st"] = "🇿🇦", -- Sotho
	["af"] = "🇿🇦", -- Afrikaans
	["yo"] = "🇳🇬", -- Yoruba
	["ig"] = "🇳🇬", -- Igbo
	["ha"] = "🇳🇬", -- Hausa
	["so"] = "🇸🇴", -- Somali,
	["no"] = "🇳🇴", -- Norwegian
}

local RuntimeLib = {
	Init = function(self, _win)
		if shared.VoidwareCustom then
			self.Sections = setmetatable({}, {
				__index = function(self, key)
					return _win
				end,
			})
			--[[section:register(_win)
            self.Sections.Main = section("Main")
            self.Sections.Other = section("Other")
            self.Sections = setmetatable({
                Main = section("Main"),
                Other = section("Other")
            }, {
                __index = function(self, key)
                    return self.Sections.Other
                end
            })--]]
		else
			self.Sections.Games = _win:Section({
				Title = shared.VoidwareCustom and "Main" or "Games",
				Opened = true,
			})
			if shared.VoidwareCustom then
				WindUIAdapter._maintab = self.Sections.Games:Tab({ Title = "Main", Icon = "superscript" })
			end
			self.Sections.ESP = _win:Section({
				Title = "ESP",
				Opened = true,
			})
			self.Sections.Config = _win:Section({
				Title = "Config",
				Opened = true,
				Visible = false,
			})
			self.Sections.Other = _win:Section({
				Title = "Other",
				Opened = true,
			})
		end
		shared.CREATE_TAG_FUNCTION_WIND_UI = function(...)
			local args = { ... }
			pcall(function()
				_win:Tag(unpack(args))
			end)
		end
		pcall(function()
			if shared.TargetLanguage and LanguageFlags[tostring(shared.TargetLanguage)] then
				_win:Tag({
					Title = tostring(shared.TargetLanguage) .. " " .. tostring(
						LanguageFlags[tostring(shared.TargetLanguage)]
					),
					Color = Color3.fromHex("#ffffff"),
				})
			end
			if shared.VoidDev then
				if shared.ExternalDev then
					_win:Tag({
						Title = "🔥 Gay Mode",
						Color = Color3.fromHex("#5500ffff"),
					})
				else
					_win:Tag({
						Title = "🔥 Dev Mode",
						Color = Color3.fromHex("#9370DB"),
					})
				end
			end
			if shared.TestingMode or shared.StagingMode then
				_win:Tag({
					Title = "🛠️ Testing Mode",
					Color = Color3.fromHex("#FFD700"),
				})
			end
			if tostring(shared.environment) == "translator_env" then
				_win:Tag({
					Title = "✍️ (Translation) Testing Mode",
					Color = Color3.fromHex("#32CD32"),
				})
			end
		end)
		self._loaded = true
		WindUI._win = _win
		WindUI.OnUnload = _win.OnDestroy
	end,
	Sections = {},
	_loaded = false,
	GetSection = function(self, title)
		assert(self._loaded, "[RuntimeLib]: Tried getting section before being loaded.")
		title = string.lower(title)
		if shared.VoidwareCustom then
			if table.find(Section_Meta.main, title) then
				return self.Sections.Main
			elseif table.find(Section_Meta.other, title) then
				return self.Sections.Other
			else
				return WindUI._win
			end
		else
			if string.find(title, "esp") or string.find(title, "self") then
				return self.Sections.ESP
			elseif
				string.find(title, "misc")
				or string.find(title, "information")
				or string.find(title, "security")
				or string.find(title, "performance")
				or string.find(title, "useful")
				or string.find(title, "ui section")
				or string.find(title, "ambient")
			then
				return self.Sections.Other
			else
				return self.Sections.Games
			end
		end
	end,
	HandleSection = function(self, title, tab)
		if title ~= "Information" then
			return
		end

		if WindUI._win then
			for i, v in pairs(WindUI._win.TabModule.Tabs) do
				if v.Title == "Information" then
					WindUI._win:SelectTab(i)
					break
				end
			end
		end

		pcall(function()
			if shared.VW_AUTOFARM_SCRIPT then
				tab:Section({
					Title = "Voidware Auto Farm Script 🎉 ",
					TextXAlignment = "Left",
					TextSize = 20,
				})
			end
		end)

		shared.WindUI = WindUI

		if not shared.VoidwareCSInit then
			local InviteCode = "voidware"
			local DiscordAPI = "https://discord.com/api/v10/invites/"
				.. InviteCode
				.. "?with_counts=true&with_expiration=true"

			local suc, Response
			task.spawn(function()
				local ok, result = pcall(function()
					return WindUI.Creator.Request({
						Url = DiscordAPI,
						Method = "GET",
						Headers = {
							["User-Agent"] = "RobloxBot/1.0",
							["Accept"] = "application/json",
						},
					})
				end)
				if ok and result and result.Body then
					local decoded = HttpService:JSONDecode(result.Body)
					suc, Response = true, decoded
				else
					suc, Response = false, result
				end
			end)

			local start = tick()
			repeat
				task.wait()
			until suc ~= nil or tick() - start >= 5

			if suc and Response and Response.guild then
				local DiscordInfo = tab:Paragraph({
					Title = Response.guild.name,
					Thumbnail = "https://cdn.discordapp.com/banners/1143463175019302942/1aeaf6910d47902a25094a0258714961.webp?size=512",
					Desc = ' <font color="#52525b">•</font> Member Count : '
						.. tostring(Response.approximate_member_count)
						.. '\n <font color="#16a34a">•</font> Online Count : '
						.. tostring(Response.approximate_presence_count),
					Image = "https://cdn.discordapp.com/icons/"
						.. Response.guild.id
						.. "/"
						.. Response.guild.icon
						.. ".png?size=1024",
					ImageSize = 42,
				})

				tab:Button({
					Title = shared.TRANSLATION_FUNCTION and shared.TRANSLATION_FUNCTION("Update Discord Info")
						or "Update Discord Info",
					Image = "refresh-ccw",
					Callback = function()
						local UpdatedResponse = HttpService:JSONDecode(WindUI.Creator.Request({
							Url = DiscordAPI,
							Method = "GET",
						}).Body)
						if UpdatedResponse and UpdatedResponse.guild then
							DiscordInfo:SetDesc(
								' <font color="#52525b">•</font> Member Count : '
									.. tostring(UpdatedResponse.approximate_member_count)
									.. '\n <font color="#16a34a">•</font> Online Count : '
									.. tostring(UpdatedResponse.approximate_presence_count)
							)
						end
					end,
				})
			end
		else
			local ChannelID = "UCxzH512TVLFHTSme89LXyiA"
			local ChannelName = "PedrinTravasOFC"
			local ChannelPFP =
				"https://yt3.googleusercontent.com/L5q8RzOVaiD8VVpyZpbuiqoekSLic8Zg43tjH9tjiah0u91-DJIQR2HmAG6sCg6nVSwILMRi=s160-c-k-c0x00ffffff-no-rj"
			local ChannelBanner =
				"https://yt3.googleusercontent.com/mNqqWUAlCf1iZ75dunc6NRbidAbyL_n1P8YvOegyUjdHUe-uKZYvEDxxRtEoY9xW3mvOAfaH=w2276-fcrop64=1,00005a57ffffa5a8-k-c0xffffffff-no-nd-rj"

			task.spawn(function()
				local ok, result = pcall(function()
					return WindUI.Creator.Request({
						Url = "https://www.youtube.com/feeds/videos.xml?channel_id=" .. ChannelID,
						Method = "GET",
					})
				end)
				if ok and result and result.Body then
					local name = result.Body:match("<title>(.-)</title>")
					if name and name ~= "" then
						ChannelName = name
					end
				end
			end)

			tab:Paragraph({
				Title = ChannelName,
				Thumbnail = ChannelBanner,
				Desc = ' <font color="#ff0000">•</font> YouTube Channel'
					.. '\n <font color="#52525b">•</font> Click below to subscribe! 🔔',
				Image = ChannelPFP,
				ImageSize = 42,
			})

			tab:Button({
				Title = "🔔 Subscribe",
				Image = "youtube",
				Callback = function()
					setclipboard("https://www.youtube.com/channel/" .. ChannelID .. "?sub_confirmation=1")
					WindUIAdapter:Notify("YouTube", "Subscribe link copied! Open your browser 🔔", 3, true)
				end,
			})
		end

		local keybind = shared.VoidwareInkGame and "M" or "RightShift"
		local kbtext = shared.VoidwareCSInit and "Pedrin Hub Keybind" or "Voidware Keybind"
		tab:Keybind({
			Title = shared.TRANSLATION_FUNCTION and shared.TRANSLATION_FUNCTION(kbtext) or kbtext,
			Desc = shared.TRANSLATION_FUNCTION and shared.TRANSLATION_FUNCTION("Keybind to open ui")
				or "Keybind to open ui",
			Value = keybind,
			Callback = function(v)
				keybind = tostring(v)
				WindUI._win:SetToggleKey(Enum.KeyCode[v])
			end,
		})

		pcall(function()
			WindUI._win:SetToggleKey(Enum.KeyCode[keybind])
		end)

		WindUI._win:OnClose(function()
			WindUIAdapter:Notify("Window Closed", `Press {tostring(keybind)} to open Voidware again`, 1.5, true)
		end)
	end,
	LoadSaving = function(self)
		assert(self._loaded, "[RuntimeLib]: Tried loading saving before being loaded.")

		--local SavingTab = self.Sections.Config:Tab({ Title = "Saving" })
		--local LoadingTab = self.Sections.Config:Tab({ Title = "Loading" })

		local ConfigTab = self.Sections.Config:Tab({ Title = "Config" })
		local HttpService = game:GetService("HttpService")
		local FileSystem = {
			_verify_path = function(self, path)
				local folderPath = path:match("(.+)/[^/]+$") or path:match("(.+)\\[^\\]+$")

				if folderPath then
					local folders = {}
					local currentPath = ""
					for folder in folderPath:gmatch("[^/\\]+") do
						table.insert(folders, folder)
					end

					for _, folder in ipairs(folders) do
						currentPath = currentPath .. (currentPath == "" and "" or "/") .. folder
						local suc, err = self:addFolder(currentPath)
						if not suc then
							return false, err
						end
					end
				end
				return true
			end,
			addFolder = function(self, name)
				if not isfolder(name) then
					local suc, err = pcall(makefolder, name)
					if not suc then
						warn(err)
					end
					return suc, err
				end
				return true, nil
			end,
			addFile = function(self, path, contents, ignoreIfExists)
				self:_verify_path(path)

				if isfile(path) and ignoreIfExists then
					return
				end

				local suc, err = pcall(writefile, path, contents)
				if not suc then
					warn("Failed to write file: " .. tostring(err))
					return false, err
				end
				return true, nil
			end,
			fetchFile = function(self, path)
				self:_verify_path(path)
				return isfile(path) and readfile(path)
			end,
			encodeTable = function(self, tbl)
				local suc, res = pcall(function()
					return HttpService:JSONEncode(tbl)
				end)
				if not suc then
					warn(res)
					return nil
				end
				return res
			end,
			decodeTable = function(self, str)
				local suc, res = pcall(function()
					return HttpService:JSONDecode(str)
				end)
				if not suc then
					warn(res)
					return nil
				end
				return res
			end,
		}

		FileSystem:addFolder("voidware_linoria")

		local default_metatable
		default_metatable = setmetatable({}, {
			__call = function()
				return default_metatable
			end,
			__index = function()
				return default_metatable
			end,
			__default_metatableindex = function()
				return default_metatable
			end,
		})

		local ConfigManager = setmetatable({
			__config = "default",
			__resolver = {
				_cache = {},
				_resolveKey = function(self, key: string)
					key = tostring(key)
					if self._cache[key] then
						return self._cache[key]
					end
					local res
					if key == "Colorpicker" then
						res = "ColorPicker"
					else
						res = key
					end
					self._cache[key] = res
					return res
				end,
				_resolveValue = function(self, key, tbl)
					local _type = self:_resolveKey(key.__type)
					if _type == "ColorPicker" then
						tbl.transparency = key.Transparency
						tbl.value = tostring(Color3.fromHSV(key.Hue, key.Sat, key.Vib):ToHex())
					elseif _type == "Slider" then
						tbl.value = key.Value.Default
					elseif _type == "Input" then
						tbl.text = key.Value
					elseif _type == "Dropdown" then
						if not key.Multi then
							tbl.value = key.Value
						end
					else
						tbl.value = key.Value
					end
				end,
			},
			__loader = {
				_return = setmetatable({}, {
					__call = function(self, res, info)
						return {
							res = res,
							info = info,
						}
					end,
				}),
				_load_object = function(self, obj, config)
					local suc, err = pcall(function()
						local key = config.__registry[obj.idx]
						if not key then
							return self._return(false, "key not found!")
						end
						if obj.type == "ColorPicker" then
							if key.__type ~= "Colorpicker" then
								return self._return(false, "type mismatch (" .. tostring(obj.type) .. ")")
							end
							key:Update(Color3.fromHex(obj.value), obj.transparency)
						elseif obj.type == "Dropdown" then
							if key.__type ~= "Dropdown" then
								return self._return(false, "type mismatch (" .. tostring(obj.type) .. ")")
							end
							if key.Multi then
								return self._return(false, "dropdown with [multi] enabled")
							end
							key:Refresh({ key.value })
						else
							if key.Set then
								key:Set(obj.value)
							elseif key.Select then
								key:Select(obj.value)
							else
								key.Value = obj.value
							end
						end
						return self._return(true, "")
					end)
					if not suc then
						warn(
							"[_load_object]: Failure for "
								.. tostring(
									obj ~= nil and type(obj) == "table" and tostring(obj.idx) or "[invalid obj format]"
								)
								.. ": "
								.. tostring(err)
						)
					else
						if not err.res then
							warn("[_load_object]: Failure for " .. tostring(obj.idx) .. ": " .. tostring(err.err))
						end
					end
				end,
				load = function(self, data, config)
					for _, v in pairs(data) do
						task.spawn(function()
							self:_load_object(v, config)
						end)
					end
				end,
			},
		}, {
			__call = function(self)
				return self
			end,
			__index = function(self, key)
				if key == "CreateConfig" then
					return function(self, name)
						self._main_path = "voidware_linoria/" .. tostring(name)
						self._file_path = self._main_path .. "/settings/" .. tostring(name) .. ".json"
						FileSystem:addFolder(self._main_path)
						FileSystem:addFolder(self._main_path .. "/themes")
						FileSystem:addFolder(self._main_path .. "/settings")
						FileSystem:addFile(self._main_path .. "/settings/autoload.txt", tostring(name))
						FileSystem:addFile(self._file_path, FileSystem:encodeTable({ objects = {} }), true)
						self.__config = setmetatable({
							__main = self,
							__registry = {},
							__loader = self.__loader,
							__resolver = self.__resolver,
							__current_data = { objects = {} },
							Save = function(self)
								for i, v in pairs(self.__current_data.objects) do
									local reg = self.__registry[v.idx]
									if not reg then
										warn(
											"[__current_data]: Data table found for "
												.. tostring(v.idx)
												.. " but not in the registry???"
										)
										table.remove(self.__current_data.objects, i)
										continue
									end
									self.__resolver:_resolveValue(reg, v)
								end
								FileSystem:addFile(self._file_path, FileSystem:encodeTable(self.__current_data))
							end,
							Load = function(self)
								local file = FileSystem:fetchFile(self._file_path)
								if not file then
									warn("no config file found!")
									return
								end
								local data = FileSystem:decodeTable(file)
								if not data then
									warn("error fetching the data!")
									return
								end
								self.__loader:load(data.objects, self)
							end,
							Register = function(self, index, key)
								assert(
									not self.__registry[index],
									"[__config:Register]: Key with index " .. tostring(index) .. " already exists!"
								)
								self.__registry[index] = key
								local forIndex = {
									idx = index,
									type = self.__resolver:_resolveKey(key.__type),
								}
								self.__resolver:_resolveValue(key, forIndex)
								table.insert(self.__current_data.objects, forIndex)
							end,
						}, {
							__tostring = "__config",
							__index = function(self, key)
								warn("Unknown key given to __config: " .. tostring(key) .. "! Returning default val.")
								return default_metatable
							end,
						})
						return self.__config
					end
				else
					warn("Unknown key given to ConfigManager: " .. tostring(key) .. "! Returning default val.")
					return self
				end
			end,
		})
		ConfigManager = WindUI._win.ConfigManager
		local config = ConfigManager:CreateConfig("default")
		WindUI._config = config

		ConfigTab:Button({
			Title = "Save",
			Desc = "Saves elements to config",
			Callback = function()
				config:Save()
			end,
		})

		ConfigTab:Button({
			Title = "Load",
			Desc = "Loads elements from config",
			Callback = function()
				config:Load()
			end,
		})

		config:Load()

		--[[local fileNameInput = ""
        SavingTab:Input({
            Title = "Write File Name",
            PlaceholderText = "Enter file name",
            Callback = function(text)
                fileNameInput = text
            end
        })

        SavingTab:Button({
            Title = "Save File",
            Callback = function()
                if fileNameInput ~= "" then
                    SaveFile(fileNameInput, { Transparent = WindUI:GetTransparency(), Theme = WindUI:GetCurrentTheme() })
                end
            end
        })

        local filesDropdown
        local files = ListFiles()

        filesDropdown = LoadingTab:Dropdown({
            Title = "Select File",
            Multi = false,
            AllowNone = true,
            Values = files,
            Callback = function(selectedFile)
                fileNameInput = selectedFile
            end
        })

        LoadingTab:Button({
            Title = "Load File",
            Callback = function()
                if fileNameInput ~= "" then
                    local data = LoadFile(fileNameInput)
                    if data then
                        WindUI:Notify({
                            Title = "File Loaded",
                            Content = "Loaded data: " .. HttpService:JSONEncode(data),
                            Duration = 5,
                        })
                        if data.Transparent then 
                            WindUI._win:ToggleTransparency(data.Transparent)
                            ToggleTransparency:SetValue(data.Transparent)
                        end
                        if data.Theme then WindUI:SetTheme(data.Theme) end
                    end
                end
            end
        })

        LoadingTab:Button({
            Title = "Overwrite File",
            Callback = function()
                if fileNameInput ~= "" then
                    SaveFile(fileNameInput, { Transparent = WindUI:GetTransparency(), Theme = WindUI:GetCurrentTheme() })
                end
            end
        })

        LoadingTab:Button({
            Title = "Refresh List",
            Callback = function()
                filesDropdown:Refresh(ListFiles())
            end
        })--]]
	end,
	LoadThemes = function(self)
		local ThemesTab = self.Sections.Config:Tab({ Title = "Theme", Icon = "app-window-mac" })
		local themeValues = {}
		for name, _ in pairs(WindUI:GetThemes()) do
			table.insert(themeValues, name)
		end

		local themeDropdown = ThemesTab:Dropdown({
			Title = "Select Theme",
			Multi = false,
			AllowNone = false,
			Value = nil,
			Values = themeValues,
			Callback = function(theme)
				WindUI:SetTheme(theme)
			end,
		})
		if shared.VoidwareForsaken then
			pcall(function()
				WindUI:SetTheme("Red")
			end)
		elseif shared.VoidwareCSInit then
			pcall(function()
				WindUI:SetTheme("PhantomStorm")
			end)
		else
			pcall(function()
				WindUI:SetTheme("Easter")
			end)
		end
		themeDropdown:Select(WindUI:GetCurrentTheme())

		local ToggleTransparency = ThemesTab:Toggle({
			Title = "Toggle Window Transparency",
			Callback = function(e)
				WindUI._win:ToggleTransparency(e)
			end,
			Value = WindUI:GetTransparency(),
		})

		local currentThemeName = WindUI:GetCurrentTheme()
		local themes = WindUI:GetThemes()

		local ThemeAccent = themes[currentThemeName].Accent
		local ThemeOutline = themes[currentThemeName].Outline
		local ThemeText = themes[currentThemeName].Text
		local ThemePlaceholderText = themes[currentThemeName].Placeholder

		function updateTheme()
			WindUI:AddTheme({
				Name = currentThemeName,
				Accent = ThemeAccent,
				Outline = ThemeOutline,
				Text = ThemeText,
				Placeholder = ThemePlaceholderText,
			})
			WindUI:SetTheme(currentThemeName)
		end

		local CreateInput = ThemesTab:Input({
			Title = "Theme Name",
			Value = currentThemeName,
			Callback = function(name)
				currentThemeName = name
			end,
		})

		ThemesTab:Colorpicker({
			Title = "Background Color",
			Default = ThemeAccent,
			Callback = function(color)
				ThemeAccent = color:ToHex()
			end,
		})

		ThemesTab:Colorpicker({
			Title = "Outline Color",
			Default = ThemeOutline,
			Callback = function(color)
				ThemeOutline = color:ToHex()
			end,
		})

		ThemesTab:Colorpicker({
			Title = "Text Color",
			Default = ThemeText,
			Callback = function(color)
				ThemeText = color:ToHex()
			end,
		})

		ThemesTab:Colorpicker({
			Title = "Placeholder Text Color",
			Default = ThemePlaceholderText,
			Callback = function(color)
				ThemePlaceholderText = color:ToHex()
			end,
		})

		ThemesTab:Button({
			Title = "Update Theme",
			Callback = function()
				updateTheme()
			end,
		})
	end,
	RegisterSavingObject = function(self, index, obj)
		task.spawn(function()
			repeat
				task.wait()
			until WindUI._config ~= nil or WindUI.Unloaded
			WindUI._config:Register(index, obj)
		end)
	end,
}

WindUIAdapter.RuntimeLib = RuntimeLib

local UserInputService = game:GetService("UserInputService")
local ismobile = UserInputService.TouchEnabled
	and not UserInputService.KeyboardEnabled
	and not UserInputService.MouseEnabled

local isDelta = timedFunction(
	function()
		return string.find(string.lower(tostring(identifyexecutor())), "delta")
	end,
	5,
	function(suc, err)
		return suc and err
	end
)
function WindUIAdapter:CreateWindow(opts)
	local win = WindUI:CreateWindow({
		Title = opts.Title or "Window",
		Icon = opts.Icon or "door-open",
		Background = opts.Background,
		Author = opts.Footer,
		NewElements = true,
		Folder = opts.Folder or "WindUIAdapter",
		Size = opts.Size or (isDelta and UDim2.fromOffset(720, 620) or UDim2.fromOffset(520, 420)),
		-- opts.Size or ismobile and shared.MobileSizeTesting and UDim2.fromOffset(320, 240) or UDim2.fromOffset(580, 460),
		Theme = opts.Theme or "Dark",
		HideSearchBar = opts.HideSearchBar,
		ScrollBarEnabled = false,
		User = { Enabled = opts.UserEnabled },
		Topbar = {
			Height = 44,
			ButtonsType = "Mac",
		},
	})
	RuntimeLib:Init(win)
	local obj = setmetatable({ _win = win }, { __index = WindUIAdapter.Window })
	--obj.Unload = WindUIAdapter.Unload
	obj.Unloaded = false
	return obj
end

WindUIAdapter.Window = {}

function WindUIAdapter.Window:AddTab(title, icon)
	--local tab = self._win:Tab({ Title = title, Icon = icon })
	--return setmetatable({ _tab = tab }, { __index = WindUIAdapter.Tab })
	return setmetatable({ _win = self._win }, { __index = WindUIAdapter.TempTab })
end

local function GetTab(name)
	if shared.TRANSLATION_FUNCTION then
		name = shared.TRANSLATION_FUNCTION(name)
	end
	for i, v in pairs(WindUI._win.TabModule.Tabs) do
		if v.Title == name then
			return v
		end
	end
end

local function GetMiscTab()
	if WindUI._misctab then
		return WindUI._misctab
	end
	WindUI._misctab = GetTab("Misc")
	return WindUI._misctab
end

local function GetAutomationTab()
	if WindUI._automationtab then
		return WindUI._automationtab
	end
	WindUI._automationtab = GetTab("Automation") or GetTab("Auto")
	return WindUI._automationtab
end

local Tabs_Meta = {
	maintab = {
		"hitbox expansion",
		"tree farm",
		--"taming",
		"infintie saplings",
		"infinite acorns",
		"entity godmode",
		--"fishing",
		"kill aura",
		"farm settings",
		--"mine aura",
		"ice aura",
		"ore aura",
		"aura",
		"health",
		"auto bandage",
		"other",
		"auto eat",
		"infinitefly",
		"security",
		"anti afk",
		"plant value",
		"auto vote",
		"interaction",
		"killaura",
		"webhook message",
		"anti death",
		"infinite stamina",
		"full bright",
		"player attach",
		"gun mods",
		"anti hit",
	},
	automation = {
		"auto sell",
		"auto buy",
		"auto plant",
		"auto pickup",
		"auto fuse",
		"auto buy seed",
		"auto chest",
		"auto favorite",
		"auto crock pot",
		"auto stun",
		"auto campfire",
		"auto collect",
		"plant stuff",
		"plant & build stuff",
		"auto open seed boxes",
		"auto brainrot invasion",
		"auto complete flow game",
	},
	playertab = {
		"fly",
		--"performance",
		"security",
		"player",
		"ambient",
		"self",
	},
	misc = {
		"useful stuff",
		"coordinates",
		"credits",
		"misc",
	},
	visuals = {
		"main esp",
		"esp",
		"esp settings",
		"hide and seek esp",
	},
	rebel = {
		"rebel",
		"aimbot",
		"auto shoot",
	},
	vip = {
		"vip",
		"title choice",
	},
	updatefocused = {
		--"update focused",
		"easter update",
		"jungle update",
		"valentines update",
		"hard mode update",
		"fairy update",
		"christmas",
		"classes",
		"thanksgiving",
		"injured deer",
		"fishing",
		"taming",
		"halloween",
		"candy farm",
		"maze",
	},
}

local Sec_Meta = {
	"bring settings",
}

if shared.VoidwareInkGame then
	table.insert(Tabs_Meta.misc, "performance")
else
	Tabs_Meta.rebel = nil
	Tabs_Meta.vip = nil
	if shared.TheForge then
		local id1, id2 = table.find(Tabs_Meta.maintab, "kill aura"), table.find(Tabs_Meta.maintab, "mine aura")
		if id1 then
			table.remove(Tabs_Meta.maintab, id1)
		end
		if id2 then
			table.remove(Tabs_Meta.maintab, id2)
		end
		table.insert(Tabs_Meta.visuals, "performance")
		table.remove(Tabs_Meta.misc, table.find(Tabs_Meta.misc, "useful stuff"))
		table.insert(Tabs_Meta.visuals, "useful stuff")
	end
end

WindUIAdapter.TempTabBox = {}
function WindUIAdapter.TempTabBox:AddTab(title, icon)
	return WindUIAdapter.TempTab:handleGroupBox(title, icon)
end

WindUIAdapter.TempTab = {}
function WindUIAdapter.TempTab:AddRightTabbox()
	return setmetatable({ _win = self._win }, { __index = WindUIAdapter.TempTabBox })
end
function WindUIAdapter.TempTab:handleGroupBox(title, icon)
	local searchIndex = shared.REVERT_TRANSLATION_META and shared.REVERT_TRANSLATION_META[title] or title
	local section = RuntimeLib:GetSection(title) or self._win
	if shared.VoidwareCustom then
		if string.find(string.lower(searchIndex), "bring") then
			WindUIAdapter._bringitemstab = WindUIAdapter._bringitemstab
				or section:Tab({ Title = "Bring Stuff", Icon = "bring-to-front" })
			local sec = WindUIAdapter._bringitemstab:Section({
				Title = title,
				TextXAlignment = "Left",
				Icon = icon,
				TextSize = 17,
			})
			local result = setmetatable({ _tab = sec }, {
				__index = function(self, key)
					return WindUIAdapter.Tab[key] or sec[key]
				end,
			})
			return result
		elseif table.find(Tabs_Meta.maintab, string.lower(searchIndex)) then
			WindUIAdapter._maintab = WindUIAdapter._maintab or section:Tab({ Title = "Main", Icon = "superscript" })
			local sec = WindUIAdapter._maintab:Section({
				Title = title,
				TextXAlignment = "Left",
				Icon = icon,
				TextSize = 17,
			})
			local result = setmetatable({ _tab = sec }, {
				__index = function(self, key)
					return WindUIAdapter.Tab[key] or sec[key]
				end,
			})
			return result
		elseif Tabs_Meta.updatefocused ~= nil and table.find(Tabs_Meta.updatefocused, string.lower(searchIndex)) then
			WindUIAdapter._updatefocusedtab = WindUIAdapter._updatefocusedtab
				or GetTab("Update Focused")
				or section:Tab({ Title = "Update Focused", Icon = "egg" })

			if shared.VoidwareCSInit then
				pcall(function()
					WindUIAdapter._updatefocusedtab:SetTabTitle("Game Updates")
				end)
			end
			local sec = WindUIAdapter._updatefocusedtab:Section({
				Title = title,
				TextXAlignment = "Left",
				Icon = icon,
				TextSize = 17,
			})
			local result = setmetatable({ _tab = sec }, {
				__index = function(self, key)
					return WindUIAdapter.Tab[key] or sec[key]
				end,
			})
			return result
		elseif Tabs_Meta.vip ~= nil and table.find(Tabs_Meta.vip, string.lower(searchIndex)) then
			WindUIAdapter._viptab = WindUIAdapter._viptab or section:Tab({ Title = "VIP", Icon = "star" })
			WindUIAdapter._viptab:Section({
				Title = title,
				TextXAlignment = "Left",
				Icon = icon,
				TextSize = 17,
			})
			local result = setmetatable({ _tab = WindUIAdapter._viptab }, {
				__index = function(self, key)
					return WindUIAdapter.Tab[key] or WindUIAdapter._viptab[key]
				end,
			})
			return result
		elseif Tabs_Meta.rebel ~= nil and table.find(Tabs_Meta.rebel, string.lower(searchIndex)) then
			WindUIAdapter._rebeltab = WindUIAdapter._rebeltab or section:Tab({ Title = "Rebel", Icon = "sword" })
			WindUIAdapter._rebeltab:Section({
				Title = title,
				TextXAlignment = "Left",
				Icon = icon,
				TextSize = 17,
			})
			local result = setmetatable({ _tab = WindUIAdapter._rebeltab }, {
				__index = function(self, key)
					return WindUIAdapter.Tab[key] or WindUIAdapter._rebeltab[key]
				end,
			})
			return result
		elseif table.find(Tabs_Meta.automation, string.lower(searchIndex)) then
			local tab = GetAutomationTab()
			if string.lower(title) == "auto chest" then
				title = "Auto Chest [BETA]"
			end
			if shared.TRANSLATION_FUNCTION then
				title = shared.TRANSLATION_FUNCTION(title)
			end
			local sec = tab:Section({
				Title = title,
				TextXAlignment = "Left",
				Icon = icon,
				TextSize = 17,
			})
			local result = setmetatable({ _tab = sec }, {
				__index = function(self, key)
					return WindUIAdapter.Tab[key] or sec[key]
				end,
			})
			return result
		elseif table.find(Tabs_Meta.playertab, string.lower(searchIndex)) then
			WindUIAdapter._playertab = WindUIAdapter._playertab
				or section:Tab({
					Title = shared.TRANSLATION_FUNCTION and shared.TRANSLATION_FUNCTION("Local Player")
						or "Local Player",
					Icon = "circle-user",
				})
			if title == "Player" then
				title = "Movement"
			end
			WindUIAdapter._playertab:Section({
				Title = title,
				TextXAlignment = "Left",
				Icon = icon,
				TextSize = 17,
			})
			local result = setmetatable({ _tab = WindUIAdapter._playertab }, {
				__index = function(self, key)
					return WindUIAdapter.Tab[key] or WindUIAdapter._playertab[key]
				end,
			})
			return result
		elseif table.find(Tabs_Meta.misc, string.lower(searchIndex)) then
			local tab = GetMiscTab() or section:Tab({ Title = "Misc", Icon = "wrench" })
			tab:Section({
				Title = title,
				TextXAlignment = "Left",
				Icon = icon,
				TextSize = 17,
			})
			local result = setmetatable({ _tab = tab }, {
				__index = function(self, key)
					return WindUIAdapter.Tab[key] or tab[key]
				end,
			})
			return result
		elseif table.find(Tabs_Meta.visuals, string.lower(searchIndex)) then
			WindUIAdapter._visualstab = WindUIAdapter._visualstab
				or section:Tab({
					Title = shared.TRANSLATION_FUNCTION and shared.TRANSLATION_FUNCTION("Visuals") or "Visuals",
					Icon = "eye",
				})
			if
				title ~= "ESP" and ((not shared.VoidwareForsaken) or (shared.VoidwareForsaken and title ~= "Main ESP"))
			then
				WindUIAdapter._visualstab:Section({
					Title = title,
					TextXAlignment = "Left",
					Icon = icon,
					TextSize = 17,
				})
			end
			local result = setmetatable({ _tab = WindUIAdapter._visualstab }, {
				__index = function(self, key)
					return WindUIAdapter.Tab[key] or WindUIAdapter._visualstab[key]
				end,
			})
			return result
		end
	end
	local tab = section:Tab({ Title = title, Icon = icon })
	local result = setmetatable({ _tab = tab }, {
		__index = function(self, key)
			return WindUIAdapter.Tab[key] or tab[key]
		end,
	})
	RuntimeLib:HandleSection(title, tab)
	return result
end

function WindUIAdapter.TempTab:AddLeftGroupbox(...)
	return self:handleGroupBox(...)
end

function WindUIAdapter.TempTab:AddRightGroupbox(...)
	return self:handleGroupBox(...)
end

WindUIAdapter.Tab = {}

function WindUIAdapter.Tab:AddLeftGroupbox()
	return self
end

function WindUIAdapter.Tab:AddRightGroupbox()
	return self
end

--[[function WindUIAdapter.Tab:Section(opts)
    return self._tab:Section(opts)
end--]]

function WindUIAdapter.Tab:AddToggle(name, opts)
	local changedListeners = {}
	local toggle = self._tab:Toggle({
		Title = opts.Name or opts.Text or opts.Title or name,
		Value = opts.Default,
		Callback = function(v)
			if opts.Callback then
				pcall(opts.Callback, v)
			end
			for i, func in pairs(changedListeners) do
				if type(func) ~= "function" then
					table.remove(changedListeners, i)
					continue
				end
				pcall(func, v)
			end
		end,
		Desc = opts.Desc,
		Icon = opts.Icon or "check",
		Type = opts.Type,
	})
	RuntimeLib:RegisterSavingObject(name, toggle)
	local real_tab = self._tab
	local runtime_self = self
	local wrapper = wrapElement(name, toggle, true)
	local result = setmetatable({ _toggle = toggle, _wrapper = wrapper }, {
		__index = function(self, k)
			if k == "AddColorPicker" then
				return function(_, cname, copts)
					runtime_self:AddColorPicker(cname, copts)
				end
			elseif k == "AddKeyPicker" then
				return function(_, kname, kopts)
					if shared.VoidwareInkGame then
						if not kopts.Callback then
							kopts.Callback = function()
								self._wrapper:SetValue(not self._wrapper.Value)
							end
						end
						runtime_self:AddKeyPicker(kname, kopts)
					end
				end
			elseif k == "SetVisible" then
				return function(_, vis)
					if vis == nil then
						vis = not toggle.Visible
					end
					toggle.Visible = vis
				end
			elseif k == "OnChanged" then
				return function(_, func)
					table.insert(changedListeners, func)
				end
			else
				return wrapper[k]
			end
		end,
	})
	getgenv().Toggles[name] = result
	return result
end

function WindUIAdapter.Tab:AddButton(name, callback, desc, locked, patched)
	if type(name) == "table" then
		return self._tab:Button({
			Title = name.Text or name.Title or "Button",
			Callback = name.Callback,
			Desc = name.Desc,
			Icon = name.Icon,
			Locked = name.Patched or name.Locked,
			LockText = name.Patched and "Patched",
		})
	else
		return self._tab:Button({
			Title = name,
			Callback = callback,
			Desc = desc,
			Locked = patched or locked,
			LockText = patched and "Patched",
		})
	end
end

function WindUIAdapter.Tab:AddSlider(name, opts)
	local changedListeners = {}
	local slider = self._tab:Slider({
		Title = opts.Text or opts.Title or name,
		Value = {
			Min = opts.Min or 0,
			Max = opts.Max or 100,
			Default = opts.Default or 0,
		},
		Step = opts.Rounding or opts.Step or 1,
		Callback = function(v)
			if opts.Callback then
				pcall(opts.Callback, v)
			end
			for i, func in pairs(changedListeners) do
				if type(func) ~= "function" then
					table.remove(changedListeners, i)
					continue
				end
				pcall(func, v)
			end
		end,
		Desc = opts.Desc,
	})
	RuntimeLib:RegisterSavingObject(name, slider)
	local wrapper = wrapElement(name, slider)
	function wrapper:OnChanged(func)
		table.insert(changedListeners, func)
	end
	getgenv().Options[name] = wrapper
	return wrapper
end

function WindUIAdapter.Tab:AddDropdown(name, opts)
	local changedListeners = {}
	opts.AllowNone = opts.AllowNull
	opts.Values = opts.Values or {}
	if opts.SearchBarEnabled == nil then
		opts.SearchBarEnabled = #opts.Values > 5
	end
	local dropdown = self._tab:Dropdown({
		Title = opts.Text or opts.Title or name,
		Values = opts.Values,
		Value = opts.Default,
		SearchBarEnabled = opts.SearchBarEnabled,
		Multi = opts.Multi,
		AllowNone = opts.AllowNone,
		HideSearchBar = false,
		Callback = function(v)
			if opts.Callback then
				pcall(opts.Callback, v)
			end
			for i, func in pairs(changedListeners) do
				if type(func) ~= "function" then
					table.remove(changedListeners, i)
					continue
				end
				pcall(func, v)
			end
		end,
		Desc = opts.Desc,
	})
	RuntimeLib:RegisterSavingObject(name, dropdown)
	local wrapper = wrapElement(name, dropdown)
	function wrapper:SetValues(newValues)
		if dropdown.Refresh then
			dropdown:Refresh(newValues)
		end
	end
	function wrapper:OnChanged(func)
		table.insert(changedListeners, func)
	end
	getgenv().Options[name] = wrapper
	return wrapper
end

function WindUIAdapter.Tab:AddColorPicker(name, opts)
	local changedListeners = {}
	local cp = self._tab:Colorpicker({
		Title = opts.Text or opts.Title or name,
		Default = opts.Default or Color3.new(1, 1, 1),
		Callback = function(v)
			if opts.Callback then
				pcall(opts.Callback, v)
			end
			for i, func in pairs(changedListeners) do
				if type(func) ~= "function" then
					table.remove(changedListeners, i)
					continue
				end
				pcall(func, v)
			end
		end,
		Desc = opts.Desc,
		Transparency = opts.Transparency,
	})
	RuntimeLib:RegisterSavingObject(name, cp)
	local wrapper = wrapElement(name, cp)
	function wrapper:OnChanged(func)
		table.insert(changedListeners, func)
	end
	getgenv().Options[name] = wrapper
	return wrapper
end

function WindUIAdapter.Tab:AddKeyPicker(name, opts)
	local changedListeners = {}
	local kp = self._tab:Keybind({
		Title = opts.Text or opts.Title or name,
		Value = opts.Default,
		Callback = function(v)
			if opts.Callback then
				pcall(opts.Callback, v)
			end
			for i, func in pairs(changedListeners) do
				if type(func) ~= "function" then
					table.remove(changedListeners, i)
					continue
				end
				pcall(func, v)
			end
		end,
		Desc = opts.Desc,
		CanChange = opts.CanChange,
	})
	RuntimeLib:RegisterSavingObject(name, kp)
	local wrapper = wrapElement(name, kp)
	function wrapper:OnChanged(func)
		table.insert(changedListeners, func)
	end
	getgenv().Options[name] = wrapper
	return wrapper
end

function WindUIAdapter.Tab:AddLabel(text)
	return setmetatable({ AddKeyPicker = function() end }, { __index = self._tab:Paragraph({ Title = text }) })
end

function WindUIAdapter.Tab:AddDivider()
	return self._tab:Divider()
end

function WindUIAdapter.Tab:AddInput(name, opts)
	local changedListeners = {}
	local inp = self._tab:Input({
		Title = opts.Text or opts.Title or name,
		Value = opts.Default or opts.Value,
		Placeholder = opts.Placeholder,
		Callback = function(v)
			if opts.Callback then
				pcall(opts.Callback, v)
			end
			for i, func in pairs(changedListeners) do
				if type(func) ~= "function" then
					table.remove(changedListeners, i)
					continue
				end
				pcall(func, v)
			end
		end,
		Desc = opts.Desc,
		Type = opts.Type,
		InputIcon = opts.InputIcon,
		ClearTextOnFocus = opts.ClearTextOnFocus,
	})
	local wrapper = wrapElement(name, inp)
	function wrapper:OnChanged(func)
		table.insert(changedListeners, func)
	end
	getgenv().Options[name] = wrapper
	return wrapper
end

function WindUIAdapter:GiveSignal(signal)
	self._signals = self._signals or {}
	table.insert(self._signals, signal)
end

function WindUIAdapter:Unload()
	pcall(function()
		shared.CREATE_TAG_FUNCTION_WIND_UI = nil
	end)
	if self._win then
		pcall(function()
			self._win:Close():Destroy()
		end)
		task.spawn(function()
			task.wait(0.5)
			pcall(function()
				local a = game.CoreGui
				--a["WindUI"]:Destroy()
				a["WindUI/Dropdowns"]:Destroy()
				a["WindUI/Notifications"]:Destroy()
			end)
		end)
	end
	self.Unloaded = true
	getgenv().voidware_loaded = false
	shared.Voidware_LavaBrainrots_Library = nil
	shared.Voidware_InkGame_Library = nil
	shared.Voidware_Forsaken_Library = nil
	shared.Voidware_Hypershot_Library = nil
	shared.Voidware_GardenHorizons_Library = nil
	shared.Voidware_NightsInTheForest_Library = nil
end

function WindUIAdapter:Notify(title, msg, dur, check)
	if setthreadidentity and type(setthreadidentity) == "function" then
		pcall(setthreadidentity, 8)
	end
	local stitle = shared.VoidwareCSInit and "Pedrin Hub" or "Voidware"
	if not check then
		dur = msg
		msg = title
		title = stitle
	else
		title = stitle .. " | " .. tostring(title)
	end
	return WindUI:Notify({
		Title = title,
		Content = msg,
		Icon = "bell",
		Duration = dur or 5,
	})
end

return setmetatable(WindUIAdapter, { __index = WindUI })

end)()

-- White theme. Falls back to WindUI's Dark theme if AddTheme is unavailable.
local VyreBloxTheme = "Dark"
pcall(function()
    local theme = {}
    for k, v in pairs(VyreBloxHelper.Themes.Dark) do theme[k] = v end
    local overrides = {
        Accent = "#FFFFFF", Background = "#0A0A0A", Outline = "#FFFFFF", Text = "#FFFFFF",
        Placeholder = "#9A9A9A", Button = "#161616", Icon = "#FFFFFF", Dialog = "#0D0D0D",
        Toggle = "#FFFFFF", Slider = "#FFFFFF", Checkbox = "#FFFFFF",
    }
    for k, hex in pairs(overrides) do
        if theme[k] ~= nil or k == "Accent" or k == "Background" or k == "Outline" then
            theme[k] = Color3.fromHex(hex)
        end
    end
    theme.Name = "VyreBlox"
    VyreBloxHelper:AddTheme(theme)
    VyreBloxTheme = "VyreBlox"
end)

-- White 2 px outline around the window. Finds WindUI's ScreenGui, then the largest window-sized Frame.
function addVyreBloxOutline()
    local gui = VyreBloxHelper.ScreenGui
    if typeof(gui) ~= "Instance" then
        for _, root in ipairs({ game:GetService("CoreGui"), game:GetService("Players").LocalPlayer:FindFirstChild("PlayerGui") }) do
            if root then
                for _, c in ipairs(root:GetChildren()) do
                    if c:IsA("ScreenGui") and string.find(c.Name, "WindUI") then gui = c; break end
                end
            end
            if typeof(gui) == "Instance" then break end
        end
    end
    if typeof(gui) ~= "Instance" then return false end
    local best, bestArea = nil, 0
    for _, d in ipairs(gui:GetDescendants()) do
        if d:IsA("Frame") and d.Visible and d:GetAttribute("VyreBloxOutlined") == nil then
            local s = d.AbsoluteSize
            if s.X >= 300 and s.Y >= 200 and s.X <= 1000 and s.Y <= 700 and s.X * s.Y > bestArea then
                best, bestArea = d, s.X * s.Y
            end
        end
    end
    if not best then return false end
    local stroke = Instance.new("UIStroke")
    stroke.Name = "VyreBloxOutline"
    stroke.Color = Color3.fromRGB(255, 255, 255)
    stroke.Thickness = 2
    stroke.Transparency = 0
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.Parent = best
    best:SetAttribute("VyreBloxOutlined", true)
    return true
end
-- ===== end bootstrap =====

-- discord.gg/syncrypt

loadstring("    function LPH_NO_VIRTUALIZE(f) return f end;\n")()
shared.NightsInTheForest = true

if not getgenv().shared then
	getgenv().shared = {}
end

if getgenv().voidware_loaded then
	shared.LoadTries = shared.LoadTries or 0
	shared.LoadTries += 1
	task.spawn(function()
		shared.Voidware_NightsInTheForest_Library:Unload()
	end)
else
	getgenv().voidware_loaded = true
end

shared.LoadTries = 0
pcall(function()
	if shared.ACTIVE_LOADER then
		return
	end

	local TweenService = game:GetService("TweenService")
	local PlayerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
	local t1

	t1 = {
		Colors = {
			Highlight = Color3.fromRGB(255, 149, 0)
		},
		Theme = {
			Gradient = nil,
			SolidColor = nil
		},
		SetTheme = function(p1, p2)
			p1.Theme.Gradient = p2.Gradient
			p1.Theme.SolidColor = p2.SolidColor
		end,
		SetGradient = function(p3, p4, p5)
			local UIGradient = Instance.new("UIGradient")

			UIGradient.Color = ColorSequence.new(p5)
			UIGradient.Rotation = 0
			UIGradient.Parent = p4

			return UIGradient
		end,
		_Animation = function(p6, p7, p8, p9)
			local tween = TweenService:Create(p7, p8 or TweenInfo.new(0.25), p9)

			tween:Play()

			return tween
		end,
		_RandomString = function()
			return "CK=" .. string.char(math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102), math.random(64, 102))
		end,
		Loader = function(p10, p11, p12)
			local ScreenGui = Instance.new("ScreenGui")

			ScreenGui.Name = t1:_RandomString()
			ScreenGui.Parent = PlayerGui
			ScreenGui.Enabled = true
			ScreenGui.ResetOnSpawn = false
			ScreenGui.IgnoreGuiInset = true
			ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global

			local Frame = Instance.new("Frame")
			local ImageLabel = Instance.new("ImageLabel")
			local ImageLabel2 = Instance.new("ImageLabel")
			local TextLabel = Instance.new("TextLabel")

			Frame.Name = t1:_RandomString()
			Frame.Parent = ScreenGui
			Frame.AnchorPoint = Vector2.new(0.5, 0.5)
			Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
			Frame.BackgroundTransparency = 1
			Frame.BorderSizePixel = 0
			Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
			Frame.Size = UDim2.new(1, 0, 1, 0)
			ImageLabel.Name = t1:_RandomString()
			ImageLabel.Parent = Frame
			ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
			ImageLabel.BackgroundTransparency = 1
			ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
			ImageLabel.Size = UDim2.new(0, 750, 0, 750)
			ImageLabel.ZIndex = 100
			ImageLabel.Image = p11 or "rbxassetid://109622127856677"
			ImageLabel.ImageTransparency = 1
			ImageLabel2.Name = t1:_RandomString()
			ImageLabel2.Parent = Frame
			ImageLabel2.BackgroundTransparency = 1
			ImageLabel2.Size = UDim2.new(1, 0, 1, 0)
			ImageLabel2.Image = "rbxassetid://18720640102"
			ImageLabel2.ImageColor3 = t1.Colors.Highlight
			ImageLabel2.ImageTransparency = 1
			ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5)
			ImageLabel2.Position = UDim2.fromScale(0.5, 0.5)

			if t1.Theme.Gradient then
				t1:SetGradient(ImageLabel2, t1.Theme.Gradient)
			elseif t1.Theme.SolidColor then
				Frame.BackgroundColor3 = t1.Theme.SolidColor
			else
				Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
			end

			TextLabel.Name = t1:_RandomString()
			TextLabel.Parent = Frame
			TextLabel.AnchorPoint = Vector2.new(0.5, 0)
			TextLabel.Position = UDim2.new(0.5, 0, 0.7, 0)
			TextLabel.BackgroundTransparency = 1
			TextLabel.Text = "💬 discord.gg/voidware\n🌐 vapevoidware.xyz"
			TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
			TextLabel.TextTransparency = 1
			TextLabel.TextSize = 26
			TextLabel.ZIndex = 101
			TextLabel.Font = Enum.Font.GothamMedium
			TextLabel.Visible = false
			TextLabel.TextYAlignment = Enum.TextYAlignment.Top
			t1:_Animation(Frame, TweenInfo.new(0.55, Enum.EasingStyle.Quint), {
				BackgroundTransparency = 0.5
			})

			local BindableEvent = Instance.new("BindableEvent")

			task.delay(0.5, function()
				t1:_Animation(ImageLabel, TweenInfo.new(0.75, Enum.EasingStyle.Quint), {
					ImageTransparency = 0.01,
					Size = UDim2.new(0, 200, 0, 200)
				})
				task.delay(0.25, function()
					t1:_Animation(ImageLabel2, TweenInfo.new(5), {
						ImageTransparency = 0.2
					})
					task.delay(1.5, function()
						t1:_Animation(TextLabel, TweenInfo.new(1.5, Enum.EasingStyle.Quint), {
							TextTransparency = 0
						})
					end)
					task.wait(p12 or 4.5)
					t1:_Animation(ImageLabel2, TweenInfo.new(3, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {
						Size = UDim2.new(2, 0, 2, 0)
					})
					t1:_Animation(ImageLabel, TweenInfo.new(0.75, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {
						ImageTransparency = 1
					})
					t1:_Animation(TextLabel, TweenInfo.new(0.75, Enum.EasingStyle.Quint), {
						TextTransparency = 1
					})
					t1:_Animation(Frame, TweenInfo.new(1.5, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {
						BackgroundTransparency = 1
					})
					task.delay(0.1, function()
						t1:_Animation(ImageLabel2, TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {
							ImageTransparency = 1
						})
						task.wait(0.2)
						task.delay(3, function()
							ScreenGui:Destroy()
						end)
					end)
					task.delay(0.6, function()
						BindableEvent:Fire()
					end)
				end)
			end)

			return {
				yield = function()
					return BindableEvent.Event:Wait()
				end
			}
		end,
		SetColor = function(p13, p14)
			p13.Colors.Highlight = p14
		end
	}
	Themes = {}
	Themes.Default = {
		SolidColor = Color3.fromRGB(0, 0, 0)
	}
	Themes.Christmas = {
		Gradient = {
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 255, 0)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0))
		}
	}
	Themes.Halloween = {
		Gradient = {
			ColorSequenceKeypoint.new(0, Color3.fromHex("#2e1408")),
			ColorSequenceKeypoint.new(0.5, Color3.fromHex("#ff7518")),
			ColorSequenceKeypoint.new(1, Color3.fromHex("#ffb66a"))
		}
	}
	t1.Colors.Gradient = {
		ColorSequenceKeypoint.new(0, Color3.fromHex("#ffd6e8")),
		ColorSequenceKeypoint.new(0.5, Color3.fromHex("#ff8fab")),
		ColorSequenceKeypoint.new(1, Color3.fromHex("#ff477e"))
	}
	t1:Loader(nil, 1).yield()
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

local u12 = false
local t2 = {
	"Obsidian",
	"LinoriaLib",
	"Wind"
}

pcall(function()
	u12 = tostring(shared.VOIDWARE_SCRIPT_TYPE):lower():find("7z")
end)

local s1 = "This function requires VW Private - to buy go to store.vapevoidware.xyz"

if u12 then
	t2 = { "Wind" }
	shared.VoidwareCSInit = true
	s1 = "This function requires Pedrin Hub Premium - to buy go the discord server"
end

getLibrary = function()
	local s2 = "Wind"

	if isfile("Voidware_NightsInTheForest_Library_Choice.txt") then
		local ok, result = pcall(function()
			return readfile("Voidware_NightsInTheForest_Library_Choice.txt")
		end)

		if ok then
			s2 = tostring(result)
		end
	else
		writefile("Voidware_NightsInTheForest_Library_Choice.txt", s2)
	end

	if not table.find(t2, s2) then
		s2 = defaut
	end

	writefile("Voidware_NightsInTheForest_Library_Choice.txt", s2)

	return s2
end

local ok, changedFrom = true, "Wind"

if not ok then
	changedFrom = "Wind"
end

local lib
local t3 = {
	LinoriaLib = shared.CustomLinoriaLibCommit or "main",
	Obsidian = shared.CustomObsidianCommit or "main"
}

local function v22(p15, p16, p17)
	local u23
	local u24

	task.spawn(function()
		local ok2, result = pcall(function()
			return p15()
		end)

		u23 = ok2
		u24 = result
	end)

	local v27 = p16 or 5
	local now = tick()

	while true do
		task.wait()

		if u23 ~= nil then
			break
		elseif v27 <= tick() - now then
			break
		end
	end

	if u23 == nil then
		u23 = false
		u24 = "TIMEOUT_EXCEEDED"
	end

	if not u23 then
		warn(debug.traceback(u24))
	end

	if p17 ~= nil then
		return p17(u23, u24)
	end

	return u23, u24
end

vwdebug = function(p18)
	if shared.VOIDWARE_LOADING_DEBUG then
		warn("[VOIDWARE DEBUG]: " .. tostring(p18))

		return
	end
end
vwdebug("Library: " .. tostring(changedFrom))

local t4, t5, Options, Toggles

if changedFrom == "Wind" or changedFrom == "WindUI" or changedFrom == "Compkiller" then
	if changedFrom == "Wind" or changedFrom == "WindUI" then
		vwdebug("Check 1")

		lib = VyreBloxHelper
	end

	t4 = {
		SetLibrary = function()
		end,
		SetFolder = function()
		end,
		ApplyToTab = function()
		end,
		IgnoreThemeSettings = function()
		end,
		SetIgnoreIndexes = function()
		end
	}
	t5 = {
		SetLibrary = function()
		end,
		SetFolder = function()
		end,
		BuildConfigSection = function()
		end,
		IgnoreThemeSettings = function()
		end,
		SetIgnoreIndexes = function()
		end,
		Save = function()
		end,
		LoadAutoloadConfig = function()
		end
	}
	Options = getgenv().Options
	Toggles = getgenv().Toggles
else
	local v36 = "https://raw.githubusercontent.com/VapeVoidware/" .. tostring(changedFrom) .. "/" .. tostring(t3[changedFrom] or "main") .. "/"
	local vwdev = changedFrom == "LinoriaLib" and shared.VoidDev and shared.LinoriaDevMode and isfolder("vwdev")

	lib = vwdev and isfile("vwdev/linoriadev.lua") and loadstring(readfile("vwdev/linoriadev.lua"))() or loadstring(game:HttpGet(v36 .. "Library.lua"))()
	t4 = loadstring(game:HttpGet(v36 .. "addons/ThemeManager.lua"))()
	t5 = loadstring(game:HttpGet(v36 .. "addons/SaveManager.lua"))()

	if changedFrom == "Obsidian" then
		Options = getgenv().Library.Options
		Toggles = getgenv().Library.Toggles
	else
		Options = getgenv().Linoria.Options
		Toggles = getgenv().Linoria.Toggles
	end
end

shared.Voidware_NightsInTheForest_Library = lib
assert(lib ~= nil and type(lib) == "table" and lib.CreateWindow ~= nil and type(lib.CreateWindow) == "function", "Main Failure with loading Library!")

local targetLanguage = shared.TargetLanguage and tostring(shared.TargetLanguage)

targetLanguage = targetLanguage or v22(function()
	return readfile("voidware_translations/lang.txt")
end, 10, function(p21, p22)
	if p21 then
		return p22
	end

	pcall(function()
		if not isfolder("voidware_translations") then
			makefolder("voidware_translations")
		end

		writefile("voidware_translations/lang.txt", "en")
	end)

	return "en"
end)
populateLanguages = function(p23)
	if tostring(shared.environment) == "translator_env" and shared.language ~= nil and type(shared.language) == "table" then
		for k, v in shared.language, nil, nil do
			p23[k] = v
		end
	end

	return p23
end
shared.TargetLanguage = targetLanguage

local t6 = {
	lang = targetLanguage,
	languages = v22(function()
		return game:GetService("HttpService"):JSONDecode(game:HttpGet("https://raw.githubusercontent.com/VapeVoidware/translations/main/Languages.json", true))
	end, 10, function(p24, p25)
		if p24 and p25 ~= nil then
			if type(p25) == "table" then
				v22(function()
					if not isfolder("voidware_translations") then
						makefolder("voidware_translations")
					end

					writefile("voidware_translations/Languages.json", game:GetService("HttpService"):JSONEncode(p25))
				end, 5)

				return populateLanguages(p25)
			end
		end

		return v22(function()
			return game:GetService("HttpService"):JSONDecode(readfile("voidware_translations/Languages.json"))
		end, 10, function(p26, p27)
			if p26 and p27 ~= nil then
				if type(p27) == "table" then
					return populateLanguages(p27)
				end
			end

			return populateLanguages({ "en" })
		end)
	end),
	data = v22(function()
		if targetLanguage == "en" then
			return {}
		end

		local HttpService = game:GetService("HttpService")

		return HttpService:JSONDecode(game:HttpGet(("https://raw.githubusercontent.com/VapeVoidware/translations/main/locales/%*.json"):format(targetLanguage), true))
	end, 10, function(p28, p29)
		if p28 and p29 ~= nil then
			if type(p29) == "table" then
				v22(function()
					if not isfolder("voidware_translations") then
						makefolder("voidware_translations")
					end

					writefile(("voidware_translations/%*.json"):format(targetLanguage), game:GetService("HttpService"):JSONEncode(p29))
				end, 5)

				return p29
			end
		end

		return v22(function()
			local HttpService = game:GetService("HttpService")
			local v44 = HttpService
			local JSONDecode = HttpService.JSONDecode
			local v46 = ("voidware_translations/%*.json"):format(targetLanguage)

			return JSONDecode(v44, readfile(v46))
		end, 10, function(p30, p31)
			if p30 and p31 ~= nil and type(p31) == "table" then
				return p31
			end

			return {}
		end)
	end)
}

shared.REVERT_TRANSLATION_META = {}

local function getTranslation(p32, p33)
	if p33 == "Information" then
		return "Information"
	end

	if t6.lang == "en" then
		return p33
	end

	local data = t6.data or {}
	local v49 = data[p33]

	if not v49 then
		local t7 = {}

		for match in string.gmatch(p33, "%S+") do
			table.insert(t7, data[match] or match)
		end

		v49 = table.concat(t7, " ")
	end

	shared.REVERT_TRANSLATION_META[v49] = p33

	return v49
end

lib.GetTranslation = getTranslation
shared.TRANSLATION_FUNCTION = function(p34)
	return lib:GetTranslation(p34)
end
customHook = function(p35, p36, p37)
	return function(...)
		local v52 = p36(unpack({ ... }))
		local v53 = p35(unpack(v52))

		if p37 then
			pcall(p37, v53)
		end

		return v53
	end
end
lib.CreateWindow = customHook(lib.CreateWindow, function(p38, p39)
	p39.Title = p38:GetTranslation(p39.Title)
	p39.Footer = p38:GetTranslation(p39.Footer)

	return {
		p38,
		p39
	}
end)

local t8 = {
	Title = "VyreBlox",
	Footer = "",
	Center = true,
	AutoShow = true,
	Resizable = true,
	ShowCustomCursor = true,
	HideSearchBar = false,
	TabPadding = 2,
	MenuFadeTime = 0,
	UserEnabled = true,
	Theme = VyreBloxTheme,
}

if u12 then
	for k, v in {
		Title = "Pedrin Hub",
		Footer = "youtube.com/@PedrinTravasOFC",
		Icon = "rbxassetid://112092059649589"
	}, nil, nil do
		t8[k] = v
	end
end

local v57 = lib:CreateWindow(t8)
addVyreBloxOutline()

v57.AddTab = customHook(v57.AddTab, function(p40, p41, p42)
	return {
		p40,
		lib:GetTranslation(p41),
		p42
	}
end)

local t9 = {
	Main = v57:AddTab("Main", "gamepad-2"),
	Other = v57:AddTab("Other", "settings"),
	Misc = v57:AddTab("Misc", "wrench"),
	Visuals = v57:AddTab("Visuals", "eye"),
	["UI Settings"] = v57:AddTab("UI Settings", "sliders-horizontal")
}

for _, v in t9, nil, nil do
	for _, v3 in {
		"AddLeftGroupbox",
		"AddRightGroupbox"
	}, nil, nil do
		v[v3] = customHook(v[v3], function(p43, p44, p45)
			return {
				p43,
				lib:GetTranslation(p44),
				p45
			}
		end, function(p46)
			p46.AddToggle = customHook(p46.AddToggle, function(p47, p48, p49)
				if p49.Name then
					p49.Name = lib:GetTranslation(p49.Name)
				elseif p49.Text then
					p49.Text = lib:GetTranslation(p49.Text)
				end

				return {
					p47,
					p48,
					p49
				}
			end)
			p46.AddButton = customHook(p46.AddButton, function(p50, p51, p52, p53, p54, p55)
				local translation = lib:GetTranslation(p51)

				if p53 then
					local v64 = tostring(p53)

					p53 = lib:GetTranslation(v64)
				end

				return {
					p50,
					translation,
					p52,
					p53,
					p54,
					p55
				}
			end)
			p46.AddLabel = customHook(p46.AddLabel, function(p56, p57)
				local translation = lib:GetTranslation(p57)

				return {
					p56,
					translation
				}
			end)
			p46.AddDropdown = customHook(p46.AddDropdown, function(p58, p59, p60)
				if p60.Text then
					p60.Text = lib:GetTranslation(p60.Text)
				elseif p60.Name then
					p60.Name = lib:GetTranslation(p60.Name)
				end

				return {
					p58,
					p59,
					p60
				}
			end)
			p46.AddSlider = customHook(p46.AddSlider, function(p61, p62, p63)
				if p63.Text then
					p63.Text = lib:GetTranslation(p63.Text)
				elseif p63.Name then
					p63.Name = lib:GetTranslation(p63.Name)
				end

				return {
					p61,
					p62,
					p63
				}
			end)
		end)
	end
end

lib.Notify = customHook(lib.Notify, function(p64, p65, ...)
	return {
		p64,
		p65 and lib:GetTranslation(p65),
		...
	}
end)

local t10 = {}

t10.__index = t10
t10.new = function()
	return setmetatable({
		Tasks = {}
	}, t10)
end
t10.Add = function(p66, p67)
	if typeof(p67) == "RBXScriptConnection" then
		table.insert(p66.Tasks, p67)
	elseif typeof(p67) == "Instance" and p67.Destroy or typeof(p67) == "function" then
		table.insert(p66.Tasks, p67)

		return p67
	end

	return p67
end
t10.Clean = function(p68)
	for _, task_ in ipairs(p68.Tasks) do
		pcall(function()
			if typeof(task_) == "RBXScriptConnection" then
				task_:Disconnect()
			elseif typeof(task_) == "Instance" then
				task_:Destroy()
			elseif typeof(task_) == "function" then
				task_()
			end
		end)
	end

	table.clear(p68.Tasks)
	p68.Tasks = {}
end

local t11 = {
	GetBoosts = function(p69, p70)
		local Boosts = p69 and p69:FindFirstChild("Boosts")

		if Boosts then
			local v71 = Boosts:FindFirstChild(p70)

			if v71 then
				if p70 == "Faster Sprint" then
					return 1.5 * v71.Value
				end

				if p70 == "Damage Boost" then
					return 0.1 * v71.Value
				end

				return 0.1 * v71.Value
			end
		end

		return 0
	end,
	Invisible = function(p71, p72, p73)
		for _, descendant in ipairs(p71:GetDescendants()) do
			if descendant:IsA("BasePart") then
				if descendant.Name ~= "HumanoidRootPart" then
					if p72 == 1 then
						descendant.Transparency = 1
					else
						descendant.Transparency = 1
					end

					if p73 then
						descendant.CanCollide = false
					end
				end
			end
		end
	end,
	CreateFolder = function(p74, p75, p76, p77)
		local Folder = Instance.new("Folder")

		Folder.Name = p75

		if p77 then
			if p77.ObjectValue then
				Folder.Value = p77.ObjectValue
			end

			if p77.Attributes then
				for k, attribute in pairs(p77.Attributes) do
					Folder:SetAttribute(k, attribute)
				end
			end
		end

		Folder.Parent = p74

		if p76 then
			task.delay(p76, function()
				if Folder and Folder.Parent then
					Folder:Destroy()
				end
			end)
		end

		return Folder
	end
}
local obj = setmetatable({}, {
	__index = function(p78, p79)
		local ok2, result = pcall(game.GetService, game, p79)

		if ok2 and result then
			p78[p79] = result

			return result
		end

		local v80 = ("[Services] Warning: \"%*\" is not a valid Roblox service."):format(p79)

		warn(v80)

		return nil
	end
})
local Players = obj.Players
local Lighting = obj.Lighting
local RunService = obj.RunService
local HttpService = obj.HttpService
local TweenService = obj.TweenService
local TeleportService = obj.TeleportService
local UserInputService = obj.UserInputService
local ReplicatedStorage = obj.ReplicatedStorage
local CollectionService = obj.CollectionService
local ProximityPromptService = obj.ProximityPromptService
local LocalPlayer = Players.LocalPlayer
local v92 = LocalPlayer
local CurrentCamera = workspace.CurrentCamera
local BindableEvent = Instance.new("BindableEvent")

collection = function(p80, p81, p82)
	local v95 = typeof(p80) ~= "table" and { p80 } or p80
	local t12 = {}
	local t13 = {}

	for _, v in v95, nil, nil do
		table.insert(t13, CollectionService:GetInstanceAddedSignal(v):Connect(function(p83)
			if p81 then
				p81(t12, p83, v)
			end

			table.insert(t12, p83)
		end))
		table.insert(t13, CollectionService:GetInstanceRemovedSignal(v):Connect(function(p84)
			if p82 then
				p82(t12, p84, v)
			end

			local v100 = table.find(t12, p84)

			if v100 then
				table.remove(t12, v100)
			end
		end))

		for _, v3 in CollectionService:GetTagged(v) do
			if p81 then
				p81(t12, v3, v)
			end

			table.insert(t12, v3)
		end
	end

	local function v103()
		for _, v in t13, nil, nil do
			v:Disconnect()
		end

		table.clear(t13)
		table.clear(t12)
	end

	BindableEvent.Event:Connect(v103)

	return t12, v103
end

local voidwareInternal = {
	GameStateChanged = Instance.new("BindableEvent"),
	GameState = "unknown",
	Services = obj,
	Maid = t10.new(),
	Connections = {},
	Functions = {},
	ESPTable = {
		Player = {}
	},
	Temp = {}
}

if shared.VoidDev then
	shared.VOIDWARE_INTERNAL = voidwareInternal
end

local obj2 = setmetatable({
	__events = {}
}, {
	__call = function(p85, p86)
		if p85.__events[p86] then
			return p85.__events[p86]
		end

		local obj2 = setmetatable({
			__signals = {}
		}, {
			__index = function(p87, p88)
				if tostring(p88) == "Connect" then
					return function(p89, ...)
						return table.insert(p89.__signals, ...)
					end
				end

				if tostring(p88) == "Event" then
					return p87
				end

				if tostring(p88) == "Fire" then
					return function(p90, ...)
						for _, signal in pairs(p90.__signals) do
							pcall(signal, ...)
						end
					end
				end
			end
		})

		p85.__events[p86] = obj2

		return obj2
	end
})

local function v111()
end

v111 = setmetatable({
	__monitors = {}
}, {
	__call = function(p91, p92)
		if p91.__monitors[p92] then
			return p91.__monitors[p92]
		end

		p91.__monitors[p92] = setmetatable({}, {
			__index = function(p93, p94)
				if p94 == "Added" or p94 == "Removed" then
					return obj2(p94)
				end

				if p94 == "addMiddleware" then
					return function(p95, p96)
						local v112 = v111(p95)

						local function v113(p97)
							local ok2, result = pcall(p96, p97)

							if ok2 then
								if result then
									v112[#v112 + 1] = p97
								end
							else
								warn(tostring(p95) .. " __middleware ran into an err on checkFunc: " .. tostring(result))
							end
						end

						p93.Added:Connect(v113)
						p93.Removed:Connect(function(p98)
							local v116 = table.find(v112, p98)

							if v116 then
								table.remove(v112, v116)
							end
						end)

						return v112
					end
				end
			end,
			__newindex = function(p99, p100, p101)
				local value = rawget(p99, p100)

				rawset(p99, p100, p101)

				if p101 ~= nil then
					p99.Added:Fire(p101)
				elseif value ~= nil and p101 == nil then
					p99.Removed:Fire(value)
				end
			end
		})

		return p91.__monitors[p92]
	end
})
v22(function()
	lib:GiveSignal(workspace:WaitForChild("Items").ChildAdded:Connect(function(W)pcall(function()W.ModelStreamingMode=Enum.ModelStreamingMode.Persistent;end);end))
	lib:GiveSignal(workspace:WaitForChild("Map"):WaitForChild("Landmarks").ChildAdded:Connect(function(W)pcall(function()W.ModelStreamingMode=Enum.ModelStreamingMode.Persistent;end);end))
end, 10, function()
end)
v22(function()
	workspace:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("MainFire").ModelStreamingMode = Enum.ModelStreamingMode.Persistent
	;(function()for W,W in workspace:WaitForChild("It\101\m\x73"):GetChildren()do pcall(function()W.ModelStreamingMode=Enum.ModelStreamingMode.Persistent;end);end;end)()
	;(function()for W,W in workspace:WaitForChild("M\97\x70"):WaitForChild('\u{4C}an\100\109\x61rk\115'):GetChildren()do pcall(function()W.ModelStreamingMode=Enum.ModelStreamingMode.Persistent;end);end;end)()
end, 10, function()
end)

local t14 = {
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
	"Gem of the Forest"
}
local t15 = {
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
	"Biofuel"
}
local t16 = {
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
	"Cake"
}
local t17 = {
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
	"Riot Shield"
}
local t18 = {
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
	"Defense Blueprint"
}
local t19 = {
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
	"Alien Elite"
}
local t20 = {
	"White Lily",
	"Blue Orchid",
	"Purple Carnation",
	"Red Rose",
	"Yellow Peony",
	"Pink Tulip"
}
local t21 = { "Basic Egg" }
local t22 = {
	"Ram",
	"Deer",
	"Owl"
}
local t23 = {
	"Jungle Cultist",
	"Darkstring Cultist",
	"Shadow Cultist",
	"Brutal Cultist",
	"Crossbow Cultist",
	"Juggernaut Cultist"
}

Check_Meta_Table = function(p102)
	return p102 ~= nil and type(p102) == "table"
end
updateMeta = function(p103)
	if Check_Meta_Table(p103.Characters) then
		t19 = p103.Characters
	end

	if Check_Meta_Table(p103.Others) then
		t18 = p103.Others
	end

	if Check_Meta_Table(p103.Guns_Armor) then
		t17 = p103.Guns_Armor
	end

	if Check_Meta_Table(p103.Food_Healing) then
		t16 = p103.Food_Healing
	end

	if Check_Meta_Table(p103.Fuel) then
		t15 = p103.Fuel
	end

	if Check_Meta_Table(p103.Gears) then
		t14 = p103.Gears
	end

	if Check_Meta_Table(p103.Flowers) then
		t20 = p103.Flowers
	end

	if Check_Meta_Table(p103.MonstersMeta) then
		t22 = p103.MonstersMeta
	end

	if Check_Meta_Table(p103.CultistMeta) then
		t23 = p103.CultistMeta
	end

	if Check_Meta_Table(p103.Eggs) then
		t21 = p103.Eggs
	end
end
v22(function()
	return game:GetService("HttpService"):JSONDecode(game:HttpGet("https://raw.githubusercontent.com/VapeVoidware/VWMeta/main/NightsInTheForest.json", true))
end, 10, function(p104, p105)
	if not p104 or p105 == nil or type(p105) ~= "table" then
		return v22(function()
			return game:GetService("HttpService"):JSONDecode(readfile("voidware_meta/NightsInTheForest.json"))
		end, 10, function(p106, p107)
			if p106 and p107 ~= nil and type(p107) == "table" then
				updateMeta(p107)
			end
		end)
	end

	v22(function()
		if not isfolder("voidware_meta") then
			makefolder("voidware_meta")
		end

		writefile("voidware_meta/NightsInTheForest.json", game:GetService("HttpService"):JSONEncode(p105))
	end, 5)
	updateMeta(p105)
end)
voidwareInternal.Children = collection("ChildNPC")
voidwareInternal.CoinStacks = collection("Coins")
voidwareInternal.Flowers = collection("Flower")
voidwareInternal.Chests = collection("Chest")
voidwareInternal.Monsters = {}

for _, v in t22, nil, nil do
	voidwareInternal.Monsters[tostring(v)] = {}
	voidwareInternal[tostring(v) .. "_MonsterCollection"] = collection(v, function(p108, p109)
		if not table.find(voidwareInternal.Monsters[tostring(v)], p109) then
			table.insert(voidwareInternal.Monsters[tostring(v)], p109)
		end
	end, function(p110, p111)
		local v134 = table.find(voidwareInternal.Monsters[tostring(v)], p111)

		if v134 then
			table.remove(voidwareInternal.Monsters[tostring(v)], v134)
		end
	end)
end

voidwareInternal.Functions.FetchMonsterMetaObjects = function(p112)
	return voidwareInternal.Monsters[tostring(p112)]
end
voidwareInternal.Functions.FetchSearchedMonsters = function()
	return (function()
		local W = Options.AutoStunChoiceDropdown and Options.AutoStunChoiceDropdown.Value or {}
		local Z = {}
		local v = 0

		for M, M in W do
			local W = voidwareInternal.Monsters[M]

			if not W then
				continue
			end

			for l, l in W do
				v = v + 1
				Z[v] = l
			end
		end

		return Z
	end)()
end
voidwareInternal.Functions.StunEntity = function(p113)
	local MonsterHitByTorch = game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):FindFirstChild("MonsterHitByTorch")

	if not MonsterHitByTorch then
		return
	end

	local ok2 = pcall(function()
		MonsterHitByTorch:InvokeServer(p113)
	end)

	if ok2 then
		voidwareInternal.Functions.Alert2("Auto Stun", "Stunned " .. tostring(p113) .. "!")
	end
end
voidwareInternal.Functions.StunFunction = function()
	return (function()
		if not LocalPlayer.Character then
			return
		end

		local W = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

		if not W then
			return
		end

		local v = Options.AutoStunRange and Options.AutoStunRange.Value or 50

		v = tonumber(v)

		local l = voidwareInternal.Functions.FetchSearchedMonsters()

		for M, M in pairs(l) do
			if not M.PrimaryPart then
				continue
			end

			local l = M.PrimaryPart and M:GetPrimaryPartCFrame().p

			if l and (W.Position - l).Magnitude <= v then
				voidwareInternal.Functions.StunEntity(M)
			end
		end
	end)()
end
createChildrenMonitor = function(p114, p115, p116)
	game:GetService("RunService")
	;(function()
		local W = p114:GetChildren()

		for M, p in pairs(W) do
			game:GetService("RunService").Heartbeat:Wait()

			if shared.VoidwareLoadingDebug then
				print(tostring(M) .. "/" .. tostring(#W) .. " | " .. tostring(p))
			end

			if table.find(p115, p) then
				continue
			end

			if tostring(p) == "Snare Trap" then
				pcall(function()
				end)
			end

			if p116 then
				pcall(p116, p)
			end

			if voidwareInternal[tostring(p)] and not table.find(voidwareInternal[tostring(p)], p) and p.ClassName == "Model" then
				table.insert(voidwareInternal[tostring(p)], p)
			end

			p115[#p115 + 1] = p
		end
	end)()

	local connection = p114.ChildAdded:Connect(function(W)
		p115[#p115 + 1] = W

		if p116 then
			pcall(p116, W)
		end

		if tostring(W) == "Snare Trap" then
			pcall(function()
			end)
		end

		if voidwareInternal[tostring(W)] and not table.find(voidwareInternal[tostring(W)], W) and W.ClassName == "Model" then
			table.insert(voidwareInternal[tostring(W)], W)
		end
	end)

	table.insert(voidwareInternal.Connections, connection)

	local connection2 = p114.ChildRemoved:Connect(function(W)
		local v = table.find(p115, W)

		if v then
			table.remove(p115, v)
		end

		if p116 then
			pcall(p116, W)
		end
	end)

	table.insert(voidwareInternal.Connections, connection2)

	return {
		added = connection,
		removed = connection2
	}
end

local t24 = {
	AUTOMATICALLY_BRING_LOGS_TO_FIRE = false
}

voidwareInternal.Landmarks = v111("Landmarks")
voidwareInternal.Items = v111("Items")

for _, v in pairs({
	t14,
	t15,
	t16,
	t17,
	t18,
	t20,
	t21
}) do
	for _, v3 in pairs(v) do
		if not voidwareInternal[v3] then
			voidwareInternal[v3] = {}
		end
	end
end

voidwareInternal.Sapling = {}
voidwareInternal.Craters = {}
task.spawn(function()
	task.spawn(createChildrenMonitor, workspace:WaitForChild("Map"):WaitForChild("Landmarks"), voidwareInternal.Landmarks, function(W)
		if W.ClassName ~= "Model" then
			return
		end

		local v = voidwareInternal[tostring(W)]

		if v and not table.find(v, W) then
			table.insert(v, W)

			if tostring(W) == "Snare Trap" then
				pcall(function()
				end)
			end

			if tostring(W) == "Log" and t24.AUTOMATICALLY_BRING_LOGS_TO_FIRE then
				local Z = W

				if Z and Z.Parent and Z:IsDescendantOf(workspace) and Z.PrimaryPart then
					local v = voidwareInternal.Functions.RequestDrag(Z)

					if not v then
						return
					end

					Z:PivotTo(workspace:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("MainFire"):GetPrimaryPartCFrame())
					Z.PrimaryPart.Anchored = true
					task.delay(0.1, function()
						if Z and Z.Parent then
							Z.PrimaryPart.Anchored = false
						end
					end)
					voidwareInternal.Functions.StopDrag(Z)
				end
			end
		else
			if string.find(string.lower(tostring(W)), "crater") then
				if W.ClassName == "Model" and W.PrimaryPart ~= nil and W:FindFirstChild("OreNodes") and not table.find(voidwareInternal.Craters, W) then
					table.insert(voidwareInternal.Craters, W)
				end
			end
		end
	end)
	task.spawn(createChildrenMonitor, workspace:WaitForChild("Items"), voidwareInternal.Items, function(W)
		if W.ClassName ~= "Model" then
			return
		end

		local v = voidwareInternal[tostring(W)]

		if v and not table.find(v, W) then
			table.insert(v, W)

			if tostring(W) == "Snare Trap" then
				pcall(function()
				end)
			end

			if tostring(W) == "Log" and t24.AUTOMATICALLY_BRING_LOGS_TO_FIRE then
				local l = W

				if l and l.Parent and l:IsDescendantOf(workspace) and l.PrimaryPart then
					local W = voidwareInternal.Functions.RequestDrag(l)

					if not W then
						return
					end

					l:PivotTo(workspace:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("MainFire"):GetPrimaryPartCFrame())
					l.PrimaryPart.Anchored = true
					task.delay(0.1, function()
						if l and l.Parent then
							l.PrimaryPart.Anchored = false
						end
					end)
					voidwareInternal.Functions.StopDrag(l)
				end
			end
		end
	end)
	voidwareInternal.SmallTrees = {}
	voidwareInternal.SnowyTrees = {}
	voidwareInternal.LightTrees = {}
	voidwareInternal.BigTrees = {}
	handleTree = function(p117)
		if p117.ClassName == "Model" then
			if p117.PrimaryPart ~= nil then
				if string.find(string.lower(tostring(p117)), "treebig") and not table.find(voidwareInternal.BigTrees, p117) then
					table.insert(voidwareInternal.BigTrees, p117)
				elseif p117.Name == "Small Tree" and not table.find(voidwareInternal.SmallTrees, p117) then
					table.insert(voidwareInternal.SmallTrees, p117)
				elseif (p117.Name == "Snowy Small Tree" or p117.Name == "Northern Pine") and not table.find(voidwareInternal.SnowyTrees, p117) then
					table.insert(voidwareInternal.SnowyTrees, p117)

					if p117:GetAttribute("HasLights") then
						table.insert(voidwareInternal.LightTrees, p117)
					end
				end
			end
		end
	end

	local Foliage = workspace:WaitForChild("Map"):WaitForChild("Foliage")

	lib:GiveSignal(Foliage.ChildAdded:Connect(handleTree))

	for _, child in pairs(Foliage:GetChildren()) do
		handleTree(child)
	end

	lib:GiveSignal(Foliage.ChildRemoved:Connect(function(child)
		if child.ClassName == "Model" then
			if string.find(string.lower(tostring(child)), "treebig") and table.find(voidwareInternal.BigTrees, child) then
				table.remove(voidwareInternal.BigTrees, table.find(voidwareInternal.BigTrees, child))
			elseif child.Name == "Small Tree" and table.find(voidwareInternal.SmallTrees, child) then
				table.remove(voidwareInternal.SmallTrees, table.find(voidwareInternal.SmallTrees, child))
			elseif child.Name == "Snowy Small Tree" and table.find(voidwareInternal.SnowyTrees, child) then
				table.remove(voidwareInternal.SnowyTrees, table.find(voidwareInternal.SnowyTrees, child))
			end
		end
	end))
end)
voidwareInternal.Store = {
	Wood = 0,
	Gems = 0,
	Candy = 0,
	Scraps = 0
}
voidwareInternal.StoreChanged = {
	__conns = {},
	Connect = function(p118, p119, p120)
		if not p118.__conns[p119] then
			p118.__conns[p119] = {}
		end

		assert(p120 ~= nil and type(p120) == "function", "req not met")
		table.insert(p118.__conns[p119], p120)
	end,
	Fire = function(p121, p122, p123)
		if not p121.__conns[p122] then
			return
		end

		for _, v in p121.__conns[p122], nil, nil do
			pcall(v, p123)
		end
	end
}
hookItemCount = function(p124, p125)
	local Store = voidwareInternal.Store

	Store[p125] = voidwareInternal.Store[p125] or 0
	voidwareInternal.Store[p125] = p124.Text ~= nil and tonumber(p124.Text) ~= nil and tonumber(p124.Text) or 0
	lib:GiveSignal(p124:GetPropertyChangedSignal("Text"):Connect(function()
		voidwareInternal.Store[p125] = p124.Text ~= nil and tonumber(p124.Text) ~= nil and tonumber(p124.Text) or 0
		voidwareInternal.StoreChanged:Fire(p125, voidwareInternal.Store[p125])
		print("change", voidwareInternal.Store[p125], p125)
	end))
	print(voidwareInternal.Store[p125], p125)
end
handlePcall = function(p126, p127, p128)
	local v175 = p128 or ""

	if not p126 then
		warn(debug.traceback("[" .. tostring(v175) .. "] Pcall Error: " .. tostring(p127)))
	end
end
task.spawn(function()
	handlePcall(pcall(function()
		local Materials = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("Interface"):WaitForChild("CraftingTable"):WaitForChild("Materials")

		handlePcall(pcall(hookItemCount, Materials:WaitForChild("GemAmount"), "Gems"), "GemItemCountHook")
		handlePcall(pcall(hookItemCount, Materials:WaitForChild("WoodAmount"), "Wood"), "WoodItemCountHook")
		handlePcall(pcall(hookItemCount, Materials:WaitForChild("ScrapAmount"), "Scraps"), "ScrapsItemCountHook")
	end), "CoreItemCountHook")
end)
task.spawn(function()
	handlePcall(pcall(hookItemCount, LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("Interface"):WaitForChild("CandyCount"):WaitForChild("Count"), "Candy"), "CandyCountHook")
end)
voidwareInternal.Functions.Alert = function(p129, p130)
	lib:Notify(p129, p130 or 5)

	local Sound = Instance.new("Sound", workspace)

	Sound.SoundId = "rbxassetid://4590662766"
	Sound.Volume = 2
	Sound.PlayOnRemove = true
	Sound:Destroy()
end
voidwareInternal.Functions.Alert2 = function(p131, p132, p133)
	if changedFrom ~= "Wind" and changedFrom ~= "WindUI" then
		return voidwareInternal.Functions.Alert(p132, p133)
	end

	lib:Notify(p131, p132, p133 or 5, true)

	local Sound = Instance.new("Sound", workspace)

	Sound.SoundId = "rbxassetid://4590662766"
	Sound.Volume = 2
	Sound.PlayOnRemove = true
	Sound:Destroy()
end
voidwareInternal.Functions.Warn = function(p134)
	warn("WARN - voidware:", p134)
end

local t25 = {
	["Water Hole1"] = "Water Hole"
}

voidwareInternal.Functions.ESP = function(p135)
	if not p135.Object then
		return voidwareInternal.Functions.Warn("ESP Object is nil")
	end

	local t26 = {
		Object = p135.Object,
		Text = p135.Text or "No Text",
		TextParent = p135.TextParent
	}

	t26.Color = p135.Color or Color3.new()
	t26.Offset = p135.Offset or Vector3.zero
	t26.IsEntity = p135.IsEntity or false
	t26.Type = p135.Type or "None"
	t26.Highlights = {}
	t26.Humanoid = nil
	t26.RSConnection = nil
	t26.Connections = {}
	t26.Text = t25[t26.Text] or t26.Text

	local v181 = #voidwareInternal.ESPTable[t26.Type] + 1

	if t26.IsEntity and t26.Object.PrimaryPart.Transparency == 1 then
		t26.Object:SetAttribute("Transparency", t26.Object.PrimaryPart.Transparency)
		t26.Humanoid = Instance.new("Humanoid", t26.Object)
		t26.Object.PrimaryPart.Transparency = 0.99
	end

	local Highlight = Instance.new("Highlight")

	Highlight.Adornee = t26.Object
	Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	Highlight.FillColor = t26.Color
	Highlight.FillTransparency = Options.ESPFillTransparency.Value
	Highlight.OutlineColor = t26.Color
	Highlight.OutlineTransparency = Options.ESPOutlineTransparency.Value
	Highlight.Enabled = Toggles.ESPHighlight.Value
	Highlight.Parent = t26.Object
	table.insert(t26.Highlights, Highlight)

	local BillboardGui = Instance.new("BillboardGui")

	BillboardGui.Adornee = t26.TextParent or t26.Object
	BillboardGui.AlwaysOnTop = true
	BillboardGui.ClipsDescendants = false
	BillboardGui.Size = UDim2.new(0, 1, 0, 1)
	BillboardGui.StudsOffset = t26.Offset
	BillboardGui.Parent = t26.TextParent or t26.Object

	local TextLabel = Instance.new("TextLabel")

	TextLabel.BackgroundTransparency = 1
	TextLabel.Font = Enum.Font.Oswald
	TextLabel.Size = UDim2.new(1, 0, 1, 0)
	TextLabel.Text = t26.Text
	TextLabel.TextColor3 = t26.Color
	TextLabel.TextSize = Options.ESPTextSize.Value
	TextLabel.TextStrokeColor3 = Color3.new(0, 0, 0)
	TextLabel.TextStrokeTransparency = 0.75
	TextLabel.Parent = BillboardGui
	t26.SetColor = function(p136)
		t26.Color = p136

		for _, highlight in pairs(t26.Highlights) do
			highlight.FillColor = p136
			highlight.OutlineColor = p136
		end

		TextLabel.TextColor3 = p136
	end
	t26.Destroy = function()
		if t26.RSConnection then
			pcall(function()
				t26.RSConnection:Disconnect()
			end)
		end

		if t26.IsEntity and t26.Object then
			if t26.Object.PrimaryPart then
				t26.Object.PrimaryPart.Transparency = t26.Object.PrimaryPart:GetAttribute("Transparency")
			end

			if t26.Humanoid then
				t26.Humanoid:Destroy()
			end
		end

		for _, highlight in pairs(t26.Highlights) do
			highlight:Destroy()
		end

		if BillboardGui then
			BillboardGui:Destroy()
		end

		if voidwareInternal.ESPTable[t26.Type][v181] then
			voidwareInternal.ESPTable[t26.Type][v181] = nil
		end

		for _, connection in pairs(t26.Connections) do
			pcall(function()
				connection:Disconnect()
			end)
		end

		t26.Connections = {}
	end
	t26.RSConnection = RunService.RenderStepped:Connect(function()
		if not t26.Object or not t26.Object:IsDescendantOf(workspace) then
			t26.Destroy()

			return
		end

		for W, W in pairs(t26.Highlights) do
			W.Enabled = Toggles.ESPHighlight.Value
			W.FillTransparency = Options.ESPFillTransparency.Value
			W.OutlineTransparency = Options.ESPOutlineTransparency.Value
		end

		TextLabel.TextSize = Options.ESPTextSize.Value

		if Toggles.ESPDistance.Value then
			TextLabel.Text = string.format("%s\n[%s]", t26.Text, math.floor(voidwareInternal.Functions.DistanceFromCharacter(t26.Object)))
		else
			TextLabel.Text = t26.Text
		end
	end)
	t26.GiveSignal = function(p137)
		table.insert(t26.Connections, p137)
	end
	voidwareInternal.ESPTable[t26.Type][v181] = t26

	return t26
end
voidwareInternal.Functions.PlayerESP = function(p138)
	if p138.Character and p138.Character.PrimaryPart then
		if p138.Character:FindFirstChild("Humanoid") and p138.Character.Humanoid.Health > 0 then
			local v193 = voidwareInternal.Functions.ESP({
				Type = "Player",
				Object = p138.Character,
				Text = string.format("%s [%s]", p138.DisplayName, math.floor(p138.Character.Humanoid.Health)),
				TextParent = p138.Character.PrimaryPart,
				Color = Options.PlayerEspColor.Value
			})

			v193.GiveSignal(p138.Character.Humanoid.HealthChanged:Connect(function(health)
				if health > 0 then
					v193.Text = string.format("%s [%s]", p138.DisplayName, math.floor(health))
				else
					v193.Destroy()
				end
			end))

			return
		end
	end
end
voidwareInternal.Functions.SafeRequire = function(p139)
	if voidwareInternal.Temp[tostring(p139)] then
		return voidwareInternal.Temp[tostring(p139)]
	end

	local ok2, result = pcall(function()
		return require(p139)
	end)

	if ok2 then
		voidwareInternal.Temp[tostring(p139)] = result
	else
		warn("[SafeRequire]: Failure loading " .. tostring(p139) .. " (" .. tostring(result) .. ")")
	end

	return ok2 and result
end

local v196 = voidwareInternal.Functions.SafeRequire(LocalPlayer:WaitForChild("PlayerScripts", 10) and LocalPlayer:WaitForChild("PlayerScripts", 10):WaitForChild("Client", 10))
local RemoteEvents = ReplicatedStorage:WaitForChild("RemoteEvents", 15)
local obj3 = setmetatable({}, {
	__index = function(p140, p141)
		if not RemoteEvents then
			return
		end

		local v199 = RemoteEvents:FindFirstChild(p141)

		if not v199 then
			return v199
		end

		rawset(p140, p141, v199)

		return rawget(p140, p141)
	end
})
local t27 = {
	CheckCollectCurrency = function(p142)
		p142:GetAttribute("QueuedToTake")

		if p142:HasTag("Coins") then
			obj3.RequestCollectCoints:InvokeServer(p142)

			return true
		end

		if p142:HasTag("Flower") then
			obj3.RequestPickFlower:InvokeServer(p142)

			return "flower"
		end

		if not p142:GetAttribute("Diamonds") then
			return
		end

		obj3.RequestTakeDiamonds:FireServer(p142)

		return true
	end
}

if not v196 then
	warn("GameClient failed to init")

	local function v201(p143, p144)
		return table.find(p143, p144) and true or false
	end
	local function v202(p145, p146)
		for i = 1, #p145 do
			if p145[i] ~= p146 then
				continue
			end

			table.remove(p145, i)

			return
		end
	end

	local t28 = {}
	local t29 = {
		GetAnimationLength = function(p147)
			local AnimationId = p147.AnimationId

			if t28[AnimationId] then
				return t28[AnimationId]
			end

			local keyframeSequenceAsync = game:GetService("KeyframeSequenceProvider"):GetKeyframeSequenceAsync(AnimationId)
			local keyframes = keyframeSequenceAsync:GetKeyframes()
			local n1 = 0

			for i = 1, #keyframes do
				local Time = keyframes[i].Time

				if n1 < Time then
					n1 = Time
				end
			end

			keyframeSequenceAsync:Destroy()
			t28[AnimationId] = n1

			return n1
		end
	}
	local FlowerAmount = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("Interface").FlowerAmount
	local CoinAmount = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("Interface").CoinAmount
	local Animation = Instance.new("Animation")

	Animation.AnimationId = "rbxassetid://105026852273857"

	local u215 = t29.GetAnimationLength(Animation) / 2

	v_u_11 = Instance.new("Animation")
	v_u_11.AnimationId = "rbxassetid://83991600543889"

	local n2 = 0
	local n3 = 0

	UpdateFlowers = function(p148, p149)
		if p149 then
			FlowerAmount.FlowerLabel.Size = UDim2.new(0.524, 0, 1.358, 0)
			TweenService:Create(FlowerAmount.FlowerLabel, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
				Size = UDim2.new(0.385, 0, 1, 0)
			}):Play()
		end

		n2 += 1

		local v218 = n2

		FlowerAmount:WaitForChild("TextLabel").Text = p148
		FlowerAmount.Visible = true
		v196.Interface.Flower.FlowerAmount.Text = p148

		if p148 <= 0 then
			FlowerAmount.Visible = false
		end

		task.spawn(function()
			wait(10)

			if n2 == v218 then
				FlowerAmount.Visible = false
				FlowerAmount.TextLabel.Text = v_u_4:GetAttribute("Coins") or 0
			end
		end)
	end
	UpdateCoins = function(p150, p151)
		if p151 then
			CoinAmount.CoinLabel.Size = UDim2.new(0.524, 0, 1.358, 0)
			TweenService:Create(CoinAmount.CoinLabel, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
				Size = UDim2.new(0.385, 0, 1, 0)
			}):Play()
		end

		n3 += 1

		local v219 = n3

		CoinAmount.TextLabel.Text = p150
		CoinAmount.Visible = true

		if p150 <= 0 then
			CoinAmount.Visible = false
		end

		task.spawn(function()
			wait(10)

			if n3 == v219 then
				CoinAmount.Visible = false
			end
		end)
	end
	v196 = {
		Events = obj3,
		Sound = {
			Play = function()
			end
		},
		FlowerAndCoinsClient = {
			FlowerAmount = tonumber(FlowerAmount.TextLabel.Text),
			CoinAmount = tonumber(CoinAmount.TextLabel.Text),
			PullFlower = function(p152)
				local FlowerAndCoinsClient = v196.FlowerAndCoinsClient

				task.spawn(function()
					if p152 then
						local clone = p152:Clone()

						clone:RemoveTag("Interaction")
						clone.Parent = p152.Parent

						if clone and clone.Parent and clone:FindFirstChild("AnimationController") then
							clone.AnimationController.Animator:LoadAnimation(Animation):Play(0.1, 1, 2)
							wait(u215)
							v196.Sound.Play("FlowerPick", {
								Duplicate = true
							})
							FlowerAndCoinsClient.FlowerAmount += 1
							UpdateFlowers(FlowerAndCoinsClient.FlowerAmount, true)
							clone:Destroy()
						end
					end
				end)
			end,
			PickupCoins = function(p153)
				local FlowerAndCoinsClient = v196.FlowerAndCoinsClient

				task.spawn(function()
					if p153 then
						local attribute = p153:GetAttribute("CoinAmount")
						local clone = p153:Clone()

						clone:RemoveTag("Interaction")
						pcall(function()
							clone.PrimaryPart = clone.HumanoidRootPart
						end)
						clone:RemoveTag("Coins")
						clone.PrimaryPart.Anchored = true
						clone.Parent = p153.Parent

						if p153 then
							p153:Destroy()
						end

						if clone and clone.Parent and clone:FindFirstChild("AnimationController") then
							clone.AnimationController.Animator:LoadAnimation(v_u_11):Play(0.1, 1, 2)
							task.spawn(function()
								local mossyCoin3 = clone["Mossy Coin3"]

								wait()

								for _, child in pairs(mossyCoin3:GetChildren()) do
									if child:IsA("BasePart") then
										TweenService:Create(child, TweenInfo.new(0.13, Enum.EasingStyle.Linear), {
											Transparency = 1
										}):Play()
									end
								end
							end)
							task.spawn(function()
								local mossyCoin4 = clone["Mossy Coin4"]

								wait(0.05)

								for _, child in pairs(mossyCoin4:GetChildren()) do
									if child:IsA("BasePart") then
										TweenService:Create(child, TweenInfo.new(0.16, Enum.EasingStyle.Linear), {
											Transparency = 1
										}):Play()
									end
								end
							end)
							task.spawn(function()
								local mossyCoin5 = clone["Mossy Coin5"]

								wait(0.1)

								for _, child in pairs(mossyCoin5:GetChildren()) do
									if child:IsA("BasePart") then
										TweenService:Create(child, TweenInfo.new(0.21, Enum.EasingStyle.Linear), {
											Transparency = 1
										}):Play()
									end
								end
							end)
							task.spawn(function()
								local mossyCoin2 = clone["Mossy Coin2"]

								wait(0.2)

								for _, child in pairs(mossyCoin2:GetChildren()) do
									if child:IsA("BasePart") then
										TweenService:Create(child, TweenInfo.new(0.17, Enum.EasingStyle.Linear), {
											Transparency = 1
										}):Play()
									end
								end
							end)
							task.spawn(function()
								local mossyCoin = clone["Mossy Coin"]

								wait(0.3)

								for _, child in pairs(mossyCoin:GetChildren()) do
									if child:IsA("BasePart") then
										TweenService:Create(child, TweenInfo.new(0.25, Enum.EasingStyle.Linear), {
											Transparency = 1
										}):Play()
									end
								end
							end)
							v196.Sound.Play("CoinPickup", {
								Duplicate = true
							})
							wait(0.5)
							FlowerAndCoinsClient.CoinAmount += attribute
							UpdateCoins(FlowerAndCoinsClient.CoinAmount, true)
							clone:Destroy()

							local response = v196.Events.RequestCollectCoints:InvokeServer(p153)

							if not response or not response.Success then
								FlowerAndCoinsClient.CoinAmount -= attribute
							end
						end
					end
				end)
			end
		},
		InteractionHandler = {
			CheckCollectCurrency = function(p154)
				p154:GetAttribute("QueuedToTake")

				if p154:HasTag("Coins") then
					task.spawn(function()
						obj3.RequestCollectCoints:InvokeServer(p154)
					end)

					return true
				end

				if p154:HasTag("Flower") then
					obj3.RequestPickFlower:InvokeServer(p154)

					return "flower"
				end

				if not p154:GetAttribute("Diamonds") then
					return
				end

				obj3.RequestTakeDiamonds:FireServer(p154)

				return true
			end,
			PlayerHandler = setmetatable({}, {
				__index = function(p155, p156)
					if p156 == "Alive" then
						return LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") and LocalPlayer.Character:FindFirstChildOfClass("Humanoid").Health > 0
					end
				end
			}),
			PopUpUI = {
				AddPopUp = function(p157, p158, p159, p160)
					local Background

					task.spawn(function()
						Background = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("NotificationsMenu").NotificationsMenu.NotificationsMenu.Background
					end)
					task.spawn(function()
						p160 = p160 or {}

						if p158 == "note" then
							if v201(v_u_12, p157) then
								return
							end

							table.insert(v_u_12, p157)
							task.spawn(function()
								wait(20)
								v202(v_u_12, p157)
							end)

							local clone = Background.NoteTemplate:Clone()

							v_u_11 += 1
							clone.Name = "MessageToDestroy"
							clone.LayoutOrder = v_u_11
							clone.TextLabel.Text = p157
							clone.TextLabel.MaxVisibleGraphemes = 0
							clone.ImageLabel.ImageTransparency = 1
							clone.ImageLabel.MouseButton1Down:Connect(function()
								if clone then
									clone:Destroy()
								end
							end)
							clone.Visible = true
							clone.Parent = Background
							TweenService:Create(clone.ImageLabel, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
								ImageTransparency = 0.3
							}):Play()
							task.spawn(function()
								wait(0.3)

								if clone then
									local v243 = #clone.TextLabel.Text
									local clone2 = FlowerAmount.Core.Sounds.Typewriter:Clone()

									clone2.Parent = FlowerAmount.Core.Sounds

									for i = 1, v243 do
										if clone and clone.Parent then
											clone.TextLabel.MaxVisibleGraphemes = i
											clone2:Resume()

											local v246 = string.sub(clone.TextLabel.Text, i, i)

											if v246 == "." then
												clone2:Pause()
												task.wait(1)
											elseif v246 == "," then
												clone2:Pause()
												task.wait(0.5)
											else
												task.wait(0.03)
											end
										end
									end

									clone2:Pause()
									wait(p159 or 8.5)

									if clone and clone.Parent then
										clone:Destroy()
									end

									if clone2 then
										clone2:Destroy()
									end
								end
							end)
						else
							local clone = Background.Template:Clone()

							clone.Name = "MessageToDestroy"

							if p158 and p158 == "warning" then
								v196.Sound.Play("Error")
								clone.TextLabel.TextColor3 = Color3.fromRGB(255, 12, 0)
							elseif p158 and p158 == "night" then
								clone.TextLabel.TextColor3 = Color3.fromRGB(72, 48, 120)
							elseif p158 and p158 == "yellow" then
								clone.TextLabel.TextColor3 = Color3.fromRGB(255, 217, 0)
							elseif p158 and p158 == "green" then
								clone.TextLabel.TextColor3 = Color3.fromRGB(0, 217, 0)
							elseif p158 and p158 == "diamond" then
								clone.TextLabel.TextColor3 = Color3.fromRGB(0, 199, 217)
							elseif p158 and p158 == "alien" then
								clone.TextLabel.TextColor3 = Color3.fromRGB(37, 134, 22)
							elseif p158 and p158 == "blue" then
								v196.Sound.Play("Error")
								clone.TextLabel.TextColor3 = Color3.fromRGB(47, 160, 212)
							elseif p158 and p158 == "orange" then
								clone.TextLabel.TextColor3 = Color3.fromRGB(255, 115, 0)
							end

							clone.TextLabel.Text = p157
							clone.Visible = true
							clone.Parent = Background
							wait(p159 or 6.5)

							if clone then
								clone:Destroy()
							end
						end
					end)
				end
			},
			AttemptPlantSeeds = function(p161)
				v196.Events.RequestPlantSeeds:InvokeServer(p161)
			end,
			CameraCutscenesClient = {
				OpenSeedBox = function(p162)
					local t30 = {
						Berries = {
							image = "rbxassetid://127897066286794",
							seedColour = Color3.fromRGB(255, 102, 204)
						},
						Chillis = {
							image = "rbxassetid://98791318764973",
							seedColour = Color3.fromRGB(255, 0, 0)
						},
						Fireflies = {
							image = "rbxassetid://132715578501814",
							seedColour = Color3.fromRGB(255, 245, 112),
							seedMaterial = Enum.Material.Neon
						},
						Flowers = {
							image = "rbxassetid://98690991388845",
							seedColour = Color3.fromRGB(255, 102, 204)
						}
					}

					task.spawn(function()
						local clone = ReplicatedStorage.Assets.Seeds.SeedBox:Clone()

						if t30[p162] then
							clone.Back.Decal.Texture = t30[p162].image
							clone.Body.Decal.Texture = t30[p162].image

							for i = 1, 5 do
								clone:FindFirstChild("Seed" .. i).Color = t30[p162].seedColour

								if t30[p162].seedMaterial then
									clone:FindFirstChild("Seed" .. i).Material = t30[p162].seedMaterial
								end
							end
						end

						t29.GetAnimationLength(clone.Animation)
						clone.Parent = workspace
						u215 += 1

						local v251 = u215
						local connection
						local u253
						local v254 = clone.AnimationController.Animator:LoadAnimation(clone.Animation)

						task.spawn(function()
							wait(1.4)
							v196.Sound.Play("SeedBox", {
								Duplicate = true
							})
						end)
						task.spawn(function()
							connection = RunService.Heartbeat:Connect(function()
								if u215 ~= v251 then
									if clone then
										clone:Destroy()
									else
										connection:Disconnect()
									end

									return
								end

								clone:PivotTo(workspace.CurrentCamera.CFrame * CFrame.new(0.00186538696, 0.00748920441, -0.145399094, -1, -0, -0, 0, 1, 0, -0, -0, -1))
							end)
							u253 = workspace.CurrentCamera.Changed:connect(function()
								if clone then
									clone:PivotTo(workspace.CurrentCamera.CFrame * CFrame.new(0.00186538696, 0.00748920441, -0.145399094, -1, -0, -0, 0, 1, 0, -0, -0, -1))
								end
							end)
						end)
						v254:Play()
						task.spawn(function()
							wait(2.65)

							if clone and clone:FindFirstChild("Top") then
								clone.Top.Transparency = 1
							end

							wait(3)

							if u215 == v251 then
								workspace.CurrentCamera.CameraType = v_u_11
							end

							if u215 == v251 then
								u215 += 1
							end

							if clone then
								clone:Destroy()
							end

							u253:Disconnect()
						end)
					end)
				end
			}
		}
	}
end

voidwareInternal.HooksData = {}
voidwareInternal.HooksData.CoreIndexHook = function()
	return voidwareInternal.hookmetamethod.APPROVED_CONSTANT
end
voidwareInternal.HooksData.CoreNewIndexHook = function()
	return voidwareInternal.hookmetamethod.APPROVED_CONSTANT
end
voidwareInternal.HooksData.CoreNamecallHook = function()
	if not (getnamecallmethod and getnamecallmethod()) then
	end

	return voidwareInternal.hookmetamethod.APPROVED_CONSTANT
end
voidwareInternal.Functions.InitHooks = function()
end
voidwareInternal.Functions.GetAmountOfItemsInBag = function()
	return LocalPlayer:FindFirstChild("ItemBag") and #LocalPlayer.ItemBag:GetChildren() or 0
end
voidwareInternal.Functions.GetCurrentSackCapacity = function()
	local v255 = voidwareInternal.Functions.GetSack()

	if v255 then
		return v255:GetAttribute("Capacity")
	end

	return 0
end
voidwareInternal.Functions.OpenChest = function(p163, p164)
	local t31 = { p163 }

	if p164 then
		voidwareInternal.Functions.Alert("Opened " .. tostring(p163), 1)
	end

	game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestOpenItemChest"):FireServer(unpack(t31))
end
voidwareInternal.Functions.IsChestOpened = function(p165)
	for k in p165:GetAttributes(), nil, nil do
		if string.find(tostring(k), "Opened") then
			return true
		end
	end

	return false
end
voidwareInternal.Functions.IsSackFull = function()
	return voidwareInternal.Functions.GetAmountOfItemsInBag() >= voidwareInternal.Functions.GetCurrentSackCapacity()
end
voidwareInternal.Functions.SearchClosestItem = function(p166, p167, p168, p169)
	local v258 = p169 or 5

	if p166 then
		if p166.Position then
			local Position = p166.Position
			local t32 = {
				Vector3.new(1, 0, 0),
				Vector3.new(-1, 0, 0),
				Vector3.new(0, 0, 1),
				Vector3.new(0, 0, -1),
				Vector3.new(1, 0, 1).Unit,
				Vector3.new(-1, 0, 1).Unit,
				Vector3.new(1, 0, -1).Unit,
				Vector3.new(-1, 0, -1).Unit,
				Vector3.new(0, 1, 0),
				Vector3.new(0, -1, 0)
			}
			local raycastParams = RaycastParams.new()

			raycastParams.FilterType = Enum.RaycastFilterType.Blacklist
			raycastParams.FilterDescendantsInstances = { p166.Parent }

			local n4 = 0

			while n4 <= p168 do
				for _, v in ipairs(t32) do
					local hit = workspace:Raycast(Position, v * v258, raycastParams)

					if not hit then
						continue
					end

					if not hit.Instance then
						continue
					end

					local v266 = p167(hit.Instance)

					if v266 then
						return v266
					end
				end

				n4 += v258
				Position += Vector3.new(0, 0, 0)
			end

			return nil
		end
	end

	return nil
end
voidwareInternal.Functions.VerifyAsInteraction = function(p170, p171)
	if type(p171) ~= "table" then
		return tostring(p170:GetAttribute("Interaction")) == p171
	end

	for _, v in p171, nil, nil do
		if tostring(p170:GetAttribute("Interaction")) == v then
			return true
		end
	end
end
voidwareInternal.Functions.GetDropsFromChest = function(p172)
	local t33 = {}
	local v270 = voidwareInternal.Functions.GetCurrentSackCapacity()
	local isModel = p172 ~= nil and p172:IsA("Model")

	isModel = isModel and p172:FindFirstChild("ItemDrop")

	if not isModel then
		return t33
	end

	for i = 1, 20 do
		local v273 = voidwareInternal.Functions.SearchClosestItem(isModel, function(p173)
			local Parent

			if voidwareInternal.Functions.VerifyAsInteraction(p173, {
				"Item",
				"Tool"
			}) then
				Parent = p173
			elseif voidwareInternal.Functions.VerifyAsInteraction(p173.Parent, {
					"Item",
					"Tool"
				}) then
				Parent = p173.Parent
			elseif voidwareInternal.Functions.VerifyAsInteraction(p173.Parent.Parent, {
					"Item",
					"Tool"
				}) then
				Parent = p173.Parent.Parent
			end

			if Parent ~= nil and tostring(Parent:GetAttribute("Interaction")) == "Tool" then
				voidwareInternal.Functions.PickupStoreItem(Parent)
				Parent = nil
			end

			return Parent
		end, 35, 5)

		if not v273 then
			continue
		elseif not table.find(t33, v273) and v270 > #t33 then
			table.insert(t33, v273)
			task.wait()

			continue
		end

		break
	end

	return t33
end
voidwareInternal.Functions.DropSackItem = function(p174)
	local v275 = voidwareInternal.Functions.GetSack()

	if not v275 then
		return
	end

	local v276 = LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(1, 0, -3)

	p174:SetAttribute("LastOwner", LocalPlayer.UserId)
	p174:SetAttribute("LastDropTime", time())
	p174:PivotTo(v276)
	p174.Parent = workspace.Items

	local t34 = {
		v275,
		p174,
		voidwareInternal.Functions.GetAmountOfItemsInBag() <= 1
	}

	game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestBagDropItem"):FireServer(unpack(t34))
end
voidwareInternal.Functions.DropAllSackItems = function()
	local ItemBag = LocalPlayer:WaitForChild("ItemBag")

	for _, v in ItemBag:GetChildren() do
		voidwareInternal.Functions.DropSackItem(v)
	end
end
voidwareInternal.Functions.LootChest = function(p175, p176)
	if p175 == nil or not p175:IsA("Model") or p175.PrimaryPart == nil then
		return
	end

	local Sack, v282 = voidwareInternal.Functions.GetEquippedTool("Sack")

	if v282 ~= "Sack" then
		voidwareInternal.Functions.Alert("Please equip your sack before looting this chest")

		return
	end

	voidwareInternal.Functions.ToggleNoclip(false)
	LocalPlayer.Character:PivotTo(p175:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))

	if not voidwareInternal.Functions.IsChestOpened(p175) then
		voidwareInternal.Functions.OpenChest(p175)
	end

	local v283 = voidwareInternal.Functions.GetDropsFromChest(p175)

	if #v283 > 0 then
		for _, v in v283, nil, nil do
			if not voidwareInternal.Functions.IsSackFull() then
				voidwareInternal.Functions.SackItem(v, Sack)

				continue
			end

			break
		end
	end

	voidwareInternal.Functions.ToggleNoclip(false)
	LocalPlayer.Character:PivotTo(p176)
	voidwareInternal.Functions.DropAllSackItems()
end
shared.LootChestFunction = voidwareInternal.Functions.LootChest
voidwareInternal.Functions.OnLoad = function()
	task.spawn(function()
		pcall(function()
			getItemBagAmount = function()
				return voidwareInternal.Functions.GetAmountOfItemsInBag()
			end
			updateBagLabel = function()
				local ToolHandle = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("ToolHandle")

				if ToolHandle then
					task.spawn(function()
						local Sack = ToolHandle:FindFirstChild("Sack")

						if Sack then
							Sack:WaitForChild("BagAmount", 10):WaitForChild("TextLabel", 10).Text = tostring(getItemBagAmount()) .. "/" .. tostring(ToolHandle:GetAttribute("Capacity"))
						end
					end)
				end
			end
			lib:GiveSignal(LocalPlayer:WaitForChild("ItemBag").ChildAdded:Connect(updateBagLabel))
			lib:GiveSignal(LocalPlayer:WaitForChild("ItemBag").ChildRemoved:Connect(updateBagLabel))
		end)
	end)
end
voidwareInternal.Functions.GetRootPart = function()
	if LocalPlayer.Character then
		return (LocalPlayer.Character:WaitForChild("HumanoidRootPart", 10))
	end
end
voidwareInternal.Functions.GetHumanoid = function()
	if LocalPlayer.Character then
		return (LocalPlayer.Character:WaitForChild("Humanoid", 10))
	end
end
voidwareInternal.Functions.JoinDiscordServer = function()
	getInviteCode = function(p177)
		for i = #p177, 1, -1 do
			if p177:sub(i, i) == "/" then
				return p177:sub(i + 1, #p177)
			end
		end

		return p177
	end
	getInviteData = function(p178)
		local function v289()
			return HttpService:JSONDecode(request({
				Url = "https://ptb.discord.com/api/invites/" .. getInviteCode(p178),
				Method = "GET"
			}).Body)
		end

		local ok2, failedToGetInviteData = pcall(v289)

		if ok2 then
			return ok2, failedToGetInviteData
		end

		warn("Failed to get invite data:\n" .. failedToGetInviteData)
	end

	local voidware, v293 = getInviteData("https://discord.com/invite/voidware")

	if voidware and v293 then
		request({
			Url = "http://127.0.0.1:6463/rpc?v=1",
			Method = "POST",
			Headers = {
				["Content-Type"] = "application/json",
				Origin = "https://discord.com"
			},
			Body = HttpService:JSONEncode({
				cmd = "INVITE_BROWSER",
				args = {
					code = v293.code
				},
				nonce = HttpService:GenerateGUID(false)
			})
		})
	end

	pcall(function()
		setclipboard("discord.gg/voidware")
	end)
	game:GetService("StarterGui"):SetCore("SendNotification", {
		Title = "Voidware Discord - discord.gg/voidware",
		Text = "Copied to clipboard (discord.gg/voidware)",
		Duration = 10
	})
end
voidwareInternal.Functions.DistanceFromCharacter = function(p179)
	if typeof(p179) == "Instance" then
		p179 = p179:GetPivot().Position
	end

	if alive then
		return (rootPart.Position - p179).Magnitude
	end

	return (CurrentCamera.CFrame.Position - p179).Magnitude
end
voidwareInternal.Functions.FixCamera = function()
	if workspace.CurrentCamera then
		pcall(function()
			workspace.CurrentCamera:Destroy()
		end)
	end

	local Camera = Instance.new("Camera")

	Camera.Parent = workspace
	workspace.CurrentCamera = Camera
	Camera.CameraType = Enum.CameraType.Custom
	Camera.CameraSubject = LocalPlayer.Character.Humanoid
end
voidwareInternal.Functions.SetupOtherPlayerConnection = function(p180)
	if p180.Character and Toggles.PlayerESP.Value then
		voidwareInternal.Functions.PlayerESP(p180)
	end

	lib:GiveSignal(p180.CharacterAdded:Connect(function()
		task.delay(0.1, function()
			if Toggles.PlayerESP.Value then
				voidwareInternal.Functions.PlayerESP(p180)
			end
		end)
	end))
end
voidwareInternal.Functions.FailSafeTP = function(p181)
	if LocalPlayer.Character then
		local Value = Toggles.AntiFlingToggle.Value

		voidwareInternal.Functions.DisableAntiFling()
		LocalPlayer.Character:PivotTo(CFrame.new(p181))

		if Value then
			task.delay(0.5, voidwareInternal.Functions.EnableAntiFling)
		end

		return
	end
end
RevealMap2 = function()
	local t35 = {}

	for i = 0, 69 do
		for i2 = 0, 69 do
			table.insert(t35, {
				CellId = i .. "_" .. i2
			})
		end
	end

	local UpdateMapCells = ReplicatedStorage:FindFirstChild("RemoteEvents") and ReplicatedStorage.RemoteEvents:FindFirstChild("UpdateMapCells")

	if UpdateMapCells and UpdateMapCells:IsA("RemoteEvent") then
		UpdateMapCells:FireServer(t35)
	else
		warn("UpdateMapCells RemoteEvent not found at ReplicatedStorage.RemoteEvents.UpdateMapCells")
	end

	local Landmarks = Workspace:FindFirstChild("Map") and Workspace.Map:FindFirstChild("Landmarks")

	if Landmarks then
		local Radar = ReplicatedStorage:FindFirstChild("Shops") and ReplicatedStorage.Shops:FindFirstChild("Radar")

		if Radar then
			for k in pairs(Landmarks:GetAttributes()) do
				local v303 = k

				if type(v303) == "string" then
					if v303:sub(1, 7) == "Static_" then
						v303 = v303:sub(8)
					elseif v303:sub(1, 8) == "Dynamic_" then
						v303 = v303:sub(9)
					end

					local v304 = string.gsub(v303, " ", "_")

					if v304 and v304 ~= "" then
						Radar:SetAttribute(v304, true)
					end
				end
			end
		else
			warn("Shops.Radar not found")
		end
	else
		warn("Map.Landmarks not found")
	end
end
voidwareInternal.Functions.RevealMap = function()
	game:GetService("ReplicatedStorage")

	local Client = require(game.Players.LocalPlayer.PlayerScripts.Client)
	local t36 = {}

	for i = 0, 69 do
		for i2 = 0, 69 do
			table.insert(t36, {
				CellId = i .. "_" .. i2
			})
		end
	end

	pcall(RevealMap2)
	Client.Events.UpdateMapCells:Fire(nil, t36)
end

local function v309(...)
	if shared.EquippedToolDebug then
		warn(...)
	end
end

local u310 = true

voidwareInternal.Functions.FetchItemType = function(p182)
	return (p182:GetAttribute("WeaponDamage") ~= nil or p182:GetAttribute("WeaponResourceDamage") ~= nil) and "MeleeWeapon" or p182:GetAttribute("Capacity") and "Sack" or "Unknown"
end
voidwareInternal.Functions.ForceFindTool = function(p183)
	if shared.VoidDev and shared.ForceFindDebug then
		print("forcefind", p183)
	end

	local v311
	local n5 = 0
	local Inventory = LocalPlayer:WaitForChild("Inventory")

	for _, v in Inventory:GetChildren() do
		if voidwareInternal.Functions.FetchItemType(v) == p183 then
			if p183 == "MeleeWeapon" then
				local attribute = v:GetAttribute("WeaponDamage")
				local v317 = attribute and tonumber(attribute)

				if v317 and n5 < v317 then
					n5 = v317
					v311 = v
				end
			else
				v311 = v

				break
			end
		end
	end

	if v311 ~= nil then
		game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("EquipItemHandle"):FireServer("FireAllClients", v311)

		if shared.VoidDev and shared.ForceFindDebug then
			print("forcefind FOUND", v311, p183)
		end
	end

	return v311, p183
end
voidwareInternal.Functions.GetEquippedTool = function(p184)
	if not LocalPlayer.Character then
		return
	end

	if shared.VoidDev and shared.ForceFindDebug then
		print("forcefind", u310)
	end

	local ToolHandle = LocalPlayer.Character:FindFirstChild("ToolHandle")

	if not ToolHandle then
		v309("exit1")

		if not u310 then
			return
		end
	end

	if ToolHandle and ToolHandle.ClassName ~= "Model" then
		v309("exit 2")

		if not u310 then
			return
		end
	end

	local OriginalItem = ToolHandle and ToolHandle:FindFirstChild("OriginalItem")

	if not OriginalItem then
		v309("exit 3")

		if not u310 then
			return
		end
	end

	if OriginalItem and not OriginalItem.Value then
		v309("exit 4")

		if not u310 then
			return
		end
	end

	local Value, v321

	if ToolHandle == nil or OriginalItem == nil then
		if not p184 then
			return
		end

		Value, v321 = voidwareInternal.Functions.ForceFindTool(p184)

		if shared.VoidDev and shared.ForceFindDebug then
			print("forcefind result", Value, v321)
		end
	else
		local v322 = (ToolHandle:GetAttribute("WeaponDamage") ~= nil or ToolHandle:GetAttribute("WeaponResourceDamage") ~= nil) and "MeleeWeapon" or ToolHandle:GetAttribute("Capacity") and "Sack" or "Unknown"

		if p184 == nil or v322 == p184 then
			Value = OriginalItem.Value
			v321 = v322
		else
			Value, v321 = voidwareInternal.Functions.ForceFindTool(p184)
		end
	end

	return Value, v321
end

local n6 = 0
local t37 = {
	tool = nil,
	toolType = nil
}

voidwareInternal.Functions.GetInventoryTool = function()
	local now = tick()

	if now - n6 >= 1 or not t37.tool then
		n6 = now

		local MeleeWeapon, v327 = voidwareInternal.Functions.GetEquippedTool("MeleeWeapon")

		t37.tool = MeleeWeapon
		t37.toolType = v327
	end

	return t37.tool, t37.toolType
end
voidwareInternal.Functions.GetSack = function()
	local Inventory = LocalPlayer:WaitForChild("Inventory")

	for _, child in pairs(Inventory:GetChildren()) do
		if string.find(child.Name, "Sack") then
			return child
		end
	end
end
voidwareInternal.Functions.FindFromInventory = function(p185, p186)
	local v331 = tostring(p185)
	local Inventory = LocalPlayer:WaitForChild("Inventory")

	for _, child in pairs(Inventory:GetChildren()) do
		if p186 and child.Name == v331 or string.find(child.Name, v331) then
			return child
		end
	end
end
voidwareInternal.Functions.SackItem = function(p187, p188)
	local t38 = {
		p188,
		p187
	}

	game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestBagStoreItem"):InvokeServer(unpack(t38))
end
voidwareInternal.Functions.GetFireStatus = function()
	local MainFire = workspace:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("MainFire")

	return tonumber(math.floor(MainFire:GetAttribute("FuelRemaining") / MainFire:GetAttribute("FuelTarget") * 100))
end

local t39 = {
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
	no = "🇳🇴"
}
local Information = t9.Main:AddRightGroupbox("Information", "info")

if changedFrom == "Wind" and not u12 then
	Information:AddButton("Join Discord Server", voidwareInternal.Functions.JoinDiscordServer)
end

if u12 then
	Information:AddLabel("Welcome to Pedrin Hub!")
else
	Information:AddLabel("Welcome to Voidware!")
	Information:AddLabel("Make sure to join our discord \n server for updates!")
end

if changedFrom ~= "Wind" then
	Information:AddLabel("")
end

if not (changedFrom == "Wind" or u12) then
	Information:AddButton("Join Discord Server", voidwareInternal.Functions.JoinDiscordServer)
end

Information:AddButton("Unload", function()
	lib:Unload()
end)

local t40 = {}
local t41 = {}

pcall(function()
	for k, language in pairs(t6.languages) do
		local v343 = tostring(k)
		local v344 = v343
		local v345 = t39[v343]

		if v345 then
			v344 ..= " " .. tostring(v345)
		end

		if language.EnglishName then
			v344 ..= " (" .. tostring(language.EnglishName) .. ")"
		end

		t41[v344] = v343
		table.insert(t40, v344)
	end
end)
Information:AddDivider()
Information:AddDropdown("LanguageChoice", {
	Text = "Language Choice",
	Values = t40,
	Default = tostring(t6.lang) .. " " .. tostring(t39[tostring(t6.lang)])
})
Options.LanguageChoice:OnChanged(function(p189)
	if t41[p189] then
		if shared.TargetLanguage ~= t41[p189] then
			voidwareInternal.Functions.Alert("Restart the script for the language to change", 3)
		end

		shared.TargetLanguage = t41[p189]
		pcall(function()
			if not isfolder("voidware_translations") then
				makefolder("voidware_translations")
			end

			writefile("voidware_translations/lang.txt", tostring(shared.TargetLanguage))
		end)
	end
end)
Information:AddDivider()
Information:AddDropdown("LibraryChoice", {
	Text = "Library Choice",
	Values = t2,
	Default = changedFrom
})

local n7 = 0

Options.LibraryChoice:OnChanged(function(p190)
	if p190 == changedFrom then
		return
	end

	if shared.ChangedFrom == p190 then
		return
	end

	if p190 ~= changedFrom and n7 < 1 then
		n7 += 1
		voidwareInternal.Functions.Alert("Tap again to switch to " .. tostring(p190) .. " library")

		return
	end

	shared.ChangedFrom = changedFrom
	writefile("Voidware_NightsInTheForest_Library_Choice.txt", p190)
	lib:Unload()

	if shared.VoidDev and isfile("vwdev/NightsInTheForest.lua") then
		loadstring(readfile("vwdev/NightsInTheForest.lua"))()
	else
		loadstring(game:HttpGet("https://raw.githubusercontent.com/VapeVoidware/VW-Add/main/nightsintheforest.lua", true))()
	end
end)
Options.LibraryChoice:SetValue(changedFrom)
Information:AddDivider()
createExplorationUI = function()
	local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

	pcall(function()
		PlayerGui:FindFirstChild("ExplorationProgressUI"):Destroy()
	end)

	local ScreenGui = Instance.new("ScreenGui")

	ScreenGui.Name = "ExplorationProgressUI"
	ScreenGui.Parent = PlayerGui
	ScreenGui.ResetOnSpawn = false

	local Frame = Instance.new("Frame")

	Frame.Size = UDim2.new(0.25, 0, 0.05, 0)
	Frame.Position = UDim2.new(0.375, 0, 0.9, 0)
	Frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
	Frame.BackgroundTransparency = 0.3
	Frame.BorderSizePixel = 0
	Frame.AnchorPoint = Vector2.new(0, 0)
	Frame.Parent = ScreenGui
	Frame.AutomaticSize = Enum.AutomaticSize.None
	Frame.Visible = true

	local UICorner = Instance.new("UICorner")

	UICorner.CornerRadius = UDim.new(0, 10)
	UICorner.Parent = Frame

	local Frame2 = Instance.new("Frame")

	Frame2.Size = UDim2.new(0, 0, 1, 0)
	Frame2.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
	Frame2.BorderSizePixel = 0
	Frame2.Parent = Frame

	local UICorner2 = Instance.new("UICorner")

	UICorner2.CornerRadius = UDim.new(0, 10)
	UICorner2.Parent = Frame2

	local TextLabel = Instance.new("TextLabel")

	TextLabel.Size = UDim2.new(1, 0, 1, 0)
	TextLabel.BackgroundTransparency = 1
	TextLabel.Text = "Exploration: 0%"
	TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	TextLabel.TextScaled = true
	TextLabel.Font = Enum.Font.GothamBold
	TextLabel.Parent = Frame

	local UIStroke = Instance.new("UIStroke")

	UIStroke.Thickness = 2
	UIStroke.Color = Color3.fromRGB(255, 255, 255)
	UIStroke.Transparency = 0.7
	UIStroke.Parent = TextLabel

	return TextLabel, ScreenGui, Frame2
end

local u355
local u356
local u357
local thread
local v359 = math.rad(360)
local HumanoidRootPart
local vector3

updateProgressGUI = function(p191)
	local v362 = math.clamp(p191, 0, 100)

	u357:TweenSize(UDim2.new(v362 / 100, 0, 1, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Sine, 0.2, true)
	u355.Text = string.format("Exploration: %d%%", v362)
end
smoothMove = function(p192, p193)
	local CFrame_ = HumanoidRootPart.CFrame

	for i = 1, p193 do
		HumanoidRootPart.CFrame = CFrame_:Lerp(p192, i / p193)
		game:GetService("RunService").Heartbeat:Wait()
	end
end
CleanExplorationUI = function()
	if thread then
		pcall(function()
			task.cancel(thread)
		end)
		thread = nil
	end

	pcall(function()
		u356:Destroy()
	end)
	u356 = nil
	u355 = nil
	u357 = nil
end

local handlers = {
	Fire = function()
		return workspace:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("MainFire"):GetPrimaryPartCFrame()
	end,
	Workbench = function()
		return workspace:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("CraftingBench"):GetPrimaryPartCFrame()
	end
}

ExploreMap = function()
	CleanExplorationUI()

	local v366, v367, v368 = createExplorationUI()

	u355 = v366
	u356 = v367
	u357 = v368

	local n8 = 50
	local n9 = 0
	local v371 = math.floor(16)
	local n10 = 0

	pcall(function()
		if Options.BringSettingsLocation and Options.BringSettingsLocation.Value ~= "Fire" then
			Options.BringSettingsLocation:SetValue("Fire")
		end

		if Toggles.NoBringLimit and not Toggles.NoBringLimit.Value then
			Toggles.NoBringLimit:SetValue(true)
		end

		if Toggles.AutoCampfireToggle and not Toggles.AutoCampfireToggle.Value then
			Toggles.AutoCampfireToggle:SetValue(true)
		end
	end)
	thread = task.spawn(function()
		while n8 <= 800 do
			HumanoidRootPart = LocalPlayer.Character:WaitForChild("HumanoidRootPart")

			if not HumanoidRootPart then
				break
			end

			vector3 = Vector3.new(0, HumanoidRootPart.Position.Y + 45, 0)

			for i = 1, 15 do
				local v374 = n9 + i / 15 * v359
				local v375 = vector3 + Vector3.new(math.cos(v374) * n8, 0, math.sin(v374) * n8)

				smoothMove(CFrame.lookAt(v375, v375 + Vector3.new(-math.sin(v374), 0, math.cos(v374))), 10, 0.001)
				task.wait(0.001)
			end

			n8 += 50
			n9 += v359 / 2
			n10 += 1
			updateProgressGUI(n10 / v371 * 100)
		end

		updateProgressGUI(100)
		u355.Text = "✅ Exploration Complete!"
		u357.BackgroundColor3 = Color3.fromRGB(0, 255, 100)
		pcall(function()
			voidwareInternal.Functions.Alert("Successfully revealed all places on the map ✅")
		end)
		pcall(function()
			LocalPlayer.Character:PivotTo(handlers.Fire() + Vector3.new(0, 10, 0))
		end)
		task.delay(0.5, function()
			pcall(CleanExplorationUI)
		end)
	end)
end

local Fun = t9.Main:AddLeftGroupbox("Fun", "star")

Fun:AddButton("Reveal Map", function()
	local ok2 = pcall(function()
		ExploreMap()
	end)

	if ok2 then
		if Toggles.AutoTPTargets and Toggles.AutoTPTargets.Value then
			Toggles.AutoTPTargets:SetValue(false)
		end

		if Toggles.AutoCampfireToggle and Toggles.AutoCampfireToggle.Value then
			Toggles.AutoCampfireToggle:SetValue(false)
		end

		voidwareInternal.Functions.Alert("Successfully started the reveal map process ✅")
	else
		voidwareInternal.Functions.Alert("Failed to reveal all places on the map ❌ (most likely executor issue)")
	end
end, "Loops you in circle around the map to let everything load 🔥 \nMust upgrade the fire constantly or the map won't load!")
Fun:AddButton("Teleport All Trees", function()
	for _, child in pairs(game.workspace.Map.Foliage:GetChildren()) do
		if string.find(child.Name, "Small Tree") and child.PrimaryPart then
			child:PivotTo(LocalPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 1, 0))
		end
	end

	for _, child in pairs(game.workspace.Map.Landmarks:GetChildren()) do
		if string.find(child.Name, "Small Tree") and child.PrimaryPart then
			child:PivotTo(LocalPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 1, 0))
		end
	end
end, nil, nil, true)
Fun:AddButton("Teleport All BIG Trees", function()
	for _, child in pairs(game.workspace.Map.Foliage:GetChildren()) do
		if string.find(child.Name, "TreeBig") and child.ClassName == "Model" and child.PrimaryPart then
			child:PivotTo(LocalPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 1, 0))
		end
	end

	for _, child in pairs(game.workspace.Map.Landmarks:GetChildren()) do
		if string.find(child.Name, "TreeBig") and child.ClassName == "Model" and child.PrimaryPart then
			child:PivotTo(LocalPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 1, 0))
		end
	end
end, nil, nil, true)
Fun:AddButton("Teleport All Chests", function()
	for _, chest in pairs(voidwareInternal.Chests) do
		if string.find(chest.Name, "Chest") and chest.ClassName == "Model" then
			chest:PivotTo(LocalPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 1, 0))
		end
	end
end)
Fun:AddButton("Teleport All Children [BETA]", function()
	local children = game.workspace.Characters:GetChildren()
	local primaryPartCFrame = LocalPlayer.Character:GetPrimaryPartCFrame()
	local _, v392 = voidwareInternal.Functions.GetEquippedTool("Sack")
	local v393 = voidwareInternal.Functions.GetSack()

	if not (v392 == "Sack" and v393) then
		voidwareInternal.Functions.Alert("Please equip your sack before using this!")

		return
	end

	for _, child in pairs(children) do
		if string.find(child.Name, "Child") then
			pcall(function()
				child.PrimaryPart.Anchored = true
				LocalPlayer.Character:PivotTo(child:GetPrimaryPartCFrame() + Vector3.new(-10, 5, 0))
				voidwareInternal.Functions.SackItem(child, v393)
				LocalPlayer.Character:PivotTo(primaryPartCFrame)
			end)
		end
	end
end)
Fun:AddDropdown("TPCharacters", {
	Text = "Teleport Entities",
	Values = t19,
	Multi = true
})
Fun:AddButton("Teleport The Entities", function()
	local children = game.workspace.Characters:GetChildren()
	local t42 = {}

	if table.find(Options.TPCharacters.Value, "Alien") then
		for _, child in pairs(workspace.Items:GetChildren()) do
			table.insert(children, child)
		end
	end

	for _, child in pairs(children) do
		if string.find(child.Name, "Child") and table.find(Options.TPCharacters.Value, "Children") then
			pcall(function()
				child.PrimaryPart.Anchored = true
				child:PivotTo(game.Players.LocalPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 1, 0))
			end)
			t42[child.Name] = t42[child.Name] or 0

			local Name = child.Name

			t42[Name] += 1
		elseif table.find(Options.TPCharacters.Value, child.Name) and child.PrimaryPart then
			pcall(function()
				child.PrimaryPart.Anchored = true
				child:PivotTo(game.Players.LocalPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 1, 0))
			end)
			t42[child.Name] = t42[child.Name] or 0

			local Name = child.Name

			t42[Name] += 1
		end
	end

	for k, v in pairs(t42) do
		voidwareInternal.Functions.Alert("Brought " .. tostring(v) .. " " .. tostring(k) .. "!")
	end
end, nil, nil, true)
Fun:AddDropdown("FreezeCharacters", {
	Text = "Freeze the movement of something :3",
	Values = t19,
	Multi = true
})
Fun:AddButton("Freeze The Thingys", function()
	local children = game.workspace.Characters:GetChildren()
	local t43 = {}

	for _, child in pairs(children) do
		if string.find(child.Name, "Child") and table.find(Options.FreezeCharacters.Value, "Children") then
			pcall(function()
				child.PrimaryPart.Anchored = true
			end)
			t43[child.Name] = t43[child.Name] or 0

			local Name = child.Name

			t43[Name] += 1
		elseif table.find(Options.FreezeCharacters.Value, child.Name) and child.PrimaryPart then
			pcall(function()
				child.PrimaryPart.Anchored = true
			end)
			t43[child.Name] = t43[child.Name] or 0

			local Name = child.Name

			t43[Name] += 1
		end
	end

	for k, v in pairs(t43) do
		voidwareInternal.Functions.Alert("Freezed " .. tostring(v) .. " " .. tostring(k) .. "!")
	end
end)
Fun:AddButton("UnFreeze The Thingys", function()
	local children = game.workspace.Characters:GetChildren()
	local t44 = {}

	for _, child in pairs(children) do
		if string.find(child.Name, "Child") and table.find(Options.FreezeCharacters.Value, "Children") then
			pcall(function()
				child.PrimaryPart.Anchored = true
			end)
			t44[child.Name] = t44[child.Name] or 0

			local Name = child.Name

			t44[Name] += 1
		elseif table.find(Options.FreezeCharacters.Value, child.Name) and child.PrimaryPart then
			pcall(function()
				child.PrimaryPart.Anchored = true
			end)
			t44[child.Name] = t44[child.Name] or 0

			local Name = child.Name

			t44[Name] += 1
		end
	end

	for k, v in pairs(t44) do
		voidwareInternal.Functions.Alert("UnFreezed " .. tostring(v) .. " " .. tostring(k) .. "!")
	end
end)
splitIntoBatches = function(p194, p195)
	local t45 = {}
	local v423 = math.ceil(#p194 / p195)

	for i = 1, p195 do
		local t46 = {}

		for i2 = 1, v423 do
			local v427 = (i - 1) * v423 + i2

			if v427 <= #p194 then
				table.insert(t46, p194[v427])
			end
		end

		table.insert(t45, t46)
	end

	return t45
end
cleanupLogs = function()
	local t47 = {}

	for _, child in pairs(workspace.Items:GetChildren()) do
		if child.Name == "Log" and child.ClassName == "Model" and child.PrimaryPart ~= nil then
			table.insert(t47, child)
		end
	end

	local primaryPartCFrame = voidwareInternal.Functions.GetBringLocation()

	if not primaryPartCFrame then
		return
	end

	scrap = function(p196)
		local t48 = {
			workspace:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("CraftingBench"),
			p196
		}

		game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestScrapItem"):InvokeServer(unpack(t48))
	end
	fire = function(p197)
		local t49 = {
			workspace:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("MainFire"),
			p197
		}

		game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestBurnItem"):FireServer(unpack(t49))
	end

	if Options.BringSettingsLocation.Value == "Workbench" then
		primaryPartCFrame = workspace:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("CraftingBench"):GetPrimaryPartCFrame()
	elseif Options.BringSettingsLocation.Value == "Fire" then
		primaryPartCFrame = workspace:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("MainFire"):GetPrimaryPartCFrame()
	end

	processBatch = function(p198)
		for _, v in ipairs(p198) do
			if v then
				if v.Parent and v:IsDescendantOf(workspace) and v.PrimaryPart then
					RunService.Heartbeat:Wait()

					if voidwareInternal.Functions.RequestDrag(v2) then
						RunService.Heartbeat:Wait()
						v:PivotTo(primaryPartCFrame)
						RunService.Heartbeat:Wait()
						voidwareInternal.Functions.StopDrag(v)
						RunService.Heartbeat:Wait()

						if Options.BringSettingsLocation.Value == "Workbench" then
							scrap(v)
						elseif Options.BringSettingsLocation.Value == "Fire" then
							fire(v)
						end
					end
				end
			end
		end
	end

	local v437 = Options.LogCleanupBatches and Options.LogCleanupBatches.Value and tonumber(Options.LogCleanupBatches.Value)
	local v438 = splitIntoBatches(t47, v437 or 5)
	local t50 = {}

	for i, v in ipairs(v438) do
		t50[i] = coroutine.create(function()
			processBatch(v)
		end)
	end

	Options.BringSettingsLocation = Options.BringSettingsLocation or {
		Value = "Workbench"
	}

	if Options.BringSettingsLocation.Value == "Player" then
		Options.BringSettingsLocation:SetValue("Workbench")
		primaryPartCFrame = workspace:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("CraftingBench"):GetPrimaryPartCFrame()
	end

	voidwareInternal.Functions.Alert("Cleaning up " .. tostring(#t47) .. " logs to " .. tostring(Options.BringSettingsLocation.Value) .. "!", 5)

	for _, v in ipairs(t50) do
		coroutine.resume(v)
	end
end
getModelCenter = function(p199)
	local t51 = {}

	for _, descendant in pairs(p199:GetDescendants()) do
		if descendant:IsA("BasePart") then
			table.insert(t51, descendant)
		end
	end

	if #t51 == 0 then
		return nil
	end

	local vector32 = Vector3.new(0, 0, 0)

	for _, v in pairs(t51) do
		vector32 += v.Position
	end

	return vector32 / #t51
end

local TweenService2 = game:GetService("TweenService")
local t52 = {
	tweens = {},
	tweenstwo = {},
	Tween = function(p200, p201, p202, p203, p204)
		local tweens = p204 or p200.tweens

		if tweens[p201] then
			tweens[p201]:Cancel()
		end

		if p201.Parent then
			tweens[p201] = TweenService2:Create(p201, p202, p203)
			tweens[p201].Completed:Once(function()
				if tweens then
					tweens[p201] = nil
					tweens = nil
				end
			end)
			tweens[p201]:Play()
		else
			for k, v in p203, nil, nil do
				p201[k] = v
			end
		end
	end,
	Cancel = function(p205, p206)
		if p205.tweens[p206] then
			p205.tweens[p206]:Cancel()
			p205.tweens[p206] = nil
		end
	end
}

voidwareInternal.Temp.SaplingCache = {
	Saplings = {},
	LastUpdate = 0,
	CacheTimeout = 180,
	CurrentIndex = 1,
	CurrentRadius = 0
}
voidwareInternal.Functions.PlantSapling = function(p207, p208)
	local alecCircle = workspace.Map:WaitForChild("Campground"):WaitForChild("alecCircle")

	if not alecCircle then
		voidwareInternal.Functions.Alert("AlecCircle not found!", 5)

		return
	end

	if p208 ~= nil then
		if typeof(p208) == "Vector3" then
			plantPos = p208
		else
			p208 = nil
		end
	end

	local v456 = getModelCenter(alecCircle)

	if not v456 then
		voidwareInternal.Functions.Alert("AlecCircle has no parts to determine center!", 5)

		return
	end

	local v457 = shared.ISE_ACTIVE and voidwareInternal.Functions.ISEFunction ~= nil

	if v457 then
		p207 = {
			Parent = true,
			PrimaryPart = true,
			Name = "Sapling",
			ClassName = "Model"
		}
	end

	if not v457 and not p207 or not p207.Parent or not p207.PrimaryPart or p207.Name ~= "Sapling" or p207.ClassName ~= "Model" then
		voidwareInternal.Functions.Alert("Invalid sapling provided!", 5)

		return
	end

	local v458 = Options.InitialRadius and Options.InitialRadius.Value and tonumber(Options.InitialRadius.Value) or 130
	local v459 = Options.AngleIncrement and Options.AngleIncrement.Value and tonumber(Options.AngleIncrement.Value)
	local v460 = math.pi / (180 / (v459 or 2))
	local v461 = v458 + 100
	local t53 = {
		__index = task
	}
	local obj4 = setmetatable({
		wait = function()
		end
	}, t53)
	local CurrentIndex = voidwareInternal.Temp.SaplingCache.CurrentIndex
	local CurrentRadius = voidwareInternal.Temp.SaplingCache.CurrentRadius > 0 and voidwareInternal.Temp.SaplingCache.CurrentRadius or v458

	if v461 < CurrentRadius then
		voidwareInternal.Functions.Alert("Reached maximum radius for planting!", 5)

		return
	end

	local v466 = p208 and LocalPlayer.Character ~= nil and LocalPlayer.Character:FindFirstChild("Humanoid") and LocalPlayer.Character:FindFirstChild("Humanoid").Health > 0
	local n11, n12, n13, Position

	if v466 then
		Position = LocalPlayer.Character.HumanoidRootPart.Position
		n11 = 1
		n13 = 1
		n12 = 1
	else
		local v471 = CurrentIndex * v460

		n11 = v456.X + CurrentRadius * math.cos(v471)
		n12 = v456.Z + CurrentRadius * math.sin(v471)
		n13 = v456.Y + (Options.PlantHeight and Options.PlantHeight.Value and tonumber(Options.PlantHeight.Value) or 0)
		Position = Vector3.new(n11, n13, n12)
	end

	if p208 ~= nil then
		if type(p208) ~= "boolean" and type(p208) == "vector" then
			Position = p208
		end
	end

	if v457 then
		voidwareInternal.Functions.ISEFunction(Position)
	else
		game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack({
			p207,
			Position
		}))
	end

	warn(string.format("Planted sapling at (%.1f, %.1f, %.1f)", n11, n13, n12), 3)
	obj4.spawn(function()
		local Part = Instance.new("Part")

		Part.Shape = Enum.PartType.Ball
		Part.Size = Vector3.new(3, 3, 3)
		Part.Anchored = true
		Part.CanCollide = false
		Part.Material = Enum.Material.Neon
		Part.Color = Color3.fromRGB(0, 255, 0)
		Part.Transparency = 0.2
		Part.CFrame = CFrame.new(Position + Vector3.new(0, 2, 0))
		Part.Parent = workspace
		t52:Tween(Part, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			Transparency = 1
		})
		obj4.wait(1)

		if Part then
			Part:Destroy()
		end
	end)

	if not v466 then
		voidwareInternal.Temp.SaplingCache.CurrentIndex = CurrentIndex + 1

		local CurrentIndex2 = voidwareInternal.Temp.SaplingCache.CurrentIndex

		if math.floor(6.2831853071795862 / v460) <= CurrentIndex2 then
			voidwareInternal.Temp.SaplingCache.CurrentIndex = 1
			voidwareInternal.Temp.SaplingCache.CurrentRadius = CurrentRadius + 10
		end
	end

	obj4.wait(0.1)
end
voidwareInternal.Functions.PlantSaplingsSpiral = function(p209)
	local TweenService3 = game:GetService("TweenService")

	Options = Options or {}
	voidwareInternal.Temp = voidwareInternal.Temp or {}
	voidwareInternal.Temp.SaplingCache = voidwareInternal.Temp.SaplingCache or {
		Saplings = {},
		CurrentIndex = 1,
		CurrentRadius = 0,
		LastUpdate = 0,
		CacheTimeout = 6
	}

	local SaplingCache = voidwareInternal.Temp.SaplingCache
	local v476 = tonumber(Options.PlantLimit and Options.PlantLimit.Value or 250) or 250
	local Value = Options.PlantMethod and Options.PlantMethod.Value or "Circle"
	local alecCircle = workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("Campground") and workspace.Map.Campground:FindFirstChild("alecCircle")

	if not alecCircle then
		voidwareInternal.Functions.Alert("AlecCircle not found!", 5)

		return
	end

	getModelCenter = function(p210)
		if not p210 then
			return nil
		end

		local t54 = {}

		for _, descendant in pairs(p210:GetDescendants()) do
			if descendant:IsA("BasePart") then
				t54[#t54 + 1] = descendant
			end
		end

		if #t54 == 0 then
			return nil
		end

		local vector32 = Vector3.new(0, 0, 0)

		for _, v in pairs(t54) do
			vector32 += v.Position
		end

		return vector32 / #t54
	end

	local v485 = getModelCenter(alecCircle)

	if not v485 then
		voidwareInternal.Functions.Alert("AlecCircle has no parts to determine center!", 5)

		return
	end

	local v486 = shared and shared.ISE_ACTIVE and voidwareInternal.Functions and type(voidwareInternal.Functions.ISEFunction) == "function"
	local now = tick()

	if not v486 then
		if (SaplingCache.CacheTimeout or 6) <= now - SaplingCache.LastUpdate or #SaplingCache.Saplings == 0 then
			SaplingCache.Saplings = {}
			SaplingCache.CurrentIndex = 1
			SaplingCache.CurrentRadius = 0
			SaplingCache.LastUpdate = now

			local pairs_ = pairs
			local Items = workspace:WaitForChild("Items")

			for _, child in pairs_(Items:GetChildren()) do
				if child.Name == "Sapling" and child:IsA("Model") and child.PrimaryPart then
					table.insert(SaplingCache.Saplings, child)

					if v476 <= #SaplingCache.Saplings then
						voidwareInternal.Functions.Alert("Limit reached while gathering saplings; stopping collection.", 5)

						break
					end
				end
			end
		end
	end

	local Saplings = SaplingCache.Saplings

	if not (v486 or #Saplings ~= 0) then
		voidwareInternal.Functions.Alert("No saplings found to plant!", 5)

		return
	end

	local v493 = tonumber(Options.AngleIncrement and Options.AngleIncrement.Value or 2) or 2
	local v494 = math.rad(v493)
	local v495 = tonumber(Options.RadiusIncrementPerRevolution and Options.RadiusIncrementPerRevolution.Value or Options.RadiusIncrement and Options.RadiusIncrement.Value or 10) or 10
	local v496 = v495
	local v497 = tonumber(Options.InitialRadius and Options.InitialRadius.Value or 130) or 130
	local v498 = v497 + (tonumber(Options.MaxExtraRadius and Options.MaxExtraRadius.Value or 100) or 100)
	local v499 = tonumber(Options.DelayBetweenPlants and Options.DelayBetweenPlants.Value or 0.1) or 0.1
	local v500 = tonumber(Options.LoopDelay and Options.LoopDelay.Value or 0.05) or 0.05

	voidwareInternal.Functions.Alert("Planting " .. tostring(v486 and v476 or #Saplings) .. " saplings in " .. Value .. " pattern...", 5)

	if v486 and v476 < 300 then
		voidwareInternal.Functions.Alert("[INF SAPLINGS] Consider increasing PlantLimit for better spread.", 3)
	end

	local n14 = 0
	local t55 = {
		__index = task
	}
	local obj4 = setmetatable({
		wait = function()
		end
	}, t55)

	obj4.spawn(function()
		if Value == "Circle" then
			local currentIndex = SaplingCache.CurrentIndex and math.max(1, SaplingCache.CurrentIndex) or 1

			if not (SaplingCache.CurrentRadius and SaplingCache.CurrentRadius > 0 and SaplingCache.CurrentRadius) then
			end

			while not lib.Unloaded and (v486 and n14 < v476 or not v486 and #Saplings > 0) and not lib.Unloaded do
				local v505 = (currentIndex - 1) * v494
				local currentRadius = v497 + v505 / 6.2831853071795862 * v495

				if not (v498 < currentRadius) then
					local v507 = v485.X + math.cos(v505) * currentRadius
					local v508 = v485.Z + math.sin(v505) * currentRadius
					local vector32 = Vector3.new(v507, v485.Y + (Options.PlantHeight and tonumber(Options.PlantHeight.Value) or 0), v508)

					if v486 then
						pcall(function()
							voidwareInternal.Functions.PlantSapling(nil, vector32)
						end)
						n14 += 1
					else
						local v510 = table.remove(Saplings, 1)

						if v510 and v510.Parent and v510.PrimaryPart then
							pcall(function()
								voidwareInternal.Functions.PlantSapling(v510, vector32)
							end)
							n14 += 1
						end
					end

					obj4.spawn(function()
						local Part = Instance.new("Part")

						Part.Shape = Enum.PartType.Ball
						Part.Size = Vector3.new(2.2, 2.2, 2.2)
						Part.Anchored = true
						Part.CanCollide = false
						Part.Material = Enum.Material.Neon
						Part.Color = Color3.fromRGB(0, 255, 0)
						Part.Transparency = 0.25
						Part.CFrame = CFrame.new(vector32 + Vector3.new(0, 1.5, 0))
						Part.Parent = workspace

						local tweenInfo = TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
						local t56 = {
							Transparency = 1
						}

						pcall(function()
							local tween = TweenService3:Create(Part, tweenInfo, t56)

							tween:Play()
							tween.Completed:Wait()
						end)

						if Part and Part.Parent then
							Part:Destroy()
						end
					end)
					obj4.wait(v499)

					if not v486 then
						if #Saplings == 0 and tick() - SaplingCache.LastUpdate < SaplingCache.CacheTimeout then
							for _, child in pairs(workspace.Items:GetChildren()) do
								if child.Name == "Sapling" and child:IsA("Model") and child.PrimaryPart then
									table.insert(Saplings, child)

									if not (v476 <= #Saplings) then
										continue
									end
								else
									continue
								end

								break
							end
						end
					end

					currentIndex += 1
					SaplingCache.CurrentIndex = currentIndex
					SaplingCache.CurrentRadius = currentRadius

					if (not v486 or not (v476 <= n14)) and (v486 or #Saplings ~= 0) then
						obj4.wait(v500)

						continue
					end
				end

				break
			end
		elseif Value == "Square" then
			local v517 = v497

			while v517 <= v498 and not lib.Unloaded and (v486 and n14 < v476 or not v486 and #Saplings > 0) do
				local v518 = v517 * 2
				local v519 = math.max(2, math.floor(v518 / (v497 * (math.pi / (180 / v493)))))

				doPlant = function(p211)
					n14 += 1

					if v486 then
						pcall(function()
							voidwareInternal.Functions.PlantSapling(sapling, p211)
						end)
					else
						local v520 = table.remove(Saplings, 1)

						if v520 and v520.Parent and v520.PrimaryPart then
							pcall(function()
								voidwareInternal.Functions.PlantSapling(v520, p211)
							end)
						end
					end

					obj4.spawn(function()
						local Part = Instance.new("Part")

						Part.Shape = Enum.PartType.Ball
						Part.Size = Vector3.new(2.2, 2.2, 2.2)
						Part.Anchored = true
						Part.CanCollide = false
						Part.Material = Enum.Material.Neon
						Part.Color = Color3.fromRGB(0, 255, 0)
						Part.Transparency = 0.25
						Part.CFrame = CFrame.new(p211 + Vector3.new(0, 1.5, 0))
						Part.Parent = workspace

						local tweenInfo = TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
						local t57 = {
							Transparency = 1
						}

						pcall(function()
							local tween = TweenService3:Create(Part, tweenInfo, t57)

							tween:Play()
							tween.Completed:Wait()
						end)

						if Part and Part.Parent then
							Part:Destroy()
						end
					end)
				end

				for i = 0, v519 do
					if not lib.Unloaded and (v486 or #Saplings ~= 0) then
						local v526 = v485.X - v517 + i / math.max(1, v519) * v518
						local v527 = v485.Z - v517

						doPlant(Vector3.new(v526, v485.Y + (Options.PlantHeight and tonumber(Options.PlantHeight.Value) or 0), v527))
						obj4.wait(v499)

						if not v486 then
							continue
						elseif not (v476 <= n14) then
							continue
						end
					end

					break
				end

				if (not v486 or not (v476 <= n14)) and (v486 or #Saplings ~= 0) then
					for i = 1, v519 - 1 do
						if not lib.Unloaded and (v486 or #Saplings ~= 0) then
							local v529 = v485.Z - v517 + i / math.max(1, v519) * v518

							doPlant(Vector3.new(v485.X + v517, v485.Y + (Options.PlantHeight and tonumber(Options.PlantHeight.Value) or 0), v529))
							obj4.wait(v499)

							if not v486 or not (v476 <= n14) then
								continue
							end
						end

						break
					end

					if (not v486 or not (v476 <= n14)) and (v486 or #Saplings ~= 0) then
						for i = v519, 0, -1 do
							if not lib.Unloaded and (v486 or #Saplings ~= 0) then
								local v531 = v485.X - v517 + (v519 - i) / math.max(1, v519) * v518
								local v532 = v485.Z + v517

								doPlant(Vector3.new(v531, v485.Y + (Options.PlantHeight and tonumber(Options.PlantHeight.Value) or 0), v532))
								obj4.wait(v499)

								if not v486 or not (v476 <= n14) then
									continue
								end
							end

							break
						end

						if (not v486 or not (v476 <= n14)) and (v486 or #Saplings ~= 0) then
							for i = v519 - 1, 1, -1 do
								if not lib.Unloaded and (v486 or #Saplings ~= 0) then
									local v534 = v485.Z - v517 + (v519 - i) / math.max(1, v519) * v518

									doPlant(Vector3.new(v485.X - v517, v485.Y + (Options.PlantHeight and tonumber(Options.PlantHeight.Value) or 0), v534))
									obj4.wait(v499)

									if not v486 or not (v476 <= n14) then
										continue
									end
								end

								break
							end

							if not v486 and #Saplings == 0 and tick() - SaplingCache.LastUpdate < SaplingCache.CacheTimeout then
								for _, child in pairs(workspace.Items:GetChildren()) do
									if child.Name == "Sapling" and child:IsA("Model") and child.PrimaryPart then
										table.insert(Saplings, child)

										if not (v476 <= #Saplings) then
											continue
										end
									else
										continue
									end

									break
								end
							end

							v517 += v496
							obj4.wait(v500)

							continue
						end
					end
				end

				break
			end
		elseif Value == "One Place" then
			while not lib.Unloaded and (v486 and n14 < v476 or not v486 and #Saplings > 0) do
				n14 += 1

				local Position = LocalPlayer and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") and LocalPlayer.Character.HumanoidRootPart.Position or p209

				if v486 then
					pcall(function()
						voidwareInternal.Functions.PlantSapling(nil, Position)
					end)
				else
					local v538 = table.remove(Saplings, 1)

					if v538 and v538.Parent and v538.PrimaryPart then
						pcall(function()
							voidwareInternal.Functions.PlantSapling(v538, Position)
						end)
					end
				end

				obj4.wait(v499)
			end
		else
			voidwareInternal.Functions.Alert("Unknown planting method: " .. tostring(Value), 5)
		end

		if v486 and v476 <= n14 then
			voidwareInternal.Functions.Alert("[INF Saplings] Planting limit reached (" .. tostring(v476) .. ")", 5)
		elseif v486 or #Saplings ~= 0 then
			voidwareInternal.Functions.Alert("Planting finished. Planted: " .. tostring(n14), 4)
		else
			voidwareInternal.Functions.Alert("No more saplings to plant!", 5)
		end
	end)
end

local u539

PickupFlowers = function(p212)
	pickup = function(p213)
		return t27.CheckCollectCurrency(p213)
	end

	local primaryPartCFrame = LocalPlayer.Character:GetPrimaryPartCFrame()
	local u541 = true

	voidwareInternal.Functions.ToggleNoclip(false)

	local v542 = voidwareInternal.Functions.CreateStopButton(function(p214)
		u541 = false

		if p214 and p212 ~= nil then
			if Toggles[p212] ~= nil then
				p212 = Toggles[p212]
				p212:SetValue(false)
			end
		end
	end)

	u539 = function()
		u541 = false
		v542:Clean()
		voidwareInternal.Functions.ToggleNoclip(false)
		LocalPlayer.Character:PivotTo(primaryPartCFrame + Vector3.new(0, 5, 0))
		u539 = nil
	end

	for _, flower in pairs(voidwareInternal.Flowers) do
		if not u541 then
			break
		end

		if flower.PrimaryPart then
			LocalPlayer.Character:PivotTo(flower:GetPrimaryPartCFrame())
			pickup(flower)
		end
	end

	v542:Clean()
	voidwareInternal.Functions.ToggleNoclip(false)
	LocalPlayer.Character:PivotTo(primaryPartCFrame + Vector3.new(0, 5, 0))
	u539 = nil
end

local u545

CollectGoldStacks = function(p215)
	pickup = function(p216)
		return t27.CheckCollectCurrency(p216)
	end

	local primaryPartCFrame = LocalPlayer.Character:GetPrimaryPartCFrame()

	voidwareInternal.Functions.ToggleNoclip(false)

	local v547 = voidwareInternal.Functions.CreateStopButton(function(p217)
		if p217 then
			if p215 ~= nil and Toggles[p215] ~= nil then
				p215 = Toggles[p215]
				p215:SetValue(false)
			end
		end
	end)

	u545 = function()
		v547:Clean()
		voidwareInternal.Functions.ToggleNoclip(false)
		LocalPlayer.Character:PivotTo(primaryPartCFrame + Vector3.new(0, 5, 0))
		u545 = nil
	end

	for _, coinStack in pairs(voidwareInternal.CoinStacks) do
		if coinStack.PrimaryPart then
			LocalPlayer.Character:PivotTo(coinStack:GetPrimaryPartCFrame())
			pickup(coinStack)
		end
	end

	v547:Clean()
	voidwareInternal.Functions.ToggleNoclip(false)
	LocalPlayer.Character:PivotTo(primaryPartCFrame + Vector3.new(0, 5, 0))
	u545 = nil
end
createCustomSignal = function(p218, p219)
	local v550 = p218 or "Unknown"
	local v551 = p219 or 0

	return {
		__conns = {},
		__args = true,
		__delay = v551,
		__lastFire = nil,
		Connect = function(p220, p221)
			if lib.Unloaded then
				return
			end

			assert(p221 ~= nil and type(p221) == "function", "req not met")
			table.insert(p220.__conns, p221)

			return p220
		end,
		Fire = function(p222, p223, p224)
			if lib.Unloaded then
				return
			end

			if not p222.__conns then
				return
			end

			if not p222.__args then
				p224 = p223
			end

			local __delay = p222.__delay

			if not p224 then
				if p222.__lastFire ~= nil and tick() - p222.__lastFire < __delay then
					if shared.VoidDev and shared.VoidwareNetworkingDebug then
						local warn_ = warn
						local v554 = ("[Events]: Fire dropped for %*!"):format(tostring(v550))

						warn_(v554)
					end

					return
				end
			end

			p222.__lastFire = tick()

			if #p222.__conns < 1 and shared.VoidDev then
				local warn_ = warn
				local v556 = ("[Events]: Fired with no conns for %*!"):format(tostring(v550))

				warn_(v556)
			end

			for _, v in p222.__conns, nil, nil do
				pcall(v, p223)
			end

			return p222
		end,
		SetCooldown = function(p225, p226)
			p225.__delay = p226

			return p225
		end,
		ArgCheck = function(p227, p228)
			if p228 == nil then
				p228 = not p227.__args
			end

			p227.__args = p228

			return p227
		end
	}
end
mprint = function(p229, p230, p231)
	local v559 = p230 or 0
	local v560 = p231 or {}

	if v560[p229] then
		print(string.rep(" ", v559) .. "<Cyclic Reference>")

		return
	end

	v560[p229] = true

	for k, v in pairs(p229) do
		local v563 = string.rep(" ", v559)

		if type(v) == "table" then
			print(v563 .. tostring(k) .. " = {")
			mprint(v, v559 + 4, v560)
			print(v563 .. "}")
		else
			print(v563 .. tostring(k) .. " = " .. tostring(v))
		end
	end

	local v564 = getmetatable(p229)

	if v564 then
		print(string.rep(" ", v559) .. "Metatable:")

		if type(v564) == "table" then
			for k, v in pairs(v564) do
				local v567 = string.rep(" ", v559 + 4)

				if type(v) == "function" then
					print(v567 .. tostring(k) .. " = <function>")
				elseif type(v) == "table" then
					print(v567 .. tostring(k) .. " = {")
					mprint(v, v559 + 8, v560)
					print(v567 .. "}")
				else
					print(v567 .. tostring(k) .. " = " .. tostring(v))
				end
			end
		else
			print(string.rep(" ", v559) .. "Metatable is not a table: " .. tostring(v564))
		end
	end
end

local u568 = false
local t58 = {
	InventoryChanged = 0.1
}

voidwareInternal.Events = setmetatable({}, {
	__index = function(p232, p233, p234)
		p232[p233] = createCustomSignal(p233, p234 or t58[tostring(p233)])

		return p232[p233]
	end
})

do
	local v570 = t9.Main:AddLeftGroupbox("Infintie Saplings", "sprout")
	local t59
	local iseActive = false

	checkSapling = function(p235, p236)
		if not u568 then
			return
		end

		shared.ISE_ACTIVE = iseActive

		if not p236 and iseActive then
			return
		end

		if p235.Name ~= "Sapling" or p235.ClassName ~= "Model" then
			return
		end

		if not t59 then
			voidwareInternal.Functions.Alert("You can now place as many saplings as you want with the \n Plant Stuff menu!", 3)
		end

		t59 = { p235 }
		iseActive = true
		shared.ISE_ACTIVE = iseActive
		game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(p235, LocalPlayer.Character.HumanoidRootPart.Position + Vector3.new(0, 100, 0))

		return true
	end
	lib:GiveSignal(workspace.Items.ChildAdded:Connect(checkSapling))
	v570:AddToggle("INFSaplings", {
		Text = "Infinite Saplings Exploit!",
		Default = false
	}):OnChanged(function(p237)
		if p237 then
			if not u568 then
				voidwareInternal.Functions.Alert(s1, 3)
				pcall(function()
					setclipboard("https://voidware.mysellauth.com")
				end)
				Toggles.InfiniteSaplings:SetValue(false)

				return
			end

			for _, v in workspace.Items:GetChildren() do
				if checkSapling(v) then
					break
				end
			end

			if iseActive then
				voidwareInternal.Functions.Alert("You can now place as many saplings as you want with the \n Plant Stuff menu!", 3)
			else
				voidwareInternal.Functions.Alert("Break 1 tree for this to work!", 10)
			end

			voidwareInternal.Functions.ISEFunction = function(p238)
				if iseActive then
					game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(t59[1], p238)
				end
			end
		end
	end)

	local thread2

	v570:AddToggle("StartSpamPlanting", {
		Text = "Spam Plant",
		Default = false
	}):OnChanged(function(p239)
		if p239 then
			if not Toggles.INFSaplings or not Toggles.INFSaplings.Value then
				voidwareInternal.Functions.Alert("The INF Saplings Exploit needs to be toggled on before this!", 3)
				Toggles.StartSpamPlanting:SetValue(false)

				return
			end

			for _, v in workspace.Items:GetChildren() do
				if checkSapling(v, true) then
					break
				end
			end

			thread2 = task.spawn(function()
				while true do
					task.wait(0.01)

					if LocalPlayer.Character ~= nil then
						if LocalPlayer.Character:FindFirstChild("HumanoidRootPart") == nil then
							break
						end

						if LocalPlayer.Character:FindFirstChild("Humanoid") == nil then
							break
						end

						if not (LocalPlayer.Character:FindFirstChild("Humanoid").Health > 0) then
							break
						end

						voidwareInternal.Functions.ISEFunction(LocalPlayer.Character.HumanoidRootPart.Position + Vector3.new(0, 1, 0))

						if lib.Unloaded then
							return
						end

						if not Toggles.INFSaplings.Value or not Toggles.StartSpamPlanting.Value then
							return
						end

						continue
					end

					break
				end
			end)
		else
			pcall(function()
				task.cancel(thread2)
			end)
			thread2 = nil
		end
	end)
	v570:AddButton("Restart Exploit", function()
		if not Toggles.INFSaplings or not Toggles.INFSaplings.Value then
			voidwareInternal.Functions.Alert("The INF Saplings Exploit needs to be toggled on before this!", 3)

			return
		end

		for _, v in workspace.Items:GetChildren() do
			if checkSapling(v, true) then
				break
			end
		end
	end, "This fixes most bugs in case the inf saplings bugs out :D")
end

local Auto = t9.Main:AddLeftGroupbox("Auto", "refresh-cw")

Auto:AddButton("Pickup All Flowers", function()
	PickupFlowers()
end)
Auto:AddButton("Collect All Gold Stacks", function()
	CollectGoldStacks()
end)
voidwareInternal.Functions.ClaimAllGoldStacks = CollectGoldStacks
voidwareInternal.Functions.CreateCustomDropdown = function(p240, p241, p242, p243)
	if not p242.Multi then
		return p240:AddDropdown(p241, p242)
	end

	if type(p242.Values) == "function" then
		warn("Forgot to execute the function for values in " .. tostring(p241) .. "?")
		p242.Values = p242.Values()
	end

	if p243 ~= nil and type(p243) ~= "function" then
		local warn_ = warn
		local v582 = ("resMiddleware can only be function got %* for %*}!"):format(tostring(type(p243)), tostring(p241))

		warn_(v582)
		p243 = nil
	end

	local function v583(p244)
		if p243 then
			p244 = p243(p244)
		end

		Options[p241] = p244
	end

	Options[p241] = {
		Value = {}
	}

	local v584 = table.clone(p242.Values)

	p242.Values = { {
		Title = "All",
		Icon = "circle-check"
	} }

	for _, v in v584, nil, nil do
		table.insert(p242.Values, v)
	end

	if p242.Default and p242.Default == "ALL_OPTIONS" then
		p242.Default = v584
	end

	local v587 = p240:AddDropdown(p241 .. "_CUSTOM", {
		Text = p242.Text,
		Values = p242.Values,
		Multi = p242.Multi,
		Default = p242.Default
	})

	if p242.Default then
		v583({
			Value = p242.Default
		})
	end

	local t60 = {}

	v587:OnChanged(function(p245)
		local v589 = false

		for _, v in p245, nil, nil do
			if type(v) == "table" then
				v589 = true
				v583({
					Value = v584
				})

				break
			end

			v583({
				Value = p245
			})
		end

		if v589 then
			if not t60 or #t60 < #p245 then
				voidwareInternal.Functions.Alert("All items successfully selected in " .. tostring(p242.Text) .. " dropdown!", 1.5)
			end

			t60 = p245
		else
			t60 = {}
		end
	end)

	return v587
end

local t61 = {
	CROCKPOT_FUNCTION = function()
		print("crockpot old func :c")
	end,
	CLEANUP_BIG_TREES = function()
		print("cleanup big trees old func :c")
	end,
	FIND_NEARBY_TREES = function()
		print("find nearby trees old func :c")
	end,
	DAMAGE_CHARACTER = function()
		print("damage character old func :c")
	end
}

do
	local v593 = t9.Main:AddRightGroupbox("Auto Stun", "flashlight")

	v593:AddSlider("AutoStunRange", {
		Text = "Range",
		Default = 50,
		Min = 1,
		Max = 300,
		Rounding = 1
	})
	voidwareInternal.Functions.CreateCustomDropdown(v593, "AutoStunChoiceDropdown", {
		Text = "Monster Choice",
		Values = t22,
		Multi = true,
		Default = "ALL_OPTIONS"
	})

	local thread2

	v593:AddToggle("AutoStunToggle", {
		Text = "Enable",
		Default = false
	}):OnChanged(function(p246)
		if thread2 ~= nil then
			pcall(function()
				task.cancel(thread2)
			end)
			thread2 = nil
		end

		if p246 then
			task.wait()
			thread2 = task.spawn(function()
				repeat
					task.wait(0.5)
					voidwareInternal.Functions.StunFunction()
				until lib.Unloaded or not Toggles.AutoStunToggle.Value
			end)
		end
	end)
	v593:AddButton("Bring Flashlights", function()
		voidwareInternal.Functions.BringItems("AutoStunBring", {
			"Old Flashlight",
			"Strong Flashlight"
		}, nil, nil, nil, LocalPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))
	end)
end

do
	local v595 = t9.Main:AddLeftGroupbox("Auto Crock Pot", "cooking-pot")

	v595:AddDropdown("CrockPotFoodDropdown", {
		Text = "Food Choice",
		Values = {
			"Carrot",
			"Apple",
			"Cake",
			"Mackerel",
			"Ribs"
		},
		Multi = true,
		Default = {
			"Carrot",
			"Apple",
			"Cake"
		}
	})

	local v596 = t10.new()
	local t62 = {
		Cooking = false,
		Done = false,
		Ingredients = false,
		Pot = workspace:WaitForChild("Structures"):FindFirstChild("Crock Pot")
	}

	initAttribute = function(p247, p248, p249, p250)
		if p247:GetAttribute(p248) ~= nil then
			t62[p249] = p250 ~= nil and p250(p247:GetAttribute(p248)) or p247:GetAttribute(p248)
		end

		v596:Add(p247:GetAttributeChangedSignal(p248):Connect(function()
			local v598 = p249
			local v599 = p250 ~= nil

			v599 = v599 and p250(p247:GetAttribute(p248))
			t62[v598] = v599 or p247:GetAttribute(p248)

			local v600 = t62[p249]

			warn("[STATUS CHANGED | " .. tostring(p249) .. "]: " .. tostring(v600) .. " (type: " .. tostring(type(v600)) .. ")")
		end))
	end
	initStatus = function(p251)
		v596:Clean()
		t62.Pot = p251
		initAttribute(p251, "CanTake", "Done")
		initAttribute(p251, "Cooking", "Cooking")
		initAttribute(p251, "Ingredients", "Ingredients", function(p252)
			return tonumber(p252)
		end)
		warn("[STATUS INIT FOR CROCK POT]")

		for k, v in pairs(t62) do
			warn("[STATUS | " .. tostring(k) .. "]: " .. tostring(v) .. " (type: " .. tostring(type(v)) .. ")")
		end
	end

	if t62.Pot then
		initStatus(t62.Pot)
	end

	lib:GiveSignal(workspace:WaitForChild("Structures").ChildAdded:Connect(function(W)if W.Name=="C\zr\111\u{063}k\u{0020}Pot"and W:IsA("Mod\x65\l")then initStatus(W);end;end))

	local function crockpotFunction()
		if shared.VoidDev then
			print("crockpot func", t62.Pot)
		end

		if t62.Pot then
			voidwareInternal.Functions.BringItems(nil, Options.CrockPotFoodDropdown.Value, nil, nil, nil, CFrame.new(t62.Pot.TouchZone.Position))

			return
		end

		if not nodebug then
			voidwareInternal.Functions.Alert("Crock Pot not found", 3)
		end
	end

	t61.CROCKPOT_FUNCTION = crockpotFunction
	v595:AddButton("Bring Food To Cook Pot", crockpotFunction)
end

local cleanup_

do
	local v605 = t9.Main:AddRightGroupbox("Auto Campfire", "fire-extinguisher")

	v605:AddDropdown("BringFuelDropdown2", {
		Text = "Fuel Type",
		Values = t15,
		Multi = true,
		Default = {
			"Coal",
			"Biofuel",
			"Oil Barrel",
			"Fuel Canister"
		}
	})
	v605:AddToggle("AutoCampfireToggle", {
		Text = "Auto Fill Campfire",
		Default = false
	})
	v605:AddSlider("AutoCampfireSlider", {
		Text = "Start Fueling when (Fire HP)",
		Default = 50,
		Min = 1,
		Max = 100,
		Rounding = 1
	})

	local thread2

	v605:AddToggle("AutoScrapLogsToggle", {
		Text = "Auto Scrap Logs",
		Default = false
	}):OnChanged(function(p253)
		if p253 then
			thread2 = task.spawn(function()
				while true do
					task.wait(1)
					;(function()
						local W = {}

						if not voidwareInternal["Log"] then
							warn("Not found: " .. tostring("Log"))

							return
						end

						for v, v in pairs(voidwareInternal["Log"]) do
							if v and v.Parent and v:IsDescendantOf(workspace) and v.PrimaryPart then
								table.insert(W, v)
							end
						end

						if #W > 0 then
							voidwareInternal.Functions.BringItems("AutoScrapLogs", { "Log" }, nil, nil, function()
							end, handlers.Workbench())
						end
					end)()

					if lib.Unloaded then
						break
					elseif not Toggles.AutoScrapLogsToggle.Value then
						break
					end
				end
			end)
		else
			pcall(function()
				task.cancel(thread2)
			end)
			thread2 = nil
		end
	end)

	local thread3

	v605:AddToggle("AutoScrapGearsToggle", {
		Text = "Auto Scrap Gears",
		Default = false
	}):OnChanged(function(p254)
		if p254 then
			thread3 = task.spawn(function()
				while true do
					task.wait(1)
					;(function()
						local W = {}

						for M, M in t14 do
							if not voidwareInternal[M] then
								warn("Not found: " .. tostring(M))

								continue
							end

							for p, p in pairs(voidwareInternal[M]) do
								if p and p.Parent and p:IsDescendantOf(workspace) and p.PrimaryPart then
									table.insert(W, p)
								end
							end
						end

						if #W > 0 then
							voidwareInternal.Functions.BringItems("AutoScrapGears", t14, nil, nil, function()
							end, handlers.Workbench())
						end
					end)()

					if lib.Unloaded then
						break
					elseif not Toggles.AutoScrapGearsToggle.Value then
						break
					end
				end
			end)
		else
			if thread3 then
				pcall(function()
					task.cancel(thread3)
				end)
			end

			thread3 = nil
		end
	end)
end

do
	local function u616()
	end

	local u617 = false

	Toggles.AutoCampfireToggle:OnChanged(function(p255)
		if p255 then
			if Options.BringSettingsLocation and Options.BringSettingsLocation.Value ~= "Fire" then
				Options.BringSettingsLocation:SetValue("Fire")
			end

			u617 = true
			task.spawn(function()
				repeat
					task.wait(1)

					if not Toggles.AutoCampfireToggle.Value or lib.Unloaded then
						return
					end

					task.spawn(function()
						local v618 = voidwareInternal.Functions.GetFireStatus()

						if cleanup_ and u616 then
							if (Options.AutoCampfireSlider and Options.AutoCampfireSlider.Value and tonumber(Options.AutoCampfireSlider.Value) or 50) <= v618 then
								pcall(u616)
							end

							return
						end

						if shared.FireTesting then
							print("CurrentFire: " .. tostring(v618) .. " | Target: " .. tostring(Options.AutoCampfireSlider and Options.AutoCampfireSlider.Value and tonumber(Options.AutoCampfireSlider.Value) or 50))
						end

						if v618 < (Options.AutoCampfireSlider and Options.AutoCampfireSlider.Value and tonumber(Options.AutoCampfireSlider.Value) or 50) then
							u616 = voidwareInternal.Functions.BringItems("Fuel", Options.BringFuelDropdown2.Value, nil, true, function()
								u617 = false
							end)
						end
					end)
				until not Toggles.AutoCampfireToggle.Value or lib.Unloaded or not u617

				if not u617 and Toggles.AutoCampfireToggle.Value then
					Toggles.AutoCampfireToggle:SetValue(false)
				end
			end)
		else
			pcall(u616)
		end
	end)
end

voidwareInternal.Functions.InitiateAutoCollect = function(p256, p257, p258)
	pickup = function(p259)
		return t27.CheckCollectCurrency(p259)
	end

	local connection = p257.ChildAdded:Connect(function(child)
		if not p258(child) then
			return
		end

		local Character = LocalPlayer.Character

		if not Character or not Character.PrimaryPart then
			return
		end

		local primaryPartCFrame = Character:GetPrimaryPartCFrame()

		Character:PivotTo(child:GetPrimaryPartCFrame())

		local ok2, result = pcall(pickup, child)

		Character:PivotTo(primaryPartCFrame)

		if not ok2 then
			warn("Error collecting " .. p256 .. ": " .. tostring(result))
		end
	end)

	collectInitial = function()
		local t63 = {}

		for _, descendant in pairs(p257:GetDescendants()) do
			if p258(descendant) then
				table.insert(t63, descendant)
			end
		end

		if #t63 > 0 then
			voidwareInternal.Functions.Alert("Collecting " .. #t63 .. " " .. p256 .. tostring(#t63 > 1 and "s" or ""))

			local Character = LocalPlayer.Character

			if not Character or not Character.PrimaryPart then
				return
			end

			local primaryPartCFrame = Character:GetPrimaryPartCFrame()

			for _, v in pairs(t63) do
				if p256 == "Flower" and (not Toggles.AutoCollectFlowers or not Toggles.AutoCollectFlowers.Value) or p256 == "Coin Stack" and (not Toggles.AutoCollectGoldStacks or not Toggles.AutoCollectGoldStacks.Value) then
					break
				end

				if v.Parent then
					if v.PrimaryPart then
						Character:PivotTo(v:GetPrimaryPartCFrame())

						local ok2, result = pcall(pickup, v)

						if not ok2 then
							warn("Error collecting " .. p256 .. ": " .. tostring(result))
						end

						task.wait(0.1)
					end
				end
			end

			Character:PivotTo(primaryPartCFrame)
		end
	end
	task.spawn(collectInitial)

	local function v633()
		if connection then
			connection:Disconnect()
			connection = nil
		end
	end

	return v633
end

local function v634()
end
local function v635()
end
local function v636()
end

do
	local function u637()
	end

	local Players2 = game:GetService("Players")
	local RunService2 = game:GetService("RunService")
	local ReplicatedStorage2 = game:GetService("ReplicatedStorage")
	local Workspace_ = game:GetService("Workspace")
	local LocalPlayer2 = Players2.LocalPlayer
	local RemoteEvents2 = ReplicatedStorage2:WaitForChild("RemoteEvents")
	local ScriptAutoItemHandler_ = ScriptAutoItemHandler or {}

	ScriptAutoItemHandler_.Functions = ScriptAutoItemHandler_.Functions or {}
	ScriptAutoItemHandler_.Store = {
		Wood = 0,
		Gems = 0,
		Scraps = 0
	}
	ScriptAutoItemHandler_.Functions.Alert = function()
	end
	ScriptAutoItemHandler_.Functions.GetBringLocation = function()
		if LocalPlayer2.Character and LocalPlayer2.Character.PrimaryPart then
			return LocalPlayer2.Character.PrimaryPart.CFrame
		end

		return nil
	end
	ScriptAutoItemHandler_.Functions.BringItems = function(p260, p261, p262, p263, p264, p265)
		if not p261 or #p261 == 0 then
			ScriptAutoItemHandler_.Functions.Alert("No items to bring for category " .. tostring(p260))

			return
		end

		local v645 = p265 or ScriptAutoItemHandler_.Functions.GetBringLocation()

		if v645 then
			task.spawn(function()
				for _, v in ipairs(p261) do
					if shared.VoidDev then
						local warn_ = warn
						local v649 = ("Bringing Item: %* | Category: %* | Fuel: %*"):format(tostring(v), tostring(p260), tostring(p263))

						warn_(v649)
					end

					if v and v:IsDescendantOf(Workspace_) and v.PrimaryPart then
						pcall(function()
							RemoteEvents2:WaitForChild("RequestStartDraggingItem"):FireServer(v)
							v:PivotTo(v645)
							RunService2.Heartbeat:Wait()
						end)
						task.wait(0.05)
					end
				end
			end)

			return
		end

		ScriptAutoItemHandler_.Functions.Alert("Failed to get bring location")
	end

	local vector32 = Vector3.new(0, 20, 0)
	local t64 = {
		Fire = function()
			return Workspace_:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("MainFire"):GetPrimaryPartCFrame() + vector32
		end,
		Workbench = function()
			return Workspace_:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("CraftingBench"):GetPrimaryPartCFrame() + vector32
		end
	}

	isLog = function(p266)
		return p266:IsA("Model") and p266.PrimaryPart and p266.Name:lower():find("log") and true
	end
	isFuel = function(p267)
		if not p267:IsA("Model") or not p267.PrimaryPart then
			return false
		end

		if isLog(p267) then
			return false
		end

		local attribute = p267:GetAttribute("BurnFuel")

		if attribute == nil then
			return false
		end

		return tonumber(attribute) ~= nil
	end
	isScrap = function(p268)
		if not p268:IsA("Model") or not p268.PrimaryPart then
			return false
		end

		if isLog(p268) then
			return true
		end

		if table.find(t14, tostring(p268)) then
			return true
		end

		local attribute = p268:GetAttribute("Scrappable")

		if attribute == nil then
			return false
		end

		return tonumber(attribute) ~= nil
	end
	shouldIgnore = function(p269)
		if not p269.Name then
			return false
		end

		local v654 = p269.Name:lower()

		return v654:find("sapling") or v654:find("sampling")
	end
	hookItemCount = function(p270, p271)
		ScriptAutoItemHandler_.Store[p271] = p270.Text ~= nil and tonumber(p270.Text) or 0
		lib:GiveSignal(p270:GetPropertyChangedSignal("Text"):Connect(function()
			local Store = ScriptAutoItemHandler_.Store
			local v656 = p271
			local v657 = p270.Text ~= nil and tonumber(p270.Text)

			Store[v656] = v657 or 0
		end))
	end
	handlePcall = function(p272, p273, p274)
		local v658 = p274 or ""

		if not p272 then
			warn(debug.traceback("[" .. tostring(v658) .. "] Pcall Error: " .. tostring(p273)))
		end
	end
	task.spawn(function()
		handlePcall(pcall(function()
			local Materials = LocalPlayer2:WaitForChild("PlayerGui"):WaitForChild("Interface"):WaitForChild("CraftingTable"):WaitForChild("Materials")

			handlePcall(pcall(hookItemCount, Materials:WaitForChild("GemAmount"), "Gems"), "GemItemCountHook")
			handlePcall(pcall(hookItemCount, Materials:WaitForChild("WoodAmount"), "Wood"), "WoodItemCountHook")
			handlePcall(pcall(hookItemCount, Materials:WaitForChild("ScrapAmount"), "Scraps"), "ScrapsItemCountHook")
		end), "CoreItemCountHook")
	end)

	local Items = Workspace_:WaitForChild("Items")
	local t65 = {}

	local function v662()
		for _, v in ipairs(t65) do
			v:Disconnect()
		end

		table.clear(t65)
	end

	processItem = function(p275)
		if p275 then
			if p275.Parent then
				if shouldIgnore(p275) then
					return
				end

				pcall(function()
					p275.ModelStreamingMode = Enum.ModelStreamingMode.Persistent
				end)

				local t66 = {}
				local t67 = {}
				local t68 = {}

				if not isFuel(p275) then
					if isScrap(p275) then
						table.insert(t68, p275)
					end
				elseif isLog(p275) then
					table.insert(t67, p275)
				else
					table.insert(t66, p275)
				end

				if #t66 + #t67 + #t68 == 0 then
					return
				end

				if shared.VoidDev then
					local print_ = print
					local s3 = "Processing Item: %* | Type: %*"
					local format = ("Processing Item: %* | Type: %*").format
					local Name = p275.Name
					local v672 = isFuel(p275) and "Fuel"
					local v673 = format(s3, Name, v672 or isLog(p275) and "Log" or isScrap(p275) and "Scrap" or "Unknown")

					print_(v673)
				end

				task.spawn(function()
					if #t66 > 0 then
						pcall(function()
							ScriptAutoItemHandler_.Functions.BringItems("Fuel", t66, true, true, nil, t64.Fire())
						end)
					end

					if #t67 > 0 then
						pcall(function()
							ScriptAutoItemHandler_.Functions.BringItems("Log", t67, true, true, nil, t64.Fire())
						end)
					end

					if #t68 > 0 then
						pcall(function()
							ScriptAutoItemHandler_.Functions.BringItems("Scrap", t68, true, true, nil, t64.Workbench())
						end)
					end

					task.wait(0.5)
				end)

				return
			end
		end
	end

	local function v674()
		pcall(function()
			task.cancel(newTask)
		end)
		newTask = task.spawn(function()
			(function()
				for W, W in ipairs(Items:GetChildren()) do
					task.spawn(pcall, processItem, W)
				end
			end)()
		end)
	end
	local function v677()
		v662()
		u637()
		table.insert(t65, Items.ChildAdded:Connect(function(child)
			task.defer(processItem, child)
		end))
		ScriptAutoItemHandler_.Functions.Alert("Item watcher started (auto bring with ULTRA + height offset)")

		local thread2 = task.spawn(function()
		end)

		task.spawn(function()
		end)

		local thread3 = task.spawn(function()
			repeat
				v674()
				task.wait(10)
			until lib.Unloaded

			if lib.Unloaded then
				v662()
			end
		end)

		u637 = function()
			pcall(function()
				task.cancel(thread3)
			end)
			pcall(function()
				task.cancel(thread2)
			end)
		end
	end
	local function takeDiamond(p276)
		local t69 = { p276 }

		game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestTakeDiamonds"):FireServer(unpack(t69))
	end

	voidwareInternal.Functions.TakeDiamond = takeDiamond

	if changedFrom == "Wind" then
		t9.Main:AddLeftGroupbox("Update Focused", "egg")
	end

	local function u682()
	end
	local function u683()
	end

	local v684 = v22(function()
		return game:HttpGet("https://pastebin.com/raw/ubegMTZ7", true)
	end, 5, function(p277, p278)
		return p277 and tostring(p278) or "11"
	end)
	local parts = tostring(v684):split("")
	local v686, v687

	if parts[1] == "1" then
		v686 = t9.Main:AddLeftGroupbox("Day Farm", "sun")
		v687 = t9.Main:AddLeftGroupbox("Auto Stronghold", "castle")
	else
		local obj4

		obj4 = setmetatable({}, {
			__index = function()
				return obj4
			end,
			__call = function()
				return obj4
			end
		})
		v686 = obj4
		v687 = obj4
	end

	voidwareInternal.Events.WhitelistEvent:SetCooldown(0):ArgCheck(false)
	;(tostring(parts[2]) == "1" and v22 or task.spawn)(function()
		if tostring(parts[2]) ~= "1" then
			while true do
				task.wait(1)

				if u568 then
					break
				elseif lib.Unloaded then
					break
				end
			end
		end

		if lib.Unloaded then
			return
		end

		local v689 = v686:AddLabel("🌅 Day Statistics")

		local function v690()
			return workspace:GetAttribute("StoryDayCounter") or "?"
		end
		local function v691()
			return workspace:GetAttribute("RealDayCounter") or "?"
		end
		local function v692()
			return workspace:GetAttribute("Biome") or "Unknown"
		end
		local function v693()
			return workspace:GetAttribute("CultistAttackDay") and "⚔️ Yes" or "🕊️ No"
		end
		local function v694()
			return workspace:GetAttribute("SecondsLeft") or 0
		end
		local function v695()
			return workspace:GetAttribute("State") or "?"
		end
		local function v696()
			return workspace:GetAttribute("Weather") or "?"
		end

		local t70 = {
			["📅 Day"] = v690(),
			["🗓️ Real Day"] = v691(),
			["🕒 Cycle"] = v695(),
			["🕒 Time"] = v694(),
			["⚔️ Cultist Attack"] = v693(),
			["🌦️ Weather"] = v696(),
			["��������������������������������������� Biome"] = v692()
		}

		local function v698()
			local t71 = {}

			for k, v in pairs(t70) do
				table.insert(t71, string.format("%s: %s", k, tostring(v)))
			end

			if changedFrom == "Wind" or changedFrom == "WindUI" then
				v689:SetDesc(table.concat(t71, "\n"))
			else
				v689:SetText(table.concat(t71, "\n"))
			end
		end
		local function v702(p279, p280)
			if t70[p279] then
				t70[p279] = p280
				v698()

				return
			end

			warn("[updateDesc] Invalid key:", p279)
		end
		local function v703(p281)
			return string.format("%02is", p281 % 60)
		end
		local function v704(p282)
			return string.format("%02im %02is", p282 / 60 % 60, p282 % 60)
		end
		local function v705()
			local v706 = v695()
			local v707 = v694()
			local t72 = {
				["📅 Day"] = v690(),
				["🗓️ Real Day"] = v691()
			}

			t72[(v706 == "Day" and "☀️" or "🌙") .. " Cycle"] = v706
			t72["🕒 Time"] = v707 < 60 and v703(v707) or v704(v707)
			t72["⚔️ Cultist Attack"] = v693()
			t72["🌦️ Weather"] = v696()
			t72["🌍 Biome"] = v692()
			t70 = t72
			v698()
		end

		pcall(function()
			v698()

			for _, v in {
				"StoryDayCounter",
				"Biome",
				"CultistAttackDay",
				"SecondsLeft",
				"State",
				"Weather"
			}, nil, nil do
				lib:GiveSignal(workspace:GetAttributeChangedSignal(v):Connect(v705))
			end
		end)

		local v711

		if changedFrom == "Wind" then
			v711 = v686:AddLabel("Day Farm Status")
		end

		local n15 = 0
		local t73 = {
			"◰",
			"◳",
			"◲",
			"◱"
		}
		local t74 = {
			"✦",
			"✧",
			"✦",
			"✧"
		}

		local function v715()
			n15 = n15 % #t73 + 1

			return t73[n15]
		end
		local function v716()
			n15 = n15 % #t74 + 1

			return t74[n15]
		end
		local function v717(p283, p284)
			local v718 = p284 or 30
			local v719 = math.floor(p283 / 100 * v718)
			local v720 = v718 - v719
			local s4 = ""

			for i = 1, v719 do
				if i == v719 and p283 < 100 then
					s4 ..= "▓"
				elseif i < v719 * 0.3 then
					s4 ..= "█"
				elseif i < v719 * 0.6 then
					s4 ..= "▓"
				else
					s4 ..= "▒"
				end
			end

			if v720 > 0 then
				s4 ..= string.rep("░", v720)
			end

			return s4
		end
		local function u723(p285, p286, p287)
			if changedFrom ~= "Wind" then
				return
			end

			local t75 = {
				{
					icon = "🗺️",
					title = "MAP EXPLORATION",
					desc = "Scanning terrain and revealing hidden areas",
					color = "🔵"
				},
				{
					icon = "🧒",
					title = "RESCUE KIDS",
					desc = "Locating and retrieving lost children",
					color = "🟡"
				},
				{
					icon = "🔄",
					title = "SECONDARY SWEEP",
					desc = "Ensuring no child is left behind",
					color = "🟠"
				},
				{
					icon = "🛏️",
					title = "BASE CONSTRUCTION",
					desc = "Deploying shelter infrastructure",
					color = "🟣"
				},
				{
					icon = "⚡",
					title = "LIGHTNING PROTECTION",
					desc = "Places Lightning Rods",
					color = "🔴"
				},
				{
					icon = "🥘 ",
					title = "Crock Pot",
					desc = "Automating food supply",
					color = "🟤"
				},
				{
					icon = "🧹 ",
					title = "Map Cleanup",
					desc = "Cleans up the map",
					color = "⚪"
				},
				{
					icon = "✅",
					title = "MISSION COMPLETE",
					desc = "All objectives accomplished!",
					color = "🟢"
				}
			}
			local v725 = v716()
			local v726 = "\n" .. string.format("    ║  %s  ✨ DAY FARM | Voidware ✨  %s  ║\n", v725, v725)
			local v727 = (p285 - 1) / #t75 * 100

			if p287 and p285 <= #t75 then
				v727 = (p285 - 1) / #t75 * 100 + p287 / #t75
			end

			local v728 = v726 .. string.format("    │ OVERALL PROGRESS: %s %3d%% │\n", v717(v727, 30), math.floor(v727))

			for i, v in ipairs(t75) do
				if i < p285 then
					v728 = (v728 .. string.format("    %s ✓ %s  %s\n", v.color, v.icon, v.title)) .. string.format("        └─ %s ✓\n\n", v.desc)
				elseif i == p285 then
					v728 = (v728 .. string.format("    │ %s %s %s  %s\n", v715(), v.color, v.icon, v.title)) .. string.format("    │ ├─ %s\n", v.desc)

					if p286 then
						v728 ..= string.format("    │ ├─ Status: %s\n", p286)
					end

					if p287 then
						v728 ..= string.format("    │ └─ Progress: %s %3d%%\n", v717(p287, 35), math.floor(p287))
					end
				else
					v728 = (v728 .. string.format("    ○ %s  %s\n", v.icon, v.title)) .. string.format("        └─ %s\n\n", v.desc)
				end
			end

			local v731 = (v728 .. "    ────────────────────────────────────────────────────────\n") .. string.format("    Status: %s  |  Step: %d/%d  |  Time: %s\n", p285 <= #t75 and "🟢 RUNNING" or "✅ COMPLETE", math.min(p285, #t75), #t75, os.date("%H:%M:%S"))

			if changedFrom == "Wind" or changedFrom == "WindUI" then
				v711:SetDesc(v731)
			else
				v711:SetText("Autofarm Status \n " .. tostring(v731))
			end
		end

		local t76 = {
			translation = {
				DinoKid = "Lost Child",
				KoalaKid = "Lost Child4",
				KrakenKid = "Lost Child2",
				SquidKid = "Lost Child3"
			},
			tracker = {
				DinoKid = false,
				KoalaKid = false,
				KrakenKid = false,
				SquidKid = false
			},
			locations = {}
		}

		local function v733(...)
			if shared.AUTOFARM_DEBUG_MODE then
				print("[LostKidsDebug]:", ...)
			end
		end
		local function v734()
			for k in pairs(t76.translation) do
				local ok2, result = pcall(function()
					return workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("MissingKids") and workspace.Map.MissingKids:GetAttribute(k)
				end)

				t76.locations[k] = ok2 and result or nil
			end
		end
		local function v738()
			for k in pairs(t76.tracker) do
				local Map = workspace:FindFirstChild("Map")
				local Campground = Map and Map:FindFirstChild("Campground")

				Campground = Campground and Map.Campground:FindFirstChild("NoticeBoard") and Map.Campground.NoticeBoard:FindFirstChild("MissingKidTracker") and Map.Campground.NoticeBoard.MissingKidTracker:FindFirstChild(tostring(k))
				t76.tracker[k] = Campground and Campground:GetAttribute("Found") or false
			end
		end
		local function v742()
			local Inventory = LocalPlayer:WaitForChild("Inventory")

			for _, child in pairs(Inventory:GetChildren()) do
				if not string.find(child.Name, "Sack") then
					continue
				end

				v733("Found sack:", child.Name)

				return child
			end

			v733("No sack found")

			return nil
		end
		local function v746(p288)
			ReplicatedStorage:WaitForChild("RemoteEvents"):WaitForChild("EquipItemHandle"):FireServer("FireAllClients", p288)
		end
		local function v747(p289)
			local v748 = v742()

			assert(v748 ~= nil, "sack not found :c")
			v746(v748)
			v733("Invoking RequestBagStoreItem for:", p289.Name)
			ReplicatedStorage:WaitForChild("RemoteEvents"):WaitForChild("RequestBagStoreItem"):InvokeServer(v748, p289)
		end
		local function v749()
			return LocalPlayer:FindFirstChild("ItemBag") and #LocalPlayer.ItemBag:GetChildren() or 0
		end
		local function v750(p290)
			local v751 = v742()

			assert(v751 ~= nil, "sack not found :c")
			v733("Dropping item:", p290.Name)
			p290:SetAttribute("LastOwner", LocalPlayer.UserId)
			p290:SetAttribute("LastDropTime", time())
			p290:PivotTo(LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(1, 0, -3))
			p290.Parent = workspace:FindFirstChild("Items") or workspace
			ReplicatedStorage:WaitForChild("RemoteEvents"):WaitForChild("RequestBagDropItem"):FireServer(v751, p290, v749() <= 1)
		end
		local function v752(p291)
			if not p291 then
				return
			end

			p291.HoldDuration = 0

			if typeof(p291.InputHoldBegin) == "function" then
				p291:InputHoldBegin()
				v733("Triggered ProximityPrompt:", p291.Name)
			else
				v733("No InputHoldBegin on prompt:", p291.Name)
			end
		end
		local function v753(p292)
			if not p292 then
				return
			end

			local Head = p292:FindFirstChild("Head")

			if Head and Head:FindFirstChild("ProximityAttachment") then
				if not Head.ProximityAttachment:FindFirstChild("ProximityInteraction") then
					v733("Storing via store_item() for:", p292.Name)
					v747(p292)

					return
				end

				v733("Using proximity prompt to store:", p292.Name)
				v752(Head.ProximityAttachment.ProximityInteraction)
			else
				v733("Storing via store_item() for:", p292.Name)
				v747(p292)
			end
		end
		local function v755(p293)
			if workspace:FindFirstChild("Map") then
				if workspace.Map:FindFirstChild("Characters") then
					local v756 = workspace.Map.Characters:FindFirstChild(p293)

					if v756 then
						return v756
					end
				end
			end

			if LocalPlayer:FindFirstChild("ItemBag") then
				local v757 = LocalPlayer.ItemBag:FindFirstChild(p293)

				if v757 then
					return v757
				end
			end

			return nil
		end
		local function v758()
			local Campground = workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("Campground")

			Campground = Campground and workspace.Map.Campground:FindFirstChild("MainFire")

			if not Campground then
				v733("MainFire not found")

				return
			end

			LocalPlayer.Character:PivotTo((Campground:GetPrimaryPartCFrame() and Campground:GetPrimaryPartCFrame() or Campground.PrimaryPart and Campground.PrimaryPart.CFrame) + Vector3.new(0, 15, 0))
		end
		local function v760(p294)
			if not p294 then
				return
			end

			if LocalPlayer.Character then
				if LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
					LocalPlayer.Character:PivotTo(p294)

					return
				end
			end

			v733("Player character missing; cannot teleport")
		end
		local function v761(p295)
			local v762 = v755(p295)

			if not v762 then
				v733("tp_to_kid: kid not found in world or bag:", p295)

				return false
			end

			if v762.Parent == LocalPlayer.ItemBag then
				v733(p295, "is already in bag.")

				return true
			end

			if v762:GetPrimaryPartCFrame() then
				LocalPlayer.Character:PivotTo(v762:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))
			else
				local PrimaryPart = v762.PrimaryPart

				if not PrimaryPart then
					v733("kid model has no primary part:", p295)

					return false
				end

				LocalPlayer.Character:PivotTo(PrimaryPart.CFrame + Vector3.new(0, 5, 0))
			end

			v733("Teleported to kid:", p295)

			return true
		end
		local function v764(p296, p297)
			pcall(v734)

			local v765 = t76.locations[p296]
			local cFrame

			if typeof(v765) == "Vector3" then
				cFrame = CFrame.new(v765)
			elseif typeof(v765) == "CFrame" then
				cFrame = v765
			else
				local MissingKids = workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("MissingKids")
				local v768 = MissingKids and MissingKids:FindFirstChild(p296)

				if v768 then
					if v768:IsA("BasePart") then
						cFrame = v768.CFrame
					elseif v768.PrimaryPart then
						cFrame = v768.PrimaryPart.CFrame
					elseif v768.GetPrimaryPartCFrame then
						pcall(function()
							cFrame = v768:GetPrimaryPartCFrame()
						end)
					end
				end
			end

			if not cFrame then
				v733("No usable saved location found for", p296, "- cannot force teleport.")

				return false
			end

			v733("Attempting backup teleports to find missing", p296, "(", p297, ")")

			local v769 = false

			for i = 1, 30 do
				local cFrame2 = CFrame.new(cFrame.Position + Vector3.new(math.random(-10, 10), 5, math.random(-10, 10)))

				v760(cFrame2)
				v733(string.format("[Attempt %d/30] Teleported near backup location for %s", i, p297))
				task.wait(0.3)

				local Characters = workspace:FindFirstChild("Characters") and workspace.Characters:FindFirstChild(p297) or workspace:FindFirstChild("Items") and workspace.Items:FindFirstChild(p297)

				if Characters and Characters:FindFirstChild("HumanoidRootPart") then
					v733("Kid has spawned in workspace:", p297)
					LocalPlayer.Character:PivotTo(Characters:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))
					task.wait(0.5)
					v753(Characters)
					v769 = true

					break
				end
			end

			if v769 then
				return v769
			end

			if not (LocalPlayer:FindFirstChild("ItemBag") and LocalPlayer.ItemBag:FindFirstChild(p297)) then
				v733("Failed to find", p297, "after 30 teleports around backup location.")

				return false
			end

			v733(p297, "was already in sack after attempts.")

			return true
		end

		local t77 = {
			SEARCH = 1,
			KIDS = 2,
			REPEAT_KIDS = 3,
			BEDS = 4,
			LIGHTNING = 5,
			CROCKPOT = 6,
			CLEANUP = 7,
			FINAL = 8
		}
		local AUTOFARM_IGNORED_STEPS = shared.AUTOFARM_IGNORED_STEPS or {}

		local function v775(p298)
			local REPEAT_KIDS = p298 and t77.REPEAT_KIDS or t77.KIDS

			u723(REPEAT_KIDS, "Initializing rescue operation...", 0)

			if table.find(AUTOFARM_IGNORED_STEPS, REPEAT_KIDS) then
				u723(REPEAT_KIDS, "[SKIPPED]", 100)

				return
			end

			task.wait(0.5)
			v734()
			v738()
			v733("Starting retrieval routine for missing kids...")

			local n16 = 0
			local n17 = 0

			for _, v in pairs(t76.tracker) do
				if not v then
					n16 += 1
				end
			end

			for k, v in pairs(t76.tracker) do
				local v783 = t76.translation[k]

				if v783 then
					if v then
						v733("Skipping", k, "->", v783, "because it was already found.")
					else
						n17 += 1

						local v784 = n17 / math.max(n16, 1) * 100

						u723(REPEAT_KIDS, string.format("Rescuing: %s", v783), v784)
						v733("Processing:", k, "->", v783, " FoundTracker:", tostring(v))

						local v785 = v755(v783)

						if v785 then
							v733("Kid present (world or bag):", v785.Name)

							if v785.Parent == LocalPlayer.ItemBag then
								v733("Kid already in bag:", v783)
							else
								v733("Teleporting to kid and trying to store:", v783)
								v761(v783)
								task.wait(0.8)

								local v786 = v755(v783)

								if not v786 or v786.Parent == LocalPlayer.ItemBag then
									v733("Kid already stored after teleport or disappeared:", v783)
								else
									v753(v786)
									task.wait(0.8)
								end
							end
						else
							v733("Kid not found normally. Attempting forceful retrieval for:", k)

							if not v764(k, v783) then
								v733("Failed to retrieve", v783, "after force attempts.")
							end
						end
					end
				else
					v733("No translation/name for", k, "- skipping")
				end
			end

			u723(REPEAT_KIDS, "Returning rescued kids to camp...", 100)
			v733("Attempting to teleport to fire and drop collected kids...")
			v758()
			task.wait(1.4)

			if LocalPlayer:FindFirstChild("ItemBag") then
				for _, child in pairs(LocalPlayer.ItemBag:GetChildren()) do
					if type(child.Name) == "string" and string.find(child.Name, "Lost Child") then
						v733("Dropping at fire:", child.Name)
						v750(child)
						task.wait(0.8)
					end
				end
			else
				v733("No ItemBag found on player; nothing to drop.")
			end

			u723(REPEAT_KIDS, "All kids safely returned!", 100)
			v733("Retrieval routine complete.")
			task.wait(1)
		end

		local RemoteEvents3 = ReplicatedStorage:WaitForChild("RemoteEvents")
		local Inventory = LocalPlayer:WaitForChild("Inventory")
		local t78 = {}

		local function v792(p299, p300)
			local BEDS = t77.BEDS

			local function v794(p301)
				for _, v in p299, nil, nil do
					if v.id ~= nil and v.id == p301 then
						return v
					end
				end

				return {}
			end

			for i = 1, 5 do
				for _, v in p299, nil, nil do
					if not v.ignore and not v.bought and not (v.gem ~= nil and voidwareInternal.Store.Gems < v.gem or v.wood ~= nil and voidwareInternal.Store.Wood < v.wood or v.gear ~= nil and voidwareInternal.Store.Scraps < v.gear) then
						v.bought = true
						t78[tostring(v.item)] = true
						RemoteEvents3.CraftItem:InvokeServer(v.item)
					end
				end
			end

			task.wait(0.5)

			if not p300 then
				u723(BEDS, "Preparing bed placement...", 20)
			end

			local function v800(p302)
				RemoteEvents3.EquipItemHandle:FireServer("FireAllClients", p302)
			end

			local t79 = {
				{
					item = "Old Bed Blueprint",
					cframe = CFrame.new(5.24, 3.2, 23.57)
				},
				{
					item = "Good Bed Blueprint",
					cframe = CFrame.new(12.17, 3.4, 37.38)
				},
				{
					item = "Regular Bed Blueprint",
					cframe = CFrame.new(-2.73, 3.2, 35.47)
				},
				{
					item = "Giant Bed Blueprint",
					cframe = CFrame.new(-6.47, 3.3, 20.27)
				}
			}

			for i, v in ipairs(t79) do
				local VItem = Inventory:FindFirstChild(v.item)

				if VItem then
					local v809 = 20 + i / #t79 * 80

					if not p300 then
						u723(BEDS, string.format("Placing bed %d/%d", i, #t79), v809)
					end

					v800(VItem)
					RemoteEvents3.RequestPlaceStructure:InvokeServer(VItem, {
						Valid = true,
						CFrame = v.cframe,
						Position = v.cframe.Position
					}, CFrame.new())
					task.wait(1)
				end
			end
		end
		local function v810(p303, p304)
			local LIGHTNING = t77.LIGHTNING

			local function v812(p305)
				for _, v in p303, nil, nil do
					if v.id ~= nil and v.id == p305 then
						return v
					end
				end

				return {}
			end

			for i = 1, 5 do
				for _, v in p303, nil, nil do
					if not v.ignore and not v.bought and not (v.gem ~= nil and voidwareInternal.Store.Gems < v.gem or v.wood ~= nil and voidwareInternal.Store.Wood < v.wood or v.gear ~= nil and voidwareInternal.Store.Scraps < v.gear) then
						v.bought = true
						t78[tostring(v.item)] = true
						RemoteEvents3.CraftItem:InvokeServer(v.item)
					end
				end
			end

			task.wait(0.5)

			if not p304 then
				u723(LIGHTNING, "Preparing lightning protection placement...", 20)
			end

			local function v818(p306)
				RemoteEvents3.EquipItemHandle:FireServer("FireAllClients", p306)
			end

			local t84 = {
				{
					item = "Lightning Rod Blueprint",
					cframe = CFrame.new(11.3, 1.3, -22.4)
				},
				{
					item = "Lightning Rod Blueprint",
					cframe = CFrame.new(-9, 1, -12)
				},
				{
					item = "Lightning Rod Blueprint",
					cframe = CFrame.new(-12.536, 1.2, 22.6)
				}
			}

			for i, v in ipairs(t84) do
				local VItem = Inventory:FindFirstChild(v.item)

				if VItem then
					local v826 = 20 + i / #t84 * 80

					if not p304 then
						u723(LIGHTNING, string.format("Placing Lightning Rod %d/%d", i, #t84), v826)
					end

					v818(VItem)
					RemoteEvents3.RequestPlaceStructure:InvokeServer(VItem, {
						Valid = true,
						CFrame = v.cframe,
						Position = v.cframe.Position
					}, CFrame.new())
					task.wait(1)
				end
			end
		end
		local function v827(p307, p308)
			local CROCKPOT = t77.CROCKPOT

			if p307.wood ~= nil and voidwareInternal.Store.Wood < p307.wood then
				return
			end

			if p307.gear ~= nil and voidwareInternal.Store.Scraps < p307.gear then
				return
			end

			game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("CraftItem"):InvokeServer("Crock Pot")

			local CrockPotBlueprint = Inventory:FindFirstChild("Crock Pot Blueprint")

			if CrockPotBlueprint then
				if not p308 then
					u723(CROCKPOT, "Placing Crockpot", 20)
				end

				local t88 = {
					CrockPotBlueprint,
					{
						Valid = true,
						CFrame = CFrame.new(31.1170654296875, 3.174515962600708, 24.953088760375977, 0.31138080358505249, 0, 0.95028519630432129, 0, 1, 0, -0.95028519630432129, 0, 0.31138080358505249),
						Position = vector.create(31.1170654296875, 1.0745160579681396, 24.953088760375977)
					},
					CFrame.new(0, 0, 0, 0.31138080358505249, 0, 0.95028519630432129, 0, 1, 0, -0.95028519630432129, 0, 0.31138080358505249)
				}

				game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlaceStructure"):InvokeServer(unpack(t88))
				task.wait(1)

				if not p308 then
					u723(CROCKPOT, "Teleporting food", 50)
				end

				t61.CROCKPOT_FUNCTION()
			end
		end

		local u831

		local function checkFireAutoFarmGroup(p309, p310)
			local SEARCH = t77.SEARCH

			if p309 ~= nil then
				u723 = p309
				AUTOFARM_IGNORED_STEPS = {}
			end

			local v834 = voidwareInternal.Functions.GetFireStatus()

			u723(SEARCH, "Checking fire status [" .. tostring(v834) .. "/100]")

			if v834 < 100 then
				u723(SEARCH, "Opening all chests...")
				pcall(function()
					if not Toggles.AutoChestToggle then
						return
					end

					if Toggles.AutoChestToggle.Value then
						Toggles.AutoChestToggle:SetValue(false)
					end

					Toggles.AutoChestToggle:SetValue(true)
					task.wait(0.5)
					Toggles.AutoChestToggle:SetValue(false)
					task.wait(5)
				end)

				local u835 = false

				u723(SEARCH, "Initiating map exploration")
				pcall(function()
				end)

				local v836 = math.rad(360)
				local HumanoidRootPart2 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

				if not HumanoidRootPart2 then
					return
				end

				local vector33 = Vector3.new(0, HumanoidRootPart2.Position.Y + 45, 0)

				local function v839(p311, p312)
					local CFrame_ = HumanoidRootPart2.CFrame

					for i = 1, p312 do
						if u835 or revealStopped then
							return
						end

						HumanoidRootPart2.CFrame = CFrame_:Lerp(p311, i / p312)
						RunService.Heartbeat:Wait()
					end
				end
				local function v842()
					local n18 = 50
					local n19 = 0
					local v845 = math.floor(16)
					local n20 = 0

					while n18 <= 800 and not u835 do
						for i = 1, 35 do
							if u835 then
								break
							end

							local v848 = n19 + i / 35 * v836
							local v849 = vector33 + Vector3.new(math.cos(v848) * n18, 0, math.sin(v848) * n18)

							v839(CFrame.lookAt(v849, v849 + Vector3.new(-math.sin(v848), 0, math.cos(v848))), 10, 0.001)
							task.wait(0.001)
						end

						n18 += 50
						n19 += v836 / 2
						n20 += 1
						u723(SEARCH, string.format("Scanning sector %d/%d", n20, v845), n20 / v845 * 100)
					end

					if not u835 or p310 then
						u723(SEARCH, "Map fully revealed!", 100)
					else
						u723(SEARCH, "Map reveal canceled due to excessive pauses.", 100)
					end
				end

				voidwareInternal.Functions.CHECK_FIRE_STOP_FUNCTION = function()
					u835 = true
				end

				if not table.find(AUTOFARM_IGNORED_STEPS, SEARCH) or p310 then
					v842()
					task.wait(1)
					voidwareInternal.Functions.CHECK_FIRE_STOP_FUNCTION = nil
				else
					u723(SEARCH, "[SKIPPED]", 100)
				end
			end
		end

		voidwareInternal.Functions.CheckFireAutoFarmGroup = checkFireAutoFarmGroup

		local thread2
		local u851

		local function v852()
			LocalPlayer.Character:PivotTo(handlers.Fire() + Vector3.new(0, 10, 0))
			pcall(voidwareInternal.Functions.BringItems, "Fuel", t15, nil, nil, nil, handlers.Fire() + Vector3.new(0, 10, 0))
		end

		u682 = function()
			pcall(function()
				task.cancel(thread2)
			end)
			pcall(function()
				task.cancel(u851)
			end)
			pcall(function()
				u831:Disconnect()
				u831 = nil
			end)
			thread2 = task.spawn(function()
				if u568 then
					task.spawn(function()
						pcall(function()
							voidwareInternal.Functions.Alert2("Entity Godmode", "Entity Godmode enabled by Auto Farm ✅", 3)

							local DamagePlayer = game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):FindFirstChild("DamagePlayer")

							if DamagePlayer then
								DamagePlayer:FireServer(-math.huge)
							end
						end)
					end)
				end

				v677()
				pcall(function()
					if Toggles.AutoChopTrees and not Toggles.AutoChopTrees.Value then
						Toggles.AutoChopTrees:SetValue(true)
					end
				end)
				checkFireAutoFarmGroup()
				v852()
				task.spawn(pcall, v674)
				task.wait(3)
				v775(false)
				task.wait(1)
				v775(true)
				task.wait(1)
				u723(t77.BEDS, "Crafting beds...", 0)
				v792({
					{
						item = "Crafting Bench 2",
						wood = 5,
						id = 1
					},
					{
						item = "Crafting Bench 3",
						wood = 15,
						id = 2,
						required = 1
					},
					{
						item = "Crafting Bench 4",
						wood = 30,
						gear = 20,
						gem = 2,
						id = 3,
						required = 2
					},
					{
						item = "Old Bed",
						wood = 20
					},
					{
						item = "Regular Bed",
						gear = 5,
						required = 1
					},
					{
						item = "Good Bed",
						wood = 10,
						gear = 10,
						required = 2
					},
					{
						item = "Giant Bed",
						wood = 30,
						gear = 20,
						gem = 1,
						required = 3
					},
					{
						item = "Crock Pot",
						wood = 15,
						gear = 10,
						ignore = true
					}
				})
				u723(t77.BEDS, "All beds placed successfully!", 100)
				task.wait(1)
				u723(t77.LIGHTNING, "Crafting Lightning Rods", 0)
				v810({
					{
						item = "Lightning Rod",
						id = 1,
						gear = 8
					},
					{
						item = "Lightning Rod",
						id = 2,
						gear = 8
					},
					{
						item = "Lightning Rod",
						id = 3,
						gear = 8
					}
				})
				u723(t77.LIGHTNING, "All Lightning Rods placed successfully!", 100)
				task.wait(1)
				u723(t77.CROCKPOT, "Buying crockpot", 10)
				v827({
					item = "Crock Pot",
					wood = 15,
					gear = 10,
					ignore = true
				})
				u723(t77.CROCKPOT, "Done ✅", 100)
				task.wait(1)
				u723(t77.CLEANUP, "Cleaning up big trees..", 50)
				t61.CLEANUP_BIG_TREES()
				u723(t77.CLEANUP, "Cleaned up all big trees!", 100)
				task.wait(1)
				pcall(function()
					if Toggles.AutoCampfireToggle then
						if Toggles.AutoCampfireToggle.Value then
							Toggles.AutoCampfireToggle:SetValue(false)
						end
					end
				end)
				pcall(function()
					if Toggles.AutoScrapLogsToggle and Toggles.AutoScrapLogsToggle.Value then
						Toggles.AutoScrapLogsToggle:SetValue(false)
					end
				end)
				pcall(function()
					if Toggles.AutoScrapGearsToggle and Toggles.AutoScrapGearsToggle.Value then
						Toggles.AutoScrapGearsToggle:SetValue(false)
					end
				end)
				pcall(function()
					if Toggles.AutoChopTrees then
						if Toggles.AutoChopTrees.Value then
							Toggles.AutoChopTrees:SetValue(false)
						end
					end
				end)
				pcall(function()
					if Toggles.AutoChestToggle.Value then
						Toggles.AutoChestToggle:SetValue(false)
					end
				end)
				pcall(function()
					workspace.Map.Boundaries.Fog:Destroy()
					game:GetService("Lighting").Sky:Destroy()
				end)
				pcall(function()
					u637()
				end)
				u723(t77.FINAL, "Mission accomplished! 🎉", 100)
				voidwareInternal.Functions.Alert("Auto Farm finished :D", 10)
				task.spawn(u683)
				voidwareInternal.Functions.Alert2("Auto Stronghold", "Enabled by Auto Farm ✅", 10)

				if u568 then
					voidwareInternal.Functions.Alert2("Entity Godmode", "Entity Godmode enabled by Auto Farm ✅", 3)

					local DamagePlayer = game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):FindFirstChild("DamagePlayer")

					if DamagePlayer then
						DamagePlayer:FireServer(-math.huge)
					end
				end

				thread2 = nil
				shared.AUTO_FARM_TASK = nil
			end)
			shared.AUTO_FARM_TASK = thread2
		end

		local t89 = {
			SEARCH = "Map Exploration",
			KIDS = "Children Rescue",
			REPEAT_KIDS = "Children Rescue v2",
			BEDS = "Buy 3 beds",
			LIGHTNING = "Buy 3 Lightning Rods",
			CROCKPOT = "Buy Crockpot",
			CLEANUP = "Clean up the Map"
		}
		local v856 = v686
		local AddDropdown = v686.AddDropdown

		local function v858()
			local t90 = {}

			for k, v in t77, nil, nil do
				if tostring(k) ~= "FINAL" then
					k = t89[tostring(k)] or k
					t90[v] = tostring(k)
				end
			end

			return t90
		end

		AddDropdown(v856, "SkippedStepsAutoFarm", {
			Text = "Skipped Steps",
			Values = v858(),
			Default = {},
			Multi = true
		}):OnChanged(function()
			local Value = Options.SkippedStepsAutoFarm and Options.SkippedStepsAutoFarm.Value or {}
			local t91 = {}

			for _, v in Value, nil, nil do
				local v866 = t77[tostring(v)]

				if not v866 then
					for k, v3 in t89, nil, nil do
						if v3 == tostring(v) then
							v = tostring(k)
							v866 = t77[tostring(v)]

							break
						end
					end
				end

				if v866 then
					table.insert(t91, t77[tostring(v)])
				end
			end

			AUTOFARM_IGNORED_STEPS = t91
		end)
		v686:AddButton("Start Day Farm", u682)
		v686:AddButton("Stop Find Task", function()
			pcall(function()
				task.cancel(thread2)
			end)
			pcall(function()
				task.cancel(u851)
			end)
			pcall(function()
				if Toggles.AutoChestToggle.Value then
					Toggles.AutoChestToggle:SetValue(false)
				end
			end)
			pcall(function()
				u637()
			end)
			pcall(function()
				u831:Disconnect()
				u831 = nil
			end)

			for _, v in t77, nil, nil do
				u723(v, "[Auto Farm Stopped]", 100)
			end

			u851 = nil
			thread2 = nil
			v852()
		end)

		local u871

		local function v872(p313)
			return string.format("%02is", p313 % 60)
		end
		local function v873(p314)
			return string.format("%02im %02is", p314 / 60 % 60, p314 % 60)
		end
		local function v874(p315, p316, p317)
			if u871 ~= nil and u871:FindFirstChild("Functional") then
				if u871:FindFirstChild("Functional"):GetAttribute("OpenTime") ~= nil then
					if tonumber(u871:FindFirstChild("Functional"):GetAttribute("OpenTime")) ~= nil then
						local v875 = tonumber(u871:FindFirstChild("Functional"):GetAttribute("OpenTime"))

						if p315 then
							return v875
						end

						if p316 then
							v875 -= workspace:GetServerTimeNow()
						end

						if p317 then
							return v875
						end

						if v875 < 60 then
							return v873(v875)
						end

						return v873(v875)
					end
				end
			end

			if p315 then
				return workspace:GetServerTimeNow() + 10000000
			end

			return "[Stronghold not found yet :c]"
		end

		local v876 = v687:AddLabel("Stronghold Statistics")
		local t92 = {
			Tracking = "❌",
			Status = "[Stronghold not found yet :c]",
			Level = "[Stronghold not found yet :c]",
			["Time till open"] = tostring(v874())
		}

		local function v878()
			local v879 = string.format("Tracking: %s\nStatus: %s\nLevel: %s\nTime till open: %s", t92.Tracking, t92.Status, t92.Level, t92["Time till open"])

			if changedFrom == "Wind" or changedFrom == "WindUI" then
				v876:SetDesc(v879)
			else
				v876:SetText("Autofarm Status \n " .. tostring(v879))
			end
		end

		local BindableEvent2 = Instance.new("BindableEvent")

		local function v881(p318, p319)
			if t92[p318] == nil then
				warn("[updateDesc] Invalid key:", p318)

				return
			end

			if t92[p318] ~= p319 then
				BindableEvent2:Fire(p318, p319)
			end

			t92[p318] = p319
			v878()
		end

		v878()

		local v882 = v687:AddLabel("Auto Stronghold Status")

		if changedFrom == "Wind" or changedFrom == "WindUI" then
			v882:SetDesc("Waiting...")
		else
			v882:SetText("Waiting...")
		end

		local n21 = 0
		local t93 = {
			"◰",
			"◳",
			"◲",
			"◱"
		}
		local t94 = {
			"✦",
			"✧",
			"✦",
			"✧"
		}

		local function v886()
			n21 = n21 % #t93 + 1

			return t93[n21]
		end
		local function v887()
			n21 = n21 % #t94 + 1

			return t94[n21]
		end
		local function v888(p320, p321)
			local v889 = p321 or 30
			local v890 = math.floor(p320 / 100 * v889)
			local v891 = v889 - v890
			local s5 = ""

			for i = 1, v890 do
				if i == v890 and p320 < 100 then
					s5 ..= "▓"
				elseif i < v890 * 0.3 then
					s5 ..= "█"
				elseif i < v890 * 0.6 then
					s5 ..= "▓"
				else
					s5 ..= "▒"
				end
			end

			if v891 > 0 then
				s5 ..= string.rep("░", v891)
			end

			return s5
		end

		local t95 = {
			{
				icon = "🗺️",
				title = "STRONGHOLD SEARCH",
				desc = "Finding the location of the stronghold",
				color = "🔵"
			},
			{
				icon = "✅",
				title = "MISSION COMPLETE",
				desc = "All objectives accomplished!",
				color = "🟢"
			}
		}

		local function v895(p322, p323, p324)
			pcall(function()
				if not Toggles.KillAuraToggle.Value then
					Toggles.KillAuraToggle:SetValue(true)
				end
			end)

			local v896 = v887()
			local v897 = "\n" .. string.format("    ║  %s  🦌 AUTO STRONGHOLD | Voidware - LIVE OPERATIONS 🔥  %s  ║\n", v896, v896)
			local v898 = (p322 - 1) / #t95 * 100

			if p324 and p322 <= #t95 then
				v898 = (p322 - 1) / #t95 * 100 + p324 / #t95
			end

			local v899 = v897 .. string.format("    │ OVERALL PROGRESS: %s %3d%% │\n", v888(v898, 30), math.floor(v898))

			for i, v in ipairs(t95) do
				if i < p322 then
					v899 = (v899 .. string.format("    %s ✓ %s  %s\n", v.color, v.icon, v.title)) .. string.format("        └─ %s ✓\n\n", v.desc)
				elseif i == p322 then
					v899 = (v899 .. string.format("    │ %s %s %s  %s\n", v886(), v.color, v.icon, v.title)) .. string.format("    │ ├─ %s\n", v.desc)

					if p323 then
						v899 ..= string.format("    │ ├─ Status: %s\n", p323)
					end

					if p324 then
						v899 ..= string.format("    │ └─ Progress: %s %3d%%\n", v888(p324, 35), math.floor(p324))
					end
				else
					v899 = (v899 .. string.format("    ○ %s  %s\n", v.icon, v.title)) .. string.format("        └─ %s\n\n", v.desc)
				end
			end

			local v902 = (v899 .. "    ────────────────────────────────────────────────────────\n") .. string.format("    Status: %s  |  Step: %d/%d  |  Time: %s\n", p322 <= #t95 and "🟢 RUNNING" or "✅ COMPLETE", math.min(p322, #t95), #t95, os.date("%H:%M:%S"))

			if changedFrom == "Wind" or changedFrom == "WindUI" then
				v882:SetDesc(v902)
			else
				v882:SetText("Auto Stronghold Status \n " .. tostring(v902))
			end
		end
		local function v903(p325)
			local t96 = {
				"FireAllClients",
				p325:WaitForChild("Functional"):WaitForChild("EntryDoors"),
				true
			}

			game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("ToggleDoor"):FireServer(unpack(t96))
		end
		local function v905(p326)
			Functional = p326:WaitForChild("Functional")

			for _, v in Functional:GetChildren() do
				if string.find(v.Name, "EnemyWave") and v:FindFirstChild("Wave1") then
					local TriggerZone = v:FindFirstChild("Wave1"):FindFirstChild("TriggerZone")

					if TriggerZone ~= nil and TriggerZone:FindFirstChildOfClass("TouchTransmitter") then
						TriggerZone.Size = Vector3.new(1000, 2048, 2048)

						local Position = LocalPlayer.Character.HumanoidRootPart.Position

						LocalPlayer.Character:PivotTo(CFrame.new(TriggerZone.Position) + Vector3.new(0, 10, 0))
						task.wait(0.3)
						LocalPlayer.Character:PivotTo(CFrame.new(Position) + Vector3.new(0, 10, 0))
					end
				end
			end
		end
		local function v910()
			LocalPlayer.Character:PivotTo(handlers.Fire() + Vector3.new(0, 10, 0))
			pcall(voidwareInternal.Functions.BringItems, "Fuel", t15, nil, nil, nil, handlers.Fire() + Vector3.new(0, 10, 0))
		end
		local function v911(p327, p328)
			if not p327 then
				if not workspace.Items:FindFirstChild("Stronghold Diamond Chest") then
					return
				end
			end

			if p327 then
				if not workspace.Items:FindFirstChild("Stronghold Diamond Chest") then
					workspace.Items:WaitForChild("Stronghold Diamond Chest")
				end
			end

			repeat
				task.wait()
			until workspace.Items:FindFirstChild("Stronghold Diamond Chest").PrimaryPart ~= nil

			local vector33 = p328 and Vector3.new(0, 10, 0) or Vector3.new(50, 80, -5)

			LocalPlayer.Character:PivotTo(workspace.Items["Stronghold Diamond Chest"]:GetPrimaryPartCFrame() + vector33)

			local StrongholdDiamondChest = workspace.Items:FindFirstChild("Stronghold Diamond Chest")

			if not StrongholdDiamondChest then
				return
			end

			if StrongholdDiamondChest:GetAttribute("LocalOpened") then
				return
			end
		end
		local function v914()
			local Diamond = workspace.Items:FindFirstChild("Diamond")

			if Diamond then
				voidwareInternal.Functions.TakeDiamond(Diamond)

				return
			end
		end
		local function v916()
			local StrongholdDiamondChest = workspace.Items:FindFirstChild("Stronghold Diamond Chest")

			if not StrongholdDiamondChest then
				return
			end

			if StrongholdDiamondChest:GetAttribute("Locked") then
				return
			end

			if StrongholdDiamondChest:GetAttribute("LocalOpened") then
				return
			end

			v911(nil, true)
			voidwareInternal.Functions.OpenChest(StrongholdDiamondChest, true)
			task.delay(0.5, function()
				for i = 1, 10 do
					v914()
					task.wait(0.1)
				end

				task.spawn(function()
					pcall(function()
						game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("InsideToggle"):FireServer(false)
					end)
				end)
				pcall(v910)
			end)
		end
		local function v919()
			pcall(function()
				local Status = t92.Status

				if string.find(Status, "✅") then
					v903(u871)
					task.wait(0.5)
					v905(u871)
					task.spawn(v911, true)
				elseif string.find(Status, "❌") then
					voidwareInternal.Functions.Alert("Waiting for next Stronghold wave [Level: " .. tostring(t92.Level) .. "]", 15)
					voidwareInternal.Functions.Alert("Next wave in " .. tostring(t92["Time till open"]), 15)
					pcall(v910)
				end
			end)
			pcall(function()
				lib:GiveSignal(BindableEvent2.Event:Connect(function(p329, p330)
					if p329 == "Status" then
						if string.find(p330, "✅") then
							v903(u871)
							task.wait(0.5)
							v905(u871)
							task.spawn(v911, true)
						elseif string.find(p330, "❌") then
							voidwareInternal.Functions.Alert("Waiting for next Stronghold wave [Level: " .. tostring(t92.Level) .. "]", 15)
							voidwareInternal.Functions.Alert("Next wave in " .. tostring(t92["Time till open"]), 15)
							pcall(v910)
						end
					end
				end))
			end)
			task.spawn(function()
				local ok2, result = pcall(function()
					repeat
						task.wait(1)
						pcall(v914)
						pcall(v916)

						local v923 = v881
						local s6 = "Tracking"
						local v925 = u871 ~= nil and u871:FindFirstChild("Functional") and "✅"

						v923(s6, v925 or "❌")

						local v926 = v881
						local s7 = "Time till open"
						local v928 = u871 ~= nil and u871:FindFirstChild("Functional") and tostring(v874(nil, true))

						v926(s7, v928 or "[Stronghold not found yet :c]")

						local v929 = v881
						local s8 = "Level"
						local Functional_ = u871 ~= nil and u871:FindFirstChild("Functional")

						v929(s8, Functional_ and u871:FindFirstChild("Functional"):GetAttribute("Level") or "[Stronghold not found yet :c]")

						local v932 = v881
						local s9 = "Status"
						local Functional_2 = u871 ~= nil and u871:FindFirstChild("Functional")

						if Functional_2 then
							Functional_2 = v874(true) - workspace:GetServerTimeNow() <= 0 and "✅ [Opened!]" or "❌ [Not open :c]"
						end

						v932(s9, Functional_2 or "[Stronghold not found yet :c]")
					until lib.Unloaded
				end)

				if not ok2 then
					warn(result)
				end
			end)
		end
		local function v935()
			if u871 then
				LocalPlayer.Character:PivotTo(u871:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0))

				return
			end
		end

		local u936 = false

		u683 = function()
			if changedFrom == "Wind" or changedFrom == "WindUI" then
				pcall(function()
					local v937 = lib

					if v937._win then
						for k, tab in pairs(v937._win.TabModule.Tabs) do
							if tab.Title == "Auto Stronghold" then
								v937._win:SelectTab(k)

								break
							end
						end
					end
				end)
			end

			pcall(function()
				task.cancel(shared.AUTO_STRONGHOLD_TASK)
			end)

			if changedFrom == "Wind" or changedFrom == "WindUI" then
				v882:SetDesc("Waiting...")
			else
				v882:SetText("Waiting...")
			end

			shared.AUTO_STRONGHOLD_TASK = task.spawn(function()
				collection("Stronghold", function(p331, p332)
					u871 = p332
					table.insert(p331, p332)
				end)
				v895(1, "Searching...", 10)

				if not (u871 or voidwareInternal.Functions.CheckFireAutoFarmGroup == nil) then
					task.spawn(voidwareInternal.Functions.CheckFireAutoFarmGroup, v895, true)
				end

				while true do
					task.wait(1)

					if u871 ~= nil then
						break
					elseif lib.Unloaded then
						break
					end
				end

				if voidwareInternal.Functions.CHECK_FIRE_STOP_FUNCTION then
					pcall(voidwareInternal.Functions.CHECK_FIRE_STOP_FUNCTION)
				end

				v895(1, "Found Stronghold ✅", 100)
				v919()

				if not u936 then
					u936 = true
					v687:AddButton("Teleport to Stronghold", v935)
					v687:AddButton("Teleport to Camp", function()
						LocalPlayer.Character:PivotTo(handlers.Fire() + Vector3.new(0, 10, 0))
					end)
				end

				task.wait(1)
				v895(2, "Mission accomplished! 🎉", 100)
			end)
		end
		v687:AddButton("Enable Auto Stronghold", function()
			u683()
		end)
		v687:AddButton("Stop Auto Stronghold Task", function()
			pcall(function()
				task.cancel(shared.AUTO_STRONGHOLD_TASK)
			end)

			if changedFrom == "Wind" or changedFrom == "WindUI" then
				v882:SetDesc("Waiting...")
			else
				v882:SetText("Waiting...")
			end
		end)
	end)
end

local v940 = t9.Main:AddLeftGroupbox("Auto Collect", "baggage-claim")

v940:AddToggle("AutoCollectFlowers", {
	Text = "Auto Pickup Flowers",
	Default = false
}):OnChanged(function(p333)
	if p333 then
		task.spawn(function()
			repeat
				task.wait(1)

				if not u539 and #voidwareInternal.Flowers > 3 then
					PickupFlowers("AutoCollectFlowers")
				end
			until lib.Unloaded or not Toggles.AutoCollectFlowers.Value
		end)
	elseif u539 then
		pcall(u539)
	end
end)
v940:AddToggle("AutoCollectGoldStacks", {
	Text = "Auto Collect Coin Stacks",
	Default = false
}):OnChanged(function(p334)
	if p334 then
		task.spawn(function()
			repeat
				task.wait(1)

				if not u545 and #voidwareInternal.CoinStacks > 3 then
					CollectGoldStacks("AutoCollectGoldStacks")
				end
			until lib.Unloaded or not Toggles.AutoCollectGoldStacks.Value
		end)
	elseif u545 then
		pcall(u545)
	end
end)

local v941 = t9.Main:AddLeftGroupbox("Auto Open Seed Boxes", "boxes")

openbox = function(p335)
	return v196.InteractionHandler.AttemptPlantSeeds(p335)
end
v941:AddToggle("AutoOpenSeedBox", {
	Text = "Auto Open Seed Boxes",
	Default = false
}):OnChanged(function(p336)
	if p336 then
		local t97 = {}

		for _, child in pairs(workspace.Items:GetChildren()) do
			if child.Name == "Seed Box" and child.ClassName == "Model" and child.PrimaryPart ~= nil then
				table.insert(t97, child)
			end
		end

		if #t97 > 0 then
			voidwareInternal.Functions.Alert("Opening " .. tostring(#t97) .. " seed boxes!")

			local primaryPartCFrame = LocalPlayer.Character:GetPrimaryPartCFrame()

			for _, v in pairs(t97) do
				LocalPlayer.Character:PivotTo(v:GetPrimaryPartCFrame())
				openbox(v)
				openbox(v)
				task.wait(0.1)
			end

			LocalPlayer.Character:PivotTo(primaryPartCFrame)
		end

		voidwareInternal.Connections.AutoPlantBoxes = workspace:WaitForChild("Items").ChildAdded:Connect(function(W)
			if not Toggles.AutoOpenSeedBox.Value then
				return
			end

			if W.Name == "Seed Box" and W.ClassName == "Model" and W.PrimaryPart ~= nil then
				local l = LocalPlayer.Character:GetPrimaryPartCFrame()

				LocalPlayer.Character:PivotTo(W:GetPrimaryPartCFrame())
				openbox(W)
				openbox(W)
				LocalPlayer.Character:PivotTo(l)
			end
		end)
	elseif voidwareInternal.Connections.AutoPlantBoxes then
		pcall(function()
			voidwareInternal.Connections.AutoPlantBoxes:Disconnect()
			voidwareInternal.Connections.AutoPlantBoxes = nil
		end)
	end
end)
getMethod = function()
	local Value = Options.BringMethodValue and Options.BringMethodValue.Value or "New"

	if Value == "Ultra Fast" then
		return "ULTRA"
	end

	if Value == "Fast" then
		return "FAST"
	end

	return Value
end

local v950 = t9.Main:AddLeftGroupbox("Auto Chest", "inbox")

v950:AddDropdown("AutoChestLocation", {
	Text = "Bring Location",
	Values = {
		"Player",
		"Workbench"
	},
	Default = "Player"
})
v950:AddDropdown("AutoChestMode", {
	Text = "Loot Mode",
	Values = {
		"Simple",
		"Safe"
	},
	Default = "Safe"
})
v950:AddSlider("AutoChestRadius", {
	Text = "Loot Radius",
	Default = 5,
	Min = 3,
	Max = 10,
	Rounding = 1
})
v950:AddSlider("AutoChestDelay", {
	Text = "Chest Delay (sec)",
	Default = 0.1,
	Min = 0.05,
	Max = 1,
	Rounding = 2
})
v950:AddToggle("AutoChestToggle", {
	Text = "Enabled",
	Default = false
}):OnChanged(function(p337)
	if p337 then
		task.wait()

		local primaryPartCFrame

		if not (LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")) then
			voidwareInternal.Functions.Alert("Player not alive, cannot start AutoChest!", 3)
			Toggles.AutoChestToggle:SetValue(false)

			return
		end

		if Options.AutoChestLocation.Value == "Player" then
			primaryPartCFrame = LocalPlayer.Character:GetPrimaryPartCFrame()
		elseif Options.AutoChestLocation.Value == "Workbench" then
			primaryPartCFrame = handlers.Workbench
		end

		task.spawn(function()
			while Toggles.AutoChestToggle.Value and not lib.Unloaded do
				local Character = LocalPlayer.Character
				local Humanoid = Character and Character:FindFirstChild("Humanoid")

				if not Humanoid or Humanoid.Health <= 0 then
					voidwareInternal.Functions.Alert("Player died, disabling AutoChest", 3)
					Toggles.AutoChestToggle:SetValue(false)

					break
				end

				if Options.AutoChestMode.Value == "Simple" then
					for _, chest in pairs(voidwareInternal.Chests) do
						if not chest then
							continue
						end

						if not chest:IsA("Model") then
							continue
						end

						if not chest.PrimaryPart then
							continue
						end

						if voidwareInternal.Functions.IsChestOpened(chest) then
							continue
						else
							voidwareInternal.Functions.LootChest_Simple(chest, primaryPartCFrame, tonumber(Options.AutoChestRadius.Value))
							task.wait(Options.AutoChestDelay.Value)

							if Toggles.AutoChestToggle.Value then
								continue
							end
						end

						break
					end
				elseif Options.AutoChestMode.Value == "Safe" then
					for _, chest in pairs(voidwareInternal.Chests) do
						if chest and chest:IsA("Model") and chest.PrimaryPart and not voidwareInternal.Functions.IsChestOpened(chest) then
							voidwareInternal.Functions.Alert("[Auto Chest]: Looting " .. tostring(chest), 1)
							voidwareInternal.Functions.OpenChest(chest)
							task.wait(0.1)
						end
					end

					task.wait(1)
					voidwareInternal.Functions.CollectItems(primaryPartCFrame, tonumber(Options.AutoChestRadius.Value))
				end

				task.wait(1)
			end
		end)
	else
		local primaryPartCFrame

		if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
			if Options.AutoChestLocation.Value == "Player" then
				primaryPartCFrame = LocalPlayer.Character:GetPrimaryPartCFrame()
			elseif Options.AutoChestLocation.Value == "Workbench" then
				primaryPartCFrame = handlers.Workbench
			end

			if primaryPartCFrame then
				LocalPlayer.Character:PivotTo(primaryPartCFrame)
			end
		end
	end
end)
voidwareInternal.Functions.SafePivot = function(p338, p339)
	pcall(function()
		if p338:IsA("Model") then
			p338:PivotTo(p339)
		elseif p338:IsA("BasePart") then
			p338.CFrame = p339
		end
	end)
end
voidwareInternal.Functions.GetPosition = function(p340)
	if p340:IsA("Model") then
		local ok2, result = pcall(function()
			return p340:GetPivot()
		end)

		if ok2 and result then
			return result.p
		end

		local BasePart = p340:FindFirstChildWhichIsA("BasePart", true)

		if BasePart then
			return BasePart.Position
		end
	elseif p340:IsA("BasePart") then
		return p340.Position
	end

	return nil
end
voidwareInternal.Functions.GetCFrame = function(p341)
	if p341:IsA("Model") then
		local ok2, result = pcall(function()
			return p341:GetPivot()
		end)

		if ok2 and result then
			return result
		end

		local BasePart = p341:FindFirstChildWhichIsA("BasePart", true)

		if BasePart then
			return BasePart.CFrame
		end
	elseif p341:IsA("BasePart") then
		return p341.CFrame
	end

	return nil
end
voidwareInternal.Functions.LootChest_Simple = function(p342, p343, p344)
	voidwareInternal.Functions.Alert("[Auto Chest]: Looting " .. tostring(p342), 1)

	local LocalPlayer2 = game:GetService("Players").LocalPlayer
	local HumanoidRootPart2 = LocalPlayer2.Character and LocalPlayer2.Character:FindFirstChild("HumanoidRootPart")

	if not HumanoidRootPart2 then
		return
	end

	local CFrame_ = HumanoidRootPart2.CFrame

	getMethod()

	if p342.PrimaryPart then
		HumanoidRootPart2.CFrame = p342.PrimaryPart.CFrame + Vector3.new(0, 20, 0)
		voidwareInternal.Functions.OpenChest(p342)
		task.wait(0.1)
	end

	local ItemDrop = p342:FindFirstChild("ItemDrop")

	if ItemDrop and ItemDrop:IsA("BasePart") then
		for _, child in ipairs(workspace.Items:GetChildren()) do
			if not child.Name:lower():find("chest") then
				local v971 = voidwareInternal.Functions.GetPosition(child)

				if v971 and (v971 - ItemDrop.Position).Magnitude <= p344 then
					pcall(function()
						game:GetService("ReplicatedStorage").RemoteEvents.RequestStartDraggingItem:FireServer(child)
					end)
					task.wait(0.1)
					voidwareInternal.Functions.SafePivot(child, p343)
					HumanoidRootPart2.CFrame = CFrame_
					voidwareInternal.Functions.StopDrag(child)
				end
			end
		end
	end

	HumanoidRootPart2.CFrame = CFrame_
end
voidwareInternal.Functions.CollectItems = function(p345, p346)
	local LocalPlayer2 = game:GetService("Players").LocalPlayer
	local HumanoidRootPart2 = LocalPlayer2.Character and LocalPlayer2.Character:FindFirstChild("HumanoidRootPart")

	if not HumanoidRootPart2 then
		return
	end

	local CFrame_ = HumanoidRootPart2.CFrame
	local RequestStartDraggingItem = game:GetService("ReplicatedStorage").RemoteEvents.RequestStartDraggingItem

	getMethod()

	for _, child in ipairs(workspace.Items:GetChildren()) do
		if not child.Name:lower():find("chest") and (child:IsA("Model") or child:IsA("BasePart")) then
			local v978 = voidwareInternal.Functions.GetPosition(child)

			if v978 then
				local v979
				local huge = math.huge

				for _, child2 in ipairs(workspace.Items:GetChildren()) do
					if child2:IsA("Model") then
						if child2.Name:lower():find("chest") then
							local ItemDrop = child2:FindFirstChild("ItemDrop")

							if ItemDrop and ItemDrop:IsA("BasePart") then
								local Magnitude = (v978 - ItemDrop.Position).Magnitude

								if Magnitude < huge then
									v979 = ItemDrop
									huge = Magnitude
								end
							end
						end
					end
				end

				if v979 and huge <= p346 then
					local v985 = voidwareInternal.Functions.GetCFrame(child)

					if v985 then
						HumanoidRootPart2.CFrame = v985 * CFrame.new(0, 3, 0)
						task.wait(0.05)
						pcall(function()
							RequestStartDraggingItem:FireServer(child)
						end)
						task.wait(0.2)
						HumanoidRootPart2.CFrame = CFrame_ * CFrame.new(0, 3, 0)
						task.spawn(function()
							voidwareInternal.Functions.SafePivot(child, p345)
							voidwareInternal.Functions.StopDrag(child)
						end)
						task.wait(0.1)
					end
				end
			end
		end
	end
end
voidwareInternal.Functions.CreateSliderInputMiddleware = function(p347, p348)
	local metaName = p348.metaName
	local name = p348.name
	local default = p348.default
	local t98 = {}
	local obj4 = setmetatable({
		__listeners = {},
		Value = 0
	}, {
		__index = function(p349, p350)
			if p350 == "OnChanged" then
				return function(p351, p352)
					table.insert(p351.__listeners, p352)
					p352(p351.Value)
				end
			end

			if p350 == "SetValue" then
				return function(p353, p354)
					return t98:SetValue(p354)
				end
			end
		end,
		__call = function(p355, p356)
			if not tonumber(p356) then
				voidwareInternal.Functions.Alert("Invalid value for " .. tostring(name))
				p355:SetValue(p355.Value)

				return
			end

			local v991 = tonumber(p356)

			if p348.max ~= nil and tonumber(p348.max) ~= nil and p348.max < v991 then
				voidwareInternal.Functions.Alert("Its not recommended for the value to be over " .. tostring(p348.max) .. "!")
			end

			for _, listener in pairs(p355.__listeners) do
				pcall(listener, v991)
			end
		end
	})

	t98 = p347:AddInput(metaName, {
		Text = name,
		Default = tostring(default)
	}):OnChanged(function(p357)
		obj4(p357)
	end)

	return obj4
end

do
	local v994 = t9.Main:AddLeftGroupbox("Plant & Build Stuff", "leaf")
	local TweenService3 = game:GetService("TweenService")
	local t99 = {}
	local n22 = 300

	initializeParts = function()
		for i = 1, n22 do
			if n22 <= #t99 then
				break
			end

			local Part = Instance.new("Part")

			Part.Name = "BlueprintVisualizer"
			Part.Size = Vector3.new(2, 0.5, 2)
			Part.Color = Color3.fromRGB(0, 255, 0)
			Part.Material = Enum.Material.Neon
			Part.Anchored = true
			Part.CanCollide = false
			Part.Transparency = 1
			Part.Parent = workspace
			table.insert(t99, Part)
		end
	end
	cleanVisualiser = function(p358)
		for _, v in ipairs(t99) do
			if v then
				if p358 then
					v:Destroy()
				else
					TweenService3:Create(v, TweenInfo.new(0.35, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
						Transparency = 1
					}):Play()
				end
			end
		end

		if p358 then
			t99 = {}
		end
	end
	voidwareInternal.Temp.cleanVisualiser = cleanVisualiser
	movePart = function(p359, p360)
		TweenService3:Create(p359, TweenInfo.new(0.35, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
			CFrame = CFrame.new(p360),
			Transparency = 0.3
		}):Play()
	end

	local n23 = 1

	createVisPart = function(p361)
		if n23 > #t99 then
			return
		end

		local v1003 = t99[n23]

		n23 += 1
		movePart(v1003, p361)
	end
	visualisePlacement = function()
		if #t99 == 0 then
			initializeParts()
		end

		cleanVisualiser()
		n23 = 1

		local v1004 = shared.ISE_ACTIVE and voidwareInternal.Functions.ISEFunction ~= nil
		local Value = Options.PlantMethod and Options.PlantMethod.Value or "Circle"
		local alecCircle = workspace.Map:WaitForChild("Campground"):WaitForChild("alecCircle")

		if not alecCircle then
			return
		end

		local v1007 = getModelCenter(alecCircle)

		if not v1007 then
			return
		end

		local v1008 = Options.PlantHeight and tonumber(Options.PlantHeight.Value) or 0
		local t100 = {
			X = v1007.X,
			Y = v1007.Y + v1008 + (v1008 < 1 and 1 or 0),
			Z = v1007.Z
		}
		local v1010 = Options.InitialRadius and tonumber(Options.InitialRadius.Value) or 130
		local v1011 = v1010 + 100
		local v1012 = math.pi / (180 / (Options.AngleIncrement and tonumber(Options.AngleIncrement.Value) or 2))
		local v1013 = v1010 * v1012
		local n24 = 0

		if v1004 then
			n24 = tonumber(Options.PlantLimit.Value)
		else
			for _, child in pairs(workspace.Items:GetChildren()) do
				if child.Name == "Sapling" and child:IsA("Model") and child.PrimaryPart then
					n24 += 1
				end
			end
		end

		local v1017 = math.min(n24 > tonumber(Options.PlantLimit.Value) and n24 or tonumber(Options.PlantLimit.Value), n22)
		local n25 = 0

		if Value == "Circle" then
			local v1019 = v1010

			while v1019 <= v1011 and n25 < v1017 do
				for i = 1, math.floor(6.2831853071795862 / v1012) do
					if v1017 <= n25 then
						break
					end

					local v1021 = i * v1012
					local vector32 = Vector3.new(t100.X + v1019 * math.cos(v1021), t100.Y, t100.Z + v1019 * math.sin(v1021))

					n25 += 1
					createVisPart(vector32)
				end

				v1019 += 10
			end
		elseif Value == "Square" then
			local v1023 = v1010

			while v1023 <= v1011 and n25 < v1017 do
				local v1024 = v1023 * 2
				local v1025 = math.max(2, math.floor(v1024 / v1013))

				for i = 1, v1025 do
					if v1017 <= n25 then
						break
					end

					createVisPart(Vector3.new(t100.X - v1023 + (i - 1) / (v1025 - 1) * v1024, t100.Y, t100.Z - v1023))
					n25 += 1
				end

				for i = 1, v1025 - 1 do
					if v1017 <= n25 then
						break
					end

					createVisPart(Vector3.new(t100.X + v1023, t100.Y, t100.Z - v1023 + (i - 1) / (v1025 - 2) * v1024))
					n25 += 1
				end

				for i = v1025, 1, -1 do
					if v1017 <= n25 then
						break
					end

					createVisPart(Vector3.new(t100.X - v1023 + (v1025 - i) / (v1025 - 1) * v1024, t100.Y, t100.Z + v1023))
					n25 += 1
				end

				for i = v1025 - 1, 2, -1 do
					if v1017 <= n25 then
						break
					end

					createVisPart(Vector3.new(t100.X - v1023, t100.Y, t100.Z - v1023 + (v1025 - i) / (v1025 - 2) * v1024))
					n25 += 1
				end

				v1023 += 10
			end
		end
	end
	v994:AddSlider("InitialRadius", {
		Text = "Plant/Build Radius",
		Default = 130,
		Min = 10,
		Max = 300,
		Rounding = 1
	}):OnChanged(function()
		if Toggles.ShowBlueprint and Toggles.ShowBlueprint.Value then
			cleanVisualiser()
			task.delay(0.1, visualisePlacement)
		end
	end)
	v994:AddSlider("AngleIncrement", {
		Text = "Angle Increment",
		Default = 2,
		Min = 1,
		Max = 180,
		Rounding = 1
	}):OnChanged(function()
		if Toggles.ShowBlueprint and Toggles.ShowBlueprint.Value then
			cleanVisualiser()
			task.delay(0.1, visualisePlacement)
		end
	end)
	v994:AddSlider("PlantHeight", {
		Text = "Plant Height",
		Default = 0,
		Min = 0,
		Max = 50,
		Rounding = 1
	}):OnChanged(function()
		if Toggles.ShowBlueprint and Toggles.ShowBlueprint.Value then
			cleanVisualiser()
			task.delay(0.1, visualisePlacement)
		end
	end)
	voidwareInternal.Functions.CreateSliderInputMiddleware(v994, {
		metaName = "PlantLimit",
		name = "Plant/Build Limit",
		default = 250,
		max = 1000
	}):OnChanged(function()
		n22 = tonumber(Options.PlantLimit.Value)

		if Toggles.ShowBlueprint and Toggles.ShowBlueprint.Value then
			cleanVisualiser(true)
			task.delay(0.1, visualisePlacement)
		end
	end)
	n22 = tonumber(Options.PlantLimit.Value)
	v994:AddToggle("ShowBlueprint", {
		Text = "Show Blueprint",
		Default = false,
		Type = "Checkbox"
	})
	Toggles.ShowBlueprint:OnChanged(function(p362)
		if p362 then
			visualisePlacement()
		else
			cleanVisualiser()
		end
	end)
	v994:AddDropdown("PlantMethod", {
		Text = "Placement Method",
		Default = "Circle",
		Values = {
			"Circle",
			"Square",
			"One Place"
		},
		Multi = false
	}):OnChanged(function()
		if Toggles.ShowBlueprint then
			if Toggles.ShowBlueprint.Value then
				cleanVisualiser()
				task.delay(0.1, visualisePlacement)
			end
		end
	end)
	v994:AddButton("Plant Saplings", function()
		local Value = Options.PlantMethod and Options.PlantMethod.Value

		voidwareInternal.Functions.PlantSaplingsSpiral((Value or "Circle") == "One Place")
	end)

	local function v1031()
		local Inventory = game.Players.LocalPlayer:WaitForChild("Inventory")
		local v1033 = Options.PlantLimit ~= nil and Options.PlantLimit.Value and tonumber(Options.PlantLimit.Value) or 250

		ensureWallBlueprint = function()
			local t101 = {}

			for _, child in pairs(Inventory:GetChildren()) do
				if (child.Name == "Log Wall Blueprint" or child.Name == "Farm Plot Blueprint") and child.ClassName == "Model" and child.PrimaryPart then
					table.insert(t101, child)

					if v1033 <= #t101 then
						voidwareInternal.Functions.Alert("Limit reached! Stopping the gathering of blueprints...")

						break
					end
				end
			end

			return t101
		end

		local alecCircle = workspace.Map:WaitForChild("Campground"):WaitForChild("alecCircle")

		if not alecCircle then
			voidwareInternal.Functions.Alert("AlecCircle not found!", 5)

			return
		end

		local v1038 = getModelCenter(alecCircle)

		if not v1038 then
			voidwareInternal.Functions.Alert("AlecCircle has no parts to determine center!", 5)

			return
		end

		local v1039 = Options.InitialRadius and Options.InitialRadius.Value and tonumber(Options.InitialRadius.Value) or 80

		if v1039 > 80 then
			voidwareInternal.Functions.Alert("Set initial radius to 80 (Max)", 3)
			v1039 = 80
		end

		local v1040 = v1039 + 100

		placeWall = function(p363, p364, p365)
			print("Attempting to place at", p364)

			local t102 = {
				p363,
				{
					Valid = true,
					CFrame = CFrame.new(p364) * p365,
					Position = Vector3.new(p364.X, p364.Y, p364.Z)
				},
				p365
			}
			local response = game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlaceStructure"):InvokeServer(unpack(t102))

			if response and response.Success then
				warn(string.format("Placed wall at (%.1f, %.1f, %.1f)", p364.X, p364.Y, p364.Z))
			else
				warn("Failed to place wall: " .. (response and response.Error or "Unknown error"))
			end
		end

		local u1043 = ensureWallBlueprint()

		voidwareInternal.Functions.Alert("Placing " .. tostring(#u1043) .. " blueprints in square...")
		task.spawn(function()
			local v1044 = v1039

			while v1044 <= v1040 and not lib.Unloaded do
				if #u1043 == 0 then
					voidwareInternal.Functions.Alert("No Log Wall Blueprints available!", 5)

					break
				end

				local v1045 = v1044 * 2
				local v1046 = math.floor(v1045 / 10)

				if v1046 < 2 then
					v1046 = 2
				end

				local vector32 = Vector3.new(0, 0, -1)
				local cFrame = CFrame.lookAlong(Vector3.new(0, 0, 0), vector32)

				for i = 1, v1046 do
					local v1050 = v1038.Z - v1044
					local vector33 = Vector3.new(v1038.X - v1044 + (i - 1) / (v1046 - 1) * v1045, v1038.Y + (Options.PlantHeight and Options.PlantHeight.Value and tonumber(Options.PlantHeight.Value) or 0), v1050)
					local v1052 = table.remove(u1043, 1)

					if v1052 and v1052.Parent and v1052.PrimaryPart then
						placeWall(v1052, vector33, cFrame)
						task.wait(0.1)

						if #u1043 == 0 then
							u1043 = ensureWallBlueprint()

							if #u1043 == 0 then
								voidwareInternal.Functions.Alert("No more Log Wall Blueprints available!", 5)

								break
							end
						end
					end
				end

				local vector33 = Vector3.new(1, 0, 0)
				local cFrame2 = CFrame.lookAlong(Vector3.new(0, 0, 0), vector33)

				for i = 1, v1046 - 1 do
					local v1056 = v1038.Z - v1044 + (i - 1) / (v1046 - 2) * v1045
					local vector34 = Vector3.new(v1038.X + v1044, v1038.Y + (Options.PlantHeight and Options.PlantHeight.Value and tonumber(Options.PlantHeight.Value) or 0), v1056)
					local v1058 = table.remove(u1043, 1)

					if v1058 and v1058.Parent and v1058.PrimaryPart then
						placeWall(v1058, vector34, cFrame2)
						task.wait(0.1)

						if #u1043 == 0 then
							u1043 = ensureWallBlueprint()

							if #u1043 == 0 then
								voidwareInternal.Functions.Alert("No more Log Wall Blueprints available!", 5)

								break
							end
						end
					end
				end

				local vector34 = Vector3.new(0, 0, 1)
				local cFrame3 = CFrame.lookAlong(Vector3.new(0, 0, 0), vector34)

				for i = v1046, 2, -1 do
					local v1062 = v1038.Z + v1044
					local vector35 = Vector3.new(v1038.X - v1044 + (v1046 - i) / (v1046 - 1) * v1045, v1038.Y + (Options.PlantHeight and Options.PlantHeight.Value and tonumber(Options.PlantHeight.Value) or 0), v1062)
					local v1064 = table.remove(u1043, 1)

					if v1064 and v1064.Parent and v1064.PrimaryPart then
						placeWall(v1064, vector35, cFrame3)
						task.wait(0.1)

						if #u1043 == 0 then
							u1043 = ensureWallBlueprint()

							if #u1043 == 0 then
								voidwareInternal.Functions.Alert("No more Log Wall Blueprints available!", 5)

								break
							end
						end
					end
				end

				local vector35 = Vector3.new(-1, 0, 0)
				local cFrame4 = CFrame.lookAlong(Vector3.new(0, 0, 0), vector35)

				for i = v1046 - 1, 2, -1 do
					local v1068 = v1038.Z - v1044 + (v1046 - i) / (v1046 - 2) * v1045
					local vector36 = Vector3.new(v1038.X - v1044, v1038.Y + (Options.PlantHeight and Options.PlantHeight.Value and tonumber(Options.PlantHeight.Value) or 0), v1068)
					local v1070 = table.remove(u1043, 1)

					if v1070 and v1070.Parent and v1070.PrimaryPart then
						placeWall(v1070, vector36, cFrame4)
						task.wait(0.1)

						if #u1043 == 0 then
							u1043 = ensureWallBlueprint()

							if #u1043 == 0 then
								voidwareInternal.Functions.Alert("No more Log Wall Blueprints available!", 5)

								break
							end
						end
					end
				end

				v1044 += 10
				task.wait(1)
			end

			if v1040 < v1044 then
				voidwareInternal.Functions.Alert("Reached maximum radius for placing walls!", 5)
			end
		end)
	end
	local function v1071()
		if (Options.PlantMethod and Options.PlantMethod.Value or "Circle") == "Square" then
			v1031()

			return
		end

		local Inventory = game.Players.LocalPlayer:WaitForChild("Inventory")
		local v1073 = Options.PlantLimit ~= nil and Options.PlantLimit.Value and tonumber(Options.PlantLimit.Value) or 250

		ensureWallBlueprint = function()
			local t103 = {}

			for _, child in pairs(Inventory:GetChildren()) do
				if (child.Name == "Log Wall Blueprint" or child.Name == "Farm Plot Blueprint") and child.ClassName == "Model" and child.PrimaryPart then
					table.insert(t103, child)

					if v1073 <= #t103 then
						voidwareInternal.Functions.Alert("Limit reached! Stopping the gathering of blueprints...")

						break
					end
				end
			end

			return t103
		end

		local alecCircle = workspace.Map:WaitForChild("Campground"):WaitForChild("alecCircle")

		if not alecCircle then
			voidwareInternal.Functions.Alert("AlecCircle not found!", 5)

			return
		end

		local v1078 = getModelCenter(alecCircle)

		if not v1078 then
			voidwareInternal.Functions.Alert("AlecCircle has no parts to determine center!", 5)

			return
		end

		local v1079 = Options.InitialRadius and Options.InitialRadius.Value and tonumber(Options.InitialRadius.Value) or 80

		if v1079 > 80 then
			voidwareInternal.Functions.Alert("Set initial radius to 80 (Max)", 3)
			v1079 = 80
		end

		local v1080 = v1079 + 100

		placeWall = function(p366, p367, p368)
			print("Attempting to place at", p367)

			local t104 = {
				p366,
				{
					Valid = true,
					CFrame = CFrame.new(p367) * p368,
					Position = vector.create(p367.X, p367.Y, p367.Z)
				},
				p368
			}
			local response = game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlaceStructure"):InvokeServer(unpack(t104))

			if response and response.Success then
				warn(string.format("Placed wall at (%.1f, %.1f, %.1f)", p367.X, p367.Y, p367.Z))
			else
				warn("Failed to place wall: " .. (response and response.Error or "Unknown error"))
			end
		end

		local u1084 = ensureWallBlueprint()

		voidwareInternal.Functions.Alert("Placing " .. tostring(#u1084) .. " blueprints...")
		task.spawn(function()
			local v1085 = v1079

			while v1085 <= v1080 and not lib.Unloaded do
				if #u1084 == 0 then
					voidwareInternal.Functions.Alert("No Log Wall Blueprints available!", 5)

					break
				end

				local v1086 = math.floor(6.2831853071795862 * v1085 / 10)
				local v1087 = 6.2831853071795862 / v1086

				for i = 1, v1086 do
					local v1089 = i * v1087
					local v1090 = v1078.X + v1085 * math.cos(v1089)
					local v1091 = v1078.Z + v1085 * math.sin(v1089)
					local vector32 = Vector3.new(v1090, v1078.Y + (Options.PlantHeight and Options.PlantHeight.Value and tonumber(Options.PlantHeight.Value) or 0), v1091)

					if vector32 then
						local v1093 = table.remove(u1084, 1)

						if v1093 and v1093.Parent and v1093.PrimaryPart then
							local Unit = (Vector3.new(v1090, 0, v1091) - Vector3.new(v1078.X, 0, v1078.Z)).Unit
							local cFrame = CFrame.lookAlong(Vector3.new(0, 0, 0), Unit)

							placeWall(v1093, vector32, cFrame)
							task.wait(0.1)

							if #u1084 == 0 then
								u1084 = ensureWallBlueprint()

								if #u1084 == 0 then
									voidwareInternal.Functions.Alert("No more Log Wall Blueprints available!", 5)

									break
								end
							end
						end
					else
						voidwareInternal.Functions.Alert(string.format("Invalid ground at (%.1f, %.1f, %.1f)", v1090, v1078.Y + (Options.PlantHeight and Options.PlantHeight.Value and tonumber(Options.PlantHeight.Value) or 0), v1091), 3)
					end
				end

				v1085 += 10
				task.wait(1)
			end

			if v1080 < v1085 then
				voidwareInternal.Functions.Alert("Reached maximum radius for placing walls!", 5)
			end
		end)
	end

	v994:AddButton("Build Log Walls in Circle", function()
		v1071()
	end)
end

local v1096 = t9.Main:AddLeftGroupbox("Bring Settings", "settings")

v1096:AddToggle("UseFreecamForBring", {
	Text = "Use Freecam for Bring Items",
	Default = true
})
v1096:AddToggle("DontStopDrag", {
	Text = "Untouchable by Others",
	Default = false,
	Desc = "Makes the brought items untouchable by other players"
})
v1096:AddDropdown("BringMethodValue", {
	Text = "Bring Method",
	Default = "Ultra Fast",
	Values = {
		"Slow",
		"Fast",
		"Ultra Fast"
	},
	Multi = false
})
v1096:AddDropdown("BringSettingsLocation", {
	Text = "Bring Location",
	Values = {
		"Player",
		"Workbench",
		"Fire"
	},
	Default = "Player"
})
voidwareInternal.Functions.CreateBringSettingsDropdown = function()
end
voidwareInternal.Functions.CreateSliderInputMiddleware(v1096, {
	metaName = "MaxPerItem",
	name = "Max Per Item",
	default = 100,
	max = 500
})
voidwareInternal.Functions.CreateSliderInputMiddleware(v1096, {
	metaName = "BringCooldown",
	name = "Bring Cooldown",
	default = 1,
	max = 10
})
v1096:AddToggle("NoBringLimit", {
	Text = "No Bring Amount Limit",
	Default = false
}):OnChanged(function(p369)
	if p369 then
		voidwareInternal.Functions.Alert("Warning this might result into lag spikes/fps drops!", 3)
	end
end)
voidwareInternal.Functions.CreateSliderInputMiddleware(v1096, {
	metaName = "BringHeight",
	name = "Bring Height",
	default = 20,
	max = 100
})
voidwareInternal.Functions.GetNetworkStatus = function(p370)
	local ok2, result = pcall(function()
		if p370.PrimaryPart then
			return isnetworkowner(p370.PrimaryPart)
		end

		return false
	end)

	return ok2 and result
end
voidwareInternal.Functions.RequestDrag = function(p371)
	game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(p371)

	local ok2, result = pcall(function()
		if p371.PrimaryPart then
			return isnetworkowner(p371.PrimaryPart)
		end

		return false
	end)

	if ok2 then
		task.spawn(function()
			for i = 1, 30 do
				task.wait(0.1)
				pcall(function()
					game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(p371)
				end)
			end
		end)

		return result
	end

	print(p371, result)

	return true
end
voidwareInternal.Functions.StopDrag = function(p372)
	if Toggles.DontStopDrag ~= nil then
		if Toggles.DontStopDrag.Value then
			return
		end
	end

	game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("StopDraggingItem"):FireServer(p372)
end
voidwareInternal.Functions.GetBringLocation = function()
	local Value = Options.BringSettingsLocation and Options.BringSettingsLocation.Value or "Player"
	local v1103

	if Value == "Player" then
		v1103 = LocalPlayer.Character and LocalPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0) or CurrentCamera.CFrame + Vector3.new(0, 10, 0)
	else
		v1103 = handlers[Value]()

		if v1103 then
			v1103 += Vector3.new(0, Options.BringHeight and Options.BringHeight.Value and tonumber(Options.BringHeight.Value) or 0, 0)
		end
	end

	if v1103 then
		return v1103
	end

	voidwareInternal.Functions.Alert("Critical error in finding a location to bring the items â��")
end
translate = function(p373)
	return lib.GetTranslation ~= nil and type(lib.GetTranslation) == "function" and lib:GetTranslation(p373) or p373
end

local u1104

voidwareInternal.Functions.CreateStopButton = function(p374)
	if u1104 then
		pcall(function()
			u1104:Clean()
		end)
	end

	assert(p374 ~= nil and type(p374) == "function", "cancelFunc not set or not 'function'")

	local LocalPlayer2 = Players.LocalPlayer
	local v1106 = t10.new()

	pcall(function()
		for _, v in LocalPlayer2.PlayerGui:GetChildren() do
			if v.Name == "StopButtonGUI" then
				v:Destroy()
			end
		end
	end)

	local ScreenGui = Instance.new("ScreenGui")

	ScreenGui.Name = "StopButtonGUI"
	ScreenGui.ResetOnSpawn = false
	ScreenGui.Parent = LocalPlayer2:WaitForChild("PlayerGui")

	local TextButton = Instance.new("TextButton")

	TextButton.Size = UDim2.new(0, 100, 0, 40)
	TextButton.Position = UDim2.new(0.5, 0, 1, -60)
	TextButton.AnchorPoint = Vector2.new(0.5, 1)
	TextButton.Text = translate("Stop")
	TextButton.TextSize = 24
	TextButton.Font = Enum.Font.FredokaOne
	TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
	TextButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
	TextButton.BorderSizePixel = 0

	local UICorner = Instance.new("UICorner")

	UICorner.CornerRadius = UDim.new(0, 12)
	UICorner.Parent = TextButton
	TextButton.Parent = ScreenGui

	if not UserInputService.TouchEnabled or UserInputService.MouseEnabled then
		local TextLabel = Instance.new("TextLabel")

		TextLabel.Size = UDim2.new(0, 24, 0, 24)
		TextLabel.Position = UDim2.new(1, -12, 0, -12)
		TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
		TextLabel.Text = "P"
		TextLabel.TextSize = 18
		TextLabel.Font = Enum.Font.FredokaOne
		TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
		TextLabel.BorderSizePixel = 0

		local UICorner2 = Instance.new("UICorner")

		UICorner2.CornerRadius = UDim.new(0.5, 0)
		UICorner2.Parent = TextLabel
		TextLabel.Parent = TextButton
	end

	u1104 = v1106
	v1106:Add(function()
		pcall(p374)
	end)
	v1106:Add(function()
		pcall(function()
			for _, v in LocalPlayer2.PlayerGui:GetChildren() do
				if v.Name == "StopButtonGUI" then
					v:Destroy()
				end
			end
		end)
	end)
	v1106:Add(TextButton.Activated:Connect(function()
		local ok2, result = pcall(function()
			ScreenGui:Destroy()
		end)

		if not ok2 then
			warn(result)
		end

		v1106:Clean()
		pcall(p374, true)
		u1104 = nil
		pcall(function()
			for _, v in LocalPlayer2.PlayerGui:GetChildren() do
				if v.Name == "StopButtonGUI" then
					v:Destroy()
				end
			end
		end)
		voidwareInternal.Functions.Alert("Process stopped by Stop button!", 3)
	end))
	v1106:Add(UserInputService.InputBegan:Connect(function(input, gameProcessed)
		if not gameProcessed then
			if input.KeyCode == Enum.KeyCode.P then
				pcall(function()
					ScreenGui:Destroy()
				end)
				v1106:Clean()
				pcall(p374, true)
				u1104 = nil
				pcall(function()
					for _, v in LocalPlayer2.PlayerGui:GetChildren() do
						if v.Name == "StopButtonGUI" then
							v:Destroy()
						end
					end
				end)
				voidwareInternal.Functions.Alert("Process stopped by keybind (P)!", 3)
			end
		end
	end))
	v1106:Add(function()
		pcall(function()
			ScreenGui:Destroy()
		end)
	end)

	return v1106
end

local UserInputService2 = game:GetService("UserInputService")
local Players2 = game:GetService("Players")
local RunService2 = game:GetService("RunService")
local ReplicatedStorage2 = game:GetService("ReplicatedStorage")
local RemoteEvents2 = ReplicatedStorage2:WaitForChild("RemoteEvents")

voidwareInternal.Functions.BringItems = function(p375, p376, p377, p378, p379, p380)
	if cleanup_ then
		cleanup_()
	end

	local LocalPlayer2 = game.Players.LocalPlayer
	local t106 = {}
	local Value = Options.MaxPerItem and Options.MaxPerItem.Value
	local v1130 = tonumber(Value or 10)

	if p377 or Toggles.NoBringLimit.Value then
		v1130 = math.huge
	end

	local v1131 = tonumber(Options.BringCooldown and Options.BringCooldown.Value or 1) / 10
	local v1132 = p380 or voidwareInternal.Functions.GetBringLocation()

	if not v1132 then
		voidwareInternal.Functions.Alert("Critical error in finding a location to bring the items!", 5)

		local function v1133()
		end

		return v1133
	end

	local Value2 = Options.BringSettingsLocation and Options.BringSettingsLocation.Value or "Player"
	local v1135 = getMethod()

	if p378 and LocalPlayer2.Character then
		if LocalPlayer2.Character:FindFirstChildOfClass("Humanoid") and LocalPlayer2.Character.Humanoid.Health == 0 then
			voidwareInternal.Functions.Alert("Cannot bring fuel items while dead!", 5)

			local function v1136()
			end

			return v1136
		end
	end

	local t107 = {}

	for _, v in pairs(p376) do
		if voidwareInternal[v] then
			t107[v] = t107[v] or 0

			for _, v3 in pairs(voidwareInternal[v]) do
				if v1130 <= t107[v] then
					break
				end

				if v3 and v3.Parent and v3:IsDescendantOf(workspace) and v3.PrimaryPart then
					t107[v] += 1
					table.insert(t106, v3)
				end
			end
		else
			warn("Not found: " .. tostring(v))
		end
	end

	if #t106 == 0 then
		if not p379 then
			voidwareInternal.Functions.Alert("No items found to bring! Try exploring the map and try again :D", 5)
		end

		local function v1142()
		end

		return v1142
	end

	local HumanoidRootPart2 = LocalPlayer2.Character and LocalPlayer2.Character:FindFirstChild("HumanoidRootPart")

	if HumanoidRootPart2 and #t106 < 200 then
		if p378 then
			table.sort(t106, function(p381, p382)
				return (tonumber(p381:GetAttribute("BurnFuel")) or 0) > (tonumber(p382:GetAttribute("BurnFuel")) or 0)
			end)
		else
			table.sort(t106, function(p383, p384)
				return (p383.PrimaryPart.Position - HumanoidRootPart2.Position).Magnitude < (p384.PrimaryPart.Position - HumanoidRootPart2.Position).Magnitude
			end)
		end

		local v1144 = v1130

		if v1144 < #t106 then
			t106 = table.move(t106, 1, v1144, 1, {})
		end
	end

	if not (Options.LogCleanupBatches and Options.LogCleanupBatches.Value) then
	end

	local v1145 = splitIntoBatches(t106, v1135 == "ULTRA" and 10 or 1)
	local u1146
	local u1147 = false
	local n26 = 50
	local n27 = 0.1
	local vector32 = Vector3.new()
	local vector2 = Vector2.new()
	local cFrame = LocalPlayer2.Character and LocalPlayer2.Character:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0)
	local v1153 = t10.new()
	local u1154 = true
	local v1155 = voidwareInternal.Functions.CreateStopButton(function(p385)
		u1154 = false

		if p385 then
			if p379 and type(p379) == "function" then
				pcall(p379)
			end
		end

		v1153:Clean()
	end)

	v1153:Add(function()
		v1155:Clean()
	end)
	EnableFreecam = function()
		if not Toggles.UseFreecamForBring.Value or u1147 then
			return
		end

		u1147 = true
		workspace.CurrentCamera.CameraType = Enum.CameraType.Scriptable
		workspace.CurrentCamera.CFrame = workspace.CurrentCamera.CFrame
		u1146 = v1153:Add(RunService2.RenderStepped:Connect(function(W)
			local d = Vector3.new((UserInputService2:IsKeyDown(Enum.KeyCode.D) and 1 or 0) - (UserInputService2:IsKeyDown(Enum.KeyCode.A) and 1 or 0), (UserInputService2:IsKeyDown(Enum.KeyCode.E) and 1 or 0) - (UserInputService2:IsKeyDown(Enum.KeyCode.Q) and 1 or 0), (UserInputService2:IsKeyDown(Enum.KeyCode.S) and 1 or 0) - (UserInputService2:IsKeyDown(Enum.KeyCode.W) and 1 or 0))

			vector32 = d * n26

			local G = UserInputService2:GetMouseDelta() * n27

			vector2 = vector2 - Vector2.new(G.X, G.Y)

			local M = math.rad(vector2.X)
			local p = math.clamp(math.rad(vector2.Y), -math.pi / 2, math.pi / 2)
			local l = CFrame.Angles(0, M, 0) * CFrame.Angles(p, 0, 0)

			workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position) * l
			workspace.CurrentCamera.CFrame = workspace.CurrentCamera.CFrame + (l * vector32 * W)
		end))
		UserInputService2.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition
		voidwareInternal.Functions.Alert("Freecam enabled for item bringing", 3)
	end
	DisableFreecam = function()
		if not u1147 then
			return
		end

		u1147 = false

		if u1146 then
			u1146:Disconnect()
		end

		workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
		workspace.CurrentCamera.CameraSubject = LocalPlayer2.Character and LocalPlayer2.Character:FindFirstChild("Humanoid") or workspace.CurrentCamera.CameraSubject
		UserInputService2.MouseBehavior = Enum.MouseBehavior.Default
		voidwareInternal.Functions.Alert("Freecam disabled", 3)
	end

	local Character = LocalPlayer2.Character
	local HumanoidRootPart3 = Character and Character:FindFirstChild("HumanoidRootPart")
	local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

	processBatch = function(p386)
		for _, v in ipairs(p386) do
			if not u1154 then
				continue
			end

			if not v or not v.Parent or not v:IsDescendantOf(workspace) or not v.PrimaryPart then
				continue
			end

			if v1135 ~= "ULTRA" and (not HumanoidRootPart3 or not Humanoid) then
				voidwareInternal.Functions.Alert("Player character or humanoid not found!", 3)

				continue
			end

			if v1135 ~= "ULTRA" then
				Humanoid.PlatformStand = true
			end

			local primaryPartCFrame = v:GetPrimaryPartCFrame()
			local v1167 = primaryPartCFrame.Position + Vector3.new(0, 10, 0)

			pcall(function()
				if v1135 ~= "ULTRA" then
					HumanoidRootPart3.CFrame = CFrame.new(v1167)
				end
			end)
			RunService2.Heartbeat:Wait()

			local v1168 = v1135 == "FAST" and {
				0,
				90,
				180,
				270
			} or {
				0,
				45,
				90,
				135,
				180,
				225,
				270,
				315
			}

			if v1135 ~= "ULTRA" then
				for i = 1, 1 do
					for _, v3 in ipairs(v1168) do
						if not u1154 then
							break
						end

						local v1172 = math.rad(v3)
						local vector33 = Vector3.new(math.cos(v1172) * 5, 10, math.sin(v1172) * 5)

						pcall(function()
							HumanoidRootPart3.CFrame = CFrame.new(primaryPartCFrame.Position + vector33)
						end)
						RunService2.Heartbeat:Wait()
					end
				end
			end

			if not u1154 then
				return
			end

			if pcall(function()
				RemoteEvents2:WaitForChild("RequestStartDraggingItem"):FireServer(v)
			end) then
				pcall(function()
					if v1135 ~= "ULTRA" then
						HumanoidRootPart3.CFrame = CFrame.new(v1132.Position + Vector3.new(0, 10, 0))
					end
				end)
				RunService2.Heartbeat:Wait()
				pcall(function()
					if v1135 == "ULTRA" and Value2 == "Player" and not p380 then
						local Position = v1132.Position
						local v1175 = #p386
						local v1176 = table.find(p386, v)
						local v1177 = (v1176 or 1) / v1175 * math.pi * 2

						v:PivotTo(CFrame.new(Position + Vector3.new(math.cos(v1177) * 7, 0, math.sin(v1177) * 7)))
					else
						v:PivotTo(v1132)
					end
				end)
				RunService2.Heartbeat:Wait()

				if v1135 ~= "ULTRA" then
					Humanoid.PlatformStand = false
				end

				pcall(voidwareInternal.Functions.StopDrag, v)
			else
				voidwareInternal.Functions.Alert("Failed to drag " .. v.Name, 3)
				Humanoid.PlatformStand = false
			end
		end
	end
	voidwareInternal.Functions.Alert("Bringing " .. #t106 .. " items to " .. tostring(Options.BringSettingsLocation.Value) .. "!", 5)

	if v1135 ~= "ULTRA" then
		EnableFreecam()
	end

	local t108 = {}

	for i, v in ipairs(v1145) do
		t108[i] = coroutine.create(function()
			processBatch(v)
		end)
	end

	for _, v in ipairs(t108) do
		coroutine.resume(v)
	end

	v1153:Add(task.spawn(function()
		for _, v in ipairs(t108) do
			while coroutine.status(v) ~= "dead" do
				task.wait()
			end
		end

		DisableFreecam()

		if LocalPlayer2.Character then
			if LocalPlayer2.Character:FindFirstChild("HumanoidRootPart") then
				pcall(function()
					if v1135 ~= "ULTRA" then
						LocalPlayer2.Character.HumanoidRootPart.CFrame = cFrame
					end
				end)
			end
		end

		pcall(function()
			LocalPlayer2.Character:FindFirstChildOfClass("Humanoid").PlatformStand = false
		end)
		u1154 = false
		cleanup_ = nil
		v1153:Clean()
	end))
	cleanup = function()
		u1154 = false
		v1153:Clean()
		DisableFreecam()

		if LocalPlayer2.Character then
			if LocalPlayer2.Character:FindFirstChild("HumanoidRootPart") then
				if LocalPlayer2.Character:FindFirstChildOfClass("Humanoid") then
					pcall(function()
						if v1135 ~= "ULTRA" then
							LocalPlayer2.Character.HumanoidRootPart.CFrame = cFrame
						end

						LocalPlayer2.Character.Humanoid.PlatformStand = false
					end)
				end
			end
		end

		cleanup_ = nil

		if not p379 then
			voidwareInternal.Functions.Alert("Bring Items process stopped!", 3)
		end
	end
	cleanup_ = cleanup

	return cleanup
end

local v1185 = t9.Main:AddLeftGroupbox("Bring Cultists", "person-standing")

voidwareInternal.Functions.CreateCustomDropdown(v1185, "BringCultistDropdown", {
	Text = "Cultist Choice",
	Values = t23,
	Multi = true,
	Default = "ALL_OPTIONS"
})
v1185:AddButton("Bring Cultists", function()
	voidwareInternal.Functions.BringItems("Cultists", Options.BringCultistDropdown.Value)
end)

local v1186 = t9.Main:AddLeftGroupbox("Bring Meteor Items", "asterisk")

voidwareInternal.Functions.CreateCustomDropdown(v1186, "MeteorItemsDropdown", {
	Text = "Items Choice",
	Values = {
		"Raw Obsidiron Ore",
		"Gold Shard",
		"Meteor Shard",
		"Scalding Obsidiron Ingot"
	},
	Multi = true,
	Default = {
		"Raw Obsidiron Ore",
		"Meteor Shard",
		"Scalding Obsidiron Ingot"
	}
})
v1186:AddButton("Bring Meteor Items", function()
	voidwareInternal.Functions.BringItems("MeteorItems", Options.MeteorItemsDropdown.Value)
end)

local v1187 = t9.Main:AddLeftGroupbox("Bring Fuel [BETA]", "flame")

voidwareInternal.Functions.CreateBringSettingsDropdown(v1187)
voidwareInternal.Functions.CreateCustomDropdown(v1187, "BringFuelDropdown", {
	Text = "Fuel",
	Values = t15,
	Multi = true,
	Default = {
		"Coal",
		"Biofuel",
		"Oil Barrel",
		"Fuel Canister",
		"Log",
		"Chair"
	}
})
v1187:AddButton("Bring Fuel [BETA]", function()
	voidwareInternal.Functions.BringItems("Fuel", Options.BringFuelDropdown.Value, nil, true)
end)
v1187:AddButton("Bring Logs [BETA]", function()
	voidwareInternal.Functions.BringItems("Fuel", { "Log" }, true)
end)

do
	local v1188 = t9.Main:AddLeftGroupbox("Bring Food", "carrot")

	voidwareInternal.Functions.CreateBringSettingsDropdown(v1188)

	local v1189 = t16

	pcall(function()
		table.remove(v1189, table.find(v1189, "MedKit"))
		table.remove(v1189, table.find(v1189, "Bandage"))
	end)
	voidwareInternal.Functions.CreateCustomDropdown(v1188, "BringFoodDropdown", {
		Text = "Food",
		Values = v1189,
		Multi = true,
		Default = {
			"Carrot",
			"Apple",
			"Cake"
		}
	})
	v1188:AddButton("Bring Food", function()
		voidwareInternal.Functions.BringItems("Food", Options.BringFoodDropdown.Value)
	end)
end

local v1190 = t9.Main:AddLeftGroupbox("Bring Healing", "cross")

voidwareInternal.Functions.CreateBringSettingsDropdown(v1190)
voidwareInternal.Functions.CreateCustomDropdown(v1190, "BringHealingDropdown", {
	Text = "Healing",
	Values = {
		"MedKit",
		"Bandage"
	},
	Multi = true,
	Default = {}
})
v1190:AddButton("Bring Healing", function()
	voidwareInternal.Functions.BringItems("Healing", Options.BringHealingDropdown.Value)
end)

local v1191 = t9.Main:AddLeftGroupbox("Bring Gears", "cog")

voidwareInternal.Functions.CreateBringSettingsDropdown(v1191)
voidwareInternal.Functions.CreateCustomDropdown(v1191, "BringGearsDropdown", {
	Text = "Gears",
	Values = t14,
	Multi = true,
	Default = t14
})
v1191:AddButton("Bring Gears", function()
	voidwareInternal.Functions.BringItems("Gears", Options.BringGearsDropdown.Value)
end)

local v1192 = t9.Main:AddLeftGroupbox("Bring Guns & Armor", "biceps-flexed")

voidwareInternal.Functions.CreateBringSettingsDropdown(v1192)
voidwareInternal.Functions.CreateCustomDropdown(v1192, "BringGunsArmorDropdown", {
	Text = "Guns & Armor",
	Values = t17,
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
		"Riot Shield"
	}
})
v1192:AddButton("Bring Guns & Armor", function()
	voidwareInternal.Functions.BringItems("Guns & Armor", Options.BringGunsArmorDropdown.Value)
end)

local v1193 = t9.Main:AddLeftGroupbox("Bring Others", "circle-question-mark")

voidwareInternal.Functions.CreateBringSettingsDropdown(v1193)
voidwareInternal.Functions.CreateCustomDropdown(v1193, "BringOthersDropdown", {
	Text = "Others",
	Values = t18,
	Multi = true,
	Default = {
		"Diamond",
		"Gem of the Forest Fragment"
	}
})
v1193:AddButton("Bring Others", function()
	voidwareInternal.Functions.BringItems("Others", Options.BringOthersDropdown.Value)
end)

local v1194 = t9.Main:AddLeftGroupbox("Entity Godmode", "brick-wall-shield")

v1194:AddButton("Become Invincible", function()
	if not u568 then
		voidwareInternal.Functions.Alert(s1, 3)

		return
	end

	voidwareInternal.Functions.Alert("You are now invincible 🔥 You also can't die from hunger!", 3)

	local DamagePlayer = game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):FindFirstChild("DamagePlayer")

	if DamagePlayer then
		DamagePlayer:FireServer(-math.huge)
	end
end, "Makes you unhitable by other entities \n You also can't die from hunger 🔥")
v1194:AddToggle("EntityGodmode", {
	Text = "Enabled",
	Default = false
})
v1194:AddSlider("HipHeightChanger", {
	Text = "Hip Height Changer",
	Default = 20,
	Min = 1,
	Max = 50,
	Rounding = 1
})
Toggles.EntityGodmode:OnChanged(function(p387)
	if p387 then
		voidwareInternal.Functions.Alert("Its recommended for the hip height to be at least 25", 2)
		lib:GiveSignal(LocalPlayer.Character:FindFirstChildOfClass("Humanoid"):GetPropertyChangedSignal("HipHeight"):Connect(function()
			if not Toggles.EntityGodmode or not Toggles.EntityGodmode.Value then
				return
			end

			LocalPlayer.Character:FindFirstChildOfClass("Humanoid").HipHeight = tonumber(Options.HipHeightChanger.Value)
		end))
		LocalPlayer.Character:FindFirstChildOfClass("Humanoid").HipHeight = tonumber(Options.HipHeightChanger.Value)
	else
		pcall(function()
			task.canel(nil)
		end)
		LocalPlayer.Character:FindFirstChildOfClass("Humanoid").HipHeight = 0
	end
end)
Options.HipHeightChanger:OnChanged(function()
	if not Toggles.EntityGodmode.Value then
		return
	end

	LocalPlayer.Character:FindFirstChildOfClass("Humanoid").HipHeight = tonumber(Options.HipHeightChanger.Value)
end)

local t109 = {
	"Small Tree",
	"Snowy Small Tree",
	"Corrupted Small Tree",
	"Fairy Small Tree",
	"Small Apple Tree",
	"Northern Pine",
	"Dead Tree",
	"Small Webbed Tree"
}
local Value = t19

do
	local Aura = t9.Main:AddLeftGroupbox("Aura", "sword")

	Aura:AddToggle("KillAuraToggle", {
		Text = "Kill Aura",
		Default = false
	})
	Aura:AddToggle("IceAuraToggle", {
		Text = "Ice Aura",
		Default = false
	})
	Aura:AddToggle("OreAuraToggle", {
		Text = "Ore Aura",
		Default = false
	})
	Aura:AddToggle("RangeCircleToggle", {
		Text = "Range Circle",
		Default = false
	}):AddColorPicker("RangeCircleColor", {
		Default = Color3.fromRGB(255, 149, 0)
	})

	local MeshPart

	createRangeCircle = function()
		local ok2 = pcall(function()
			MeshPart = Instance.new("MeshPart")
			MeshPart.Name = "RangeCircle"
			MeshPart.MeshId = "rbxassetid://3726303797"
			MeshPart.Color = Color3.fromRGB(255, 255, 255)
			MeshPart.CanCollide = false
			MeshPart.CanQuery = false
			MeshPart.Anchored = true
			MeshPart.Material = Enum.Material.Neon
			MeshPart.Size = Vector3.new(0.7, 0.01, 0.7)
			MeshPart.Parent = CurrentCamera
		end)

		if not ok2 then
			pcall(function()
				if MeshPart then
					MeshPart:Destroy()
					MeshPart = nil
				end

				voidwareInternal.Functions.Alert("There was an error creating the circle. Disabling...", 2)
			end)
		end

		return ok2, MeshPart
	end

	local t110 = {
		Range = 10,
		RangeType = "Aura",
		Object = MeshPart,
		Color = Color3.fromRGB(255, 255, 255),
		update = function(p388, p389)
			(function()
				if p389 ~= nil and p389 == true and not (p388.Object ~= nil and p388.Object.Parent ~= nil) and not (MeshPart ~= nil and MeshPart.Parent ~= nil) and not CurrentCamera:FindFirstChild("RangeCircle") then
					print("creation")

					local W, p = createRangeCircle()

					if W then
						p388.Object = p
						MeshPart = p
					end
				elseif p389 == false then
					p388.Object = nil
					pcall(function()
						MeshPart:Destroy()
					end)
				else
					p388.Object = p388.Object or CurrentCamera:FindFirstChild("RangeCircle")
					MeshPart = p388.Object
				end

				if not MeshPart then
					return
				end

				p388:colorSync()
				MeshPart.Color = p388.Color
				p388:syncRangeType()
				p388:rangeSync()
				p388:syncLocation(true)
			end)()
		end,
		syncRangeType = function(p390)
			if Toggles.AutoChopTrees and Toggles.AutoChopTrees.Value then
				p390.RangeType = "TreeFarm"
			elseif Toggles.KillAuraToggle and Toggles.KillAuraToggle.Value then
				p390.RangeType = "Aura"
			else
				p390.RangeType = ""
			end
		end,
		syncLocation = function(p391, p392)
			if LocalPlayer.Character == nil then
				return warn("[syncLocation]: Ignoring due to no character!")
			end

			if MeshPart == nil or MeshPart.Parent == nil then
				if not p392 then
					warn("[syncLocation]: Ignoring due to no circle part!")
				end

				return
			end

			local HumanoidRootPart2 = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			local Humanoid = LocalPlayer.Character:FindFirstChild("Humanoid")

			if HumanoidRootPart2 == nil or Humanoid == nil then
				return warn("[syncLocation]: Ignoring due to no hrp/hum!")
			end

			MeshPart.Parent = CurrentCamera
			t52:Tween(MeshPart, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				Position = HumanoidRootPart2.Position - Vector3.new(0, Humanoid.HipHeight, 0),
				Size = Vector3.new(p391.Range * 0.7, 0.01, p391.Range * 0.7)
			})
		end,
		rangeSync = function(p393)
			if p393.RangeType == "TreeFarm" and Options.AutoChopTreesRange ~= nil then
				p393.Range = tonumber(Options.AutoChopTreesRange.Value)
			elseif p393.RangeType == "Aura" and Options.KillAuraRange ~= nil then
				p393.Range = tonumber(Options.KillAuraRange.Value)
			else
				p393.Range = 0
			end

			p393.Range /= 3
		end,
		colorSync = function(p394)
			if Options.RangeCircleColor then
				p394.Color = Options.RangeCircleColor.Value

				return
			end
		end
	}

	voidwareInternal.Other = voidwareInternal.Other or {}
	lib:GiveSignal(RunService2.Heartbeat:Connect(function()
		if Toggles.RangeCircleToggle and Toggles.RangeCircleToggle.Value and MeshPart ~= nil then
			t110:update()
		end
	end))
	lib:GiveSignal(LocalPlayer.CharacterAdded:Connect(function()
		if Toggles.RangeCircleToggle and Toggles.RangeCircleToggle.Value then
			Toggles.RangeCircleToggle:SetValue(false)
			task.wait(1)
			Toggles.RangeCircleToggle:SetValue(true)
		end
	end))
	lib:GiveSignal(LocalPlayer.CharacterRemoving:Connect(function()
		t110:update(false)
	end))
	Toggles.RangeCircleToggle:OnChanged(function(p395)
		t110:update(p395)
	end)
	Aura:AddDropdown("KillauraEntities", {
		Text = "Killaura Targets",
		Values = t19,
		Multi = true,
		Default = t19
	}):OnChanged(function()
		Value = Options.KillauraEntities.Value
	end)
	Aura:AddSlider("KillAuraRange", {
		Text = "Aura Range",
		Default = 200,
		Min = 1,
		Max = 2000,
		Rounding = 1
	})
	Aura:AddToggle("RequireTool", {
		Text = "Require Hand Check",
		Default = false,
		Desc = "If disabled, it will let all Auras to work without you holding any tool 🔥"
	}):OnChanged(function(p396)
		u310 = not p396
	end)
	Aura:AddToggle("AutoTPTargets", {
		Text = "Auto TP to Targets",
		Default = false,
		Desc = "Automatically teleports to targets when they are out of range (200 Studs). \nThis is because the 99 Nights devs patched higher range :c"
	})
end

Toggles.OreAuraToggle:OnChanged(function(p397)
	if p397 then
		voidwareInternal.Functions.Alert("Ore Aura Enabled! Make sure to equip a tool", 3)

		local Landmarks = workspace:WaitForChild("Map"):WaitForChild("Landmarks")

		for _, v in Landmarks:GetChildren() do
			(function(W)
				if string.find(string.lower(tostring(W)), "crater") then
					if W.ClassName == "Model" and W.PrimaryPart ~= nil and W:FindFirstChild("OreNodes") and not table.find(voidwareInternal.Craters, W) then
						table.insert(voidwareInternal.Craters, W)
					end
				end
			end)(v)
		end
	else
		voidwareInternal.Functions.Alert("Ore Aura Disabled", 3)
	end
end)

local v1210 = t9.Main:AddRightGroupbox("Tree Farm", "pickaxe")

v1210:AddToggle("AutoChopTrees", {
	Text = "Auto Chop Trees",
	Default = false
})
v1210:AddDropdown("AutoChopTreeType", {
	Text = "Auto Chop Tree Type",
	Values = {
		"Small Tree",
		"Dead Tree",
		"Big Tree",
		"Snowy Small Tree",
		"Corrupted Small Tree",
		"Small Apple Tree",
		"Fairy Small Tree",
		"Northern Pine",
		"Small Webbed Tree"
	},
	Multi = true,
	Default = {
		"Small Tree",
		"Snowy Small Tree",
		"Northern Pine",
		"Corrupted Small Tree",
		"Small Apple Tree",
		"Fairy Small Tree",
		"Dead Tree",
		"Small Webbed Tree"
	}
}):OnChanged(function()
	t109 = Options.AutoChopTreeType.Value
end)
v1210:AddSlider("AutoChopTreesRange", {
	Text = "Auto Chop Trees Range",
	Default = 200,
	Min = 1,
	Max = 2000,
	Rounding = 1
})
v1210:AddToggle("AutoPlantSaplingsToggle", {
	Text = "Auto Plant Saplings",
	Default = false
})
v1210:AddToggle("AutoChopTreesVisualiser", {
	Text = "Chop Status Visualiser",
	Default = true
})
Toggles.AutoPlantSaplingsToggle:OnChanged(function(p398)
	if p398 then
		voidwareInternal.Temp.SaplingsConnection = workspace.Items.ChildAdded:Connect(function(W)
			if W.Name == "Sapling" and W.ClassName == "Model" and W.PrimaryPart ~= nil then
				voidwareInternal.Functions.PlantSapling(W)
			end
		end)
		voidwareInternal.Functions.PlantSaplingsSpiral()
	elseif voidwareInternal.Temp.SaplingsConnection then
		pcall(function()
			voidwareInternal.Temp.SaplingsConnection:Disconnect()
		end)
		voidwareInternal.Temp.SaplingsConnection = nil
	end
end)
modifyconstant = function(p399, p400, p401)
	local v1211 = table.find(debug.getconstants(p399), p400)

	if v1211 then
		debug.setconstant(p399, v1211, p401)
	else
		warn("Not found " .. tostring(p400))
	end
end
addModify = function(p402, p403, p404, p405, p406, p407, p408)
	local u1212
	local t111 = {}

	local function v1214(p409)
		if p409 then
			local ok2, result = pcall(function()
				return require(p402)
			end)

			if not ok2 then
				if not p408 then
					voidwareInternal.Functions.Alert("Your executor doesn't support this function :c")
					Toggles[p403]:SetValue(false)

					return
				end

				if p408 == "fishing" then
					local Bar = LocalPlayer.PlayerGui.Interface.FishingCatchFrame.TimingBar.Bar

					t111.BarYScale = Bar.Size.Y.Scale
					t111.BarYOffset = Bar.Size.Y.Offset
					u1212 = function()
						Bar.Size = UDim2.new(Bar.Size.X.Scale, Bar.Size.X.Offset, t111.BarYScale, t111.BarYOffset)
					end
					Bar.Size = UDim2.new(Bar.Size.X.Scale, Bar.Size.X.Offset, 1, 100)

					return
				end

				if p408 == "taming" then
					local Bar = player.PlayerGui.Interface.TamingFluteFrame.TimingBar.Bar

					t111.BarYScale = Bar.Size.Y.Scale
					t111.BarYOffset = Bar.Size.Y.Offset
					u1212 = function()
						Bar.Size = UDim2.new(Bar.Size.X.Scale, Bar.Size.X.Offset, t111.BarYScale, t111.BarYOffset)
					end
					Bar.Size = UDim2.new(bar.Size.X.Scale, bar.Size.X.Offset, 1, 100)

					return
				end
			end

			local ok3, result2 = pcall(modifyconstant, p404(result), p406, p405)

			if not ok3 then
				voidwareInternal.Functions.Alert("Your executor doesn't support this function :c")
				warn("[" .. tostring(p403) .. "]: " .. tostring(result2))
				Toggles[p403]:SetValue(false)

				return
			end
		else
			if p407 then
				return
			end

			if u1212 then
				pcall(u1212)
				u1212 = nil

				return
			end

			local ok2, result = pcall(function()
				return require(p402)
			end)

			if not ok2 then
				return
			end

			pcall(modifyconstant, p404(result), p405, p406)
		end
	end

	return v1214
end
voidwareInternal.Functions.SetBringLocationToPlayer = function()
	pcall(function()
		if Options.BringSettingsLocation then
			if Options.BringSettingsLocation.Value ~= "Player" then
				Options.BringSettingsLocation:SetValue("Player")
			end
		end
	end)
end
voidwareInternal.Functions.EquipClass = function(p410, p411, p412)
	if not p410 then
		return
	end

	local v1223 = p411 or 3

	LocalPlayer:SetAttribute("Class", p410)
	LocalPlayer:SetAttribute("ClassLevel", v1223)

	if p412 then
		voidwareInternal.Functions.Alert("Successfully equipped " .. tostring(p410) .. " class ✅ ", 2)
	end
end

local function v1224()
	return HttpService:GenerateGUID(false):gsub("%W", ""):sub(1, 3):upper()
end

voidwareInternal.Functions.ToggleFlowersCreatorWindow = function()
	local TweenService3 = game:GetService("TweenService")
	local LocalPlayer2 = game:GetService("Players").LocalPlayer
	local t112 = {
		Tween = function(p413, p414, p415, p416)
			local tween = TweenService3:Create(p414, p415, p416)

			tween:Play()

			return tween
		end
	}
	local t113 = {
		["Red Rose"] = "rbxassetid://74850453428265",
		["White Lily"] = "rbxassetid://97449418297003",
		["Yellow Peony"] = "rbxassetid://109537225830309",
		["Blue Orchid"] = "rbxassetid://111883309492014",
		["Pink Tulip"] = "rbxassetid://70630447811145",
		["Purple Carnation"] = "rbxassetid://135701551067511"
	}
	local t114 = {}
	local t115 = {}

	local function v1232(p417, p418, p419)
		task.spawn(function()
			if p418 == true and p417.TextTransparency == 0 then
				t112:Tween(p417, TweenInfo.new(0.1), {
					TextTransparency = 1
				}).Completed:Wait()
			end

			if p419 ~= nil then
				p417.Text = p419
			end

			t112:Tween(p417, TweenInfo.new(0.1), {
				TextTransparency = p418 and 0 or 1
			}).Completed:Wait()
		end)
	end

	local UserInputService3 = game:GetService("UserInputService")
	local GuiService = game:GetService("GuiService")
	local UIScale

	local function v1236(p420, p421)
		p420.InputBegan:Connect(function(input)
			if p421 and not p421.Visible then
				return
			end

			if (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) and (input.Position.Y - p420.AbsolutePosition.Y < 40 or p421) then
				local u1237 = Vector2.new(p420.AbsolutePosition.X - input.Position.X, p420.AbsolutePosition.Y - input.Position.Y + GuiService:GetGuiInset().Y) / UIScale.Scale
				local connection = UserInputService3.InputChanged:Connect(function(input2)
					if input2.UserInputType == (input.UserInputType == Enum.UserInputType.MouseButton1 and Enum.UserInputType.MouseMovement or Enum.UserInputType.Touch) then
						local Position = input2.Position

						if UserInputService3:IsKeyDown(Enum.KeyCode.LeftShift) then
							u1237 = u1237 // 3 * 3
							Position = Position // 3 * 3
						end

						p420.AnchorPoint = Vector2.new(0, 0)
						p420.Position = UDim2.fromOffset(Position.X / UIScale.Scale + u1237.X, Position.Y / UIScale.Scale + u1237.Y)
					end
				end)
				local connection2

				connection2 = UserInputService3.InputEnded:Connect(function(input2)
					if input2 == input and input.UserInputState == Enum.UserInputState.End then
						if connection then
							connection:Disconnect()
						end

						if connection2 then
							connection2:Disconnect()
						end
					end
				end)
			end
		end)
	end
	local function v1241(p422, p423, p424)
		if not p422:IsA("ImageLabel") then
			return
		end

		local v1242 = p423 or 0.4
		local v1243 = p424 or 0.1
		local now = tick()
		local UIScale2 = p422:FindFirstChild("UIScale") or Instance.new("UIScale", p422)

		task.spawn(function()
			t112:Tween(UIScale2, TweenInfo.new(v1243), {
				Scale = 1.2
			})

			while tick() - now < v1242 do
				p422.ImageColor3 = Color3.fromRGB(200, 200, 200)
				task.wait(v1243)
				p422.ImageColor3 = Color3.fromRGB(255, 255, 255)
				task.wait(v1243)
			end

			t112:Tween(UIScale2, TweenInfo.new(v1243), {
				Scale = 1
			})
		end)
	end

	if LocalPlayer2:WaitForChild("PlayerGui"):FindFirstChild("BouquetCreatorGui") then
		LocalPlayer2:WaitForChild("PlayerGui"):FindFirstChild("BouquetCreatorGui"):Destroy()
	end

	local ScreenGui = Instance.new("ScreenGui", LocalPlayer2:WaitForChild("PlayerGui"))

	ScreenGui.Name = "BouquetCreatorGui"

	local Frame = Instance.new("Frame", ScreenGui)

	Frame.Size = UDim2.new(0, 450, 0, 580)
	Frame.Position = UDim2.new(0.5, -225, 0.5, -290)
	Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 15)

	local UIStroke = Instance.new("UIStroke", Frame)
	local Border = Enum.ApplyStrokeMode.Border

	UIStroke.Thickness = 4
	UIStroke.ApplyStrokeMode = Border
	UIScale = Instance.new("UIScale")
	UIScale.Scale = 1
	UIScale.Parent = Frame

	local TextLabel = Instance.new("TextLabel", Frame)
	local uDim2 = UDim2.new(1, 0, 0, 60)
	local FredokaOne = Enum.Font.FredokaOne

	TextLabel.Size = uDim2
	TextLabel.BackgroundTransparency = 1
	TextLabel.Font = FredokaOne
	TextLabel.Text = "Bouquet Creator"
	TextLabel.TextSize = 32
	v1236(Frame)

	local TextButton = Instance.new("TextButton", Frame)
	local uDim22 = UDim2.new(0, 35, 0, 35)
	local uDim23 = UDim2.new(1, -45, 0, 10)
	local color3 = Color3.fromRGB(255, 80, 80)
	local color32 = Color3.fromRGB(255, 255, 255)

	TextButton.Size = uDim22
	TextButton.Position = uDim23
	TextButton.BackgroundColor3 = color3
	TextButton.Text = "X"
	TextButton.TextColor3 = color32
	TextButton.Font = Enum.Font.FredokaOne
	TextButton.TextSize = 18
	Instance.new("UICorner", TextButton)
	TextButton.MouseButton1Click:Connect(function()
		ScreenGui:Destroy()
	end)

	local Frame2 = Instance.new("Frame", Frame)

	Frame2.Size = UDim2.new(0.9, 0, 0, 60)
	Frame2.Position = UDim2.new(0.05, 0, 0, 385)
	Frame2.BackgroundTransparency = 1

	local TextLabel2 = Instance.new("TextLabel", Frame2)

	TextLabel2.Size = UDim2.new(1, 0, 1, 0)
	TextLabel2.BackgroundTransparency = 1
	TextLabel2.Font = Enum.Font.FredokaOne
	TextLabel2.Text = "Click on a flower to start"
	TextLabel2.TextColor3 = Color3.fromRGB(100, 100, 100)
	TextLabel2.TextSize = 18
	TextLabel2.TextWrapped = true
	TextLabel2.AutomaticSize = Enum.AutomaticSize.Y

	local Frame3 = Instance.new("Frame", Frame)
	local uDim24 = UDim2.new(0, 400, 0, 280)
	local uDim25 = UDim2.new(0.5, -200, 0, 80)

	Frame3.Size = uDim24
	Frame3.Position = uDim25
	Frame3.BackgroundTransparency = 1

	local UIGridLayout = Instance.new("UIGridLayout", Frame3)
	local uDim26 = UDim2.new(0, 12, 0, 12)
	local uDim27 = UDim2.new(0, 120, 0, 130)
	local Center = Enum.HorizontalAlignment.Center

	UIGridLayout.CellPadding = uDim26
	UIGridLayout.CellSize = uDim27
	UIGridLayout.HorizontalAlignment = Center

	local function v1267()
		local v1268 = #t114 == 0 and "Click on a flower to start"

		v1232(TextLabel2, true, v1268 or table.concat(t114, " + "))

		local t116 = {}

		for _, v in pairs(t114) do
			t116[v] = (t116[v] or 0) + 1
		end

		for k, v in pairs(t115) do
			v.CountLabel.Visible = t116[k] ~= nil
			v.CountLabel.Text = "x" .. (t116[k] or 0)
			v.BackgroundColor3 = t116[k] and Color3.fromRGB(220, 255, 220) or Color3.fromRGB(255, 255, 255)
		end
	end

	for k, v in pairs(t113) do
		local TextButton2 = Instance.new("TextButton", Frame3)

		TextButton2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TextButton2.Text = ""
		t115[k] = TextButton2
		Instance.new("UICorner", TextButton2)

		local UIStroke2 = Instance.new("UIStroke", TextButton2)
		local Border2 = Enum.ApplyStrokeMode.Border

		UIStroke2.Thickness = 2
		UIStroke2.ApplyStrokeMode = Border2

		local ImageLabel = Instance.new("ImageLabel", TextButton2)
		local uDim28 = UDim2.new(0.65, 0, 0.65, 0)
		local uDim29 = UDim2.new(0.175, 0, 0.1, 0)

		ImageLabel.Size = uDim28
		ImageLabel.Position = uDim29
		ImageLabel.BackgroundTransparency = 1
		ImageLabel.Image = v

		local TextLabel3 = Instance.new("TextLabel", TextButton2)
		local uDim210 = UDim2.new(1, 0, 0, 20)
		local uDim211 = UDim2.new(0, 0, 1, -25)
		local FredokaOne2 = Enum.Font.FredokaOne
		local color33 = Color3.fromRGB(0, 120, 0)

		TextLabel3.Name = "CountLabel"
		TextLabel3.Size = uDim210
		TextLabel3.Position = uDim211
		TextLabel3.BackgroundTransparency = 1
		TextLabel3.Font = FredokaOne2
		TextLabel3.TextSize = 16
		TextLabel3.TextColor3 = color33
		TextLabel3.Visible = false
		TextButton2.MouseButton1Click:Connect(function()
			if not (#t114 >= 4) then
				table.insert(t114, k)
				v1241(ImageLabel)
				v1267()

				return
			end

			v1232(TextLabel2, true, "A bouquet can only have 4 flowers!")
			TextButton2.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
			task.delay(0.6, function()
				v1267()
			end)
		end)
	end

	local Frame4 = Instance.new("Frame", Frame)

	Frame4.Size = UDim2.new(1, 0, 0, 70)
	Frame4.Position = UDim2.new(0, 0, 1, -85)
	Frame4.BackgroundTransparency = 1

	local TextButton2 = Instance.new("TextButton", Frame4)

	TextButton2.Size = UDim2.new(0, 180, 0, 55)
	TextButton2.Position = UDim2.new(0.5, -190, 0, 0)
	TextButton2.BackgroundColor3 = Color3.fromRGB(100, 255, 100)
	TextButton2.Font = Enum.Font.FredokaOne
	TextButton2.Text = "CRAFT"
	TextButton2.TextSize = 22
	Instance.new("UICorner", TextButton2)

	local UIStroke2 = Instance.new("UIStroke", TextButton2)
	local Border2 = Enum.ApplyStrokeMode.Border

	UIStroke2.Thickness = 3
	UIStroke2.ApplyStrokeMode = Border2

	local TextButton3 = Instance.new("TextButton", Frame4)

	TextButton3.Size = UDim2.new(0, 180, 0, 55)
	TextButton3.Position = UDim2.new(0.5, 10, 0, 0)
	TextButton3.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
	TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
	TextButton3.Font = Enum.Font.FredokaOne
	TextButton3.Text = "RESET"
	TextButton3.TextSize = 22
	Instance.new("UICorner", TextButton3)

	local UIStroke3 = Instance.new("UIStroke", TextButton3)
	local Border3 = Enum.ApplyStrokeMode.Border

	UIStroke3.Thickness = 3
	UIStroke3.ApplyStrokeMode = Border3
	TextButton3.MouseButton1Click:Connect(function()
		t114 = {}
		v1267()
		v1232(TextLabel2, true, "Selection cleared!")
		task.delay(0.5, v1267())
	end)

	local Players3 = game:GetService("Players")
	local RunService3 = game:GetService("RunService")
	local RemoteEvents3 = game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents")
	local LocalPlayer3 = Players3.LocalPlayer
	local obj4 = setmetatable({}, {
		__index = function(p425, p426)
			if p426 == "isAlive" then
				return LocalPlayer3.Character and LocalPlayer3.Character:FindFirstChildOfClass("Humanoid") and LocalPlayer3.Character:FindFirstChildOfClass("Humanoid").Health > 0
			end

			if p426 == "character" then
				return LocalPlayer3.Character
			end
		end
	})

	local function v1299(p427, p428)
		print(p427, p428)

		if not obj4.isAlive then
			return
		end

		local Items = workspace:FindFirstChild("Items")

		if not Items then
			return
		end

		local v1301 = p428 or 1
		local n28 = 0

		for _, v in Items:GetChildren() do
			if v1301 <= n28 then
				break
			end

			if tostring(v) == p427 and n28 < v1301 then
				n28 += 1

				local RequestStartDraggingItem = RemoteEvents3:FindFirstChild("RequestStartDraggingItem")

				if RequestStartDraggingItem then
					RequestStartDraggingItem:FireServer(v)
					RunService3.Heartbeat:Wait()
					v:PivotTo(CFrame.new(LocalPlayer3.Character.HumanoidRootPart.Position + Vector3.new(0, 5, 0)))
					task.delay(1.5, function()
						RemoteEvents3:WaitForChild("StopDraggingItem"):FireServer(v)
					end)

					if LocalPlayer3:WaitForChild("Inventory"):FindFirstChild("Bouquet") then
						local t117 = {
							"FireAllClients",
							LocalPlayer3:WaitForChild("Inventory"):WaitForChild("Bouquet")
						}

						game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("EquipItemHandle"):FireServer(unpack(t117))

						local t118 = {
							LocalPlayer3:WaitForChild("Inventory"):WaitForChild("Bouquet"),
							v
						}

						game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestAddFlower"):InvokeServer(unpack(t118))
					end
				end
			end
		end
	end

	TextButton2.Activated:Connect(function()
		if #t114 == 0 then
			return
		end

		if not LocalPlayer3:WaitForChild("Inventory"):FindFirstChild("Bouquet") then
			pcall(function()
				local Position = LocalPlayer3.Character.HumanoidRootPart.Position

				LocalPlayer3.Character:PivotTo(workspace.Map.Landmarks:FindFirstChild("Valentines Popup"):GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))
				task.wait(0.1)
				game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestTakeBouquet"):FireServer()
				task.wait(0.1)
				LocalPlayer3.Character:PivotTo(CFrame.new(Position) + Vector3.new(0, 5, 0))
			end)
		end

		local t119 = {}

		for _, v in ipairs(t114) do
			t119[v] = (t119[v] or 0) + 1
		end

		t114 = {}
		v1267()

		for k, v in pairs(t119) do
			task.spawn(function()
				v1299(k, v)
			end)
		end

		v1232(TextLabel2, true, "Crafting Bouquet...")
		task.delay(1, v1267)
	end)
end
voidwareInternal.Functions.SetupStatusLabel = function(p429, p430)
	local v1314 = p429:AddLabel(p430.title)
	local default = p430.default

	local function v1316()
		local t120 = {}

		for k, v in pairs(default) do
			table.insert(t120, string.format("%s: %s", k, tostring(v)))
		end

		if changedFrom == "Wind" or changedFrom == "WindUI" then
			v1314:SetDesc(table.concat(t120, "\n"))
		else
			v1314:SetText(table.concat(t120, "\n"))
		end
	end

	return {
		refresh = v1316,
		update = function(p431, p432)
			if default[p431] then
				default[p431] = p432
				v1316()

				return
			end

			warn("[updateDesc] Invalid key:", p431)
		end,
		label = v1314,
		status = default
	}
end
voidwareInternal.Functions.TeleportToPlace = function(p433, p434)
	local v1320 = tostring(p433)
	local v1321 = p434 or 5
	local v1322 = workspace.Map.Landmarks:FindFirstChild(v1320)

	if v1322 then
		LocalPlayer.Character:PivotTo(v1322:GetPrimaryPartCFrame() + Vector3.new(0, v1321, 0))
		voidwareInternal.Functions.Alert("Successfully teleported to " .. tostring(v1320) .. "!", 3)

		return
	end

	voidwareInternal.Functions.Alert(tostring(v1320) .. " structure hasn't spawned on the map yet! Try exploring the map :D", 3)
end
voidwareInternal.Functions.DisableJungleTraps = function(p435, p436)
	local n29 = 0

	for _, v in p435, nil, nil do
		pcall(function()
			local TouchZone = v:FindFirstChild("TouchZone")

			if not TouchZone then
				return
			end

			local TouchTransmitter = TouchZone:FindFirstChildOfClass("TouchTransmitter")

			if TouchTransmitter then
				pcall(function()
					TouchTransmitter:Destroy()
				end)
				n29 += 1
				pcall(function()
					voidwareInternal.Functions.Alert("Disabled " .. tostring(p436) .. " -> " .. tostring(v.Parent.Parent.Parent.Name), 3)
				end)
			end
		end)
	end

	if n29 == 0 then
		voidwareInternal.Functions.Alert("All " .. tostring(p436) .. "s have already been disabled :D", 3)
	end
end
voidwareInternal.Functions.DisableJungleArrowTraps = function(p437)
	id = "Arrow Trap"

	local n30 = 0

	for _, v in p437, nil, nil do
		pcall(function()
			local ArrowTrapFolder = v:FindFirstChild("ArrowTrapFolder")

			if not ArrowTrapFolder then
				return
			end

			local PressurePlate = ArrowTrapFolder:FindFirstChild("PressurePlate")

			if not PressurePlate then
				return
			end

			local TouchTransmitter = PressurePlate:FindFirstChildOfClass("TouchTransmitter")

			if TouchTransmitter then
				pcall(function()
					TouchTransmitter:Destroy()
				end)
				n30 += 1
				pcall(function()
					voidwareInternal.Functions.Alert("Disabled " .. tostring(id) .. " -> " .. tostring(v.Parent.Parent.Parent.Parent.Parent.Name), 3)
				end)
			end
		end)
	end

	pcall(function()
		ReplicatedStorage2.RemoteEvents.FireArrowTrap:Destroy()
	end)

	if n30 == 0 then
		voidwareInternal.Functions.Alert("All " .. tostring(id) .. "s have already been disabled :D", 3)
	end
end

do
	local v1334 = t9.Main:AddLeftGroupbox("Easter Update", "egg")

	if changedFrom == "Wind" or changedFrom == "WindUI" then
		local ok2, result = pcall(function()
			v1334:AddTag({
				Text = "NEW",
				Color = "Accent"
			})
		end)

		if not ok2 then
			warn(result)
		end
	end

	voidwareInternal.Functions.RetrieveEasterBasket = function()
		voidwareInternal.Functions.TeleportToPlace("Easter Bunny House", 15)
		task.wait(0.1)
		game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestTakeEasterBasket"):FireServer()
		task.wait(0.2)

		return LocalPlayer:WaitForChild("Inventory"):FindFirstChild("Egg Basket") ~= nil
	end
	voidwareInternal.Functions.CreateCustomDropdown(v1334, "EasterEggTPDropdown", {
		Text = "Easter Egg Choice",
		Values = t21,
		Multi = true,
		Default = "ALL_OPTIONS"
	})
	v1334:AddButton("Bring Easter Eggs", function()
		voidwareInternal.Functions.BringItems("EasterEggs", Options.EasterEggTPDropdown.Value)
	end)
	v1334:AddDivider()
	v1334:AddButton("Enable Egg Hunter Class", function()
		voidwareInternal.Functions.EquipClass("Egg Hunter", 3, true)
	end)
	voidwareInternal.Functions.TeleportToEggDeposit = function()
		local ok2, result = pcall(function()
			local EasterEggZone = workspace:WaitForChild("Map"):WaitForChild("Landmarks"):WaitForChild("Easter Bunny House"):WaitForChild("Functional"):WaitForChild("EasterEggZone")

			return LocalPlayer.Character:PivotTo(EasterEggZone:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))
		end)

		if not ok2 then
			warn(result)
		end

		return ok2
	end
	voidwareInternal.Functions.DepositEgg = function(p438)
		local t121 = {
			p438,
			workspace:WaitForChild("Map"):WaitForChild("Landmarks"):WaitForChild("Easter Bunny House"):WaitForChild("Functional"):WaitForChild("EasterEggZone")
		}
		local ok2, result = pcall(function()
			game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestGiveEasterEgg"):InvokeServer(unpack(t121))
		end)

		if not ok2 then
			warn(result)
		end

		return ok2
	end
	voidwareInternal.Functions.DepositAllEasterEggs = function()
		local EggBasket = LocalPlayer:WaitForChild("Inventory"):FindFirstChild("Egg Basket")

		if not EggBasket then
			local ok2, result = pcall(voidwareInternal.Functions.RetrieveEasterBasket)

			if ok2 ~= true or result ~= true then
				voidwareInternal.Functions.Alert("Failed to retrieve Egg Basket :c", 3)

				return
			end

			voidwareInternal.Functions.Alert("Successfully retrieved Egg Basket! Depositing All Eggs now", 3)
		end

		if not voidwareInternal.Functions.TeleportToEggDeposit() then
			voidwareInternal.Functions.Alert("Failed to tp to Egg Deposit Place :c", 3)

			return
		end

		game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("EquipItemHandle"):FireServer(unpack({
			"FireAllClients",
			EggBasket
		}))

		local EggBasket2 = LocalPlayer:FindFirstChild("EggBasket")

		if not EggBasket2 then
			voidwareInternal.Functions.Alert("Egg Basket not found in inventory :c", 3)

			return
		end

		for _, v in EggBasket2:GetChildren() do
			if v and v.PrimaryPart then
				voidwareInternal.Functions.DepositEgg(v)
			end
		end

		task.wait(0.3)
	end
	v1334:AddDivider()
	v1334:AddButton("Deposit All Easter Eggs", voidwareInternal.Functions.DepositAllEasterEggs)

	local t122 = {}
	local t123 = { "Basketball Egg" }

	voidwareInternal.Functions.IsBlacklistedEgg = function(p439)
		for _, v in t123, nil, nil do
			if string.find(string.lower(tostring(p439)), tostring(v)) then
				return true
			end
		end

		return false
	end
	voidwareInternal.Functions.GetEasterBasketEggsCount = function()
		local EggBasket = LocalPlayer:FindFirstChild("EggBasket")

		if not EggBasket then
			return 12
		end

		local n31 = 0

		for _, v in EggBasket:GetChildren() do
			if v and v.PrimaryPart then
				n31 += 1
			end
		end

		return n31
	end
	v1334:AddButton("Fill Up Egg Basket", function()
		local EggBasket = LocalPlayer:WaitForChild("Inventory"):FindFirstChild("Egg Basket")

		if not EggBasket then
			local ok2, result = pcall(voidwareInternal.Functions.RetrieveEasterBasket)

			if ok2 ~= true or result ~= true then
				voidwareInternal.Functions.Alert("Failed to retrieve Egg Basket :c", 3)

				return
			end

			voidwareInternal.Functions.Alert("Successfully retrieved Egg Basket! Filling it up now :D", 3)
		end

		game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("EquipItemHandle"):FireServer(unpack({
			"FireAllClients",
			EggBasket
		}))

		for _, v in t122, nil, nil do
			if not v or not v.Parent or not v.PrimaryPart or voidwareInternal.Functions.IsBlacklistedEgg(v) or tostring(v.Parent.Name) ~= "Items" then
				continue
			end

			if not (voidwareInternal.Functions.GetEasterBasketEggsCount() > 12) then
				game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("EquipItemHandle"):FireServer(unpack({
					"FireAllClients",
					EggBasket
				}))
				LocalPlayer.Character:PivotTo(v:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))
				task.wait(0.15)

				local t124 = {
					game:GetService("Players").LocalPlayer:WaitForChild("Inventory"):WaitForChild("Egg Basket"),
					v
				}
				local ok2, result = pcall(function()
					return game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestBagStoreItem"):InvokeServer(unpack(t124))
				end)

				if ok2 then
					voidwareInternal.Functions.Alert("Added " .. tostring(v.Name) .. " to Egg Basket! 🥚", 2)
				else
					if shared.VoidDev then
						voidwareInternal.Functions.Alert("Failed to add " .. tostring(v.Name) .. " to Egg Basket :c Try again!", 3)
					end

					warn("Failed to add egg to basket: " .. tostring(result))
				end

				task.wait(0.15)

				continue
			end

			break
		end

		if count == 0 then
			voidwareInternal.Functions.Alert("No Easter Eggs found to put in the basket :c Try exploring the map!", 3)
		else
			voidwareInternal.Functions.Alert("Filled Egg Basket with " .. tostring(count) .. " eggs! Happy Easter! 🐰", 3)
		end

		voidwareInternal.Functions.DepositAllEasterEggs()
		task.wait(0.1)
		voidwareInternal.Functions.TeleportToPlace("Easter Bunny House", 15)
	end)
	v1334:AddDivider()
	v1334:AddButton("Teleport To Easter Bunny House", function()
		voidwareInternal.Functions.TeleportToPlace("Easter Bunny House", 15)
	end)
	v1334:AddDivider()

	local t125 = {}
	local t126 = {}
	local EasterEggTPOption = v1334:AddDropdown("EasterEggTPOption", {
		Text = "Easter Egg Teleport",
		Values = {},
		Multi = false,
		Default = nil,
		SearchBarEnabled = true
	})

	v1334:AddButton("Teleport To Chosen Easter Egg", function()
		local ok2, result = pcall(function()
			if voidwareInternal.Functions.CheckEasterEggTranslations() then
				voidwareInternal.Functions.Alert("There was an issue teleporting, please try again", 3)

				return
			end

			if voidwareInternal.Functions.IsEasterEggDropdownValueValid() then
				if voidwareInternal.Functions.TeleportToEasterEggFromDropdownValue() then
					return
				end

				voidwareInternal.Functions.Alert("Unable to teleport to Easter Egg :c Try again with different Easter Egg", 3)

				return
			end

			if #t125 > 0 then
				voidwareInternal.Functions.Alert("Invalid Dropdown Choice, Please choose an elf to teleport to \n from the dropdown!", 3)
			else
				voidwareInternal.Functions.Alert("No Easter Eggs found :C", 3)
			end
		end)

		if not ok2 then
			warn(result)
		end
	end)

	local function teleportToEasterEggFromDropdownV()
		local Value2 = Options.EasterEggTPOption and Options.EasterEggTPOption.Value

		if not Value2 then
			return
		end

		local v1372 = t126[tostring(Value2)]

		if not v1372 then
			return
		end

		if not v1372.Parent then
			return
		end

		if not v1372.PrimaryPart then
			return
		end

		if LocalPlayer.Character then
			LocalPlayer.Character:PivotTo(v1372:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))

			return true
		end
	end

	voidwareInternal.Functions.TeleportToEasterEggFromDropdownValue = teleportToEasterEggFromDropdownV
	voidwareInternal.Functions.IsEasterEggDropdownValueValid = function()
		local Value2 = Options.EasterEggTPOption and Options.EasterEggTPOption.Value

		if Value2 then
			return t126[tostring(Value2)] ~= nil
		end

		return false
	end
	voidwareInternal.Functions.RefreshEasterEggDropdown = function()
		local t127 = {}

		for k in t126, nil, nil do
			local v1376 = tostring(k)

			if not t127[v1376] then
				table.insert(t127, v1376)
			end
		end

		t125 = t127
		EasterEggTPOption:SetValues(t125)
	end
	voidwareInternal.Functions.CheckEasterEggTranslations = function()
		local v1377 = false

		for k, v in t126, nil, nil do
			if v == nil or v.Parent == nil or v.PrimaryPart == nil then
				t126[k] = nil
				v1377 = true
			end
		end

		if v1377 then
			voidwareInternal.Functions.RefreshEasterEggDropdown()
		end

		return v1377
	end
	voidwareInternal.Functions.ModifyEasterEggDropdown = function(p440)
		if p440 ~= nil and p440.Parent ~= nil then
			if p440:IsA("Model") then
				if table.find(t126, p440) then
					return
				end

				t126[p440.Name .. "_" .. v1224()] = p440

				if not voidwareInternal.Functions.CheckEasterEggTranslations() then
					voidwareInternal.Functions.RefreshEasterEggDropdown()
				end

				return
			end
		end
	end

	local function v1380(p441)
		if lib.Unloaded then
			return
		end

		if p441 ~= nil and p441.Parent ~= nil then
			if p441:IsA("Model") then
				local ok2, result = pcall(voidwareInternal.Functions.ModifyEasterEggDropdown, p441)

				if not ok2 then
					local warn_ = warn
					local v1384 = ("EasterEgg Dropdown: %*"):format(tostring(result))

					warn_(v1384)
				end

				return
			end
		end

		local v1385 = ("EasterEgg Dropdown Handler: %* -> Main requirement not met!"):format(tostring(p441))

		warn(v1385)
	end

	v22(function()
		t122 = collection("EasterEgg", function(p442, p443)
			task.spawn(function()
				if p443 ~= nil and p443.Parent ~= nil then
					if p443:IsA("Model") then
						table.insert(p442, p443)
						task.wait(0.15)
						pcall(function()
							p443.Destroying:Connect(function()
								local v1386 = table.find(t122, p443)

								if v1386 then
									table.remove(t122, v1386)
								end
							end)
						end)
						v1380(p443)

						return
					end
				end
			end)
		end)
	end, 5)
end

do
	local v1387 = t9.Main:AddLeftGroupbox("Jungle Update", "trees")
	local DroppingTile = collection("DroppingTile")
	local JungleSpikeTrap = collection("JungleSpikeTrap")
	local ArrowTrap = collection("ArrowTrap")

	v1387:AddButton("Bring Skull Keys (bypasses all temples)", function()
		if u568 then
			voidwareInternal.Functions.SetBringLocationToPlayer()
			voidwareInternal.Functions.BringItems("JungleUpdateSkullKeys", { "Crystal Skull Key" })

			return
		end

		voidwareInternal.Functions.Alert(s1, 3)
		pcall(function()
			setclipboard("https://voidware.mysellauth.com")
		end)
	end)
	v1387:AddLabel("Useful for the jungle mini temples!")
	v1387:AddButton("[OP] Disable ALL temple spikes!", function()
		if u568 then
			voidwareInternal.Functions.DisableJungleTraps(DroppingTile, "Dropping Tile")
			voidwareInternal.Functions.DisableJungleArrowTraps(ArrowTrap, "Arrow Trap")
			voidwareInternal.Functions.DisableJungleTraps(JungleSpikeTrap, "Jungle Spike")

			return
		end

		voidwareInternal.Functions.Alert(s1, 3)
		pcall(function()
			setclipboard("https://voidware.mysellauth.com")
		end)
	end)
	v1387:AddDivider()
	v1387:AddButton("[OP] Disable Arrow Traps", function()
		if not u568 then
			voidwareInternal.Functions.Alert(s1, 3)
			pcall(function()
				setclipboard("https://voidware.mysellauth.com")
			end)

			return
		end

		voidwareInternal.Functions.DisableJungleArrowTraps(ArrowTrap, "Arrow Trap")
	end)
	v1387:AddButton("[FREE] Disable Dropping Tiles", function()
		voidwareInternal.Functions.DisableJungleTraps(DroppingTile, "Dropping Tile")
	end)
	v1387:AddButton("[OP] Disable Spike Traps", function()
		if u568 then
			voidwareInternal.Functions.DisableJungleTraps(JungleSpikeTrap, "Jungle Spike")

			return
		end

		voidwareInternal.Functions.Alert(s1, 3)
		pcall(function()
			setclipboard("https://voidware.mysellauth.com")
		end)
	end)
	v1387:AddDivider()

	local t128 = {}
	local connection

	voidwareInternal.Functions.PatchQuicksand = function(p444)
		if not p444 then
			return
		end

		local Position = p444.Position
		local raycastParams = RaycastParams.new()

		raycastParams.FilterType = Enum.RaycastFilterType.Exclude
		raycastParams.FilterDescendantsInstances = {
			workspace.Items,
			workspace.Particles,
			workspace.Characters,
			workspace.Map.Blockers,
			workspace.Map.Water
		}

		local hit = workspace:Raycast(Position, Vector3.new(0, -5, 0), raycastParams)

		if not hit then
		end

		if hit then
			if hit.Instance:GetAttribute("Quicksand") then
				local Instance_ = hit.Instance

				if not Instance_ then
					return
				end

				if not table.find(t128, Instance_) then
					table.insert(t128, Instance_)
				end

				Instance_:SetAttribute("Quicksand", false)
			end
		end
	end
	v1387:AddToggle("DisableQuickSandToggle", {
		Text = "Disable Quicksand slowmode [FREE]",
		Default = false
	}):OnChanged(function(p445)
		if p445 then
			if not LocalPlayer.Character then
				voidwareInternal.Functions.Alert("You must be alive to use this!", 3)
				Toggles.DisableQuickSandToggle:Toggle()

				return
			end

			local Humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")

			if not Humanoid then
				voidwareInternal.Functions.Alert("Couldn't enable this :c Make sure your character is loaded!", 3)
				Toggles.DisableQuickSandToggle:Toggle()

				return
			end

			connection = Humanoid:GetPropertyChangedSignal("FloorMaterial"):Connect(function()
				voidwareInternal.Functions.PatchQuicksand(LocalPlayer.Character:FindFirstChild("HumanoidRootPart"))
			end)
		else
			for _, v in t128, nil, nil do
				pcall(function()
					v:SetAttribute("Quicksand", true)
				end)
			end

			t128 = {}

			if connection then
				pcall(function()
					connection:Disconnect()
				end)
				connection = nil
			end
		end
	end)
	v1387:AddDivider()

	local t129 = {
		["Jungle Temple"] = "Jungle Temple",
		["Mini Jungle Temple 1"] = "Jungle MiniTemple1",
		["Mini Jungle Temple 2"] = "Jungle MiniTemple2",
		["Mini Jungle Temple 3"] = "Jungle MiniTemple3",
		["Mini Jungle Temple 4"] = "Jungle MiniTemple4"
	}

	local function v1401()
		local t130 = {}

		for k in t129, nil, nil do
			if not table.find(t130, tostring(k)) then
				table.insert(t130, tostring(k))
			end
		end

		return t130
	end

	v1387:AddDropdown("StructureChoiceJungleUpdate", {
		Text = "TP Choice",
		Values = v1401(),
		Default = "Jungle Temple"
	})
	v1387:AddButton("Teleport to selected structure", function()
		voidwareInternal.Functions.TeleportToPlace(Options.StructureChoiceJungleUpdate and Options.StructureChoiceJungleUpdate.Value)
	end)
	v1387:AddDivider()
	v1387:AddToggle("JungleUpdateChest", {
		Text = "Instant Open Chests",
		Default = false
	}):OnChanged(function(p446)
		if Toggles.NoInteractDelay then
			if Toggles.NoInteractDelay.Value ~= p446 then
				Toggles.NoInteractDelay:SetValue(p446)
			end
		else
			task.spawn(function()
				task.wait(5)

				if Toggles.NoInteractDelay then
					return
				end
			end)
		end
	end)
end

do
	local v1404 = t9.Main:AddLeftGroupbox("Valentines Update", "heart")

	v1404:AddButton("Open Bouquet Creator", voidwareInternal.Functions.ToggleFlowersCreatorWindow)
	v1404:AddDivider()
	voidwareInternal.Functions.CreateCustomDropdown(v1404, "ValentinesUpdateBringOption", {
		Text = "Bring Choice",
		Values = t20,
		Default = t20,
		Multi = true
	})
	v1404:AddButton("Bring Selected Items", function()
		local Value2 = Options.ValentinesUpdateBringOption and Options.ValentinesUpdateBringOption.Value or {}

		if #Value2 < 1 then
			voidwareInternal.Functions.Alert("No options selected!", 1.5)

			return
		end

		voidwareInternal.Functions.BringItems("ValentinesBring", Value2, nil, nil, nil, LocalPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))
	end)
	v1404:AddToggle("ValentinesInstantPickup", {
		Text = "Instant Take Flower",
		Default = false
	}):OnChanged(function(p447)
		if Toggles.NoInteractDelay then
			if Toggles.NoInteractDelay.Value ~= p447 then
				Toggles.NoInteractDelay:SetValue(p447)
			end
		else
			task.spawn(function()
				task.wait(5)

				if Toggles.NoInteractDelay then
					return
				end
			end)
		end
	end)
	v1404:AddDivider()

	local handlers2 = {
		Fairy = function()
			return workspace.Map.Landmarks:FindFirstChild("Fairy House")
		end,
		["Pelt Trader"] = function()
			return workspace.Characters["Pelt Trader"]
		end,
		["Valentines Place"] = function()
			return workspace.Map.Landmarks:FindFirstChild("Valentines Popup")
		end,
		["Furniture Trader"] = function()
			return workspace.Characters["Furniture Trader"]
		end
	}

	v1404:AddDropdown("ValentinesTPOption", {
		Text = "Teleport To",
		Values = {
			"Fairy",
			"Pelt Trader",
			"Valentines Place",
			"Furniture Trader"
		},
		Multi = false,
		Default = "Valentines Place"
	})
	v1404:AddButton("Teleport to selected place", function()
		local ok2, result = pcall(function()
			local Value2 = Options.ValentinesTPOption.Value
			local v1410 = handlers2[Value2]()

			if v1410 then
				LocalPlayer.Character:PivotTo(v1410:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))
				voidwareInternal.Functions.Alert("Successfully teleported to " .. tostring(Value2) .. "!", 3)

				return
			end

			voidwareInternal.Functions.Alert(tostring(Value2) .. " structure hasn't spawned on the map yet! Try exploring the map :D", 3)
		end)

		if not ok2 then
			warn(result)
		end
	end)
end

do
	local v1411 = t9.Main:AddRightGroupbox("Hard Mode Update", "sword")
	local v1412 = v1411:AddLabel("🌀 Hard Mode Status")

	local function v1413()
		return math.ceil((workspace:GetAttribute("CorruptionLevel") or 0) * 10) / 10
	end
	local function v1414()
		return workspace:GetAttribute("NumberRifts") or 0
	end

	local t131 = {
		["💀 Corruption"] = v1413() .. "%",
		["🌀 Rifts"] = v1414()
	}

	local function v1416()
		local t132 = {}

		for k, v in pairs(t131) do
			table.insert(t132, string.format("%s: %s", k, tostring(v)))
		end

		if changedFrom == "Wind" or changedFrom == "WindUI" then
			v1412:SetDesc(table.concat(t132, "\n"))
		else
			v1412:SetText(table.concat(t132, "\n"))
		end
	end
	local function v1420(p448, p449)
		if t131[p448] then
			t131[p448] = p449
			v1416()

			return
		end

		warn("[updateDesc] Invalid key:", p448)
	end
	local function v1421()
		t131 = {
			["💀 Corruption"] = v1413() .. "%",
			["🌀 Rifts"] = v1414()
		}
		v1416()
	end

	pcall(function()
		v1416()
		lib:GiveSignal(workspace:GetAttributeChangedSignal("CorruptionLevel"):Connect(v1421))
		lib:GiveSignal(workspace:GetAttributeChangedSignal("NumberRifts"):Connect(v1421))
	end)
	v22(function()
		v1421()
	end, 3)
	v1411:AddButton("Teleport to Research Outpost", function()
		local v1422 = workspace.Map.Landmarks:FindFirstChild(tostring("Research Outpost"))

		if v1422 == nil or v1422.Parent == nil or v1422.ClassName ~= "Model" or v1422.PrimaryPart == nil then
			voidwareInternal.Functions.Alert(tostring("Research Outpost") .. " structure hasn't spawned on the map yet! Try exploring the map :D")
		else
			LocalPlayer.Character:PivotTo(v1422:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0))
		end
	end)

	local t133 = {}
	local t134 = {}
	local RiftTPOption = v1411:AddDropdown("RiftTPOption", {
		Text = "Rift Teleport",
		Values = {},
		Multi = false,
		Default = nil
	})

	v1411:AddButton("Teleport To Chosen Rift", function()
		local ok2, result = pcall(function()
			if voidwareInternal.Functions.CheckRiftTranslations() then
				voidwareInternal.Functions.Alert("There was an issue teleporting, please try again", 3)

				return
			end

			if voidwareInternal.Functions.IsRiftDropdownValueValid() then
				if voidwareInternal.Functions.TeleportToRiftFromDropdownValue() then
					return
				end

				voidwareInternal.Functions.Alert("Unable to teleport to Rift :c Try again with different Rift", 3)

				return
			end

			if #t133 > 0 then
				voidwareInternal.Functions.Alert("Invalid Dropdown Choice, Please choose an elf to teleport to \n from the dropdown!", 3)
			else
				voidwareInternal.Functions.Alert("No Rifts found :C", 3)
			end
		end)

		print(ok2, result)
	end)
	v1411:AddButton("Teleport to Camp", function()
		LocalPlayer.Character:PivotTo(handlers.Fire() + Vector3.new(0, 10, 0))
	end)
	v1411:AddButton("FullBright", function()
		if not Toggles.FullbrightToggle then
			return
		end

		if not Toggles.FullbrightToggle.Value then
			Toggles.FullbrightToggle:SetValue(true)
		end
	end, "Useful for dark places")

	for k, v in {
		Killaura = "KillAuraToggle",
		TreeAura = "AutoChopTrees"
	}, nil, nil do
		v1411:AddToggle(("HardModeModuleToggle_%*"):format(tostring(k)), {
			Text = tostring(k),
			Default = Toggles[v] ~= nil and Toggles[v].Value or false
		}):OnChanged(function(p450)
			if not Toggles[v] then
				return
			end

			if Toggles[v].Value ~= p450 then
				Toggles[v]:SetValue(p450)
			end
		end)

		if tostring(k) == "TreeAura" then
			v1411:AddLabel("Corrupted Big Trees are targeted automatically :D")
		end
	end

	v1411:AddButton("Open All Chests via Auto Chest", function()
		if not Toggles.AutoChestToggle then
			return
		end

		if Toggles.AutoChestToggle.Value then
			Toggles.AutoChestToggle:SetValue(false)
		end

		Toggles.AutoChestToggle:SetValue(true)
		task.wait(0.5)
		Toggles.AutoChestToggle:SetValue(false)
	end, "By opening all chests you have a chance of getting Chainsaw to help you with the trees 🌳")
	voidwareInternal.Functions.TeleportToRiftFromDropdownValue = function()
		local Value2 = Options.RiftTPOption and Options.RiftTPOption.Value

		if not Value2 then
			return
		end

		local v1431 = t134[tostring(Value2)]

		if not v1431 then
			return
		end

		if not v1431.Parent then
			return
		end

		if not v1431.PrimaryPart then
			return
		end

		if LocalPlayer.Character then
			LocalPlayer.Character:PivotTo(v1431:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))

			return true
		end
	end
	voidwareInternal.Functions.IsRiftDropdownValueValid = function()
		local Value2 = Options.RiftTPOption and Options.RiftTPOption.Value

		if Value2 then
			return t134[tostring(Value2)] ~= nil
		end

		return false
	end
	voidwareInternal.Functions.RefreshRiftDropdown = function()
		local t135 = {}

		for k in t134, nil, nil do
			local v1435 = tostring(k)

			if not t135[v1435] then
				table.insert(t135, v1435)
			end
		end

		t133 = t135
		RiftTPOption:SetValues(t133)
	end
	voidwareInternal.Functions.CheckRiftTranslations = function()
		local v1436 = false

		for k, v in t134, nil, nil do
			if v == nil or v.Parent == nil or v.PrimaryPart == nil then
				t134[k] = nil
				v1436 = true
			end
		end

		if v1436 then
			voidwareInternal.Functions.RefreshRiftDropdown()
		end

		return v1436
	end
	voidwareInternal.Functions.ModifyRiftDropdown = function(p451)
		if p451 ~= nil and p451.Parent ~= nil then
			if p451:IsA("Model") then
				if table.find(t134, p451) then
					return
				end

				t134[p451.Name .. "_" .. v1224()] = p451

				if not voidwareInternal.Functions.CheckRiftTranslations() then
					voidwareInternal.Functions.RefreshRiftDropdown()
				end

				return
			end
		end
	end
end

local function v1439(p452)
	if lib.Unloaded then
		return
	end

	if not (p452 ~= nil and p452.Parent ~= nil and p452:IsA("Model")) then
		return
	end

	if not table.find({
		"Corrupted Tree Rift",
		"Corrupted Wolf Rift"
	}, p452.Name) then
		return
	end

	voidwareInternal.Functions.Alert2("Voidware | Hard Mode Update", ("Detected rift! %*"):format(tostring(p452.Name)), 5)

	local ok2, result = pcall(voidwareInternal.Functions.ModifyRiftDropdown, p452)

	if not ok2 then
		local warn_ = warn
		local v1443 = ("Rift Dropdown: %*"):format(tostring(result))

		warn_(v1443)
	end
end

v22(function()
	lib:GiveSignal(workspace:WaitForChild("Map"):WaitForChild("Landmarks").ChildAdded:Connect(function(child)
		task.delay(0.3, function()
			local ok2, result = pcall(v1439, child)

			if not ok2 then
				local warn_ = warn
				local v1447 = ("Rift Handler (Child Added): %* -> %*"):format(tostring(child), tostring(result))

				warn_(v1447)
			end
		end)
	end))

	local Landmarks = workspace:WaitForChild("Map"):WaitForChild("Landmarks")

	for _, v in Landmarks:GetChildren() do
		if lib.Unloaded then
			break
		end

		local ok2, result = pcall(v1439, v)

		if not ok2 then
			local warn_ = warn
			local v1454 = ("Rift Handler: %* -> %*"):format(tostring(v), tostring(result))

			warn_(v1454)
		end
	end
end, 5)

local v1455 = t9.Main:AddLeftGroupbox("Fairy Update", "nut")

v1455:AddButton("Teleport to Fairy Tree", function()
	local v1456 = workspace.Map.Landmarks:FindFirstChild(tostring("Fairy Tree"))

	if v1456 == nil or v1456.Parent == nil or v1456.ClassName ~= "Model" or v1456.PrimaryPart == nil then
		voidwareInternal.Functions.Alert(tostring("Fairy Tree") .. " structure hasn't spawned on the map yet! Try exploring the map :D")
	else
		LocalPlayer.Character:PivotTo(v1456:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0))
	end
end)
voidwareInternal.Functions.CreateCustomDropdown(v1455, "FairyUpdateBringOption", {
	Text = "Bring Choice",
	Values = { "Acorn" },
	Default = { "Acorn" },
	Multi = true
})
v1455:AddButton("Bring Selected Items", function()
	local Value2 = Options.FairyUpdateBringOption and Options.FairyUpdateBringOption.Value or {}

	if #Value2 < 1 then
		voidwareInternal.Functions.Alert("No options selected!", 1.5)

		return
	end

	voidwareInternal.Functions.BringItems("FairyUpdateBring", Value2, nil, nil, nil, LocalPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))
end)

do
	local Christmas = t9.Main:AddRightGroupbox("Christmas", "tree-pine")

	Christmas:AddButton("Teleport to random christmas present", function()
		local tagged = CollectionService:GetTagged("ChristmasPresent")

		if not (#tagged < 1) then
			local v1460 = tagged[math.random(1, #tagged)]

			if v1460 and v1460.Parent and v1460.PrimaryPart then
				LocalPlayer.Character:PivotTo(v1460:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0))
			else
				voidwareInternal.Functions.Alert("Failed to teleport to a present! Try again :D", 3)
			end

			return
		end

		voidwareInternal.Functions.Alert("No presents found on the map! Try exploring :D", 3)
	end, "Amazing for farming those presents :D")
	voidwareInternal.Functions.PresentAutoFarmFunction = function()
		local tagged = CollectionService:GetTagged("ChristmasPresent")

		if #tagged < 1 then
			return
		end

		for _, v in tagged, nil, nil do
			LocalPlayer.Character:PivotTo(v:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0))
			voidwareInternal.Functions.Alert(("Opening up %*!"):format(tostring(v)), 1.5)
			pcall(function()
				fireproximityprompt(v:FindFirstChild("Main"):FindFirstChild("ProximityAttachment"):FindFirstChildOfClass("ProximityPrompt"))
			end)
			task.wait(0.5)
		end
	end

	local thread2

	Christmas:AddToggle("AutoClaimPresents", {
		Text = "Presents Farm",
		Default = false
	}):OnChanged(function(p453)
		if p453 then
			pcall(function()
				task.cancel(thread2)
			end)
			thread2 = task.spawn(function()
				while true do
					task.wait(1)
					pcall(voidwareInternal.Functions.PresentAutoFarmFunction)

					if not Toggles.AutoClaimPresents.Value then
						break
					elseif lib.Unloaded then
						break
					end
				end
			end)
		end
	end)
	Christmas:AddButton("Bring All Christmas Lights", function()
		voidwareInternal.Functions.BringItems("ChristmasLights", { "Christmas Lights" }, nil, nil, nil, LocalPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))
	end, "Perfect for decorating pines :D")
	voidwareInternal.Functions.FetchLightableTrees = function()
		local tagged = CollectionService:GetTagged("ChristmasDecor")

		if #tagged < 1 then
			return {}
		end

		local t136 = {}
		local Landmarks = workspace:WaitForChild("Map"):WaitForChild("Landmarks")

		for _, v in tagged, nil, nil do
			if v.ClassName == "Model" and v.Parent == Landmarks then
				table.insert(t136, v)
			end
		end

		return t136
	end
	Christmas:AddButton("Teleport to Random Tree with Lights", function()
		local LightTrees = voidwareInternal.LightTrees

		if not LightTrees or #LightTrees < 1 then
			voidwareInternal.Functions.Alert("Failure finding a tree :c Try exploring the map", 3)

			return
		end

		local function v1471()
			for _, v in LightTrees, nil, nil do
				if not v.PrimaryPart then
					continue
				end

				if v.Parent == workspace.Map.Foliage then
					return v
				end
			end
		end

		local v1474 = v1471()

		if v1474 then
			LocalPlayer.Character:PivotTo(v1474:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0))

			return
		end

		voidwareInternal.Functions.Alert("Failure finding a tree :c Try exploring the map", 3)
	end, "Use this to get Christmas Lights")
	Christmas:AddButton("Light Random Christmas Pine", function()
		local ok2, result = pcall(function()
			local v1477 = voidwareInternal.Functions.FetchLightableTrees()

			if #v1477 < 1 then
				voidwareInternal.Functions.Alert("Couldn't find a christmas pine to light :c Try exploring the map", 3)

				return
			end

			local v1478 = v1477[1]

			if not v1478 then
				return
			end

			if not LocalPlayer.Inventory:FindFirstChild("Christmas Lights") then
				voidwareInternal.Functions.Alert("Couldn't find christmas lights in your inventory :c Try breaking a tree with christmas lights", 5)

				return
			end

			LocalPlayer.Character:PivotTo(v1478:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0))

			local response = ReplicatedStorage2.RemoteEvents.RequestChristmasDecorate:InvokeServer(v1478, LocalPlayer.Inventory:FindFirstChild("Christmas Lights"))

			if select(2, pcall(function()
				return response.Success
			end)) then
				voidwareInternal.Functions.Alert(("Successfully lit %*!"):format(tostring(v1478)), 3)
				v1478:RemoveTag("ChristmasDecor")
			end
		end)

		if not ok2 then
			voidwareInternal.Functions.Alert2("Light Pine", ("Error: %*"):format(tostring(result)), 3)
		end
	end, "Use this with christmas lights :D")
	Christmas:AddButton("Teleport to Santa's Sack", function()
		local v1480 = workspace.Map.Landmarks:FindFirstChild(tostring("Santa's Sack"))

		if v1480 == nil then
			voidwareInternal.Functions.Alert(tostring("Santa's Sack") .. " structure hasn't spawned on the map yet! Try exploring the map :D")

			return
		elseif v1480.Parent == nil or v1480.ClassName ~= "Model" or v1480.PrimaryPart == nil then
			voidwareInternal.Functions.Alert(tostring("Santa's Sack") .. " structure hasn't spawned on the map yet! Try exploring the map :D")
		else
			LocalPlayer.Character:PivotTo(v1480:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0))
		end
	end)
	Christmas:AddButton("Teleport to Santa's Workshop", function()
		local v1481 = workspace.Map.Landmarks:FindFirstChild(tostring("Workshop Foundations"))

		if v1481 == nil or v1481.Parent == nil or v1481.ClassName ~= "Model" or v1481.PrimaryPart == nil then
			voidwareInternal.Functions.Alert(tostring("Workshop Foundations") .. " structure hasn't spawned on the map yet! Try exploring the map :D")
		else
			LocalPlayer.Character:PivotTo(v1481:GetPrimaryPartCFrame() + Vector3.new(0, 20, 0))
		end
	end)
	Christmas:AddButton("Claim All Gold Stacks", function()
		voidwareInternal.Functions.ClaimAllGoldStacks()
	end, "Automatically claims all gold stacks over the map!")

	local t137 = {}
	local t138 = {}
	local ElfTPOption = Christmas:AddDropdown("ElfTPOption", {
		Text = "Elf Teleport",
		Values = {},
		Multi = false,
		Default = nil
	})

	Christmas:AddButton("Teleport To Chosen Elf", function()
		if voidwareInternal.Functions.CheckElfDropdownTranslations() then
			voidwareInternal.Functions.Alert("There was an issue teleporting, please try again", 3)

			return
		end

		if voidwareInternal.Functions.IsElfDropdownValueValid() then
			if voidwareInternal.Functions.TeleportToElfFromDropdownValue() then
				return
			end

			voidwareInternal.Functions.Alert("Unable to teleport to Elf :c Try again with different elf", 3)

			return
		end

		if #t137 > 0 then
			voidwareInternal.Functions.Alert("Invalid Dropdown Choice, Please choose an elf to teleport to \n from the dropdown!", 3)
		else
			voidwareInternal.Functions.Alert("No Elfs for saving found :C", 3)
		end
	end)
	voidwareInternal.Functions.TeleportToElfFromDropdownValue = function()
		local Value2 = Options.ElfTPOption and Options.ElfTPOption.Value

		if not Value2 then
			return
		end

		local v1486 = t138[tostring(Value2)]

		if not v1486 then
			return
		end

		if not v1486.Parent then
			return
		end

		if not v1486.PrimaryPart then
			return
		end

		if LocalPlayer.Character then
			LocalPlayer.Character:PivotTo(v1486:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))

			return true
		end
	end
	voidwareInternal.Functions.IsElfDropdownValueValid = function()
		local Value2 = Options.ElfTPOption and Options.ElfTPOption.Value

		if Value2 then
			return t138[tostring(Value2)] ~= nil
		end

		return false
	end
	voidwareInternal.Functions.RefreshChristmasElfDropdown = function()
		local t139 = {}

		for k in t138, nil, nil do
			local v1490 = tostring(k)

			if not t139[v1490] then
				table.insert(t139, v1490)
			end
		end

		t137 = t139
		ElfTPOption:SetValues(t137)
	end
	voidwareInternal.Functions.CheckElfDropdownTranslations = function()
		local v1491 = false

		for k, v in t138, nil, nil do
			if v == nil or v.Parent == nil or v.PrimaryPart == nil then
				t138[k] = nil
				v1491 = true
			end
		end

		if v1491 then
			voidwareInternal.Functions.RefreshChristmasElfDropdown()
		end

		return v1491
	end

	local function modifyChristmasElfDropdown(p454)
		if not (p454 ~= nil and p454.Parent ~= nil and p454:IsA("Model")) then
			return
		end

		if table.find(t138, p454) then
			return
		end

		t138[p454.Name .. "_" .. v1224()] = p454

		if not voidwareInternal.Functions.CheckElfDropdownTranslations() then
			voidwareInternal.Functions.RefreshChristmasElfDropdown()
		end
	end

	voidwareInternal.Functions.ModifyChristmasElfDropdown = modifyChristmasElfDropdown

	local function v1495(child)
		if child ~= nil and child.Parent ~= nil then
			if child:IsA("Model") then
				if table.find({
					"Stuck Elf",
					"Fallen Elf"
				}, child.Name) then
					pcall(voidwareInternal.Functions.ModifyChristmasElfDropdown, child)
				end

				return
			end
		end
	end

	voidwareInternal.Functions.HookChristmasLocation = function(p455)
		if p455 ~= nil then
			if p455.Parent ~= nil and p455:IsA("Model") then
				local Functional_ = p455:WaitForChild("Functional", 5)

				if not Functional_ then
					return
				end

				if Functional_.ClassName ~= "Folder" then
					return
				end

				for _, v in Functional_:GetChildren() do
					pcall(v1495, v)
				end

				lib:GiveSignal(Functional_.ChildAdded:Connect(v1495))

				return
			end
		end
	end

	local function v1499(child)
		if child ~= nil and child.Parent ~= nil then
			if child:IsA("Model") then
				if table.find({
					"Elf Ice Lake",
					"Elf Tree",
					"Elf In Snow"
				}, child.Name) then
					pcall(voidwareInternal.Functions.HookChristmasLocation, child)
				end

				return
			end
		end
	end

	v22(function()
		local Landmarks = workspace:WaitForChild("Map"):WaitForChild("Landmarks")

		for _, v in Landmarks:GetChildren() do
			pcall(v1499, v)
		end

		lib:GiveSignal(workspace:WaitForChild("Map"):WaitForChild("Landmarks").ChildAdded:Connect(v1499))
	end, 5)
	voidwareInternal.Functions.GetShovel = function()
		if LocalPlayer:FindFirstChild("Inventory") then
			return LocalPlayer:FindFirstChild("Inventory"):FindFirstChild("Snow Shovel")
		end
	end
	voidwareInternal.Functions.FetchShovelPosition = function()
		if not LocalPlayer.Character then
			return
		end

		if LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
			return (LocalPlayer.Character:FindFirstChild("HumanoidRootPart").CFrame * CFrame.new(0, 0, -4) + Vector3.new(0, 4, 0)).Position
		end
	end

	local thread3

	Christmas:AddToggle("SpamShovelToggle", {
		Text = "Spam Use Shovel",
		Default = false
	}):OnChanged(function(p456)
		if p456 then
			task.wait(0.1)

			local RequestSnowShovelDig = ReplicatedStorage2.RemoteEvents:FindFirstChild("RequestSnowShovelDig")

			if not RequestSnowShovelDig then
				voidwareInternal.Functions.Alert("Remote for shovel not found :c", 3)
				Toggles.SpamShovelToggle:SetValue(false)

				return
			end

			local v1505 = voidwareInternal.Functions.GetShovel()

			if not v1505 then
				voidwareInternal.Functions.Alert("Please get a shovel from Santa's sack first!", 3)
				Toggles.SpamShovelToggle:SetValue(false)

				return
			end

			if thread3 then
				pcall(function()
					task.cancel(thread3)
				end)
				thread3 = nil
			end

			thread3 = task.spawn(function()
				while true do
					task.wait(0.5)

					local ok2, result = pcall(voidwareInternal.Functions.FetchShovelPosition)

					print(ok2, result)

					if ok2 then
						pcall(function()
							RequestSnowShovelDig:InvokeServer(v1505, result)
						end)

						if not Toggles.SpamShovelToggle.Value then
							return
						end

						if lib.Unloaded then
							return
						end

						continue
					end

					break
				end

				return task.wait(1)
			end)
		elseif thread3 then
			pcall(function()
				task.cancel(thread3)
			end)
			thread3 = nil
		end
	end)
end

local Classes = t9.Main:AddLeftGroupbox("Classes", "lasso")

Classes:AddLabel("No idea what else to add to this empty update :/")
Classes:AddButton("Enable Explorer Class", function()
	LocalPlayer:SetAttribute("ClassLevel", 3)
	LocalPlayer:SetAttribute("Class", "Explorer")
end, "This enables the explorer class' functions for FREE!")

local Thanksgiving = t9.Main:AddLeftGroupbox("Thanksgiving", "drumstick")

Thanksgiving:AddButton("Teleport to Thanksgiving Plot", function()
	local v1510 = workspace.Map.Landmarks:FindFirstChild(tostring("Thanksgiving Plot"))

	if v1510 == nil or v1510.Parent == nil or v1510.ClassName ~= "Model" or v1510.PrimaryPart == nil then
		voidwareInternal.Functions.Alert(tostring("Thanksgiving Plot") .. " structure hasn't spawned on the map yet! Try exploring the map :D")
	else
		LocalPlayer.Character:PivotTo(v1510:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0))
	end
end)
voidwareInternal.Functions.CreateCustomDropdown(Thanksgiving, "ThanksgivingBringOption", {
	Text = "Bring Choice",
	Values = {
		"Stuffing",
		"Sweet Potato",
		"Ribs",
		"Turkey Leg",
		"Chilli"
	},
	Default = {
		"Stuffing",
		"Sweet Potato",
		"Ribs",
		"Turkey Leg",
		"Chilli"
	},
	Multi = true
})
Thanksgiving:AddButton("Bring Selected Items", function()
	local Value2 = Options.ThanksgivingBringOption and Options.ThanksgivingBringOption.Value or {}

	if #Value2 < 1 then
		voidwareInternal.Functions.Alert("No options selected!", 1.5)

		return
	end

	voidwareInternal.Functions.BringItems("ThanksgivingBring", Value2, nil, nil, nil, LocalPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))
end)
Thanksgiving:AddLabel("You can also use the Fishing exploits by searching for the 'Fishing' tab :D")

local v1512 = t9.Main:AddLeftGroupbox("Injured Deer", "bone")

v1512:AddLabel("No idea what else to add to this empty update ._.")
v1512:AddButton("Teleport All Food", function()
	local v1513 = t16

	pcall(function()
		table.remove(v1513, table.find(v1513, "MedKit"))
		table.remove(v1513, table.find(v1513, "Bandage"))
	end)
	voidwareInternal.Functions.BringItems("Food", v1513, nil, nil, nil, LocalPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))
end)
v1512:AddButton("Bring Fur Tuft", function()
	voidwareInternal.Functions.BringItems("TurfDeer", { "Purple Fur Tuft" }, nil, nil, nil, LocalPlayer.Character:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0))
end)

do
	local v1514 = t9.Main:AddLeftGroupbox("Candy Farm", "candy")

	findTargets = function(p457, p458)
		if p458 > 3 then
			return {}
		end

		local t140 = {}

		for _, child in ipairs(p457:GetChildren()) do
			if child:IsA("BasePart") then
				table.insert(t140, child)
			end

			for _, v in ipairs(findTargets(child, p458 + 1)) do
				table.insert(t140, v)
			end
		end

		return t140
	end

	if changedFrom == "Wind" then
		v1514:Section({
			Title = "The most op candy farm ever 🍬 !",
			TextSize = 18,
			TextTransparency = 0.35,
			FontWeight = Enum.FontWeight.Medium
		})
	end

	Toggles.INFCANDY = {
		Value = false
	}

	local thread2

	v1514:AddButton("Infinite Candy 🍬 🍭", function()
		pcall(function()
			task.cancel(thread2)
			thread2 = nil
		end)
		thread2 = task.spawn(function()
			Toggles.INFCANDY.Value = true

			local t141 = {}

			for _, v in ipairs({
				workspace.Map,
				workspace.Items,
				workspace.Characters
			}) do
				for _, v3 in ipairs(findTargets(v, 0)) do
					table.insert(t141, v3)
				end
			end

			for i, v in ipairs(t141) do
				task.spawn(pcall, function()
					ReplicatedStorage2.RemoteEvents.CarnivalCompleteShootingGallery:FireServer(v)
				end)

				if not Toggles.INFCANDY.Value or lib.Unloaded then
					break
				end

				if i % 100 == 0 then
					task.wait(0.05)
				end
			end

			voidwareInternal.Functions.Alert("Candy process done ✅", 0.5)
			Toggles.INFCANDY.Value = false
		end)
	end)
	voidwareInternal.StoreChanged:Connect("Candy", function(p459)
		if Toggles.INFCANDY.Value then
			voidwareInternal.Functions.Alert("Candy reached " .. tostring(p459) .. "!", 0.5)

			return
		end
	end)
	v1514:AddButton("Server Hop", function()
		voidwareInternal.Functions.Alert("Found server ✅ teleporting...", 3)

		local s10 = [[			repeat task.wait() until game:IsLoaded()
			local lplr = game:GetService("Players").LocalPlayer
			if tostring(game.PlaceId) ~= "126509999114328" then
				pcall(function() queue_on_teleport("loadstring(readfile("teleport_script.txt"))()) end)
				game:GetService("TeleportService"):Teleport(126509999114328)
			end
		]]

		if shared.VoidDev then
			s10 = "shared.VoidDev = true\n" .. s10
		end

		pcall(function()
			writefile("teleport_script.txt", s10)
		end)

		local u1529

		LocalPlayer.OnTeleport:Connect(function()
			if not u1529 then
				u1529 = true
				pcall(function()
					queue_on_teleport(s10)
				end)
			end
		end)

		local ok2, result = pcall(function()
			TeleportService:Teleport(126509999114328)
		end)

		if not ok2 then
			voidwareInternal.Functions.Alert("Couldn't teleport to the server :c Try again in 1-2 minutes", 1.5)
			warn("Teleport Error: " .. tostring(result))
		end
	end, "Use this to get as much candy as possible from different games as fast as possible 🍭 !")
end

t9.Main:AddLeftGroupbox("Maze", "milestone"):AddButton("TP to end", function()
	local ok2, result = pcall(function()
		return workspace.HalloweenMazeStuff.HalloweenMaze.Misc["Halloween Maze Chest"]
	end)

	if ok2 and result.PrimaryPart then
		LocalPlayer.Character:PivotTo(result:GetPrimaryPartCFrame() + Vector3.new(0, 15, 0))
	else
		voidwareInternal.Functions.Alert("Unable to locate the end chest :c", 2)
	end
end)

do
	local Halloween = t9.Main:AddRightGroupbox("Halloween", "ghost")

	Halloween:AddButton("Equip Vampire Class", function()
		voidwareInternal.Functions.EquipClass("Vampire", 3, true)
	end)
	Halloween:AddButton("Bring Pumpkins", function()
		voidwareInternal.Functions.SetBringLocationToPlayer()
		voidwareInternal.Functions.BringItems("Pumpkins", { "Pumpkin" })
	end)
	Halloween:AddButton("Bring Candles", function()
		voidwareInternal.Functions.SetBringLocationToPlayer()
		voidwareInternal.Functions.BringItems("Candles", { "Halloween Candle" })
	end)
	Halloween:AddButton("Open All Chests via Auto Chest", function()
		if Toggles.AutoChestToggle then
			if Toggles.AutoChestToggle.Value then
				Toggles.AutoChestToggle:SetValue(false)
			end

			Toggles.AutoChestToggle:SetValue(true)
			task.wait(0.5)
			Toggles.AutoChestToggle:SetValue(false)

			return
		end
	end, "By opening all chests you have a bigger chance of bringing a lot of halloween candles 🕯️")

	if changedFrom == "Wind" then
		Halloween:Section({
			Title = "Halloween House TP",
			TextXAlignment = "Left",
			TextSize = 17,
			Icon = "telescope"
		})
	end

	local t142 = {}
	local t143 = {}

	CleanTable = function(p460)
		local t144 = {}

		for _, v in p460, nil, nil do
			if not table.find(t143, tostring(v)) and not table.find(t144, tostring(v)) then
				table.insert(t144, tostring(v))
			end
		end

		return t144
	end
	Halloween:AddDropdown("HalloweenHouseChoice", {
		Text = "Halloween House Choice",
		Values = t142,
		Default = nil
	})
	t142 = collection("HalloweenHouse", function(p461, p462)
		Options.HalloweenHouseChoice:SetValues(CleanTable(t142))
		table.insert(p461, p462)
	end)
	pcall(function()
		Options.HalloweenHouseChoice:SetValues(CleanTable(t142))
	end)
	Halloween:AddButton("Teleport to Halloween House", function()
		if not Options.HalloweenHouseChoice.Value then
			voidwareInternal.Functions.Alert("You must choose a house to tp to first!", 3)

			return
		end

		for _, v in t142, nil, nil do
			if tostring(v) ~= Options.HalloweenHouseChoice.Value then
				continue
			end

			if v.PrimaryPart then
				LocalPlayer.Character:PivotTo(v:GetPrimaryPartCFrame() + Vector3.new(0, 50, 0))
				voidwareInternal.Functions.Alert("Successfully teleported to " .. tostring(Options.HalloweenHouseChoice.Value) .. "! Good luck 👻", 3)

				continue
			end

			table.insert(t143, tostring(Options.HalloweenHouseChoice.Value))
			voidwareInternal.Functions.Alert("Unable to teleport to " .. tostring(Options.HalloweenHouseChoice.Value) .. "! Try another one :c", 5)
			pcall(function()
				Options.HalloweenHouseChoice:SetValues(CleanTable(t142))
			end)

			return
		end
	end)
	Halloween:AddButton("Refresh Halloween House List", function()
		Options.HalloweenHouseChoice:SetValues(CleanTable(t142))
	end)
end

do
	local Taming = t9.Main:AddLeftGroupbox("Taming", "land-plot")

	Taming:AddButton("Equip Zookeeper class", function()
		voidwareInternal.Functions.EquipClass("Zookeeper", 3, true)
	end)
	Taming:AddButton("Bring Carrots", function()
		voidwareInternal.Functions.SetBringLocationToPlayer()
		voidwareInternal.Functions.BringItems("Carrots", { "Carrot" })
	end)
	Taming:AddButton("Bring Steak", function()
		voidwareInternal.Functions.SetBringLocationToPlayer()
		voidwareInternal.Functions.BringItems("Steak", {
			"Steak",
			"Morsel",
			"Cooked Morsel",
			"Cooked Steak"
		})
	end)

	local t145 = {}
	local u1544

	Taming:AddToggle("TameMinigameSuccessRate", {
		Text = "100% Taming Success Rate",
		Default = false
	}):OnChanged(function(p463)
		if p463 then
			local ok2 = pcall(function()
				local module = require(game.ReplicatedStorage.Tools["Taming Flute"])
				local v1548 = table.clone(debug.getupvalue(module.StartTamingMinigame, 1))

				for _, v in pairs(v1548) do
					v.ZoneSize = 1
					v.Gravity = 0.1
					v.LossRate = 0.1
					v.MaxBarMovement = 0
				end

				debug.setupvalue(module.StartTamingMinigame, 1, v1548)
			end)

			if not ok2 then
				local result2

				ok2, result2 = pcall(function()
					local Bar = player.PlayerGui.Interface.TamingFluteFrame.TimingBar.Bar

					t145.BarYScale = Bar.Size.Y.Scale
					t145.BarYOffset = Bar.Size.Y.Offset
					u1544 = function()
						Bar.Size = UDim2.new(Bar.Size.X.Scale, Bar.Size.X.Offset, t145.BarYScale, t145.BarYOffset)
					end
					Bar.Size = UDim2.new(bar.Size.X.Scale, bar.Size.X.Offset, 1, 100)
				end)
			end

			if not ok2 then
				voidwareInternal.Functions.Alert("There was an error :c Your executor might not support this", 3)
			end
		elseif u1544 then
			pcall(u1544)
			u1544 = nil

			return
		end
	end)
	Taming:AddToggle("InstantTameMinigame", {
		Text = "Instant Taming Minigame",
		Default = false
	}):OnChanged(function(p464)
		if p464 then
			local ok2 = pcall(function()
				local module = require(game.ReplicatedStorage.Tools["Taming Flute"])
				local v1556 = table.clone(debug.getupvalue(module.StartTamingMinigame, 1))

				for _, v in pairs(v1556) do
					v.TameDuration = 0.1
					v.Gravity = 0.1
					v.LossRate = 0.1
					v.MaxBarMovement = 0
				end

				debug.setupvalue(module.StartTamingMinigame, 1, v1556)
			end)

			if not ok2 then
				voidwareInternal.Functions.Alert("There was an error :c Your executor might not support this", 3)
			end
		end
	end)
end

local Fishing = t9.Main:AddLeftGroupbox("Fishing", "fish")

Fishing:AddButton("Teleport to Fishing Hut", function()
	if workspace.Map.Landmarks:FindFirstChild("Fishing Hut") then
		LocalPlayer.Character:PivotTo(workspace.Map.Landmarks["Fishing Hut"]:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0))

		return
	end

	voidwareInternal.Functions.Alert("Fishing Hut not spawned on the map :c")
end)
Fishing:AddToggle("FullSuccessRate", {
	Text = "100% Fishing Success Rate",
	Default = false
}):OnChanged(addModify(ReplicatedStorage2:WaitForChild("Tools")["Fishing Rod"], "FullSuccessRate", function(p465)
	return p465.Pull
end, "X", "Y", nil, "fishing"))
Fishing:AddToggle("InstantCatch", {
	Text = "Instant Catch Fish",
	Default = false
}):OnChanged(addModify(ReplicatedStorage2:WaitForChild("Tools")["Fishing Rod"], "InstantCatch", function(p466)
	return p466.Pull
end, "CatchGoal", "CatchProgress", true))
voidwareInternal.Functions.FindMapTargets = function(p467)
	local t146 = {}

	check = function(p468)
		if type(p467) == "function" then
			return p467(p468)
		end

		if type(p467) == "table" then
			return table.find(p467, tostring(p468))
		end

		warn("Invalid verify passed!", p468)

		return true
	end

	for _, child in pairs(workspace.Map.Foliage:GetChildren()) do
		local ok2, result = pcall(function()
			if check(child) then
				table.insert(t146, child)
			end
		end)

		if not ok2 then
			warn(result)
		end
	end

	for _, child in pairs(workspace.Map.Landmarks:GetChildren()) do
		local ok2, result = pcall(function()
			if check(child) then
				table.insert(t146, child)
			end
		end)

		if not ok2 then
			warn(result)
		end
	end

	return t146
end

do
	local Performance = t9.Main:AddRightGroupbox("Performance", "gauge")

	Performance:AddToggle("LowGFX", {
		Text = "Low GFX",
		Default = false
	}):OnChanged(function(p469)
		if p469 then
			voidwareInternal.Temp.LowGFX_Originals = voidwareInternal.Temp.LowGFX_Originals or {}

			local Terrain = workspace:FindFirstChildOfClass("Terrain")

			if Terrain then
				voidwareInternal.Temp.LowGFX_Originals.Terrain = {
					WaterWaveSize = Terrain.WaterWaveSize,
					WaterWaveSpeed = Terrain.WaterWaveSpeed,
					WaterReflectance = Terrain.WaterReflectance,
					WaterTransparency = Terrain.WaterTransparency
				}
				Terrain.WaterWaveSize = 0
				Terrain.WaterWaveSpeed = 0
				Terrain.WaterReflectance = 0
				Terrain.WaterTransparency = 1
			end

			voidwareInternal.Temp.LowGFX_Originals.Lighting = {
				GlobalShadows = Lighting.GlobalShadows,
				FogEnd = Lighting.FogEnd,
				FogStart = Lighting.FogStart
			}
			Lighting.GlobalShadows = false
			Lighting.FogEnd = 9e9
			Lighting.FogStart = 9e9
			pcall(function()
				voidwareInternal.Temp.LowGFX_Originals.QualityLevel = settings().Rendering.QualityLevel
				settings().Rendering.QualityLevel = 1
			end)
			voidwareInternal.Temp.LowGFX_Originals.BaseParts = {}

			for _, descendant in pairs(game:GetDescendants()) do
				if descendant:IsA("BasePart") then
					voidwareInternal.Temp.LowGFX_Originals.BaseParts[descendant] = {
						Material = descendant.Material,
						Reflectance = descendant.Reflectance,
						BackSurface = descendant.BackSurface,
						BottomSurface = descendant.BottomSurface,
						FrontSurface = descendant.FrontSurface,
						LeftSurface = descendant.LeftSurface,
						RightSurface = descendant.RightSurface,
						TopSurface = descendant.TopSurface
					}
					descendant.Material = "Plastic"
					descendant.Reflectance = 0
					descendant.BackSurface = "SmoothNoOutlines"
					descendant.BottomSurface = "SmoothNoOutlines"
					descendant.FrontSurface = "SmoothNoOutlines"
					descendant.LeftSurface = "SmoothNoOutlines"
					descendant.RightSurface = "SmoothNoOutlines"
					descendant.TopSurface = "SmoothNoOutlines"
				elseif descendant:IsA("Decal") then
					voidwareInternal.Temp.LowGFX_Originals[descendant] = descendant.Transparency
					descendant.Transparency = 1
				elseif descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
					voidwareInternal.Temp.LowGFX_Originals[descendant] = descendant.Lifetime
					descendant.Lifetime = NumberRange.new(0)
				end
			end

			voidwareInternal.Temp.LowGFX_Originals.PostEffects = {}

			for _, descendant in pairs(Lighting:GetDescendants()) do
				if descendant:IsA("PostEffect") then
					voidwareInternal.Temp.LowGFX_Originals.PostEffects[descendant] = descendant.Enabled
					descendant.Enabled = false
				end
			end

			voidwareInternal.Temp.LowGFX_DescendantConn = workspace.DescendantAdded:Connect(function(descendant)
				task.spawn(function()
					if descendant:IsA("ForceField") then
						RunService2.Heartbeat:Wait()
						descendant:Destroy()
					elseif descendant:IsA("Sparkles") or descendant:IsA("Smoke") or descendant:IsA("Fire") or descendant:IsA("Beam") then
						RunService2.Heartbeat:Wait()
						descendant:Destroy()

						return
					end
				end)
			end)
		else
			local Terrain = workspace:FindFirstChildOfClass("Terrain")

			if Terrain and voidwareInternal.Temp.LowGFX_Originals and voidwareInternal.Temp.LowGFX_Originals.Terrain then
				Terrain.WaterWaveSize = voidwareInternal.Temp.LowGFX_Originals.Terrain.WaterWaveSize
				Terrain.WaterWaveSpeed = voidwareInternal.Temp.LowGFX_Originals.Terrain.WaterWaveSpeed
				Terrain.WaterReflectance = voidwareInternal.Temp.LowGFX_Originals.Terrain.WaterReflectance
				Terrain.WaterTransparency = voidwareInternal.Temp.LowGFX_Originals.Terrain.WaterTransparency
			end

			if voidwareInternal.Temp.LowGFX_Originals and voidwareInternal.Temp.LowGFX_Originals.Lighting then
				Lighting.GlobalShadows = voidwareInternal.Temp.LowGFX_Originals.Lighting.GlobalShadows
				Lighting.FogEnd = voidwareInternal.Temp.LowGFX_Originals.Lighting.FogEnd
				Lighting.FogStart = voidwareInternal.Temp.LowGFX_Originals.Lighting.FogStart
			end

			pcall(function()
				if voidwareInternal.Temp.LowGFX_Originals and voidwareInternal.Temp.LowGFX_Originals.QualityLevel then
					settings().Rendering.QualityLevel = voidwareInternal.Temp.LowGFX_Originals.QualityLevel
				end
			end)

			if voidwareInternal.Temp.LowGFX_Originals and voidwareInternal.Temp.LowGFX_Originals.BaseParts then
				for k, basePart in pairs(voidwareInternal.Temp.LowGFX_Originals.BaseParts) do
					if k and k.Parent then
						k.Material = basePart.Material
						k.Reflectance = basePart.Reflectance
						k.BackSurface = basePart.BackSurface
						k.BottomSurface = basePart.BottomSurface
						k.FrontSurface = basePart.FrontSurface
						k.LeftSurface = basePart.LeftSurface
						k.RightSurface = basePart.RightSurface
						k.TopSurface = basePart.TopSurface
					end
				end
			end

			if voidwareInternal.Temp.LowGFX_Originals then
				for k, lowGFXOriginal in pairs(voidwareInternal.Temp.LowGFX_Originals) do
					if typeof(k) == "Instance" and k:IsA("Decal") then
						k.Transparency = lowGFXOriginal
					elseif typeof(k) == "Instance" and (k:IsA("ParticleEmitter") or k:IsA("Trail")) then
						k.Lifetime = lowGFXOriginal
					end
				end
			end

			if voidwareInternal.Temp.LowGFX_Originals and voidwareInternal.Temp.LowGFX_Originals.PostEffects then
				for k, postEffect in pairs(voidwareInternal.Temp.LowGFX_Originals.PostEffects) do
					if k and k.Parent then
						k.Enabled = postEffect
					end
				end
			end

			if voidwareInternal.Temp.LowGFX_DescendantConn then
				voidwareInternal.Temp.LowGFX_DescendantConn:Disconnect()
				voidwareInternal.Temp.LowGFX_DescendantConn = nil
			end

			voidwareInternal.Temp.LowGFX_Originals = nil
		end
	end)

	local function cleanupBigTrees()
		local v1583 = voidwareInternal.Functions.FindMapTargets(function(p470)
			return string.find(string.lower(tostring(p470.Name)), "treebig")
		end)

		if #v1583 < 1 then
			voidwareInternal.Functions.Alert("No big trees for cleanup :c", 1)

			return
		end

		for _, v in v1583, nil, nil do
			pcall(function()
				if LocalPlayer.Character ~= nil then
					if LocalPlayer.Character == v then
						return
					end
				end

				v:Destroy()
			end)
		end

		voidwareInternal.Functions.Alert("Cleaned up " .. tostring(#v1583) .. " big trees!", 1)
	end

	t61.CLEANUP_BIG_TREES = cleanupBigTrees
	Performance:AddButton("Cleanup Big Trees", cleanupBigTrees)
	Performance:AddButton("Cleanup Logs", function()
		local v1586 = voidwareInternal.Functions.FindMapTargets({ "Log" })

		if #v1586 < 1 then
			voidwareInternal.Functions.Alert("No big trees for cleanup :c", 1)

			return
		end

		for _, v in v1586, nil, nil do
			pcall(function()
				if LocalPlayer.Character ~= nil and LocalPlayer.Character == v then
					return
				end

				v:Destroy()
			end)
		end

		voidwareInternal.Functions.Alert("Cleaned up " .. tostring(#v1586) .. " big trees!", 1)
	end, "This delets ALL logs from the map PERMANENTLY!")
end

do
	local t147

	t147 = {
		createElement = function(p471, p472, p473)
			local t148 = {
				Type = p471,
				Props = p472 or {},
				Children = p473 or {}
			}

			if p472 and p472[t147.Ref] then
				t148.Ref = p472[t147.Ref]
				p472[t147.Ref] = nil
			end

			return t148
		end,
		Ref = function()
			return {
				Value = nil,
				getValue = function(p474)
					return p474.Value
				end
			}
		end
	}
	applyProps = function(p475, p476)
		for k, v in next, p476, nil do
			if k ~= "Parent" and k ~= "Adornee" then
				p475[k] = v
			end
		end

		if p476.Adornee then
			p475.Adornee = p476.Adornee
		end

		if p476.Parent then
			p475.Parent = p476.Parent
		end
	end
	createInstanceFromElement = function(p477)
		local BillboardGui

		if p477.Type == "BillboardGui" then
			BillboardGui = Instance.new("BillboardGui")
		elseif p477.Type == "Frame" then
			BillboardGui = Instance.new("Frame")
		elseif p477.Type == "UICorner" then
			BillboardGui = Instance.new("UICorner")
		else
			if p477.Type ~= "TextLabel" then
				return nil
			end

			BillboardGui = Instance.new("TextLabel")
		end

		applyProps(BillboardGui, p477.Props)

		if p477.Ref then
			p477.Ref.Value = BillboardGui
		end

		for _, v in next, p477.Children, nil do
			local v1596 = createInstanceFromElement(v)

			if v1596 then
				v1596.Parent = BillboardGui
			end
		end

		return BillboardGui
	end
	t147.mount = function(p478, p479)
		local v1597 = createInstanceFromElement(p478)

		if v1597 then
			v1597.Parent = p479
		end

		return {
			Instance = v1597
		}
	end
	t147.unmount = function(p480)
		if p480 and p480.Instance then
			p480.Instance:Destroy()
		end
	end

	local t149 = {
		healthbarMaid = {
			_tasks = {},
			DoCleaning = function(p481)
				for _, task_ in pairs(p481._tasks) do
					if type(task_) == "function" then
						pcall(task_)
					end
				end

				table.clear(p481._tasks)
			end,
			GiveTask = function(p482, p483)
				table.insert(p482._tasks, p483)
			end
		},
		healthbarPart = nil,
		healthbarBlockRef = nil,
		healthbarProgressRef = t147.Ref(),
		resourceHealthCache = {},
		customHealthbar = function(p484, p485, p486, p487, p488)
			if not p485:GetAttribute("Health") then
				return
			end

			local v1601 = tostring(p485)

			if not p484.resourceHealthCache[v1601] then
				p484.resourceHealthCache[v1601] = p487 or p485:GetAttribute("Health") or 50
			end

			local v1602 = p484.resourceHealthCache[v1601]
			local v1603 = p485:GetPrimaryPartCFrame().p / 3
			local healthbarBlockRef = {
				blockPosition = v1603
			}

			if not p484.healthbarPart or not p484.healthbarBlockRef or p484.healthbarBlockRef.blockPosition ~= healthbarBlockRef.blockPosition then
				p484.healthbarBlockRef = healthbarBlockRef

				local v1605 = math.clamp(p486 / v1602, 0, 1)
				local u1606 = true
				local Part = Instance.new("Part")

				Part.Size = Vector3.one
				Part.CFrame = CFrame.new(v1603 * 3)
				Part.Transparency = 1
				Part.Anchored = true
				Part.CanCollide = false
				Part.Parent = Workspace
				p484.healthbarPart = Part

				local v1608 = t147.mount(t147.createElement("BillboardGui", {
					Size = UDim2.fromOffset(160, 50),
					StudsOffset = Vector3.new(0, 3, 0),
					Adornee = Part,
					MaxDistance = 500,
					AlwaysOnTop = true
				}, { t147.createElement("Frame", {
					Size = UDim2.fromOffset(160, 50),
					BackgroundColor3 = Color3.new(0, 0, 0),
					BackgroundTransparency = 0.5
				}, {
					t147.createElement("UICorner", {
						CornerRadius = UDim.new(0, 5)
					}),
					t147.createElement("TextLabel", {
						Size = UDim2.fromOffset(145, 14),
						Position = UDim2.fromOffset(7, 5),
						BackgroundTransparency = 1,
						Text = p485.Name,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextYAlignment = Enum.TextYAlignment.Top,
						TextColor3 = Color3.new(1, 1, 1),
						TextScaled = true,
						Font = Enum.Font.Arial
					}),
					t147.createElement("Frame", {
						Size = UDim2.fromOffset(138, 4),
						Position = UDim2.fromOffset(11, 30),
						BackgroundColor3 = Color3.fromRGB(100, 100, 100)
					}, {
						t147.createElement("UICorner", {
							CornerRadius = UDim.new(1, 0)
						}),
						t147.createElement("Frame", {
							[t147.Ref] = p484.healthbarProgressRef,
							Size = UDim2.fromScale(v1605, 1),
							BackgroundColor3 = Color3.fromHSV(math.clamp(v1605 / 2.5, 0, 1), 0.89, 0.75)
						}, { t147.createElement("UICorner", {
							CornerRadius = UDim.new(1, 0)
						}) })
					})
				}) }), Part)

				p484.healthbarMaid:GiveTask(function()
					u1606 = false
					p484.healthbarBlockRef = nil
					t147.unmount(v1608)

					if p484.healthbarPart then
						p484.healthbarPart:Destroy()
						p484.healthbarPart = nil
					end

					p484.resourceHealthCache[v1601] = nil
				end)
				task.spawn(function()
					task.wait(5)

					if u1606 then
						p484.healthbarMaid:DoCleaning()
					end
				end)
			end

			local v1609 = math.clamp((p486 - p488) / v1602, 0, 1)

			if p484.healthbarProgressRef:getValue() then
				TweenService:Create(p484.healthbarProgressRef:getValue(), TweenInfo.new(0.3), {
					Size = UDim2.fromScale(v1609, 1),
					BackgroundColor3 = Color3.fromHSV(math.clamp(v1609 / 2.5, 0, 1), 0.89, 0.75)
				}):Play()
			end
		end
	}
	local n32 = 1

	generateSessionID = function()
		local v1611 = n32 .. "_" .. math.abs(LocalPlayer.UserId)

		n32 += 1

		return v1611
	end

	local t150 = {
		tree = nil,
		char = nil
	}

	smoothMove = function(p489, p490)
		local HumanoidRootPart2 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

		if not HumanoidRootPart2 then
			return
		end

		local CFrame_ = HumanoidRootPart2.CFrame

		for i = 1, p490 do
			HumanoidRootPart2.CFrame = CFrame_:Lerp(p489, i / p490)
			RunService2.Heartbeat:Wait()
		end
	end
	damageCharacter = function(p491, p492, p493)
		if not p491 then
			return
		end

		local ToolDamageObject = game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("ToolDamageObject")
		local v1617 = p493 or {}
		local v1618, v1619 = voidwareInternal.Functions.GetInventoryTool()

		if shared.KillauraDebug then
			print("damagechar", p491, tostring(v1618), tostring(v1619))
		end

		if not v1618 or v1619 ~= "MeleeWeapon" then
			return
		end

		local Character = LocalPlayer.Character

		if not Character or not Character:FindFirstChild("HumanoidRootPart") then
			return
		end

		t150 = {
			tree = nil,
			char = nil
		}

		local HumanoidRootPart2 = Character.HumanoidRootPart
		local PrimaryPart = p491.PrimaryPart or p491:FindFirstChild("HumanoidRootPart")

		if Toggles.AutoTPTargets ~= nil and Toggles.AutoTPTargets.Value and PrimaryPart then
			local tree = p492 and t150.tree ~= nil and t150.tree.Parent ~= nil and t150.tree or t150.char ~= nil and t150.char.Parent ~= nil and t150.char
			local Magnitude

			if tree then
				Magnitude = (HumanoidRootPart2.Position - tree.Position).Magnitude
			end

			local Magnitude2 = (HumanoidRootPart2.Position - PrimaryPart.Position).Magnitude

			if tree and Magnitude > 200 or not tree and Magnitude2 > 200 then
				local v1626 = false
				local v1627

				for _, v in pairs(v1617) do
					local PrimaryPart2 = v.PrimaryPart or v:FindFirstChild("HumanoidRootPart")

					if PrimaryPart2 and (HumanoidRootPart2.Position - PrimaryPart2.Position).Magnitude <= 200 then
						v1626 = true
						v1627 = PrimaryPart2

						break
					end
				end

				if v1626 and v1627 ~= nil then
					if p492 then
						t150.tree = v1627
					else
						t150.char = v1627
					end

					smoothMove(CFrame.new(v1627.Position) + Vector3.new(0, 40, 0), 10, 0.1)

					if shared.KillauraDebug then
						print("�� Teleported to distant target:", p491, "Distance:", Magnitude2)
					end
				end
			end
		end

		local t151 = {
			p491,
			v1618,
			generateSessionID(),
			HumanoidRootPart2 and HumanoidRootPart2.CFrame
		}
		local attribute = p491:GetAttribute("Health") or 50
		local ok2, result = pcall(function()
			return ToolDamageObject:InvokeServer(unpack(t151))
		end)

		if ok2 and result == ToolDamageObject then
			result = {
				Success = true
			}
		end

		if ok2 and result then
			if result.Success and (p492 and Toggles.AutoChopTreesVisualiser and Toggles.AutoChopTreesVisualiser.Value or tostring(p491) == "IceBlock" or string.find(tostring(p491), "Node")) then
				local attribute2 = p491:GetAttribute("Health") or attribute

				t149:customHealthbar(p491, attribute2, nil, attribute - attribute2)
			end
		end
	end
end

do
	local t152 = {}
	local n33 = 0
	local n34 = 1
	local IceBlock = collection("IceBlock")
	local Turret = collection("Turret", function(p494, p495)
		if p495.Parent == workspace.Structures then
			table.insert(p494, p495)

			return
		elseif p495:GetAttribute("EnemyTurret") and p495:IsDescendantOf(workspace) then
			table.insert(p494, p495)
		end
	end)

	local function v1641(p496)
		if typeof(p496) == "string" then
			return (p496:gsub("^Corrupted%s+", ""))
		end

		return p496
	end

	findNearbyTargets = function(p497)
		return (function()
			p497 = tonumber(p497)

			if not p497 then
				return {}
			end

			local W = tick()

			if W - n33 < n34 then
				return t152
			end

			n33 = W
			t152 = {}

			local W = LocalPlayer.Character

			if not (W and W:FindFirstChild("HumanoidRootPart")) then
				return t152
			end

			local Z = W.HumanoidRootPart

			for W, W in pairs(workspace.Characters:GetChildren()) do
				local d, w = pcall(function()
					local D = LocalPlayer.Character ~= W and (table.find(Value, W.Name) and W.Name or v1641(W.Name)) or "none"

					if W ~= LocalPlayer.Character and (table.find(Value, D) or string.find(D, "Child")) and not W:GetAttribute("NotAttackable") then
						local v = W.PrimaryPart and W:GetPrimaryPartCFrame().p

						if v and (Z.Position - v).Magnitude <= p497 then
							table.insert(t152, W)
						end
					end
				end)

				if not d then
					warn(w)
				end
			end

			pcall(function()
				if table.find(Value, "Turret") then
					for W, W in Turret do
						local v = W:GetPrimaryPartCFrame().p

						if v and (Z.Position - v).Magnitude <= p497 then
							table.insert(t152, W)
						end
					end
				end
			end)

			if table.find(Value, "Alien") then
				for W, W in pairs(workspace.Items:GetChildren()) do
					pcall(function()
						if W.Name == "Alien" and W.ClassName == "Model" and W.PrimaryPart then
							local v = W:GetPrimaryPartCFrame().p

							if v and (Z.Position - v).Magnitude <= p497 then
								table.insert(t152, W)
							end
						end
					end)
				end
			end

			if Toggles.IceAuraToggle and Toggles.IceAuraToggle.Value then
				for W, W in pairs(IceBlock) do
					if W:FindFirstChild("IceBlock") then
						table.insert(t152, W:FindFirstChild("IceBlock"))
					end
				end
			end

			if Toggles.OreAuraToggle and Toggles.OreAuraToggle.Value then
				for W, W in pairs(voidwareInternal.Craters) do
					if W.ClassName ~= "Model" then
						continue
					end

					if not W.PrimaryPart then
						continue
					end

					if not W:FindFirstChild("OreNodes") then
						continue
					end

					for Z, Z in W:FindFirstChild("OreNodes"):GetChildren() do
						if not string.find(Z.Name, "Node") then
							continue
						end

						table.insert(t152, Z)
					end
				end
			end

			return t152
		end)()
	end
end

shared.findNearbyTargets = findNearbyTargets
task.spawn(function()
	repeat
		local W, d = pcall(function()
			if not ((Toggles.IceAuraToggle and Toggles.IceAuraToggle.Value) or Toggles.KillAuraToggle.Value or (Toggles.OreAuraToggle and Toggles.OreAuraToggle.Value)) then
				return task.wait(1)
			end

			if not LocalPlayer.Character or not LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
				task.wait()

				return
			end

			local l, v = voidwareInternal.Functions.GetInventoryTool()

			if l and v == "MeleeWeapon" then
				local G = findNearbyTargets(Options.KillAuraRange.Value)

				if shared.KillauraDebug then
					if #G < 1 then
						warn(`Killaura: Targets are 0!`)
					end
				end

				for M, M in pairs(G) do
					task.spawn(function()
						pcall(damageCharacter, M, nil, G)
					end)
					RunService2.Heartbeat:Wait()
				end
			else
				if shared.KillauraDebug then
					warn(`Killaura rejected tool:{tostring(l)} | WeaponType:{tostring(v)}`)
				end
			end

			RunService2.Heartbeat:Wait()
		end)

		if not W then
			warn(`Killaura Error: {tostring(d)}`)
		end
	until lib.Unloaded
end)
Toggles.KillAuraToggle:OnChanged(function(p498)
	if p498 then
		voidwareInternal.Functions.Alert("Kill Aura Enabled! Make sure to equip a tool", 3)
	else
		voidwareInternal.Functions.Alert("Kill Aura Disabled", 3)
	end
end)

do
	local t153 = {}
	local n35 = 0

	findNearbyTrees = function(p499)
		local v1672 = tonumber(p499)

		if not v1672 then
			return {}
		end

		local now = tick()

		if now - n35 < 1 then
			return t153
		end

		n35 = now
		t153 = {}

		local Character = LocalPlayer.Character

		if not Character or not Character:FindFirstChild("HumanoidRootPart") then
			return t153
		end

		local HumanoidRootPart2 = Character.HumanoidRootPart

		for _, child in pairs(workspace.Map.Foliage:GetChildren()) do
			local ok2, result = pcall(function()
				if child ~= LocalPlayer.Character then
					if table.find(t109, child.Name) or (table.find(t109, "Big Tree") or string.find(string.lower(tostring(child.Name)), "corrupted")) and (string.find(string.lower(tostring(child.Name)), "treebig") or string.find(string.lower(tostring(child.Name)), "bigtree")) then
						local p = child.PrimaryPart and child:GetPrimaryPartCFrame().p

						if p and (HumanoidRootPart2.Position - p).Magnitude <= v1672 then
							table.insert(t153, child)
						end
					end
				end
			end)

			if not ok2 then
				warn(result)
			end
		end

		for _, child in pairs(workspace.Map.Landmarks:GetChildren()) do
			local ok2, result = pcall(function()
				if child ~= LocalPlayer.Character and (table.find(t109, child.Name) or (table.find(t109, "Big Tree") or string.find(string.lower(tostring(child.Name)), "corrupted")) and (string.find(string.lower(tostring(child.Name)), "treebig") or string.find(string.lower(tostring(child.Name)), "bigtree"))) then
					local p = child.PrimaryPart and child:GetPrimaryPartCFrame().p

					if p and (HumanoidRootPart2.Position - p).Magnitude <= v1672 then
						table.insert(t153, child)
					end
				end
			end)

			if not ok2 then
				warn(result)
			end
		end

		return t153
	end
end

Toggles.AutoChopTrees:OnChanged(function(p500)
	if p500 then
		voidwareInternal.Functions.Alert("Tree Farm Enabled! Make sure to equip a tool", 3)
		task.spawn(function()
			repeat
				if LocalPlayer.Character then
					if not LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
						task.wait()

						if not Toggles.AutoChopTrees.Value or lib.Unloaded then
							break
						end
					end

					if voidwareInternal.Functions.GetInventoryTool() then
						local Value2 = Toggles.AutoTPTargets and Toggles.AutoTPTargets.Value
						local v1687 = tonumber(Options.AutoChopTreesRange.Value)
						local v1688

						if Value2 then
							v1688 = v1687
						elseif v1687 < 300 then
							v1688 = v1687
						else
							v1688 = 250
						end

						local v1689 = findNearbyTrees(v1688)

						for _, v in pairs(v1689) do
							task.spawn(function()
								local ok2, result = pcall(damageCharacter, v, true, v1689)

								if not ok2 then
									warn("[tree farm]: " .. tostring(result))
								end
							end)
							RunService2.Heartbeat:Wait()
						end
					end

					RunService2.Heartbeat:Wait()
				else
					task.wait()
				end
			until not Toggles.AutoChopTrees.Value or lib.Unloaded
		end)
	else
		voidwareInternal.Functions.Alert("Tree Farm Disabled", 3)
	end
end)
voidwareInternal.Functions.GetBandageFromInventory = function(p501)
	local Inventory = LocalPlayer:WaitForChild("Inventory")

	for _, child in pairs(Inventory:GetChildren()) do
		if child.ClassName == "Model" then
			if child.Name == "Bandage" then
				return child
			end

			if p501 and child.Name == "MedKit" then
				return child
			end
		end
	end
end
voidwareInternal.Functions.GetHealth = function()
	if not LocalPlayer.Character then
		return
	end

	local Humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")

	if Humanoid then
		return Humanoid.Health
	end
end
voidwareInternal.Functions.EquipItem = function(p502)
	game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("EquipItemHandle"):FireServer(unpack({
		"FireAllClients",
		p502
	}))
end
voidwareInternal.Functions.ConsumeItem = function(p503)
	local t154 = { p503 }

	game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestConsumeItem"):InvokeServer(unpack(t154))
end

do
	local v1699 = t9.Main:AddLeftGroupbox("Auto Eat", "carrot")
	local t155 = {}

	for _, v in pairs(t16) do
		if v ~= "Bandage" and v ~= "MedKit" and v ~= "Berry" and v ~= "Morsel" and v ~= "Steak" then
			table.insert(t155, v)
		end
	end

	local t156 = {
		"Stew",
		"Steak Dinner"
	}

	v1699:AddDropdown("AutoFillHungerDropdown", {
		Text = "Auto Eat Food",
		Values = t155,
		Multi = true,
		Default = {
			"Carrot",
			"Apple",
			"Cake"
		}
	})
	v1699:AddSlider("AutoEatHealth", {
		Text = "Eat When Hunger Below",
		Default = 80,
		Min = 1,
		Max = 200,
		Rounding = 1
	})
	voidwareInternal.Functions.FetchFood = function()
		local Value2 = Options.AutoFillHungerDropdown and Options.AutoFillHungerDropdown.Value or {}

		for _, v in pairs(Value2) do
			if not voidwareInternal[v] or not (#voidwareInternal[v] > 0) then
				continue
			end

			for _, v3 in pairs(voidwareInternal[v]) do
				if v3.ClassName == "Model" and v3.PrimaryPart ~= nil then
					return v3
				end
			end
		end
	end
	voidwareInternal.Functions.GetHunger = function()
		return LocalPlayer:GetAttribute("Hunger") and tonumber(LocalPlayer:GetAttribute("Hunger"))
	end
	voidwareInternal.Functions.PickupStoreItem = function(p504)
		local t157 = { p504 }

		game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestHotbarItem"):InvokeServer(unpack(t157))
	end

	local t158 = {
		0,
		45,
		90,
		135,
		180,
		225,
		270,
		315
	}

	v1699:AddToggle("AutoEat", {
		Text = "Auto Eat",
		Default = false
	}):OnChanged(function(p505)
		if p505 then
			task.spawn(function()
				repeat
					task.wait(1)

					if not Toggles.AutoEat.Value or lib.Unloaded then
						return
					end

					task.spawn(function()
						local v1711 = Options.AutoEatHealth and Options.AutoEatHealth.Value and tonumber(Options.AutoEatHealth.Value) or 40
						local v1712 = voidwareInternal.Functions.GetHunger()

						if not v1712 then
							return
						end

						if v1712 < v1711 then
							local v1713 = voidwareInternal.Functions.FetchFood()

							if not v1713 then
								voidwareInternal.Functions.Alert("No food for consuming found :c")

								return
							end

							local primaryPartCFrame = LocalPlayer.Character:GetPrimaryPartCFrame()
							local v1715 = v1713
							local primaryPartCFrame2 = v1715:GetPrimaryPartCFrame()
							local v1717 = primaryPartCFrame2.Position + Vector3.new(0, 10, 0)

							pcall(function()
								LocalPlayer.Character:PivotTo(CFrame.new(v1717))
							end)
							RunService2.Heartbeat:Wait()

							for _, v in ipairs(t158) do
								if not Toggles.AutoEat.Value or lib.Unloaded or not v1715.Parent or not v1715.PrimaryPart then
									break
								end

								local v1720 = math.rad(v)
								local vector32 = Vector3.new(math.cos(v1720) * 5, 10, math.sin(v1720) * 5)

								pcall(function()
									LocalPlayer.Character:PivotTo(CFrame.new(primaryPartCFrame2.Position + vector32))
								end)

								if not table.find(t156, tostring(v1715)) then
									voidwareInternal.Functions.ConsumeItem(v1715)
									RunService2.Heartbeat:Wait()
									task.wait(0.1)

									continue
								end

								voidwareInternal.Functions.PickupStoreItem(v1715)
								task.wait(0.1)

								local v1722 = voidwareInternal.Functions.FindFromInventory(tostring(v1715), true)

								if not v1722 then
									RunService2.Heartbeat:Wait()
									task.wait(0.1)

									continue
								end

								voidwareInternal.Functions.ConsumeItem(v1722)

								break
							end

							LocalPlayer.Character:PivotTo(primaryPartCFrame)
						end
					end)
				until not Toggles.AutoEat.Value or lib.Unloaded
			end)
		end
	end)
end

local v1723 = t9.Main:AddRightGroupbox("Auto Bandage", "heart")

v1723:AddToggle("AutoBandage", {
	Text = "Auto Bandage",
	Default = false
})
v1723:AddToggle("MedkitIncluded", {
	Text = "MedKit included",
	Default = true
})
v1723:AddSlider("HealthThresholdBandage", {
	Text = "Heal When Below",
	Default = 40,
	Min = 1,
	Max = 100,
	Rounding = 1
})
Toggles.AutoBandage:OnChanged(function(p506)
	if p506 then
		local function v1724()
			repeat
				task.wait(1)

				if not Toggles.AutoBandage.Value then
					return
				end

				if lib.Unloaded then
					return
				end

				task.spawn(function()
					local v1725 = Options.HealthThresholdBandage and Options.HealthThresholdBandage.Value and tonumber(Options.HealthThresholdBandage.Value) or 40
					local v1726 = voidwareInternal.Functions.GetHealth()

					if not v1726 then
						return
					end

					if v1726 < v1725 then
						local v1727 = voidwareInternal.Functions.GetBandageFromInventory(Toggles.MedkitIncluded and Toggles.MedkitIncluded.Value or false)

						if not v1727 then
							return
						end

						voidwareInternal.Functions.EquipItem(v1727)
						voidwareInternal.Functions.ConsumeItem(v1727)
					end
				end)
			until not Toggles.AutoBandage.Value or lib.Unloaded
		end

		task.spawn(v1724)
	end
end)
voidwareInternal.Functions.ExpandEntityHitboxes = function(p507)
	voidwareInternal.Temp.OriginalHitboxSizes = voidwareInternal.Temp.OriginalHitboxSizes or {}

	local children = game.workspace.Characters:GetChildren()

	for _, child in pairs(children) do
		if child:IsA("Model") and child.PrimaryPart then
			pcall(function()
				if not voidwareInternal.Temp.OriginalHitboxSizes[child] then
					voidwareInternal.Temp.OriginalHitboxSizes[child] = child.PrimaryPart.Size
				end

				child.PrimaryPart.Transparency = 1
				child.PrimaryPart.CanCollide = false
				child.PrimaryPart.CanQuery = true
				child.PrimaryPart.Size = voidwareInternal.Temp.OriginalHitboxSizes[child] * p507
			end)
		end
	end
end
voidwareInternal.Functions.RestoreEntityHitboxes = function()
	if voidwareInternal.Temp.OriginalHitboxSizes then
		for k, originalHitboxSize in pairs(voidwareInternal.Temp.OriginalHitboxSizes) do
			pcall(function()
				if k and k.Parent and k.PrimaryPart then
					k.PrimaryPart.Size = originalHitboxSize
				end
			end)
		end

		voidwareInternal.Temp.OriginalHitboxSizes = {}
	end
end

local v1733 = t9.Main:AddLeftGroupbox("Hitbox Expansion", "expand")

v1733:AddToggle("HitboxToggle", {
	Text = "Enable Hitbox Expansion",
	Default = false
}):OnChanged(function(p508)
	if p508 then
		voidwareInternal.Connections.HitboxConnection = workspace.Characters.ChildAdded:Connect(function(W)
			if W:IsA("Model") and W.PrimaryPart then
				pcall(function()
					if not voidwareInternal.Temp.OriginalHitboxSizes[W] then
						voidwareInternal.Temp.OriginalHitboxSizes[W] = W.PrimaryPart.Size
					end

					W.PrimaryPart.Transparency = 1
					W.PrimaryPart.CanCollide = false
					W.PrimaryPart.CanQuery = true
					W.PrimaryPart.Size = voidwareInternal.Temp.OriginalHitboxSizes[W] * multiplier
				end)
			end
		end)
		voidwareInternal.Functions.ExpandEntityHitboxes(Options.HitboxMultiplier.Value)
		voidwareInternal.Functions.Alert("Hitboxes expanded by " .. Options.HitboxMultiplier.Value .. "x", 3)
	else
		if voidwareInternal.Connections.HitboxConnection then
			pcall(function()
				voidwareInternal.Connections.HitboxConnection:Disconnect()
			end)
			voidwareInternal.Connections.HitboxConnection = nil
		end

		voidwareInternal.Functions.RestoreEntityHitboxes()
		voidwareInternal.Functions.Alert("Hitboxes restored to original size", 3)
	end
end)
voidwareInternal.Functions.CreateSliderInputMiddleware(v1733, {
	metaName = "HitboxMultiplier",
	name = "Hitbox Size Multiplier",
	default = 5,
	max = 20
}):OnChanged(function(p509)
	if Toggles.HitboxToggle.Value then
		voidwareInternal.Functions.ExpandEntityHitboxes(p509)
		voidwareInternal.Functions.Alert("Hitboxes updated to " .. p509 .. "x", 3)
	end
end)

do
	local t159 = {
		["Large Cabin"] = Vector3.new(-608, 10, -182)
	}
	local Teleport = t9.Main:AddLeftGroupbox("Teleport", "telescope")

	voidwareInternal.Functions.CleanAntiVoid = function()
		if voidwareInternal.Temp.AntiVoidLoop then
			task.cancel(voidwareInternal.Temp.AntiVoidLoop)
			voidwareInternal.Temp.AntiVoidLoop = nil
		end

		if voidwareInternal.Temp.AntiVoidConnection then
			voidwareInternal.Temp.AntiVoidConnection:Disconnect()
			voidwareInternal.Temp.AntiVoidConnection = nil
		end

		if voidwareInternal.Temp.AntiVoidRespawn then
			voidwareInternal.Temp.AntiVoidRespawn:Disconnect()
			voidwareInternal.Temp.AntiVoidRespawn = nil
		end

		if voidwareInternal.Temp.AntiVoidPart then
			voidwareInternal.Temp.AntiVoidPart:Destroy()
			voidwareInternal.Temp.AntiVoidPart = nil
		end
	end
	Teleport:AddToggle("AntiVoid", {
		Text = "Anti Void",
		Default = true
	})
	Toggles.AntiVoid:OnChanged(function(p510)
		if p510 then
			voidwareInternal.Functions.Alert("Anti Void Enabled", 3)
			voidwareInternal.Temp.AntiVoidEnabled = true
			voidwareInternal.Temp.AntiVoidPart = nil
			voidwareInternal.Temp.AntiVoidConnection = nil
			createAntiVoidPart = function()
				if voidwareInternal.Temp.AntiVoidPart then
					voidwareInternal.Temp.AntiVoidPart:Destroy()
				end

				voidwareInternal.Temp.AntiVoidPart = Instance.new("Part")
				voidwareInternal.Temp.AntiVoidPart.Size = Vector3.new(10000, 1, 10000)
				voidwareInternal.Temp.AntiVoidPart.Transparency = 0.5
				voidwareInternal.Temp.AntiVoidPart.Material = Enum.Material.ForceField
				voidwareInternal.Temp.AntiVoidPart.Color = Color3.fromRGB(0, 255, 255)
				voidwareInternal.Temp.AntiVoidPart.CanCollide = true
				voidwareInternal.Temp.AntiVoidPart.Anchored = true
				voidwareInternal.Temp.AntiVoidPart.CanQuery = false
				voidwareInternal.Temp.AntiVoidPart.Parent = workspace

				local now = tick()

				voidwareInternal.Temp.AntiVoidConnection = voidwareInternal.Temp.AntiVoidPart.Touched:Connect(function(part)
					if part.Parent == LocalPlayer.Character then
						if LocalPlayer.Character:FindFirstChild("Humanoid") and LocalPlayer.Character.Humanoid.Health > 0 and now < tick() then
							local HumanoidRootPart2 = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

							if HumanoidRootPart2 then
								now = tick() + 0.1
								HumanoidRootPart2.Velocity = Vector3.new(HumanoidRootPart2.Velocity.X, 100, HumanoidRootPart2.Velocity.Z)
							end
						end
					end
				end)
			end
			createAntiVoidPart()
			voidwareInternal.Temp.AntiVoidLoop = task.spawn(function()
				repeat
					if LocalPlayer.Character then
						if LocalPlayer.Character:FindFirstChild("HumanoidRootPart") and voidwareInternal.Temp.AntiVoidPart then
							local HumanoidRootPart2 = LocalPlayer.Character.HumanoidRootPart
							local raycastParams = RaycastParams.new()

							raycastParams.RespectCanCollide = true
							raycastParams.FilterDescendantsInstances = {
								CurrentCamera,
								LocalPlayer.Character,
								voidwareInternal.Temp.AntiVoidPart
							}
							raycastParams.CollisionGroup = HumanoidRootPart2.CollisionGroup

							local hit = workspace:Raycast(HumanoidRootPart2.Position, Vector3.new(0, -1000, 0), raycastParams)

							if hit then
								voidwareInternal.Temp.AntiVoidPart.Position = hit.Position - Vector3.new(0, 15, 0)
							end
						end
					end

					task.wait(0.1)
				until not voidwareInternal.Temp.AntiVoidEnabled or lib.Unloaded
			end)
			voidwareInternal.Temp.AntiVoidRespawn = LocalPlayer.CharacterAdded:Connect(function()
				if voidwareInternal.Temp.AntiVoidEnabled then
					task.wait(0.6)
					createAntiVoidPart()
				end
			end)
		else
			voidwareInternal.Functions.Alert("Anti Void Disabled", 3)
			voidwareInternal.Temp.AntiVoidEnabled = false
			voidwareInternal.Functions.CleanAntiVoid()
		end
	end)

	local u1741 = false
	local primaryPartCFrame

	Teleport:AddToggle("AutoWarmPlaceTP", {
		Text = "Auto TP to Warm Place",
		Default = false
	}):OnChanged(function(p511)
		if p511 then
			voidwareInternal.Connections.TemperatureConnection = LocalPlayer:GetAttributeChangedSignal("Temperature"):Connect(function()
				local v1743 = tonumber(LocalPlayer:GetAttribute("Temperature"))

				if v1743 and v1743 < 30 and not u1741 then
					u1741 = true
					primaryPartCFrame = LocalPlayer.Character:GetPrimaryPartCFrame()
					voidwareInternal.Functions.Alert("Auto teleport to warm place!")
					LocalPlayer.Character:PivotTo(CFrame.new(t159["Large Cabin"]))
				elseif v1743 and v1743 > 30 and u1741 then
					u1741 = false
					LocalPlayer.Character:PivotTo(primaryPartCFrame)
				end
			end)
		elseif voidwareInternal.Connections.TemperatureConnection then
			pcall(function()
				voidwareInternal.Connections.TemperatureConnection:Disconnect()
				voidwareInternal.Connections.TemperatureConnection = nil
			end)
		end
	end)

	if changedFrom == "Wind" then
		Teleport:Section({
			Title = "Main TP",
			TextXAlignment = "Left",
			TextSize = 17
		})
	end

	Teleport:AddButton("Teleport to Camp", function()
		LocalPlayer.Character:PivotTo(handlers.Fire() + Vector3.new(0, 10, 0))
	end)
	Teleport:AddButton("Teleport to Stronghold", function()
		if workspace.Items:FindFirstChild("Stronghold Diamond Chest") then
			LocalPlayer.Character:PivotTo(workspace.Items["Stronghold Diamond Chest"]:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0))

			return
		end

		voidwareInternal.Functions.Alert("Stronghold not spawned on the map :c")
	end)

	if changedFrom == "Wind" then
		Teleport:Section({
			Title = "Chest TP [BETA]",
			TextXAlignment = "Left",
			TextSize = 17
		})
	end

	local Chests = voidwareInternal.Chests

	Teleport:AddDropdown("CHESTTESTING", {
		Text = "Chest Dropdown",
		Values = {},
		Default = ""
	})
	findChest = function(p512)
		for _, v in Chests, nil, nil do
			if tostring(v) == p512 then
				return v
			end
		end
	end
	Teleport:AddButton("Teleport To Chest", function()
		local v1747 = Options.CHESTTESTING and Options.CHESTTESTING.Value ~= nil

		v1747 = v1747 and findChest(Options.CHESTTESTING.Value)

		if v1747 ~= nil and v1747:IsA("Model") and v1747.PrimaryPart ~= nil then
			LocalPlayer.Character:PivotTo(v1747:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0))
		end
	end)
	Teleport:AddButton("Refresh Chest List", function()
		local t160 = {}

		for _, chest in pairs(voidwareInternal.Chests) do
			if not (#t160 > 10) then
				table.insert(t160, tostring(chest))

				continue
			end

			break
		end

		Options.CHESTTESTING:SetValues(t160)
	end)

	if changedFrom == "Wind" then
		Teleport:Section({
			Title = "Child TP",
			TextXAlignment = "Left",
			TextSize = 17
		})
	end

	Teleport:AddDropdown("ChildrenDropdown", {
		Text = "Select Child",
		Values = {
			"DinoKid",
			"KoalaKid",
			"KrakenKid",
			"SquidKid"
		}
	})

	local t161 = {
		translation = {
			DinoKid = "Lost Child",
			KoalaKid = "Lost Child4",
			KrakenKid = "Lost Child2",
			SquidKid = "Lost Child3"
		},
		locations = {}
	}

	update_kids_locations = function()
		for k in t161.translation, nil, nil do
			t161.locations[k] = workspace:FindFirstChild("Map") and workspace:FindFirstChild("Map"):FindFirstChild("MissingKids") and workspace:FindFirstChild("Map"):FindFirstChild("MissingKids"):GetAttribute(k)
		end
	end
	Teleport:AddButton("Teleport To Child", function()
		update_kids_locations()

		if Options.ChildrenDropdown and Options.ChildrenDropdown.Value ~= nil then
			local v1753 = workspace.Characters:FindFirstChild(t161.translation[Options.ChildrenDropdown.Value])

			if v1753 and v1753.PrimaryPart then
				LocalPlayer.Character:PivotTo(v1753:GetPrimaryPartCFrame())
			else
				warn(tostring(Options.ChildrenDropdown.Value) .. " not found! Attempting backup found...")

				if t161.locations[Options.ChildrenDropdown.Value] then
					LocalPlayer.Character:PivotTo(CFrame.new(t161.locations[Options.ChildrenDropdown.Value]))
				else
					voidwareInternal.Functions.Alert("Child " .. tostring(Options.ChildrenDropdown.Value) .. " not found on the map! Try exploring :D", 2)
				end
			end
		end
	end)

	if changedFrom == "Wind" then
		Teleport:Section({
			Title = "Structure TP",
			TextXAlignment = "Left",
			TextSize = 17
		})
	end

	Teleport:AddDropdown("StructureDropdown", {
		Text = "Select Structure",
		Values = {
			"Bank",
			"Fishing Hut",
			"Cultist Generator Base",
			"Volcano",
			"King Statue",
			"Thanksgiving Plot",
			"Workshop Foundations",
			"AlienMothership",
			"AlienCrash_Active",
			"Military Base",
			"Snow Clothing Shop",
			"Testing Facility",
			"ToolWorkshop",
			"Fairy House"
		}
	})
	Teleport:AddButton("Teleport To Selected Structure", function()
		if Options.StructureDropdown and Options.StructureDropdown.Value then
			local Value2 = Options.StructureDropdown.Value
			local v1755 = workspace.Map.Landmarks:FindFirstChild(tostring(Value2))

			if v1755 == nil or v1755.Parent == nil or v1755.ClassName ~= "Model" or v1755.PrimaryPart == nil then
				voidwareInternal.Functions.Alert(tostring(Value2) .. " structure hasn't spawned on the map yet! Try exploring the map :D")
			else
				LocalPlayer.Character:PivotTo(v1755:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0))
			end
		else
			voidwareInternal.Functions.Alert("Structure hasn't been chosen!")
		end
	end)

	if changedFrom == "Wind" then
		Teleport:Section({
			Title = "Other TP",
			TextXAlignment = "Left",
			TextSize = 17
		})
	end

	Teleport:AddButton("Teleport to Camp", function()
		LocalPlayer.Character:PivotTo(handlers.Fire() + Vector3.new(0, 10, 0))
	end)
	Teleport:AddButton("Teleport to Stronghold", function()
		if workspace.Items:FindFirstChild("Stronghold Diamond Chest") then
			LocalPlayer.Character:PivotTo(workspace.Items["Stronghold Diamond Chest"]:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0))

			return
		end

		voidwareInternal.Functions.Alert("Stronghold not spawned on the map :c")
	end)
	Teleport:AddButton("Teleport to Cultist Generator Base", function()
		if workspace.Map.Landmarks:FindFirstChild("Cultist Generator Base") then
			LocalPlayer.Character:PivotTo(workspace.Map.Landmarks["Cultist Generator Base"]:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0))

			return
		end

		voidwareInternal.Functions.Alert("Cultist Generator Base not spawned on the map :c")
	end)
	Teleport:AddButton("Teleport to Stronghold Diamond Chest", function()
		if workspace.Items:FindFirstChild("Stronghold Diamond Chest") then
			LocalPlayer.Character:PivotTo(workspace.Items["Stronghold Diamond Chest"]:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0))

			return
		end

		voidwareInternal.Functions.Alert("Stronghold Diamond Chest not spawned on the map :c")
	end)
	Teleport:AddButton("Teleport to Caravan", function()
		if workspace.Characters:FindFirstChild("HorseAndCaravan") then
			LocalPlayer.Character:PivotTo(workspace.Characters.HorseAndCaravan:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0))

			return
		end

		voidwareInternal.Functions.Alert("Caravan not spawned on the map :c")
	end)
	Teleport:AddButton("Teleport to Fairy", function()
		if workspace.Map.Landmarks:FindFirstChild("Fairy House") then
			LocalPlayer.Character:PivotTo(workspace.Map.Landmarks["Fairy House"]:GetPrimaryPartCFrame() + Vector3.new(0, 10, 0))

			return
		end

		voidwareInternal.Functions.Alert("Fairy house not spawned on the map :c")
	end)
	Teleport:AddButton("Teleport to Anvil", function()
		local ToolWorkshop_MeteorShower = workspace.Map.Landmarks:FindFirstChild("ToolWorkshop_MeteorShower") or workspace.Map.Landmarks:FindFirstChild("ToolWorkshop")

		if ToolWorkshop_MeteorShower then
			LocalPlayer.Character:PivotTo(ToolWorkshop_MeteorShower:GetPrimaryPartCFrame() + Vector3.new(0, 50, 0))

			return
		end

		voidwareInternal.Functions.Alert("Anvil not spawned on the map :c")
	end)
end

do
	local t162 = { {
		metaName = "PlayerESP",
		text = "Player",
		default = false,
		color = {
			metaName = "PlayerEspColor",
			default = Color3.fromRGB(255, 255, 255)
		},
		func = function()
			for _, player_ in pairs(Players2:GetPlayers()) do
				if player_ ~= v92 then
					voidwareInternal.Functions.PlayerESP(player_)
				end
			end
		end
	} }
	local v1760 = t9.Visuals:AddLeftGroupbox("Main ESP", "eye")

	for _, v in pairs(t162) do
		v1760:AddToggle(v.metaName, {
			Text = v.text,
			Default = v.default
		}):AddColorPicker(v.color.metaName, {
			Default = v.color.default
		})
		Toggles[v.metaName]:OnChanged(function(p513)
			if not p513 then
				for _, v3 in pairs(voidwareInternal.ESPTable[v.text]) do
					v3.Destroy()
				end
			elseif v.func then
				v.func(p513)
			end
		end)

		if v.descendantcheck then
			lib:GiveSignal(workspace.DescendantAdded:Connect(function(descendant)
				if Toggles[v.metaName].Value then
					v.descendantcheck(descendant)

					return
				end
			end))
		end
	end
end

do
	local t163 = {
		{
			metaName = "FishingESP",
			text = "Fishing",
			default = false,
			dropdownName = "FishingESPItems",
			values = {
				"Old Rod",
				"Fishing Hut",
				"Water Hole",
				"Water Hole Big",
				"Water Hole1"
			},
			color = {
				metaName = "FishingEspColor",
				default = Color3.fromRGB(245, 155, 66)
			},
			func = function()
				local Value2 = Options.FishingESPItems.Value

				for _, landmark in pairs(voidwareInternal.Landmarks) do
					if table.find(Value2, landmark.Name) then
						voidwareInternal.Functions.ItemESP(landmark, "Fishing")
					end
				end

				if table.find(Value2, "Old Rod") then
					for _, item in pairs(voidwareInternal.Items) do
						if table.find(Value2, item.Name) then
							voidwareInternal.Functions.ItemESP(item, "Fishing")
						end
					end
				end
			end,
			descendantcheck = function(p514)
				if p514:IsA("Model") and table.find(Options.FishingESPItems.Value, p514.Name) then
					voidwareInternal.Functions.ItemESP(p514, "Fishing")
				end
			end
		},
		{
			metaName = "ChildrenESP",
			text = "Children",
			default = false,
			dropdownName = "ChildrenESPItems",
			values = {
				"Lost Child",
				"Lost Child2",
				"Lost Child3",
				"Lost Child4"
			},
			color = {
				metaName = "ChildrenEspColor",
				default = Color3.fromRGB(255, 215, 0)
			},
			func = function()
				local Value2 = Options.ChildrenESPItems.Value

				for _, child in pairs(voidwareInternal.Children) do
					if table.find(Value2, child.Name) then
						voidwareInternal.Functions.ItemESP(child, "Children")
					end
				end
			end
		},
		{
			metaName = "GearsESP",
			text = "Gears",
			default = false,
			dropdownName = "GearsESPItems",
			values = t14,
			color = {
				metaName = "GearsEspColor",
				default = Color3.fromRGB(0, 255, 0)
			},
			func = function()
				local Value2 = Options.GearsESPItems.Value

				for _, item in pairs(voidwareInternal.Items) do
					if table.find(Value2, item.Name) then
						voidwareInternal.Functions.ItemESP(item, "Gears")
					end
				end
			end,
			descendantcheck = function(p515)
				if p515:IsA("Model") and table.find(Options.GearsESPItems.Value, p515.Name) then
					voidwareInternal.Functions.ItemESP(p515, "Gears")
				end
			end
		},
		{
			metaName = "FuelESP",
			text = "Fuel",
			default = false,
			dropdownName = "FuelESPItems",
			values = t15,
			color = {
				metaName = "FuelEspColor",
				default = Color3.fromRGB(255, 165, 0)
			},
			func = function()
				local Value2 = Options.FuelESPItems.Value

				for _, item in pairs(voidwareInternal.Items) do
					if table.find(Value2, item.Name) then
						voidwareInternal.Functions.ItemESP(item, "Fuel")
					end
				end
			end,
			descendantcheck = function(p516)
				if p516:IsA("Model") then
					if table.find(Options.FuelESPItems.Value, p516.Name) then
						voidwareInternal.Functions.ItemESP(p516, "Fuel")
					end
				end
			end
		},
		{
			metaName = "FoodHealingESP",
			text = "Food & Healing",
			default = false,
			dropdownName = "FoodHealingESPItems",
			values = t16,
			color = {
				metaName = "FoodHealingEspColor",
				default = Color3.fromRGB(255, 255, 0)
			},
			func = function()
				local Value2 = Options.FoodHealingESPItems.Value

				for _, item in pairs(voidwareInternal.Items) do
					if table.find(Value2, item.Name) then
						voidwareInternal.Functions.ItemESP(item, "Food & Healing")
					end
				end
			end,
			descendantcheck = function(p517)
				if p517:IsA("Model") then
					if table.find(Options.FoodHealingESPItems.Value, p517.Name) then
						voidwareInternal.Functions.ItemESP(p517, "Food & Healing")
					end
				end
			end
		},
		{
			metaName = "GunsArmorESP",
			text = "Guns & Armor",
			default = false,
			dropdownName = "GunsArmorESPItems",
			values = t17,
			color = {
				metaName = "GunsArmorEspColor",
				default = Color3.fromRGB(0, 255, 255)
			},
			func = function()
				local Value2 = Options.GunsArmorESPItems.Value

				for _, item in pairs(voidwareInternal.Items) do
					if table.find(Value2, item.Name) then
						voidwareInternal.Functions.ItemESP(item, "Guns & Armor")
					end
				end
			end,
			descendantcheck = function(p518)
				if p518:IsA("Model") and table.find(Options.GunsArmorESPItems.Value, p518.Name) then
					voidwareInternal.Functions.ItemESP(p518, "Guns & Armor")
				end
			end
		},
		{
			metaName = "OthersESP",
			text = "Others",
			default = false,
			dropdownName = "OthersESPItems",
			values = t18,
			color = {
				metaName = "OthersEspColor",
				default = Color3.fromRGB(128, 0, 128)
			},
			func = function()
				local Value2 = Options.OthersESPItems.Value

				for _, item in pairs(voidwareInternal.Items) do
					if table.find(Value2, item.Name) then
						voidwareInternal.Functions.ItemESP(item, "Others")
					end
				end
			end,
			descendantcheck = function(p519)
				if p519:IsA("Model") and table.find(Options.OthersESPItems.Value, p519.Name) then
					voidwareInternal.Functions.ItemESP(p519, "Others")
				end
			end
		},
		{
			metaName = "CharactersESP",
			text = "Characters",
			default = false,
			dropdownName = "CharactersESPItems",
			values = t19,
			color = {
				metaName = "CharactersEspColor",
				default = Color3.fromRGB(255, 0, 0)
			},
			func = function()
				local Value2 = Options.CharactersESPItems.Value

				for _, child in pairs(workspace.Characters:GetChildren()) do
					if table.find(Value2, child.Name) then
						voidwareInternal.Functions.CharacterESP(child)
					end
				end
			end,
			descendantcheck = function(p520)
				if p520:IsA("Model") and table.find(Options.CharactersESPItems.Value, p520.Name) then
					voidwareInternal.Functions.CharacterESP(p520)
				end
			end
		}
	}

	voidwareInternal.Functions.ItemESP = function(p521, p522)
		if p521 and p521:IsA("Model") and p521.PrimaryPart then
			return (voidwareInternal.Functions.ESP({
				Type = p522,
				Object = p521,
				Text = p521.Name,
				TextParent = p521.PrimaryPart,
				Color = Options[p522:gsub(" & ", "") .. "EspColor"].Value,
				Offset = Vector3.new(0, 2, 0)
			}))
		end
	end
	voidwareInternal.Functions.CharacterESP = function(p523)
		if not p523 or not p523:IsA("Model") or not p523.PrimaryPart then
			return
		end

		local v1792 = voidwareInternal.Functions.ESP({
			Type = "Characters",
			Object = p523,
			Text = p523.Name,
			TextParent = p523.PrimaryPart,
			Color = Options.CharactersEspColor.Value,
			Offset = Vector3.new(0, 3, 0),
			IsEntity = true
		})
		local Humanoid = p523:FindFirstChildOfClass("Humanoid")

		if Humanoid then
			v1792.GiveSignal(Humanoid.HealthChanged:Connect(function(health)
				if health > 0 then
					v1792.Text = string.format("%s [%s]", p523.Name, health)
				else
					v1792.Destroy()
				end
			end))
		end

		return v1792
	end

	local esp = t9.Visuals:AddLeftGroupbox("ESP", "search")

	for _, v in pairs(t163) do
		if changedFrom == "Wind" then
			esp:Section({
				Title = v.text .. " ESP",
				TextXAlignment = "Left",
				TextSize = 17
			})
		end

		esp:AddToggle(v.metaName, {
			Text = v.text,
			Default = v.default
		}):AddColorPicker(v.color.metaName, {
			Default = v.color.default
		})
		esp:AddDropdown(v.dropdownName, {
			Text = v.text .. " Items",
			Values = v.values,
			Multi = true,
			Default = v.values
		})
		Toggles[v.metaName]:OnChanged(function(p524)
			if not p524 then
				local ESPTable = voidwareInternal.ESPTable
				local text = v.text

				ESPTable[text] = voidwareInternal.ESPTable[v.text] or {}

				for _, v3 in pairs(voidwareInternal.ESPTable[v.text]) do
					v3.Destroy()
				end
			elseif v.func then
				v.func()
			end
		end)
		Options[v.color.metaName]:OnChanged(function(p525)
			voidwareInternal.ESPTable[v.text] = voidwareInternal.ESPTable[v.text] or {}

			for _, v3 in pairs(voidwareInternal.ESPTable[v.text]) do
				v3.SetColor(p525)
			end
		end)
		Options[v.dropdownName]:OnChanged(function()
			if not Toggles[v.metaName].Value then
				return
			end

			voidwareInternal.ESPTable[v.text] = voidwareInternal.ESPTable[v.text] or {}

			for _, v3 in pairs(voidwareInternal.ESPTable[v.text]) do
				v3.Destroy()
			end

			if v.func then
				v.func()
			end
		end)

		if v.descendantcheck then
			lib:GiveSignal(workspace.DescendantAdded:Connect(function(descendant)
				pcall(function()
					if Toggles[v.metaName].Value then
						v.descendantcheck(descendant)

						return
					end
				end)
			end))
		end
	end
end

local v1805 = t9.Visuals:AddRightGroupbox("ESP Settings", "sliders")

v1805:AddToggle("ESPHighlight", {
	Text = "Enable Highlight",
	Default = true
})
v1805:AddToggle("ESPDistance", {
	Text = "Show Distance",
	Default = true
})
v1805:AddSlider("ESPFillTransparency", {
	Text = "Fill Transparency",
	Default = 0.75,
	Min = 0,
	Max = 1,
	Rounding = 0.1
})
v1805:AddSlider("ESPOutlineTransparency", {
	Text = "Outline Transparency",
	Default = 0,
	Min = 0,
	Max = 1,
	Rounding = 1
})
v1805:AddSlider("ESPTextSize", {
	Text = "Text Size",
	Default = 22,
	Min = 16,
	Max = 26,
	Rounding = 1
})

local Self = t9.Visuals:AddRightGroupbox("Self", "user")

Self:AddToggle("FOVToggle", {
	Text = "FOV",
	Default = false
})
Self:AddSlider("FOVSlider", {
	Text = "FOV",
	Default = 60,
	Min = 10,
	Max = 120,
	Rounding = 1
})

do
	local fireproximityprompt_ = fireproximityprompt or function(p526)
		p526.HoldDuration = 0
		p526:InputHoldBegin()
	end

	SelectWindIcon = function(p527, p528)
		if changedFrom == "Wind" then
			if p527 == "Red Light / Green Light" then
				return "traffic-cone"
			end

			if p527 == "Tug Of War" then
				return "award"
			end

			if p527 == "Glass Bridge" then
				return "glass-water"
			end

			if p527 == "Jump Rope" then
				return "award"
			end

			if p527 == "Interaction" then
				return "activity"
			end
		end

		return p528
	end
	t9.Misc:AddLeftGroupbox("Misc", "wrench"):AddButton("Reset Camera \n [Might Break your camera!]", voidwareInternal.Functions.FixCamera)
	lib:GiveSignal(workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
		if workspace.CurrentCamera then
			CurrentCamera = workspace.CurrentCamera
		end
	end))
	Toggles.FOVToggle:OnChanged(function(p529)
		if p529 then
			voidwareInternal.Temp.OldFOV = CurrentCamera and CurrentCamera.FieldOfView or 60
			task.spawn(function()
				while true do
					local AutoRun = LocalPlayer:FindFirstChild("AutoRun")

					if AutoRun and AutoRun.Value then
						break
					else
						if CurrentCamera then
							CurrentCamera.FieldOfView = Options.FOVSlider.Value
						end

						task.wait()

						if not Toggles.FOVToggle.Value or lib.Unloaded then
							return
						end
					end
				end
			end)
		end
	end)

	local Player = t9.Main:AddRightGroupbox("Player", "user")

	Player:AddSlider("SpeedSlider", {
		Text = "Walk Speed",
		Default = 30,
		Min = 0,
		Max = 100,
		Rounding = 1
	})
	Player:AddToggle("SpeedToggle", {
		Text = "Speed",
		Default = false
	}):AddKeyPicker("SpeedKey", {
		Mode = "Toggle",
		Default = "C",
		Text = "Speed",
		SyncToggleState = true
	})
	Player:AddToggle("CFlyToggle", {
		Text = "Fly",
		Default = false
	}):AddKeyPicker("FlyToggle", {
		Mode = "Toggle",
		Default = "F",
		Text = "Fly",
		SyncToggleState = true
	})
	Player:AddSlider("FlySpeedSlider", {
		Text = "Fly Speed",
		Default = 10,
		Min = 1,
		Max = 100,
		Rounding = 1
	})

	local t164 = {
		Disconnect = function()
		end
	}

	Toggles.CFlyToggle:OnChanged(function(p530)
		if p530 then
			local v1811 = LocalPlayer

			v1811.Character:FindFirstChildOfClass("Humanoid").PlatformStand = true

			local Head = v1811.Character:WaitForChild("Head")

			Head.Anchored = true

			if t164 then
				t164:Disconnect()
			end

			t164 = RunService2.Heartbeat:Connect(function(dt)
				local v1813 = v1811.Character:FindFirstChildOfClass("Humanoid").MoveDirection * (tonumber(Options.FlySpeedSlider.Value) * dt)
				local CFrame_ = Head.CFrame
				local CFrame_2 = workspace.CurrentCamera.CFrame
				local Position = CFrame_:ToObjectSpace(CFrame_2).Position
				local v1817 = CFrame_2 * CFrame.new(-Position.X, -Position.Y, -Position.Z + 1)
				local Position2 = v1817.Position
				local Position3 = CFrame_.Position
				local v1820 = CFrame.new(Position2, Vector3.new(Position3.X, Position2.Y, Position3.Z)):VectorToObjectSpace(v1813)

				Head.CFrame = CFrame.new(Position3) * (v1817 - Position2) * CFrame.new(v1820)
			end)
		elseif t164 then
			pcall(function()
				t164:Disconnect()
			end)

			local v1821 = LocalPlayer

			v1821.Character:FindFirstChildOfClass("Humanoid").PlatformStand = false
			v1821.Character:WaitForChild("Head").Anchored = false
		end
	end)
	Player:AddSlider("TPSpeedSlider", {
		Text = "TP Walk Speed",
		Default = 5,
		Min = 1,
		Max = 30,
		Rounding = 1
	})
	Player:AddToggle("TPSpeedToggle", {
		Text = "TP Walk",
		Default = false
	}):AddKeyPicker("SpeedKey", {
		Mode = "Toggle",
		Default = "C",
		Text = "TP Walk",
		SyncToggleState = true
	})

	local Heartbeat = obj.RunService.Heartbeat

	Toggles.TPSpeedToggle:OnChanged(function(p531)
		if p531 then
			if Toggles.SpeedToggle then
				if Toggles.SpeedToggle.Value then
					Toggles.SpeedToggle:SetValue(false)
				end
			end

			voidwareInternal.Functions.Alert("TP Walk Enabled", 3)
			task.spawn(function()
				local Character = LocalPlayer.Character
				local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

				Heartbeat:Wait()

				while Toggles.TPSpeedToggle.Value and LocalPlayer.Character do
					if LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
						pcall(function()
							local result = Heartbeat:Wait()

							if Humanoid.MoveDirection.Magnitude > 0 then
								if Options.TPSpeedSlider and Options.TPSpeedSlider.Value then
									Character:TranslateBy(Humanoid.MoveDirection * tonumber(Options.SpeedSlider.Value) * result * 10)
								else
									Character:TranslateBy(Humanoid.MoveDirection * result * 10)
								end
							end
						end)

						continue
					end

					break
				end
			end)
		else
			voidwareInternal.Functions.Alert("TP Walk Disabled", 3)
		end
	end)
	Player:AddToggle("Noclip", {
		Text = "Noclip",
		Default = false
	}):AddKeyPicker("NoclipKey", {
		Mode = "Toggle",
		Default = "N",
		Text = "Noclip",
		SyncToggleState = true
	})
	Player:AddToggle("InfiniteJump", {
		Text = "Infinite Jump",
		Default = false
	})

	local v1826 = t9.Other:AddRightGroupbox("Useful Stuff", "star")

	v1826:AddToggle("FullbrightToggle", {
		Text = "Fullbright",
		Default = false
	}):OnChanged(function(p532)
		voidwareInternal.Temp.FullbrightSettings = voidwareInternal.Temp.FullbrightSettings or {}
		voidwareInternal.Temp.FullbrightConn = voidwareInternal.Temp.FullbrightConn or nil

		if p532 then
			local FullbrightSettings = voidwareInternal.Temp.FullbrightSettings

			FullbrightSettings.Brightness = Lighting.Brightness
			FullbrightSettings.ClockTime = Lighting.ClockTime
			FullbrightSettings.FogEnd = Lighting.FogEnd
			FullbrightSettings.GlobalShadows = Lighting.GlobalShadows
			FullbrightSettings.OutdoorAmbient = Lighting.OutdoorAmbient
			FullbrightSettings.Ambient = Lighting.Ambient
			Lighting.Brightness = 2
			Lighting.ClockTime = 14
			Lighting.FogEnd = 100000
			Lighting.GlobalShadows = false
			Lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
			Lighting.Ambient = Color3.fromRGB(255, 255, 255)

			if voidwareInternal.Temp.FullbrightConn then
				voidwareInternal.Temp.FullbrightConn:Disconnect()
			end

			voidwareInternal.Temp.FullbrightConn = Lighting.Changed:Connect(function()
				if not Toggles.FullbrightToggle.Value then
					return
				end

				Lighting.Brightness = 2
				Lighting.ClockTime = 14
				Lighting.FogEnd = 100000
				Lighting.GlobalShadows = false
				Lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
				Lighting.Ambient = Color3.fromRGB(255, 255, 255)
			end)
		else
			local FullbrightSettings = voidwareInternal.Temp.FullbrightSettings or {}

			for k, FullbrightSetting in pairs(FullbrightSettings) do
				Lighting[k] = FullbrightSetting
			end

			if voidwareInternal.Temp.FullbrightConn then
				voidwareInternal.Temp.FullbrightConn:Disconnect()
				voidwareInternal.Temp.FullbrightConn = nil
			end
		end
	end)
	v1826:AddButton("Remove Fog", function()
		workspace.Map.Boundaries.Fog:Destroy()
	end)
	v1826:AddButton("Remove Sky", function()
		game:GetService("Lighting").Sky:Destroy()
	end)

	local Ambient = t9.Visuals:AddRightGroupbox("Ambient")
	local t165 = {
		Brightness = obj.Lighting.Brightness,
		ColorShift_Top = obj.Lighting.ColorShift_Top,
		ColorShift_Bottom = obj.Lighting.ColorShift_Bottom,
		OutdoorAmbient = obj.Lighting.OutdoorAmbient,
		ClockTime = obj.Lighting.ClockTime,
		ExposureCompensation = obj.Lighting.ExposureCompensation,
		ShadowSoftness = obj.Lighting.ShadowSoftness,
		Ambient = obj.Lighting.Ambient,
		FogColor = obj.Lighting.FogColor,
		FogEnd = obj.Lighting.FogEnd,
		FogStart = obj.Lighting.FogStart,
		GlobalShadows = obj.Lighting.GlobalShadows,
		EnvironmentDiffuseScale = obj.Lighting.EnvironmentDiffuseScale,
		EnvironmentSpecularScale = obj.Lighting.EnvironmentSpecularScale,
		GeographicLatitude = obj.Lighting.GeographicLatitude
	}
	local BlurEffect
	local ColorCorrectionEffect
	local Sky
	local t166 = {}
	local t167 = {
		"Purple",
		"Galaxy",
		"BetterNight",
		"BetterNight2",
		"MagentaOrange",
		"Purple2",
		"Galaxy2",
		"Pink",
		"Purple3",
		"DarkishPink",
		"Space",
		"Galaxy3",
		"NetherWorld",
		"Nebula",
		"PurpleNight",
		"Aesthetic",
		"Aesthetic2",
		"Pastel",
		"PurpleClouds",
		"BetterSky",
		"BetterNight3",
		"Orange",
		"DarkMountains",
		"FlamingSunset",
		"NewYork",
		"Aesthetic3",
		"FakeClouds",
		"LunarNight",
		"PitchDark"
	}
	local u1838 = t167[1]
	local t168 = {}
	local u1840 = false

	revertLighting = function()
		for k, v in pairs(t165) do
			pcall(function()
				obj.Lighting[k] = v
			end)
		end
	end
	destroyObjects = function(p533)
		for _, v in ipairs(p533) do
			pcall(function()
				if v and v.Destroy then
					v:Destroy()
				end
			end)
		end

		table.clear(p533)
	end

	local handlers2 = {
		Purple = function()
			if themesky then
				themesky.SkyboxBk = "rbxassetid://8539982183"
				themesky.SkyboxDn = "rbxassetid://8539981943"
				themesky.SkyboxFt = "rbxassetid://8539981721"
				themesky.SkyboxLf = "rbxassetid://8539981424"
				themesky.SkyboxRt = "rbxassetid://8539980766"
				themesky.SkyboxUp = "rbxassetid://8539981085"
				obj.Lighting.Ambient = Color3.fromRGB(170, 0, 255)
				themesky.MoonAngularSize = 0
				themesky.SunAngularSize = 0
				themesky.StarCount = 3000
			end
		end,
		Galaxy = function()
			if themesky then
				themesky.SkyboxBk = "rbxassetid://159454299"
				themesky.SkyboxDn = "rbxassetid://159454296"
				themesky.SkyboxFt = "rbxassetid://159454293"
				themesky.SkyboxLf = "rbxassetid://159454293"
				themesky.SkyboxRt = "rbxassetid://159454293"
				themesky.SkyboxUp = "rbxassetid://159454288"
				obj.Lighting.FogEnd = 200
				obj.Lighting.FogStart = 0
				themesky.SunAngularSize = 0
				obj.Lighting.OutdoorAmbient = Color3.fromRGB(172, 18, 255)
			end
		end,
		BetterNight = function()
			if themesky then
				themesky.SkyboxBk = "rbxassetid://155629671"
				themesky.SkyboxDn = "rbxassetid://12064152"
				themesky.SkyboxFt = "rbxassetid://155629677"
				themesky.SkyboxLf = "rbxassetid://155629662"
				themesky.SkyboxRt = "rbxassetid://155629666"
				themesky.SkyboxUp = "rbxassetid://155629686"
				obj.Lighting.FogColor = Color3.new(0, 20, 64)
				themesky.SunAngularSize = 0
			end
		end,
		BetterNight2 = function()
			if themesky then
				themesky.SkyboxBk = "rbxassetid://248431616"
				themesky.SkyboxDn = "rbxassetid://248431677"
				themesky.SkyboxFt = "rbxassetid://248431598"
				themesky.SkyboxLf = "rbxassetid://248431686"
				themesky.SkyboxRt = "rbxassetid://248431611"
				themesky.SkyboxUp = "rbxassetid://248431605"
				themesky.StarCount = 3000
			end
		end,
		MagentaOrange = function()
			if themesky then
				themesky.SkyboxBk = "rbxassetid://566616113"
				themesky.SkyboxDn = "rbxassetid://566616232"
				themesky.SkyboxFt = "rbxassetid://566616141"
				themesky.SkyboxLf = "rbxassetid://566616044"
				themesky.SkyboxRt = "rbxassetid://566616082"
				themesky.SkyboxUp = "rbxassetid://566616187"
				themesky.StarCount = 3000
			end
		end,
		Purple2 = function()
			if themesky then
				themesky.SkyboxBk = "rbxassetid://8107841671"
				themesky.SkyboxDn = "rbxassetid://6444884785"
				themesky.SkyboxFt = "rbxassetid://8107841671"
				themesky.SkyboxLf = "rbxassetid://8107841671"
				themesky.SkyboxRt = "rbxassetid://8107841671"
				themesky.SkyboxUp = "rbxassetid://8107849791"
				themesky.SunTextureId = "rbxassetid://6196665106"
				themesky.MoonTextureId = "rbxassetid://6444320592"
				themesky.MoonAngularSize = 0
			end
		end,
		Galaxy2 = function()
			if themesky then
				themesky.SkyboxBk = "rbxassetid://14164368678"
				themesky.SkyboxDn = "rbxassetid://14164386126"
				themesky.SkyboxFt = "rbxassetid://14164389230"
				themesky.SkyboxLf = "rbxassetid://14164398493"
				themesky.SkyboxRt = "rbxassetid://14164402782"
				themesky.SkyboxUp = "rbxassetid://14164405298"
				themesky.SunTextureId = "rbxassetid://8281961896"
				themesky.MoonTextureId = "rbxassetid://6444320592"
				themesky.SunAngularSize = 0
				themesky.MoonAngularSize = 0
				obj.Lighting.OutdoorAmbient = Color3.fromRGB(172, 18, 255)
			end
		end,
		Pink = function()
			if themesky then
				themesky.SkyboxBk = "rbxassetid://271042516"
				themesky.SkyboxDn = "rbxassetid://271077243"
				themesky.SkyboxFt = "rbxassetid://271042556"
				themesky.SkyboxLf = "rbxassetid://271042310"
				themesky.SkyboxRt = "rbxassetid://271042467"
				themesky.SkyboxUp = "rbxassetid://271077958"
			end
		end,
		Purple3 = function()
			if themesky then
				themesky.SkyboxBk = "rbxassetid://433274085"
				themesky.SkyboxDn = "rbxassetid://433274194"
				themesky.SkyboxFt = "rbxassetid://433274131"
				themesky.SkyboxLf = "rbxassetid://433274370"
				themesky.SkyboxRt = "rbxassetid://433274429"
				themesky.SkyboxUp = "rbxassetid://433274285"
				obj.Lighting.FogColor = Color3.new(170, 0, 255)
				obj.Lighting.FogEnd = 200
				obj.Lighting.FogStart = 0
			end
		end,
		DarkishPink = function()
			if themesky then
				themesky.SkyboxBk = "rbxassetid://570555736"
				themesky.SkyboxDn = "rbxassetid://570555964"
				themesky.SkyboxFt = "rbxassetid://570555800"
				themesky.SkyboxLf = "rbxassetid://570555840"
				themesky.SkyboxRt = "rbxassetid://570555882"
				themesky.SkyboxUp = "rbxassetid://570555929"
			end
		end,
		Space = function()
			themesky.MoonAngularSize = 0
			themesky.SunAngularSize = 0
			themesky.SkyboxBk = "rbxassetid://166509999"
			themesky.SkyboxDn = "rbxassetid://166510057"
			themesky.SkyboxFt = "rbxassetid://166510116"
			themesky.SkyboxLf = "rbxassetid://166510092"
			themesky.SkyboxRt = "rbxassetid://166510131"
			themesky.SkyboxUp = "rbxassetid://166510114"
		end,
		Galaxy3 = function()
			themesky.MoonAngularSize = 0
			themesky.SunAngularSize = 0
			themesky.SkyboxBk = "rbxassetid://14543264135"
			themesky.SkyboxDn = "rbxassetid://14543358958"
			themesky.SkyboxFt = "rbxassetid://14543257810"
			themesky.SkyboxLf = "rbxassetid://14543275895"
			themesky.SkyboxRt = "rbxassetid://14543280890"
			themesky.SkyboxUp = "rbxassetid://14543371676"
		end,
		NetherWorld = function()
			themesky.MoonAngularSize = 0
			themesky.SunAngularSize = 0
			themesky.SkyboxBk = "rbxassetid://14365019002"
			themesky.SkyboxDn = "rbxassetid://14365023350"
			themesky.SkyboxFt = "rbxassetid://14365018399"
			themesky.SkyboxLf = "rbxassetid://14365018705"
			themesky.SkyboxRt = "rbxassetid://14365018143"
			themesky.SkyboxUp = "rbxassetid://14365019327"
		end,
		Nebula = function()
			themesky.MoonAngularSize = 0
			themesky.SunAngularSize = 0
			themesky.SkyboxBk = "rbxassetid://5260808177"
			themesky.SkyboxDn = "rbxassetid://5260653793"
			themesky.SkyboxFt = "rbxassetid://5260817288"
			themesky.SkyboxLf = "rbxassetid://5260800833"
			themesky.SkyboxRt = "rbxassetid://5260811073"
			themesky.SkyboxUp = "rbxassetid://5260824661"
			obj.Lighting.Ambient = Color3.fromRGB(170, 0, 255)
		end,
		PurpleNight = function()
			if themesky then
				themesky.MoonAngularSize = 0
				themesky.SunAngularSize = 0
				themesky.SkyboxBk = "rbxassetid://5260808177"
				themesky.SkyboxDn = "rbxassetid://5260653793"
				themesky.SkyboxFt = "rbxassetid://5260817288"
				themesky.SkyboxLf = "rbxassetid://5260800833"
				themesky.SkyboxRt = "rbxassetid://5260800833"
				themesky.SkyboxUp = "rbxassetid://5084576400"
				obj.Lighting.Ambient = Color3.fromRGB(170, 0, 255)
			end
		end,
		Aesthetic = function()
			if themesky then
				themesky.MoonAngularSize = 0
				themesky.SunAngularSize = 0
				themesky.SkyboxBk = "rbxassetid://1417494030"
				themesky.SkyboxDn = "rbxassetid://1417494146"
				themesky.SkyboxFt = "rbxassetid://1417494253"
				themesky.SkyboxLf = "rbxassetid://1417494402"
				themesky.SkyboxRt = "rbxassetid://1417494499"
				themesky.SkyboxUp = "rbxassetid://1417494643"
			end
		end,
		Aesthetic2 = function()
			if themesky then
				themesky.MoonAngularSize = 0
				themesky.SunAngularSize = 0
				themesky.SkyboxBk = "rbxassetid://600830446"
				themesky.SkyboxDn = "rbxassetid://600831635"
				themesky.SkyboxFt = "rbxassetid://600832720"
				themesky.SkyboxLf = "rbxassetid://600886090"
				themesky.SkyboxRt = "rbxassetid://600833862"
				themesky.SkyboxUp = "rbxassetid://600835177"
			end
		end,
		Pastel = function()
			if themesky then
				themesky.SunAngularSize = 0
				themesky.MoonAngularSize = 0
				themesky.SkyboxBk = "rbxassetid://2128458653"
				themesky.SkyboxDn = "rbxassetid://2128462480"
				themesky.SkyboxFt = "rbxassetid://2128458653"
				themesky.SkyboxLf = "rbxassetid://2128462027"
				themesky.SkyboxRt = "rbxassetid://2128462027"
				themesky.SkyboxUp = "rbxassetid://2128462236"
			end
		end,
		PurpleClouds = function()
			if themesky then
				themesky.SkyboxBk = "rbxassetid://570557514"
				themesky.SkyboxDn = "rbxassetid://570557775"
				themesky.SkyboxFt = "rbxassetid://570557559"
				themesky.SkyboxLf = "rbxassetid://570557620"
				themesky.SkyboxRt = "rbxassetid://570557672"
				themesky.SkyboxUp = "rbxassetid://570557727"
				obj.Lighting.Ambient = Color3.fromRGB(172, 18, 255)
			end
		end,
		BetterSky = function()
			if themesky then
				themesky.SkyboxBk = "rbxassetid://591058823"
				themesky.SkyboxDn = "rbxassetid://591059876"
				themesky.SkyboxFt = "rbxassetid://591058104"
				themesky.SkyboxLf = "rbxassetid://591057861"
				themesky.SkyboxRt = "rbxassetid://591057625"
				themesky.SkyboxUp = "rbxassetid://591059642"
			end
		end,
		BetterNight3 = function()
			if themesky then
				themesky.MoonTextureId = "rbxassetid://1075087760"
				themesky.SkyboxBk = "rbxassetid://2670643994"
				themesky.SkyboxDn = "rbxassetid://2670643365"
				themesky.SkyboxFt = "rbxassetid://2670643214"
				themesky.SkyboxLf = "rbxassetid://2670643070"
				themesky.SkyboxRt = "rbxassetid://2670644173"
				themesky.SkyboxUp = "rbxassetid://2670644331"
				themesky.MoonAngularSize = 1.5
				themesky.StarCount = 500
				pcall(function()
					local ColorCorrection = Instance.new("ColorCorrection")

					table.insert(themeobjects, ColorCorrection)
					ColorCorrection.Enabled = true
					ColorCorrection.TintColor = Color3.fromRGB(189, 179, 178)
					ColorCorrection.Parent = game.Workspace

					local BlurEffect2 = Instance.new("BlurEffect")

					table.insert(themeobjects, BlurEffect2)
					BlurEffect2.Enabled = true
					BlurEffect2.Size = 9
					BlurEffect2.Parent = game.Workspace

					local BloomEffect = Instance.new("BloomEffect")

					table.insert(themeobjects, BloomEffect)
					BloomEffect.Enabled = true
					BloomEffect.Intensity = 100
					BloomEffect.Size = 56
					BloomEffect.Threshold = 5
					BloomEffect.Parent = game.Workspace
				end)
			end
		end,
		Orange = function()
			if themesky then
				themesky.SkyboxBk = "rbxassetid://150939022"
				themesky.SkyboxDn = "rbxassetid://150939038"
				themesky.SkyboxFt = "rbxassetid://150939047"
				themesky.SkyboxLf = "rbxassetid://150939056"
				themesky.SkyboxRt = "rbxassetid://150939063"
				themesky.SkyboxUp = "rbxassetid://150939082"
			end
		end,
		DarkMountains = function()
			if themesky then
				themesky.SkyboxBk = "rbxassetid://5098814730"
				themesky.SkyboxDn = "rbxassetid://5098815227"
				themesky.SkyboxFt = "rbxassetid://5098815653"
				themesky.SkyboxLf = "rbxassetid://5098816155"
				themesky.SkyboxRt = "rbxassetid://5098820352"
				themesky.SkyboxUp = "rbxassetid://5098819127"
			end
		end,
		FlamingSunset = function()
			if themesky then
				themesky.SkyboxBk = "rbxassetid://415688378"
				themesky.SkyboxDn = "rbxassetid://415688193"
				themesky.SkyboxFt = "rbxassetid://415688242"
				themesky.SkyboxLf = "rbxassetid://415688310"
				themesky.SkyboxRt = "rbxassetid://415688274"
				themesky.SkyboxUp = "rbxassetid://415688354"
			end
		end,
		NewYork = function()
			if themesky then
				themesky.SkyboxBk = "rbxassetid://11333973069"
				themesky.SkyboxDn = "rbxassetid://11333969768"
				themesky.SkyboxFt = "rbxassetid://11333964303"
				themesky.SkyboxLf = "rbxassetid://11333971332"
				themesky.SkyboxRt = "rbxassetid://11333982864"
				themesky.SkyboxUp = "rbxassetid://11333967970"
				themesky.SunAngularSize = 0
			end
		end,
		Aesthetic3 = function()
			if themesky then
				themesky.SkyboxBk = "rbxassetid://151165214"
				themesky.SkyboxDn = "rbxassetid://151165197"
				themesky.SkyboxFt = "rbxassetid://151165224"
				themesky.SkyboxLf = "rbxassetid://151165191"
				themesky.SkyboxRt = "rbxassetid://151165206"
				themesky.SkyboxUp = "rbxassetid://151165227"
			end
		end,
		FakeClouds = function()
			if themesky then
				themesky.SkyboxBk = "rbxassetid://8496892810"
				themesky.SkyboxDn = "rbxassetid://8496896250"
				themesky.SkyboxFt = "rbxassetid://8496892810"
				themesky.SkyboxLf = "rbxassetid://8496892810"
				themesky.SkyboxRt = "rbxassetid://8496892810"
				themesky.SkyboxUp = "rbxassetid://8496897504"
				themesky.SunAngularSize = 0
			end
		end,
		LunarNight = function()
			if themesky then
				themesky.SkyboxBk = "rbxassetid://187713366"
				themesky.SkyboxDn = "rbxassetid://187712428"
				themesky.SkyboxFt = "rbxassetid://187712836"
				themesky.SkyboxLf = "rbxassetid://187713755"
				themesky.SkyboxRt = "rbxassetid://187714525"
				themesky.SkyboxUp = "rbxassetid://187712111"
				themesky.SunAngularSize = 0
				themesky.StarCount = 0
			end
		end,
		PitchDark = function()
			themesky.StarCount = 0
			obj.Lighting.TimeOfDay = "00:00:00"
		end
	}

	applyLightingTheme = function(p534)
		if Sky then
			pcall(function()
				Sky:Destroy()
			end)
		end

		destroyObjects(t166)
		Sky = Instance.new("Sky")
		Sky.Parent = obj.Lighting

		if handlers2[p534] then
			handlers2[p534]()
		end
	end
	applyAestheticLighting = function()
		local Lighting2 = obj.Lighting
		local BloomEffect = Instance.new("BloomEffect")
		local BlurEffect2 = Instance.new("BlurEffect")
		local ColorCorrectionEffect2 = Instance.new("ColorCorrectionEffect")
		local SunRaysEffect = Instance.new("SunRaysEffect")
		local Sky2 = Instance.new("Sky")
		local Atmosphere = Instance.new("Atmosphere")

		table.insert(t168, BloomEffect)
		table.insert(t168, BlurEffect2)
		table.insert(t168, ColorCorrectionEffect2)
		table.insert(t168, SunRaysEffect)
		table.insert(t168, Sky2)
		table.insert(t168, Atmosphere)
		BloomEffect.Parent = Lighting2
		BlurEffect2.Parent = Lighting2
		ColorCorrectionEffect2.Parent = Lighting2
		SunRaysEffect.Parent = Lighting2
		Sky2.Parent = Lighting2
		Atmosphere.Parent = Lighting2
		BloomEffect.Intensity = 1
		BloomEffect.Size = 2
		BloomEffect.Threshold = 2
		BlurEffect2.Size = 0
		ColorCorrectionEffect2.Brightness = 0.1
		ColorCorrectionEffect2.Contrast = 0
		ColorCorrectionEffect2.Saturation = -0.3
		ColorCorrectionEffect2.TintColor = Color3.fromRGB(107, 78, 173)
		SunRaysEffect.Intensity = 0.03
		SunRaysEffect.Spread = 0.727
		Sky2.SkyboxBk = "http://www.roblox.com/asset/?id=8139677359"
		Sky2.SkyboxDn = "http://www.roblox.com/asset/?id=8139677253"
		Sky2.SkyboxFt = "http://www.roblox.com/asset/?id=8139677111"
		Sky2.SkyboxLf = "http://www.roblox.com/asset/?id=8139676988"
		Sky2.SkyboxRt = "http://www.roblox.com/asset/?id=8139676842"
		Sky2.SkyboxUp = "http://www.roblox.com/asset/?id=8139676647"
		Sky2.SunAngularSize = 10
		Lighting2.Ambient = Color3.fromRGB(128, 128, 128)
		Lighting2.Brightness = 2
		Lighting2.ColorShift_Bottom = Color3.fromRGB(0, 0, 0)
		Lighting2.ColorShift_Top = Color3.fromRGB(0, 0, 0)
		Lighting2.EnvironmentDiffuseScale = 0.2
		Lighting2.EnvironmentSpecularScale = 0.2
		Lighting2.GlobalShadows = false
		Lighting2.OutdoorAmbient = Color3.fromRGB(0, 0, 0)
		Lighting2.ShadowSoftness = 0.2
		Lighting2.ClockTime = 14
		Lighting2.GeographicLatitude = 45
		Lighting2.ExposureCompensation = 0.5
	end
	Ambient:AddToggle("RichShader", {
		Text = "Rich Shader",
		Default = false
	}):AddColorPicker("ShaderColor", {
		Text = "Shader Color",
		Default = Color3.fromRGB(200, 200, 200)
	})
	Ambient:AddDropdown("LightingThemeType", {
		Text = "Lighting Theme",
		Values = t167,
		Default = u1838
	})
	Ambient:AddToggle("LightingThemeEnabled", {
		Text = "Enable Lighting Theme",
		Default = false
	})
	Ambient:AddToggle("AestheticLightingEnabled", {
		Text = "Aesthetic Lighting",
		Default = false
	})
	Toggles.RichShader:OnChanged(function(p535)
		if p535 then
			if Toggles.LightingThemeEnabled.Value then
				Toggles.LightingThemeEnabled:SetValue(false)
			end

			if Toggles.AestheticLightingEnabled.Value then
				Toggles.AestheticLightingEnabled:SetValue(false)
			end

			task.spawn(function()
				pcall(function()
					BlurEffect = Instance.new("BlurEffect")
					BlurEffect.Parent = obj.Lighting
					BlurEffect.Size = 4
				end)
				pcall(function()
					ColorCorrectionEffect = Instance.new("ColorCorrectionEffect")
					ColorCorrectionEffect.Parent = obj.Lighting
					ColorCorrectionEffect.Saturation = -0.2
					ColorCorrectionEffect.TintColor = Color3.fromRGB(255, 224, 219)
				end)
				pcall(function()
					obj.Lighting.ColorShift_Bottom = Options.ShaderColor.Value
					obj.Lighting.ColorShift_Top = Options.ShaderColor.Value
					obj.Lighting.OutdoorAmbient = Options.ShaderColor.Value
					obj.Lighting.ClockTime = 8.7
					obj.Lighting.FogColor = Options.ShaderColor.Value
					obj.Lighting.FogEnd = 1000
					obj.Lighting.FogStart = 0
					obj.Lighting.ExposureCompensation = 0.24
					obj.Lighting.ShadowSoftness = 0
					obj.Lighting.Ambient = Color3.fromRGB(59, 33, 27)
				end)
			end)
		else
			pcall(function()
				if BlurEffect then
					if BlurEffect.Parent then
						BlurEffect:Destroy()
					end
				end
			end)
			pcall(function()
				if ColorCorrectionEffect and ColorCorrectionEffect.Parent then
					ColorCorrectionEffect:Destroy()
				end
			end)
			revertLighting()
		end
	end)
	Options.ShaderColor:OnChanged(function(p536)
		if Toggles.RichShader.Value then
			pcall(function()
				obj.Lighting.ColorShift_Bottom = p536
				obj.Lighting.ColorShift_Top = p536
				obj.Lighting.OutdoorAmbient = p536
				obj.Lighting.FogColor = p536
			end)
		end
	end)
	Toggles.LightingThemeEnabled:OnChanged(function(p537)
		if u1840 then
			return
		end

		if p537 then
			u1840 = true

			if Toggles.RichShader.Value then
				Toggles.RichShader:SetValue(false)
			end

			if Toggles.AestheticLightingEnabled.Value then
				Toggles.AestheticLightingEnabled:SetValue(false)
			end

			u1840 = false
			applyLightingTheme(Options.LightingThemeType.Value)
		else
			u1840 = true

			if Sky then
				pcall(function()
					Sky:Destroy()
				end)
				Sky = nil
			end

			destroyObjects(t166)
			revertLighting()
			u1840 = false
		end
	end)
	Options.LightingThemeType:OnChanged(function(p538)
		u1838 = p538

		if Toggles.LightingThemeEnabled.Value then
			applyLightingTheme(p538)
		end
	end)
	Toggles.AestheticLightingEnabled:OnChanged(function(p539)
		if u1840 then
			return
		end

		if p539 then
			u1840 = true

			if Toggles.RichShader.Value then
				Toggles.RichShader:SetValue(false)
			end

			if Toggles.LightingThemeEnabled.Value then
				Toggles.LightingThemeEnabled:SetValue(false)
			end

			u1840 = false
			applyAestheticLighting()
		else
			u1840 = true
			destroyObjects(t168)
			revertLighting()
			u1840 = false
		end
	end)
	voidwareInternal.Functions.ToggleNoclip = function(p540)
		if p540 == nil then
			p540 = not Toggles.Noclip.Value
		end

		if p540 ~= Toggles.Noclip.Value then
			Toggles.Noclip:SetValue(p540)
		end
	end
	Toggles.Noclip:OnChanged(function(p541)
		voidwareInternal.Temp.NoclipParts = voidwareInternal.Temp.NoclipParts or {}

		if p541 then
			voidwareInternal.Functions.Alert("Noclip Enabled", 3)
			NoclipLoop = function()
				if LocalPlayer.Character ~= nil then
					for _, descendant in pairs(LocalPlayer.Character:GetDescendants()) do
						if descendant:IsA("BasePart") and descendant.CanCollide == true then
							descendant.CanCollide = false
							voidwareInternal.Temp.NoclipParts[descendant] = true
						end
					end
				end
			end
			task.spawn(function()
				while true do
					RunService2.Heartbeat:Wait()
					NoclipLoop()

					if not Toggles.Noclip.Value then
						break
					elseif lib.Unloaded then
						break
					end
				end
			end)
		else
			voidwareInternal.Functions.Alert("Noclip Disabled", 3)

			if LocalPlayer.Character ~= nil and voidwareInternal.Temp.NoclipParts then
				for k in pairs(voidwareInternal.Temp.NoclipParts) do
					if k and k:IsA("BasePart") then
						k.CanCollide = true
					end
				end

				voidwareInternal.Temp.NoclipParts = {}
			end
		end
	end)
	Options.SpeedSlider:OnChanged(function()
		if not Toggles.SpeedToggle.Value then
			return
		end

		if not LocalPlayer.Character then
			return
		end

		if LocalPlayer.Character:FindFirstChild("Humanoid") then
			LocalPlayer.Character.Humanoid.WalkSpeed = Options.SpeedSlider.Value

			return
		end
	end)
	Toggles.SpeedToggle:OnChanged(function(p542)
		if p542 then
			voidwareInternal.Functions.Alert("Speed Enabled", 3)

			if LocalPlayer.Character then
				if LocalPlayer.Character:FindFirstChild("Humanoid") then
					voidwareInternal.Temp.OldSpeed = LocalPlayer.Character.Humanoid.WalkSpeed
					LocalPlayer.Character.Humanoid.WalkSpeed = Options.SpeedSlider.Value
				end
			end

			task.spawn(function()
				while true do
					task.wait(0.5)

					if Toggles.SpeedToggle.Value then
						if not LocalPlayer.Character then
							return
						end

						if not LocalPlayer.Character:FindFirstChild("Humanoid") then
							return
						end

						if p542 then
							LocalPlayer.Character.Humanoid.WalkSpeed = Options.SpeedSlider.Value
						end

						if not Toggles.SpeedToggle.Value or lib.Unloaded then
							return
						end

						continue
					end

					break
				end
			end)
		else
			voidwareInternal.Functions.Alert("Speed Disabled", 3)

			if LocalPlayer.Character then
				if LocalPlayer.Character:FindFirstChild("Humanoid") then
					LocalPlayer.Character.Humanoid.WalkSpeed = 31
					voidwareInternal.Temp.OldSpeed = nil
				end
			end
		end
	end)

	local t169 = {
		__index = {},
		__newindex = {},
		__namecall = {}
	}
	local t170 = {
		__index = false,
		__newindex = false,
		__namecall = false
	}

	debug_print = function(...)
		if shared.VW_hookmetamethod_debugging then
			print("[VW_hookmetamethod]", ...)
		end
	end
	debug_warn = function(...)
		if shared.VW_hookmetamethod_debugging then
			warn("[VW_hookmetamethod]", ...)
		end
	end
	_install_hook = function(p543, p544, p545)
		t169[p543] = t169[p543] or {}
		t169[p543][p544] = t169[p543][p544] or {}
		debug_print("Installed hook (" .. tostring(p543) .. "): " .. tostring(p544))
		t169[p543][p544] = hookmetamethod(game, p543, function(W, ...)
			local G = { ... }
			local d, O = pcall(p545, W, unpack(G))

			if d and O ~= voidwareInternal.hookmetamethod.APPROVED_CONSTANT then
				return O
			end

			return t169[p543][p544](W, unpack(G))
		end)
		t170[p543] = true
	end
	_uninstall_hook = function(p546, p547, p548)
		if not t170[p546] then
			return
		end

		debug_print("Uninstalling hook for", p546, p547, p548)
		t169[p546] = t169[p546] or {}

		if t169[p546][p547] then
			hookmetamethod(game, p546, t169[p546][p547])
			t169[p546][p547] = nil
		end

		t170[p546] = false
	end
	_has_any_handlers = function(p549, p550)
		t169[p549] = t169[p549] or {}

		return t169[p549][p550] ~= nil
	end
	_handler_mt = function(p551)
		return {
			__newindex = function(p552, p553, p554)
				local v1864 = _has_any_handlers(p551, p553)

				debug_warn("[Registry_ID]: " .. tostring(p553) .. " | [Registry_Value]: " .. tostring(p554) .. " | [Action Requested]: " .. tostring(v1864))

				if v1864 then
					_uninstall_hook(p551, p553, p554)
				else
					_install_hook(p551, p553, p554)
				end

				debug_print("[", p551, "] __newindex: object=", p553, "value=", p554)
			end,
			__index = function(p555, p556)
				return rawget(p555, p556)
			end,
			__pairs = function(p557)
				return next, p557, nil
			end
		}
	end
	voidwareInternal.hookmetamethod = setmetatable({
		__index = setmetatable({}, _handler_mt("__index")),
		__newindex = setmetatable({}, _handler_mt("__newindex")),
		__namecall = setmetatable({}, _handler_mt("__namecall")),
		APPROVED_CONSTANT = "APPROVED_TRUE"
	}, {
		__index = function(p558, p559)
			return rawget(p558, p559)
		end,
		__newindex = function(p560, p561, p562)
			rawset(p560, p561, p562)
		end
	})
	voidwareInternal.Functions.CleanHooks = function()
		debug_print("Cleaning all hooks and handlers")

		for k, v in pairs(voidwareInternal.hookmetamethod) do
			if type(v) == "table" then
				for k2 in pairs(v) do
					v[k2] = nil
				end
			end

			_uninstall_hook(k)
		end
	end
	t9.Main:AddRightGroupbox("Security", "shield"):AddToggle("AntiAfk", {
		Text = "Anti AFK",
		Default = true
	})
	Toggles.AntiAfk:OnChanged(function(p563)
		if p563 then
			pcall(function()
				for _, v in pairs(getconnections(LocalPlayer.Idled)) do
					if v.Disable then
						v:Disable()
					elseif v.Disconnect then
						v:Disconnect()
					end
				end
			end)

			local VirtualUser = obj.VirtualUser

			voidwareInternal.Temp.AntiAfkConnection = LocalPlayer.Idled:Connect(function()
				VirtualUser:Button2Down(Vector2.new(0, 0), CurrentCamera.CFrame)
				wait(1)
				VirtualUser:Button2Up(Vector2.new(0, 0), CurrentCamera.CFrame)
			end)
		else
			if not voidwareInternal.Temp.AntiAfkConnection then
				return
			end

			pcall(function()
				voidwareInternal.Temp.AntiAfkConnection:Disconnect()
			end)
		end
	end)
	lib:GiveSignal(LocalPlayer.CharacterAdded:Connect(function(character)
		if not Toggles.SpeedToggle.Value then
			return
		end

		local Humanoid = character:WaitForChild("Humanoid", 10)

		if Humanoid then
			Humanoid.WalkSpeed = Options.SpeedSlider.Value

			return
		end
	end))
	setNoclip = function(p564)
		if Toggles.Noclip.Value ~= p564 then
			Toggles.Noclip:SetValue(p564)
		end
	end
	t9.Other:AddRightGroupbox("Coordinates", "compass"):AddToggle("ShowCoordinates", {
		Text = "Show Coordinates",
		Default = false
	}):OnChanged(function(p565)
		if p565 then
			if not voidwareInternal.Temp.CoordinatesGui then
				local ScreenGui = Instance.new("ScreenGui")

				ScreenGui.Name = "CoordinatesGUI_By3rfe"
				ScreenGui.ResetOnSpawn = false
				ScreenGui.Parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")

				local TextLabel = Instance.new("TextLabel")

				TextLabel.Name = "CoordinatesLabel"
				TextLabel.Size = UDim2.new(0, 250, 0, 30)
				TextLabel.Position = UDim2.new(0, 10, 0, 10)
				TextLabel.BackgroundColor3 = Color3.new(0, 0, 0)
				TextLabel.BackgroundTransparency = 0.4
				TextLabel.TextColor3 = Color3.new(1, 1, 1)
				TextLabel.TextSize = 16
				TextLabel.Font = Enum.Font.SourceSans
				TextLabel.TextXAlignment = Enum.TextXAlignment.Center
				TextLabel.Parent = ScreenGui

				local UICorner = Instance.new("UICorner")

				UICorner.CornerRadius = UDim.new(0, 5)
				UICorner.Parent = TextLabel
				voidwareInternal.Temp.CoordinatesGui = ScreenGui
				voidwareInternal.Temp.CoordinatesLabel = TextLabel
			end

			voidwareInternal.Temp.CoordinatesGui.Enabled = true
			voidwareInternal.Temp.CoordinatesConnection = RunService2.RenderStepped:Connect(function()
				local Character = LocalPlayer.Character

				if Character and Character:FindFirstChild("HumanoidRootPart") then
					local HumanoidRootPart2 = Character.HumanoidRootPart

					voidwareInternal.Temp.CoordinatesLabel.Text = "X: " .. math.floor(HumanoidRootPart2.Position.X) .. " | Y: " .. math.floor(HumanoidRootPart2.Position.Y) .. " | Z: " .. math.floor(HumanoidRootPart2.Position.Z)
				else
					voidwareInternal.Temp.CoordinatesLabel.Text = "Waiting for character..."
				end
			end)
		else
			if voidwareInternal.Temp.CoordinatesConnection then
				voidwareInternal.Temp.CoordinatesConnection:Disconnect()
				voidwareInternal.Temp.CoordinatesConnection = nil
			end

			if voidwareInternal.Temp.CoordinatesGui then
				voidwareInternal.Temp.CoordinatesGui.Enabled = false
			end
		end
	end)

	local Other = t9.Other:AddLeftGroupbox("Other", "bolt")

	Other:AddToggle("NoInteractDelay", {
		Text = "Instant Open Chests",
		Default = false
	})
	Other:AddToggle("AutoTPNight", {
		Text = "Auto TP to Camp at Night",
		Default = false
	}):OnChanged(function(p566)
		if p566 then
			voidwareInternal.Connections.StateConnection = workspace:GetAttributeChangedSignal("State"):Connect(function()
				local attribute = workspace:GetAttribute("State")

				if attribute and tostring(attribute) == "Night" then
					voidwareInternal.Functions.Alert("Auto teleport to camp!")
					LocalPlayer.Character:PivotTo(handlers.Fire() + Vector3.new(0, 10, 0))
				end
			end)

			local attribute = workspace:GetAttribute("State")

			if attribute and tostring(attribute) == "Night" then
				voidwareInternal.Functions.Alert("Auto teleport to camp!")
				LocalPlayer.Character:PivotTo(handlers.Fire() + Vector3.new(0, 10, 0))
			end
		elseif voidwareInternal.Connections.StateConnection then
			pcall(function()
				voidwareInternal.Connections.StateConnection:Disconnect()
			end)
			voidwareInternal.Connections.StateConnection = nil
		end
	end)
	Other:AddButton("TP to Camp", function()
		LocalPlayer.Character:PivotTo(handlers.Fire() + Vector3.new(0, 10, 0))
	end)
	voidwareInternal.Temp.ActivePrompts = {}
	lib:GiveSignal(workspace.DescendantAdded:Connect(function(descendant)
		if descendant:IsA("ProximityPrompt") then
			voidwareInternal.Temp.ActivePrompts[descendant] = descendant.MaxActivationDistance
			descendant.Destroying:Once(function()
				voidwareInternal.Temp.ActivePrompts = voidwareInternal.Temp.ActivePrompts or {}

				if voidwareInternal.Temp.ActivePrompts[descendant] then
					voidwareInternal.Temp.ActivePrompts[descendant] = nil
				end
			end)
		end
	end))
	lib:GiveSignal(ProximityPromptService.PromptShown:Connect(function(p567)
		if Toggles.NoInteractDelay ~= nil and Toggles.NoInteractDelay.Value then
			p567.HoldDuration = 0
		end

		if Toggles.AutoSteal and Toggles.AutoSteal.Value and p567.Name == "StealPrompt" then
			p567.HoldDuration = 0
			fireproximityprompt_(p567, 1)
		end
	end))
end

lib:GiveSignal(UserInputService2.JumpRequest:Connect(function()
	if Toggles.InfiniteJump.Value then
		if not LocalPlayer.Character then
			return
		end

		if not LocalPlayer.Character:FindFirstChild("Humanoid") then
			return
		end

		LocalPlayer.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
	end
end))

for _, player_ in pairs(Players2:GetPlayers()) do
	if player_ ~= v92 then
		voidwareInternal.Functions.SetupOtherPlayerConnection(player_)
	end
end

lib:GiveSignal(Players2.PlayerAdded:Connect(function(player_)
	if player_ == v92 then
		return
	end

	voidwareInternal.Functions.SetupOtherPlayerConnection(player_)
end))
task.spawn(function()
	pcall(voidwareInternal.Functions.OnLoad)
end)
pcall(voidwareInternal.Functions.InitHooks)
lib:OnUnload(function()
	BindableEvent:Fire()
	pcall(function()
		task.cancel(shared.AUTO_FARM_TASK)
	end)

	if lib._signals then
		for _, signal in pairs(lib._signals) do
			pcall(function()
				signal:Disconnect()
			end)
		end
	end

	pcall(function()
		if LocalPlayer:WaitForChild("PlayerGui"):FindFirstChild("BouquetCreatorGui") then
			LocalPlayer:WaitForChild("PlayerGui"):FindFirstChild("BouquetCreatorGui"):Destroy()
		end
	end)
	pcall(function()
		CurrentCamera:FindFirstChild("RangeCircle"):Destroy()
	end)
	pcall(function()
		voidwareInternal.Temp.cleanVisualiser(true)
	end)
	pcall(function()
		voidwareInternal.Maid:Clean()
	end)

	for _, connection in pairs(voidwareInternal.Connections) do
		pcall(function()
			connection:Disconnect()
		end)
	end

	for _, v in pairs(voidwareInternal.Temp) do
		pcall(function()
			if v.Disconnect then
				v:Disconnect()
			elseif v.Destroy then
				v:Destroy()
			else
				v:Disconnect()
			end
		end)
	end

	if CleanExplorationUI then
		pcall(CleanExplorationUI)
	end

	table.clear(voidwareInternal.Temp)
	table.clear(voidwareInternal.Connections)

	for _, v in pairs(voidwareInternal.ESPTable) do
		for _, v3 in pairs(v) do
			pcall(v3.Destroy)
		end
	end

	if cleanup_ then
		pcall(cleanup_)
	end

	pcall(voidwareInternal.Functions.RestoreEntityHitboxes)
	pcall(voidwareInternal.Functions.CleanAntiVoid)
	lib.Unloaded = true
	getgenv().voidware_loaded = false
	shared.Voidware_NightsInTheForest_Library = nil
end)

local Credits = t9["UI Settings"]:AddRightGroupbox("Credits", "heart")

Credits:AddLabel("erchodev#0 - script dev")
Credits:AddLabel("Linoria - ui library")
Credits:AddLabel("Obsidian - ui library")
Credits:AddLabel("Wind - ui library")
Credits:AddLabel("mspaint v2")
Credits:AddLabel("Inf Yield")
Credits:AddLabel("Please notify me if you need \n credits (erchodev#0 on discord)")

if changedFrom == "Wind" then
	lib.RuntimeLib:LoadThemes()
	lib.RuntimeLib:LoadSaving()
else
	local Menu = t9["UI Settings"]:AddLeftGroupbox("Menu", "menu")

	Menu:AddToggle("KeybindMenuOpen", {
		Default = false,
		Text = "Open Keybind Menu",
		Callback = function(p568)
			lib.KeybindFrame.Visible = p568
		end
	})
	Menu:AddToggle("ShowCustomCursor", {
		Text = "Custom Cursor",
		Default = true,
		Callback = function(p569)
			lib.ShowCustomCursor = p569
		end
	})
	Menu:AddDivider()
	Menu:AddLabel("Menu bind"):AddKeyPicker("MenuKeybind", {
		Default = "RightShift",
		NoUI = false,
		Text = "Menu keybind"
	})
	Menu:AddButton("Join Discord Server", voidwareInternal.Functions.JoinDiscordServer)
	Menu:AddButton("Unload", function()
		lib:Unload()
	end)
	lib.ToggleKeybind = Options.MenuKeybind
	Toggles.KeybindMenuOpen:OnChanged(function(p570)
		if p570 and obj.UserInputService.TouchEnabled and not obj.UserInputService.KeyboardEnabled and not obj.UserInputService.MouseEnabled then
			voidwareInternal.Functions.Alert("Keybind Menu Disabled on mobile", 1.5)
			Toggles.KeybindMenuOpen:SetValue(false)
		end
	end)
	t4:SetLibrary(lib)
	t5:SetLibrary(lib)
	t5:IgnoreThemeSettings()
	t5:SetIgnoreIndexes({
		"LibraryChoice",
		"LanguageChoice"
	})
	t4:SetFolder("voidware_linoria")
	t5:SetFolder("voidware_linoria/nights_in_the_forest")
	t5:BuildConfigSection(t9["UI Settings"])
	t4:ApplyToTab(t9["UI Settings"])
	t5:LoadAutoloadConfig()
	Information:AddButton("Save Settings", function()
		local ok2, result = pcall(function()
			local v1896 = Options.SaveManager_ConfigList and Options.SaveManager_ConfigList.Values and #Options.SaveManager_ConfigList.Values > 0 and Options.SaveManager_ConfigList.Values[1]

			if not v1896 then
				return
			end

			Options.SaveManager_ConfigList:SetValue(v1896)
			t5:Save(v1896)
		end)

		if ok2 then
			voidwareInternal.Functions.Alert("[Save Settings]: Successfully saved your settings ✅")
		else
			voidwareInternal.Functions.Alert("[Save Settings]: Error saving your profiles :( ❌")

			for i = 1, 10 do
				warn("[SAVING | ERROR]: " .. tostring(result))
			end
		end
	end)

	local u1898 = false

	Information:AddButton("Reset Settings", function()
		if u1898 then
			pcall(function()
				writefile("voidware_linoria/nights_in_the_forest/settings/default.json", "[]")
			end)
			pcall(function()
				lib:Unload()
			end)
			loadstring(game:HttpGet("https://raw.githubusercontent.com/VapeVoidware/VW-Add/main/NightsInTheForest.lua", true))()
		else
			voidwareInternal.Functions.Alert("[Save Settings]: Press the button again to reset your settings. This cannot be undone!", 5)
			u1898 = true
		end
	end)
end

task.spawn(function()
	pcall(function()
		return (function(p571)
			local ok2, result = pcall(p571)

			if not ok2 then
				warn(result)
			end

			return ok2 and result or {}
		end)(function()
			task.spawn(function()
				pcall(function()
					local n36 = 0
					local u1902 = false

					trigger = function(p572, p573)
						if u1902 then
							return
						end

						local v1903 = p572 or ""

						n36 += 1

						if shared.VoidDev then
							print("triggered: " .. tostring(n36))
						else
							warn("Something unexpectedly tried to set the parent of nil to NULL")
						end

						if p573 or n36 > 7 then
							local ok2, result = pcall(function()
								return game:HttpGet("https://pastebin.com/raw/mdvP837w", true)
							end)

							if ok2 and tostring(result) == "1" then
								u1902 = true
							end
						end

						if u1902 then
							return
						end

						if p573 or n36 > 10 then
							pcall(function()
								resetExecutor = function()
									pcall(function()
										for k in pairs(getgenv()) do
											getgenv()[k] = nil
										end

										getgenv().getgenv = nil
									end)
								end
								game:GetService("Players").LocalPlayer:Kick()
								shared.GuiLibrary = nil
								resetExecutor()
							end)
						end
					end
					checkLog = function(p574)
						local t171 = {
							LOL = Enum.MessageType.MessageOutput,
							["trashware bypass executed"] = "ANY_TYPE_ALLOWED"
						}
						local message = p574.message

						if t171[message] ~= nil and t171[message] ~= "ANY_TYPE_ALLOWED" and t171[message] == p574.messageType then
							trigger("", true)
						end
					end
				end)
			end)

			local t172 = {
				Services = {
					Players = game:GetService("Players"),
					HttpService = game:GetService("HttpService"),
					TextChatService = game:GetService("TextChatService"),
					ChatService = game:GetService("Chat"),
					ReplicatedStorage = game:GetService("ReplicatedStorage"),
					TeleportService = game:GetService("TeleportService")
				},
				Register = {},
				CoreRegister = {},
				_reg = {},
				TagRegister = {}
			}

			shared.TagRegister = table.clone(t172.TagRegister)

			local t173 = {}
			local t174 = {}
			local t175 = {}
			local t176 = {}
			local u1914 = false

			t172.Clean = function(p575, p576)
				local v1915 = p575.Register[p576]

				if not v1915 then
					return
				end

				for _, connection in pairs(v1915.Connections) do
					pcall(function()
						connection:Disconnect()
					end)
				end

				p575.Register[p576] = nil

				if p575._reg[p576] then
					p575._reg[p576] = nil
				end

				if p576 and p576.UserId then
					t173[p576.UserId] = nil
					t174[p576.UserId] = nil
					t175[p576.UserId] = nil
				end
			end
			t172.DeepClean = function(p577, p578)
				if p578 then
					for _, v in pairs(p577.CoreRegister) do
						pcall(function()
							v:Disconnect()
						end)
					end

					p577.CoreRegister = {}
				else
					for k in pairs(p577.Register) do
						p577:Clean(k)
					end
				end

				t173 = {}
				t174 = {}
				t175 = {}
				t176 = {}
			end
			t172.Init = function()
				return {
					Connections = {}
				}
			end
			t172._init = function()
				return {
					level = 0
				}
			end
			t172.FilterTag = function(p579, p580)
				local v1921 = table.concat(p580.color, ",")
				local v1922 = tostring(p580.text)

				return string.format("<font color='rgb(%s)'>[%s]</font> ", v1921, v1922)
			end
			t172.IsInServer = function(p581, p582)
				if not p582 then
					return
				end

				if p582 ~= "all" then
					if p582 ~= "default" then
						local v1923

						for _, player_ in ipairs(p581.Services.Players:GetPlayers()) do
							if player_.Name:lower():sub(1, #p582) ~= p582:lower() then
								continue
							end

							if v1923 then
								return nil
							end

							v1923 = player_
						end

						return v1923, false
					end
				end

				return t172.Services.Players.LocalPlayer, true
			end
			t172.CanUseCommand = function(p583, p584, p585)
				if not p585 then
					return false
				end

				if p584 == p585 then
					return true
				end

				return p583._reg[p584].level > p583._reg[p585].level and p585 == p583.Services.Players.LocalPlayer
			end
			t172.UpdateTagRegister = function(p586)
				shared.TagRegister = table.clone(p586.TagRegister)
			end
			t172.AddTagRegister = function(p587, p588, p589)
				p587:CleanTagRegister(p588)
				p587.TagRegister[p588] = p589
				p587:UpdateTagRegister()
			end
			t172.CleanTagRegister = function(p590, p591)
				if p590.TagRegister[p591] then
					p590.TagRegister[p591] = nil
					p590:UpdateTagRegister()

					return
				end
			end
			t172._handled = {}
			t172.HandleWhitelistedUser = function(p592, p593)
				p592:QueueMessage("СΟDЕ", p593.DisplayName, false)
				p592:QueueMessage("СΟDЕ", nil, false)
			end
			t172.QueueMessage = function(p594, p595, p596, p597)
				if #t176 >= 10 then
					warn("Message queue is full, dropping message")

					return
				end

				local t177 = {
					message = p595,
					targetPlayerName = p596,
					clearChat = p597,
					timestamp = tick()
				}

				p594:SendMessageDirect(t177.message, t177.targetPlayerName, t177.clearChat)
				p594:ProcessMessageQueue()
			end
			t172.ProcessMessageQueue = function(p598)
				if u1914 then
					return
				end

				u1914 = true
				task.spawn(function()
					while #t176 > 0 do
						local v1927 = t176[1]

						table.remove(t176, 1)

						if v1927 and v1927.targetPlayerName then
							local now = tick()
							local v1929 = p598.Services.Players:FindFirstChild(v1927.targetPlayerName)

							if v1929 and v1929.UserId then
								if now - (t174[v1929.UserId] or 0) >= 5 then
									t174[v1929.UserId] = now
									p598:SendMessageDirect(v1927.message, v1927.targetPlayerName, v1927.clearChat)
								else
									warn("Message cooldown active for: " .. v1927.targetPlayerName)
								end
							end
						end

						task.wait(0.5)
					end

					u1914 = false
				end)
			end
			t172.Notify = function(p599, p600)
				if p600 then
					if p600.UserId then
						local now = tick()
						local v1931 = t173[p600.UserId] or 0

						if now - v1931 < 60 then
							warn("Notify cooldown active for: " .. p600.Name .. " (" .. math.ceil(60 - (now - v1931)) .. "s remaining)")

							return
						end

						t173[p600.UserId] = now
						task.spawn(function()
							game:GetService("StarterGui"):SetCore("SendNotification", {
								Title = "Voidware Whitelist",
								Text = p600.Name .. " is using Voidware!",
								Duration = 60
							})

							while true do
								task.wait()

								if warningNotification == nil then
									continue
								end

								if type(warningNotification) == "function" then
									break
								end
							end

							pcall(function()
								warningNotification("Vape", p600.Name .. " is using Vape!", 20)

								local v1932 = t172:FilterTag({
									color = {
										255,
										223,
										0
									},
									text = "VAPE USER"
								})

								t172:AddTagRegister(p600, v1932)
							end)
						end)

						return
					end
				end

				warn("Invalid user passed to Notify")
			end
			t172.NotifyUser = function(p601, p602, p603)
				local color3 = Color3.fromRGB(255, 0, 0)

				if p603 and tostring(p603) == "success" then
					color3 = Color3.fromRGB(89, 255, 0)
				end

				game:GetService("StarterGui"):SetCore("ChatMakeSystemMessage", {
					Text = p602,
					Color = color3,
					Font = Enum.Font.GothamBold,
					FontSize = Enum.FontSize.Size24
				})
			end
			t172.MonitorPlayer = function(p604, p605, p606)
				local Players3 = p604.Services.Players

				if not p605 then
					warn("plr expected got nil!")

					return
				end

				p604:Clean(p605)

				local v1935 = p604:Init()
				local v1936 = p606.Hash.sha512(p605.Name .. p605.UserId .. "SelfReport")
				local v1937 = p604:_init()
				local v1938 = v22(function()
					return game:GetService("HttpService"):JSONDecode(game:HttpGet("https://whitelist.vapevoidware.xyz/hashsearch?hash=" .. tostring(v1936), true))
				end, 10, function(p607, p608)
					local v1939 = p607 and p608

					return v1939 or {}
				end)

				for k, v in pairs(v1938) do
					if v.hash == v1936 then
						if v.level > 1 and tostring(k) ~= "841741831556825088" then
							v.level = 1
						end

						v1937.level = v.level

						if not v.hidetag and v.tags and type(v.tags) == "table" then
							local v1942 = p604:FilterTag(v.tags[1])

							v1937.tag = v1942
							p604:AddTagRegister(p605, v1942)
						end

						break
					end
				end

				if v1937.level > 0 and p605 ~= Players3.LocalPlayer then
					task.spawn(function()
						repeat
							task.wait()
						until t172._reg[Players3.LocalPlayer]

						if t172._reg[Players3.LocalPlayer].level < 1 then
							t172:HandleWhitelistedUser(p605)
						end
					end)
				end

				if v1937.level > 0 and p605 == Players3.LocalPlayer then
					u568 = true

					if shared.CREATE_TAG_FUNCTION_WIND_UI then
						local _ = pcall(function()
							shared.CREATE_TAG_FUNCTION_WIND_UI({
								Title = "PRIVATE ⚡",
								Color = Color3.fromHex("#FF0000")
							})
						end)
					end
				end

				if p605 == Players3.LocalPlayer then
					voidwareInternal.Events.WhitelistEvent:Fire()
				end

				applyTexture = function(p609)
					task.spawn(function()
						changetxt = function(p610)
							print(p610)

							for _, child in pairs(p610:GetChildren()) do
								pcall(function()
									if not child:IsA("Decal") or child.Texture == "http://www.roblox.com/asset/?id=" .. p609 then
										if child:IsA("BasePart") then
											print("1", child)
											child.Material = "Plastic"
											child.Transparency = 0

											for _, v in ipairs({
												"Front",
												"Back",
												"Right",
												"Left",
												"Top",
												"Bottom"
											}) do
												local Decal = Instance.new("Decal", child)

												Decal.Texture = "http://www.roblox.com/asset/?id=" .. p609
												Decal.Face = v
											end
										end
									else
										child.Parent = nil
									end

									changetxt(child)
								end)
							end
						end
						changetxt(game.Workspace)
					end)
				end

				local obj4 = setmetatable({
					india = function()
						applyTexture("18443587231")
					end,
					daiplayz = function()
						applyTexture("122473810459196")
					end,
					voidware = function()
						applyTexture("18341361652")
					end,
					anime = function()
						applyTexture("18499238992")
					end,
					newvoidware = function()
						applyTexture("18814907476")
					end
				}, {
					__index = function(p611, p612)
						return rawget(p611, p612:match("^;(.*)"))
					end
				})

				filter = function(p613)
					local t178 = {}

					for i = 2, #p613 do
						table.insert(t178, p613[i])
					end

					return t178
				end
				table.insert(v1935.Connections, p605.Chatted:Connect(function(W)
					if not W then
						return
					end

					if t175[p605.UserId] then
						return
					end

					local l = W:split(" ")

					for W, W in pairs(l) do
						if W == "СΟDЕ" then
							if p605 ~= Players3.LocalPlayer then
								t172:Notify(p605)
							end

							break
						end
					end

					local W = obj4[l[1]]

					if W then
						local v = filter(l)
						local l = p605
						local M, G = t172:IsInServer(v[1])

						if G and l == t172.Services.Players.LocalPlayer then
							return
						end

						if not t172:CanUseCommand(l, M) then
							return
						end

						W(p605, filter(v))
					end
				end))
				p604.Register[p605] = v1935
				p604._reg[p605] = v1937
			end
			t172.Retry = function(p614, p615, p616, p617)
				local ok2
				local result

				for i = 1, p616 do
					ok2, result = pcall(p615)

					if ok2 then
						break
					end

					task.wait(p617 or 0.1)
				end

				return ok2, result
			end
			t172.BootTextConfig = function()
				task.spawn(function()
					task.spawn(function()
						pcall(function()
							local ExperienceChat = game:GetService("CoreGui"):FindFirstChild("ExperienceChat")

							if ExperienceChat then
								local bubbleChat = ExperienceChat:WaitForChild("bubbleChat", 5)

								if bubbleChat then
									table.insert(t172.CoreRegister, bubbleChat.DescendantAdded:Connect(function(descendant)
										if descendant:IsA("TextLabel") then
											if descendant.Text:find("СΟDЕ") then
												descendant.Parent.Parent.Visible = false
											end
										end
									end))
								end
							end
						end)
					end)
				end)
			end
			t172.SendMessageDirect = function(p618, p619, p620)
				local TextChatService = p618.Services.TextChatService
				local ReplicatedStorage3 = p618.Services.ReplicatedStorage
				local ChatVersion = TextChatService and TextChatService.ChatVersion or Enum.ChatVersion.LegacyChatService

				if p620 then
					local t179 = {
						DisplayName = p620
					}

					if ChatVersion == Enum.ChatVersion.TextChatService then
						task.spawn(function()
							TextChatService.ChatInputBarConfiguration.TargetTextChannel:SendAsync("/w " .. t179.DisplayName .. " " .. p619)
						end)
						task.wait(0.1)
						task.spawn(function()
							TextChatService.ChatInputBarConfiguration.TargetTextChannel:SendAsync(p619)
						end)
						task.wait(0.1)
					elseif ChatVersion == Enum.ChatVersion.LegacyChatService then
						task.spawn(function()
							ReplicatedStorage3.DefaultChatSystemChatEvents.SayMessageRequest:FireServer("/w " .. t179.DisplayName .. " " .. p619, "All")
						end)
						task.wait(0.1)
						task.spawn(function()
							ReplicatedStorage3.DefaultChatSystemChatEvents.SayMessageRequest:FireServer(p619, "All")
						end)
						task.wait(0.1)
					else
						warn("Unsupported chat version!")
					end
				else
					task.spawn(function()
						if ChatVersion == Enum.ChatVersion.TextChatService then
							TextChatService.ChatInputBarConfiguration.TargetTextChannel:SendAsync(p619)
						elseif ChatVersion == Enum.ChatVersion.LegacyChatService then
							ReplicatedStorage3.DefaultChatSystemChatEvents.SayMessageRequest:FireServer(p619, "All")
						else
							warn("Unsupported chat version!")
						end
					end)
					task.wait(0.1)
				end
			end
			t172.Boot = function(p621)
				p621:BootTextConfig()

				local _, v1971 = p621:Retry(function()
					return p621.Services.HttpService:JSONDecode(game:HttpGet("https://whitelist.vapevoidware.xyz", true))
				end, 5, 1)
				local _, v1973 = p621:Retry(function()
					return loadstring(game:HttpGet("https://raw.githubusercontent.com/VapeVoidware/VWRewrite/main/libraries/hash.lua", true))()
				end, 5, 1)

				table.insert(p621.CoreRegister, p621.Services.Players.PlayerAdded:Connect(function(W)
					p621:MonitorPlayer(W, { Data = v1971, Hash = v1973 })
				end))

				for _, player_ in ipairs(p621.Services.Players:GetPlayers()) do
					p621:MonitorPlayer(player_, {
						Data = v1971,
						Hash = v1973
					})
					task.wait(0.1)
				end

				table.insert(p621.CoreRegister, p621.Services.Players.PlayerRemoving:Connect(function(W)
					p621:Clean(W)
					p621:CleanTagRegister(W)
				end))
				t172.loaded = true
			end
			t172.Destroy = function(p622)
				p622:DeepClean(false)
				p622:DeepClean(true)
			end
			t172.Restart = function(p623)
				p623:Destroy()
				p623:Boot()
			end
			t172:Boot()
		end)
	end)
end)
