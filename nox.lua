--[[
    NOX CHEAT  |  Solara
    Panel limpio + ESP + Esqueleto + Item ESP (Brutal PVP) + Aimbot + Configs
    INSERT = abrir / cerrar menú
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local LP = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local ACCENT = Color3.fromRGB(139, 92, 246)
local BG     = Color3.fromRGB(11, 11, 15)
local PANEL  = Color3.fromRGB(17, 17, 23)
local LINE   = Color3.fromRGB(32, 32, 42)
local TEXT   = Color3.fromRGB(232, 232, 240)
local SUB    = Color3.fromRGB(132, 132, 148)
local GREEN  = Color3.fromRGB(60, 220, 120)
local GOLD   = Color3.fromRGB(255, 214, 92)

local Config = {
    ESP = {
        Enabled = false, Box = true, Name = true, Distance = true, Health = true,
        Tracer = false, HeadDot = false, Chams = false, Skeleton = false,
        TeamCheck = true, MaxDist = 600,
    },
    Items = { Enabled = false, MaxDist = 300, Text = true, Prompts = true },
    Aimbot = {
        Enabled = false, Key = Enum.KeyCode.E, FOV = 130, Smooth = 0.18,
        TeamCheck = true, VisibleOnly = true, Prediction = 0.12,
    },
    Settings = { MenuKey = Enum.KeyCode.Insert },
}

local SAVE_DIR  = "NOX_CHEAT"
local SAVE_PATH = SAVE_DIR .. "/config.txt"

-- ============ LIMPIEZA ============
local function getParent()
    local ok, hui = pcall(function() return gethui() end)
    if ok and hui then return hui end
    return game:GetService("CoreGui")
end

local old = getParent():FindFirstChild("NOX_CHEAT")
if old then old:Destroy() end

-- ============ HELPERS ============
local function new(class, props, parent)
    local o = Instance.new(class)
    for k, v in pairs(props or {}) do o[k] = v end
    if parent then o.Parent = parent end
    return o
end

local function corner(o, r)
    new("UICorner", { CornerRadius = UDim.new(0, r or 6) }, o)
    return o
end

local function stroke(o, color, th)
    new("UIStroke", { Color = color or LINE, Thickness = th or 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, o)
    return o
end

local gui = new("ScreenGui", {
    Name = "NOX_CHEAT", ResetOnSpawn = false, IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 999,
}, getParent())

local Refresh = {}

-- ============ NOTIFICACIÓN ============
local function Notify(txt)
    local n = new("TextLabel", {
        Size = UDim2.new(0, 210, 0, 34), Position = UDim2.new(0.5, -105, 0, -50),
        BackgroundColor3 = PANEL, TextColor3 = TEXT, Font = Enum.Font.GothamMedium,
        TextSize = 13, Text = "  " .. txt, TextXAlignment = Enum.TextXAlignment.Left, Parent = gui,
    })
    corner(n, 8)
    stroke(n, ACCENT, 1)
    corner(new("Frame", {
        Size = UDim2.new(0, 3, 1, -12), Position = UDim2.new(0, 8, 0, 6),
        BackgroundColor3 = ACCENT, BorderSizePixel = 0, Parent = n,
    }), 2)

    TweenService:Create(n, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Position = UDim2.new(0.5, -105, 0, 18),
    }):Play()

    task.delay(1.8, function()
        TweenService:Create(n, TweenInfo.new(0.25), { Position = UDim2.new(0.5, -105, 0, -50) }):Play()
        task.wait(0.3)
        n:Destroy()
    end)
end

-- ============ VENTANA ============
local Main = new("Frame", {
    Size = UDim2.new(0, 500, 0, 380), Position = UDim2.new(0.5, -250, 0.5, -190),
    BackgroundColor3 = BG, BorderSizePixel = 0, Parent = gui,
})
corner(Main, 12)
stroke(Main, LINE, 1)

local Header = new("Frame", {
    Size = UDim2.new(1, 0, 0, 44), BackgroundColor3 = PANEL, BorderSizePixel = 0, Parent = Main,
})
corner(Header, 12)
new("Frame", {
    Size = UDim2.new(1, 0, 0, 14), Position = UDim2.new(0, 0, 1, -14),
    BackgroundColor3 = PANEL, BorderSizePixel = 0, Parent = Header,
})
corner(new("Frame", {
    Size = UDim2.new(0, 3, 0, 16), Position = UDim2.new(0, 16, 0.5, -8),
    BackgroundColor3 = ACCENT, BorderSizePixel = 0, Parent = Header,
}), 2)

new("TextLabel", {
    Size = UDim2.new(0, 200, 1, 0), Position = UDim2.new(0, 26, 0, 0),
    BackgroundTransparency = 1, Text = "NOX CHEAT", Font = Enum.Font.GothamBold,
    TextSize = 15, TextColor3 = TEXT, TextXAlignment = Enum.TextXAlignment.Left, Parent = Header,
})
new("TextLabel", {
    Size = UDim2.new(0, 90, 1, 0), Position = UDim2.new(1, -140, 0, 0),
    BackgroundTransparency = 1, Text = "brutal pvp", Font = Enum.Font.Gotham,
    TextSize = 10, TextColor3 = SUB, TextXAlignment = Enum.TextXAlignment.Right, Parent = Header,
})

local MinBtn = new("TextButton", {
    Size = UDim2.new(0, 22, 0, 22), Position = UDim2.new(1, -58, 0.5, -11),
    BackgroundColor3 = LINE, Text = "—", TextColor3 = TEXT,
    Font = Enum.Font.GothamBold, TextSize = 12, BorderSizePixel = 0, Parent = Header,
})
corner(MinBtn, 6)

local CloseBtn = new("TextButton", {
    Size = UDim2.new(0, 22, 0, 22), Position = UDim2.new(1, -32, 0.5, -11),
    BackgroundColor3 = LINE, Text = "×", TextColor3 = TEXT,
    Font = Enum.Font.GothamBold, TextSize = 14, BorderSizePixel = 0, Parent = Header,
})
corner(CloseBtn, 6)

do
    local dragging, startPos, startFrame
    Header.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging, startPos, startFrame = true, i.Position, Main.Position
            i.Changed:Connect(function()
                if i.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    UserInputService.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            local d = i.Position - startPos
            Main.Position = UDim2.new(startFrame.X.Scale, startFrame.X.Offset + d.X, startFrame.Y.Scale, startFrame.Y.Offset + d.Y)
        end
    end)
end

-- ============ SIDEBAR / TABS ============
local Sidebar = new("Frame", {
    Size = UDim2.new(0, 118, 1, -44), Position = UDim2.new(0, 0, 0, 44),
    BackgroundColor3 = PANEL, BorderSizePixel = 0, Parent = Main,
})
new("Frame", {
    Size = UDim2.new(0, 1, 1, -20), Position = UDim2.new(1, -1, 0, 10),
    BackgroundColor3 = LINE, BorderSizePixel = 0, Parent = Sidebar,
})

local Content = new("Frame", {
    Size = UDim2.new(1, -118, 1, -44), Position = UDim2.new(0, 118, 0, 44),
    BackgroundTransparency = 1, Parent = Main,
})

local pages = {}

local function CreatePage(name, label)
    local btn = new("TextButton", {
        Size = UDim2.new(1, -16, 0, 30), Position = UDim2.new(0, 8, 0, 10 + (#pages * 36)),
        BackgroundColor3 = PANEL, Text = "  " .. label, TextColor3 = SUB,
        Font = Enum.Font.GothamMedium, TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left, BorderSizePixel = 0, Parent = Sidebar,
    })
    corner(btn, 7)

    local page = new("ScrollingFrame", {
        Size = UDim2.new(1, -24, 1, -20), Position = UDim2.new(0, 12, 0, 10),
        BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3,
        ScrollBarImageColor3 = LINE, CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y, Visible = false, Parent = Content,
    })
    new("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, page)
    new("UIPadding", { PaddingRight = UDim.new(0, 8), PaddingBottom = UDim.new(0, 12) }, page)

    pages[name] = { Btn = btn, Page = page }
    btn.MouseButton1Click:Connect(function()
        for n, p in pairs(pages) do
            p.Page.Visible = (n == name)
            p.Btn.BackgroundColor3 = (n == name) and BG or PANEL
            p.Btn.TextColor3 = (n == name) and ACCENT or SUB
        end
    end)
    return page
end

local VisualPage   = CreatePage("visual", "Visual")
local ItemsPage    = CreatePage("items", "Items")
local AimbotPage   = CreatePage("aimbot", "Aimbot")
local SettingsPage = CreatePage("settings", "Ajustes")

-- ============ COMPONENTES ============
local function Section(parent, title)
    new("TextLabel", {
        Size = UDim2.new(1, 0, 0, 22), BackgroundTransparency = 1, Text = title,
        TextColor3 = ACCENT, Font = Enum.Font.GothamBold, TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left, Parent = parent,
    })
end

local function CreateToggle(parent, label, tbl, key)
    local row = new("Frame", { Size = UDim2.new(1, 0, 0, 28), BackgroundTransparency = 1, Parent = parent })
    new("TextLabel", {
        Size = UDim2.new(1, -50, 1, 0), BackgroundTransparency = 1, Text = label,
        TextColor3 = TEXT, Font = Enum.Font.Gotham, TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left, Parent = row,
    })
    local sw = new("Frame", {
        Size = UDim2.new(0, 34, 0, 17), Position = UDim2.new(1, -34, 0.5, -8.5),
        BackgroundColor3 = LINE, BorderSizePixel = 0, Parent = row,
    })
    corner(sw, 9)
    local knob = new("Frame", {
        Size = UDim2.new(0, 13, 0, 13), Position = UDim2.new(0, 2, 0.5, -6.5),
        BackgroundColor3 = Color3.fromRGB(200, 200, 210), BorderSizePixel = 0, Parent = sw,
    })
    corner(knob, 7)
    local btn = new("TextButton", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = "", Parent = sw })

    local function render()
        TweenService:Create(knob, TweenInfo.new(0.15), {
            Position = tbl[key] and UDim2.new(1, -15, 0.5, -6.5) or UDim2.new(0, 2, 0.5, -6.5),
            BackgroundColor3 = tbl[key] and Color3.new(1, 1, 1) or Color3.fromRGB(200, 200, 210),
        }):Play()
        TweenService:Create(sw, TweenInfo.new(0.15), { BackgroundColor3 = tbl[key] and ACCENT or LINE }):Play()
    end

    btn.MouseButton1Click:Connect(function() tbl[key] = not tbl[key]; render() end)
    table.insert(Refresh, render)
    render()
    return row
end

local function CreateSlider(parent, label, tbl, key, min, max, isFloat)
    local row = new("Frame", { Size = UDim2.new(1, 0, 0, 40), BackgroundTransparency = 1, Parent = parent })
    new("TextLabel", {
        Size = UDim2.new(1, -40, 0, 16), BackgroundTransparency = 1, Text = label,
        TextColor3 = TEXT, Font = Enum.Font.Gotham, TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left, Parent = row,
    })
    local valLabel = new("TextLabel", {
        Size = UDim2.new(0, 40, 0, 16), Position = UDim2.new(1, -40, 0, 0), BackgroundTransparency = 1,
        Text = tostring(tbl[key]), TextColor3 = ACCENT, Font = Enum.Font.GothamBold,
        TextSize = 11, TextXAlignment = Enum.TextXAlignment.Right, Parent = row,
    })
    local bar = new("Frame", {
        Size = UDim2.new(1, 0, 0, 4), Position = UDim2.new(0, 0, 0, 26),
        BackgroundColor3 = LINE, BorderSizePixel = 0, Parent = row,
    })
    corner(bar, 2)
    local rel0 = math.clamp((tbl[key] - min) / (max - min), 0, 1)
    local fill = new("Frame", { Size = UDim2.new(rel0, 0, 1, 0), BackgroundColor3 = ACCENT, BorderSizePixel = 0, Parent = bar })
    corner(fill, 2)
    local knob = new("Frame", {
        Size = UDim2.new(0, 10, 0, 10), Position = UDim2.new(rel0, -5, 0.5, -5),
        BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Parent = bar,
    })
    corner(knob, 5)

    local function render()
        local rel = math.clamp((tbl[key] - min) / (max - min), 0, 1)
        fill.Size = UDim2.new(rel, 0, 1, 0)
        knob.Position = UDim2.new(rel, -5, 0.5, -5)
        valLabel.Text = isFloat and string.format("%.2f", tbl[key]) or tostring(math.floor(tbl[key] + 0.5))
    end

    local active = false
    local function setFromX(x)
        local rel = math.clamp((x - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
        local v = min + (max - min) * rel
        if not isFloat then v = math.floor(v + 0.5) end
        tbl[key] = v
        render()
    end

    bar.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 then active = true; setFromX(i.Position.X) end
    end)
    UserInputService.InputChanged:Connect(function(i)
        if active and i.UserInputType == Enum.UserInputType.MouseMovement then setFromX(i.Position.X) end
    end)
    UserInputService.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 then active = false end
    end)

    table.insert(Refresh, render)
    return row
end

local function CreateKeybind(parent, label, tbl, key)
    local row = new("Frame", { Size = UDim2.new(1, 0, 0, 28), BackgroundTransparency = 1, Parent = parent })
    new("TextLabel", {
        Size = UDim2.new(1, -70, 1, 0), BackgroundTransparency = 1, Text = label,
        TextColor3 = TEXT, Font = Enum.Font.Gotham, TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left, Parent = row,
    })
    local btn = new("TextButton", {
        Size = UDim2.new(0, 62, 0, 22), Position = UDim2.new(1, -62, 0.5, -11),
        BackgroundColor3 = BG, Text = tbl[key].Name, TextColor3 = ACCENT,
        Font = Enum.Font.GothamBold, TextSize = 11, BorderSizePixel = 0, Parent = row,
    })
    corner(btn, 6)
    stroke(btn, LINE, 1)

    local listening = false
    btn.MouseButton1Click:Connect(function() listening = true; btn.Text = "..." end)
    UserInputService.InputBegan:Connect(function(i)
        if listening and i.UserInputType == Enum.UserInputType.Keyboard then
            tbl[key] = i.KeyCode
            btn.Text = i.KeyCode.Name
            listening = false
        end
    end)

    table.insert(Refresh, function() btn.Text = tbl[key].Name end)
    return row
end

local function CreateButton(parent, label, callback)
    local btn = new("TextButton", {
        Size = UDim2.new(1, 0, 0, 30), BackgroundColor3 = BG, Text = label,
        TextColor3 = TEXT, Font = Enum.Font.GothamMedium, TextSize = 12,
        BorderSizePixel = 0, Parent = parent,
    })
    corner(btn, 7)
    stroke(btn, LINE, 1)
    btn.MouseButton1Click:Connect(callback)
    return btn
end

-- ============ PÁGINAS ============
Section(VisualPage, "ESP JUGADORES")
CreateToggle(VisualPage, "Activar ESP", Config.ESP, "Enabled")
CreateToggle(VisualPage, "Caja", Config.ESP, "Box")
CreateToggle(VisualPage, "Esqueleto", Config.ESP, "Skeleton")
CreateToggle(VisualPage, "Nombre", Config.ESP, "Name")
CreateToggle(VisualPage, "Distancia", Config.ESP, "Distance")
CreateToggle(VisualPage, "Barra de vida", Config.ESP, "Health")
CreateToggle(VisualPage, "Tracer", Config.ESP, "Tracer")
CreateToggle(VisualPage, "Punto en la cabeza", Config.ESP, "HeadDot")
CreateToggle(VisualPage, "Chams (Highlight)", Config.ESP, "Chams")
CreateToggle(VisualPage, "Ignorar equipo", Config.ESP, "TeamCheck")
CreateSlider(VisualPage, "Distancia máxima", Config.ESP, "MaxDist", 50, 2000, false)

Section(ItemsPage, "ESP DE ITEMS")
CreateToggle(ItemsPage, "Activar Item ESP", Config.Items, "Enabled")
CreateToggle(ItemsPage, "Mostrar nombre", Config.Items, "Text")
CreateToggle(ItemsPage, "Detectar pickups (ProximityPrompt)", Config.Items, "Prompts")
CreateSlider(ItemsPage, "Distancia máxima", Config.Items, "MaxDist", 20, 800, false)
new("TextLabel", {
    Size = UDim2.new(1, 0, 0, 50), BackgroundTransparency = 1,
    Text = "Detecta armas tiradas (Tool) y pickups con ProximityPrompt, además de partes con nombre de item. Si algo no aparece, apaga 'Detectar pickups' y avísame.",
    TextColor3 = SUB, Font = Enum.Font.Gotham, TextSize = 11, TextWrapped = true,
    TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, Parent = ItemsPage,
})

Section(AimbotPage, "AIMBOT")
CreateToggle(AimbotPage, "Activar Aimbot", Config.Aimbot, "Enabled")
CreateKeybind(AimbotPage, "Tecla de aim", Config.Aimbot, "Key")
CreateSlider(AimbotPage, "FOV", Config.Aimbot, "FOV", 20, 400, false)
CreateSlider(AimbotPage, "Suavizado", Config.Aimbot, "Smooth", 0.02, 1, true)
CreateSlider(AimbotPage, "Predicción", Config.Aimbot, "Prediction", 0, 0.4, true)
CreateToggle(AimbotPage, "Ignorar equipo", Config.Aimbot, "TeamCheck")
CreateToggle(AimbotPage, "Solo visibles", Config.Aimbot, "VisibleOnly")

Section(SettingsPage, "CONFIGURACIÓN")
CreateButton(SettingsPage, "Guardar config", function()
    local ok = pcall(function()
        if makefolder and isfolder and not isfolder(SAVE_DIR) then makefolder(SAVE_DIR) end
        local lines = {}
        for sec, t in pairs(Config) do
            for k, v in pairs(t) do
                if typeof(v) == "EnumItem" then
                    table.insert(lines, sec .. "." .. k .. "=" .. v.Name)
                else
                    table.insert(lines, sec .. "." .. k .. "=" .. tostring(v))
                end
            end
        end
        writefile(SAVE_PATH, table.concat(lines, "\n"))
    end)
    Notify(ok and "Config guardada" or "Error al guardar")
end)

CreateButton(SettingsPage, "Cargar config", function()
    if not (isfile and isfile(SAVE_PATH)) then Notify("No hay config guardada"); return end
    local ok = pcall(function()
        for line in readfile(SAVE_PATH):gmatch("[^\r\n]+") do
            local sec, k, v = line:match("^(%w+)%.(%w+)=(.+)$")
            if sec and Config[sec] and Config[sec][k] ~= nil then
                if v == "true" then Config[sec][k] = true
                elseif v == "false" then Config[sec][k] = false
                elseif tonumber(v) then Config[sec][k] = tonumber(v)
                else
                    local o, kc = pcall(function() return Enum.KeyCode[v] end)
                    if o and kc then Config[sec][k] = kc end
                end
            end
        end
    end)
    for _, f in ipairs(Refresh) do pcall(f) end
    Notify(ok and "Config cargada" or "Config dañada")
end)

CreateButton(SettingsPage, "Restablecer", function()
    Config.ESP.Enabled = false
    Config.ESP.Box, Config.ESP.Name, Config.ESP.Distance, Config.ESP.Health = true, true, true, true
    Config.ESP.Tracer, Config.ESP.HeadDot, Config.ESP.Chams, Config.ESP.Skeleton = false, false, false, false
    Config.ESP.TeamCheck, Config.ESP.MaxDist = true, 600
    Config.Items.Enabled, Config.Items.Text, Config.Items.Prompts, Config.Items.MaxDist = false, true, true, 300
    Config.Aimbot.Enabled, Config.Aimbot.Key = false, Enum.KeyCode.E
    Config.Aimbot.FOV, Config.Aimbot.Smooth, Config.Aimbot.Prediction = 130, 0.18, 0.12
    Config.Aimbot.TeamCheck, Config.Aimbot.VisibleOnly = true, true
    Config.Settings.MenuKey = Enum.KeyCode.Insert
    for _, f in ipairs(Refresh) do pcall(f) end
    Notify("Config restablecida")
end)

Section(SettingsPage, "INTERFAZ")
CreateKeybind(SettingsPage, "Tecla del menú", Config.Settings, "MenuKey")
new("TextLabel", {
    Size = UDim2.new(1, 0, 0, 50), BackgroundTransparency = 1,
    Text = "INSERT para mostrar u ocultar el panel.\nArrastra desde la barra superior.",
    TextColor3 = SUB, Font = Enum.Font.Gotham, TextSize = 11,
    TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, Parent = SettingsPage,
})

pages.visual.Page.Visible = true
pages.visual.Btn.BackgroundColor3 = BG
pages.visual.Btn.TextColor3 = ACCENT

local minimized = false
MinBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    Main:TweenSize(minimized and UDim2.new(0, 500, 0, 44) or UDim2.new(0, 500, 0, 380),
        Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true)
end)
CloseBtn.MouseButton1Click:Connect(function() gui.Enabled = false end)

-- ============ FOV CIRCLE ============
local FOVCircle = Drawing.new("Circle")
FOVCircle.Thickness = 1
FOVCircle.NumSides = 60
FOVCircle.Color = ACCENT
FOVCircle.Filled = false
FOVCircle.Transparency = 0.6
FOVCircle.Visible = false

-- ============ ESQUELETO ============
local R15_BONES = {
    {"Head","UpperTorso"}, {"UpperTorso","LowerTorso"},
    {"UpperTorso","LeftUpperArm"}, {"LeftUpperArm","LeftLowerArm"}, {"LeftLowerArm","LeftHand"},
    {"UpperTorso","RightUpperArm"}, {"RightUpperArm","RightLowerArm"}, {"RightLowerArm","RightHand"},
    {"LowerTorso","LeftUpperLeg"}, {"LeftUpperLeg","LeftLowerLeg"}, {"LeftLowerLeg","LeftFoot"},
    {"LowerTorso","RightUpperLeg"}, {"RightUpperLeg","RightLowerLeg"}, {"RightLowerLeg","RightFoot"},
}
local R6_BONES = {
    {"Head","Torso"}, {"Torso","Left Arm"}, {"Torso","Right Arm"},
    {"Torso","Left Leg"}, {"Torso","Right Leg"},
}

-- ============ ESP ============
local espData = {}

local function clearESP(plr)
    local d = espData[plr]
    if not d then return end
    for _, o in pairs(d) do
        if typeof(o) == "table" then
            for _, l in ipairs(o) do l:Remove() end
        elseif typeof(o) == "Instance" then o:Destroy()
        else o:Remove() end
    end
    espData[plr] = nil
end

local function createESP(plr)
    local d = {}
    d.Box = Drawing.new("Square"); d.Box.Thickness = 1; d.Box.Filled = false; d.Box.Color = ACCENT
    d.HealthBg = Drawing.new("Square"); d.HealthBg.Filled = true; d.HealthBg.Color = Color3.fromRGB(20, 20, 26)
    d.Health = Drawing.new("Square"); d.Health.Filled = true; d.Health.Color = GREEN
    d.Name = Drawing.new("Text"); d.Name.Size = 13; d.Name.Center = true; d.Name.Outline = true; d.Name.Color = Color3.new(1, 1, 1)
    d.Distance = Drawing.new("Text"); d.Distance.Size = 11; d.Distance.Center = true; d.Distance.Outline = true; d.Distance.Color = SUB
    d.Tracer = Drawing.new("Line"); d.Tracer.Thickness = 1; d.Tracer.Color = ACCENT
    d.HeadDot = Drawing.new("Circle"); d.HeadDot.Radius = 3; d.HeadDot.Filled = true; d.HeadDot.Color = ACCENT
    d.Skel = {}
    d.Highlight = Instance.new("Highlight")
    d.Highlight.FillColor = ACCENT
    d.Highlight.FillTransparency = 0.65
    d.Highlight.OutlineColor = ACCENT
    d.Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    d.Highlight.Enabled = false
    espData[plr] = d
end

local function hideAll(d)
    for _, o in pairs(d) do
        if typeof(o) == "table" then
            for _, l in ipairs(o) do l.Visible = false end
        elseif typeof(o) == "Instance" then o.Enabled = false
        else o.Visible = false end
    end
end

RunService.RenderStepped:Connect(function()
    local on = Config.ESP.Enabled

    for _, plr in ipairs(Players:GetPlayers()) do
        if plr == LP then continue end

        local d = espData[plr]
        if not d then createESP(plr); d = espData[plr] end

        local char = plr.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local head = char and char:FindFirstChild("Head")

        local ok = on and hrp and hum and hum.Health > 0
        if ok and Config.ESP.TeamCheck and plr.Team and plr.Team == LP.Team then ok = false end
        if ok and (Camera.CFrame.Position - hrp.Position).Magnitude > Config.ESP.MaxDist then ok = false end

        if not ok then hideAll(d); continue end

        local top, on1 = Camera:WorldToViewportPoint((head or hrp).Position + Vector3.new(0, 0.4, 0))
        local bottom, on2 = Camera:WorldToViewportPoint(hrp.Position - Vector3.new(0, 3, 0))
        if not (on1 and on2) then hideAll(d); continue end

        local h = math.abs(bottom.Y - top.Y)
        local w = h * 0.55
        local x = top.X - w / 2
        local y = top.Y
        local dist = math.floor((Camera.CFrame.Position - hrp.Position).Magnitude + 0.5)

        d.Box.Visible = Config.ESP.Box
        d.Box.Size = Vector2.new(w, h)
        d.Box.Position = Vector2.new(x, y)

        d.Name.Visible = Config.ESP.Name
        d.Name.Text = plr.Name
        d.Name.Position = Vector2.new(top.X, y - 16)

        d.Distance.Visible = Config.ESP.Distance
        d.Distance.Text = dist .. "m"
        d.Distance.Position = Vector2.new(top.X, y + h + 2)

        d.HealthBg.Visible = Config.ESP.Health
        d.Health.Visible = Config.ESP.Health
        if Config.ESP.Health then
            local ratio = math.clamp(hum.Health / hum.MaxHealth, 0, 1)
            d.HealthBg.Size = Vector2.new(3, h)
            d.HealthBg.Position = Vector2.new(x - 6, y)
            d.Health.Size = Vector2.new(3, h * ratio)
            d.Health.Position = Vector2.new(x - 6, y + (h - h * ratio))
            d.Health.Color = GREEN:Lerp(Color3.fromRGB(220, 60, 60), 1 - ratio)
        end

        d.Tracer.Visible = Config.ESP.Tracer
        if Config.ESP.Tracer then
            local vp = Camera.ViewportSize
            d.Tracer.From = Vector2.new(vp.X / 2, vp.Y)
            d.Tracer.To = Vector2.new(top.X, y + h)
        end

        d.HeadDot.Visible = Config.ESP.HeadDot
        d.HeadDot.Position = Vector2.new(top.X, y)

        if Config.ESP.Skeleton then
            local rig = char:FindFirstChild("UpperTorso") and R15_BONES
                or (char:FindFirstChild("Torso") and R6_BONES) or nil
            if rig then
                if #d.Skel ~= #rig then
                    for _, l in ipairs(d.Skel) do l:Remove() end
                    d.Skel = {}
                    for _ = 1, #rig do
                        local l = Drawing.new("Line")
                        l.Thickness = 1
                        l.Color = ACCENT
                        d.Skel[#d.Skel + 1] = l
                    end
                end
                for i, pair in ipairs(rig) do
                    local a, b = char:FindFirstChild(pair[1]), char:FindFirstChild(pair[2])
                    local l = d.Skel[i]
                    if a and b then
                        local p1, o1 = Camera:WorldToViewportPoint(a.Position)
                        local p2, o2 = Camera:WorldToViewportPoint(b.Position)
                        l.Visible = o1 and o2
                        l.From = Vector2.new(p1.X, p1.Y)
                        l.To = Vector2.new(p2.X, p2.Y)
                    else
                        l.Visible = false
                    end
                end
            end
        else
            for _, l in ipairs(d.Skel) do l.Visible = false end
        end

        d.Highlight.Enabled = Config.ESP.Chams
        d.Highlight.Parent = Config.ESP.Chams and char or nil
    end
end)

-- ============ ITEM ESP (BRUTAL PVP) ============
local WEAPON_WORDS = {
    "tool", "weapon", "sword", "axe", "katana", "hammer", "spear", "bow", "gun",
    "pistol", "rifle", "shotgun", "sniper", "shield", "armor", "helmet", "potion",
    "health", "medkit", "coin", "cash", "money", "gem", "chest", "crate", "key",
    "drop", "pickup", "item", "pet", "egg",
}
local itemDraw = {}

local function matchesItem(name)
    local n = name:lower()
    for _, w in ipairs(WEAPON_WORDS) do
        if n:find(w, 1, true) then return true end
    end
    return false
end

local function isCharacterPart(inst)
    local model = inst:FindFirstAncestorOfClass("Model")
    if model and Players:GetPlayerFromCharacter(model) then return true end
    return false
end

local function entityOf(inst)
    if inst:IsA("ProximityPrompt") then return inst.Parent end
    local tool = inst:FindFirstAncestorOfClass("Tool")
    if tool then return tool end
    return inst
end

local function posOf(inst)
    if inst:IsA("BasePart") then return inst.Position end
    if inst:IsA("Model") or inst:IsA("Tool") then
        local ok, cf = pcall(function() return inst:GetPivot() end)
        if ok and cf then return cf.Position end
        local part = inst:FindFirstChild("Handle") or inst:FindFirstChildWhichIsA("BasePart")
        if part then return part.Position end
    end
    return nil
end

local function isItem(inst)
    if inst:IsA("ProximityPrompt") then
        if not Config.Items.Prompts then return false end
        local p = inst.Parent
        return p ~= nil and not isCharacterPart(p) and posOf(p) ~= nil
    end
    if inst:IsA("Tool") then
        return not isCharacterPart(inst) and inst.Parent ~= nil
    end
    if inst:IsA("BasePart") then
        return not isCharacterPart(inst) and matchesItem(inst.Name)
    end
    return false
end

local function clearItem(entity)
    local d = itemDraw[entity]
    if not d then return end
    d.Label:Remove()
    itemDraw[entity] = nil
end

local function clearAllItems()
    for entity in pairs(itemDraw) do clearItem(entity) end
end

task.spawn(function()
    while true do
        if Config.Items.Enabled then
            local found, count = {}, 0
            for _, inst in ipairs(workspace:GetDescendants()) do
                if count >= 200 then break end
                if isItem(inst) then
                    local entity = entityOf(inst)
                    if entity and not found[entity] then
                        local pos = posOf(entity)
                        if pos and (Camera.CFrame.Position - pos).Magnitude <= Config.Items.MaxDist then
                            found[entity] = true
                            count += 1
                            if not itemDraw[entity] then
                                local l = Drawing.new("Text")
                                l.Size = 12
                                l.Center = true
                                l.Outline = true
                                l.Color = GOLD
                                itemDraw[entity] = { Label = l }
                            end
                        end
                    end
                end
            end
            for entity in pairs(itemDraw) do
                if not found[entity] then clearItem(entity) end
            end
        elseif next(itemDraw) then
            clearAllItems()
        end
        task.wait(0.5)
    end
end)

RunService.RenderStepped:Connect(function()
    if not Config.Items.Enabled then return end
    for entity, d in pairs(itemDraw) do
        local pos = entity.Parent and posOf(entity)
        if pos then
            local sp, onScreen = Camera:WorldToViewportPoint(pos)
            if onScreen then
                d.Label.Visible = Config.Items.Text
                d.Label.Text = entity.Name
                d.Label.Position = Vector2.new(sp.X, sp.Y)
            else
                d.Label.Visible = false
            end
        else
            clearItem(entity)
        end
    end
end)

-- ============ AIMBOT ============
local function getClosest()
    local mouse = UserInputService:GetMouseLocation()
    local best, bestDist = nil, Config.Aimbot.FOV

    for _, plr in ipairs(Players:GetPlayers()) do
        if plr == LP then continue end
        if Config.Aimbot.TeamCheck and plr.Team and plr.Team == LP.Team then continue end

        local char = plr.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local head = char and char:FindFirstChild("Head")
        if not (hrp and hum and hum.Health > 0) then continue end

        local target = (head or hrp).Position
        local sp, onScreen = Camera:WorldToViewportPoint(target)
        if not onScreen then continue end

        local d = (Vector2.new(sp.X, sp.Y) - mouse).Magnitude
        if d < bestDist then
            if Config.Aimbot.VisibleOnly then
                local params = RaycastParams.new()
                params.FilterType = Enum.RaycastFilterType.Exclude
                params.FilterDescendantsInstances = { LP.Character, char }
                if workspace:Raycast(Camera.CFrame.Position, target - Camera.CFrame.Position, params) then continue end
            end
            best, bestDist = plr, d
        end
    end
    return best
end

RunService.RenderStepped:Connect(function()
    if Config.Aimbot.Enabled then
        local m = UserInputService:GetMouseLocation()
        FOVCircle.Position = Vector2.new(m.X, m.Y)
        FOVCircle.Radius = Config.Aimbot.FOV
        FOVCircle.Visible = true
    else
        FOVCircle.Visible = false
    end

    if Config.Aimbot.Enabled and UserInputService:IsKeyDown(Config.Aimbot.Key) then
        local target = getClosest()
        if target and target.Character then
            local hrp = target.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
                local aim = hrp.Position + (hrp.AssemblyLinearVelocity * Config.Aimbot.Prediction)
                Camera.CFrame = Camera.CFrame:Lerp(CFrame.lookAt(Camera.CFrame.Position, aim), Config.Aimbot.Smooth)
            end
        end
    end
end)

-- ============ CONEXIONES ============
for _, p in ipairs(Players:GetPlayers()) do
    if p ~= LP then p.CharacterRemoving:Connect(function() clearESP(p) end) end
end
Players.PlayerAdded:Connect(function(p)
    if p ~= LP then p.CharacterRemoving:Connect(function() clearESP(p) end) end
end)
Players.PlayerRemoving:Connect(function(p) clearESP(p) end)

UserInputService.InputBegan:Connect(function(i, gpe)
    if gpe then return end
    if i.KeyCode == Config.Settings.MenuKey then gui.Enabled = not gui.Enabled end
end)

if isfile and isfile(SAVE_PATH) then
    local ok = pcall(function()
        for line in readfile(SAVE_PATH):gmatch("[^\r\n]+") do
            local sec, k, v = line:match("^(%w+)%.(%w+)=(.+)$")
            if sec and Config[sec] and Config[sec][k] ~= nil then
                if v == "true" then Config[sec][k] = true
                elseif v == "false" then Config[sec][k] = false
                elseif tonumber(v) then Config[sec][k] = tonumber(v)
                else
                    local o, kc = pcall(function() return Enum.KeyCode[v] end)
                    if o and kc then Config[sec][k] = kc end
                end
            end
        end
    end)
    if ok then for _, f in ipairs(Refresh) do pcall(f) end end
end

Notify("NOX CHEAT cargado")
