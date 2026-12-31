--==================================================
-- AUTO SAL V0.3
-- WIND UI + SILENT AIM + STEV AUTO SHOOT
--==================================================

--==================================================
-- KOLOKO DEV INTRO
--==================================================
repeat task.wait() until game:IsLoaded()

do
    local Players = game:GetService("Players")
    local TweenService = game:GetService("TweenService")
    local CoreGui = game:GetService("CoreGui")
    local Lighting = game:GetService("Lighting")
    local SoundService = game:GetService("SoundService")
    local player = Players.LocalPlayer

    local intros = {
        "https://files.catbox.moe/zuid5n.mp3",
        "https://files.catbox.moe/z6eqnt.mp3",
        "https://files.catbox.moe/t0nlhv.mp3",
        "https://files.catbox.moe/mthg31.mp3",
        "https://files.catbox.moe/ddnbup.mp3",
        "https://files.catbox.moe/hg5cr4.mp3",
    }

    local indexFile = "KolokoMusicIndex"
    local currentIndex = 1
    pcall(function()
        if isfile and isfile(indexFile) then
            local n = tonumber(readfile(indexFile))
            if n and n >= 1 and n <= #intros then
                currentIndex = n
            end
        end
    end)

    local nextIndex = currentIndex % #intros + 1
    pcall(function()
        if writefile then writefile(indexFile, tostring(nextIndex)) end
    end)

    local songContent = game:HttpGet(intros[currentIndex])
    if writefile then writefile("KolokoIntro_cache", songContent) end

    local INTRO_DURATION = 9
    local blur = Instance.new("BlurEffect")
    blur.Size = 56
    blur.Parent = Lighting

    local introGui = Instance.new("ScreenGui")
    introGui.Name = "KOLOKO dev Intro"
    introGui.ResetOnSpawn = false
    introGui.IgnoreGuiInset = true
    introGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
    introGui.Parent = CoreGui

    local waveImage = Instance.new("ImageLabel")
    waveImage.Size = UDim2.new(0, 200, 0, 80)
    waveImage.Position = UDim2.new(0.5, -100, 0.3, -40)
    waveImage.BackgroundTransparency = 1
    waveImage.Image = "rbxassetid://6031098373"
    waveImage.ScaleType = Enum.ScaleType.Fit
    waveImage.ImageTransparency = 0.3
    waveImage.ZIndex = 105
    waveImage.Parent = introGui

    TweenService:Create(waveImage, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        ImageTransparency = 0.1
    }):Play()
    TweenService:Create(waveImage, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        Size = UDim2.new(0, 220, 0, 90)
    }):Play()

    local waveTag = Instance.new("TextLabel")
    waveTag.Size = UDim2.new(0, 450, 0, 80)
    waveTag.Position = UDim2.new(1, 50, 0.45, -40)
    waveTag.BackgroundTransparency = 1
    waveTag.Text = "KOLOKO"
    waveTag.Font = Enum.Font.SourceSansBold
    waveTag.TextSize = 72
    waveTag.TextColor3 = Color3.fromRGB(255, 0, 0)
    waveTag.TextStrokeColor3 = Color3.fromRGB(180, 0, 0)
    waveTag.TextStrokeTransparency = 0
    waveTag.TextXAlignment = Enum.TextXAlignment.Center
    waveTag.ZIndex = 110
    waveTag.Parent = introGui

    local ggTag = Instance.new("TextLabel")
    ggTag.Size = UDim2.new(0, 200, 0, 60)
    ggTag.Position = UDim2.new(0, -250, 0.56, -30)
    ggTag.BackgroundTransparency = 1
    ggTag.Text = "dev"
    ggTag.Font = Enum.Font.SourceSansBold
    ggTag.TextSize = 52
    ggTag.TextColor3 = Color3.fromRGB(255, 0, 0)
    ggTag.TextStrokeColor3 = Color3.fromRGB(180, 0, 0)
    ggTag.TextStrokeTransparency = 0.2
    ggTag.TextXAlignment = Enum.TextXAlignment.Center
    ggTag.ZIndex = 110
    ggTag.Parent = introGui

    local waveDeco = Instance.new("ImageLabel")
    waveDeco.Size = UDim2.new(0, 300, 0, 20)
    waveDeco.Position = UDim2.new(0.5, -150, 0.7, -10)
    waveDeco.BackgroundTransparency = 1
    waveDeco.Image = "rbxassetid://6031098373"
    waveDeco.ScaleType = Enum.ScaleType.Fit
    waveDeco.ImageTransparency = 0.5
    waveDeco.ZIndex = 105
    waveDeco.Parent = introGui

    TweenService:Create(waveDeco, TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        ImageTransparency = 0.2,
        Size = UDim2.new(0, 320, 0, 25)
    }):Play()

    local snd = Instance.new("Sound")
    snd.SoundId = getcustomasset("KolokoIntro_cache")
    snd.Volume = 10
    snd.Looped = false
    snd.Parent = SoundService
    snd:Play()

    TweenService:Create(waveTag, TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Position = UDim2.new(0.5, -225, 0.45, -40)
    }):Play()
    TweenService:Create(ggTag, TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Position = UDim2.new(0.5, -100, 0.56, -30)
    }):Play()

    task.wait(0.3)
    TweenService:Create(waveImage, TweenInfo.new(1, Enum.EasingStyle.Quad), {
        ImageTransparency = 0.3
    }):Play()

    task.wait(1.2)
    local blinkActive = true
    task.spawn(function()
        local startTime = tick()
        local visible = true
        while blinkActive and (tick() - startTime) < (INTRO_DURATION - 1.5) do
            task.wait(0.15)
            visible = not visible
            waveTag.TextTransparency = visible and 0 or 1
            ggTag.TextTransparency = visible and 0 or 0.5
            waveDeco.ImageTransparency = visible and 0.5 or 0.8
        end
    end)

    task.wait(INTRO_DURATION - 1.5)
    blinkActive = false
    local fadeInfo = TweenInfo.new(0.6, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    TweenService:Create(waveTag, fadeInfo, {TextTransparency = 1}):Play()
    TweenService:Create(ggTag, fadeInfo, {TextTransparency = 1}):Play()
    TweenService:Create(waveImage, fadeInfo, {ImageTransparency = 1}):Play()
    TweenService:Create(waveDeco, fadeInfo, {ImageTransparency = 1}):Play()
    TweenService:Create(snd, TweenInfo.new(0.6), {Volume = 0}):Play()
    TweenService:Create(blur, fadeInfo, {Size = 0}):Play()
    task.wait(0.7)

    pcall(function() snd:Stop(); snd:Destroy() end)
    pcall(function() blur:Destroy() end)
    pcall(function() introGui:Destroy() end)
end

-- [[ LOAD WINDUI ]]
local success, WindUI = pcall(function()
    return loadstring(game:HttpGet(
        "https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"
    ))()
end)

if not success or not WindUI then
    warn("No se pudo cargar WindUI")
    return
end

-- [[ SERVICIOS ]]
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Player = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local PlayerGui = Player:WaitForChild("PlayerGui")

-- [[ ACBYPASS: AUTOMATIZACION DE PANTALLAS DE INICIO ]]
-- Solo automatiza la navegación de la interfaz; no modifica la identificación
-- del ejecutor ni intenta desactivar protecciones del juego.
local ACGuiService = game:GetService("GuiService")
local ACVirtualInputManager = game:GetService("VirtualInputManager")

if not getgenv().AC_MENU_AUTOMATION then
    task.spawn(function()
        local completed = false
        while not completed do
            task.wait(2)
            local splash = PlayerGui:FindFirstChild("SplashScreenGui")
            local slideshow = PlayerGui:FindFirstChild("Slideshow")
            local slideHolder = slideshow and slideshow:FindFirstChild("SlideshowHolder")
            local inCreator = Player:GetAttribute("InMenuCharacterCreator")
            local slideVisible = slideHolder and slideHolder.Visible or false

            local target
            if splash and not inCreator and not slideVisible then
                local frame = splash:FindFirstChild("Frame")
                target = frame and frame:FindFirstChild("PlayButton")
            elseif not splash and inCreator then
                local creator = PlayerGui:FindFirstChild("CharacterCreator")
                local menu = creator and creator:FindFirstChild("MenuFrame")
                target = menu and menu:FindFirstChild("AvatarMenuSkipButton")
            elseif splash and not inCreator and slideVisible then
                target = slideHolder and slideHolder:FindFirstChild("SlideshowCloseButton")
            elseif not splash and not inCreator and not slideVisible then
                completed = true
                ACGuiService.SelectedObject = nil
                getgenv().AC_MENU_AUTOMATION = true
                break
            end

            if target then
                ACGuiService.SelectedObject = target
                ACVirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Return, false, game)
                ACVirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Return, false, game)
            end
        end
    end)
end


