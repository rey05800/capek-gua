-- ==============================================
-- 🟢 JABAR HUB AUTO FULLY
-- Tampilan & Fungsi Sesuai Contoh
-- Target MS: 1 - 50
-- ==============================================
if not game:IsLoaded() then game.Loaded:Wait() end

-- Services
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local VirtualInputManager = game:GetService("VirtualInputManager")
local UserInputService = game:GetService("UserInputService")

-- Hapus menu lama jika ada
if CoreGui:FindFirstChild("JabarHub_AutoFully") then
    CoreGui.JabarHub_AutoFully:Destroy()
    task.wait(0.2)
end

-- === TAMPILAN MENU ===
local Screen = Instance.new("ScreenGui")
Screen.Name = "JabarHub_AutoFully"
Screen.ResetOnSpawn = false
Screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
Screen.Parent = CoreGui

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 420, 0, 380)
Main.Position = UDim2.new(0.5, -210, 0.5, -190)
Main.BackgroundColor3 = Color3.fromRGB(18, 20, 28)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = Screen
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 10)

-- Judul Atas
local Title = Instance.new("TextLabel", Main)
Title.Size = UDim2.new(1, -20, 0, 30)
Title.Position = UDim2.new(0, 10, 0, 10)
Title.BackgroundTransparency = 1
Title.Text = "Pilih Apat • Koordinat tersimpan otomatis!"
Title.TextColor3 = Color3.fromRGB(220, 220, 220)
Title.Font = Enum.Font.GothamSemibold
Title.TextSize = 14
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Main

-- Bagian Koordinat
local LabelApat = Instance.new("TextLabel", Main)
LabelApat.Size = UDim2.new(0.5, 0, 0, 30)
LabelApat.Position = UDim2.new(0, 10, 0, 45)
LabelApat.BackgroundTransparency = 1
LabelApat.Text = "Apat Tujuan"
LabelApat.TextColor3 = Color3.fromRGB(200, 200, 200)
LabelApat.Font = Enum.Font.Gotham
LabelApat.TextSize = 14
LabelApat.TextXAlignment = Enum.TextXAlignment.Left
LabelApat.Parent = Main

local InfoTersimpan = Instance.new("TextLabel", Main)
InfoTersimpan.Size = UDim2.new(0.4, 0, 0, 30)
InfoTersimpan.Position = UDim2.new(0.5, 0, 0, 45)
InfoTersimpan.BackgroundTransparency = 1
InfoTersimpan.Text = "✓ Belum tersimpan"
InfoTersimpan.TextColor3 = Color3.fromRGB(180, 180, 180)
InfoTersimpan.Font = Enum.Font.GothamSemibold
InfoTersimpan.TextSize = 14
InfoTersimpan.TextXAlignment = Enum.TextXAlignment.Right
InfoTersimpan.Parent = Main

-- Input Simpan Koordinat
local InputPos = Instance.new("TextBox", Main)
InputPos.Size = UDim2.new(1, -20, 0, 30)
InputPos.Position = UDim2.new(0, 10, 0, 80)
InputPos.BackgroundColor3 = Color3.fromRGB(30, 32, 45)
InputPos.Text = "Ketik: Masak / Beli / Jual / Motor"
InputPos.TextColor3 = Color3.fromRGB(200, 200, 200)
InputPos.ClearTextOnFocus = true
InputPos.Font = Enum.Font.Gotham
InputPos.TextSize = 13
InputPos.Parent = Main
Instance.new("UICorner", InputPos).CornerRadius = UDim.new(0, 6)

