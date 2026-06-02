-- BROOKHAVEN HP | LANGSUNG JALAN ✅
local UIS = game:GetService("UserInputService")
local RS = game:GetService("RunService")
local LP = game:GetService("Players").LocalPlayer
local Cam = workspace.CurrentCamera

-- MENU
local SG = Instance.new("ScreenGui")
SG.Parent = LP.PlayerGui
SG.ResetOnSpawn = false

local F = Instance.new("Frame")
F.Parent = SG
F.Size = UDim2.new(0,180,0,280)
F.Position = UDim2.new(0.02,0,0.02,0)
F.BackgroundColor3 = Color3.new(0.1,0.1,0.1)
F.Active = true
F.Draggable = true

local T = Instance.new("TextLabel")
T.Parent = F
T.Size = UDim2.new(1,0,0,30)
T.BackgroundColor3 = Color3.new(1,0,0.2)
T.Text = "KUASA HP"
T.TextColor3 = Color3.new(1,1,1)
T.Font = Enum.Font.GothamBold

local function Btn(nama, y)
    local b = Instance.new("TextButton")
    b.Parent = F
    b.Size = UDim2.new(0.9,0,0,40)
    b.Position = UDim2.new(0.05,0,0.08 + y*0.11,0)
    b.Text = nama
    b.BackgroundColor3 = Color3.new(0.2,0.2,0.2)
    b.TextColor3 = Color3.new(1,1,1)
    return b
end

local aktif = {Terbang=false, Lari=false, Dewa=false, Tembus=false, Ghaib=false}

local b1 = Btn("✈️ TERBANG",1)
b1.MouseButton1Click:Connect(function() aktif.Terbang=not aktif.Terbang b1.BackgroundColor3=aktif.Terbang and Color3.new(0,1,0) or Color3.new(0.2,0.2,0.2) end)

local b2 = Btn("⚡ KENCANG",2)
b2.MouseButton1Click:Connect(function() aktif.Lari=not aktif.Lari b2.BackgroundColor3=aktif.Lari and Color3.new(0,1,0) or Color3.new(0.2,0.2,0.2) end)

local b3 = Btn("🛡️ TAK MATI",3)
b3.MouseButton1Click:Connect(function() aktif.Dewa=not aktif.Dewa b3.BackgroundColor3=aktif.Dewa and Color3.new(0,1,0) or Color3.new(0.2,0.2,0.2) end)

local b4 = Btn("🧱 TEMBUS",4)
b4.MouseButton1Click:Connect(function() aktif.Tembus=not aktif.Tembus b4.BackgroundColor3=aktif.Tembus and Color3.new(0,1,0) or Color3.new(0.2,0.2,0.2) end)

local b5 = Btn("👻 GHAIB",5)
b5.MouseButton1Click:Connect(function() aktif.Ghaib=not aktif.Ghaib b5.BackgroundColor3=aktif.Ghaib and Color3.new(0,1,0) or Color3.new(0.2,0.2,0.2) end)

-- SISTEM
RS.RenderStepped:Connect(function()
    if not LP.Character then return end
    local C = LP.Character
    local H = C:FindFirstChildWhichIsA("Humanoid")
    local HRP = C:FindFirstChild("HumanoidRootPart")
    if not H or not HRP then return end

    -- TERBANG
    if aktif.Terbang then
        H.PlatformStand = true
        H.GravityScale = 0
        HRP.Velocity = Cam.CFrame.LookVector * 70
    else
        H.GravityScale = 1
        H.PlatformStand = false
    end

    -- KENCANG
    if aktif.Lari then
        H.WalkSpeed = 300
        H.JumpPower = 500
    else
        H.WalkSpeed = 16
        H.JumpPower = 50
    end

    -- TAK MATI
    if aktif.Dewa then
        H.Health = math.huge
        H.MaxHealth = math.huge
    end

    -- TEMBUS
    if aktif.Tembus then
        HRP.CanCollide = false
        for _,v in pairs(C:GetChildren()) do if v:IsA("BasePart") then v.CanCollide=false end end
    else
        HRP.CanCollide = true
        for _,v in pairs(C:GetChildren()) do if v:IsA("BasePart") then v.CanCollide=true end end
    end

    -- GHAIB
    if aktif.Ghaib then
        for _,v in pairs(C:GetDescendants()) do if v:IsA("BasePart") or v:IsA("Decal") then v.Transparency=1 end end
    else
        for _,v in pairs(C:GetDescendants()) do if v:IsA("BasePart") or v:IsA("Decal") then v.Transparency=0 end end
    end
end)