-- [[ THEME ]]
WindUI:AddTheme({
    Name = "SAL Full Black",
    Accent = Color3.fromRGB(255,255,255),
    Dialog = Color3.fromRGB(0,0,0),
    Outline = Color3.fromRGB(35,35,35),
    Text = Color3.fromRGB(255,255,255),
    Placeholder = Color3.fromRGB(125,125,125),
    Background = Color3.fromRGB(0,0,0),
    Button = Color3.fromRGB(12,12,12),
    Icon = Color3.fromRGB(255,255,255),
    Toggle = Color3.fromRGB(255,255,255),
    Slider = Color3.fromRGB(255,255,255),
    Tab = Color3.fromRGB(8,8,8),
    Section = Color3.fromRGB(5,5,5),
    Dropdown = Color3.fromRGB(8,8,8),
    Input = Color3.fromRGB(8,8,8)
})

WindUI:SetTheme("SAL Full Black")

-- [[ WINDOW ]]
local Window = WindUI:CreateWindow({
    Title = "AUTO SAL",
    Icon = "menu",
    Author = "SAL",
    Folder = "sal.cvv",
    Size = UDim2.fromOffset(520,460),
    MinSize = Vector2.new(460,400),
    MaxSize = Vector2.new(600,520),
    Theme = "SAL Full Black",
    Resizable = true,
    SideBarWidth = 145,
    Transparent = false,
    HideSearchBar = true,
    ScrollBarEnabled = true,
    OpenButton = {
        Enabled = false
    },
    ToggleKey = Enum.KeyCode.RightShift
})

-- [[ VERSION ]]
Window:Tag({
    Title = "V0.3",
    Color = Color3.fromRGB(255,105,180),
    Border = true,
    Radius = 6
})

--==================================================
-- ESTADO
--==================================================

local SilentAimEnabled = false
local RedLineLockEnabled = false
local AutoShotEnabled = false
local SelectedPart = "Head"

local FOVEnabled = false
local FOVSize = 250
local FOVThickness = 4

local InfiniteStamina = false

--==================================================
-- COMBAT
--==================================================

local CombatTab = Window:Tab({
    Title = "COMBAT",
    Icon = "crosshair"
})

CombatTab:Section({
    Title = "SILENT AIM"
})

CombatTab:Dropdown({
    Title = "Part",
    Values = {"Head", "Neck"},
    Value = "Head",
    Callback = function(value)
        SelectedPart = value
    end
})

CombatTab:Section({
    Title = "PRINCIPAL"
})

CombatTab:Button({
    Title = "Soltar Enemigo",
    Callback = function()
        SourceSilentTarget = nil
        Sticky.Locked = nil
        Sticky.LockForward = nil
        Sticky.CacheAt = 0
        Sticky.CacheValue = nil
        pcall(HideVisuals)
    end
})

--==================================================
-- BOTONES
--==================================================

local BotonesTab = Window:Tab({
    Title = "BOTONES",
    Icon = "toggle-left"
})

BotonesTab:Section({
    Title = "AIM"
})

BotonesTab:Toggle({
    Title = "Silent Aim",
    Value = false,
    Callback = function(value)
        SilentAimEnabled = value
        if not value then
            SourceSilentTarget = nil
            Sticky.Locked = nil
            Sticky.LockForward = nil
            Sticky.CacheAt = 0
            Sticky.CacheValue = nil
        end
    end
})

BotonesTab:Toggle({
    Title = "Red Line Lock",
    Value = false,
    Callback = function(value)
        RedLineLockEnabled = value
        if not value then
            pcall(HideVisuals)
        end
    end
})

BotonesTab:Toggle({
    Title = "Auto Shot",
    Value = false,
    Callback = function(value)
        AutoShotEnabled = value
        StevAutoShoot.Enabled = value
        if not value then
            pcall(function() StevAutoShoot.Reset() end)
        end
    end
})

BotonesTab:Section({
    Title = "PLAYER"
})

BotonesTab:Toggle({
    Title = "Infinite Stamina",
    Value = false,
    Callback = function(value)
        InfiniteStamina = value
    end
})

--==================================================
-- PLAYER
--==================================================

local PlayerTab = Window:Tab({
    Title = "PLAYER",
    Icon = "user"
})

PlayerTab:Section({
    Title = "MOVIMIENTO"
})

PlayerTab:Paragraph({
    Title = "Infinite Stamina",
    Desc = "Se activa desde la pestaña BOTONES."
})

--==================================================
-- VISUAL
--==================================================

local VisualTab = Window:Tab({
    Title = "VISUAL",
    Icon = "eye"
})

VisualTab:Section({
    Title = "FOV"
})

VisualTab:Toggle({
    Title = "FOV",
    Value = false,
    Callback = function(value)
        FOVEnabled = value
    end
})

--==================================================
-- INVENTORY ESP (EXTRACTED FROM THE PROVIDED DMX HUB)
--==================================================

local inventoryESPEnabled = false
local InventoryWeaponRegistry = {}
local InventoryPlayerBillboards = {}

local InventoryRarityColors = {
    Common = Color3.fromRGB(180, 180, 180),
    Uncommon = Color3.fromRGB(0, 255, 0),
    Rare = Color3.fromRGB(0, 112, 221),
    Epic = Color3.fromRGB(163, 53, 238),
    Legendary = Color3.fromRGB(255, 128, 0),
    Omega = Color3.fromRGB(255, 30, 70)
}

local function registerInventoryItems(folder)
    if not folder then return end

    for _, tool in ipairs(folder:GetChildren()) do
        if tool:IsA("Tool") then
            local handle = tool:FindFirstChild("Handle")
            local displayName = tool:GetAttribute("DisplayName") or tool.Name
            local itemId = tool:GetAttribute("ItemId") or tool:GetAttribute("Id") or tool.Name
            local rarity = tool:GetAttribute("RarityName") or "Common"
            local imageId = tool:GetAttribute("ImageId") or "rbxassetid://7072725737"
            local key

            if handle then
                local mesh = handle:FindFirstChildOfClass("SpecialMesh")
                if mesh and mesh.MeshId ~= "" then
                    key = mesh.MeshId .. (mesh.TextureId or "") .. "_RARITY_" .. rarity
                elseif handle:IsA("MeshPart") and handle.MeshId ~= "" then
                    key = handle.MeshId .. (handle.TextureID or "") .. "_RARITY_" .. rarity
                end
            end

            if not key and itemId and itemId ~= "" and itemId ~= tool.Name then
                key = "ITEMID_" .. itemId .. "_RARITY_" .. rarity
            end

            if not key then
                key = "NAME_" .. displayName .. "_" .. tool.Name .. "_RARITY_" .. rarity
            end

            InventoryWeaponRegistry[key] = {
                Name = displayName,
                Rarity = rarity,
                ImageId = imageId,
                ToolName = tool.Name
            }
        end
    end
end

local function getInventoryItemKey(tool)
    local handle = tool:FindFirstChild("Handle")
    local displayName = tool:GetAttribute("DisplayName") or tool.Name
    local itemId = tool:GetAttribute("ItemId") or tool:GetAttribute("Id") or tool.Name
    local rarity = tool:GetAttribute("RarityName") or "Common"

    if handle then
        local mesh = handle:FindFirstChildOfClass("SpecialMesh")
        if mesh and mesh.MeshId ~= "" then
            return mesh.MeshId .. (mesh.TextureId or "") .. "_RARITY_" .. rarity
        end
        if handle:IsA("MeshPart") and handle.MeshId ~= "" then
            return handle.MeshId .. (handle.TextureID or "") .. "_RARITY_" .. rarity
        end
    end

    if itemId and itemId ~= "" and itemId ~= tool.Name then
        return "ITEMID_" .. itemId .. "_RARITY_" .. rarity
    end

    return "NAME_" .. displayName .. "_" .. tool.Name .. "_RARITY_" .. rarity
end

local function getInventoryWeaponInfo(tool)
    if not tool or not tool:IsA("Tool") then return nil end
    return InventoryWeaponRegistry[getInventoryItemKey(tool)]
end

local function clearInventoryBillboard(player)
    local gui = InventoryPlayerBillboards[player]
    if gui then
        pcall(function() gui:Destroy() end)
        InventoryPlayerBillboards[player] = nil
    end
end