local BtnSimpan = Instance.new("TextButton", Main)
BtnSimpan.Size = UDim2.new(1, -20, 0, 30)
BtnSimpan.Position = UDim2.new(0, 10, 0, 115)
BtnSimpan.BackgroundColor3 = Color3.fromRGB(35, 80, 150)
BtnSimpan.Text = "✅ Simpan Posisi Saat Ini"
BtnSimpan.TextColor3 = Color3.new(1,1,1)
BtnSimpan.Font = Enum.Font.GothamBold
BtnSimpan.TextSize = 13
BtnSimpan.Parent = Main
Instance.new("UICorner", BtnSimpan).CornerRadius = UDim.new(0, 6)

-- Bagian Target MS
local LabelTarget = Instance.new("TextLabel", Main)
LabelTarget.Size = UDim2.new(1, -20, 0, 30)
LabelTarget.Position = UDim2.new(0, 10, 0, 155)
LabelTarget.BackgroundTransparency = 1
LabelTarget.Text = "Target MS per loop (1 - 50)"
LabelTarget.TextColor3 = Color3.fromRGB(200, 200, 200)
LabelTarget.Font = Enum.Font.Gotham
LabelTarget.TextSize = 14
LabelTarget.TextXAlignment = Enum.TextXAlignment.Left
LabelTarget.Parent = Main

-- Tombol Kurang
local BtnKurang = Instance.new("TextButton", Main)
BtnKurang.Size = UDim2.new(0, 40, 0, 35)
BtnKurang.Position = UDim2.new(0, 10, 0, 190)
BtnKurang.BackgroundColor3 = Color3.fromRGB(35, 38, 50)
BtnKurang.Text = "−"
BtnKurang.TextColor3 = Color3.new(1,1,1)
BtnKurang.Font = Enum.Font.GothamBold
BtnKurang.TextSize = 18
BtnKurang.Parent = Main
Instance.new("UICorner", BtnKurang).CornerRadius = UDim.new(0, 6)

-- Tampilan Angka Target
local TextTarget = Instance.new("TextLabel", Main)
TextTarget.Size = UDim2.new(0, 60, 0, 35)
TextTarget.Position = UDim2.new(0, 55, 0, 190)
TextTarget.BackgroundColor3 = Color3.fromRGB(28, 30, 42)
TextTarget.Text = "10"
TextTarget.TextColor3 = Color3.fromRGB(255, 200, 0)
TextTarget.Font = Enum.Font.GothamBold
TextTarget.TextSize = 18
TextTarget.Parent = Main
Instance.new("UICorner", TextTarget).CornerRadius = UDim.new(0, 6)

-- Tombol Tambah
local BtnTambah = Instance.new("TextButton", Main)
BtnTambah.Size = UDim2.new(0, 40, 0, 35)
BtnTambah.Position = UDim2.new(0, 120, 0, 190)
BtnTambah.BackgroundColor3 = Color3.fromRGB(35, 38, 50)
BtnTambah.Text = "+"
BtnTambah.TextColor3 = Color3.new(1,1,1)
BtnTambah.Font = Enum.Font.GothamBold
BtnTambah.TextSize = 18
BtnTambah.Parent = Main
Instance.new("UICorner", BtnTambah).CornerRadius = UDim.new(0, 6)

-- Status
local Status = Instance.new("TextLabel", Main)
Status.Size = UDim2.new(1, -20, 0, 25)
Status.Position = UDim2.new(0, 10, 0, 235)
Status.BackgroundTransparency = 1
Status.Text = "Belum dimulai"
Status.TextColor3 = Color3.fromRGB(150, 150, 150)
Status.Font = Enum.Font.Gotham
Status.TextSize = 13
Status.TextXAlignment = Enum.TextXAlignment.Left
Status.Parent = Main

-- Tombol START FULLY
local BtnStart = Instance.new("TextButton", Main)
BtnStart.Size = UDim2.new(0.45, 0, 0, 45)
BtnStart.Position = UDim2.new(0, 10, 0, 265)
BtnStart.BackgroundColor3 = Color3.fromRGB(25, 45, 35)
BtnStart.Text = "START FULLY"
BtnStart.TextColor3 = Color3.fromRGB(50, 220, 100)
BtnStart.Font = Enum.Font.GothamBold
BtnStart.TextSize = 16
BtnStart.Parent = Main
Instance.new("UICorner", BtnStart).CornerRadius = UDim.new(0, 8)

