-- [[ AEC GHOST SENTINEL V9 - JOAQUIN PRIVATE BUILD ]]
-- [[ BY CACAO DEV - 2026 ]]

local P = game:GetService("Players")
local TS = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local HS = game:GetService("HttpService")
local RS = game:GetService("ReplicatedStorage")
local lp = P.LocalPlayer

-- CONFIGURACIÓN AEC
local AEC_LOGO = "rbxassetid://153026852" -- Tu logo AEC
local API_KEY = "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"

-- 1. INTRO AEC (Logo + Code Searched)
local function runIntro()
    local ig = Instance.new("ScreenGui", lp.PlayerGui)
    local frame = Instance.new("Frame", ig)
    frame.Size, frame.Position = UDim2.new(0, 300, 0, 100), UDim2.new(0.5, -150, 0.4, -50)
    frame.BackgroundColor3, frame.BorderSizePixel = Color3.fromRGB(10, 10, 10), 0
    Instance.new("UICorner", frame)
    local st = Instance.new("UIStroke", frame) st.Color = Color3.fromRGB(0, 255, 150)

    local icon = Instance.new("ImageLabel", frame)
    icon.Size, icon.Position = UDim2.new(0, 50, 0, 50), UDim2.new(0.05, 0, 0.25, 0)
    icon.Image, icon.BackgroundTransparency = "rbxassetid://18545806653", 1 -- Icono Checkmark

    local title = Instance.new("TextLabel", frame)
    title.Text, title.Position = "Code searched ✔", UDim2.new(0.3, 0, 0.2, 0)
    title.Size, title.TextColor3 = UDim2.new(0.6, 0, 0.3, 0), Color3.new(1, 1, 1)
    title.Font, title.TextXAlignment = Enum.Font.Code, "Left"

    local sub = Instance.new("TextLabel", frame)
    sub.Text, sub.Position = "Searched \"√\"", UDim2.new(0.3, 0, 0.5, 0)
    sub.Size, sub.TextColor3 = UDim2.new(0.6, 0, 0.2, 0), Color3.fromRGB(150, 150, 150)
    sub.Font, sub.TextXAlignment = Enum.Font.Code, "Left"

    local bar = Instance.new("Frame", frame)
    bar.Size, bar.Position = UDim2.new(0, 0, 0, 4), UDim2.new(0.05, 0, 0.85, 0)
    bar.BackgroundColor3 = Color3.fromRGB(0, 255, 150)
    TS:Create(bar, TweenInfo.new(1.5), {Size = UDim2.new(0.9, 0, 0, 4)}):Play()
    
    task.wait(2) ig:Destroy()
end
runIntro()

-- 2. GUI PRINCIPAL (Estilo Hacker Hub)
local sg = Instance.new("ScreenGui", lp.PlayerGui)
local main = Instance.new("Frame", sg)
main.Size, main.Position = UDim2.new(0, 550, 0, 350), UDim2.new(0.5, -275, 0.5, -175)
main.BackgroundColor3, main.BorderSizePixel = Color3.fromRGB(5, 5, 5), 0
Instance.new("UICorner", main)
local border = Instance.new("UIStroke", main) border.Color = Color3.fromRGB(0, 255, 150)

-- LOGO AEC EN EL CENTRO
local bigLogo = Instance.new("ImageLabel", main)
bigLogo.Size, bigLogo.Position = UDim2.new(0, 180, 0, 180), UDim2.new(0.4, -40, 0.5, -90)
bigLogo.Image, bigLogo.BackgroundTransparency, bigLogo.ImageTransparency = AEC_LOGO, 1, 0.7

-- SIDEBAR PESTAÑAS
local side = Instance.new("Frame", main)
side.Size, side.BackgroundColor3 = UDim2.new(0, 120, 1, 0), Color3.fromRGB(15, 15, 15)
Instance.new("UICorner", side)

local function addTab(name, pos)
    local b = Instance.new("TextButton", side)
    b.Size, b.Position = UDim2.new(0.9, 0, 0, 35), UDim2.new(0.05, 0, 0, pos)
    b.Text, b.BackgroundColor3, b.TextColor3 = name, Color3.fromRGB(25, 25, 25), Color3.new(1, 1, 1)
    b.Font = Enum.Font.Code
    Instance.new("UICorner", b)
    return b
end

local tabMain = addTab("Main", 50)
local tabAI = addTab("GHOST AI", 90)
local tabMods = addTab("Elite Mods", 130)

-- BOTONES DE ACCIÓN (Estilo Hacker)
local container = Instance.new("Frame", main)
container.Size, container.Position = UDim2.new(0.7, 0, 0.8, 0), UDim2.new(0.25, 0, 0.15, 0)
container.BackgroundTransparency = 1

local function createOpt(txt, pos, callback)
    local b = Instance.new("TextButton", container)
    b.Size, b.Position = UDim2.new(0, 180, 0, 35), pos
    b.Text = "[ ] " .. txt
    b.BackgroundColor3, b.TextColor3 = Color3.fromRGB(15, 15, 15), Color3.new(1, 1, 1)
    b.Font, b.TextXAlignment = Enum.Font.Code, "Left"
    Instance.new("UICorner", b)
    local on = false
    b.MouseButton1Click:Connect(function()
        on = not on
        b.Text = on and "[✔] " .. txt or "[ ] " .. txt
        b.TextColor3 = on and Color3.fromRGB(0, 255, 150) or Color3.new(1, 1, 1)
        callback(on)
    end)
end

-- FUNCIONES ELITE
createOpt("RUN SENTINEL", UDim2.new(0, 0, 0, 0), function(s) _G.Sentinel = s end)
createOpt("GHOST AI", UDim2.new(0, 200, 0, 0), function(s) _G.AI = s end)
createOpt("ANTI-FLING", UDim2.new(0, 0, 0, 50), function(s)
    task.spawn(function()
        while s do
            if lp.Character then
                for _, v in pairs(lp.Character:GetDescendants()) do
                    if v:IsA("BasePart") then v.CanCollide = false end
                end
            end
            task.wait(0.1)
        end
    end)
end)
createOpt("GODMODE", UDim2.new(0, 200, 0, 50), function(s)
    if s then lp.Character.Humanoid.MaxHealth = math.huge lp.Character.Humanoid.Health = math.huge
    else lp.Character.Humanoid.MaxHealth = 100 end
end)

-- MINIMIZAR Y MOVER (Drag)
local isMin = false
local function toggle()
    isMin = not isMin
    main:TweenSize(isMin and UDim2.new(0, 550, 0, 35) or UDim2.new(0, 550, 0, 350), "Out", "Quart", 0.3, true)
    container.Visible, side.Visible, bigLogo.Visible = not isMin, not isMin, not isMin
end

UIS.InputBegan:Connect(function(i) if i.KeyCode == Enum.KeyCode.M then toggle() end end)

local d, ds, sp
main.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 then d, ds, sp = true, i.Position, main.Position end
end)
UIS.InputChanged:Connect(function(i)
    if d and i.UserInputType == Enum.UserInputType.MouseMovement then
        local del = i.Position - ds
        main.Position = UDim2.new(sp.X.Scale, sp.X.Offset + del.X, sp.Y.Scale, sp.Y.Offset + del.Y)
    end
end)
UIS.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then d = false end end)