local function createInventoryBillboard(player)
    if player == Player or not player.Character then return end

    local character = player.Character
    local head = character:FindFirstChild("Head") or character:FindFirstChild("HumanoidRootPart")
    if not head then
        clearInventoryBillboard(player)
        return
    end

    clearInventoryBillboard(player)

    local gui = Instance.new("BillboardGui")
    gui.Name = "AUTO_SAL_InventoryESP"
    gui.Adornee = head
    gui.Size = UDim2.fromOffset(150, 48)
    gui.StudsOffset = Vector3.new(0, 1.8, 0)
    gui.AlwaysOnTop = true
    gui.LightInfluence = 0
    gui.Parent = character

    -- Compact icon row only: remove the oversized backing panel.
    local grid = Instance.new("UIGridLayout")
    grid.CellSize = UDim2.fromOffset(22, 22)
    grid.CellPadding = UDim2.fromOffset(4, 2)
    grid.FillDirection = Enum.FillDirection.Horizontal
    grid.FillDirectionMaxCells = 5
    grid.SortOrder = Enum.SortOrder.LayoutOrder
    grid.HorizontalAlignment = Enum.HorizontalAlignment.Center
    grid.VerticalAlignment = Enum.VerticalAlignment.Center
    grid.Parent = gui

    local tools = {}
    local seen = {}

    for _, bagName in ipairs({"Backpack", "StarterGear", "StarterPack"}) do
        local bag = player:FindFirstChild(bagName)
        if bag then
            for _, tool in ipairs(bag:GetChildren()) do
                if tool:IsA("Tool") and tool.Name ~= "Fists" and not seen[tool] then
                    seen[tool] = true
                    table.insert(tools, tool)
                end
            end
        end
    end

    for _, tool in ipairs(character:GetChildren()) do
        if tool:IsA("Tool") and tool.Name ~= "Fists" and not seen[tool] then
            seen[tool] = true
            table.insert(tools, tool)
        end
    end

    for _, tool in ipairs(tools) do
        local info = getInventoryWeaponInfo(tool)
        if info then
            local img = Instance.new("ImageLabel")
            img.Name = "InventoryItem"
            img.Size = UDim2.fromOffset(22, 22)
            img.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            img.BackgroundTransparency = 0
            img.Image = info.ImageId
            img.ScaleType = Enum.ScaleType.Fit
            img.Parent = gui

            Instance.new("UICorner", img).CornerRadius = UDim.new(0, 5)

            local stroke = Instance.new("UIStroke")
            stroke.Color = InventoryRarityColors[info.Rarity] or Color3.new(1, 1, 1)
            stroke.Thickness = 2
            stroke.Parent = img
        end
    end

    InventoryPlayerBillboards[player] = gui
end

local function refreshInventoryESP()
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= Player then
            if inventoryESPEnabled then
                createInventoryBillboard(player)
            else
                clearInventoryBillboard(player)
            end
        end
    end
end

task.spawn(function()
    local items = ReplicatedStorage:WaitForChild("Items", 15)
    if items then
        for _, folderName in ipairs({
            "gun", "melee", "throwable", "consumable",
            "farming", "misc", "rod", "fish"
        }) do
            registerInventoryItems(items:FindFirstChild(folderName))
        end
    end
end)

Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function()
        task.wait(0.35)
        if inventoryESPEnabled then
            createInventoryBillboard(player)
        end
    end)
end)

Players.PlayerRemoving:Connect(function(player)
    clearInventoryBillboard(player)
end)

task.spawn(function()
    while true do
        task.wait(1)
        if inventoryESPEnabled then
            refreshInventoryESP()
        end
    end
end)

VisualTab:Section({
    Title = "PLAYER INVENTORY"
})

VisualTab:Toggle({
    Title = "Inventory ESP",
    Value = false,
    Callback = function(value)
        inventoryESPEnabled = value
        refreshInventoryESP()
    end
})

--==================================================
-- DROPPED ITEMS ESP (EXTRACTED FROM MADE BY EX HUB)
--==================================================

-- Dependencies used by the original ESP implementation.
local ItemsFolder = ReplicatedStorage:FindFirstChild("Items")
local DroppedESPContainer
pcall(function()
    local guiRoot = (gethui and gethui()) or PlayerGui
    DroppedESPContainer = guiRoot:FindFirstChild("SAL_Dropped_ESP_Container")
    if not DroppedESPContainer then
        DroppedESPContainer = Instance.new("Folder")
        DroppedESPContainer.Name = "SAL_Dropped_ESP_Container"
        DroppedESPContainer.Parent = guiRoot
    end
end)
DroppedESPContainer = DroppedESPContainer or PlayerGui

local at = {
    Common = Color3.fromRGB(160, 160, 160),
    Uncommon = Color3.fromRGB(120, 200, 255),
    Rare = Color3.fromRGB(51, 170, 255),
    Epic = Color3.fromRGB(0, 110, 255),
    Legendary = Color3.fromRGB(0, 60, 200),
    Omega = Color3.fromRGB(0, 255, 255)
}

local itemDatabase = {}
local itemESPEnabled = false
local droppedESP_UI = {}

local function formatImageId(id)
    if not id then return nil end
    if type(id) == "number" or (type(id) == "string" and tonumber(id)) then
        return "rbxassetid://" .. tostring(id)
    elseif type(id) == "string" and (id:find("rbxassetid://") or id:find("http")) then
        return id
    end
    return nil
end

local function registerAllItems()
    if not ItemsFolder then return end
    for _, folder in ipairs(ItemsFolder:GetChildren()) do
        for _, item in ipairs(folder:GetChildren()) do
            if item:IsA("Tool") or item:IsA("Model") or item:IsA("Configuration") or item:IsA("Folder") then
                local dispName = item:GetAttribute("DisplayName") or item.Name
                local rarity = item:GetAttribute("RarityName") or item:GetAttribute("Rarity") or "Common"
                local rawImg = item:GetAttribute("ImageId") or item:GetAttribute("Icon") or item:GetAttribute("Texture")
                local img = formatImageId(rawImg)
                if not img then
                    local handle = item:FindFirstChild("Handle")
                    if handle then
                        if handle:IsA("MeshPart") and handle.TextureID ~= "" then
                            img = formatImageId(handle.TextureID)
                        else
                            local mesh = handle:FindFirstChildOfClass("SpecialMesh")
                            if mesh and mesh.TextureId ~= "" then
                                img = formatImageId(mesh.TextureId)
                            end
                        end
                    end
                end
                img = img or "rbxassetid://7072725737"
                local info = {Name = dispName, Rarity = rarity, ImageId = img, ToolName = item.Name}
                itemDatabase[item.Name:lower()] = info
                local itemId = item:GetAttribute("ItemId") or item:GetAttribute("Id")
                if itemId then
                    itemDatabase[tostring(itemId):lower()] = info
                end
            end
        end
    end
end
pcall(registerAllItems)

local function getWeaponInfo(tool)
    if not tool then return nil end
    local lowerName = tool.Name:lower()
    if itemDatabase[lowerName] then return itemDatabase[lowerName] end
    local dispName = tool:GetAttribute("DisplayName") or tool:GetAttribute("Name") or tool.Name
    local rarity = tool:GetAttribute("RarityName") or tool:GetAttribute("Rarity") or "Common"
    local rawImg = tool:GetAttribute("ImageId") or tool:GetAttribute("Icon") or tool:GetAttribute("Texture")
    local img = formatImageId(rawImg)
    if not img then
        local handle = tool:FindFirstChild("Handle")
        if handle then
            if handle:IsA("MeshPart") and handle.TextureID ~= "" then
                img = formatImageId(handle.TextureID)
            else
                local mesh = handle:FindFirstChildOfClass("SpecialMesh")
                if mesh and mesh.TextureId ~= "" then
                    img = formatImageId(mesh.TextureId)
                end
            end
        end
    end
    img = img or "rbxassetid://7072725737"
    local info = {Name = dispName, Rarity = rarity, ImageId = img, ToolName = tool.Name}
    itemDatabase[lowerName] = info
    return info
end

