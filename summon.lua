-- SPAWN ZOMBIE ASLI VIA REMOTE (TrollRemotes.SpawnZombie)
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local replicatedStorage = game:GetService("ReplicatedStorage")

-- Cari remote event SpawnZombie
local remoteSpawnZombie = replicatedStorage:FindFirstChild("Remotes"):FindFirstChild("TrollRemotes"):FindFirstChild("SpawnZombie")

if not remoteSpawnZombie then
    warn("❌ Remote SpawnZombie tidak ditemukan!")
    return
end

-- ========== GUI ==========
local coreGui = game:GetService("CoreGui")
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "ZombieSpawnerRemote"
screenGui.ResetOnSpawn = false
screenGui.Parent = coreGui

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 400, 0, 500)
mainFrame.Position = UDim2.new(0.5, -200, 0.5, -250)
mainFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
mainFrame.BackgroundTransparency = 0
mainFrame.BorderSizePixel = 4
mainFrame.BorderColor3 = Color3.fromRGB(255, 0, 0)
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.Position = UDim2.new(0, 0, 0, 0)
title.Text = "🧟 ZOMBIE SPAWNER (REMOTE) 🧟"
title.TextColor3 = Color3.fromRGB(255, 50, 50)
title.BackgroundColor3 = Color3.fromRGB(30, 0, 0)
title.Font = Enum.Font.GothamBold
title.TextSize = 22
title.Parent = mainFrame

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 35, 0, 35)
closeBtn.Position = UDim2.new(1, -40, 0, 5)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255,255,255)
closeBtn.BackgroundColor3 = Color3.fromRGB(200,0,0)
closeBtn.Font = Enum.Font.Bold
closeBtn.TextSize = 18
closeBtn.Parent = mainFrame
closeBtn.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)

-- Daftar player
local playerFrame = Instance.new("ScrollingFrame")
playerFrame.Size = UDim2.new(0.9, 0, 0, 200)
playerFrame.Position = UDim2.new(0.05, 0, 0, 55)
playerFrame.BackgroundColor3 = Color3.fromRGB(30,30,50)
playerFrame.BackgroundTransparency = 0
playerFrame.BorderSizePixel = 2
playerFrame.BorderColor3 = Color3.fromRGB(150,0,0)
playerFrame.Parent = mainFrame

local playerLayout = Instance.new("UIListLayout")
playerLayout.Parent = playerFrame
playerLayout.Padding = UDim.new(0, 6)

local status = Instance.new("TextLabel")
status.Size = UDim2.new(0.9, 0, 0, 40)
status.Position = UDim2.new(0.05, 0, 0, 270)
status.Text = "Pilih target player"
status.TextColor3 = Color3.fromRGB(255,200,100)
status.BackgroundColor3 = Color3.fromRGB(0,0,0)
status.Font = Enum.Font.SourceSansBold
status.TextSize = 14
status.Parent = mainFrame

local jumlahBox = Instance.new("TextBox")
jumlahBox.Size = UDim2.new(0.4, 0, 0, 40)
jumlahBox.Position = UDim2.new(0.05, 0, 0, 320)
jumlahBox.Text = "5"
jumlahBox.PlaceholderText = "Jumlah"
jumlahBox.BackgroundColor3 = Color3.fromRGB(60,60,80)
jumlahBox.TextColor3 = Color3.fromRGB(255,255,255)
jumlahBox.Font = Enum.Font.SourceSansBold
jumlahBox.TextSize = 18
jumlahBox.Parent = mainFrame

local modeBox = Instance.new("TextBox")
modeBox.Size = UDim2.new(0.4, 0, 0, 40)
modeBox.Position = UDim2.new(0.55, 0, 0, 320)
modeBox.Text = "1"
modeBox.PlaceholderText = "Mode (1-4)"
modeBox.BackgroundColor3 = Color3.fromRGB(60,60,80)
modeBox.TextColor3 = Color3.fromRGB(255,255,255)
modeBox.Font = Enum.Font.SourceSansBold
modeBox.TextSize = 18
modeBox.Parent = mainFrame

local spawnBtn = Instance.new("TextButton")
spawnBtn.Size = UDim2.new(0.8, 0, 0, 50)
spawnBtn.Position = UDim2.new(0.1, 0, 0, 380)
spawnBtn.Text = "🧟 SPAWN ZOMBIE 🧟"
spawnBtn.TextColor3 = Color3.fromRGB(255,255,255)
spawnBtn.BackgroundColor3 = Color3.fromRGB(200,0,0)
spawnBtn.Font = Enum.Font.GothamBold
spawnBtn.TextSize = 20
spawnBtn.Parent = mainFrame

