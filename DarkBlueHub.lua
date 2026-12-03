
-- DARK BLUE HUB V1
-- Standalone Luau GUI

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")

local gui = Instance.new("ScreenGui")
gui.Name = "DarkBlueHub"
gui.ResetOnSpawn = false

pcall(function()
    gui.Parent = CoreGui
end)

if not gui.Parent then
    gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
end

local function corner(object, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = object
end

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(310, 340)
main.Position = UDim2.new(0.5, -155, 0.5, -170)
main.BackgroundColor3 = Color3.fromRGB(10, 20, 42)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
main.Parent = gui
corner(main, 14)

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 48)
header.BackgroundColor3 = Color3.fromRGB(17, 43, 82)
header.BorderSizePixel = 0
header.Parent = main
corner(header, 14)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -90, 1, 0)
title.Position = UDim2.fromOffset(14, 0)
title.BackgroundTransparency = 1
title.Text = "DARK BLUE HUB"
title.TextColor3 = Color3.fromRGB(80, 175, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 17
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local minimize = Instance.new("TextButton")
minimize.Size = UDim2.fromOffset(30, 30)
minimize.Position = UDim2.new(1, -72, 0, 9)
minimize.Text = "-"
minimize.TextSize = 22
minimize.TextColor3 = Color3.new(1,1,1)
minimize.BackgroundColor3 = Color3.fromRGB(35, 75, 125)
minimize.Parent = header
corner(minimize, 8)

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(30, 30)
close.Position = UDim2.new(1, -36, 0, 9)
close.Text = "X"
close.TextSize = 15
close.TextColor3 = Color3.new(1,1,1)
close.BackgroundColor3 = Color3.fromRGB(145, 45, 65)
close.Parent = header
corner(close, 8)

local content = Instance.new("Frame")
content.Size = UDim2.new(1, -20, 1, -65)
content.Position = UDim2.fromOffset(10, 55)
content.BackgroundTransparency = 1
content.Parent = main

local pages = {}
local currentPage = nil

local function createPage(name)
    local page = Instance.new("Frame")
    page.Name = name
    page.Size = UDim2.new(1, 0, 1, -42)
    page.Position = UDim2.fromOffset(0, 42)
    page.BackgroundTransparency = 1
    page.Visible = false
    page.Parent = content

    pages[name] = page
    return page
end

local function switchPage(name)
    for n, page in pairs(pages) do
        page.Visible = (n == name)
    end
    currentPage = name
end

local tabs = Instance.new("Frame")
tabs.Size = UDim2.new(1, 0, 0, 35)
tabs.BackgroundTransparency = 1
tabs.Parent = content

local function createTab(name, position)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.32, 0, 1, 0)
    btn.Position = UDim2.new(position, 0, 0, 0)
    btn.BackgroundColor3 = Color3.fromRGB(25, 65, 115)
    btn.Text = name
    btn.TextColor3 = Color3.new(1,1,1)
    btn.TextSize = 12
    btn.Font = Enum.Font.GothamBold
    btn.Parent = tabs
    corner(btn, 7)

    btn.MouseButton1Click:Connect(function()
        switchPage(name)
    end)
end

local home = createPage("Home")
local settings = createPage("Settings")
local info = createPage("Info")

createTab("Home", 0)
createTab("Settings", 0.34)
createTab("Info", 0.68)

local function label(parent, text, y)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, -10, 0, 35)
    l.Position = UDim2.fromOffset(5, y)
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextColor3 = Color3.fromRGB(210, 225, 245)
    l.TextSize = 14
    l.Font = Enum.Font.Gotham
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = parent
end

label(home, "Welcome to Dark Blue Hub!", 5)
label(home, "Version: 1.0", 45)
label(home, "Mobile interface: Enabled", 85)

label(settings, "Interface Settings", 5)
label(settings, "Theme: Dark Blue", 45)
label(settings, "More customization coming soon.", 85)

label(info, "DARK BLUE HUB", 5)
label(info, "Created as a standalone GUI.", 45)
label(info, "Version 1.0 | 2026", 85)

switchPage("Home")

local minimized = false

minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    content.Visible = not minimized
    main.Size = minimized and UDim2.fromOffset(310, 48)
        or UDim2.fromOffset(310, 340)
    minimize.Text = minimized and "+" or "-"
end)

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)