local function createDroppedItemBillboard(itemModel)
    local target = itemModel:FindFirstChild("PickUpZone") or itemModel:FindFirstChildWhichIsA("BasePart") or itemModel.PrimaryPart
    if not target or not target:IsA("BasePart") then return nil end
    local info = getWeaponInfo(itemModel)
    local rarityColor = info and at[info.Rarity] or Color3.fromRGB(160, 160, 160)
    local imageId = info and info.ImageId or "rbxassetid://7072725737"
    local displayName = info and info.Name or itemModel.Name
    local amount = itemModel:GetAttribute("Amount") or 1

    local billboard = Instance.new("BillboardGui")
    billboard.Name = "DroppedESP_" .. itemModel.Name
    billboard.Adornee = target
    billboard.Size = UDim2.new(0, 100, 0, 20)
    billboard.StudsOffset = Vector3.new(0, 1.0, 0)
    billboard.AlwaysOnTop = true
    billboard.MaxDistance = 800
    billboard.Parent = DroppedESPContainer

    local main = Instance.new("Frame", billboard)
    main.Size = UDim2.new(1, 0, 1, 0)
    main.BackgroundTransparency = 1
    local layout = Instance.new("UIListLayout", main)
    layout.FillDirection = Enum.FillDirection.Horizontal
    layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    layout.VerticalAlignment = Enum.VerticalAlignment.Center
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Padding = UDim.new(0, 3)

    local iconFrame = Instance.new("Frame", main)
    iconFrame.Size = UDim2.new(0, 18, 0, 18)
    iconFrame.BackgroundColor3 = Color3.fromRGB(5, 5, 10)
    iconFrame.BackgroundTransparency = 0.15
    iconFrame.LayoutOrder = 1
    Instance.new("UICorner", iconFrame).CornerRadius = UDim.new(1, 0)
    local stroke = Instance.new("UIStroke", iconFrame)
    stroke.Color = rarityColor
    stroke.Thickness = 1.5

    local img = Instance.new("ImageLabel", iconFrame)
    img.Size = UDim2.new(1, -4, 1, -4)
    img.Position = UDim2.new(0, 2, 0, 2)
    img.BackgroundTransparency = 1
    img.Image = imageId

    local badge = Instance.new("Frame", main)
    badge.AutomaticSize = Enum.AutomaticSize.X
    badge.Size = UDim2.new(0, 0, 0, 16)
    badge.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    badge.BackgroundTransparency = 0.25
    badge.LayoutOrder = 2
    Instance.new("UICorner", badge).CornerRadius = UDim.new(0.5, 0)
    local pad = Instance.new("UIPadding", badge)
    pad.PaddingLeft = UDim.new(0, 6)
    pad.PaddingRight = UDim.new(0, 6)
    local label = Instance.new("TextLabel", badge)
    label.AutomaticSize = Enum.AutomaticSize.X
    label.Size = UDim2.new(0, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Font = Enum.Font.SourceSansBold
    label.TextSize = 10
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.Text = (amount > 1) and (displayName .. " x" .. tostring(amount)) or displayName
    return billboard
end

local function cleanupDroppedItemESP()
    for model, gui in pairs(droppedESP_UI) do
        if not model or not model.Parent then
            if gui and gui.Parent then gui:Destroy() end
            droppedESP_UI[model] = nil
        end
    end
end

local function clearDroppedItemESP()
    for _, gui in pairs(droppedESP_UI) do
        if gui and gui.Parent then gui:Destroy() end
    end
    table.clear(droppedESP_UI)
end

local function updateDroppedItemESP()
    cleanupDroppedItemESP()
    if not itemESPEnabled then
        for _, gui in pairs(droppedESP_UI) do
            if gui then gui.Enabled = false end
        end
        return
    end
    local dropped = workspace:FindFirstChild("DroppedItems")
    if not dropped then return end
    local root = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
    if not root then return end
    for _, model in ipairs(dropped:GetChildren()) do
        if model:IsA("Model") and model.Name ~= "Money" and not model:GetAttribute("Locked") then
            local target = model:FindFirstChild("PickUpZone") or model:FindFirstChildWhichIsA("BasePart") or model.PrimaryPart
            if target and target:IsA("BasePart") then
                local dist = (target.Position - root.Position).Magnitude
                if dist <= 800 then
                    if not droppedESP_UI[model] or not droppedESP_UI[model].Parent then
                        droppedESP_UI[model] = createDroppedItemBillboard(model)
                    else
                        droppedESP_UI[model].Enabled = true
                        droppedESP_UI[model].Adornee = target
                    end
                elseif droppedESP_UI[model] then
                    droppedESP_UI[model].Enabled = false
                end
            end
        end
    end
end

VisualTab:Section({Title = "DROPPED ITEMS"})
VisualTab:Toggle({
    Title = "Dropped Items ESP",
    Value = false,
    Callback = function(value)
        itemESPEnabled = value
        if not value then
            clearDroppedItemESP()
        else
            updateDroppedItemESP()
        end
    end
})

-- Low-cost update loop: avoid scanning every dropped item on every rendered frame.
task.spawn(function()
    while task.wait(0.5) do
        if itemESPEnabled then
            pcall(updateDroppedItemESP)
        end
    end
end)

VisualTab:Slider({
    Title = "FOV Size",
    Step = 1,
    Value = {
        Min = 1,
        Max = 400,
        Default = 250
    },
    Callback = function(value)
        FOVSize = value
    end
})

VisualTab:Slider({
    Title = "FOV Thickness",
    Step = 1,
    Value = {
        Min = 1,
        Max = 4,
        Default = 4
    },
    Callback = function(value)
        FOVThickness = value
    end
})

--==================================================
-- MISC
--==================================================

local MiscTab = Window:Tab({
    Title = "MISC",
    Icon = "layers"
})

--==================================================
-- ANTI AIM 1.1
--==================================================

local AntiAimEnabled = false
local AntiAimTime = 0
local AntiAimBurst = 0
local AntiAimMoveDirection = Vector3.zero
local AntiAimSavedWalkSpeed = nil
local AntiAimSavedAutoRotate = nil
local AntiAimConnection = nil

local AntiAimConfig = {
    MultiplicadorVelocidad = 2.5,
    FuerzaDistorsionX = 780,
    FuerzaDistorsionY = 780,
    FuerzaDistorsionZ = 800,
}

local function restoreAntiAim()
    local character = Player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if humanoid then
        if AntiAimSavedWalkSpeed ~= nil then
            humanoid.WalkSpeed = AntiAimSavedWalkSpeed
        end
        if AntiAimSavedAutoRotate ~= nil then
            humanoid.AutoRotate = AntiAimSavedAutoRotate
        end
    end
    AntiAimSavedWalkSpeed = nil
    AntiAimSavedAutoRotate = nil
    AntiAimMoveDirection = Vector3.zero
    AntiAimBurst = 0
end

local function processAntiAim(dt)
    if not AntiAimEnabled then
        restoreAntiAim()
        return
    end

    local character = Player.Character
    local rootPart = character and character:FindFirstChild("HumanoidRootPart")
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if not rootPart or not humanoid or humanoid.Health <= 0 then return end

    if humanoid.SeatPart and (humanoid.SeatPart:IsA("VehicleSeat") or humanoid.SeatPart:IsA("Seat")) then
        restoreAntiAim()
        return
    end

    dt = math.clamp(dt or 0, 0, 0.05)
    if AntiAimSavedWalkSpeed == nil then
        AntiAimSavedWalkSpeed = humanoid.WalkSpeed
    end
    humanoid.WalkSpeed = 0
    if AntiAimSavedAutoRotate == nil then
        AntiAimSavedAutoRotate = humanoid.AutoRotate
    end
    humanoid.AutoRotate = false

    local moveDir = humanoid.MoveDirection
    if moveDir.Magnitude < 0.05 then
        local inputDir = Vector3.zero
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then inputDir += Vector3.new(0, 0, -1) end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then inputDir += Vector3.new(0, 0, 1) end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then inputDir += Vector3.new(-1, 0, 0) end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then inputDir += Vector3.new(1, 0, 0) end
        local cam = workspace.CurrentCamera
        if inputDir.Magnitude > 0 and cam then
            local look = Vector3.new(cam.CFrame.LookVector.X, 0, cam.CFrame.LookVector.Z)
            local right = Vector3.new(cam.CFrame.RightVector.X, 0, cam.CFrame.RightVector.Z)
            if look.Magnitude > 0.01 and right.Magnitude > 0.01 then
                moveDir = right.Unit * inputDir.X + look.Unit * -inputDir.Z
            end
        end
    end

    local direction = moveDir.Magnitude > 0.01 and Vector3.new(moveDir.X, 0, moveDir.Z).Unit or Vector3.zero
    AntiAimMoveDirection = AntiAimMoveDirection:Lerp(direction, math.min(1, dt * (direction.Magnitude > 0.01 and 16 or 18)))
    if AntiAimMoveDirection.Magnitude > 0.12 then
        local flat = Vector3.new(AntiAimMoveDirection.X, 0, AntiAimMoveDirection.Z)
        if flat.Magnitude > 0.05 then
            local lookAt = CFrame.lookAt(rootPart.Position, rootPart.Position + flat.Unit, Vector3.yAxis)
            rootPart.CFrame = rootPart.CFrame:Lerp(lookAt, math.min(1, dt * 16))
        end
        character:TranslateBy(AntiAimMoveDirection.Unit * dt * (AntiAimSavedWalkSpeed * AntiAimConfig.MultiplicadorVelocidad))
    end
    humanoid:Move(Vector3.zero, false)

    AntiAimTime += dt * 18
    local t = AntiAimTime
    local noiseX = math.sin(t * 2.9) * AntiAimConfig.FuerzaDistorsionX + math.cos(t * 5.4) * 420 + math.random(-180, 180)
    local noiseY = math.cos(t * 2.2) * AntiAimConfig.FuerzaDistorsionY + math.sin(t * 4.8 + 1.1) * 420 + math.random(-180, 180)
    local noiseZ = math.sin(t * 3.6 + math.random() * 0.7) * AntiAimConfig.FuerzaDistorsionZ + math.cos(t * 6.5) * 420 + math.random(-180, 180)

    if math.random() < dt * 5 then
        AntiAimBurst = math.random(320, 620)
    end
    if AntiAimBurst > 12 then
        local burstVector = Vector3.new(math.random(-100, 100), math.random(-100, 100), math.random(-100, 100))
        if burstVector.Magnitude > 0.01 then
            burstVector = burstVector.Unit * AntiAimBurst
            noiseX += burstVector.X
            noiseY += burstVector.Y
            noiseZ += burstVector.Z
        end
        AntiAimBurst *= 0.6
    end

    local originalVelocity = rootPart.Velocity
    rootPart.Velocity = originalVelocity + Vector3.new(noiseX, noiseY, noiseZ)
    task.defer(function()
        if rootPart and rootPart.Parent then
            rootPart.Velocity = originalVelocity
        end
    end)
end

MiscTab:Section({ Title = "ANTI AIM" })
MiscTab:Toggle({
    Title = "Anti Aim 1.1",
    Value = false,
    Callback = function(state)
        AntiAimEnabled = state
        if state then
            if AntiAimConnection then AntiAimConnection:Disconnect() end
            AntiAimConnection = RunService.RenderStepped:Connect(processAntiAim)
        else
            if AntiAimConnection then
                AntiAimConnection:Disconnect()
                AntiAimConnection = nil
            end
            restoreAntiAim()
        end
    end
})

--==================================================
-- SETTINGS
--==================================================

local SettingsTab = Window:Tab({
    Title = "SETTINGS",
    Icon = "settings"
})

SettingsTab:Section({
    Title = "MENU SETTINGS"
})

SettingsTab:Input({
    Title = "Menu Keybind",
    Placeholder = "RightShift",
    Default = "RightShift",
    Callback = function(value)
        local key = Enum.KeyCode[tostring(value)]

        if key then
            Window:SetToggleKey(key)
        end
    end
})

local themes = {"SAL Full Black"}

local ok, availableThemes = pcall(function()
    return WindUI:GetThemes()
end)

if ok and type(availableThemes) == "table" then
    for name in pairs(availableThemes) do
        if name ~= "SAL Full Black" then
            table.insert(themes, name)
        end
    end
end

table.sort(themes)

SettingsTab:Dropdown({
    Title = "Menu Theme",
    Values = themes,
    Value = "SAL Full Black",
    SearchBarEnabled = true,
    Callback = function(theme)
        WindUI:SetTheme(theme)
    end
})

--==================================================
-- AUTHOR / CREDITS
--==================================================

local AuthorTab = Window:Tab({
    Title = "AUTHOR",
    Icon = "user-round"
})

local CreditsTab = Window:Tab({
    Title = "CREDITS",
    Icon = "award"
})

CreditsTab:Section({
    Title = "CREDITS"
})

CreditsTab:Paragraph({
    Title = "Rick Hub .2",
    Desc = "Créditos a Rick Hub .2"
})

CreditsTab:Paragraph({
    Title = "Auto SAL",
    Desc = "Créditos a Auto SAL"
})

CreditsTab:Paragraph({
    Title = "Stev Auto Shoot",
    Desc = "Créditos a Stev"
})

--==================================================
-- VISUALES DE AIM
--==================================================

local VisualGui = Instance.new("ScreenGui")
VisualGui.Name = "SAL_AimVisuals"
VisualGui.ResetOnSpawn = false
VisualGui.IgnoreGuiInset = true
VisualGui.DisplayOrder = 50
VisualGui.Parent = PlayerGui

-- FOV
local FOVCircle = Instance.new("Frame", VisualGui)
FOVCircle.Name = "FOVCircle"
FOVCircle.AnchorPoint = Vector2.new(0.5, 0.5)
FOVCircle.Position = UDim2.fromScale(0.5, 0.5)
FOVCircle.Size = UDim2.fromOffset(FOVSize * 2, FOVSize * 2)
FOVCircle.BackgroundTransparency = 1
FOVCircle.Visible = false
Instance.new("UICorner", FOVCircle).CornerRadius = UDim.new(1, 0)

local FOVStroke = Instance.new("UIStroke", FOVCircle)
FOVStroke.Thickness = FOVThickness
FOVStroke.Transparency = 0.15
FOVStroke.Color = Color3.fromRGB(255, 255, 255)

-- Línea roja fina
local LOCK_RED = Color3.fromRGB(255, 0, 0)

local TargetLine = Instance.new("Frame", VisualGui)
TargetLine.Name = "TargetLine"
TargetLine.AnchorPoint = Vector2.new(0.5, 0.5)
TargetLine.BackgroundColor3 = LOCK_RED
TargetLine.BorderSizePixel = 0
TargetLine.Size = UDim2.fromOffset(0, 2.5)
TargetLine.Visible = false
Instance.new("UICorner", TargetLine).CornerRadius = UDim.new(1, 0)

-- Rombo pequeño de cuatro lados
local TargetBox = Instance.new("Frame", VisualGui)
TargetBox.Name = "TargetDiamond"
TargetBox.AnchorPoint = Vector2.new(0.5, 0.5)
TargetBox.BackgroundTransparency = 1
TargetBox.BorderSizePixel = 0
TargetBox.Size = UDim2.fromOffset(9, 9)
TargetBox.Rotation = 45
TargetBox.Visible = false

local BoxStroke = Instance.new("UIStroke", TargetBox)
BoxStroke.Thickness = 1.4
BoxStroke.Color = Color3.fromRGB(255, 255, 255)
BoxStroke.Transparency = 0
BoxStroke.LineJoinMode = Enum.LineJoinMode.Round

local function SetLockColor(_visible)
    TargetLine.BackgroundColor3 = LOCK_RED
    BoxStroke.Color = Color3.fromRGB(255, 255, 255)
end

function HideVisuals()
    TargetLine.Visible = false
    TargetBox.Visible = false
end

--==================================================
-- REMOTE + HOOK
--==================================================

local SendRemote = nil

local function findRemote()
    for _, d in ipairs(ReplicatedStorage:GetDescendants()) do
        if d:IsA("RemoteEvent") then
            local n = d.Name:lower()
            if n == "send" or n == "sendremote" or n == "send_remote" then
                return d
            end
        end
    end
    return nil
end

task.spawn(function()
    for _ = 1, 40 do
        SendRemote = findRemote()
        if SendRemote then break end
        task.wait(0.25)
    end
    if not SendRemote then
        warn("[AUTO SAL] Remote 'Send' no encontrado. Silent Aim inactivo.")
    end
end)

local ItemsFolder = ReplicatedStorage:FindFirstChild("Items")
if not ItemsFolder then
    task.spawn(function()
        ItemsFolder = ReplicatedStorage:WaitForChild("Items", 10)
    end)
end

local getWeaponData = function()
    return nil
end

--==================================================
-- AIMBOT: NÚCLEO
--==================================================

local SourceSilentTarget = nil
local VelocityHistory = {}

local Sticky = {
    Locked = nil,
    LockForward = nil,
    CacheAt = 0,
    CacheValue = nil,
    WeaponCache = setmetatable({}, {__mode = "k"})
}

local StickyTurnDegrees = 16.0
local StickySwitchMinPixels = 100
local StickySwitchRatio = 0.50
local StickyKeepFOVMultiplier = 3.20
local StickyScanInterval = 0.055
local StickySwitchScoreAdvantage = 30

local VelocitySamples = 6
local VelocityMultiplier = 1.2
local VerticalThreshold = 150

local SafeUsers = {}

local function IsSafe(pl)
    return pl ~= nil and SafeUsers[pl.UserId] == true
end

--==================================================
-- VISIBILIDAD
--==================================================

local function isTargetVisibleOrInCar(targetPart, targetLineMode)
    local char = Player.Character
    local targetChar = targetPart and targetPart.Parent
    local head = char and char:FindFirstChild("Head")
    if not head or not targetPart or not targetChar then return false end

    local targetHum = targetChar:FindFirstChildOfClass("Humanoid")
    local inVehicle = targetHum and targetHum.SeatPart ~= nil
    local vehicleRoot = nil

    if inVehicle and targetHum.SeatPart then
        vehicleRoot = targetHum.SeatPart:FindFirstAncestorOfClass("Model")
    else
        local parent = targetChar.Parent
        while parent and parent ~= workspace do
            local pName = parent.Name:lower()
            if pName:find("vehicle") or pName:find("car") or pName:find("auto") or pName:find("moto") then
                inVehicle = true
                vehicleRoot = parent:IsA("Model") and parent or parent:FindFirstAncestorOfClass("Model")
                break
            end
            parent = parent.Parent
        end
    end

    if not targetLineMode and inVehicle then
        return true
    end

    if targetLineMode and inVehicle and not SilentAimEnabled then
        return false
    end

    local origin = head.Position
    local targetPos = targetPart.Position
    local direction = targetPos - origin
    if direction.Magnitude <= 0.001 then return true end

    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.IgnoreWater = true

    local filterList = {char, targetChar}

    if targetLineMode and SilentAimEnabled and inVehicle and vehicleRoot then
        local topVehicle = vehicleRoot
        while topVehicle.Parent and topVehicle.Parent ~= workspace and topVehicle.Parent:IsA("Model") do
            topVehicle = topVehicle.Parent
        end
        table.insert(filterList, topVehicle)
    end

    params.FilterDescendantsInstances = filterList

    local result = workspace:Raycast(origin, direction, params)
    if not result then return true end

    local hitPart = result.Instance
    if hitPart and (hitPart:IsDescendantOf(char) or hitPart.Name:lower():find("laser") or hitPart.Name:lower():find("bullet")) then
        return true
    end

    if hitPart then
        local mat = hitPart.Material
        local name = hitPart.Name:lower()
        if mat == Enum.Material.Glass or name:find("glass") or name:find("window") or name:find("cristal") or name:find("vidrio") then
            table.insert(filterList, hitPart)
            params.FilterDescendantsInstances = filterList
            local secondResult = workspace:Raycast(
                result.Position + direction.Unit * 0.5,
                targetPos - (result.Position + direction.Unit * 0.5),
                params
            )
            return not secondResult
        end
    end

    return false
end

local function IsDirectVisualTargetVisible(targetCharacter, targetPart)
    Camera = workspace.CurrentCamera
    if not Camera or not targetCharacter or not targetPart then return false end

    local origin = Camera.CFrame.Position
    local direction = targetPart.Position - origin
    if direction.Magnitude <= 0.001 then return true end

    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.IgnoreWater = true
    params.FilterDescendantsInstances = {Player.Character}

    local result = workspace:Raycast(origin, direction, params)
    if not result then return true end
    return result.Instance and result.Instance:IsDescendantOf(targetCharacter) or false
end

--==================================================
-- PRIORIDAD DE ARMA
--==================================================

local function GetTargetWeaponPriority(pl)
    local cached = Sticky.WeaponCache[pl]
    local now = os.clock()
    if cached and now - cached.At < 0.45 then return cached.Bonus end

    local bonus = 0
    local char = pl and pl.Character
    local gunItems = ItemsFolder and ItemsFolder:FindFirstChild("gun")

    local function checkTool(tool, equipped)
        if not tool:IsA("Tool") or tool.Name == "Fists" then return end
        local template = gunItems and gunItems:FindFirstChild(tool.Name, true)
        local itemType = tostring(tool:GetAttribute("ItemType") or tool:GetAttribute("Type") or ""):lower()
        local name = tool.Name:lower()
        local weapon = (template ~= nil)
            or itemType == "gun" or itemType == "weapon" or itemType == "firearm"
            or tool:GetAttribute("AmmoType") ~= nil
            or tool:GetAttribute("current_ammo") ~= nil
            or name:match("gun") or name:match("rifle") or name:match("pistol")
            or name:match("shotgun") or name:match("revolver")
            or name:match("smg") or name:match("sniper") or name:match("rpg")
        if not weapon then return end
        local db = getWeaponData(tool)
        local rarity = tostring(tool:GetAttribute("RarityName")
            or tool:GetAttribute("Rarity") or (db and db.Rarity)
            or (template and template:GetAttribute("RarityName")) or ""):lower()
        local rarityBonus = 15
        if rarity:find("omega", 1, true) then rarityBonus = 37
        elseif rarity:find("legendary", 1, true) or rarity:find("legendaria", 1, true) then rarityBonus = 34
        elseif rarity:find("epic", 1, true) or rarity:find("epica", 1, true) or rarity:find("épica", 1, true) then rarityBonus = 28
        end
        if equipped then rarityBonus += 5 end
        bonus = math.max(bonus, rarityBonus)
    end

    if char then
        for _, tool in ipairs(char:GetChildren()) do checkTool(tool, true) end
    end
    local backpack = pl and pl:FindFirstChild("Backpack")
    if backpack then
        for _, tool in ipairs(backpack:GetChildren()) do checkTool(tool, false) end
    end
    Sticky.WeaponCache[pl] = {At = now, Bonus = bonus}
    return bonus
end

--==================================================
-- SELECTOR STICKY
--==================================================

local function GetStickyTarget(fovRadius)
    Camera = workspace.CurrentCamera
    if not Camera then
        Sticky.Locked = nil
        Sticky.CacheValue = nil
        return nil
    end

    local now = os.clock()
    if now - (Sticky.CacheAt or 0) < StickyScanInterval then
        return Sticky.CacheValue
    end
    Sticky.CacheAt = now

    local radius = math.max(35, tonumber(fovRadius) or 250)
    local center = Camera.ViewportSize / 2
    local center2 = Vector2.new(center.X, center.Y)
    local ownChar = Player.Character
    local ownRoot = ownChar and ownChar:FindFirstChild("HumanoidRootPart")
    local origin = ownRoot and ownRoot.Position or Camera.CFrame.Position
    local forward = Camera.CFrame.LookVector

    local function evaluate(pl)
        if not pl or pl == Player or IsSafe(pl) or not pl.Character then return nil end
        local char = pl.Character
        local hum = char:FindFirstChildOfClass("Humanoid")
        local root = char:FindFirstChild("HumanoidRootPart")
        local head = char:FindFirstChild("Head") or char:FindFirstChild("UpperTorso") or root
        if not hum or hum.Health <= 0 or not root or not head then return nil end
        local projected, onScreen = Camera:WorldToViewportPoint(head.Position)
        if not onScreen or projected.Z <= 0 then return nil end

        local screenDistance = (Vector2.new(projected.X, projected.Y) - center2).Magnitude
        local worldDistance = (root.Position - origin).Magnitude
        local visible = IsDirectVisualTargetVisible(char, head)

        local armedBonus = GetTargetWeaponPriority(pl)
        local score = screenDistance + math.min(worldDistance, 300) * 0.26
        if worldDistance > 120 then score += (worldDistance - 120) * 0.16 end
        if visible then score -= 8 end
        score -= armedBonus
        return {Player = pl, Screen = screenDistance, Score = score, Distance = worldDistance}
    end

    local locked = Sticky.Locked
    local lockedInfo = evaluate(locked)
    local keepRadius = radius * StickyKeepFOVMultiplier
    if lockedInfo and lockedInfo.Screen > keepRadius then lockedInfo = nil end

    local bestInfo = nil
    for _, pl in ipairs(Players:GetPlayers()) do
        if pl ~= Player then
            local info = evaluate(pl)
            if info and info.Screen <= radius
                and (not bestInfo or info.Score < bestInfo.Score) then
                bestInfo = info
            end
        end
    end

    local chosen = lockedInfo and locked or nil
    if not lockedInfo then
        chosen = bestInfo and bestInfo.Player or nil
    elseif bestInfo and bestInfo.Player ~= locked then
        local initial = Sticky.LockForward or forward
        local angle = math.deg(math.acos(math.clamp(initial:Dot(forward), -1, 1)))
        local changedEnough = angle >= StickyTurnDegrees
            and lockedInfo.Screen >= StickySwitchMinPixels
        local clearlyBetter = bestInfo.Screen <= lockedInfo.Screen * StickySwitchRatio
            and bestInfo.Score <= lockedInfo.Score - StickySwitchScoreAdvantage
        if changedEnough and clearlyBetter then
            chosen = bestInfo.Player
        end
    end

    if chosen ~= Sticky.Locked then
        Sticky.LockForward = chosen and forward or nil
        Sticky.Locked = chosen
    end
    Sticky.CacheValue = chosen
    return chosen
end

--==================================================
-- HIT PART
--==================================================

local function getBypassedTargetPart(character, partName)
    if not character then return nil, Vector3.zero end
    local head = character:FindFirstChild("Head")
    local upperTorso = character:FindFirstChild("UpperTorso") or character:FindFirstChild("Torso")

    if partName == "Head" then
        if head then return head, Vector3.new(0, 0.15, 0) end
        return upperTorso, Vector3.zero
    elseif partName == "Neck" then
        if upperTorso then
            local neckY = upperTorso.Size.Y * 0.08
            return upperTorso, Vector3.new(0, neckY, 0)
        end
        if head then
            return head, Vector3.new(0, -(head.Size.Y * 1.15), 0)
        end
        return nil, Vector3.zero
    elseif partName == "Chest" then
        if upperTorso then
            local chestY = -(upperTorso.Size.Y * 0.30)
            return upperTorso, Vector3.new(0, chestY, 0)
        end
        if head then
            return head, Vector3.new(0, -(head.Size.Y * 1.65), 0)
        end
        return nil, Vector3.zero
    else
        return head or upperTorso, Vector3.zero
    end
end

--==================================================
-- PING + PREDICCIÓN
--==================================================

local function GetPing()
    local pGui = Player:FindFirstChild("PlayerGui")
    if not pGui then return 0.2 end
    local statsGui = pGui:FindFirstChild("NetworkStats")
    if not statsGui then return 0.2 end
    local pingLabel = statsGui:FindFirstChild("PingLabel")
    if not pingLabel then return 0.2 end
    local pingText = pingLabel.Text
    if typeof(pingText) ~= "string" then return 0.2 end
    local pingMs = tonumber(pingText:match("%d+"))
    if not pingMs then return 0.2 end
    local ping = pingMs / 1000
    if ping < 0 or ping > 2 then ping = 0.2 end
    return ping
end

local function CalculateVelocity(pl)
    local history = VelocityHistory[pl]
    if not history or #history < 2 then
        return Vector3.new()
    end
    local sum = Vector3.new()
    local count = 0
    for i = 2, #history do
        local dt = history[i].time - history[i - 1].time
        if dt > 0 then
            sum = sum + (history[i].pos - history[i - 1].pos) / dt
            count += 1
        end
    end
    if count == 0 then return Vector3.new() end
    local velocity = sum / count
    if velocity.Y > VerticalThreshold then
        return Vector3.new(
            velocity.X * 1.15,
            math.clamp(velocity.Y * 0.85, 0, 400),
            velocity.Z * 1.15
        )
    end
    return velocity
end

local function PredictPosition(hitPart, offset)
    if not hitPart then return Vector3.zero end
    offset = offset or Vector3.zero
    local char = hitPart.Parent
    local pl = char and Players:GetPlayerFromCharacter(char)
    local basePosition = hitPart.Position + offset
    if not pl then return basePosition end
    local velocity = CalculateVelocity(pl) or Vector3.zero
    local ping = GetPing()
    if ping < 0 then ping = 0.1 end
    return basePosition + (velocity * ping * VelocityMultiplier)
end

local function isCurrentShotgun()
    local char = Player.Character
    if not char then return false end
    for _, item in ipairs(char:GetChildren()) do
        if item:IsA("Tool") then
            local ammo = item:GetAttribute("AmmoType")
            if ammo == "shotgun" or ammo == "shootgun" then
                return true
            end
        end
    end
    return false
end

--==================================================
-- STEV AUTO SHOOT
--==================================================

_G.StevAutoShoot = { Enabled = false, Override = nil }
local StevAutoShoot = _G.StevAutoShoot

;(function()
    local AS = StevAutoShoot

    local autoShootLock = nil
    local autoShootDeadAt = nil

    local AUTO_SHOOT_RANGE = 90 / 0.28
    local AUTO_SHOOT_GRACE = 1.2

    local function autoShootReset()
        autoShootLock = nil
        autoShootDeadAt = nil
        AS.Override = nil
    end

    local function preciseAimPos(head, root)
        local base = head.Position
        local v = root.AssemblyLinearVelocity

        if Vector3.new(v.X, 0, v.Z).Magnitude < 2
            and math.abs(v.Y) < 2 then
            return base
        end

        local offset = PredictPosition(head, root) - base

        if offset.Magnitude > 2.5 then
            offset = offset.Unit * 2.5
        end

        return base + offset
    end

    local _autoRay = RaycastParams.new()
    _autoRay.FilterType = Enum.RaycastFilterType.Exclude
    _autoRay.IgnoreWater = true

    pcall(function()
        _autoRay.RespectCanCollide = true
    end)

    local function autoShootHasLOS(ownChar, ownHead, enemyChar, enemyHead)
        local ignore = { ownChar }
        local hum = ownChar:FindFirstChildOfClass("Humanoid")
        local seat = hum and hum.SeatPart

        if seat then
            local car = seat:FindFirstAncestorOfClass("Model")
            if car then
                ignore[#ignore + 1] = car
            end
        end

        _autoRay.FilterDescendantsInstances = ignore

        local delta = enemyHead.Position - ownHead.Position
        if delta.Magnitude < 0.01 then
            return true
        end

        local hit = workspace:Raycast(
            ownHead.Position,
            delta,
            _autoRay
        )

        return hit == nil
            or hit.Instance:IsDescendantOf(enemyChar)
    end

    local function isAlive(plr)
        local char = plr and plr.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")

        return hum ~= nil
            and hum.Health > 0
            and char:FindFirstChild("HumanoidRootPart") ~= nil
            and char:FindFirstChild("Head") ~= nil
    end

    local function autoShootValid(plr, ownChar, ownHead, ownRoot)
        if not plr or plr == Player or plr.Parent ~= Players then
            return false
        end

        if IsSafe(plr) or not isAlive(plr) then
            return false
        end

        local char = plr.Character
        local root = char.HumanoidRootPart
        local head = char.Head

        if char:FindFirstChildOfClass("ForceField") then
            return false
        end

        if (root.Position - ownRoot.Position).Magnitude > AUTO_SHOOT_RANGE then
            return false
        end

        return autoShootHasLOS(ownChar, ownHead, char, head)
    end

    AS.Reset = autoShootReset
    AS.PreciseAimPos = preciseAimPos

    AS.Find = function(ownChar, ownHead, ownRoot)
        local now = os.clock()

        if autoShootLock
            and not autoShootValid(autoShootLock, ownChar, ownHead, ownRoot) then
            autoShootLock = nil
            autoShootDeadAt = now
        end

        if not autoShootLock then
            if autoShootDeadAt and now - autoShootDeadAt < AUTO_SHOT_GRACE then
                return nil
            end

            local best, bestDistance = nil, math.huge
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= Player and not IsSafe(plr) and isAlive(plr) then
                    local char = plr.Character
                    local root = char and char:FindFirstChild("HumanoidRootPart")
                    if root and autoShootValid(plr, ownChar, ownHead, ownRoot) then
                        local distance = (root.Position - ownRoot.Position).Magnitude
                        if distance < bestDistance then
                            best = plr
                            bestDistance = distance
                        end
                    end
                end
            end

            autoShootLock = best
            if not best then autoShootDeadAt = now end
        end

        AS.Override = autoShootLock
        return autoShootLock
    end
end)()

--==================================================
-- LÁSER
--==================================================

local function CreateSilentLaser(fromPos, toPos)
    if typeof(fromPos) ~= "Vector3" or typeof(toPos) ~= "Vector3" then return end
    local distance = (toPos - fromPos).Magnitude
    if distance <= 0.05 then return end

    local hue = (os.clock() * 0.35) % 1
    local mainColor = Color3.fromHSV(hue, 0.95, 1)

    local laserCF = CFrame.new(fromPos, toPos) * CFrame.new(0, 0, -(distance * 0.5))

    local core = Instance.new("Part")
    core.Name = "SAL_LaserCore"
    core.Anchored = true
    core.CanCollide = false
    core.CanTouch = false
    core.CanQuery = false
    core.CastShadow = false
    core.Material = Enum.Material.Neon
    core.Color = mainColor
    core.Size = Vector3.new(0.09, 0.09, distance)
    core.CFrame = laserCF
    core.Parent = workspace

    local glow = Instance.new("Part")
    glow.Name = "SAL_LaserGlow"
    glow.Anchored = true
    glow.CanCollide = false
    glow.CanTouch = false
    glow.CanQuery = false
    glow.CastShadow = false
    glow.Material = Enum.Material.Neon
    glow.Color = mainColor
    glow.Transparency = 0.5
    glow.Size = Vector3.new(0.28, 0.28, distance)
    glow.CFrame = laserCF
    glow.Parent = workspace

    local light = Instance.new("PointLight")
    light.Color = mainColor
    light.Brightness = 6
    light.Range = 16
    light.Shadows = false
    light.Parent = core

    task.delay(0.9, function()
        local info = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        pcall(function() TweenService:Create(core, info, {Transparency = 1}):Play() end)
        pcall(function() TweenService:Create(glow, info, {Transparency = 1}):Play() end)
        pcall(function() TweenService:Create(light, info, {Brightness = 0}):Play() end)
        task.delay(0.6, function()
            if core then pcall(function() core:Destroy() end) end
            if glow then pcall(function() glow:Destroy() end) end
        end)
    end)
end

--==================================================
-- APLICAR SILENT AIM
--==================================================

local function ApplySourceSilentAim(args)
    if type(args) ~= "table" or not SilentAimEnabled then
        return args, nil
    end

    local target = StevAutoShoot.Override or SourceSilentTarget
    if IsSafe(target) then
        target = nil
        SourceSilentTarget = nil
    end
    if not target then
        target = GetStickyTarget(FOVSize)
        SourceSilentTarget = target
    end

    if not target or IsSafe(target) or not target.Character then
        return args, nil
    end

    local targetHead = target.Character:FindFirstChild("Head")
    local targetRoot = target.Character:FindFirstChild("HumanoidRootPart")
    local targetHum = target.Character:FindFirstChild("Humanoid")
    if not targetHead or not targetRoot or not targetHum then
        return args, nil
    end

    local selectedPart = SelectedPart or "Head"
    local targetPart, targetOffset = getBypassedTargetPart(target.Character, selectedPart)
    if not targetPart then
        targetPart = targetHead
        targetOffset = Vector3.zero
    end

    local predicted
    if StevAutoShoot.Override == target then
        predicted = StevAutoShoot.PreciseAimPos(targetPart, targetRoot) + targetOffset
    else
        predicted = PredictPosition(targetPart, targetOffset)
    end

    local myHead = Player.Character and Player.Character:FindFirstChild("Head")
    local origin = myHead and myHead.Position
    if not origin then return args, nil end

    local lookCF = CFrame.new(origin, predicted)
    local hitData = {
        [1] = {
            [1] = {
                Instance = targetPart,
                Normal = Vector3.new(0, 1, 0),
                Position = predicted
            }
        }
    }

    for i, v in ipairs(args) do
        if typeof(v) == "CFrame" then
            args[i] = lookCF
        elseif typeof(v) == "table" then
            args[i] = hitData
        end
    end

    if isCurrentShotgun() then
        args[4] = lookCF
        local pellets = {}
        for _ = 1, 6 do
            local spread = Vector3.new(math.random(-2,2)*0.03, math.random(-2,2)*0.03, math.random(-2,2)*0.03)
            table.insert(pellets, {[1] = {Instance = targetPart, Normal = Vector3.new(0,1,0), Position = predicted + spread}})
        end
        args[5] = pellets
    else
        args[4] = lookCF
        args[5] = hitData
    end

    pcall(function() CreateSilentLaser(origin, predicted) end)
    return args, target
end

--==================================================
-- HOOKS
--==================================================

task.spawn(function()
    while not SendRemote do task.wait(0.2) end

    local hooked = false

    if type(hookfunction) == "function" then
        pcall(function()
            local oldFireServer
            oldFireServer = hookfunction(SendRemote.FireServer, function(self, ...)
                if self ~= SendRemote then
                    return oldFireServer(self, ...)
                end

                local args = {...}

                if SilentAimEnabled then
                    local isShoot = false
                    for _, v in ipairs(args) do
                        if typeof(v) == "string" and (string.find(string.lower(v), "shoot") or string.find(string.lower(v), "fire") or v == "shoot_gun") then
                            isShoot = true
                            break
                        end
                    end
                    if isShoot or args[2] == "shoot_gun" or args[1] == "shoot_gun" then
                        args = ApplySourceSilentAim(args)
                        return oldFireServer(self, unpack(args))
                    end
                end

                return oldFireServer(self, ...)
            end)
            if oldFireServer then hooked = true end
        end)
    end

    if not hooked and type(hookmetamethod) == "function" and type(getnamecallmethod) == "function" then
        pcall(function()
            local oldNamecall
            local callback = function(self, ...)
                if self == SendRemote and getnamecallmethod() == "FireServer" then
                    local args = {...}

                    if SilentAimEnabled then
                        local isShoot = false
                        for _, v in ipairs(args) do
                            if typeof(v) == "string" and (string.find(string.lower(v), "shoot") or string.find(string.lower(v), "fire") or v == "shoot_gun") then
                                isShoot = true
                                break
                            end
                        end
                        if isShoot or args[2] == "shoot_gun" or args[1] == "shoot_gun" then
                            args = ApplySourceSilentAim(args)
                            return oldNamecall(self, unpack(args))
                        end
                    end

                    return oldNamecall(self, ...)
                end
                return oldNamecall(self, ...)
            end

            if type(newcclosure) == "function" then callback = newcclosure(callback) end
            oldNamecall = hookmetamethod(game, "__namecall", callback)
            if oldNamecall then hooked = true end
        end)
    end

    if not hooked and type(getrawmetatable) == "function" and type(getnamecallmethod) == "function" then
        pcall(function()
            local mt = getrawmetatable(game)
            if not mt then return end
            local oldNamecall = mt.__namecall
            if type(oldNamecall) ~= "function" then return end

            if type(setreadonly) == "function" then
                pcall(function() setreadonly(mt, false) end)
            elseif type(make_writeable) == "function" then
                pcall(function() make_writeable(mt) end)
            end

            local callback = function(self, ...)
                if self == SendRemote and getnamecallmethod() == "FireServer" then
                    local args = {...}

                    if SilentAimEnabled then
                        local isShoot = false
                        for _, v in ipairs(args) do
                            if typeof(v) == "string" and (string.find(string.lower(v), "shoot") or string.find(string.lower(v), "fire") or v == "shoot_gun") then
                                isShoot = true
                                break
                            end
                        end
                        if isShoot or args[2] == "shoot_gun" or args[1] == "shoot_gun" then
                            args = ApplySourceSilentAim(args)
                            return oldNamecall(self, unpack(args))
                        end
                    end

                    return oldNamecall(self, ...)
                end
                return oldNamecall(self, ...)
            end

            if type(newcclosure) == "function" then callback = newcclosure(callback) end
            mt.__namecall = callback
            if type(setreadonly) == "function" then
                pcall(function() setreadonly(mt, true) end)
            end
            hooked = true
        end)
    end

    if hooked then
        print("[AUTO SAL] Hook de disparo instalado.")
    else
        warn("[AUTO SAL] No se pudo instalar el hook.")
    end
end)

--==================================================
-- HISTORIAL DE VELOCIDAD
--==================================================

local velocityTimer = 0

RunService.Heartbeat:Connect(function(dt)
    if not SilentAimEnabled then
        if next(VelocityHistory) ~= nil then table.clear(VelocityHistory) end
        return
    end

    velocityTimer += dt
    if velocityTimer < 0.05 then return end
    velocityTimer = 0

    for _, pl in ipairs(Players:GetPlayers()) do
        if pl ~= Player and pl.Character then
            local root = pl.Character:FindFirstChild("HumanoidRootPart")
            local hum = pl.Character:FindFirstChildOfClass("Humanoid")
            if root and hum and hum.Health > 0 then
                VelocityHistory[pl] = VelocityHistory[pl] or {}
                table.insert(VelocityHistory[pl], {time = os.clock(), pos = root.Position})
                if #VelocityHistory[pl] > VelocitySamples then
                    table.remove(VelocityHistory[pl], 1)
                end
            else
                VelocityHistory[pl] = nil
            end
        end
    end
end)

Players.PlayerRemoving:Connect(function(pl)
    VelocityHistory[pl] = nil
    Sticky.WeaponCache[pl] = nil
    if SourceSilentTarget == pl then SourceSilentTarget = nil end
    if Sticky.Locked == pl then
        Sticky.Locked = nil
        Sticky.LockForward = nil
        Sticky.CacheAt = 0
        Sticky.CacheValue = nil
    end
end)

--==================================================
-- LOOP VISUAL + TARGET
--==================================================

RunService.RenderStepped:Connect(function()
    Camera = workspace.CurrentCamera
    if not Camera then return end

    if SilentAimEnabled then
        SourceSilentTarget = StevAutoShoot.Override or GetStickyTarget(FOVSize)
    else
        SourceSilentTarget = nil
    end

    FOVCircle.Visible = FOVEnabled
    if FOVEnabled then
        FOVCircle.Size = UDim2.fromOffset(FOVSize * 2, FOVSize * 2)
        FOVStroke.Thickness = FOVThickness
    end

    local target = RedLineLockEnabled and (SilentAimEnabled and SourceSilentTarget or GetStickyTarget(FOVSize)) or nil
    if IsSafe(target) then target = nil end

    if target and target.Character and Player.Character then
        local targetChar = target.Character
        local targetPart, targetOffset = getBypassedTargetPart(targetChar, SelectedPart)
        if targetPart then
            local to3, toOn = Camera:WorldToViewportPoint(targetPart.Position + targetOffset)

            if toOn and to3.Z > 0 then
                local from = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
                local to = Vector2.new(to3.X, to3.Y)
                local diff = to - from
                local len = diff.Magnitude

                if len > 0.5 then
                    TargetLine.Position = UDim2.fromOffset((from.X + to.X) / 2, (from.Y + to.Y) / 2)
                    TargetLine.Size = UDim2.fromOffset(len, 2.5)
                    TargetLine.Rotation = math.deg(math.atan2(diff.Y, diff.X))
                    TargetLine.Visible = true
                else
                    TargetLine.Visible = false
                end

                TargetBox.Position = UDim2.fromOffset(to.X, to.Y)
                TargetBox.Visible = true
                SetLockColor(IsDirectVisualTargetVisible(targetChar, targetPart))
            else
                HideVisuals()
            end
        else
            HideVisuals()
        end
    else
        HideVisuals()
    end
end)

--==================================================
-- AUTO SHOT (DRIVER)
--==================================================

local lastShotAt = 0
local AUTO_SHOT_INTERVAL = 0.18

RunService.Heartbeat:Connect(function()
    if not AutoShotEnabled or not SilentAimEnabled then
        if StevAutoShoot.Override then
            StevAutoShoot.Reset()
        end
        return
    end

    local char = Player.Character
    local head = char and char:FindFirstChild("Head")
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not head or not root then
        StevAutoShoot.Reset()
        return
    end

    local target = StevAutoShoot.Find(char, head, root)
    if not target then return end

    if os.clock() - lastShotAt < AUTO_SHOT_INTERVAL then return end

    local tool = char:FindFirstChildOfClass("Tool")
    if not tool then return end

    local ammo = tool:GetAttribute("current_ammo") or tool:GetAttribute("Ammo")
    if ammo ~= nil and tonumber(ammo) and tonumber(ammo) <= 0 then return end

    lastShotAt = os.clock()
    pcall(function() tool:Activate() end)
end)

--==================================================
-- STAMINA
--==================================================

RunService.Heartbeat:Connect(function()
    if not InfiniteStamina then return end
    local char = Player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then
        pcall(function() hum:SetAttribute("Stamina", 100) end)
    end
end)

--==================================================
-- BOTÓN FLOTANTE
--==================================================

local old = PlayerGui:FindFirstChild("SAL_OpenButton")

if old then
    old:Destroy()
end

local ButtonGui = Instance.new("ScreenGui")
ButtonGui.Name = "SAL_OpenButton"
ButtonGui.ResetOnSpawn = false
ButtonGui.Parent = PlayerGui

local Button = Instance.new("ImageButton")
Button.Name = "Open"
Button.Size = UDim2.fromOffset(42,42)
Button.Position = UDim2.new(0,18,0.5,-21)
Button.BackgroundColor3 = Color3.fromRGB(0,0,0)
Button.BorderSizePixel = 0
Button.Image = "rbxassetid://93371975203707"
Button.ScaleType = Enum.ScaleType.Fit
Button.Parent = ButtonGui

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0,7)
Corner.Parent = Button

local Border = Instance.new("UIStroke")
Border.Color = Color3.fromRGB(255,255,255)
Border.Thickness = 2
Border.Parent = Button

local isOpen = false

Button.MouseButton1Click:Connect(function()
    if isOpen then
        local successClose = pcall(function()
            Window:Close()
        end)

        if successClose then
            isOpen = false
        end
    else
        local successOpen = pcall(function()
            Window:Open()
        end)

        if successOpen then
            isOpen = true
        end
    end
end)