-- Tombol STOP FULLY
local BtnStop = Instance.new("TextButton", Main)
BtnStop.Size = UDim2.new(0.45, 0, 0, 45)
BtnStop.Position = UDim2.new(0.52, 0, 0, 265)
BtnStop.BackgroundColor3 = Color3.fromRGB(45, 25, 35)
BtnStop.Text = "STOP FULLY"
BtnStop.TextColor3 = Color3.fromRGB(220, 50, 50)
BtnStop.Font = Enum.Font.GothamBold
BtnStop.TextSize = 16
BtnStop.Parent = Main
Instance.new("UICorner", BtnStop).CornerRadius = UDim.new(0, 8)

-- Info Bawah
local InfoBawah = Instance.new("TextLabel", Main)
InfoBawah.Size = UDim2.new(1, -20, 0, 25)
InfoBawah.Position = UDim2.new(0, 10, 0, 320)
InfoBawah.BackgroundTransparency = 1
InfoBawah.Text = "SAFE MODE • Auto (jika START/STOP)"
InfoBawah.TextColor3 = Color3.fromRGB(120, 120, 120)
InfoBawah.Font = Enum.Font.Gotham
InfoBawah.TextSize = 12
InfoBawah.TextXAlignment = Enum.TextXAlignment.Left
InfoBawah.Parent = Main

-- === VARIABEL & FUNGSI ===
local LocalPlayer = Players.LocalPlayer
local Running = false
local TargetMS = 10 -- Batas: 1 - 50
local POS = {
    Masak = Vector3.new(0,0,0),
    Beli = Vector3.new(0,0,0),
    Jual = Vector3.new(0,0,0),
    Motor = Vector3.new(0,0,0)
}

-- Fungsi dasar
local function GetChar()
    return LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
end

local function GetPos()
    local char = GetChar()
    return char and char:FindFirstChild("HumanoidRootPart") and char.HumanoidRootPart.Position or Vector3.new(0,0,0)
end

local function TekanE()
    pcall(function()
        VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.E, false, game)
        task.wait(0.08)
        VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, game)
        task.wait(0.2)
    end)
end

local function JalanKe(pos)
    if pos.Magnitude < 1 then return end
    local hum = GetChar() and GetChar():FindFirstChildOfClass("Humanoid")
    if hum then hum:MoveTo(pos) end
    while (GetPos() - pos).Magnitude > 4 and Running do task.wait(0.3) end
end

local function AmbilBarang(nama)
    local char = GetChar()
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local bag = LocalPlayer:FindFirstChild("Backpack")
    if not hum or not bag or hum.Health <= 0 then return false end
    if char:FindFirstChild(nama) then return true end
    local alat = bag:FindFirstChild(nama)
    if not alat then return false end
    hum:EquipTool(alat)
    task.wait(0.3)
    return true
end

local function HitungBarang(nama)
    local total = 0
    local bag = LocalPlayer:FindFirstChild("Backpack")
    local char = GetChar()
    if bag then
        for _,v in ipairs(bag:GetChildren()) do
            if v:IsA("Tool") and v.Name == nama then total += 1 end
        end
    end
    if char then
        for _,v in ipairs(char:GetChildren()) do
            if v:IsA("Tool") and v.Name == nama then total += 1 end
        end
    end
    return total
end

-- Fungsi update target MS
local function UpdateTarget()
    TextTarget.Text = tostring(TargetMS)
end

BtnKurang.MouseButton1Click:Connect(function()
    if TargetMS > 1 then
        TargetMS -= 1
        UpdateTarget()
    end
end)

BtnTambah.MouseButton1Click:Connect(function()
    if TargetMS < 50 then
        TargetMS += 1
        UpdateTarget()
    end
end)

