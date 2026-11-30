local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")

local LocalPlayer = Players.LocalPlayer

local fs = {
	writefile = type(writefile) == "function" and writefile or nil,
	readfile = type(readfile) == "function" and readfile or nil,
	openfile = type(openfile) == "function" and openfile or nil,
	isfile = type(isfile) == "function" and isfile or nil,
	isfolder = type(isfolder) == "function" and isfolder or nil,
	makefolder = type(makefolder) == "function" and makefolder or nil,
	listfiles = type(listfiles) == "function" and listfiles or nil,
	delfile = type(delfile) == "function" and delfile or nil,
	setclipboard = (type(setclipboard) == "function" and setclipboard)
		or (type(toclipboard) == "function" and toclipboard)
		or nil,
}

local httpRequestFn = (type(request) == "function" and request)
	or (type(http_request) == "function" and http_request)
	or (type(syn) == "table" and type(syn.request) == "function" and syn.request)
	or (type(http) == "table" and type(http.request) == "function" and http.request)
	or nil

local Nexora = {
	Version = "1.3.0",
	Icons = {
		house_black_theme = "rbxassetid://104337517590581",
		house_white_theme = "rbxassetid://105243785110860",
		world_black_theme = "rbxassetid://84674195257688",
		world_white_theme = "rbxassetid://137881026694764",
		swords_black_theme = "rbxassetid://87294026925283",
		swords_white_theme = "rbxassetid://103090963828150",
		target_black_theme = "rbxassetid://76401263368749",
		target_white_theme = "rbxassetid://139883012651021",
		restart_black_theme = "rbxassetid://84982421427531",
		restart_white_theme = "rbxassetid://83912215942914",
		settings_black_theme = "rbxassetid://123363763036779",
		settings_white_theme = "rbxassetid://125137415657582",
		player_black_theme = "rbxassetid://77418915769511",
		player_white_theme = "rbxassetid://135709653667741",
		game_black_theme = "rbxassetid://75608999382430",
		game_white_theme = "rbxassetid://89795345290970",
		eyes_black_theme = "rbxassetid://113746309321655",
		eyes_white_theme = "rbxassetid://84542019905640",
		folder_black_theme = "rbxassetid://94044828422454",
		folder_white_theme = "rbxassetid://100883553662698",
		chat_black_theme = "rbxassetid://86923861571680",
		chat_white_theme = "rbxassetid://84868828305056",
		colors_black_theme = "rbxassetid://103871299038512",
		colors_white_theme = "rbxassetid://104845453027951",
		ball_black_theme = "rbxassetid://79175868303209",
		ball_white_theme = "rbxassetid://99280286291284",
	},
	IconSets = {
		house = { Dark = "rbxassetid://104337517590581", Light = "rbxassetid://105243785110860" },
		world = { Dark = "rbxassetid://84674195257688", Light = "rbxassetid://137881026694764" },
		swords = { Dark = "rbxassetid://87294026925283", Light = "rbxassetid://103090963828150" },
		target = { Dark = "rbxassetid://76401263368749", Light = "rbxassetid://139883012651021" },
		restart = { Dark = "rbxassetid://84982421427531", Light = "rbxassetid://83912215942914" },
		settings = { Dark = "rbxassetid://123363763036779", Light = "rbxassetid://125137415657582" },
		player = { Dark = "rbxassetid://77418915769511", Light = "rbxassetid://135709653667741" },
		game = { Dark = "rbxassetid://75608999382430", Light = "rbxassetid://89795345290970" },
		eyes = { Dark = "rbxassetid://113746309321655", Light = "rbxassetid://84542019905640" },
		folder = { Dark = "rbxassetid://94044828422454", Light = "rbxassetid://100883553662698" },
		chat = { Dark = "rbxassetid://86923861571680", Light = "rbxassetid://84868828305056" },
		colors = { Dark = "rbxassetid://103871299038512", Light = "rbxassetid://104845453027951" },
		ball = { Dark = "rbxassetid://79175868303209", Light = "rbxassetid://99280286291284" },
	},
	Themes = {
		Obsidian = {
			Background = Color3.fromRGB(0, 0, 0),
			Sidebar = Color3.fromRGB(8, 8, 11),
			Surface = Color3.fromRGB(13, 13, 17),
			Element = Color3.fromRGB(19, 19, 25),
			ElementHover = Color3.fromRGB(27, 27, 36),
			Border = Color3.fromRGB(36, 36, 48),
			Text = Color3.fromRGB(240, 242, 248),
			SubText = Color3.fromRGB(136, 140, 156),
			Accent = Color3.fromRGB(108, 140, 255),
			AccentText = Color3.fromRGB(255, 255, 255),
			Success = Color3.fromRGB(74, 206, 138),
			Warning = Color3.fromRGB(238, 184, 82),
			Error = Color3.fromRGB(235, 92, 104),
		},
		Snow = {
			Background = Color3.fromRGB(246, 247, 250),
			Sidebar = Color3.fromRGB(236, 239, 244),
			Surface = Color3.fromRGB(255, 255, 255),
			Element = Color3.fromRGB(241, 243, 248),
			ElementHover = Color3.fromRGB(229, 233, 241),
			Border = Color3.fromRGB(212, 217, 228),
			Text = Color3.fromRGB(22, 25, 34),
			SubText = Color3.fromRGB(98, 106, 124),
			Accent = Color3.fromRGB(74, 108, 247),
			AccentText = Color3.fromRGB(255, 255, 255),
			Success = Color3.fromRGB(38, 166, 106),
			Warning = Color3.fromRGB(208, 144, 34),
			Error = Color3.fromRGB(214, 68, 82),
		},
		Midnight = {
			Background = Color3.fromRGB(10, 13, 22),
			Sidebar = Color3.fromRGB(14, 19, 31),
			Surface = Color3.fromRGB(19, 25, 40),
			Element = Color3.fromRGB(25, 33, 52),
			ElementHover = Color3.fromRGB(33, 43, 66),
			Border = Color3.fromRGB(44, 56, 86),
			Text = Color3.fromRGB(232, 238, 250),
			SubText = Color3.fromRGB(132, 146, 174),
			Accent = Color3.fromRGB(96, 168, 255),
			AccentText = Color3.fromRGB(255, 255, 255),
			Success = Color3.fromRGB(72, 204, 148),
			Warning = Color3.fromRGB(236, 186, 86),
			Error = Color3.fromRGB(236, 98, 114),
		},
		Emerald = {
			Background = Color3.fromRGB(7, 11, 9),
			Sidebar = Color3.fromRGB(12, 18, 15),
			Surface = Color3.fromRGB(16, 25, 20),
			Element = Color3.fromRGB(22, 34, 28),
			ElementHover = Color3.fromRGB(29, 44, 36),
			Border = Color3.fromRGB(38, 56, 46),
			Text = Color3.fromRGB(232, 244, 238),
			SubText = Color3.fromRGB(126, 152, 138),
			Accent = Color3.fromRGB(64, 204, 142),
			AccentText = Color3.fromRGB(10, 20, 14),
			Success = Color3.fromRGB(74, 214, 148),
			Warning = Color3.fromRGB(232, 186, 84),
			Error = Color3.fromRGB(232, 94, 102),
		},
		Rose = {
			Background = Color3.fromRGB(11, 8, 10),
			Sidebar = Color3.fromRGB(18, 13, 16),
			Surface = Color3.fromRGB(25, 18, 22),
			Element = Color3.fromRGB(34, 24, 30),
			ElementHover = Color3.fromRGB(44, 31, 39),
			Border = Color3.fromRGB(56, 40, 50),
			Text = Color3.fromRGB(244, 234, 239),
			SubText = Color3.fromRGB(158, 132, 146),
			Accent = Color3.fromRGB(224, 108, 158),
			AccentText = Color3.fromRGB(255, 255, 255),
			Success = Color3.fromRGB(82, 204, 142),
			Warning = Color3.fromRGB(238, 184, 92),
			Error = Color3.fromRGB(236, 88, 102),
		},
		Amber = {
			Background = Color3.fromRGB(11, 9, 7),
			Sidebar = Color3.fromRGB(18, 15, 12),
			Surface = Color3.fromRGB(25, 21, 17),
			Element = Color3.fromRGB(34, 29, 23),
			ElementHover = Color3.fromRGB(44, 37, 30),
			Border = Color3.fromRGB(58, 48, 38),
			Text = Color3.fromRGB(245, 239, 232),
			SubText = Color3.fromRGB(158, 145, 130),
			Accent = Color3.fromRGB(228, 168, 82),
			AccentText = Color3.fromRGB(20, 16, 10),
			Success = Color3.fromRGB(84, 202, 138),
			Warning = Color3.fromRGB(238, 186, 84),
			Error = Color3.fromRGB(234, 96, 98),
		},
	},
}

local function create(className, props, children)
	local inst = Instance.new(className)
	if props then
		for k, v in pairs(props) do
			if k ~= "Parent" then
				inst[k] = v
			end
		end
	end
	if children then
		for _, child in ipairs(children) do
			child.Parent = inst
		end
	end
	if props and props.Parent then
		inst.Parent = props.Parent
	end
	return inst
end

local function tween(inst, duration, props, style, direction)
	local info = TweenInfo.new(
		duration or 0.22,
		style or Enum.EasingStyle.Quint,
		direction or Enum.EasingDirection.Out
	)
	local t = TweenService:Create(inst, info, props)
	t:Play()
	return t
end

local function isLightTheme(theme)
	local bg = theme and theme.Background
	if typeof(bg) ~= "Color3" then
		return false
	end
	local lum = 0.299 * bg.R + 0.587 * bg.G + 0.114 * bg.B
	return lum > 0.5
end

local function normalizeAssetId(val)
	if type(val) == "number" then
		return "rbxassetid://" .. tostring(math.floor(val))
	end
	if type(val) ~= "string" then
		return ""
	end
	local trimmed = val:gsub("^%s+", ""):gsub("%s+$", "")
	if trimmed == "" then
		return ""
	end
	if trimmed:match("^%d+$") then
		return "rbxassetid://" .. trimmed
	end
	if trimmed:match("^rbxassetid://") or trimmed:match("^rbxthumb://") or trimmed:match("^http") then
		return trimmed
	end
	return ""
end

function Nexora:ResolveIcon(iconRef, theme)
	if iconRef == nil or iconRef == "" then
		return ""
	end
	local light = isLightTheme(theme or self.Themes.Obsidian)
	if type(iconRef) == "table" then
		local picked = light and (iconRef.Light or iconRef.White or iconRef.Dark or iconRef.Black)
			or (iconRef.Dark or iconRef.Black or iconRef.Light or iconRef.White)
		return normalizeAssetId(picked)
	end
	if type(iconRef) == "number" then
		return normalizeAssetId(iconRef)
	end
	if type(iconRef) == "string" then
		local trimmed = iconRef:gsub("^%s+", ""):gsub("%s+$", "")
		if trimmed == "" then
			return ""
		end
		if self.Icons[trimmed] then
			return self.Icons[trimmed]
		end
		local lower = string.lower(trimmed)
		if self.IconSets[lower] then
			return light and self.IconSets[lower].Light or self.IconSets[lower].Dark
		end
		return normalizeAssetId(trimmed)
	end
	return ""
end

local function normalizeResetMode(mode)
	local m = string.lower(tostring(mode or "icon"))
	if m == "text" then
		return "Text"
	elseif m == "both" then
		return "Both"
	end
	return "Icon"
end

local function makeVectorChevron(parent, color, sizePx, rot)
	local holder = create("Frame", {
		Name = "Chevron",
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -11, 0.5, 0),
		Size = UDim2.fromOffset(sizePx or 14, sizePx or 14),
		BackgroundTransparency = 1,
		Rotation = rot or 0,
		Parent = parent,
	})
	local a = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, -2, 0.5, 0),
		Size = UDim2.fromOffset(6, 1.5),
		Rotation = 45,
		BackgroundColor3 = color,
		BorderSizePixel = 0,
		Parent = holder,
	}, {
		create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})
	local b = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 2, 0.5, 0),
		Size = UDim2.fromOffset(6, 1.5),
		Rotation = -45,
		BackgroundColor3 = color,
		BorderSizePixel = 0,
		Parent = holder,
	}, {
		create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})
	return holder, { a, b }
end

local function makeVectorClose(parent, color, length, thickness)
	local len = length or 11
	local th = thickness or 1.4
	local holder = create("Frame", {
		Name = "CloseGlyph",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(len, len),
		BackgroundTransparency = 1,
		Parent = parent,
	})
	local l1 = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(len, th),
		Rotation = 45,
		BackgroundColor3 = color,
		BorderSizePixel = 0,
		Parent = holder,
	}, {
		create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})
	local l2 = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(len, th),
		Rotation = -45,
		BackgroundColor3 = color,
		BorderSizePixel = 0,
		Parent = holder,
	}, {
		create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})
	return holder, { l1, l2 }
end

local function getGuiParent()
	if type(gethui) == "function" then
		local ok, res = pcall(gethui)
		if ok and res then
			return res
		end
	end
	local ok = pcall(function()
		return CoreGui.Name
	end)
	if ok then
		return CoreGui
	end
	return LocalPlayer:WaitForChild("PlayerGui")
end

local function getPointerPosition(input)
	if input and input.UserInputType == Enum.UserInputType.Touch then
		local inset = GuiService:GetGuiInset()
		return Vector2.new(input.Position.X + inset.X, input.Position.Y + inset.Y)
	end
	return UserInputService:GetMouseLocation()
end

local function getHWID()
	if type(gethwid) == "function" then
		local ok, id = pcall(gethwid)
		if ok and type(id) == "string" and id ~= "" then
			return id
		end
	end
	local ok, cid = pcall(function()
		return RbxAnalyticsService:GetClientId()
	end)
	if ok and type(cid) == "string" and cid ~= "" then
		return cid
	end
	return tostring(LocalPlayer and LocalPlayer.UserId or "unknown")
end

local function httpGetRaw(url)
	if httpRequestFn then
		local ok, res = pcall(httpRequestFn, {
			Url = url,
			Method = "GET",
		})
		if ok and type(res) == "table" then
			local status = tonumber(res.StatusCode or res.Status) or 0
			if status >= 200 and status < 300 then
				return res.Body or "", status, nil
			end
			return res.Body or "", status, "http status " .. tostring(status)
		end
	end
	local ok, body = pcall(function()
		return game:HttpGet(url)
	end)
	if ok and type(body) == "string" then
		return body, 200, nil
	end
	return nil, 0, tostring(body or "http get failed")
end

local function httpCall(url, method, headers, body)
	method = string.upper(method or "GET")
	if httpRequestFn then
		local req = {
			Url = url,
			Method = method,
			Headers = headers or {},
		}
		if body ~= nil and method ~= "GET" then
			req.Body = body
		end
		local ok, res = pcall(httpRequestFn, req)
		if ok and type(res) == "table" then
			return res.Body or "", tonumber(res.StatusCode or res.Status) or 0, nil
		end
		return nil, 0, tostring(res or "request failed")
	end
	if method == "GET" then
		return httpGetRaw(url)
	end
	return nil, 0, "executor does not expose http request api"
end

local function formatTemplate(str, key, hwid)
	local uid = tostring(LocalPlayer and LocalPlayer.UserId or 0)
	local uname = tostring(LocalPlayer and LocalPlayer.Name or "unknown")
	local encKey = HttpService:UrlEncode(key)
	local encHwid = HttpService:UrlEncode(hwid)
	local encUser = HttpService:UrlEncode(uname)
	local out = tostring(str)
	out = out:gsub("{key}", encKey)
	out = out:gsub("{hwid}", encHwid)
	out = out:gsub("{userid}", uid)
	out = out:gsub("{username}", encUser)
	return out
end

local function ensureFolder(path)
	if not fs.isfolder or not fs.makefolder then
		return false
	end
	local ok, exists = pcall(fs.isfolder, path)
	if ok and exists then
		return true
	end
	local made = pcall(fs.makefolder, path)
	return made
end

local function safeWriteFile(path, content)
	if fs.writefile then
		local ok, err = pcall(fs.writefile, path, content)
		return ok, err
	end
	if fs.openfile then
		local ok, err = pcall(function()
			local handle = fs.openfile(path, "w")
			if type(handle) == "table" or type(handle) == "userdata" then
				if handle.write then
					handle:write(content)
				end
				if handle.close then
					handle:close()
				end
			end
		end)
		return ok, err
	end
	return false, "no filesystem write api available"
end

local function safeReadFile(path)
	if fs.isfile then
		local ok, exists = pcall(fs.isfile, path)
		if not ok or not exists then
			return nil, "file does not exist"
		end
	end
	if fs.readfile then
		local ok, data = pcall(fs.readfile, path)
		if ok then
			return data, nil
		end
		return nil, data
	end
	if fs.openfile then
		local ok, data = pcall(function()
			local res = fs.openfile(path, "r")
			if type(res) == "string" then
				return res
			end
			if type(res) == "table" or type(res) == "userdata" then
				local content = res.read and res:read("*a") or nil
				if res.close then
					res:close()
				end
				return content
			end
			return nil
		end)
		if ok and data ~= nil then
			return data, nil
		end
		return nil, data
	end
	return nil, "no filesystem read api available"
end

local function serializeValue(val)
	local t = typeof(val)
	if t == "Color3" then
		return { __type = "Color3", r = val.R, g = val.G, b = val.B }
	elseif t == "EnumItem" and val.EnumType == Enum.KeyCode then
		return { __type = "KeyCode", name = val.Name }
	elseif type(val) == "table" then
		local copy = {}
		for k, v in pairs(val) do
			copy[k] = serializeValue(v)
		end
		return copy
	end
	return val
end

local function deserializeValue(val)
	if type(val) == "table" then
		if val.__type == "Color3" then
			return Color3.new(val.r or 0, val.g or 0, val.b or 0)
		elseif val.__type == "KeyCode" then
			return Enum.KeyCode[val.name] or Enum.KeyCode.Unknown
		end
		local copy = {}
		for k, v in pairs(val) do
			copy[k] = deserializeValue(v)
		end
		return copy
	end
	return val
end

local function colorToHex(color)
	return string.format(
		"#%02X%02X%02X",
		math.clamp(math.floor(color.R * 255 + 0.5), 0, 255),
		math.clamp(math.floor(color.G * 255 + 0.5), 0, 255),
		math.clamp(math.floor(color.B * 255 + 0.5), 0, 255)
	)
end

local function hexToColor(hex)
	if type(hex) ~= "string" then
		return nil
	end
	local clean = hex:gsub("#", ""):gsub("%s+", "")
	if #clean ~= 6 then
		return nil
	end
	local r = tonumber(clean:sub(1, 2), 16)
	local g = tonumber(clean:sub(3, 4), 16)
	local b = tonumber(clean:sub(5, 6), 16)
	if not r or not g or not b then
		return nil
	end
	return Color3.fromRGB(r, g, b)
