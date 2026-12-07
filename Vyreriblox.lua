-- VyreBlox: black UI shell (WindUI). No external library, no features, no buttons.

local WindUI
do
    local urls = {
        "https://github.com/Footagesus/WindUI/releases/latest/download/main.lua",
        "https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua",
    }
    for _, url in ipairs(urls) do
        local ok, lib = pcall(function() return loadstring(game:HttpGet(url))() end)
        if ok and type(lib) == "table" then WindUI = lib; break end
    end
    if not WindUI then
        error("[VyreBlox] Could not load WindUI. Your executor needs working HttpGet and loadstring.")
    end
end

-- Black theme with white accents.
local themeOk, themeErr = pcall(function()
    local theme = {}
    for k, v in pairs(WindUI.Themes.Dark) do theme[k] = v end
    local overrides = {
        Accent      = "#FFFFFF",
        Background  = "#000000",
        Outline     = "#FFFFFF",
        Text        = "#FFFFFF",
        Placeholder = "#9A9A9A",
        Button      = "#111111",
        Icon        = "#FFFFFF",
        Dialog      = "#050505",
        Toggle      = "#FFFFFF",
        Slider      = "#FFFFFF",
        Checkbox    = "#FFFFFF",
    }
    for k, hex in pairs(overrides) do
        theme[k] = Color3.fromHex(hex)
    end
    theme.Name = "VyreBlox"
    WindUI:AddTheme(theme)
end)
if not themeOk then
    warn("[VyreBlox] black theme not applied: " .. tostring(themeErr))
end

local Window = WindUI:CreateWindow({
    Title = "VyreBlox",
    Icon = "sparkles",
    Theme = themeOk and "VyreBlox" or "Dark",
    Acrylic = false,
    Transparent = false,
    Size = UDim2.fromOffset(660, 460),
    MinSize = Vector2.new(560, 350),
    MaxSize = Vector2.new(850, 560),
    Resizable = true,
    AutoScale = true,
    NewElements = true,
    HideSearchBar = false,
    ScrollBarEnabled = false,
    SideBarWidth = 190,
    Topbar = { Height = 44, ButtonsType = "Default" },
    OpenButton = {
        Title = "VyreBlox",
        Enabled = true,
        Draggable = true,
        OnlyMobile = false,
        CornerRadius = UDim.new(1, 0),
        StrokeThickness = 2,
        Color = ColorSequence.new(Color3.fromHex("#FFFFFF"), Color3.fromHex("#D4D4D4")),
    },
    User = { Enabled = false },
    Config = { Enabled = false, AutoSave = false, Folder = nil },
})
assert(Window, "[VyreBlox] WindUI did not create a window (is another WindUI window already open?)")

-- Empty tab. Add sections and elements here later.
local HomeTab = Window:Tab({ Title = "Home", Icon = "home" })

-- White outline around the window frame. Finds the WindUI ScreenGui, then the
-- largest window-sized Frame inside it.
local function findWindUIGui()
    if typeof(WindUI.ScreenGui) == "Instance" then return WindUI.ScreenGui end
    local roots = { game:GetService("CoreGui") }
    local player = game:GetService("Players").LocalPlayer
    if player and player:FindFirstChild("PlayerGui") then table.insert(roots, player.PlayerGui) end
    for _, root in ipairs(roots) do
        for _, child in ipairs(root:GetChildren()) do
            if child:IsA("ScreenGui") and string.find(child.Name, "WindUI") then return child end
        end
    end
    return nil
end

local function addWindowOutline()
    local gui = findWindUIGui()
    if not gui then return false end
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

task.spawn(function()
    for _ = 1, 30 do
        local ok, found = pcall(addWindowOutline)
        if ok and found then return end
        task.wait(0.2)
    end
    warn("[VyreBlox] window outline not applied: frame not found")
end)

pcall(function() Window:SelectTab(1) end)