local resultLabel = Instance.new("TextLabel")
resultLabel.Size = UDim2.new(0.9, 0, 0, 50)
resultLabel.Position = UDim2.new(0.05, 0, 0, 445)
resultLabel.Text = "Ready"
resultLabel.TextColor3 = Color3.fromRGB(0,255,0)
resultLabel.BackgroundColor3 = Color3.fromRGB(0,0,0)
resultLabel.BackgroundTransparency = 0
resultLabel.Font = Enum.Font.SourceSans
resultLabel.TextSize = 12
resultLabel.Parent = mainFrame

local selectedPlayer = nil

-- Fungsi memanggil remote dengan berbagai mode percobaan
local function callSpawnZombie(targetPlayer, jumlah)
    if not targetPlayer then
        resultLabel.Text = "❌ Pilih target dulu!"
        return false
    end
    
    local mode = tonumber(modeBox.Text) or 1
    local success = false
    
    -- Mode 1: Kirim nama target (string) dan jumlah
    if mode == 1 then
        remoteSpawnZombie:FireServer(targetPlayer.Name, jumlah)
        resultLabel.Text = "📡 Mode 1: FireServer(name, jumlah)"
        success = true
    -- Mode 2: Kirim player object dan jumlah
    elseif mode == 2 then
        remoteSpawnZombie:FireServer(targetPlayer, jumlah)
        resultLabel.Text = "📡 Mode 2: FireServer(player, jumlah)"
        success = true
    -- Mode 3: Kirim nama target saja (tanpa jumlah)
    elseif mode == 3 then
        remoteSpawnZombie:FireServer(targetPlayer.Name)
        resultLabel.Text = "📡 Mode 3: FireServer(name)"
        success = true
    -- Mode 4: Kirim posisi target + jumlah
    elseif mode == 4 then
        local pos = targetPlayer.Character and targetPlayer.Character:FindFirstChild("HumanoidRootPart")
        if pos then
            remoteSpawnZombie:FireServer(pos.Position, jumlah)
            resultLabel.Text = "📡 Mode 4: FireServer(position, jumlah)"
            success = true
        else
            resultLabel.Text = "❌ Target tidak punya posisi"
            return false
        end
    else
        resultLabel.Text = "❌ Mode tidak valid (1-4)"
        return false
    end
    
    if success then
        LocalPlayer:Chat("🧟 Mencoba spawn zombie ke " .. targetPlayer.Name .. " (mode " .. mode .. ")", "All")
    end
    return true
end

-- Refresh daftar player
local function refreshPlayerList()
    for _, child in pairs(playerFrame:GetChildren()) do
        if child:IsA("TextButton") then child:Destroy() end
    end
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then
            local btn = Instance.new("TextButton")
            btn.Size = UDim2.new(1, -10, 0, 38)
            btn.Text = "👤 " .. p.Name
            if selectedPlayer == p then
                btn.BackgroundColor3 = Color3.fromRGB(180,0,0)
            else
                btn.BackgroundColor3 = Color3.fromRGB(50,50,80)
            end
            btn.BackgroundTransparency = 0
            btn.TextColor3 = Color3.fromRGB(255,255,255)
            btn.Font = Enum.Font.SourceSansBold
            btn.TextSize = 16
            btn.Parent = playerFrame
            btn.MouseButton1Click:Connect(function()
                selectedPlayer = p
                status.Text = "🎯 Target: " .. p.Name
                refreshPlayerList()
            end)
        end
    end
    local canvasY = playerLayout.AbsoluteContentSize.Y
    playerFrame.CanvasSize = UDim2.new(0,0,0, canvasY + 10)
end

spawnBtn.MouseButton1Click:Connect(function()
    if not selectedPlayer then
        resultLabel.Text = "⚠️ Pilih target terlebih dahulu!"
        return
    end
    local jumlah = tonumber(jumlahBox.Text) or 5
    if jumlah < 1 then jumlah = 1 end
    if jumlah > 20 then jumlah = 20 end
    callSpawnZombie(selectedPlayer, jumlah)
end)

refreshPlayerList()
LocalPlayer:Chat("🔥 Remote Zombie Spawner aktif! Coba mode 1-4 hingga zombie muncul.", "All")