end

local function formatNumber(num, step)
	local decimals = 0
	if step and step < 1 then
		local str = tostring(step)
		local dot = str:find("%.")
		if dot then
			decimals = #str - dot
		end
	end
	if decimals > 0 then
		return string.format("%." .. tostring(decimals) .. "f", num)
	end
	return tostring(math.floor(num + 0.5))
end

local function getNestedField(tbl, path)
	local cur = tbl
	for seg in tostring(path):gmatch("[^%.]+") do
		if type(cur) ~= "table" then
			return nil
		end
		cur = cur[seg]
	end
	return cur
end

function Nexora:RegisterTheme(name, palette)
	if type(name) == "string" and type(palette) == "table" then
		self.Themes[name] = palette
	end
end

function Nexora:CreateWindow(options)
	options = options or {}
	local titleText = options.Title or "Nexora"
	local subtitleText = options.Subtitle or ""
	local initialIcon = options.Icon or options.Logo or ""
	local initialThemeName = options.Theme or "Obsidian"
	local initialTabPos = options.TabPosition or "Left"
	local initialControlStyle = options.WindowControls or "Windows 11"
	local baseSize = options.Size or UDim2.fromOffset(660, 455)
	local toggleKey = options.ToggleKey or Enum.KeyCode.RightShift
	local showAvatar = options.ShowAvatar ~= false
	local configFolder = options.ConfigFolder or "NexoraConfigs"
	local keySystemEnabled = options.KeySystem == true
	local keySettings = options.KeySettings or {}

	local resetCfg = {}
	if type(options.ResetButton) == "table" then
		resetCfg = options.ResetButton
	elseif options.ResetButton == true then
		resetCfg = { Enabled = true }
	end
	local initialResetStyle = normalizeResetMode(options.ResetStyle or resetCfg.Mode or "Icon")

	local guiParent = getGuiParent()
	local existing = guiParent:FindFirstChild("NexoraUI_Root")
	if existing then
		existing:Destroy()
	end

	local ScreenGui = create("ScreenGui", {
		Name = "NexoraUI_Root",
		ResetOnSpawn = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		IgnoreGuiInset = true,
		Parent = guiParent,
	})

	local Window = {
		Flags = {},
		Tabs = {},
		ThemeName = initialThemeName,
		Theme = {},
		TabPosition = initialTabPos,
		ControlStyle = initialControlStyle,
		ResetStyle = initialResetStyle,
		ConfigFolder = configFolder,
		ToggleKey = toggleKey,
		IsOpen = false,
		IsExpanded = false,
		IsUnlocked = not keySystemEnabled,
		IsDestroyed = false,
		_connections = {},
		_themeBindings = {},
		_themeListeners = {},
		_iconBindings = {},
		_resetControllers = {},
		_activeTab = nil,
		_activeKeybinds = {},
		_listeningKeybind = false,
		_luarmorApi = nil,
	}

	local function resolveTheme(themeOrName)
		if type(themeOrName) == "table" then
			local merged = {}
			for k, v in pairs(Nexora.Themes.Obsidian) do
				merged[k] = themeOrName[k] or v
			end
			return merged, themeOrName.Name or "Custom"
		end
		local found = Nexora.Themes[themeOrName] or Nexora.Themes.Obsidian
		local merged = {}
		for k, v in pairs(Nexora.Themes.Obsidian) do
			merged[k] = found[k] or v
		end
		return merged, Nexora.Themes[themeOrName] and themeOrName or "Obsidian"
	end

	Window.Theme, Window.ThemeName = resolveTheme(initialThemeName)

	local function connect(signal, fn)
		local conn = signal:Connect(fn)
		table.insert(Window._connections, conn)
		return conn
	end

	local function bindTheme(inst, map)
		for prop, key in pairs(map) do
			if Window.Theme[key] ~= nil then
				inst[prop] = Window.Theme[key]
			end
		end
		table.insert(Window._themeBindings, { Instance = inst, Map = map })
		return inst
	end

	local function onThemeChange(fn)
		table.insert(Window._themeListeners, fn)
	end

	-- tracks themed icon references so dark and light variants swap automatically on theme change
	local function bindIcon(imageLabel, iconRef, onUpdate)
		local entry = {
			Image = imageLabel,
			Ref = iconRef,
			OnUpdate = onUpdate,
		}
		local function refresh()
			if not entry.Image or not entry.Image.Parent then
				return
			end
			local resolved = Nexora:ResolveIcon(entry.Ref, Window.Theme)
			local hasImg = resolved ~= ""
			entry.Image.Image = resolved
			entry.Image.Visible = hasImg
			if entry.OnUpdate then
				entry.OnUpdate(hasImg, resolved)
			end
		end
		refresh()
		table.insert(Window._iconBindings, entry)
		return function(newRef)
			entry.Ref = newRef
			refresh()
		end
	end

	local NotifyHolder = create("Frame", {
		Name = "Notifications",
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.new(1, -18, 1, -18),
		Size = UDim2.fromOffset(316, 480),
		BackgroundTransparency = 1,
		ZIndex = 100,
		Parent = ScreenGui,
	}, {
		create("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			HorizontalAlignment = Enum.HorizontalAlignment.Right,
			VerticalAlignment = Enum.VerticalAlignment.Bottom,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 8),
		}),
	})

	local notifyOrder = 0

	function Window:Notify(cfg)
		if self.IsDestroyed then
			return
		end
		cfg = cfg or {}
		local nTitle = cfg.Title or "Nexora"
		local nContent = cfg.Content or ""
		local nDuration = cfg.Duration or 4
		local nType = cfg.Type or "Info"

		local accentKey = "Accent"
		if nType == "Success" then
			accentKey = "Success"
		elseif nType == "Warning" then
			accentKey = "Warning"
		elseif nType == "Error" then
			accentKey = "Error"
		end

		notifyOrder += 1

		local wrapper = create("Frame", {
			Name = "NotifyWrapper",
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			ClipsDescendants = false,
			LayoutOrder = notifyOrder,
			Parent = NotifyHolder,
		})

		local card = bindTheme(create("TextButton", {
			Name = "Card",
			Text = "",
			AutoButtonColor = false,
			Position = UDim2.fromOffset(346, 0),
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 0.03,
			ClipsDescendants = true,
			Parent = wrapper,
		}, {
			create("UICorner", { CornerRadius = UDim.new(0, 11) }),
		}), { BackgroundColor3 = "Surface" })

		bindTheme(create("UIStroke", {
			Thickness = 1,
			Transparency = 0.2,
			Parent = card,
		}), { Color = "Border" })

		bindTheme(create("Frame", {
			Size = UDim2.new(0, 3, 1, -20),
			Position = UDim2.fromOffset(8, 8),
			BorderSizePixel = 0,
			Parent = card,
		}, {
			create("UICorner", { CornerRadius = UDim.new(1, 0) }),
		}), { BackgroundColor3 = accentKey })

		local textBox = create("Frame", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(20, 0),
			Size = UDim2.new(1, -30, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			Parent = card,
		}, {
			create("UIPadding", {
				PaddingTop = UDim.new(0, 10),
				PaddingBottom = UDim.new(0, 16),
			}),
			create("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
				Padding = UDim.new(0, 3),
			}),
		})

		bindTheme(create("TextLabel", {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 16),
			Font = Enum.Font.GothamBold,
			Text = nTitle,
			TextSize = 13,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			LayoutOrder = 1,
			Parent = textBox,
		}), { TextColor3 = "Text" })

		if nContent ~= "" then
			bindTheme(create("TextLabel", {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				Font = Enum.Font.Gotham,
				Text = nContent,
				TextSize = 12,
				TextWrapped = true,
				TextXAlignment = Enum.TextXAlignment.Left,
				LayoutOrder = 2,
				Parent = textBox,
			}), { TextColor3 = "SubText" })
		end

		local progressBg = bindTheme(create("Frame", {
			AnchorPoint = Vector2.new(0, 1),
			Position = UDim2.new(0, 10, 1, -5),
			Size = UDim2.new(1, -20, 0, 3),
			BorderSizePixel = 0,
			BackgroundTransparency = 0.55,
			ClipsDescendants = true,
			Parent = card,
		}, {
			create("UICorner", { CornerRadius = UDim.new(1, 0) }),
		}), { BackgroundColor3 = "Border" })

		local progressFill = bindTheme(create("Frame", {
			Size = UDim2.fromScale(1, 1),
			BorderSizePixel = 0,
			Parent = progressBg,
		}, {
			create("UICorner", { CornerRadius = UDim.new(1, 0) }),
		}), { BackgroundColor3 = accentKey })

		tween(card, 0.34, { Position = UDim2.fromOffset(0, 0) }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
		tween(progressFill, nDuration, { Size = UDim2.fromScale(0, 1) }, Enum.EasingStyle.Linear)

		local dismissed = false
		local function dismiss()
			if dismissed or not wrapper.Parent then
				return
			end
			dismissed = true
			local out = tween(card, 0.24, { Position = UDim2.fromOffset(356, 0) }, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
			out.Completed:Connect(function()
				if wrapper.Parent then
					wrapper:Destroy()
				end
			end)
		end

		card.MouseButton1Click:Connect(dismiss)
		task.delay(nDuration, dismiss)
	end

	local viewport = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
	local startX = math.floor((viewport.X - baseSize.X.Offset) * 0.5)
	local startY = math.floor((viewport.Y - baseSize.Y.Offset) * 0.5)

	local MainContainer = create("Frame", {
		Name = "MainContainer",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromOffset(startX + baseSize.X.Offset * 0.5, startY + baseSize.Y.Offset * 0.5),
		Size = baseSize,
		BackgroundTransparency = 1,
		Visible = false,
		Parent = ScreenGui,
	})

	local MainScale = create("UIScale", {
		Scale = 0.92,
		Parent = MainContainer,
	})

	-- keep glow layers outside canvasgroup so opening fade and rounded clips stay intact
	local GlowOuter = bindTheme(create("Frame", {
		Name = "GlowOuter",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.new(1, 28, 1, 28),
		BackgroundTransparency = 1,
		ZIndex = 1,
		Parent = MainContainer,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, 22) }),
	}), { BackgroundColor3 = "Accent" })

	local GlowMid = bindTheme(create("Frame", {
		Name = "GlowMid",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.new(1, 16, 1, 16),
		BackgroundTransparency = 1,
		ZIndex = 2,
		Parent = MainContainer,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, 18) }),
	}), { BackgroundColor3 = "Accent" })

	local GlowInner = bindTheme(create("Frame", {
		Name = "GlowInner",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.new(1, 6, 1, 6),
		BackgroundTransparency = 0.94,
		ZIndex = 3,
		Parent = MainContainer,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, 14) }),
	}), { BackgroundColor3 = "Accent" })

	local MainCanvas = bindTheme(create("CanvasGroup", {
		Name = "MainCanvas",
		Size = UDim2.fromScale(1, 1),
		GroupTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 4,
		Parent = MainContainer,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, 12) }),
	}), { BackgroundColor3 = "Background" })

	local BorderOverlay = create("Frame", {
		Name = "BorderOverlay",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		ZIndex = 10,
		Parent = MainContainer,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, 12) }),
	})

	local MainStroke = bindTheme(create("UIStroke", {
		Thickness = 1.2,
		Transparency = 0.12,
		Parent = BorderOverlay,
	}), { Color = "Border" })

	local topBarH = 44
	local TopBar = bindTheme(create("Frame", {
		Name = "TopBar",
		Size = UDim2.new(1, 0, 0, topBarH),
		BorderSizePixel = 0,
		ZIndex = 5,
		Parent = MainCanvas,
	}), { BackgroundColor3 = "Sidebar" })

	bindTheme(create("Frame", {
		Name = "TopDivider",
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 0, 1, 0),
		Size = UDim2.new(1, 0, 0, 1),
		BorderSizePixel = 0,
		Parent = TopBar,
	}), { BackgroundColor3 = "Border" })

	-- editable brand block that supports custom hub text, subtitle badge and id based icon
	local BrandHolder = create("Frame", {
		Name = "BrandHolder",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(14, 0),
		Size = UDim2.new(0, 0, 1, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		Parent = TopBar,
	})

	local BrandLayout = create("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		VerticalAlignment = Enum.VerticalAlignment.Center,
		HorizontalAlignment = Enum.HorizontalAlignment.Left,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 8),
		Parent = BrandHolder,
	})

	local BrandIconWrap = create("Frame", {
		Name = "BrandIconWrap",
		BackgroundTransparency = 1,
		Size = UDim2.fromOffset(10, 20),
		LayoutOrder = 1,
		Parent = BrandHolder,
	})

	local BrandDot = bindTheme(create("Frame", {
		Name = "BrandDot",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(8, 8),
		BorderSizePixel = 0,
		Parent = BrandIconWrap,
	}, {
		create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	}), { BackgroundColor3 = "Accent" })

	local BrandIcon = create("ImageLabel", {
		Name = "BrandIcon",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(20, 20),
		BackgroundTransparency = 1,
		ScaleType = Enum.ScaleType.Fit,
		ImageColor3 = Color3.fromRGB(255, 255, 255),
		Visible = false,
		Parent = BrandIconWrap,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, 5) }),
	})

	local setBrandIconRef = bindIcon(BrandIcon, initialIcon, function(hasImg)
		BrandDot.Visible = not hasImg
		BrandIconWrap.Size = hasImg and UDim2.fromOffset(20, 20) or UDim2.fromOffset(10, 20)
	end)

	local BrandTitle = bindTheme(create("TextLabel", {
		Name = "BrandTitle",
		BackgroundTransparency = 1,
		Size = UDim2.new(0, 0, 0, 20),
		AutomaticSize = Enum.AutomaticSize.X,
		Font = Enum.Font.GothamBold,
		Text = titleText,
		TextSize = 14,
		LayoutOrder = 2,
		Parent = BrandHolder,
	}), { TextColor3 = "Text" })

	local BrandBadge = bindTheme(create("Frame", {
		Name = "BrandBadge",
		Size = UDim2.new(0, 0, 0, 20),
		AutomaticSize = Enum.AutomaticSize.X,
		BorderSizePixel = 0,
		Visible = subtitleText ~= "",
		LayoutOrder = 3,
		Parent = BrandHolder,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, 6) }),
		create("UIPadding", {
			PaddingLeft = UDim.new(0, 7),
			PaddingRight = UDim.new(0, 7),
		}),
	}), { BackgroundColor3 = "Element" })

	bindTheme(create("UIStroke", {
		Thickness = 1,
		Transparency = 0.45,
		Parent = BrandBadge,
	}), { Color = "Border" })

	local BrandSubtitle = bindTheme(create("TextLabel", {
		Name = "BrandSubtitle",
		BackgroundTransparency = 1,
		Size = UDim2.new(0, 0, 1, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		Font = Enum.Font.GothamMedium,
		Text = subtitleText,
		TextSize = 10,
		Parent = BrandBadge,
	}), { TextColor3 = "SubText" })

	function Window:SetTitle(newTitle)
		BrandTitle.Text = tostring(newTitle or "Nexora")
	end

	function Window:SetSubtitle(newSubtitle)
		local txt = tostring(newSubtitle or "")
		BrandSubtitle.Text = txt
		BrandBadge.Visible = txt ~= ""
	end

	function Window:SetIcon(iconRef)
		setBrandIconRef(iconRef)
	end

	function Window:SetHeader(cfg)
		cfg = cfg or {}
		if cfg.Title ~= nil then
			self:SetTitle(cfg.Title)
		end
		if cfg.Subtitle ~= nil then
			self:SetSubtitle(cfg.Subtitle)
		end
		if cfg.Icon ~= nil or cfg.Logo ~= nil then
			self:SetIcon(cfg.Icon ~= nil and cfg.Icon or cfg.Logo)
		end
	end

	-- optional topbar reset button supporting icon, text or both modes
	local topResetEnabled = resetCfg.Enabled == true
	local topResetCallback = resetCfg.Callback
	local topResetMode = normalizeResetMode(resetCfg.Mode or initialResetStyle)
	local topResetTextVal = resetCfg.Text or "Reset"

	local TopResetBtn = bindTheme(create("TextButton", {
		Name = "TopResetButton",
		Text = "",
		AutoButtonColor = false,
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -134, 0.5, 0),
		Size = UDim2.fromOffset(28, 26),
		BorderSizePixel = 0,
		Visible = topResetEnabled,
		Parent = TopBar,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, 7) }),
	}), { BackgroundColor3 = "Element" })

	local topResetStroke = bindTheme(create("UIStroke", {
		Thickness = 1,
		Transparency = 0.45,
		Parent = TopResetBtn,
	}), { Color = "Border" })

	local topResetInner = create("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		Parent = TopResetBtn,
	}, {
		create("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 5),
		}),
	})

	local topResetIcon = create("ImageLabel", {
		BackgroundTransparency = 1,
		Size = UDim2.fromOffset(14, 14),
		ScaleType = Enum.ScaleType.Fit,
		ImageColor3 = Color3.fromRGB(255, 255, 255),
		LayoutOrder = 1,
		Parent = topResetInner,
	})

	local setTopResetIconRef = bindIcon(topResetIcon, resetCfg.Icon or "restart")

	local topResetLabel = bindTheme(create("TextLabel", {
		BackgroundTransparency = 1,
		Size = UDim2.new(0, 0, 0, 14),
		AutomaticSize = Enum.AutomaticSize.X,
		Font = Enum.Font.GothamMedium,
		Text = topResetTextVal,
		TextSize = 11,
		LayoutOrder = 2,
		Parent = topResetInner,
	}), { TextColor3 = "Text" })

	local function applyTopResetVisual(mode)
		topResetMode = normalizeResetMode(mode)
		if topResetMode == "Text" then
			topResetIcon.Visible = false
			topResetLabel.Visible = true
			TopResetBtn.Size = UDim2.fromOffset(math.max(54, #topResetLabel.Text * 7 + 18), 26)
		elseif topResetMode == "Both" then
			topResetIcon.Visible = topResetIcon.Image ~= ""
			topResetLabel.Visible = true
			TopResetBtn.Size = UDim2.fromOffset(math.max(72, #topResetLabel.Text * 7 + 34), 26)
		else
			topResetIcon.Visible = topResetIcon.Image ~= ""
			topResetLabel.Visible = false
			TopResetBtn.Size = UDim2.fromOffset(28, 26)
		end
	end

	applyTopResetVisual(topResetMode)

	table.insert(Window._resetControllers, {
		Sync = resetCfg.SyncStyle ~= false,
		SetMode = applyTopResetVisual,
	})

	TopResetBtn.MouseEnter:Connect(function()
		tween(TopResetBtn, 0.14, { BackgroundColor3 = Window.Theme.ElementHover })
		tween(topResetStroke, 0.14, { Color = Window.Theme.Accent, Transparency = 0.2 })
	end)
	TopResetBtn.MouseLeave:Connect(function()
		tween(TopResetBtn, 0.14, { BackgroundColor3 = Window.Theme.Element })
		tween(topResetStroke, 0.14, { Color = Window.Theme.Border, Transparency = 0.45 })
	end)
	TopResetBtn.MouseButton1Click:Connect(function()
		if topResetIcon.Visible then
			topResetIcon.Rotation = 0
			tween(topResetIcon, 0.42, { Rotation = -360 }, Enum.EasingStyle.Quint)
		end
		if type(topResetCallback) == "function" then
			task.spawn(topResetCallback)
		else
			Window:Notify({ Title = "Reset", Content = "Reset action triggered.", Type = "Info", Duration = 2 })
		end
	end)

	-- windows 11 vector window controls on right side of top bar
	local WinControls = create("Frame", {
		Name = "WinControls",
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, 0, 0, 0),
		Size = UDim2.fromOffset(126, topBarH - 1),
		BackgroundTransparency = 1,
		Parent = TopBar,
	}, {
		create("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Right,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 0),
		}),
	})

	local winMaxInner = nil
	local winMaxBack = nil

	local function toggleExpandWindow()
		if Window.IsDestroyed then
			return
		end
		Window.IsExpanded = not Window.IsExpanded
		local cam = workspace.CurrentCamera
		local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
		local targetSize = baseSize
		if Window.IsExpanded then
			local w = math.min(baseSize.X.Offset + 150, vp.X - 60)
			local h = math.min(baseSize.Y.Offset + 100, vp.Y - 60)
			targetSize = UDim2.fromOffset(w, h)
		end
		tween(MainContainer, 0.26, { Size = targetSize })
		if winMaxBack then
			winMaxBack.Visible = Window.IsExpanded
		end
		if winMaxInner then
			winMaxInner.Position = Window.IsExpanded and UDim2.new(0.5, -1, 0.5, 1) or UDim2.fromScale(0.5, 0.5)
			winMaxInner.Size = Window.IsExpanded and UDim2.fromOffset(8, 8) or UDim2.fromOffset(9, 9)
		end
	end

	local function makeWinButton(order, isClose, onClick)
		local btn = create("TextButton", {
			Text = "",
			AutoButtonColor = false,
			Size = UDim2.fromOffset(42, topBarH - 1),
			BackgroundColor3 = isClose and Color3.fromRGB(196, 43, 28) or Window.Theme.ElementHover,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			LayoutOrder = order,
			Parent = WinControls,
		})
		btn.MouseButton1Click:Connect(onClick)
		return btn
	end

	local winMinBtn = makeWinButton(1, false, function()
		Window:Toggle(false)
	end)
	local winMinGlyph = bindTheme(create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 1),
		Size = UDim2.fromOffset(10, 1.4),
		BorderSizePixel = 0,
		Parent = winMinBtn,
	}, {
		create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	}), { BackgroundColor3 = "SubText" })

	winMinBtn.MouseEnter:Connect(function()
		tween(winMinBtn, 0.14, { BackgroundColor3 = Window.Theme.ElementHover, BackgroundTransparency = 0.2 })
		tween(winMinGlyph, 0.14, { BackgroundColor3 = Window.Theme.Text })
	end)
	winMinBtn.MouseLeave:Connect(function()
		tween(winMinBtn, 0.14, { BackgroundTransparency = 1 })
		tween(winMinGlyph, 0.14, { BackgroundColor3 = Window.Theme.SubText })
	end)

	local winMaxBtn = makeWinButton(2, false, toggleExpandWindow)
	local winMaxHolder = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(12, 12),
		BackgroundTransparency = 1,
		Parent = winMaxBtn,
	})
	winMaxBack = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 1, 0.5, -1),
		Size = UDim2.fromOffset(8, 8),
		BackgroundTransparency = 1,
		Visible = false,
		Parent = winMaxHolder,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, 2) }),
	})
	local winMaxBackStroke = bindTheme(create("UIStroke", {
		Thickness = 1.2,
		Parent = winMaxBack,
	}), { Color = "SubText" })

	winMaxInner = bindTheme(create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(9, 9),
		ZIndex = 2,
		Parent = winMaxHolder,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, 2) }),
	}), { BackgroundColor3 = "Sidebar" })
	local winMaxStroke = bindTheme(create("UIStroke", {
		Thickness = 1.3,
		Parent = winMaxInner,
	}), { Color = "SubText" })

	winMaxBtn.MouseEnter:Connect(function()
		tween(winMaxBtn, 0.14, { BackgroundColor3 = Window.Theme.ElementHover, BackgroundTransparency = 0.2 })
		tween(winMaxStroke, 0.14, { Color = Window.Theme.Text })
		tween(winMaxBackStroke, 0.14, { Color = Window.Theme.Text })
	end)
	winMaxBtn.MouseLeave:Connect(function()
		tween(winMaxBtn, 0.14, { BackgroundTransparency = 1 })
		tween(winMaxStroke, 0.14, { Color = Window.Theme.SubText })
		tween(winMaxBackStroke, 0.14, { Color = Window.Theme.SubText })
	end)

	local winCloseBtn = makeWinButton(3, true, function()
		Window:Destroy()
	end)
	local _, winCloseLines = makeVectorClose(winCloseBtn, Window.Theme.SubText, 11, 1.4)
	for _, line in ipairs(winCloseLines) do
		bindTheme(line, { BackgroundColor3 = "SubText" })
	end

	winCloseBtn.MouseEnter:Connect(function()
		tween(winCloseBtn, 0.14, { BackgroundColor3 = Color3.fromRGB(196, 43, 28), BackgroundTransparency = 0 })
		for _, line in ipairs(winCloseLines) do
			tween(line, 0.14, { BackgroundColor3 = Color3.fromRGB(255, 255, 255) })
		end
	end)
	winCloseBtn.MouseLeave:Connect(function()
		tween(winCloseBtn, 0.14, { BackgroundTransparency = 1 })
		for _, line in ipairs(winCloseLines) do
			tween(line, 0.14, { BackgroundColor3 = Window.Theme.SubText })
		end
	end)

	-- macos traffic light controls on left side of top bar
	local MacControls = create("Frame", {
		Name = "MacControls",
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 14, 0.5, 0),
		Size = UDim2.fromOffset(58, 22),
		BackgroundTransparency = 1,
		Visible = false,
		Parent = TopBar,
	}, {
		create("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 8),
		}),
	})

	local macGlyphs = {}
	local function setMacHover(show)
		for _, g in ipairs(macGlyphs) do
			tween(g, 0.12, { BackgroundTransparency = show and 0.15 or 1 })
		end
	end

	local function makeMacDot(order, fillCol, strokeCol, onClick)
		local dot = create("TextButton", {
			Text = "",
			AutoButtonColor = false,
			Size = UDim2.fromOffset(12, 12),
			BackgroundColor3 = fillCol,
			BorderSizePixel = 0,
			LayoutOrder = order,
			Parent = MacControls,
		}, {
			create("UICorner", { CornerRadius = UDim.new(1, 0) }),
			create("UIStroke", { Color = strokeCol, Thickness = 1, Transparency = 0.45 }),
		})
		dot.MouseEnter:Connect(function()
			setMacHover(true)
		end)
		dot.MouseLeave:Connect(function()
			setMacHover(false)
		end)
		dot.MouseButton1Click:Connect(onClick)
		return dot
	end

	local macClose = makeMacDot(1, Color3.fromRGB(255, 95, 86), Color3.fromRGB(224, 68, 62), function()
		Window:Destroy()
	end)
	local _, macCloseLines = makeVectorClose(macClose, Color3.fromRGB(76, 8, 5), 6, 1.2)
	for _, l in ipairs(macCloseLines) do
		l.BackgroundTransparency = 1
		table.insert(macGlyphs, l)
	end

	local macMin = makeMacDot(2, Color3.fromRGB(255, 189, 46), Color3.fromRGB(222, 159, 30), function()
		Window:Toggle(false)
	end)
	local macMinLine = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(6, 1.2),
		BackgroundColor3 = Color3.fromRGB(110, 68, 6),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Parent = macMin,
	}, {
		create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})
	table.insert(macGlyphs, macMinLine)

	local macMax = makeMacDot(3, Color3.fromRGB(39, 201, 63), Color3.fromRGB(26, 170, 44), toggleExpandWindow)
	local macPlusH = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(6, 1.2),
		BackgroundColor3 = Color3.fromRGB(10, 74, 18),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Parent = macMax,
	}, {
		create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})
	local macPlusV = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(1.2, 6),
		BackgroundColor3 = Color3.fromRGB(10, 74, 18),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Parent = macMax,
	}, {
		create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})
	table.insert(macGlyphs, macPlusH)
	table.insert(macGlyphs, macPlusV)

	-- aligns brand and top reset button with the active tab panel corner without overlapping window controls
	local function updateTopBarLayout(instant)
		local isMac = (Window.ControlStyle == "macOS")
		local tabOnRight = (Window.TabPosition == "Right")
		local dur = instant and 0 or 0.22

		if tabOnRight then
			BrandHolder.AnchorPoint = Vector2.new(1, 0)
			BrandLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
			local brandX = isMac and -14 or -136
			tween(BrandHolder, dur, { Position = UDim2.new(1, brandX, 0, 0) })

			TopResetBtn.AnchorPoint = Vector2.new(0, 0.5)
			local resetX = isMac and 82 or 14
			tween(TopResetBtn, dur, { Position = UDim2.new(0, resetX, 0.5, 0) })
		else
			BrandHolder.AnchorPoint = Vector2.new(0, 0)
			BrandLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
			local brandX = isMac and 82 or 14
			tween(BrandHolder, dur, { Position = UDim2.new(0, brandX, 0, 0) })

			TopResetBtn.AnchorPoint = Vector2.new(1, 0.5)
			local resetX = isMac and -14 or -134
			tween(TopResetBtn, dur, { Position = UDim2.new(1, resetX, 0.5, 0) })
		end
	end

	function Window:SetResetButton(cfg)
		cfg = cfg or {}
		if cfg.Enabled ~= nil then
			topResetEnabled = cfg.Enabled == true
			TopResetBtn.Visible = topResetEnabled
		end
		if cfg.Callback ~= nil then
			topResetCallback = cfg.Callback
		end
		if cfg.Text ~= nil then
			topResetLabel.Text = tostring(cfg.Text)
		end
		if cfg.Icon ~= nil then
			setTopResetIconRef(cfg.Icon)
		end
		if cfg.Mode ~= nil then
			applyTopResetVisual(cfg.Mode)
		else
			applyTopResetVisual(topResetMode)
		end
		updateTopBarLayout(true)
	end

	function Window:SetResetStyle(mode)
		local normalized = normalizeResetMode(mode)
		self.ResetStyle = normalized
		for _, entry in ipairs(self._resetControllers) do
			if entry.Sync then
				entry.SetMode(normalized)
			end
		end
	end

	function Window:SetControlStyle(style, instant)
		local normalized = (string.lower(tostring(style or "")) == "macos") and "macOS" or "Windows 11"
		self.ControlStyle = normalized
		local isMac = (normalized == "macOS")
		WinControls.Visible = not isMac
		MacControls.Visible = isMac
		updateTopBarLayout(instant)
	end

	Window:SetControlStyle(initialControlStyle, true)

	local BodyFrame = create("Frame", {
		Name = "BodyFrame",
		Position = UDim2.fromOffset(0, topBarH),
		Size = UDim2.new(1, 0, 1, -topBarH),
		BackgroundTransparency = 1,
		Parent = MainCanvas,
	})

	local TabBar = bindTheme(create("Frame", {
		Name = "TabBar",
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Parent = BodyFrame,
	}), { BackgroundColor3 = "Sidebar" })

	local TabBarDivider = bindTheme(create("Frame", {
		Name = "TabBarDivider",
		BorderSizePixel = 0,
		ZIndex = 4,
		Parent = TabBar,
	}), { BackgroundColor3 = "Border" })

	local TabScroll = create("ScrollingFrame", {
		Name = "TabScroll",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 2,
		CanvasSize = UDim2.fromOffset(0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		Parent = TabBar,
	})

	local TabScrollPadding = create("UIPadding", {
		PaddingTop = UDim.new(0, 10),
		PaddingBottom = UDim.new(0, 10),
		PaddingLeft = UDim.new(0, 10),
		PaddingRight = UDim.new(0, 10),
		Parent = TabScroll,
	})

	local TabListLayout = create("UIListLayout", {
		FillDirection = Enum.FillDirection.Vertical,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 5),
		Parent = TabScroll,
	})

	local ProfileCard = nil
	local ProfileAvatar = nil
	local ProfileDisplay = nil
	local ProfileHandle = nil

	if showAvatar then
		ProfileCard = bindTheme(create("Frame", {
			Name = "ProfileCard",
			BorderSizePixel = 0,
			ClipsDescendants = true,
			Parent = TabBar,
		}, {
			create("UICorner", { CornerRadius = UDim.new(0, 9) }),
		}), { BackgroundColor3 = "Element" })

		bindTheme(create("UIStroke", {
			Thickness = 1,
			Transparency = 0.35,
			Parent = ProfileCard,
		}), { Color = "Border" })

		ProfileAvatar = bindTheme(create("ImageLabel", {
			Name = "Avatar",
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 8, 0.5, 0),
			Size = UDim2.fromOffset(30, 30),
			BackgroundTransparency = 0,
			Image = "",
			Parent = ProfileCard,
		}, {
			create("UICorner", { CornerRadius = UDim.new(1, 0) }),
		}), { BackgroundColor3 = "Surface" })

		bindTheme(create("UIStroke", {
			Thickness = 1.4,
			Transparency = 0.25,
			Parent = ProfileAvatar,
		}), { Color = "Accent" })

		bindTheme(create("Frame", {
			Name = "OnlineDot",
			AnchorPoint = Vector2.new(1, 1),
			Position = UDim2.new(1, 1, 1, 1),
			Size = UDim2.fromOffset(8, 8),
			BorderSizePixel = 0,
			Parent = ProfileAvatar,
		}, {
			create("UICorner", { CornerRadius = UDim.new(1, 0) }),
		}), { BackgroundColor3 = "Success" })

		ProfileDisplay = bindTheme(create("TextLabel", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(46, 8),
			Size = UDim2.new(1, -54, 0, 15),
			Font = Enum.Font.GothamBold,
			Text = LocalPlayer and LocalPlayer.DisplayName or "Player",
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Parent = ProfileCard,
		}), { TextColor3 = "Text" })

		ProfileHandle = bindTheme(create("TextLabel", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(46, 23),
			Size = UDim2.new(1, -54, 0, 14),
			Font = Enum.Font.Gotham,
			Text = "@" .. (LocalPlayer and LocalPlayer.Name or "user"),
			TextSize = 10,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Parent = ProfileCard,
		}), { TextColor3 = "SubText" })

		task.spawn(function()
			if not LocalPlayer then
				return
			end
			local ok, thumb = pcall(
				Players.GetUserThumbnailAsync,
				Players,
				LocalPlayer.UserId,
				Enum.ThumbnailType.HeadShot,
				Enum.ThumbnailSize.Size100x100
			)
			if ok and thumb and ProfileAvatar and ProfileAvatar.Parent then
				ProfileAvatar.Image = thumb
			end
		end)
	end

	local ContentArea = create("Frame", {
		Name = "ContentArea",
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Parent = BodyFrame,
	})

	-- smooth exponential drag physics plus scale and glow feedback
	local isDragging = false
	local dragOffset = Vector2.new(0, 0)
	local targetPos = Vector2.new(MainContainer.Position.X.Offset, MainContainer.Position.Y.Offset)
	local currentPos = targetPos

	local function setDragVisuals(active)
		if not Window.IsOpen then
			return
		end
		if active then
			tween(MainScale, 0.24, { Scale = 1.028 }, Enum.EasingStyle.Quint)
			tween(GlowOuter, 0.26, { BackgroundTransparency = 0.87 })
			tween(GlowMid, 0.24, { BackgroundTransparency = 0.77 })
			tween(GlowInner, 0.22, { BackgroundTransparency = 0.58 })
			tween(MainStroke, 0.22, {
				Color = Window.Theme.Accent,
				Thickness = 2.2,
				Transparency = 0.05,
			})
		else
			tween(MainScale, 0.28, { Scale = 1 }, Enum.EasingStyle.Back)
			tween(GlowOuter, 0.3, { BackgroundTransparency = 1 })
			tween(GlowMid, 0.28, { BackgroundTransparency = 1 })
			tween(GlowInner, 0.26, { BackgroundTransparency = 0.94 })
			tween(MainStroke, 0.26, {
				Color = Window.Theme.Border,
				Thickness = 1.2,
				Transparency = 0.12,
			})
		end
	end

	connect(TopBar.InputBegan, function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			isDragging = true
			local ptr = getPointerPosition(input)
			dragOffset = targetPos - ptr
			setDragVisuals(true)
		end
	end)

	connect(UserInputService.InputChanged, function(input)
		if isDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local ptr = getPointerPosition(input)
			local nextPos = ptr + dragOffset
			local cam = workspace.CurrentCamera
			if cam then
				local vp = cam.ViewportSize
				local halfW = MainContainer.AbsoluteSize.X * 0.5
				local halfH = MainContainer.AbsoluteSize.Y * 0.5
				nextPos = Vector2.new(
					math.clamp(nextPos.X, halfW - 120, vp.X - halfW + 120),
					math.clamp(nextPos.Y, halfH - 20, vp.Y - halfH + 120)
				)
			end
			targetPos = nextPos
		end
	end)

	connect(UserInputService.InputEnded, function(input)
		if isDragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
			isDragging = false
			setDragVisuals(false)
		end
	end)

	connect(RunService.RenderStepped, function(dt)
		if Window.IsDestroyed or not MainContainer.Visible then
			return
		end
		local alpha = 1 - math.exp(-20 * math.min(dt, 0.05))
		currentPos = currentPos:Lerp(targetPos, alpha)
		MainContainer.Position = UDim2.fromOffset(currentPos.X, currentPos.Y)
	end)

	local function updateTabButtonLayout(tab, isHorizontal)
		local active = (tab == Window._activeTab)
		if isHorizontal then
			tab._button.AutomaticSize = Enum.AutomaticSize.X
			tab._button.Size = UDim2.new(0, 0, 0, 34)
			tab._inner.AutomaticSize = Enum.AutomaticSize.X
			tab._inner.Position = UDim2.fromOffset(0, 0)
			tab._inner.Size = UDim2.new(0, 0, 1, 0)
			tab._innerPad.PaddingLeft = UDim.new(0, 12)
			tab._innerPad.PaddingRight = UDim.new(0, 14)
			tab._indicator.AnchorPoint = Vector2.new(0.5, 1)
			tab._indicator.Position = UDim2.new(0.5, 0, 1, -2)
			tab._indicator.Size = active and UDim2.new(0.55, 0, 0, 2.5) or UDim2.new(0, 0, 0, 2.5)
		else
			tab._button.AutomaticSize = Enum.AutomaticSize.None
			tab._button.Size = UDim2.new(1, 0, 0, 36)
			tab._inner.AutomaticSize = Enum.AutomaticSize.None
			tab._inner.Position = UDim2.fromOffset(0, 0)
			tab._inner.Size = UDim2.fromScale(1, 1)
			tab._innerPad.PaddingLeft = UDim.new(0, 14)
			tab._innerPad.PaddingRight = UDim.new(0, 10)
			tab._indicator.AnchorPoint = Vector2.new(0, 0.5)
			tab._indicator.Position = UDim2.new(0, 4, 0.5, 0)
			tab._indicator.Size = active and UDim2.fromOffset(3, 18) or UDim2.fromOffset(3, 0)
		end
	end

	function Window:SetTabPosition(pos, instant)
		if pos ~= "Left" and pos ~= "Right" and pos ~= "Top" and pos ~= "Bottom" then
			pos = "Left"
		end
		self.TabPosition = pos
		local dur = instant and 0 or 0.26
		local isHorizontal = (pos == "Top" or pos == "Bottom")
		local sidebarW = 180
		local barH = 50

		TabListLayout.FillDirection = isHorizontal and Enum.FillDirection.Horizontal or Enum.FillDirection.Vertical
		TabListLayout.VerticalAlignment = isHorizontal and Enum.VerticalAlignment.Center or Enum.VerticalAlignment.Top
		TabScroll.AutomaticCanvasSize = isHorizontal and Enum.AutomaticSize.X or Enum.AutomaticSize.Y
		TabScroll.ScrollingDirection = isHorizontal and Enum.ScrollingDirection.X or Enum.ScrollingDirection.Y
		TabScrollPadding.PaddingTop = UDim.new(0, isHorizontal and 0 or 10)
		TabScrollPadding.PaddingBottom = UDim.new(0, isHorizontal and 0 or 10)

		if pos == "Left" then
			tween(TabBar, dur, { Position = UDim2.fromOffset(0, 0), Size = UDim2.new(0, sidebarW, 1, 0) })
			tween(ContentArea, dur, { Position = UDim2.fromOffset(sidebarW, 0), Size = UDim2.new(1, -sidebarW, 1, 0) })
			TabBarDivider.AnchorPoint = Vector2.new(1, 0)
			TabBarDivider.Position = UDim2.new(1, 0, 0, 0)
			TabBarDivider.Size = UDim2.new(0, 1, 1, 0)
		elseif pos == "Right" then
			tween(TabBar, dur, { Position = UDim2.new(1, -sidebarW, 0, 0), Size = UDim2.new(0, sidebarW, 1, 0) })
			tween(ContentArea, dur, { Position = UDim2.fromOffset(0, 0), Size = UDim2.new(1, -sidebarW, 1, 0) })
			TabBarDivider.AnchorPoint = Vector2.new(0, 0)
			TabBarDivider.Position = UDim2.new(0, 0, 0, 0)
			TabBarDivider.Size = UDim2.new(0, 1, 1, 0)
		elseif pos == "Top" then
			tween(TabBar, dur, { Position = UDim2.fromOffset(0, 0), Size = UDim2.new(1, 0, 0, barH) })
			tween(ContentArea, dur, { Position = UDim2.fromOffset(0, barH), Size = UDim2.new(1, 0, 1, -barH) })
			TabBarDivider.AnchorPoint = Vector2.new(0, 1)
			TabBarDivider.Position = UDim2.new(0, 0, 1, 0)
			TabBarDivider.Size = UDim2.new(1, 0, 0, 1)
		elseif pos == "Bottom" then
			tween(TabBar, dur, { Position = UDim2.new(0, 0, 1, -barH), Size = UDim2.new(1, 0, 0, barH) })
			tween(ContentArea, dur, { Position = UDim2.fromOffset(0, 0), Size = UDim2.new(1, 0, 1, -barH) })
			TabBarDivider.AnchorPoint = Vector2.new(0, 0)
			TabBarDivider.Position = UDim2.new(0, 0, 0, 0)
			TabBarDivider.Size = UDim2.new(1, 0, 0, 1)
		end

		if ProfileCard then
			if isHorizontal then
				ProfileCard.AnchorPoint = Vector2.new(1, 0.5)
				ProfileCard.Position = UDim2.new(1, -10, 0.5, 0)
				ProfileCard.Size = UDim2.fromOffset(148, 34)
				ProfileAvatar.Size = UDim2.fromOffset(24, 24)
				ProfileAvatar.Position = UDim2.new(0, 6, 0.5, 0)
				ProfileDisplay.Position = UDim2.fromOffset(36, 0)
				ProfileDisplay.Size = UDim2.new(1, -42, 1, 0)
				ProfileHandle.Visible = false
				TabScroll.Position = UDim2.fromOffset(0, 0)
				TabScroll.Size = UDim2.new(1, -162, 1, 0)
			else
				ProfileCard.AnchorPoint = Vector2.new(0.5, 1)
				ProfileCard.Position = UDim2.new(0.5, 0, 1, -10)
				ProfileCard.Size = UDim2.new(1, -20, 0, 46)
				ProfileAvatar.Size = UDim2.fromOffset(30, 30)
				ProfileAvatar.Position = UDim2.new(0, 8, 0.5, 0)
				ProfileDisplay.Position = UDim2.fromOffset(46, 8)
				ProfileDisplay.Size = UDim2.new(1, -54, 0, 15)
				ProfileHandle.Visible = true
				TabScroll.Position = UDim2.fromOffset(0, 0)
				TabScroll.Size = UDim2.new(1, 0, 1, -66)
			end
		else
			TabScroll.Position = UDim2.fromOffset(0, 0)
			TabScroll.Size = UDim2.fromScale(1, 1)
		end

		for _, tab in ipairs(self.Tabs) do
			updateTabButtonLayout(tab, isHorizontal)
		end

		updateTopBarLayout(instant)
	end

	Window:SetTabPosition(initialTabPos, true)

	function Window:SetTheme(themeOrName)
		local resolved, name = resolveTheme(themeOrName)
		self.Theme = resolved
		self.ThemeName = name

		for i = #self._themeBindings, 1, -1 do
			local entry = self._themeBindings[i]
			if not entry.Instance or not entry.Instance.Parent then
				table.remove(self._themeBindings, i)
			else
				local goal = {}
				for prop, key in pairs(entry.Map) do
					if resolved[key] ~= nil then
						goal[prop] = resolved[key]
					end
				end
				tween(entry.Instance, 0.24, goal)
			end
		end

		for i = #self._iconBindings, 1, -1 do
			local entry = self._iconBindings[i]
			if not entry.Image or not entry.Image.Parent then
				table.remove(self._iconBindings, i)
			else
				local imgId = Nexora:ResolveIcon(entry.Ref, resolved)
				local hasImg = imgId ~= ""
				entry.Image.Image = imgId
				entry.Image.Visible = hasImg
				if entry.OnUpdate then
					entry.OnUpdate(hasImg, imgId)
				end
			end
		end

		for _, fn in ipairs(self._themeListeners) do
			task.spawn(fn, resolved)
		end
	end

	function Window:Toggle(state)
		if self.IsDestroyed or not self.IsUnlocked then
			return
		end
		local nextState = state
		if nextState == nil then
			nextState = not self.IsOpen
		end
		self.IsOpen = nextState

		if nextState then
			MainContainer.Visible = true
			MainScale.Scale = 0.92
			MainCanvas.GroupTransparency = 1
			tween(MainScale, 0.28, { Scale = 1 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
			tween(MainCanvas, 0.22, { GroupTransparency = 0 })
			tween(GlowInner, 0.25, { BackgroundTransparency = 0.94 })
		else
			isDragging = false
			tween(MainScale, 0.2, { Scale = 0.92 }, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
			tween(GlowOuter, 0.18, { BackgroundTransparency = 1 })
			tween(GlowMid, 0.18, { BackgroundTransparency = 1 })
			tween(GlowInner, 0.18, { BackgroundTransparency = 1 })
			local fade = tween(MainCanvas, 0.2, { GroupTransparency = 1 })
			fade.Completed:Connect(function()
				if not self.IsOpen and MainContainer.Parent then
					MainContainer.Visible = false
				end
			end)
		end
	end

	connect(UserInputService.InputBegan, function(input, gameProcessed)
		if Window.IsDestroyed or Window._listeningKeybind then
			return
		end
		if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == Window.ToggleKey then
			Window:Toggle()
			return
		end
		if gameProcessed then
			return
		end
		for _, kb in ipairs(Window._activeKeybinds) do
			if kb.Key ~= Enum.KeyCode.Unknown and input.KeyCode == kb.Key then
				kb.TriggerBegin()
			end
		end
	end)

	connect(UserInputService.InputEnded, function(input)
		if Window.IsDestroyed then
			return
		end
		for _, kb in ipairs(Window._activeKeybinds) do
			if kb.Key ~= Enum.KeyCode.Unknown and input.KeyCode == kb.Key then
				kb.TriggerEnd()
			end
		end
	end)

	local function getConfigPath(name)
		local safe = tostring(name or "default"):gsub("[^%w%-%_ ]", "")
		if safe == "" then
			safe = "default"
		end
		if not safe:match("%.json$") then
			safe = safe .. ".json"
		end
		return Window.ConfigFolder .. "/" .. safe
	end

	function Window:SaveConfig(name)
		ensureFolder(self.ConfigFolder)
		local payload = {
			__meta = {
				version = Nexora.Version,
				theme = self.ThemeName,
				tabPosition = self.TabPosition,
				controlStyle = self.ControlStyle,
				resetStyle = self.ResetStyle,
			},
			flags = {},
		}
		for flagName, ctrl in pairs(self.Flags) do
			if ctrl and type(ctrl.Get) == "function" then
				payload.flags[flagName] = serializeValue(ctrl:Get())
			end
		end
		local okEncode, json = pcall(HttpService.JSONEncode, HttpService, payload)
		if not okEncode then
			self:Notify({ Title = "Config Error", Content = "Failed to encode JSON.", Type = "Error" })
			return false
		end
		local okWrite, err = safeWriteFile(getConfigPath(name), json)
		if okWrite then
			self:Notify({ Title = "Config Saved", Content = "Saved profile: " .. tostring(name), Type = "Success" })
			return true
		end
		self:Notify({ Title = "Config Error", Content = tostring(err or "Write failed"), Type = "Error" })
		return false
	end

	function Window:LoadConfig(name)
		local raw, err = safeReadFile(getConfigPath(name))
		if not raw then
			self:Notify({ Title = "Config Error", Content = tostring(err or "File not found"), Type = "Error" })
			return false
		end
		local okDecode, data = pcall(HttpService.JSONDecode, HttpService, raw)
		if not okDecode or type(data) ~= "table" then
			self:Notify({ Title = "Config Error", Content = "Invalid JSON format.", Type = "Error" })
			return false
		end
		if type(data.__meta) == "table" then
			if data.__meta.theme and Nexora.Themes[data.__meta.theme] then
				self:SetTheme(data.__meta.theme)
			end
			if data.__meta.tabPosition then
				self:SetTabPosition(data.__meta.tabPosition)
			end
			if data.__meta.controlStyle then
				self:SetControlStyle(data.__meta.controlStyle)
			end
			if data.__meta.resetStyle then
				self:SetResetStyle(data.__meta.resetStyle)
			end
		end
		local flagsData = data.flags or data
		for flagName, val in pairs(flagsData) do
			local ctrl = self.Flags[flagName]
			if ctrl and type(ctrl.Set) == "function" then
				pcall(ctrl.Set, ctrl, deserializeValue(val))
			end
		end
		self:Notify({ Title = "Config Loaded", Content = "Loaded profile: " .. tostring(name), Type = "Success" })
		return true
	end

	function Window:DeleteConfig(name)
		if not fs.delfile then
			self:Notify({ Title = "Config Error", Content = "Delete API unavailable.", Type = "Error" })
			return false
		end
		local path = getConfigPath(name)
		if fs.isfile and not fs.isfile(path) then
			self:Notify({ Title = "Config Error", Content = "Profile not found.", Type = "Warning" })
			return false
		end
		local ok = pcall(fs.delfile, path)
		if ok then
			self:Notify({ Title = "Config Deleted", Content = "Removed profile: " .. tostring(name), Type = "Warning" })
			return true
		end
		return false
	end

	function Window:ListConfigs()
		local results = {}
		if not fs.listfiles or not ensureFolder(self.ConfigFolder) then
			return results
		end
		local ok, files = pcall(fs.listfiles, self.ConfigFolder)
		if not ok or type(files) ~= "table" then
			return results
		end
		for _, fullPath in ipairs(files) do
			local name = tostring(fullPath):match("([^/\\]+)%.json$")
			if name then
				table.insert(results, name)
			end
		end
		table.sort(results)
		return results
	end

	function Window:Destroy()
		if self.IsDestroyed then
			return
		end
		self.IsDestroyed = true
		for _, conn in ipairs(self._connections) do
			pcall(function()
				conn:Disconnect()
			end)
		end
		table.clear(self._connections)
		if ScreenGui and ScreenGui.Parent then
			ScreenGui:Destroy()
		end
	end

	function Window:SelectTab(targetTab)
		if self._activeTab == targetTab then
			return
		end
		local isHorizontal = (self.TabPosition == "Top" or self.TabPosition == "Bottom")

		for _, tab in ipairs(self.Tabs) do
			local active = (tab == targetTab)
			if active then
				tab._page.Visible = true
				tab._page.Position = UDim2.fromOffset(0, 10)
				tween(tab._page, 0.22, { Position = UDim2.fromOffset(0, 0) })
				tween(tab._button, 0.2, { BackgroundColor3 = self.Theme.Element, BackgroundTransparency = 0 })
				tween(tab._stroke, 0.2, { Transparency = 0.35 })
				tween(tab._label, 0.2, { TextColor3 = self.Theme.Text })
				tween(tab._icon, 0.2, { ImageTransparency = 0 })
				tween(tab._iconDot, 0.2, { BackgroundColor3 = self.Theme.Accent, BackgroundTransparency = 0.1 })
				if isHorizontal then
					tween(tab._indicator, 0.24, { Size = UDim2.new(0.55, 0, 0, 2.5) })
				else
					tween(tab._indicator, 0.24, { Size = UDim2.fromOffset(3, 18) })
				end
			else
				tab._page.Visible = false
				tween(tab._button, 0.2, { BackgroundColor3 = self.Theme.Sidebar, BackgroundTransparency = 1 })
				tween(tab._stroke, 0.2, { Transparency = 1 })
				tween(tab._label, 0.2, { TextColor3 = self.Theme.SubText })
				tween(tab._icon, 0.2, { ImageTransparency = 0.35 })
				tween(tab._iconDot, 0.2, { BackgroundColor3 = self.Theme.SubText, BackgroundTransparency = 0.55 })
				if isHorizontal then
					tween(tab._indicator, 0.18, { Size = UDim2.new(0, 0, 0, 2.5) })
				else
					tween(tab._indicator, 0.18, { Size = UDim2.fromOffset(3, 0) })
				end
			end
		end

		self._activeTab = targetTab
	end

	onThemeChange(function(theme)
		for _, tab in ipairs(Window.Tabs) do
			local active = (tab == Window._activeTab)
			tween(tab._button, 0.2, {
				BackgroundColor3 = active and theme.Element or theme.Sidebar,
			})
			tween(tab._stroke, 0.2, { Color = theme.Border })
			tween(tab._label, 0.2, {
				TextColor3 = active and theme.Text or theme.SubText,
			})
			tween(tab._iconDot, 0.2, {
				BackgroundColor3 = active and theme.Accent or theme.SubText,
			})
		end
	end)

	function Window:AddTab(cfg)
		cfg = cfg or {}
		local tabName = cfg.Name or ("Tab " .. tostring(#self.Tabs + 1))
		local tabIcon = cfg.Icon or ""

		local Tab = {}

		local tabBtn = create("TextButton", {
			Name = "Tab_" .. tabName,
			Text = "",
			AutoButtonColor = false,
			BackgroundColor3 = self.Theme.Sidebar,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 0, 36),
			LayoutOrder = #self.Tabs + 1,
			Parent = TabScroll,
		}, {
			create("UICorner", { CornerRadius = UDim.new(0, 8) }),
		})

		local tabStroke = create("UIStroke", {
			Color = self.Theme.Border,
			Thickness = 1,
			Transparency = 1,
			Parent = tabBtn,
		})

		local indicator = bindTheme(create("Frame", {
			Name = "Indicator",
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 4, 0.5, 0),
			Size = UDim2.fromOffset(3, 0),
			BorderSizePixel = 0,
			ZIndex = 3,
			Parent = tabBtn,
		}, {
			create("UICorner", { CornerRadius = UDim.new(1, 0) }),
		}), { BackgroundColor3 = "Accent" })

		local inner = create("Frame", {
			Name = "Inner",
			BackgroundTransparency = 1,
			Size = UDim2.fromScale(1, 1),
			Parent = tabBtn,
		}, {
			create("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				SortOrder = Enum.SortOrder.LayoutOrder,
				Padding = UDim.new(0, 10),
			}),
		})

		local innerPad = create("UIPadding", {
			PaddingLeft = UDim.new(0, 14),
			PaddingRight = UDim.new(0, 10),
			Parent = inner,
		})

		local iconSlot = create("Frame", {
			Name = "IconSlot",
			BackgroundTransparency = 1,
			Size = UDim2.fromOffset(18, 18),
			LayoutOrder = 1,
			Parent = inner,
		})

		local iconLabel = create("ImageLabel", {
			Name = "Icon",
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(16, 16),
			BackgroundTransparency = 1,
			ScaleType = Enum.ScaleType.Fit,
			ImageColor3 = Color3.fromRGB(255, 255, 255),
			ImageTransparency = 0.35,
			Visible = false,
			Parent = iconSlot,
		})

		local iconDot = create("Frame", {
			Name = "PlaceholderDot",
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(5, 5),
			BackgroundColor3 = self.Theme.SubText,
			BackgroundTransparency = 0.55,
			BorderSizePixel = 0,
			Visible = true,
			Parent = iconSlot,
		}, {
			create("UICorner", { CornerRadius = UDim.new(1, 0) }),
		})

		local setTabIconRef = bindIcon(iconLabel, tabIcon, function(hasImg)
			iconDot.Visible = not hasImg
		end)

		local textLabel = create("TextLabel", {
			BackgroundTransparency = 1,
			Size = UDim2.new(0, 0, 0, 18),
			AutomaticSize = Enum.AutomaticSize.X,
			Font = Enum.Font.GothamMedium,
			Text = tabName,
			TextColor3 = self.Theme.SubText,
			TextSize = 13,
			TextXAlignment = Enum.TextXAlignment.Left,
			LayoutOrder = 2,
			Parent = inner,
		})

		local page = create("ScrollingFrame", {
			Name = "Page_" .. tabName,
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ScrollBarThickness = 3,
			CanvasSize = UDim2.fromOffset(0, 0),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			Visible = false,
			Parent = ContentArea,
		}, {
			create("UIPadding", {
				PaddingTop = UDim.new(0, 14),
				PaddingBottom = UDim.new(0, 16),
				PaddingLeft = UDim.new(0, 14),
				PaddingRight = UDim.new(0, 14),
			}),
			create("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
				Padding = UDim.new(0, 12),
			}),
		})
		bindTheme(page, { ScrollBarImageColor3 = "Border" })

		Tab._button = tabBtn
		Tab._stroke = tabStroke
		Tab._inner = inner
		Tab._innerPad = innerPad
		Tab._indicator = indicator
		Tab._icon = iconLabel
		Tab._iconDot = iconDot
		Tab._label = textLabel
		Tab._page = page

		function Tab:SetIcon(iconRef)
			setTabIconRef(iconRef)
		end

		tabBtn.MouseEnter:Connect(function()
			if Window._activeTab ~= Tab then
				tween(tabBtn, 0.16, { BackgroundColor3 = Window.Theme.ElementHover, BackgroundTransparency = 0.45 })
				tween(textLabel, 0.16, { TextColor3 = Window.Theme.Text })
				tween(iconLabel, 0.16, { ImageTransparency = 0.1 })
			end
		end)

		tabBtn.MouseLeave:Connect(function()
			if Window._activeTab ~= Tab then
				tween(tabBtn, 0.16, { BackgroundColor3 = Window.Theme.Sidebar, BackgroundTransparency = 1 })
				tween(textLabel, 0.16, { TextColor3 = Window.Theme.SubText })
				tween(iconLabel, 0.16, { ImageTransparency = 0.35 })
			end
		end)

		tabBtn.MouseButton1Click:Connect(function()
			Window:SelectTab(Tab)
		end)

		table.insert(self.Tabs, Tab)
		updateTabButtonLayout(Tab, self.TabPosition == "Top" or self.TabPosition == "Bottom")

		if #self.Tabs == 1 then
			self:SelectTab(Tab)
		end

		local sectionCount = 0

		function Tab:AddSection(sCfg)
			sCfg = sCfg or {}
			local secName = sCfg.Name or "Section"
			local secIcon = sCfg.Icon or ""
			local collapsible = sCfg.Collapsible ~= false
			local isOpen = sCfg.DefaultOpen ~= false

			sectionCount += 1
			local headerH = 40

			local secFrame = bindTheme(create("Frame", {
				Name = "Section_" .. secName,
				Size = UDim2.new(1, 0, 0, headerH),
				BorderSizePixel = 0,
				ClipsDescendants = true,
				LayoutOrder = sectionCount,
				Parent = page,
			}, {
				create("UICorner", { CornerRadius = UDim.new(0, 10) }),
			}), { BackgroundColor3 = "Surface" })

			bindTheme(create("UIStroke", {
				Thickness = 1,
				Transparency = 0.3,
				Parent = secFrame,
			}), { Color = "Border" })

			local headerBtn = create("TextButton", {
				Name = "Header",
				Text = "",
				AutoButtonColor = false,
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, headerH),
				Parent = secFrame,
			})

			local headerLeft = create("Frame", {
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(12, 0),
				Size = UDim2.new(1, -46, 1, 0),
				Parent = headerBtn,
			}, {
				create("UIListLayout", {
					FillDirection = Enum.FillDirection.Horizontal,
					VerticalAlignment = Enum.VerticalAlignment.Center,
					SortOrder = Enum.SortOrder.LayoutOrder,
					Padding = UDim.new(0, 9),
				}),
			})

			-- section icon sits in its own badge container inside the category header
			local secIconBox = bindTheme(create("Frame", {
				Name = "SecIconBox",
				Size = UDim2.fromOffset(24, 24),
				BorderSizePixel = 0,
				Visible = false,
				LayoutOrder = 1,
				Parent = headerLeft,
			}, {
				create("UICorner", { CornerRadius = UDim.new(0, 6) }),
			}), { BackgroundColor3 = "Element" })

			bindTheme(create("UIStroke", {
				Thickness = 1,
				Transparency = 0.45,
				Parent = secIconBox,
			}), { Color = "Border" })

			local secIconImg = create("ImageLabel", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(0.5, 0.5),
				Size = UDim2.fromOffset(15, 15),
				BackgroundTransparency = 1,
				ScaleType = Enum.ScaleType.Fit,
				ImageColor3 = Color3.fromRGB(255, 255, 255),
				Parent = secIconBox,
			})

			local secDot = bindTheme(create("Frame", {
				Size = UDim2.fromOffset(6, 6),
				BorderSizePixel = 0,
				LayoutOrder = 1,
				Parent = headerLeft,
			}, {
				create("UICorner", { CornerRadius = UDim.new(1, 0) }),
			}), { BackgroundColor3 = "Accent" })

			local setSecIconRef = bindIcon(secIconImg, secIcon, function(hasImg)
				secIconBox.Visible = hasImg
				secDot.Visible = not hasImg
			end)

			bindTheme(create("TextLabel", {
				BackgroundTransparency = 1,
				Size = UDim2.new(0, 0, 0, 18),
				AutomaticSize = Enum.AutomaticSize.X,
				Font = Enum.Font.GothamBold,
				Text = secName,
				TextSize = 13,
				TextXAlignment = Enum.TextXAlignment.Left,
				LayoutOrder = 2,
				Parent = headerLeft,
			}), { TextColor3 = "Text" })

			local chevron = nil
			if collapsible then
				local chevLines
				chevron, chevLines = makeVectorChevron(headerBtn, Window.Theme.SubText, 14, isOpen and 0 or -90)
				for _, line in ipairs(chevLines) do
					bindTheme(line, { BackgroundColor3 = "SubText" })
				end
			end

			local secDivider = bindTheme(create("Frame", {
				Position = UDim2.fromOffset(10, headerH - 1),
				Size = UDim2.new(1, -20, 0, 1),
				BorderSizePixel = 0,
				BackgroundTransparency = isOpen and 0.45 or 1,
				Parent = secFrame,
			}), { BackgroundColor3 = "Border" })

			local itemHolder = create("Frame", {
				Name = "Items",
				Position = UDim2.fromOffset(0, headerH),
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundTransparency = 1,
				Parent = secFrame,
			}, {
				create("UIPadding", {
					PaddingTop = UDim.new(0, 8),
					PaddingBottom = UDim.new(0, 10),
					PaddingLeft = UDim.new(0, 10),
					PaddingRight = UDim.new(0, 10),
				}),
			})

			local itemLayout = create("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
				Padding = UDim.new(0, 7),
				Parent = itemHolder,
			})

			local function syncSectionHeight(instant)
				local targetH = isOpen and (headerH + itemLayout.AbsoluteContentSize.Y + 18) or headerH
				if instant then
					secFrame.Size = UDim2.new(1, 0, 0, targetH)
				else
					tween(secFrame, 0.24, { Size = UDim2.new(1, 0, 0, targetH) })
				end
			end

			itemLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
				if isOpen then
					syncSectionHeight(true)
				end
			end)

			local Section = {}

			function Section:SetIcon(iconRef)
				setSecIconRef(iconRef)
			end

			function Section:SetOpen(openState)
				if not collapsible then
					return
				end
				isOpen = openState == true
				syncSectionHeight(false)
				tween(secDivider, 0.2, { BackgroundTransparency = isOpen and 0.45 or 1 })
				if chevron then
					tween(chevron, 0.22, { Rotation = isOpen and 0 or -90 })
				end
			end

			if collapsible then
				headerBtn.MouseButton1Click:Connect(function()
					Section:SetOpen(not isOpen)
				end)
			end

			local itemOrder = 0
			local function nextOrder()
				itemOrder += 1
				return itemOrder
			end

			local function attachRowIcon(parent, iconRef, posYScale, posYOffset)
				if not iconRef or iconRef == "" then
					return false, nil
				end
				local img = create("ImageLabel", {
					Name = "ItemIcon",
					AnchorPoint = Vector2.new(0, posYScale or 0.5),
					Position = UDim2.new(0, 11, posYScale or 0.5, posYOffset or 0),
					Size = UDim2.fromOffset(16, 16),
					BackgroundTransparency = 1,
					ScaleType = Enum.ScaleType.Fit,
					ImageColor3 = Color3.fromRGB(255, 255, 255),
					Parent = parent,
				})
				local setRef = bindIcon(img, iconRef)
				return img.Visible, setRef
			end

			function Section:AddDivider()
				bindTheme(create("Frame", {
					Size = UDim2.new(1, 0, 0, 1),
					BorderSizePixel = 0,
					BackgroundTransparency = 0.4,
					LayoutOrder = nextOrder(),
					Parent = itemHolder,
				}), { BackgroundColor3 = "Border" })
			end

			function Section:AddLabel(textOrCfg, iconArg)
				local textVal = ""
				local iconRef = iconArg
				if type(textOrCfg) == "table" then
					textVal = tostring(textOrCfg.Text or textOrCfg.Name or "")
					iconRef = textOrCfg.Icon
				else
					textVal = tostring(textOrCfg or "")
				end

				local row = create("Frame", {
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 0, 20),
					LayoutOrder = nextOrder(),
					Parent = itemHolder,
				})

				local hasIcon = attachRowIcon(row, iconRef, 0.5, 0)
				local textX = hasIcon and 32 or 2

				local lbl = bindTheme(create("TextLabel", {
					BackgroundTransparency = 1,
					Position = UDim2.fromOffset(textX, 0),
					Size = UDim2.new(1, -textX, 1, 0),
					Font = Enum.Font.Gotham,
					Text = textVal,
					TextSize = 12,
					TextXAlignment = Enum.TextXAlignment.Left,
					Parent = row,
				}), { TextColor3 = "SubText" })

				return {
					Set = function(_, newText)
						lbl.Text = tostring(newText or "")
					end,
				}
			end

			function Section:AddParagraph(pCfg)
				pCfg = pCfg or {}
				local box = bindTheme(create("Frame", {
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					BorderSizePixel = 0,
					LayoutOrder = nextOrder(),
					Parent = itemHolder,
				}, {
					create("UICorner", { CornerRadius = UDim.new(0, 8) }),
					create("UIPadding", {
						PaddingTop = UDim.new(0, 9),
						PaddingBottom = UDim.new(0, 9),
						PaddingLeft = UDim.new(0, 12),
						PaddingRight = UDim.new(0, 12),
					}),
					create("UIListLayout", {
						SortOrder = Enum.SortOrder.LayoutOrder,
						Padding = UDim.new(0, 4),
					}),
				}), { BackgroundColor3 = "Element" })

				bindTheme(create("UIStroke", {
					Thickness = 1,
					Transparency = 0.55,
					Parent = box,
				}), { Color = "Border" })

				local titleRow = create("Frame", {
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 0, 18),
					LayoutOrder = 1,
					Parent = box,
				}, {
					create("UIListLayout", {
						FillDirection = Enum.FillDirection.Horizontal,
						VerticalAlignment = Enum.VerticalAlignment.Center,
						SortOrder = Enum.SortOrder.LayoutOrder,
						Padding = UDim.new(0, 7),
					}),
				})

				if pCfg.Icon and pCfg.Icon ~= "" then
					local pIcon = create("ImageLabel", {
						BackgroundTransparency = 1,
						Size = UDim2.fromOffset(15, 15),
						ScaleType = Enum.ScaleType.Fit,
						ImageColor3 = Color3.fromRGB(255, 255, 255),
						LayoutOrder = 1,
						Parent = titleRow,
					})
					bindIcon(pIcon, pCfg.Icon)
				end

				local pTitle = bindTheme(create("TextLabel", {
					BackgroundTransparency = 1,
					Size = UDim2.new(1, -24, 0, 16),
					Font = Enum.Font.GothamBold,
					Text = pCfg.Title or "Info",
					TextSize = 12,
					TextXAlignment = Enum.TextXAlignment.Left,
					LayoutOrder = 2,
					Parent = titleRow,
				}), { TextColor3 = "Text" })

				local pBody = bindTheme(create("TextLabel", {
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					Font = Enum.Font.Gotham,
					Text = pCfg.Content or "",
					TextSize = 11,
					TextWrapped = true,
					TextXAlignment = Enum.TextXAlignment.Left,
					LayoutOrder = 2,
					Parent = box,
				}), { TextColor3 = "SubText" })

				return {
					SetTitle = function(_, t)
						pTitle.Text = tostring(t or "")
					end,
					SetContent = function(_, c)
						pBody.Text = tostring(c or "")
					end,
				}
			end

			function Section:AddButton(bCfg)
				bCfg = bCfg or {}
				local bName = bCfg.Name or "Button"
				local bDesc = bCfg.Description
				local cb = bCfg.Callback

				local btn = bindTheme(create("TextButton", {
					Text = "",
					AutoButtonColor = false,
					Size = UDim2.new(1, 0, 0, bDesc and 46 or 36),
					BorderSizePixel = 0,
					LayoutOrder = nextOrder(),
					Parent = itemHolder,
				}, {
					create("UICorner", { CornerRadius = UDim.new(0, 8) }),
				}), { BackgroundColor3 = "Element" })

				local stroke = bindTheme(create("UIStroke", {
					Thickness = 1,
					Transparency = 0.55,
					Parent = btn,
				}), { Color = "Border" })

				local hasIcon = attachRowIcon(btn, bCfg.Icon, 0.5, 0)
				local textX = hasIcon and 35 or 12

				bindTheme(create("TextLabel", {
					BackgroundTransparency = 1,
					Position = UDim2.fromOffset(textX, bDesc and 7 or 0),
					Size = UDim2.new(1, -(textX + 32), 0, bDesc and 16 or 36),
					Font = Enum.Font.GothamMedium,
					Text = bName,
					TextSize = 12,
					TextXAlignment = Enum.TextXAlignment.Left,
					Parent = btn,
				}), { TextColor3 = "Text" })

				if bDesc then
					bindTheme(create("TextLabel", {
						BackgroundTransparency = 1,
						Position = UDim2.fromOffset(textX, 24),
						Size = UDim2.new(1, -(textX + 32), 0, 14),
						Font = Enum.Font.Gotham,
						Text = bDesc,
						TextSize = 11,
						TextXAlignment = Enum.TextXAlignment.Left,
						Parent = btn,
					}), { TextColor3 = "SubText" })
				end

				local _, arrowLines = makeVectorChevron(btn, Window.Theme.SubText, 12, -90)
				for _, line in ipairs(arrowLines) do
					bindTheme(line, { BackgroundColor3 = "SubText" })
				end

				btn.MouseEnter:Connect(function()
					tween(btn, 0.15, { BackgroundColor3 = Window.Theme.ElementHover })
					tween(stroke, 0.15, { Color = Window.Theme.Accent, Transparency = 0.25 })
					for _, line in ipairs(arrowLines) do
						tween(line, 0.15, { BackgroundColor3 = Window.Theme.Accent })
					end
				end)
				btn.MouseLeave:Connect(function()
					tween(btn, 0.15, { BackgroundColor3 = Window.Theme.Element })
					tween(stroke, 0.15, { Color = Window.Theme.Border, Transparency = 0.55 })
					for _, line in ipairs(arrowLines) do
						tween(line, 0.15, { BackgroundColor3 = Window.Theme.SubText })
					end
				end)
				btn.MouseButton1Click:Connect(function()
					tween(btn, 0.08, { BackgroundColor3 = Window.Theme.Accent })
					task.delay(0.1, function()
						if btn.Parent then
							tween(btn, 0.18, { BackgroundColor3 = Window.Theme.ElementHover })
						end
					end)
					if cb then
						task.spawn(cb)
					end
				end)
			end

			function Section:AddResetButton(rCfg)
				rCfg = rCfg or {}
				local rName = rCfg.Name or "Reset"
				local rDesc = rCfg.Description
				local rText = rCfg.Text or "Reset"
				local rMode = normalizeResetMode(rCfg.Mode or Window.ResetStyle)
				local syncStyle = rCfg.SyncStyle ~= false
				local cb = rCfg.Callback

				local row = bindTheme(create("Frame", {
					Size = UDim2.new(1, 0, 0, rDesc and 46 or 36),
					BorderSizePixel = 0,
					LayoutOrder = nextOrder(),
					Parent = itemHolder,
				}, {
					create("UICorner", { CornerRadius = UDim.new(0, 8) }),
				}), { BackgroundColor3 = "Element" })

				bindTheme(create("UIStroke", {
					Thickness = 1,
					Transparency = 0.55,
					Parent = row,
				}), { Color = "Border" })

				local hasRowIcon = attachRowIcon(row, rCfg.RowIcon, 0.5, 0)
				local textX = hasRowIcon and 35 or 12

				bindTheme(create("TextLabel", {
					BackgroundTransparency = 1,
					Position = UDim2.fromOffset(textX, rDesc and 7 or 0),
					Size = UDim2.new(1, -(textX + 96), 0, rDesc and 16 or 36),
					Font = Enum.Font.GothamMedium,
					Text = rName,
					TextSize = 12,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextTruncate = Enum.TextTruncate.AtEnd,
					Parent = row,
				}), { TextColor3 = "Text" })

				if rDesc then
					bindTheme(create("TextLabel", {
						BackgroundTransparency = 1,
						Position = UDim2.fromOffset(textX, 24),
						Size = UDim2.new(1, -(textX + 96), 0, 14),
						Font = Enum.Font.Gotham,
						Text = rDesc,
						TextSize = 11,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextTruncate = Enum.TextTruncate.AtEnd,
						Parent = row,
					}), { TextColor3 = "SubText" })
				end

				local actionBtn = bindTheme(create("TextButton", {
					Text = "",
					AutoButtonColor = false,
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, -8, 0.5, 0),
					Size = UDim2.fromOffset(28, 24),
					BorderSizePixel = 0,
					Parent = row,
				}, {
					create("UICorner", { CornerRadius = UDim.new(0, 6) }),
				}), { BackgroundColor3 = "Surface" })

				local actionStroke = bindTheme(create("UIStroke", {
					Thickness = 1,
					Transparency = 0.4,
					Parent = actionBtn,
				}), { Color = "Border" })

				local actionInner = create("Frame", {
					BackgroundTransparency = 1,
					Size = UDim2.fromScale(1, 1),
					Parent = actionBtn,
				}, {
					create("UIListLayout", {
						FillDirection = Enum.FillDirection.Horizontal,
						HorizontalAlignment = Enum.HorizontalAlignment.Center,
						VerticalAlignment = Enum.VerticalAlignment.Center,
						SortOrder = Enum.SortOrder.LayoutOrder,
						Padding = UDim.new(0, 5),
					}),
				})

				local rIconImg = create("ImageLabel", {
					BackgroundTransparency = 1,
					Size = UDim2.fromOffset(14, 14),
					ScaleType = Enum.ScaleType.Fit,
					ImageColor3 = Color3.fromRGB(255, 255, 255),
					LayoutOrder = 1,
					Parent = actionInner,
				})

				local setIconRef = bindIcon(rIconImg, rCfg.Icon or "restart")

				local rTextLbl = bindTheme(create("TextLabel", {
					BackgroundTransparency = 1,
					Size = UDim2.new(0, 0, 0, 14),
					AutomaticSize = Enum.AutomaticSize.X,
					Font = Enum.Font.GothamBold,
					Text = rText,
					TextSize = 11,
					LayoutOrder = 2,
					Parent = actionInner,
				}), { TextColor3 = "Text" })

				local function applyMode(mode)
					rMode = normalizeResetMode(mode)
					if rMode == "Text" then
						rIconImg.Visible = false
						rTextLbl.Visible = true
						tween(actionBtn, 0.16, { Size = UDim2.fromOffset(math.max(54, #rTextLbl.Text * 7 + 18), 24) })
					elseif rMode == "Both" then
						rIconImg.Visible = rIconImg.Image ~= ""
						rTextLbl.Visible = true
						tween(actionBtn, 0.16, { Size = UDim2.fromOffset(math.max(72, #rTextLbl.Text * 7 + 34), 24) })
					else
						rIconImg.Visible = rIconImg.Image ~= ""
						rTextLbl.Visible = false
						tween(actionBtn, 0.16, { Size = UDim2.fromOffset(28, 24) })
					end
				end

				applyMode(rMode)

				actionBtn.MouseEnter:Connect(function()
					tween(actionBtn, 0.14, { BackgroundColor3 = Window.Theme.ElementHover })
					tween(actionStroke, 0.14, { Color = Window.Theme.Accent, Transparency = 0.2 })
				end)
				actionBtn.MouseLeave:Connect(function()
					tween(actionBtn, 0.14, { BackgroundColor3 = Window.Theme.Surface })
					tween(actionStroke, 0.14, { Color = Window.Theme.Border, Transparency = 0.4 })
				end)
				actionBtn.MouseButton1Click:Connect(function()
					if rIconImg.Visible then
						rIconImg.Rotation = 0
						tween(rIconImg, 0.42, { Rotation = -360 }, Enum.EasingStyle.Quint)
					end
					if cb then
						task.spawn(cb)
					end
				end)

				local ctrl = {}
				function ctrl:SetMode(mode)
					applyMode(mode)
				end
				function ctrl:SetIcon(iconRef)
					setIconRef(iconRef)
					applyMode(rMode)
				end
				function ctrl:SetText(txt)
					rTextLbl.Text = tostring(txt or "Reset")
					applyMode(rMode)
				end

				table.insert(Window._resetControllers, {
					Sync = syncStyle,
					SetMode = applyMode,
				})

				return ctrl
			end

			function Section:AddToggle(tCfg)
				tCfg = tCfg or {}
				local tName = tCfg.Name or "Toggle"
				local flag = tCfg.Flag
				local value = tCfg.Default == true
				local cb = tCfg.Callback

				local row = bindTheme(create("TextButton", {
					Text = "",
					AutoButtonColor = false,
					Size = UDim2.new(1, 0, 0, 36),
					BorderSizePixel = 0,
					LayoutOrder = nextOrder(),
					Parent = itemHolder,
				}, {
					create("UICorner", { CornerRadius = UDim.new(0, 8) }),
				}), { BackgroundColor3 = "Element" })

				local stroke = bindTheme(create("UIStroke", {
					Thickness = 1,
					Transparency = 0.55,
					Parent = row,
				}), { Color = "Border" })

				local hasIcon = attachRowIcon(row, tCfg.Icon, 0.5, 0)
				local textX = hasIcon and 35 or 12

				bindTheme(create("TextLabel", {
					BackgroundTransparency = 1,
					Position = UDim2.fromOffset(textX, 0),
					Size = UDim2.new(1, -(textX + 54), 1, 0),
					Font = Enum.Font.GothamMedium,
					Text = tName,
					TextSize = 12,
					TextXAlignment = Enum.TextXAlignment.Left,
					Parent = row,
				}), { TextColor3 = "Text" })

				local track = create("Frame", {
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, -10, 0.5, 0),
					Size = UDim2.fromOffset(38, 20),
					BackgroundColor3 = value and Window.Theme.Accent or Window.Theme.Border,
					BorderSizePixel = 0,
					Parent = row,
				}, {
					create("UICorner", { CornerRadius = UDim.new(1, 0) }),
				})

				local knob = create("Frame", {
					AnchorPoint = Vector2.new(0, 0.5),
					Position = value and UDim2.new(1, -18, 0.5, 0) or UDim2.new(0, 2, 0.5, 0),
					Size = UDim2.fromOffset(16, 16),
					BackgroundColor3 = Color3.fromRGB(255, 255, 255),
					BorderSizePixel = 0,
					Parent = track,
				}, {
					create("UICorner", { CornerRadius = UDim.new(1, 0) }),
				})

				local function render(animated)
					local dur = animated and 0.18 or 0
					tween(track, dur, { BackgroundColor3 = value and Window.Theme.Accent or Window.Theme.Border })
					tween(knob, dur, {
						Position = value and UDim2.new(1, -18, 0.5, 0) or UDim2.new(0, 2, 0.5, 0),
					})
				end

				onThemeChange(function()
					if track.Parent then
						render(true)
					end
				end)

				local ctrl = {}
				function ctrl:Get()
					return value
				end
				function ctrl:Set(newVal, silent)
					value = newVal == true
					render(true)
					if cb and not silent then
						task.spawn(cb, value)
					end
				end

				row.MouseEnter:Connect(function()
					tween(row, 0.15, { BackgroundColor3 = Window.Theme.ElementHover })
					tween(stroke, 0.15, { Transparency = 0.3 })
				end)
				row.MouseLeave:Connect(function()
					tween(row, 0.15, { BackgroundColor3 = Window.Theme.Element })
					tween(stroke, 0.15, { Transparency = 0.55 })
				end)
				row.MouseButton1Click:Connect(function()
					ctrl:Set(not value)
				end)

				if flag then
					Window.Flags[flag] = ctrl
				end
				return ctrl
			end

			function Section:AddSlider(slCfg)
				slCfg = slCfg or {}
				local slName = slCfg.Name or "Slider"
				local flag = slCfg.Flag
				local minV = slCfg.Min or 0
				local maxV = slCfg.Max or 100
				local step = slCfg.Step or 1
				local suffix = slCfg.Suffix or ""
				local value = math.clamp(slCfg.Default or minV, minV, maxV)
				local cb = slCfg.Callback

				local box = bindTheme(create("Frame", {
					Size = UDim2.new(1, 0, 0, 50),
					BorderSizePixel = 0,
					LayoutOrder = nextOrder(),
					Parent = itemHolder,
				}, {
					create("UICorner", { CornerRadius = UDim.new(0, 8) }),
				}), { BackgroundColor3 = "Element" })

				bindTheme(create("UIStroke", {
					Thickness = 1,
					Transparency = 0.55,
					Parent = box,
				}), { Color = "Border" })

				local hasIcon = attachRowIcon(box, slCfg.Icon, 0, 7)
				local textX = hasIcon and 33 or 12

				bindTheme(create("TextLabel", {
					BackgroundTransparency = 1,
					Position = UDim2.fromOffset(textX, 7),
					Size = UDim2.new(1, -(textX + 86), 0, 16),
					Font = Enum.Font.GothamMedium,
					Text = slName,
					TextSize = 12,
					TextXAlignment = Enum.TextXAlignment.Left,
					Parent = box,
				}), { TextColor3 = "Text" })

				local valLabel = bindTheme(create("TextLabel", {
					BackgroundTransparency = 1,
					AnchorPoint = Vector2.new(1, 0),
					Position = UDim2.new(1, -12, 0, 7),
					Size = UDim2.fromOffset(80, 16),
					Font = Enum.Font.GothamBold,
					Text = formatNumber(value, step) .. suffix,
					TextSize = 12,
					TextXAlignment = Enum.TextXAlignment.Right,
					Parent = box,
				}), { TextColor3 = "Accent" })

				local barHit = create("TextButton", {
					Text = "",
					AutoButtonColor = false,
					BackgroundTransparency = 1,
					Position = UDim2.fromOffset(12, 26),
					Size = UDim2.new(1, -24, 0, 18),
					Parent = box,
				})

				local barBg = bindTheme(create("Frame", {
					AnchorPoint = Vector2.new(0, 0.5),
					Position = UDim2.new(0, 7, 0.5, 0),
					Size = UDim2.new(1, -14, 0, 5),
					BorderSizePixel = 0,
					Parent = barHit,
				}, {
					create("UICorner", { CornerRadius = UDim.new(1, 0) }),
				}), { BackgroundColor3 = "Border" })

				local initialAlpha = maxV > minV and ((value - minV) / (maxV - minV)) or 0

				local barFill = bindTheme(create("Frame", {
					Size = UDim2.fromScale(initialAlpha, 1),
					BorderSizePixel = 0,
					Parent = barBg,
				}, {
					create("UICorner", { CornerRadius = UDim.new(1, 0) }),
				}), { BackgroundColor3 = "Accent" })

				local thumb = create("Frame", {
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.fromScale(initialAlpha, 0.5),
					Size = UDim2.fromOffset(12, 12),
					BackgroundColor3 = Color3.fromRGB(255, 255, 255),
					BorderSizePixel = 0,
					Parent = barBg,
				}, {
					create("UICorner", { CornerRadius = UDim.new(1, 0) }),
				})

				local thumbStroke = bindTheme(create("UIStroke", {
					Thickness = 1.5,
					Transparency = 0.65,
					Parent = thumb,
				}), { Color = "Accent" })

				local ctrl = {}
				function ctrl:Get()
					return value
				end
				function ctrl:Set(newVal, silent)
					local num = tonumber(newVal)
					if not num then
						return
					end
					local snapped = math.floor((num - minV) / step + 0.5) * step + minV
					value = math.clamp(snapped, minV, maxV)
					local alpha = maxV > minV and ((value - minV) / (maxV - minV)) or 0
					valLabel.Text = formatNumber(value, step) .. suffix
					tween(barFill, 0.08, { Size = UDim2.fromScale(alpha, 1) })
					tween(thumb, 0.08, { Position = UDim2.fromScale(alpha, 0.5) })
					if cb and not silent then
						task.spawn(cb, value)
					end
				end

				local sliding = false
				local function applyFromInput(input)
					local ptr = getPointerPosition(input)
					local width = math.max(barBg.AbsoluteSize.X, 1)
					local ratio = math.clamp((ptr.X - barBg.AbsolutePosition.X) / width, 0, 1)
					ctrl:Set(minV + (maxV - minV) * ratio)
				end

				barHit.InputBegan:Connect(function(input)
					if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
						sliding = true
						tween(thumb, 0.12, { Size = UDim2.fromOffset(14, 14) })
						tween(thumbStroke, 0.12, { Transparency = 0.15 })
						applyFromInput(input)
					end
				end)

				connect(UserInputService.InputChanged, function(input)
					if sliding and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
						applyFromInput(input)
					end
				end)

				connect(UserInputService.InputEnded, function(input)
					if sliding and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
						sliding = false
						tween(thumb, 0.14, { Size = UDim2.fromOffset(12, 12) })
						tween(thumbStroke, 0.14, { Transparency = 0.65 })
					end
				end)

				if flag then
					Window.Flags[flag] = ctrl
				end
				return ctrl
			end

			function Section:AddDropdown(dCfg)
				dCfg = dCfg or {}
				local dName = dCfg.Name or "Dropdown"
				local flag = dCfg.Flag
				local optionsList = dCfg.Options or {}
				local multi = dCfg.Multi == true
				local cb = dCfg.Callback

				local selected = multi and {} or dCfg.Default
				if multi and type(dCfg.Default) == "table" then
					for _, v in ipairs(dCfg.Default) do
						selected[v] = true
					end
				elseif not multi and selected == nil and #optionsList > 0 then
					selected = optionsList[1]
				end

				local expanded = false
				local closedH = 36

				local box = bindTheme(create("Frame", {
					Size = UDim2.new(1, 0, 0, closedH),
					BorderSizePixel = 0,
					ClipsDescendants = true,
					LayoutOrder = nextOrder(),
					Parent = itemHolder,
				}, {
					create("UICorner", { CornerRadius = UDim.new(0, 8) }),
				}), { BackgroundColor3 = "Element" })

				local boxStroke = bindTheme(create("UIStroke", {
					Thickness = 1,
					Transparency = 0.55,
					Parent = box,
				}), { Color = "Border" })

				local head = create("TextButton", {
					Text = "",
					AutoButtonColor = false,
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 0, closedH),
					Parent = box,
				})

				local hasIcon = attachRowIcon(head, dCfg.Icon, 0.5, 0)
				local textX = hasIcon and 35 or 12

				bindTheme(create("TextLabel", {
					BackgroundTransparency = 1,
					Position = UDim2.fromOffset(textX, 0),
					Size = UDim2.new(0.52, -textX, 1, 0),
					Font = Enum.Font.GothamMedium,
					Text = dName,
					TextSize = 12,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextTruncate = Enum.TextTruncate.AtEnd,
					Parent = head,
				}), { TextColor3 = "Text" })

				local currentLbl = bindTheme(create("TextLabel", {
					BackgroundTransparency = 1,
					AnchorPoint = Vector2.new(1, 0),
					Position = UDim2.new(1, -30, 0, 0),
					Size = UDim2.new(0.45, -16, 1, 0),
					Font = Enum.Font.Gotham,
					Text = "",
					TextSize = 11,
					TextXAlignment = Enum.TextXAlignment.Right,
					TextTruncate = Enum.TextTruncate.AtEnd,
					Parent = head,
				}), { TextColor3 = "SubText" })

				local dropArrow, dropLines = makeVectorChevron(head, Window.Theme.SubText, 12, 0)
				for _, line in ipairs(dropLines) do
					bindTheme(line, { BackgroundColor3 = "SubText" })
				end

				local listScroll = create("ScrollingFrame", {
					Position = UDim2.fromOffset(6, closedH + 2),
					Size = UDim2.new(1, -12, 0, 0),
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					ScrollBarThickness = 2,
					CanvasSize = UDim2.fromOffset(0, 0),
					AutomaticCanvasSize = Enum.AutomaticSize.Y,
					Parent = box,
				}, {
					create("UIListLayout", {
						SortOrder = Enum.SortOrder.LayoutOrder,
						Padding = UDim.new(0, 4),
					}),
				})
				bindTheme(listScroll, { ScrollBarImageColor3 = "Border" })

				local optionButtons = {}

				local function getSelectedArray()
					local out = {}
					for _, opt in ipairs(optionsList) do
						if selected[opt] then
							table.insert(out, opt)
						end
					end
					return out
				end

				local function updateSummary()
					if multi then
						local arr = getSelectedArray()
						currentLbl.Text = #arr > 0 and table.concat(arr, ", ") or "None"
					else
						currentLbl.Text = selected ~= nil and tostring(selected) or "None"
					end
				end

				local function refreshOptionStyles()
					for opt, btn in pairs(optionButtons) do
						local active = multi and (selected[opt] == true) or (selected == opt)
						tween(btn, 0.15, {
							BackgroundColor3 = active and Window.Theme.Accent or Window.Theme.Surface,
							TextColor3 = active and Window.Theme.AccentText or Window.Theme.Text,
						})
					end
				end

				onThemeChange(function()
					if box.Parent then
						refreshOptionStyles()
					end
				end)

				local function updateDropHeight()
					local listH = math.min(#optionsList * 30, 148)
					listScroll.Size = UDim2.new(1, -12, 0, listH)
					tween(box, 0.22, { Size = UDim2.new(1, 0, 0, expanded and (closedH + listH + 8) or closedH) })
					tween(dropArrow, 0.2, { Rotation = expanded and 180 or 0 })
					tween(boxStroke, 0.2, {
						Color = expanded and Window.Theme.Accent or Window.Theme.Border,
						Transparency = expanded and 0.3 or 0.55,
					})
				end

				local ctrl = {}

				function ctrl:Get()
					if multi then
						return getSelectedArray()
					end
					return selected
				end

				function ctrl:Set(newVal, silent)
					if multi then
						selected = {}
						if type(newVal) == "table" then
							for k, v in pairs(newVal) do
								if type(k) == "number" then
									selected[v] = true
								elseif v == true then
									selected[k] = true
								end
							end
						end
					else
						selected = newVal
					end
					updateSummary()
					refreshOptionStyles()
					if cb and not silent then
						task.spawn(cb, self:Get())
					end
				end

				function ctrl:Refresh(newOptions, keepSelection)
					optionsList = newOptions or {}
					for _, child in ipairs(listScroll:GetChildren()) do
						if child:IsA("TextButton") then
							child:Destroy()
						end
					end
					table.clear(optionButtons)

					if not keepSelection then
						if multi then
							selected = {}
						else
							selected = optionsList[1]
						end
					end

					for idx, opt in ipairs(optionsList) do
						local active = multi and (selected[opt] == true) or (selected == opt)
						local optBtn = create("TextButton", {
							Size = UDim2.new(1, 0, 0, 26),
							AutoButtonColor = false,
							BorderSizePixel = 0,
							Font = Enum.Font.GothamMedium,
							Text = tostring(opt),
							TextSize = 11,
							BackgroundColor3 = active and Window.Theme.Accent or Window.Theme.Surface,
							TextColor3 = active and Window.Theme.AccentText or Window.Theme.Text,
							LayoutOrder = idx,
							Parent = listScroll,
						}, {
							create("UICorner", { CornerRadius = UDim.new(0, 6) }),
						})
						optionButtons[opt] = optBtn

						optBtn.MouseButton1Click:Connect(function()
							if multi then
								selected[opt] = not selected[opt]
								updateSummary()
								refreshOptionStyles()
								if cb then
									task.spawn(cb, ctrl:Get())
								end
							else
								selected = opt
								updateSummary()
								refreshOptionStyles()
								expanded = false
								updateDropHeight()
								if cb then
									task.spawn(cb, selected)
								end
							end
						end)
					end

					updateSummary()
					if expanded then
						updateDropHeight()
					end
				end

				head.MouseButton1Click:Connect(function()
					expanded = not expanded
					updateDropHeight()
				end)

				ctrl:Refresh(optionsList, true)

				if flag then
					Window.Flags[flag] = ctrl
				end
				return ctrl
			end

			function Section:AddInput(iCfg)
				iCfg = iCfg or {}
				local iName = iCfg.Name or "Input"
				local flag = iCfg.Flag
				local placeholder = iCfg.Placeholder or "Type here..."
				local value = tostring(iCfg.Default or "")
				local numeric = iCfg.Numeric == true
				local clearOnFocus = iCfg.ClearOnFocus == true
				local cb = iCfg.Callback

				local box = bindTheme(create("Frame", {
					Size = UDim2.new(1, 0, 0, 38),
					BorderSizePixel = 0,
					LayoutOrder = nextOrder(),
					Parent = itemHolder,
				}, {
					create("UICorner", { CornerRadius = UDim.new(0, 8) }),
				}), { BackgroundColor3 = "Element" })

				bindTheme(create("UIStroke", {
					Thickness = 1,
					Transparency = 0.55,
					Parent = box,
				}), { Color = "Border" })

				local hasIcon = attachRowIcon(box, iCfg.Icon, 0.5, 0)
				local textX = hasIcon and 35 or 12

				bindTheme(create("TextLabel", {
					BackgroundTransparency = 1,
					Position = UDim2.fromOffset(textX, 0),
					Size = UDim2.new(0.46, -textX, 1, 0),
					Font = Enum.Font.GothamMedium,
					Text = iName,
					TextSize = 12,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextTruncate = Enum.TextTruncate.AtEnd,
					Parent = box,
				}), { TextColor3 = "Text" })

				local inputFrame = bindTheme(create("Frame", {
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, -8, 0.5, 0),
					Size = UDim2.new(0.51, -8, 0, 26),
					BorderSizePixel = 0,
					Parent = box,
				}, {
					create("UICorner", { CornerRadius = UDim.new(0, 6) }),
				}), { BackgroundColor3 = "Surface" })

				local inputStroke = bindTheme(create("UIStroke", {
					Thickness = 1,
					Transparency = 0.35,
					Parent = inputFrame,
				}), { Color = "Border" })

				local textBox = bindTheme(create("TextBox", {
					BackgroundTransparency = 1,
					Position = UDim2.fromOffset(8, 0),
					Size = UDim2.new(1, -16, 1, 0),
					Font = Enum.Font.Gotham,
					Text = value,
					PlaceholderText = placeholder,
					TextSize = 11,
					TextXAlignment = Enum.TextXAlignment.Left,
					ClearTextOnFocus = clearOnFocus,
					Parent = inputFrame,
				}), { TextColor3 = "Text", PlaceholderColor3 = "SubText" })

				local ctrl = {}
				function ctrl:Get()
					return value
				end
				function ctrl:Set(newText, silent)
					value = tostring(newText or "")
					textBox.Text = value
					if cb and not silent then
						task.spawn(cb, value)
					end
				end

				textBox.Focused:Connect(function()
					tween(inputStroke, 0.16, { Color = Window.Theme.Accent, Transparency = 0.1 })
				end)
				textBox.FocusLost:Connect(function()
					tween(inputStroke, 0.16, { Color = Window.Theme.Border, Transparency = 0.35 })
					local txt = textBox.Text
					if numeric then
						txt = txt:gsub("[^%d%.%-]", "")
						textBox.Text = txt
					end
					value = txt
					if cb then
						task.spawn(cb, value)
					end
				end)

				if flag then
					Window.Flags[flag] = ctrl
				end
				return ctrl
			end

			function Section:AddKeybind(kCfg)
				kCfg = kCfg or {}
				local kName = kCfg.Name or "Keybind"
				local flag = kCfg.Flag
				local mode = kCfg.Mode or "Toggle"
				local currentKey = kCfg.Default or Enum.KeyCode.Unknown
				local cb = kCfg.Callback
				local onChanged = kCfg.OnChanged
				local listening = false
				local activeState = false

				local row = bindTheme(create("Frame", {
					Size = UDim2.new(1, 0, 0, 36),
					BorderSizePixel = 0,
					LayoutOrder = nextOrder(),
					Parent = itemHolder,
				}, {
					create("UICorner", { CornerRadius = UDim.new(0, 8) }),
				}), { BackgroundColor3 = "Element" })

				bindTheme(create("UIStroke", {
					Thickness = 1,
					Transparency = 0.55,
					Parent = row,
				}), { Color = "Border" })

				local hasIcon = attachRowIcon(row, kCfg.Icon, 0.5, 0)
				local textX = hasIcon and 35 or 12

				bindTheme(create("TextLabel", {
					BackgroundTransparency = 1,
					Position = UDim2.fromOffset(textX, 0),
					Size = UDim2.new(1, -(textX + 98), 1, 0),
					Font = Enum.Font.GothamMedium,
					Text = kName,
					TextSize = 12,
					TextXAlignment = Enum.TextXAlignment.Left,
					Parent = row,
				}), { TextColor3 = "Text" })

				local keyBtn = bindTheme(create("TextButton", {
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, -8, 0.5, 0),
					Size = UDim2.fromOffset(84, 24),
					AutoButtonColor = false,
					BorderSizePixel = 0,
					Font = Enum.Font.GothamBold,
					Text = currentKey == Enum.KeyCode.Unknown and "None" or currentKey.Name,
					TextSize = 11,
					Parent = row,
				}, {
					create("UICorner", { CornerRadius = UDim.new(0, 6) }),
				}), { BackgroundColor3 = "Surface", TextColor3 = "Accent" })

				local keyStroke = bindTheme(create("UIStroke", {
					Thickness = 1,
					Transparency = 0.45,
					Parent = keyBtn,
				}), { Color = "Border" })

				local kbEntry = {
					Key = currentKey,
					TriggerBegin = function()
						if listening then
							return
						end
						if mode == "Hold" then
							activeState = true
							if cb then
								task.spawn(cb, true)
							end
						else
							activeState = not activeState
							if cb then
								task.spawn(cb, activeState)
							end
						end
					end,
					TriggerEnd = function()
						if mode == "Hold" and activeState then
							activeState = false
							if cb then
								task.spawn(cb, false)
							end
						end
					end,
				}
				table.insert(Window._activeKeybinds, kbEntry)

				local ctrl = {}
				function ctrl:Get()
					return currentKey
				end
				function ctrl:Set(newKey, silent)
					if typeof(newKey) == "EnumItem" and newKey.EnumType == Enum.KeyCode then
						currentKey = newKey
					elseif type(newKey) == "string" and Enum.KeyCode[newKey] then
						currentKey = Enum.KeyCode[newKey]
					else
						currentKey = Enum.KeyCode.Unknown
					end
					kbEntry.Key = currentKey
					keyBtn.Text = currentKey == Enum.KeyCode.Unknown and "None" or currentKey.Name
					if onChanged and not silent then
						task.spawn(onChanged, currentKey)
					end
				end

				keyBtn.MouseButton1Click:Connect(function()
					listening = true
					Window._listeningKeybind = true
					keyBtn.Text = "..."
					tween(keyStroke, 0.14, { Color = Window.Theme.Accent, Transparency = 0.1 })
				end)

				connect(UserInputService.InputBegan, function(input)
					if not listening then
						return
					end
					if input.UserInputType == Enum.UserInputType.Keyboard then
						listening = false
						tween(keyStroke, 0.14, { Color = Window.Theme.Border, Transparency = 0.45 })
						task.defer(function()
							Window._listeningKeybind = false
						end)
						if input.KeyCode == Enum.KeyCode.Escape or input.KeyCode == Enum.KeyCode.Backspace then
							ctrl:Set(Enum.KeyCode.Unknown)
						else
							ctrl:Set(input.KeyCode)
						end
					end
				end)

				if flag then
					Window.Flags[flag] = ctrl
				end
				return ctrl
			end

			function Section:AddColorPicker(cCfg)
				cCfg = cCfg or {}
				local cName = cCfg.Name or "Color"
				local flag = cCfg.Flag
				local currentColor = cCfg.Default or Window.Theme.Accent
				local cb = cCfg.Callback
				local h, s, v = Color3.toHSV(currentColor)
				local expanded = false
				local closedH = 36
				local openH = 194

				local box = bindTheme(create("Frame", {
					Size = UDim2.new(1, 0, 0, closedH),
					BorderSizePixel = 0,
					ClipsDescendants = true,
					LayoutOrder = nextOrder(),
					Parent = itemHolder,
				}, {
					create("UICorner", { CornerRadius = UDim.new(0, 8) }),
				}), { BackgroundColor3 = "Element" })

				local boxStroke = bindTheme(create("UIStroke", {
					Thickness = 1,
					Transparency = 0.55,
					Parent = box,
				}), { Color = "Border" })

				local head = create("TextButton", {
					Text = "",
					AutoButtonColor = false,
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 0, closedH),
					Parent = box,
				})

				local hasIcon = attachRowIcon(head, cCfg.Icon, 0.5, 0)
				local textX = hasIcon and 35 or 12

				bindTheme(create("TextLabel", {
					BackgroundTransparency = 1,
					Position = UDim2.fromOffset(textX, 0),
					Size = UDim2.new(1, -(textX + 114), 1, 0),
					Font = Enum.Font.GothamMedium,
					Text = cName,
					TextSize = 12,
					TextXAlignment = Enum.TextXAlignment.Left,
					Parent = head,
				}), { TextColor3 = "Text" })

				local hexReadout = bindTheme(create("TextLabel", {
					BackgroundTransparency = 1,
					AnchorPoint = Vector2.new(1, 0),
					Position = UDim2.new(1, -46, 0, 0),
					Size = UDim2.fromOffset(66, closedH),
					Font = Enum.Font.Gotham,
					Text = colorToHex(currentColor),
					TextSize = 11,
					TextXAlignment = Enum.TextXAlignment.Right,
					Parent = head,
				}), { TextColor3 = "SubText" })

				local swatch = create("Frame", {
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, -10, 0.5, 0),
					Size = UDim2.fromOffset(26, 18),
					BackgroundColor3 = currentColor,
					BorderSizePixel = 0,
					Parent = head,
				}, {
					create("UICorner", { CornerRadius = UDim.new(0, 5) }),
				})
				bindTheme(create("UIStroke", { Thickness = 1, Transparency = 0.3, Parent = swatch }), { Color = "Border" })

				local pickerBody = create("Frame", {
					Position = UDim2.fromOffset(10, closedH + 4),
					Size = UDim2.new(1, -20, 0, 146),
					BackgroundTransparency = 1,
					Parent = box,
				})

				local svBox = create("TextButton", {
					Text = "",
					AutoButtonColor = false,
					Size = UDim2.new(1, -28, 0, 112),
					BackgroundColor3 = Color3.fromHSV(h, 1, 1),
					BorderSizePixel = 0,
					ClipsDescendants = true,
					Parent = pickerBody,
				}, {
					create("UICorner", { CornerRadius = UDim.new(0, 6) }),
				})

				create("Frame", {
					Size = UDim2.fromScale(1, 1),
					BackgroundColor3 = Color3.new(1, 1, 1),
					BorderSizePixel = 0,
					Parent = svBox,
				}, {
					create("UIGradient", {
						Transparency = NumberSequence.new({
							NumberSequenceKeypoint.new(0, 0),
							NumberSequenceKeypoint.new(1, 1),
						}),
					}),
				})

				create("Frame", {
					Size = UDim2.fromScale(1, 1),
					BackgroundColor3 = Color3.new(0, 0, 0),
					BorderSizePixel = 0,
					ZIndex = 2,
					Parent = svBox,
				}, {
					create("UIGradient", {
						Rotation = 90,
						Transparency = NumberSequence.new({
							NumberSequenceKeypoint.new(0, 1),
							NumberSequenceKeypoint.new(1, 0),
						}),
					}),
				})

				local svKnob = create("Frame", {
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.fromScale(s, 1 - v),
					Size = UDim2.fromOffset(10, 10),
					BackgroundColor3 = Color3.new(1, 1, 1),
					BorderSizePixel = 0,
					ZIndex = 3,
					Parent = svBox,
				}, {
					create("UICorner", { CornerRadius = UDim.new(1, 0) }),
					create("UIStroke", { Color = Color3.new(0, 0, 0), Thickness = 1.5 }),
				})

				local hueBar = create("TextButton", {
					Text = "",
					AutoButtonColor = false,
					AnchorPoint = Vector2.new(1, 0),
					Position = UDim2.new(1, 0, 0, 0),
					Size = UDim2.fromOffset(18, 112),
					BackgroundColor3 = Color3.new(1, 1, 1),
					BorderSizePixel = 0,
					Parent = pickerBody,
				}, {
					create("UICorner", { CornerRadius = UDim.new(0, 6) }),
					create("UIGradient", {
						Rotation = 90,
						Color = ColorSequence.new({
							ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 0, 0)),
							ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 255, 0)),
							ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 0)),
							ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0, 255, 255)),
							ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 0, 255)),
							ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255, 0, 255)),
							ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 0, 0)),
						}),
					}),
				})

				local hueKnob = create("Frame", {
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.fromScale(0.5, h),
					Size = UDim2.new(1, 4, 0, 5),
					BackgroundColor3 = Color3.new(1, 1, 1),
					BorderSizePixel = 0,
					Parent = hueBar,
				}, {
					create("UICorner", { CornerRadius = UDim.new(1, 0) }),
					create("UIStroke", { Color = Color3.new(0, 0, 0), Thickness = 1 }),
				})

				local hexInput = bindTheme(create("TextBox", {
					Position = UDim2.fromOffset(0, 120),
					Size = UDim2.new(1, 0, 0, 24),
					Font = Enum.Font.Gotham,
					Text = colorToHex(currentColor),
					PlaceholderText = "#RRGGBB",
					TextSize = 11,
					BorderSizePixel = 0,
					ClearTextOnFocus = false,
					Parent = pickerBody,
				}, {
					create("UICorner", { CornerRadius = UDim.new(0, 6) }),
				}), { BackgroundColor3 = "Surface", TextColor3 = "Text", PlaceholderColor3 = "SubText" })

				local function applyColor(silent)
					currentColor = Color3.fromHSV(h, s, v)
					svBox.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
					svKnob.Position = UDim2.fromScale(s, 1 - v)
					hueKnob.Position = UDim2.fromScale(0.5, h)
					swatch.BackgroundColor3 = currentColor
					local hx = colorToHex(currentColor)
					hexReadout.Text = hx
					hexInput.Text = hx
					if cb and not silent then
						task.spawn(cb, currentColor)
					end
				end

				local ctrl = {}
				function ctrl:Get()
					return currentColor
				end
				function ctrl:Set(col, silent)
					if typeof(col) ~= "Color3" then
						return
					end
					h, s, v = Color3.toHSV(col)
					applyColor(silent)
				end

				local dragSV = false
				local dragHue = false

				local function updateSV(input)
					local ptr = getPointerPosition(input)
					s = math.clamp((ptr.X - svBox.AbsolutePosition.X) / math.max(svBox.AbsoluteSize.X, 1), 0, 1)
					v = 1 - math.clamp((ptr.Y - svBox.AbsolutePosition.Y) / math.max(svBox.AbsoluteSize.Y, 1), 0, 1)
					applyColor(false)
				end

				local function updateHue(input)
					local ptr = getPointerPosition(input)
					h = math.clamp((ptr.Y - hueBar.AbsolutePosition.Y) / math.max(hueBar.AbsoluteSize.Y, 1), 0, 1)
					applyColor(false)
				end

				svBox.InputBegan:Connect(function(input)
					if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
						dragSV = true
						updateSV(input)
					end
				end)

				hueBar.InputBegan:Connect(function(input)
					if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
						dragHue = true
						updateHue(input)
					end
				end)

				connect(UserInputService.InputChanged, function(input)
					if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
						if dragSV then
							updateSV(input)
						elseif dragHue then
							updateHue(input)
						end
					end
				end)

				connect(UserInputService.InputEnded, function(input)
					if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
						dragSV = false
						dragHue = false
					end
				end)

				hexInput.FocusLost:Connect(function()
					local parsed = hexToColor(hexInput.Text)
					if parsed then
						ctrl:Set(parsed)
					else
						hexInput.Text = colorToHex(currentColor)
					end
				end)

				head.MouseButton1Click:Connect(function()
					expanded = not expanded
					tween(box, 0.22, { Size = UDim2.new(1, 0, 0, expanded and openH or closedH) })
					tween(boxStroke, 0.2, {
						Color = expanded and Window.Theme.Accent or Window.Theme.Border,
						Transparency = expanded and 0.3 or 0.55,
					})
				end)

				if flag then
					Window.Flags[flag] = ctrl
				end
				return ctrl
			end

			task.defer(function()
				syncSectionHeight(true)
			end)

			return Section
		end

		return Tab
	end

	function Window:CreateConfigSection(tab)
		local themeNames = {}
		for name in pairs(Nexora.Themes) do
			table.insert(themeNames, name)
		end
		table.sort(themeNames)

		local appearance = tab:AddSection({
			Name = "Appearance",
			Icon = "colors",
			DefaultOpen = true,
		})

		appearance:AddDropdown({
			Name = "Color Palette",
			Icon = "colors",
			Options = themeNames,
			Default = self.ThemeName,
			Callback = function(selectedTheme)
				self:SetTheme(selectedTheme)
			end,
		})

		appearance:AddDropdown({
			Name = "Window Controls",
			Icon = "settings",
			Options = { "Windows 11", "macOS" },
			Default = self.ControlStyle,
			Callback = function(style)
				self:SetControlStyle(style)
			end,
		})

		appearance:AddDropdown({
			Name = "Tab Position",
			Icon = "world",
			Options = { "Left", "Right", "Top", "Bottom" },
			Default = self.TabPosition,
			Callback = function(pos)
				self:SetTabPosition(pos)
			end,
		})

		appearance:AddDropdown({
			Name = "Reset Style",
			Icon = "restart",
			Options = { "Icon", "Text", "Both" },
			Default = self.ResetStyle,
			Callback = function(mode)
				self:SetResetStyle(mode)
			end,
		})

		appearance:AddKeybind({
			Name = "Toggle UI Key",
			Icon = "game",
			Default = self.ToggleKey,
			OnChanged = function(newKey)
				if newKey ~= Enum.KeyCode.Unknown then
					self.ToggleKey = newKey
				end
			end,
		})

		local cfgSec = tab:AddSection({
			Name = "JSON Configs",
			Icon = "folder",
			DefaultOpen = true,
		})
		local typedName = "default"
		local selectedCfg = nil

		local nameInput = cfgSec:AddInput({
			Name = "Profile Name",
			Icon = "chat",
			Placeholder = "default",
			Default = "default",
			Callback = function(txt)
				typedName = txt
			end,
		})

		local cfgDrop = cfgSec:AddDropdown({
			Name = "Saved Profiles",
			Icon = "folder",
			Options = self:ListConfigs(),
			Callback = function(val)
				selectedCfg = val
			end,
		})

		cfgSec:AddButton({
			Name = "Save Config",
			Icon = "folder",
			Callback = function()
				local target = nameInput:Get()
				if target == "" then
					target = typedName
				end
				if self:SaveConfig(target) then
					cfgDrop:Refresh(self:ListConfigs(), false)
				end
			end,
		})

		cfgSec:AddButton({
			Name = "Load Config",
			Icon = "folder",
			Callback = function()
				local target = selectedCfg or nameInput:Get()
				if target and target ~= "" then
					self:LoadConfig(target)
				end
			end,
		})

		cfgSec:AddButton({
			Name = "Delete Config",
			Callback = function()
				local target = selectedCfg or nameInput:Get()
				if target and target ~= "" and self:DeleteConfig(target) then
					cfgDrop:Refresh(self:ListConfigs(), false)
				end
			end,
		})

		cfgSec:AddButton({
			Name = "Refresh List",
			Icon = "restart",
			Callback = function()
				cfgDrop:Refresh(self:ListConfigs(), true)
			end,
		})
	end

	-- remote api key verification supporting luarmor, generic http api, raw url lists and custom validators
	local function verifyLuarmorKey(inputKey)
		if not keySettings.ScriptId or keySettings.ScriptId == "" then
			return false, "Missing Luarmor ScriptId."
		end
		if not Window._luarmorApi then
			local sdkUrl = keySettings.SDKUrl or "https://sdkAPI-public.luarmor.net/library.lua"
			local src, _, err = httpGetRaw(sdkUrl)
			if not src then
				return false, "Failed to load Luarmor SDK: " .. tostring(err)
			end
			local okLoad, loaded = pcall(function()
				return loadstring(src)()
			end)
			if not okLoad or type(loaded) ~= "table" then
				return false, "Failed to initialize Luarmor SDK."
			end
			Window._luarmorApi = loaded
		end

		local api = Window._luarmorApi
		api.script_id = keySettings.ScriptId
		local okCheck, status = pcall(api.check_key, inputKey)
		if not okCheck or type(status) ~= "table" then
			return false, "Luarmor verification request failed."
		end

		if status.code == "KEY_VALID" then
			if type(getgenv) == "function" then
				pcall(function()
					getgenv().script_key = inputKey
				end)
			end
			return true, "Key verified by Luarmor.", status
		end

		local luarmorMessages = {
			KEY_HWID_LOCKED = "Key is locked to a different HWID.",
			KEY_INCORRECT = "Key is incorrect.",
			KEY_INVALID = "Key format is invalid.",
			KEY_EXPIRED = "Key has expired.",
			KEY_BANNED = "Key is banned.",
			KEY_BLACKLISTED = "User is blacklisted.",
			SCRIPT_ID_INVALID = "Invalid Luarmor ScriptId.",
			SCRIPT_ID_INCORRECT = "Incorrect Luarmor ScriptId.",
		}
		return false, luarmorMessages[status.code] or tostring(status.message or status.code or "Key rejected."), status
	end

	local function verifyHttpApiKey(inputKey)
		local urlTemplate = keySettings.VerifyUrl or keySettings.APIUrl
		if not urlTemplate or urlTemplate == "" then
			return false, "Missing VerifyUrl in KeySettings."
		end

		local hwid = getHWID()
		local method = string.upper(keySettings.Method or "GET")
		local finalUrl = formatTemplate(urlTemplate, inputKey, hwid)
		local headers = {}
		if type(keySettings.Headers) == "table" then
			for k, v in pairs(keySettings.Headers) do
				headers[k] = formatTemplate(v, inputKey, hwid)
			end
		end

		local bodyStr = nil
		if method ~= "GET" then
			if type(keySettings.Body) == "function" then
				local payload = keySettings.Body(inputKey, hwid, LocalPlayer)
				bodyStr = type(payload) == "table" and HttpService:JSONEncode(payload) or tostring(payload)
			elseif type(keySettings.Body) == "table" then
				local rendered = {}
				for k, v in pairs(keySettings.Body) do
					if type(v) == "string" then
						rendered[k] = v:gsub("{key}", inputKey)
							:gsub("{hwid}", hwid)
							:gsub("{userid}", tostring(LocalPlayer and LocalPlayer.UserId or 0))
							:gsub("{username}", tostring(LocalPlayer and LocalPlayer.Name or "unknown"))
					else
						rendered[k] = v
					end
				end
				bodyStr = HttpService:JSONEncode(rendered)
			else
				bodyStr = HttpService:JSONEncode({
					key = inputKey,
					hwid = hwid,
					userId = LocalPlayer and LocalPlayer.UserId or 0,
					username = LocalPlayer and LocalPlayer.Name or "unknown",
				})
			end
			if not headers["Content-Type"] and not headers["content-type"] then
				headers["Content-Type"] = "application/json"
			end
		end

		local resBody, statusCode, reqErr = httpCall(finalUrl, method, headers, bodyStr)
		if reqErr and (not resBody or resBody == "") then
			return false, "Network error: " .. tostring(reqErr)
		end

		if type(keySettings.ParseResponse) == "function" then
			local okParse, valid, msg = pcall(keySettings.ParseResponse, resBody, statusCode)
			if okParse then
				return valid == true, msg or (valid and "Key verified." or "Invalid key.")
			end
			return false, "Response parser error."
		end

		local okJson, parsed = pcall(HttpService.JSONDecode, HttpService, resBody or "")
		if okJson and type(parsed) == "table" then
			local serverMsg = parsed.message or parsed.error or parsed.reason
			if keySettings.ResponseField then
				local fieldVal = getNestedField(parsed, keySettings.ResponseField)
				if keySettings.ExpectedValue ~= nil then
					local match = (fieldVal == keySettings.ExpectedValue)
					return match, serverMsg or (match and "Key verified." or "Invalid key."), parsed
				end
				local truthy = (fieldVal == true)
				return truthy, serverMsg or (truthy and "Key verified." or "Invalid key."), parsed
			end

			local valid = parsed.valid == true
				or parsed.success == true
				or parsed.authenticated == true
				or parsed.whitelisted == true
				or parsed.code == "KEY_VALID"
				or parsed.status == "valid"
				or parsed.status == "success"
			return valid, serverMsg or (valid and "Key verified." or "Invalid key."), parsed
		end

		local trimmed = tostring(resBody or ""):gsub("^%s+", ""):gsub("%s+$", ""):lower()
		local expected = keySettings.ExpectedValue and tostring(keySettings.ExpectedValue):lower() or nil
		if expected then
			local match = (trimmed == expected)
			return match, match and "Key verified." or "Invalid key."
		end
		local okPlain = (trimmed == "true" or trimmed == "valid" or trimmed == "ok" or trimmed == "success")
		return okPlain, okPlain and "Key verified." or "Invalid key."
	end

	local function verifyRawUrlKey(inputKey)
		local url = keySettings.VerifyUrl or keySettings.RawUrl
		if not url or url == "" then
			return false, "Missing VerifyUrl in KeySettings."
		end
		local body, _, err = httpGetRaw(url)
		if not body then
			return false, "Failed to fetch key list: " .. tostring(err)
		end

		local okJson, decoded = pcall(HttpService.JSONDecode, HttpService, body)
		if okJson and type(decoded) == "table" then
			local list = decoded.keys or decoded
			if type(list) == "table" then
				for _, entry in ipairs(list) do
					if tostring(entry) == inputKey then
						return true, "Key verified."
					end
				end
			end
			return false, "Key not found."
		end

		for line in body:gmatch("[^\r\n]+") do
			local clean = line:gsub("^%s+", ""):gsub("%s+$", "")
			if clean ~= "" and clean == inputKey then
				return true, "Key verified."
			end
		end
		return false, "Key not found."
	end

	local function validateKeyAsync(inputKey)
		if type(inputKey) ~= "string" or inputKey == "" then
			return false, "Please enter a key."
		end

		local provider = string.lower(tostring(keySettings.Provider or ""))
		if provider == "" then
			if type(keySettings.Validator) == "function" then
				provider = "custom"
			elseif keySettings.ScriptId then
				provider = "luarmor"
			elseif keySettings.RawUrl then
				provider = "rawurl"
			elseif keySettings.VerifyUrl or keySettings.APIUrl then
				provider = "api"
			end
		end

		if provider == "luarmor" then
			return verifyLuarmorKey(inputKey)
		elseif provider == "api" or provider == "http" or provider == "rest" then
			return verifyHttpApiKey(inputKey)
		elseif provider == "rawurl" or provider == "raw" then
			return verifyRawUrlKey(inputKey)
		elseif provider == "custom" and type(keySettings.Validator) == "function" then
			local ok, valid, msg = pcall(keySettings.Validator, inputKey, getHWID())
			if ok then
				return valid == true, msg or (valid and "Key verified." or "Invalid key.")
			end
			return false, "Validator error."
		end

		return false, "No remote key provider configured."
	end

	local function completeUnlock(verifiedKey, meta)
		if type(keySettings.OnVerified) == "function" then
			task.spawn(keySettings.OnVerified, verifiedKey, meta)
		end
		if string.lower(tostring(keySettings.Provider or "")) == "luarmor"
			and keySettings.AutoLoadScript == true
			and Window._luarmorApi
			and type(Window._luarmorApi.load_script) == "function"
		then
			Window:Destroy()
			task.spawn(Window._luarmorApi.load_script)
			return
		end
		Window.IsUnlocked = true
		Window:Toggle(true)
	end

	if keySystemEnabled then
		local keyFilePath = configFolder .. "/" .. (keySettings.KeyFile or "nexora_key.txt")

		local function buildKeyGateUI()
			local keyWrap = create("Frame", {
				Name = "KeyGate",
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(0.5, 0.5),
				Size = UDim2.fromOffset(384, 220),
				BackgroundTransparency = 1,
				ZIndex = 50,
				Parent = ScreenGui,
			})

			local keyScale = create("UIScale", { Scale = 0.9, Parent = keyWrap })

			local keyCard = bindTheme(create("CanvasGroup", {
				Size = UDim2.fromScale(1, 1),
				GroupTransparency = 1,
				BorderSizePixel = 0,
				Parent = keyWrap,
			}, {
				create("UICorner", { CornerRadius = UDim.new(0, 12) }),
			}), { BackgroundColor3 = "Background" })

			bindTheme(create("UIStroke", {
				Thickness = 1.2,
				Transparency = 0.2,
				Parent = keyCard,
			}), { Color = "Border" })

			bindTheme(create("TextLabel", {
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(18, 16),
				Size = UDim2.new(1, -56, 0, 20),
				Font = Enum.Font.GothamBold,
				Text = keySettings.Title or (titleText .. " Key System"),
				TextSize = 15,
				TextXAlignment = Enum.TextXAlignment.Left,
				Parent = keyCard,
			}), { TextColor3 = "Text" })

			bindTheme(create("TextLabel", {
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(18, 38),
				Size = UDim2.new(1, -36, 0, 16),
				Font = Enum.Font.Gotham,
				Text = keySettings.Subtitle or "Enter your license key to verify via API.",
				TextSize = 11,
				TextXAlignment = Enum.TextXAlignment.Left,
				Parent = keyCard,
			}), { TextColor3 = "SubText" })

			local keyClose = bindTheme(create("TextButton", {
				AnchorPoint = Vector2.new(1, 0),
				Position = UDim2.new(1, -14, 0, 14),
				Size = UDim2.fromOffset(26, 26),
				Text = "",
				AutoButtonColor = false,
				BorderSizePixel = 0,
				Parent = keyCard,
			}, {
				create("UICorner", { CornerRadius = UDim.new(0, 6) }),
			}), { BackgroundColor3 = "Element" })

			local _, keyCloseLines = makeVectorClose(keyClose, Window.Theme.SubText, 10, 1.4)
			for _, l in ipairs(keyCloseLines) do
				bindTheme(l, { BackgroundColor3 = "SubText" })
			end

			keyClose.MouseEnter:Connect(function()
				tween(keyClose, 0.14, { BackgroundColor3 = Color3.fromRGB(196, 43, 28) })
				for _, l in ipairs(keyCloseLines) do
					tween(l, 0.14, { BackgroundColor3 = Color3.fromRGB(255, 255, 255) })
				end
			end)
			keyClose.MouseLeave:Connect(function()
				tween(keyClose, 0.14, { BackgroundColor3 = Window.Theme.Element })
				for _, l in ipairs(keyCloseLines) do
					tween(l, 0.14, { BackgroundColor3 = Window.Theme.SubText })
				end
			end)
			keyClose.MouseButton1Click:Connect(function()
				Window:Destroy()
			end)

			local keyBoxWrap = bindTheme(create("Frame", {
				Position = UDim2.fromOffset(18, 72),
				Size = UDim2.new(1, -36, 0, 38),
				BorderSizePixel = 0,
				Parent = keyCard,
			}, {
				create("UICorner", { CornerRadius = UDim.new(0, 8) }),
			}), { BackgroundColor3 = "Surface" })

			local keyStroke = bindTheme(create("UIStroke", {
				Thickness = 1,
				Transparency = 0.25,
				Parent = keyBoxWrap,
			}), { Color = "Border" })

			local keyInput = bindTheme(create("TextBox", {
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(12, 0),
				Size = UDim2.new(1, -24, 1, 0),
				Font = Enum.Font.Gotham,
				Text = "",
				PlaceholderText = "Paste key here...",
				TextSize = 12,
				TextXAlignment = Enum.TextXAlignment.Left,
				ClearTextOnFocus = false,
				Parent = keyBoxWrap,
			}), { TextColor3 = "Text", PlaceholderColor3 = "SubText" })

			local hasLink = type(keySettings.KeyLink) == "string" and keySettings.KeyLink ~= ""

			local verifyBtn = bindTheme(create("TextButton", {
				Position = UDim2.fromOffset(18, 126),
				Size = hasLink and UDim2.new(0.5, -22, 0, 36) or UDim2.new(1, -36, 0, 36),
				AutoButtonColor = false,
				BorderSizePixel = 0,
				Font = Enum.Font.GothamBold,
				Text = "Verify Key",
				TextSize = 12,
				Parent = keyCard,
			}, {
				create("UICorner", { CornerRadius = UDim.new(0, 8) }),
			}), { BackgroundColor3 = "Accent", TextColor3 = "AccentText" })

			if hasLink then
				local getKeyBtn = bindTheme(create("TextButton", {
					AnchorPoint = Vector2.new(1, 0),
					Position = UDim2.new(1, -18, 0, 126),
					Size = UDim2.new(0.5, -22, 0, 36),
					AutoButtonColor = false,
					BorderSizePixel = 0,
					Font = Enum.Font.GothamMedium,
					Text = "Get Key",
					TextSize = 12,
					Parent = keyCard,
				}, {
					create("UICorner", { CornerRadius = UDim.new(0, 8) }),
				}), { BackgroundColor3 = "Element", TextColor3 = "Text" })

				getKeyBtn.MouseButton1Click:Connect(function()
					if fs.setclipboard then
						pcall(fs.setclipboard, keySettings.KeyLink)
						Window:Notify({ Title = "Link Copied", Content = "Key link copied to clipboard.", Type = "Info" })
					else
						Window:Notify({ Title = "Key Link", Content = keySettings.KeyLink, Type = "Info", Duration = 6 })
					end
				end)
			end

			local providerLabel = keySettings.Provider or "API"
			local statusHint = bindTheme(create("TextLabel", {
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(18, 178),
				Size = UDim2.new(1, -36, 0, 18),
				Font = Enum.Font.Gotham,
				Text = "Remote verification (" .. tostring(providerLabel) .. ")",
				TextSize = 10,
				TextXAlignment = Enum.TextXAlignment.Center,
				TextTruncate = Enum.TextTruncate.AtEnd,
				Parent = keyCard,
			}), { TextColor3 = "SubText" })

			local function shakeKeyBox()
				tween(keyStroke, 0.12, { Color = Window.Theme.Error })
				local base = UDim2.fromOffset(18, 72)
				for _, dx in ipairs({ -7, 7, -5, 5, 0 }) do
					tween(keyBoxWrap, 0.045, { Position = UDim2.fromOffset(18 + dx, 72) }, Enum.EasingStyle.Sine)
					task.wait(0.045)
				end
				keyBoxWrap.Position = base
				tween(keyStroke, 0.25, { Color = Window.Theme.Border })
			end

			local busy = false
			verifyBtn.MouseButton1Click:Connect(function()
				if busy then
					return
				end
				local entered = keyInput.Text:gsub("^%s+", ""):gsub("%s+$", "")
				if entered == "" then
					statusHint.Text = "Please enter a key first."
					task.spawn(shakeKeyBox)
					return
				end

				busy = true
				verifyBtn.Text = "Verifying..."
				statusHint.Text = "Contacting verification server..."

				task.spawn(function()
					local ok, msg, meta = validateKeyAsync(entered)
					if Window.IsDestroyed or not keyWrap.Parent then
						return
					end
					if ok then
						if keySettings.SaveKey ~= false then
							ensureFolder(configFolder)
							safeWriteFile(keyFilePath, entered)
						end
						statusHint.Text = msg or "Access granted"
						Window:Notify({ Title = "Authenticated", Content = msg or "Key verified.", Type = "Success" })
						tween(keyScale, 0.22, { Scale = 0.9 }, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
						local out = tween(keyCard, 0.22, { GroupTransparency = 1 })
						out.Completed:Connect(function()
							if keyWrap.Parent then
								keyWrap:Destroy()
							end
							completeUnlock(entered, meta)
						end)
					else
						busy = false
						verifyBtn.Text = "Verify Key"
						statusHint.Text = msg or "Invalid key"
						Window:Notify({ Title = "Access Denied", Content = msg or "Verification failed.", Type = "Error" })
						task.spawn(shakeKeyBox)
					end
				end)
			end)

			tween(keyScale, 0.28, { Scale = 1 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
			tween(keyCard, 0.22, { GroupTransparency = 0 })
		end

		task.spawn(function()
			local candidate = nil
			if type(getgenv) == "function" then
				local okEnv, env = pcall(getgenv)
				if okEnv and type(env) == "table" and type(env.script_key) == "string" and env.script_key ~= "" then
					candidate = env.script_key
				end
			end
			if not candidate and keySettings.SaveKey ~= false then
				local saved = safeReadFile(keyFilePath)
				if saved then
					local clean = saved:gsub("%s+", "")
					if clean ~= "" then
						candidate = clean
					end
				end
			end

			if candidate then
				local ok, msg, meta = validateKeyAsync(candidate)
				if Window.IsDestroyed then
					return
				end
				if ok then
					Window:Notify({ Title = "Authenticated", Content = msg or "Saved key verified.", Type = "Success" })
					completeUnlock(candidate, meta)
					return
				end
			end

			if not Window.IsDestroyed then
				buildKeyGateUI()
			end
		end)
	else
		task.defer(function()
			Window.IsUnlocked = true
			Window:Toggle(true)
		end)
	end

	return Window
end

return Nexora