-- Simpan koordinat
BtnSimpan.MouseButton1Click:Connect(function()
    local nama = InputPos.Text:gsub("^%s*(.-)%s*$", "%1")
    if nama == "" or nama:find("Ketik") then
        Status.Text = "⚠️ Masukkan nama posisi yang benar!"
        return
    end
    POS[nama] = GetPos()
    InfoTersimpan.Text = "✓ "..nama.." Tersimpan"
    InfoTersimpan.TextColor3 = Color3.fromRGB(50, 220, 100)
    Status.Text = "✅ Posisi "..nama.." disimpan!"
    InputPos.Text = "Ketik: Masak / Beli / Jual / Motor"
end)

-- === PROSES UTAMA AUTO FULLY ===
task.spawn(function()
    while true do
        task.wait(0.5)
        if not Running then continue end

        -- Cek semua posisi sudah tersimpan
        for _, pos in pairs(POS) do
            if pos.Magnitude < 1 then
                Status.Text = "⚠️ Simpan SEMUA posisi dulu!"
                Running = false
                break
            end
        end
        if not Running then continue end

        -- 1. Cek & beli bahan jika kurang
        if HitungBarang("Water") < 10 or HitungBarang("Sugar Block Bag") < 10 or HitungBarang("Gelatin") < 10 or HitungBarang("Empty Bag") < 15 then
            Status.Text = "🛒 Pergi beli bahan..."
            JalanKe(POS.Beli)
            for _ = 1, 4 do TekanE(); task.wait(0.7) end
            task.wait(2)
        end

        -- 2. Masak
        Status.Text = "🍳 Sedang memasak..."
        JalanKe(POS.Masak)

        if not AmbilBarang("Water") then Running = false; continue end
        TekanE()
        for _ = 1, 20 do if not Running then break end task.wait(1) end
        if not Running then continue end

        if not AmbilBarang("Sugar Block Bag") then Running = false; continue end
        TekanE()
        task.wait(1)

        if not AmbilBarang("Gelatin") then Running = false; continue end
        TekanE()
        task.wait(1)

        for _ = 1, 45 do if not Running then break end task.wait(1) end
        if not Running then continue end

        if not AmbilBarang("Empty Bag") then Running = false; continue end
        TekanE()
        task.wait(2)

        -- 3. Jual jika sudah mencapai target
        local jumlahMS = HitungBarang("Marshmallow Small") + HitungBarang("Marshmallow Medium") + HitungBarang("Marshmallow Large")
        if jumlahMS >= TargetMS then
            Status.Text = "🏍️ Pergi jual "..jumlahMS.." MS..."
            JalanKe(POS.Motor)
            TekanE()
            task.wait(1)
            JalanKe(POS.Jual)
            TekanE()
            task.wait(1)
            TekanE()
            task.wait(2)
            JalanKe(POS.Motor)
            TekanE()
            task.wait(1)
        end
    end
end)

-- Kontrol tombol
BtnStart.MouseButton1Click:Connect(function()
    Running = true
    BtnStart.BackgroundColor3 = Color3.fromRGB(20, 60, 40)
    BtnStop.BackgroundColor3 = Color3.fromRGB(45, 25, 35)
    Status.Text = "✅ Berjalan otomatis..."
end)

BtnStop.MouseButton1Click:Connect(function()
    Running = false
    BtnStart.BackgroundColor3 = Color3.fromRGB(25, 45, 35)
    BtnStop.BackgroundColor3 = Color3.fromRGB(60, 20, 30)
    Status.Text = "⏹️ Dihentikan"
end)

-- Sembunyi/Tampil Menu = Tekan K
UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == Enum.KeyCode.K then
        Main.Visible = not Main.Visible
    end
end)

print("✅ Jabar Hub AUTO FULLY Siap! Target MS: 1 - 50")
