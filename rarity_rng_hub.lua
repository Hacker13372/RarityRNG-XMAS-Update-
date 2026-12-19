local Players = game:GetService("Players")
local VirtualInputManager = game:GetService("VirtualInputManager")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local Workspace = game:GetService("Workspace")
local VirtualUser = game:GetService("VirtualUser")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

if playerGui:FindFirstChild("RarityRNG_AutoHelper") then
    playerGui.RarityRNG_AutoHelper:Destroy()
end

-- Таблица локализаций (EN по умолчанию, RU, DE)
local Translations = {
    EN = {
        windowTitle = "Rarity RNG Hub",
        tabHub = "Hub",
        tabScript = "Script",
        tabMisc = "Misc",
        tabSettings = "Settings",
        authorText = "Script made by: Shadow",
        disclaimerText = "SHADOW IS NOT RESPONSIBLE FOR ANY CONSEQUENCES OF USING THIS SCRIPT!",
        farmHeader = "Auto Farm & Collect:",
        housesOn = "Collect Houses (Xmas): ON",
        housesOff = "Collect Houses (Xmas): OFF",
        lootOn = "Collect Map Loot & Gifts: ON",
        lootOff = "Collect Map Loot & Gifts: OFF",
        merchHeader = "Auto-Buy Merchants (Queue):",
        xmasOn = "Xmas Merchant: ON",
        xmasOff = "Xmas Merchant: OFF",
        santaOn = "Santa Merchant: ON",
        santaOff = "Santa Merchant: OFF",
        desertOn = "Desert Merchant: ON",
        desertOff = "Desert Merchant: OFF",
        potionOn = "Potion Merchant: ON",
        potionOff = "Potion Merchant: OFF",
        lockedTag = " [LOCKED]",
        miscHeader = "Auto-Clicker & Anti-AFK:",
        antiAfkOn = "Anti-AFK (20m Kick): ON",
        antiAfkOff = "Anti-AFK (20m Kick): OFF",
        min = "min",
        sec = "sec",
        ms = "ms",
        clickerOn = "CLICKER: ON",
        clickerOff = "CLICKER: OFF",
        langSettingHeader = "Interface Language:",
        keysSettingHeader = "Keybind Settings:",
        bindMenu = "Hide Menu Key: ",
        bindClicker = "Clicker Key: ",
        noneKey = "None",
        pressKey = "Press key (ESC = Clear)..."
    },
    RU = {
        windowTitle = "Rarity RNG Хаб",
        tabHub = "Хаб",
        tabScript = "Скрипт",
        tabMisc = "Прочее",
        tabSettings = "Настройки",
        authorText = "Скрипт сделал: Тень",
        disclaimerText = "ЗА ПОСЛЕДСТВИЯ ИСПОЛЬЗОВАНИЯ СКРИПТА ТЕНЬ НЕ ОТВЕЧАЕТ!",
        farmHeader = "Авто-фарм и сбор:",
        housesOn = "Сбор домиков (Xmas): ВКЛ",
        housesOff = "Сбор домиков (Xmas): ВЫКЛ",
        lootOn = "Сбор лута и подарков: ВКЛ",
        lootOff = "Сбор лута и подарков: ВЫКЛ",
        merchHeader = "Авто-скупка (Очередь):",
        xmasOn = "Xmas Merchant: ВКЛ",
        xmasOff = "Xmas Merchant: ВЫКЛ",
        santaOn = "Santa Merchant: ВКЛ",
        santaOff = "Santa Merchant: ВЫКЛ",
        desertOn = "Desert Merchant: ВКЛ",
        desertOff = "Desert Merchant: ВЫКЛ",
        potionOn = "Potion Merchant: ВКЛ",
        potionOff = "Potion Merchant: ВЫКЛ",
        lockedTag = " [ЗАКРЫТО]",
        miscHeader = "Автокликер и Анти-АФК:",
        antiAfkOn = "Анти-АФК (Защита): ВКЛ",
        antiAfkOff = "Анти-АФК (Защита): ВЫКЛ",
        min = "мин",
        sec = "сек",
        ms = "мс",
        clickerOn = "КЛИКЕР: ВКЛ",
        clickerOff = "КЛИКЕР: ВЫКЛ",
        langSettingHeader = "Язык интерфейса:",
        keysSettingHeader = "Настройки клавиш:",
        bindMenu = "Кнопка меню: ",
        bindClicker = "Кнопка кликера: ",
        noneKey = "Не задана",
        pressKey = "Нажми (ESC = Сброс)..."
    },
    DE = {
        windowTitle = "Rarity RNG Hub",
        tabHub = "Hub",
        tabScript = "Skript",
        tabMisc = "Sonstiges",
        tabSettings = "Einstellungen",
        authorText = "Skript erstellt von: Schatten",
        disclaimerText = "SCHATTEN ÜBERNIMMT KEINE VERANTWORTUNG FÜR DIE FOLGEN DER NUTZUNG DIESES SKRIPTS!",
        farmHeader = "Auto-Farm & Sammeln:",
        housesOn = "Häuser sammeln (Xmas): AN",
        housesOff = "Häuser sammeln (Xmas): AUS",
        lootOn = "Loot & Geschenke sammeln: AN",
        lootOff = "Loot & Geschenke sammeln: AUS",
        merchHeader = "Auto-Kauf (Warteschlange):",
        xmasOn = "Xmas Merchant: AN",
        xmasOff = "Xmas Merchant: AUS",
        santaOn = "Santa Merchant: AN",
        santaOff = "Santa Merchant: AUS",
        desertOn = "Desert Merchant: AN",
        desertOff = "Desert Merchant: AUS",
        potionOn = "Potion Merchant: AN",
        potionOff = "Potion Merchant: AUS",
        lockedTag = " [GESPERRT]",
        miscHeader = "Auto-Klicker & Anti-AFK:",
        antiAfkOn = "Anti-AFK (Schutz): AN",
        antiAfkOff = "Anti-AFK (Schutz): AUS",
        min = "Min",
        sec = "Sek",
        ms = "Ms",
        clickerOn = "KLICKER: AN",
        clickerOff = "KLICKER: AUS",
        langSettingHeader = "Sprache der Oberfläche:",
        keysSettingHeader = "Tastenbelegung:",
        bindMenu = "Menü-Taste: ",
        bindClicker = "Klicker-Taste: ",
        noneKey = "Keine",
        pressKey = "Taste (ESC = Löschen)..."
    }
}

local currentLang = "EN"
local L = Translations.EN

local GIFT_CHECK_INTERVAL = 15

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "RarityRNG_AutoHelper"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = playerGui

local function makeDraggable(guiObject, dragHandle, connections)
    local handle = dragHandle or guiObject
    local dragging = false
    local dragInput = nil
    local dragStart = Vector2.zero
    local startPos = guiObject.Position

    local c1 = handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = guiObject.Position
            dragInput = input

            local cEnd
            cEnd = input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                    if cEnd then cEnd:Disconnect() end
                end
            end)
            if connections then table.insert(connections, cEnd) end
        end
    end)

    local c2 = handle.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)

    local c3 = UserInputService.InputChanged:Connect(function(input)
        if dragging and input == dragInput then
            local delta = input.Position - dragStart
            guiObject.Position = UDim2.new(
                startPos.X.Scale,
                startPos.X.Offset + delta.X,
                startPos.Y.Scale,
                startPos.Y.Offset + delta.Y
            )
        end
    end)

    if connections then
        table.insert(connections, c1)
        table.insert(connections, c2)
        table.insert(connections, c3)
    end
end

-- ==========================================
-- ФУНКЦИЯ ЗАПУСКА ОСНОВНОГО ХАБА
-- ==========================================
local function launchMainHub(langCode)
    currentLang = langCode or "EN"
    L = Translations[currentLang] or Translations.EN

    local scriptAlive = true
    local isCleanedUp = false
    local currentTab = "Hub"

    local clickerEnabled = false
    local antiAfkEnabled = false
    local autoHousesEnabled = false
    local autoCollectEnabled = false
    local autoMerchants = {
        Xmas = false,
        Santas = false,
        Desert = false,
        Potion = false
    }

    local toggleKey = nil
    local menuKey = Enum.KeyCode.RightShift
    local bindingTarget = nil
    local isBuying = false

    local connections = {}
    local function trackConn(conn)
        if conn then
            table.insert(connections, conn)
        end
        return conn
    end

    local function getMerchantZoneInfo(merchantKey)
        if merchantKey == "Xmas" then
            return "Xmas", "Xmas Merchant"
        elseif merchantKey == "Santas" then
            return "Xmas", "Santa Merchant"
        elseif merchantKey == "Desert" then
            return "Desert", "Desert Merchant"
        elseif merchantKey == "Potion" then
            return "Void", "Potion Merchant"
        end
        return "Xmas", "Xmas Merchant"
    end

    local function isZoneLocked(zoneName)
        local main = playerGui:FindFirstChild("Main")
        local frames = main and main:FindFirstChild("Frames")
        local teleport = frames and frames:FindFirstChild("Teleport")
        local tpHolder = teleport and teleport:FindFirstChild("Holder")
        if not tpHolder then
            return nil
        end

        local zoneFrame = tpHolder:FindFirstChild(zoneName)
        if not zoneFrame then
            return true
        end

        for _, desc in ipairs(zoneFrame:GetDescendants()) do
            if desc:IsA("GuiObject") and desc.Visible then
                local nLow = string.lower(desc.Name)
                if string.find(nLow, "lock") then
                    return true
                end
                if desc:IsA("TextLabel") and (string.find(nLow, "status") or string.find(nLow, "lock") or string.find(nLow, "req")) then
                    local tLow = string.lower(desc.Text)
                    if string.find(tLow, "locked") or string.find(tLow, "unlock") or string.find(tLow, "required") then
                        return true
                    end
                end
            end
        end

        local zHolder = zoneFrame:FindFirstChild("Holder")
        local remoteAccess = zHolder and zHolder:FindFirstChild("RemoteAccess")
        if remoteAccess and not remoteAccess.Visible then
            return true
        end

        return false
    end

    -- Плавающая кнопка [H]
    local floatBtn = Instance.new("TextButton")
    floatBtn.Size = UDim2.new(0, 34, 0, 34)
    floatBtn.Position = UDim2.new(0, 12, 0.5, -17)
    floatBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 44)
    floatBtn.Text = "H"
    floatBtn.TextColor3 = Color3.fromRGB(235, 235, 245)
    floatBtn.Font = Enum.Font.GothamBold
    floatBtn.TextSize = 15
    floatBtn.Active = true
    floatBtn.Parent = screenGui

    local floatCorner = Instance.new("UICorner")
    floatCorner.CornerRadius = UDim.new(0, 8)
    floatCorner.Parent = floatBtn

    local floatStroke = Instance.new("UIStroke")
    floatStroke.Color = Color3.fromRGB(80, 130, 210)
    floatStroke.Thickness = 1.5
    floatStroke.Parent = floatBtn

    -- Главное окно (410x265)
    local mainFrame = Instance.new("Frame")
    mainFrame.Size = UDim2.new(0, 410, 0, 265)
    mainFrame.Position = UDim2.new(0.5, -205, 0.5, -132)
    mainFrame.BackgroundColor3 = Color3.fromRGB(24, 24, 30)
    mainFrame.BorderSizePixel = 0
    mainFrame.Active = true
    mainFrame.Parent = screenGui

    local mainCorner = Instance.new("UICorner")
    mainCorner.CornerRadius = UDim.new(0, 10)
    mainCorner.Parent = mainFrame

    local mainStroke = Instance.new("UIStroke")
    mainStroke.Color = Color3.fromRGB(60, 60, 75)
    mainStroke.Thickness = 1.2
    mainStroke.Parent = mainFrame

    -- Верхняя шапка окна
    local topBar = Instance.new("Frame")
    topBar.Size = UDim2.new(1, 0, 0, 32)
    topBar.BackgroundColor3 = Color3.fromRGB(30, 30, 38)
    topBar.BorderSizePixel = 0
    topBar.Parent = mainFrame

    local topCorner = Instance.new("UICorner")
    topCorner.CornerRadius = UDim.new(0, 10)
    topCorner.Parent = topBar

    local topTitle = Instance.new("TextLabel")
    topTitle.Size = UDim2.new(1, -70, 1, 0)
    topTitle.Position = UDim2.new(0, 12, 0, 0)
    topTitle.BackgroundTransparency = 1
    topTitle.Text = L.windowTitle
    topTitle.TextXAlignment = Enum.TextXAlignment.Left
    topTitle.TextColor3 = Color3.fromRGB(240, 240, 245)
    topTitle.Font = Enum.Font.GothamBold
    topTitle.TextSize = 13
    topTitle.Parent = topBar

    local minBtn = Instance.new("TextButton")
    minBtn.Size = UDim2.new(0, 24, 0, 22)
    minBtn.Position = UDim2.new(1, -56, 0, 5)
    minBtn.BackgroundColor3 = Color3.fromRGB(55, 55, 68)
    minBtn.Text = "-"
    minBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    minBtn.Font = Enum.Font.GothamBold
    minBtn.TextSize = 14
    minBtn.Parent = topBar

    local minCorner = Instance.new("UICorner")
    minCorner.CornerRadius = UDim.new(0, 5)
    minCorner.Parent = minBtn

    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.new(0, 24, 0, 22)
    closeBtn.Position = UDim2.new(1, -28, 0, 5)
    closeBtn.BackgroundColor3 = Color3.fromRGB(185, 50, 50)
    closeBtn.Text = "X"
    closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.TextSize = 12
    closeBtn.Parent = topBar

    local closeCorner = Instance.new("UICorner")
    closeCorner.CornerRadius = UDim.new(0, 5)
    closeCorner.Parent = closeBtn

    makeDraggable(floatBtn, floatBtn, connections)
    makeDraggable(mainFrame, topBar, connections)

    trackConn(floatBtn.MouseButton1Click:Connect(function()
        mainFrame.Visible = not mainFrame.Visible
    end))
    trackConn(minBtn.MouseButton1Click:Connect(function()
        mainFrame.Visible = false
    end))

    -- Левая панель вкладок
    local sidebar = Instance.new("Frame")
    sidebar.Size = UDim2.new(0, 108, 1, -38)
    sidebar.Position = UDim2.new(0, 6, 0, 34)
    sidebar.BackgroundColor3 = Color3.fromRGB(30, 30, 38)
    sidebar.BorderSizePixel = 0
    sidebar.Parent = mainFrame

    local sideCorner = Instance.new("UICorner")
    sideCorner.CornerRadius = UDim.new(0, 8)
    sideCorner.Parent = sidebar

    -- Правая область контента
    local contentArea = Instance.new("Frame")
    contentArea.Size = UDim2.new(1, -124, 1, -38)
    contentArea.Position = UDim2.new(0, 118, 0, 34)
    contentArea.BackgroundColor3 = Color3.fromRGB(30, 30, 38)
    contentArea.BorderSizePixel = 0
    contentArea.Parent = mainFrame

    local contentCorner = Instance.new("UICorner")
    contentCorner.CornerRadius = UDim.new(0, 8)
    contentCorner.Parent = contentArea

    local tabPages = {}
    local tabButtons = {}

    local function createPage(tabKey, isScroll, canvasHeight)
        local page
        if isScroll then
            page = Instance.new("ScrollingFrame")
            page.ScrollBarThickness = 4
            page.ScrollBarImageColor3 = Color3.fromRGB(90, 90, 110)
            page.CanvasSize = UDim2.new(0, 0, 0, canvasHeight or 260)
        else
            page = Instance.new("Frame")
        end
        page.Size = UDim2.new(1, -12, 1, -12)
        page.Position = UDim2.new(0, 6, 0, 6)
        page.BackgroundTransparency = 1
        page.BorderSizePixel = 0
        page.Visible = (tabKey == currentTab)
        page.Parent = contentArea
        tabPages[tabKey] = page
        return page
    end

    local pageHub = createPage("Hub", false)
    local pageScript = createPage("Script", true, 255)
    local pageMisc = createPage("Misc", false)
    local pageSettings = createPage("Settings", false)

    local function switchTab(tabKey)
        currentTab = tabKey
        for key, page in pairs(tabPages) do
            page.Visible = (key == tabKey)
        end
        for key, btn in pairs(tabButtons) do
            if key == tabKey then
                btn.BackgroundColor3 = Color3.fromRGB(65, 130, 215)
                btn.TextColor3 = Color3.fromRGB(255, 255, 255)
            else
                btn.BackgroundColor3 = Color3.fromRGB(42, 42, 52)
                btn.TextColor3 = Color3.fromRGB(190, 190, 200)
            end
        end
    end

    local function createSidebarBtn(tabKey, yPos)
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(1, -12, 0, 34)
        btn.Position = UDim2.new(0, 6, 0, yPos)
        btn.BackgroundColor3 = Color3.fromRGB(42, 42, 52)
        btn.Text = ""
        btn.Font = Enum.Font.GothamBold
        btn.TextSize = 12
        btn.Parent = sidebar

        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 6)
        corner.Parent = btn

        trackConn(btn.MouseButton1Click:Connect(function()
            switchTab(tabKey)
        end))

        tabButtons[tabKey] = btn
        return btn
    end

    local btnTabHub = createSidebarBtn("Hub", 8)
    local btnTabScript = createSidebarBtn("Script", 48)
    local btnTabMisc = createSidebarBtn("Misc", 88)
    local btnTabSettings = createSidebarBtn("Settings", 128)

    local updateAllTexts

    -- ВКЛАДКА 1: HUB
    local authorBox = Instance.new("Frame")
    authorBox.Size = UDim2.new(1, -8, 0, 46)
    authorBox.Position = UDim2.new(0, 4, 0, 6)
    authorBox.BackgroundColor3 = Color3.fromRGB(40, 40, 52)
    authorBox.BorderSizePixel = 0
    authorBox.Parent = pageHub

    local authorCorner = Instance.new("UICorner")
    authorCorner.CornerRadius = UDim.new(0, 7)
    authorCorner.Parent = authorBox

    local authorLbl = Instance.new("TextLabel")
    authorLbl.Size = UDim2.new(1, -16, 1, 0)
    authorLbl.Position = UDim2.new(0, 8, 0, 0)
    authorLbl.BackgroundTransparency = 1
    authorLbl.Text = L.authorText
    authorLbl.TextColor3 = Color3.fromRGB(240, 240, 250)
    authorLbl.Font = Enum.Font.GothamBold
    authorLbl.TextSize = 15
    authorLbl.Parent = authorBox

    local disclaimerBox = Instance.new("Frame")
    disclaimerBox.Size = UDim2.new(1, -8, 0, 145)
    disclaimerBox.Position = UDim2.new(0, 4, 0, 62)
    disclaimerBox.BackgroundColor3 = Color3.fromRGB(48, 26, 30)
    disclaimerBox.BorderSizePixel = 0
    disclaimerBox.Parent = pageHub

    local discCorner = Instance.new("UICorner")
    discCorner.CornerRadius = UDim.new(0, 7)
    discCorner.Parent = disclaimerBox

    local discStroke = Instance.new("UIStroke")
    discStroke.Color = Color3.fromRGB(220, 55, 55)
    discStroke.Thickness = 1.5
    discStroke.Parent = disclaimerBox

    local disclaimerLbl = Instance.new("TextLabel")
    disclaimerLbl.Size = UDim2.new(1, -16, 1, -16)
    disclaimerLbl.Position = UDim2.new(0, 8, 0, 8)
    disclaimerLbl.BackgroundTransparency = 1
    disclaimerLbl.Text = L.disclaimerText
    disclaimerLbl.TextWrapped = true
    disclaimerLbl.TextColor3 = Color3.fromRGB(255, 65, 65)
    disclaimerLbl.Font = Enum.Font.GothamBlack
    disclaimerLbl.TextSize = 16
    disclaimerLbl.Parent = disclaimerBox

    -- ВКЛАДКА 2: SCRIPT
    local farmHeaderLbl = Instance.new("TextLabel")
    farmHeaderLbl.Size = UDim2.new(1, -8, 0, 18)
    farmHeaderLbl.Position = UDim2.new(0, 2, 0, 0)
    farmHeaderLbl.BackgroundTransparency = 1
    farmHeaderLbl.Text = L.farmHeader
    farmHeaderLbl.TextXAlignment = Enum.TextXAlignment.Left
    farmHeaderLbl.TextColor3 = Color3.fromRGB(175, 175, 190)
    farmHeaderLbl.Font = Enum.Font.GothamBold
    farmHeaderLbl.TextSize = 11
    farmHeaderLbl.Parent = pageScript

    local housesBtn = Instance.new("TextButton")
    housesBtn.Size = UDim2.new(1, -10, 0, 28)
    housesBtn.Position = UDim2.new(0, 2, 0, 22)
    housesBtn.BackgroundColor3 = Color3.fromRGB(48, 48, 60)
    housesBtn.Text = L.housesOff
    housesBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    housesBtn.Font = Enum.Font.GothamBold
    housesBtn.TextSize = 11
    housesBtn.Parent = pageScript
    Instance.new("UICorner", housesBtn).CornerRadius = UDim.new(0, 6)

    trackConn(housesBtn.MouseButton1Click:Connect(function()
        if not scriptAlive then return end
        autoHousesEnabled = not autoHousesEnabled
        housesBtn.Text = autoHousesEnabled and L.housesOn or L.housesOff
        housesBtn.BackgroundColor3 = autoHousesEnabled and Color3.fromRGB(55, 165, 215) or Color3.fromRGB(48, 48, 60)
    end))

    local collectBtn = Instance.new("TextButton")
    collectBtn.Size = UDim2.new(1, -10, 0, 28)
    collectBtn.Position = UDim2.new(0, 2, 0, 55)
    collectBtn.BackgroundColor3 = Color3.fromRGB(48, 48, 60)
    collectBtn.Text = L.lootOff
    collectBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    collectBtn.Font = Enum.Font.GothamBold
    collectBtn.TextSize = 11
    collectBtn.Parent = pageScript
    Instance.new("UICorner", collectBtn).CornerRadius = UDim.new(0, 6)

    trackConn(collectBtn.MouseButton1Click:Connect(function()
        if not scriptAlive then return end
        autoCollectEnabled = not autoCollectEnabled
        collectBtn.Text = autoCollectEnabled and L.lootOn or L.lootOff
        collectBtn.BackgroundColor3 = autoCollectEnabled and Color3.fromRGB(130, 95, 215) or Color3.fromRGB(48, 48, 60)
    end))

    local merchHeaderLbl = Instance.new("TextLabel")
    merchHeaderLbl.Size = UDim2.new(1, -8, 0, 18)
    merchHeaderLbl.Position = UDim2.new(0, 2, 0, 92)
    merchHeaderLbl.BackgroundTransparency = 1
    merchHeaderLbl.Text = L.merchHeader
    merchHeaderLbl.TextXAlignment = Enum.TextXAlignment.Left
    merchHeaderLbl.TextColor3 = Color3.fromRGB(175, 175, 190)
    merchHeaderLbl.Font = Enum.Font.GothamBold
    merchHeaderLbl.TextSize = 11
    merchHeaderLbl.Parent = pageScript

    local pendingQueue = {}
    local function enqueueMerchant(mKey)
        if not autoMerchants[mKey] or not scriptAlive then return end
        local zoneName = getMerchantZoneInfo(mKey)
        if isZoneLocked(zoneName) == true then return end
        for _, existing in ipairs(pendingQueue) do
            if existing == mKey then return end
        end
        table.insert(pendingQueue, mKey)
    end

    local merchBtnRefs = {}
    local merchColors = {
        Xmas = Color3.fromRGB(210, 70, 70),
        Santas = Color3.fromRGB(210, 125, 45),
        Desert = Color3.fromRGB(205, 165, 40),
        Potion = Color3.fromRGB(65, 150, 215)
    }

    local function createMerchantToggle(keyName, yPos)
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(1, -10, 0, 28)
        btn.Position = UDim2.new(0, 2, 0, yPos)
        btn.BackgroundColor3 = Color3.fromRGB(48, 48, 60)
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        btn.Font = Enum.Font.GothamBold
        btn.TextSize = 11
        btn.Parent = pageScript
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)

        trackConn(btn.MouseButton1Click:Connect(function()
            if not scriptAlive then return end
            local zoneName = getMerchantZoneInfo(keyName)
            if isZoneLocked(zoneName) == true then
                autoMerchants[keyName] = false
                if updateAllTexts then updateAllTexts() end
                return
            end
            autoMerchants[keyName] = not autoMerchants[keyName]
            if updateAllTexts then updateAllTexts() end
            if autoMerchants[keyName] then
                enqueueMerchant(keyName)
            end
        end))

        merchBtnRefs[keyName] = btn
        return btn
    end

    createMerchantToggle("Xmas", 114)
    createMerchantToggle("Santas", 147)
    createMerchantToggle("Desert", 180)
    createMerchantToggle("Potion", 213)

    -- ВКЛАДКА 3: MISC
    local miscHeaderLbl = Instance.new("TextLabel")
    miscHeaderLbl.Size = UDim2.new(1, -8, 0, 18)
    miscHeaderLbl.Position = UDim2.new(0, 4, 0, 2)
    miscHeaderLbl.BackgroundTransparency = 1
    miscHeaderLbl.Text = L.miscHeader
    miscHeaderLbl.TextXAlignment = Enum.TextXAlignment.Left
    miscHeaderLbl.TextColor3 = Color3.fromRGB(175, 175, 190)
    miscHeaderLbl.Font = Enum.Font.GothamBold
    miscHeaderLbl.TextSize = 11
    miscHeaderLbl.Parent = pageMisc

    local antiAfkBtn = Instance.new("TextButton")
    antiAfkBtn.Size = UDim2.new(1, -8, 0, 30)
    antiAfkBtn.Position = UDim2.new(0, 4, 0, 24)
    antiAfkBtn.BackgroundColor3 = Color3.fromRGB(48, 48, 60)
    antiAfkBtn.Text = L.antiAfkOff
    antiAfkBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    antiAfkBtn.Font = Enum.Font.GothamBold
    antiAfkBtn.TextSize = 11
    antiAfkBtn.Parent = pageMisc
    Instance.new("UICorner", antiAfkBtn).CornerRadius = UDim.new(0, 6)

    trackConn(antiAfkBtn.MouseButton1Click:Connect(function()
        if not scriptAlive then return end
        antiAfkEnabled = not antiAfkEnabled
        antiAfkBtn.Text = antiAfkEnabled and L.antiAfkOn or L.antiAfkOff
        antiAfkBtn.BackgroundColor3 = antiAfkEnabled and Color3.fromRGB(60, 155, 210) or Color3.fromRGB(48, 48, 60)
    end))

    local timeLabels = {}
    local function createTimeInput(keyName, defaultVal, xPos)
        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(0, 82, 0, 14)
        lbl.Position = UDim2.new(0, xPos, 0, 62)
        lbl.BackgroundTransparency = 1
        lbl.Text = L[keyName]
        lbl.TextColor3 = Color3.fromRGB(160, 160, 175)
        lbl.Font = Enum.Font.Gotham
        lbl.TextSize = 10
        lbl.Parent = pageMisc
        timeLabels[keyName] = lbl

        local box = Instance.new("TextBox")
        box.Size = UDim2.new(0, 82, 0, 28)
        box.Position = UDim2.new(0, xPos, 0, 78)
        box.BackgroundColor3 = Color3.fromRGB(45, 45, 56)
        box.Text = defaultVal
        box.TextColor3 = Color3.fromRGB(255, 255, 255)
        box.Font = Enum.Font.GothamBold
        box.TextSize = 13
        box.ClearTextOnFocus = false
        box.Parent = pageMisc
        Instance.new("UICorner", box).CornerRadius = UDim.new(0, 6)
        return box
    end

    local minBox = createTimeInput("min", "0", 4)
    local secBox = createTimeInput("sec", "0", 95)
    local msBox = createTimeInput("ms", "50", 186)

    local toggleClickerBtn = Instance.new("TextButton")
    toggleClickerBtn.Size = UDim2.new(1, -8, 0, 42)
    toggleClickerBtn.Position = UDim2.new(0, 4, 0, 118)
    toggleClickerBtn.BackgroundColor3 = Color3.fromRGB(200, 60, 60)
    toggleClickerBtn.Text = L.clickerOff
    toggleClickerBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    toggleClickerBtn.Font = Enum.Font.GothamBold
    toggleClickerBtn.TextSize = 14
    toggleClickerBtn.Parent = pageMisc
    Instance.new("UICorner", toggleClickerBtn).CornerRadius = UDim.new(0, 6)

    -- ВКЛАДКА 4: SETTINGS
    local langSettingHeaderLbl = Instance.new("TextLabel")
    langSettingHeaderLbl.Size = UDim2.new(1, -8, 0, 18)
    langSettingHeaderLbl.Position = UDim2.new(0, 4, 0, 2)
    langSettingHeaderLbl.BackgroundTransparency = 1
    langSettingHeaderLbl.Text = L.langSettingHeader
    langSettingHeaderLbl.TextXAlignment = Enum.TextXAlignment.Left
    langSettingHeaderLbl.TextColor3 = Color3.fromRGB(175, 175, 190)
    langSettingHeaderLbl.Font = Enum.Font.GothamBold
    langSettingHeaderLbl.TextSize = 11
    langSettingHeaderLbl.Parent = pageSettings

    local langBtnRefs = {}
    local function createSettingLangBtn(code, labelText, xPos)
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(0, 84, 0, 28)
        btn.Position = UDim2.new(0, xPos, 0, 24)
        btn.BackgroundColor3 = (code == currentLang) and Color3.fromRGB(60, 165, 95) or Color3.fromRGB(45, 45, 56)
        btn.Text = labelText
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        btn.Font = Enum.Font.GothamBold
        btn.TextSize = 11
        btn.Parent = pageSettings
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)

        trackConn(btn.MouseButton1Click:Connect(function()
            currentLang = code
            L = Translations[code] or Translations.EN
            for k, b in pairs(langBtnRefs) do
                b.BackgroundColor3 = (k == code) and Color3.fromRGB(60, 165, 95) or Color3.fromRGB(45, 45, 56)
            end
            if updateAllTexts then updateAllTexts() end
        end))

        langBtnRefs[code] = btn
        return btn
    end

    createSettingLangBtn("EN", "English", 4)
    createSettingLangBtn("RU", "Русский", 94)
    createSettingLangBtn("DE", "Deutsch", 184)

    local keysSettingHeaderLbl = Instance.new("TextLabel")
    keysSettingHeaderLbl.Size = UDim2.new(1, -8, 0, 18)
    keysSettingHeaderLbl.Position = UDim2.new(0, 4, 0, 62)
    keysSettingHeaderLbl.BackgroundTransparency = 1
    keysSettingHeaderLbl.Text = L.keysSettingHeader
    keysSettingHeaderLbl.TextXAlignment = Enum.TextXAlignment.Left
    keysSettingHeaderLbl.TextColor3 = Color3.fromRGB(175, 175, 190)
    keysSettingHeaderLbl.Font = Enum.Font.GothamBold
    keysSettingHeaderLbl.TextSize = 11
    keysSettingHeaderLbl.Parent = pageSettings

    local bindClickerBtn = Instance.new("TextButton")
    bindClickerBtn.Size = UDim2.new(1, -8, 0, 30)
    bindClickerBtn.Position = UDim2.new(0, 4, 0, 84)
    bindClickerBtn.BackgroundColor3 = Color3.fromRGB(48, 48, 60)
    bindClickerBtn.Text = L.bindClicker .. L.noneKey
    bindClickerBtn.TextColor3 = Color3.fromRGB(220, 220, 230)
    bindClickerBtn.Font = Enum.Font.GothamBold
    bindClickerBtn.TextSize = 11
    bindClickerBtn.Parent = pageSettings
    Instance.new("UICorner", bindClickerBtn).CornerRadius = UDim.new(0, 6)

    local bindMenuBtn = Instance.new("TextButton")
    bindMenuBtn.Size = UDim2.new(1, -8, 0, 30)
    bindMenuBtn.Position = UDim2.new(0, 4, 0, 120)
    bindMenuBtn.BackgroundColor3 = Color3.fromRGB(48, 48, 60)
    bindMenuBtn.Text = L.bindMenu .. menuKey.Name
    bindMenuBtn.TextColor3 = Color3.fromRGB(220, 220, 230)
    bindMenuBtn.Font = Enum.Font.GothamBold
    bindMenuBtn.TextSize = 11
    bindMenuBtn.Parent = pageSettings
    Instance.new("UICorner", bindMenuBtn).CornerRadius = UDim.new(0, 6)

    local function refreshMerchantButtonUI(keyName, onText, offText)
        local btn = merchBtnRefs[keyName]
        if not btn then return end
        local zoneName = getMerchantZoneInfo(keyName)
        local locked = isZoneLocked(zoneName)
        if locked == true then
            autoMerchants[keyName] = false
            btn.Text = offText .. L.lockedTag
            btn.BackgroundColor3 = Color3.fromRGB(36, 36, 44)
            btn.TextColor3 = Color3.fromRGB(135, 135, 145)
        else
            local state = autoMerchants[keyName]
            btn.Text = state and onText or offText
            btn.BackgroundColor3 = state and merchColors[keyName] or Color3.fromRGB(48, 48, 60)
            btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        end
    end

    updateAllTexts = function()
        L = Translations[currentLang] or Translations.EN
        topTitle.Text = L.windowTitle
        btnTabHub.Text = L.tabHub
        btnTabScript.Text = L.tabScript
        btnTabMisc.Text = L.tabMisc
        btnTabSettings.Text = L.tabSettings
        authorLbl.Text = L.authorText
        disclaimerLbl.Text = L.disclaimerText
        farmHeaderLbl.Text = L.farmHeader
        housesBtn.Text = autoHousesEnabled and L.housesOn or L.housesOff
        collectBtn.Text = autoCollectEnabled and L.lootOn or L.lootOff
        merchHeaderLbl.Text = L.merchHeader
        refreshMerchantButtonUI("Xmas", L.xmasOn, L.xmasOff)
        refreshMerchantButtonUI("Santas", L.santaOn, L.santaOff)
        refreshMerchantButtonUI("Desert", L.desertOn, L.desertOff)
        refreshMerchantButtonUI("Potion", L.potionOn, L.potionOff)
        miscHeaderLbl.Text = L.miscHeader
        antiAfkBtn.Text = antiAfkEnabled and L.antiAfkOn or L.antiAfkOff
        timeLabels.min.Text = L.min
        timeLabels.sec.Text = L.sec
        timeLabels.ms.Text = L.ms
        toggleClickerBtn.Text = clickerEnabled and L.clickerOn or L.clickerOff
        langSettingHeaderLbl.Text = L.langSettingHeader
        keysSettingHeaderLbl.Text = L.keysSettingHeader
        local clickerKeyName = toggleKey and toggleKey.Name or L.noneKey
        local menuKeyName = menuKey and menuKey.Name or L.noneKey
        bindClickerBtn.Text = (bindingTarget == "clicker") and L.pressKey or (L.bindClicker .. clickerKeyName)
        bindMenuBtn.Text = (bindingTarget == "menu") and L.pressKey or (L.bindMenu .. menuKeyName)
    end

    updateAllTexts()
    switchTab("Hub")

    task.spawn(function()
        while scriptAlive do
            task.wait(5)
            if not scriptAlive then break end
            if currentTab == "Script" and updateAllTexts then
                updateAllTexts()
            end
        end
    end)

    -- ==========================================
    -- ИГРОВАЯ ЛОГИКА
    -- ==========================================
    local function singleClick(guiObj)
        if not guiObj then return end
        local btnTarget = guiObj:IsA("GuiButton") and guiObj or guiObj:FindFirstAncestorWhichIsA("GuiButton")
        if btnTarget and typeof(firesignal) == "function" then
            local ok = pcall(function() firesignal(btnTarget.MouseButton1Click) end)
            if ok then return end
        end
        local pos = guiObj.AbsolutePosition
        local size = guiObj.AbsoluteSize
        if size.X > 0 and size.Y > 0 then
            local inset = GuiService:GetGuiInset()
            local cx = pos.X + (size.X / 2)
            local cy = pos.Y + (size.Y / 2) + inset.Y
            pcall(function()
                VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, true, game, 1)
                task.wait(0.02)
                VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, false, game, 1)
            end)
        end
    end

    local function getGameFrames()
        local main = playerGui:FindFirstChild("Main")
        return main and main:FindFirstChild("Frames")
    end

    local function closeMerchantsWindow()
        local frames = getGameFrames()
        local merchantsFrame = frames and frames:FindFirstChild("Merchants")
        if merchantsFrame and merchantsFrame.Visible then
            for _, obj in ipairs(merchantsFrame:GetDescendants()) do
                if obj:IsA("GuiButton") and obj.Visible and (string.lower(obj.Name) == "close" or (obj:IsA("TextButton") and obj.Text == "X")) then
                    singleClick(obj)
                    task.wait(0.25)
                    break
                end
            end
        end
    end

    local function openMerchantDirect(merchantKey)
        local zoneName, frameName = getMerchantZoneInfo(merchantKey)
        if isZoneLocked(zoneName) == true then
            return false
        end
        local frames = getGameFrames()
        if not frames then return false end
        local merchantsFrame = frames:FindFirstChild("Merchants")
        if not merchantsFrame then return false end
        if merchantsFrame.Visible then
            closeMerchantsWindow()
        end
        local teleport = frames:FindFirstChild("Teleport")
        local tpHolder = teleport and teleport:FindFirstChild("Holder")
        if not tpHolder then return false end
        local zoneFrame = tpHolder:FindFirstChild(zoneName)
        local zHolder = zoneFrame and zoneFrame:FindFirstChild("Holder")
        local remoteAccess = zHolder and zHolder:FindFirstChild("RemoteAccess")
        local merchantContainer = remoteAccess and remoteAccess:FindFirstChild(frameName)
        if merchantContainer then
            local actualBtn = merchantContainer:IsA("GuiButton") and merchantContainer or merchantContainer:FindFirstChildWhichIsA("GuiButton", true)
            if actualBtn then
                singleClick(actualBtn)
                task.wait(0.4)
                if merchantsFrame.Visible then
                    return true
                end
                if teleport and not teleport.Visible then
                    for _, obj in ipairs(playerGui:GetDescendants()) do
                        if obj:IsA("TextLabel") and obj.Text == "Teleport" and obj.Visible then
                            local tpBtn = obj:FindFirstAncestorWhichIsA("GuiButton") or obj.Parent
                            singleClick(tpBtn)
                            task.wait(0.35)
                            break
                        end
                    end
                    singleClick(actualBtn)
                    task.wait(0.4)
                    return merchantsFrame.Visible
                end
            end
        end
        return false
    end

    local function isCardMaxedOrUnavailable(card, buyBtn)
        if not card or not buyBtn then return true end
        for _, obj in ipairs(card:GetDescendants()) do
            if obj:IsA("TextLabel") and obj.Visible then
                local txt = string.lower(obj.Text)
                if string.find(txt, "max") or string.find(txt, "sold out") then
                    return true
                end
                local curLvl, maxLvl = string.match(txt, "level%s*(%d+)%s*/%s*(%d+)")
                if not curLvl then
                    curLvl, maxLvl = string.match(txt, "^(%d+)%s*/%s*(%d+)$")
                end
                if curLvl and maxLvl and tonumber(curLvl) >= tonumber(maxLvl) then
                    return true
                end
            end
        end
        local hasCurrencyPrice = false
        for _, obj in ipairs(buyBtn:GetDescendants()) do
            if obj:IsA("TextLabel") and obj.Visible then
                local bTxt = string.lower(obj.Text)
                if string.find(bTxt, "max") or string.find(bTxt, "sold") then return true end
                if string.find(bTxt, "presents") or string.find(bTxt, "gems") then hasCurrencyPrice = true end
            end
        end
        if buyBtn:IsA("TextButton") then
            local bTxt = string.lower(buyBtn.Text)
            if string.find(bTxt, "max") or string.find(bTxt, "sold") then return true end
            if string.find(bTxt, "presents") or string.find(bTxt, "gems") then hasCurrencyPrice = true end
        end
        return not hasCurrencyPrice
    end

    local function getCardStockCount(card)
        local stockLbl = card:FindFirstChild("Stock")
        if stockLbl and stockLbl:IsA("TextLabel") and stockLbl.Visible then
            local num = tonumber(string.match(stockLbl.Text, "(%d+)"))
            if num then return num end
        end
        local stockNameLbl = card:FindFirstChild("StockName")
        if stockNameLbl and stockNameLbl:IsA("TextLabel") and stockNameLbl.Visible then
            local num = tonumber(string.match(stockNameLbl.Text, "(%d+)"))
            if num then return num end
        end
        for _, obj in ipairs(card:GetDescendants()) do
            if obj:IsA("TextLabel") and obj.Visible and string.find(obj.Text, "Stock:") then
                local num = tonumber(string.match(obj.Text, "Stock:%s*(%d+)"))
                if num then return num end
            end
        end
        return 0
    end

    local function buyAllInMerchantsFrame()
        local frames = getGameFrames()
        if not frames then return end
        local merchantsFrame = frames:FindFirstChild("Merchants")
        if not merchantsFrame or not merchantsFrame.Visible then return end
        local typesFolder = merchantsFrame:FindFirstChild("Types")
        if typesFolder then
            for _, typeContainer in ipairs(typesFolder:GetChildren()) do
                if typeContainer:IsA("GuiObject") and typeContainer.Visible then
                    local processedCards = {}
                    for _, itemFrame in ipairs(typeContainer:GetChildren()) do
                        if not scriptAlive then break end
                        if itemFrame:IsA("GuiObject") and itemFrame.Visible and not processedCards[itemFrame] then
                            processedCards[itemFrame] = true
                            local card = itemFrame:FindFirstChild("Holder") or itemFrame
                            local buyBtn = card:FindFirstChild("Buy")
                            if not buyBtn then
                                for _, child in ipairs(card:GetDescendants()) do
                                    if child.Name ~= "BuyRubies" and not string.find(string.lower(child.Name), "rubies") then
                                        if (child:IsA("TextLabel") or child:IsA("TextButton")) and (string.find(child.Text, "Presents") or string.find(child.Text, "Gems")) then
                                            buyBtn = child:FindFirstAncestorWhichIsA("GuiButton") or child
                                            break
                                        end
                                    end
                                end
                            end
                            if buyBtn then
                                local initialStock = getCardStockCount(card)
                                if initialStock > 0 and not isCardMaxedOrUnavailable(card, buyBtn) then
                                    for _ = 1, math.min(initialStock, 10) do
                                        if not scriptAlive then break end
                                        if getCardStockCount(card) <= 0 or isCardMaxedOrUnavailable(card, buyBtn) then
                                            break
                                        end
                                        singleClick(buyBtn)
                                        task.wait(0.22)
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
        closeMerchantsWindow()
    end

    task.spawn(function()
        while scriptAlive do
            if #pendingQueue > 0 and not isBuying then
                isBuying = true
                local nextMerchant = table.remove(pendingQueue, 1)
                local ok, err = pcall(function()
                    if autoMerchants[nextMerchant] and scriptAlive then
                        if openMerchantDirect(nextMerchant) then
                            buyAllInMerchantsFrame()
                        end
                        task.wait(0.25)
                    end
                end)
                if not ok then
                    warn("[RarityRNG Hub] Queue error:", err)
                end
                isBuying = false
            else
                task.wait(0.1)
            end
        end
    end)

    -- Отслеживание рестоков по PlayerGui
    local lastTriggerTime = { Xmas = 0, Santas = 0, Desert = 0, Potion = 0 }
    local hookedLabels = setmetatable({}, { __mode = "k" })

    local function checkRestockText(rawTxt)
        if not scriptAlive or type(rawTxt) ~= "string" or rawTxt == "" then return end
        local txt = string.lower(rawTxt)
        local now = os.clock()
        if string.find(txt, "restocked") and string.find(txt, "merchant") then
            if string.find(txt, "xmas") and autoMerchants.Xmas and (now - lastTriggerTime.Xmas > 4) then
                lastTriggerTime.Xmas = now
                task.delay(0.35, function() enqueueMerchant("Xmas") end)
            elseif string.find(txt, "santa") and autoMerchants.Santas and (now - lastTriggerTime.Santas > 4) then
                lastTriggerTime.Santas = now
                task.delay(0.35, function() enqueueMerchant("Santas") end)
            elseif string.find(txt, "desert") and autoMerchants.Desert and (now - lastTriggerTime.Desert > 4) then
                lastTriggerTime.Desert = now
                task.delay(0.35, function() enqueueMerchant("Desert") end)
            elseif string.find(txt, "potion") and autoMerchants.Potion and (now - lastTriggerTime.Potion > 4) then
                lastTriggerTime.Potion = now
                task.delay(0.35, function() enqueueMerchant("Potion") end)
            end
        end
    end

    local function hookAnyLabel(lbl)
        if not scriptAlive or hookedLabels[lbl] then return end
        if lbl:IsA("TextLabel") and not lbl:IsDescendantOf(screenGui) then
            hookedLabels[lbl] = true
            checkRestockText(lbl.Text)
            trackConn(lbl:GetPropertyChangedSignal("Text"):Connect(function()
                if scriptAlive then checkRestockText(lbl.Text) end
            end))
            trackConn(lbl:GetPropertyChangedSignal("Visible"):Connect(function()
                if scriptAlive and lbl.Visible then checkRestockText(lbl.Text) end
            end))
        end
    end

    for _, obj in ipairs(playerGui:GetDescendants()) do
        hookAnyLabel(obj)
    end
    trackConn(playerGui.DescendantAdded:Connect(function(desc)
        task.defer(function()
            if scriptAlive and desc and desc.Parent then
                hookAnyLabel(desc)
            end
        end)
    end))

    -- Страховка по очереди каждые 25 сек
    task.spawn(function()
        while scriptAlive do
            task.wait(25)
            if not scriptAlive then break end
            if autoMerchants.Xmas then enqueueMerchant("Xmas") end
            if autoMerchants.Santas then enqueueMerchant("Santas") end
            if autoMerchants.Desert then enqueueMerchant("Desert") end
            if autoMerchants.Potion then enqueueMerchant("Potion") end
        end
    end)

    -- Сбор наград с ChristmasHouse
    task.spawn(function()
        while scriptAlive do
            if autoHousesEnabled then
                local char = player.Character
                local root = char and (char:FindFirstChild("HumanoidRootPart") or char:FindFirstChildWhichIsA("BasePart"))
                local circles = Workspace:FindFirstChild("Circles")
                if root and circles and typeof(firetouchinterest) == "function" then
                    for _, house in ipairs(circles:GetChildren()) do
                        if not autoHousesEnabled or not scriptAlive then break end
                        if string.find(house.Name, "ChristmasHouse") then
                            local hitbox = house:FindFirstChild("Hitbox")
                            local holder = house:FindFirstChild("Holder")
                            local isReady = false
                            if holder then
                                for _, desc in ipairs(holder:GetDescendants()) do
                                    if desc:IsA("TextLabel") and string.find(string.lower(desc.Text), "ready") then
                                        isReady = true
                                        break
                                    end
                                end
                            end
                            if hitbox and hitbox:IsA("BasePart") and isReady then
                                pcall(function()
                                    firetouchinterest(root, hitbox, 0)
                                    task.wait(0.05)
                                    firetouchinterest(root, hitbox, 1)
                                end)
                                task.wait(0.15)
                            end
                        end
                    end
                end
                task.wait(4)
            else
                task.wait(0.5)
            end
        end
    end)

    -- Точный сбор лута и подарков по путям из Dex (Presents.Drops и Collectables.ShinyStars)
    local function collectItem(root, item)
        if not root or not item or not item.Parent then return end
        local prompt = item:FindFirstChildWhichIsA("ProximityPrompt", true)
        if prompt and prompt.Enabled and typeof(fireproximityprompt) == "function" then
            pcall(function() fireproximityprompt(prompt) end)
        end
        if typeof(firetouchinterest) == "function" then
            local targetPart = item:IsA("BasePart") and item
                or item:FindFirstChild("Hitbox")
                or item:FindFirstChild("HumanoidRootPart")
                or item:FindFirstChildWhichIsA("BasePart", true)
            if targetPart and targetPart:IsA("BasePart") then
                pcall(function()
                    firetouchinterest(root, targetPart, 0)
                    task.wait(0.03)
                    firetouchinterest(root, targetPart, 1)
                end)
            end
        end
    end

    local function getCollectContainers()
        local containers = {}
        local presents = Workspace:FindFirstChild("Presents")
        if presents then
            local drops = presents:FindFirstChild("Drops")
            if drops then table.insert(containers, drops) end
        end
        local collectables = Workspace:FindFirstChild("Collectables")
        if collectables then
            local shinyStars = collectables:FindFirstChild("ShinyStars")
            if shinyStars then table.insert(containers, shinyStars) end
            table.insert(containers, collectables)
        end
        return containers
    end

    local function hookContainer(container)
        if not container then return end
        trackConn(container.DescendantAdded:Connect(function(desc)
            if not scriptAlive or not autoCollectEnabled then return end
            task.defer(function()
                if not scriptAlive or not autoCollectEnabled or not desc or not desc.Parent then return end
                local char = player.Character
                local root = char and (char:FindFirstChild("HumanoidRootPart") or char:FindFirstChildWhichIsA("BasePart"))
                if root then
                    collectItem(root, desc)
                end
            end)
        end))
    end

    for _, container in ipairs(getCollectContainers()) do
        hookContainer(container)
    end
    trackConn(Workspace.DescendantAdded:Connect(function(desc)
        if desc.Name == "Drops" and desc.Parent and desc.Parent.Name == "Presents" then
            hookContainer(desc)
        elseif desc.Name == "ShinyStars" and desc.Parent and desc.Parent.Name == "Collectables" then
            hookContainer(desc)
        end
    end))

    task.spawn(function()
        while scriptAlive do
            if autoCollectEnabled then
                local char = player.Character
                local root = char and (char:FindFirstChild("HumanoidRootPart") or char:FindFirstChildWhichIsA("BasePart"))
                if root then
                    local visited = {}
                    for _, container in ipairs(getCollectContainers()) do
                        if not visited[container] then
                            visited[container] = true
                            for _, item in ipairs(container:GetChildren()) do
                                if not autoCollectEnabled or not scriptAlive then break end
                                if item and item.Parent and item.Name ~= "Spawns" then
                                    collectItem(root, item)
                                    task.wait(0.05)
                                end
                            end
                        end
                    end
                end

                local elapsed = 0
                while scriptAlive and autoCollectEnabled and elapsed < GIFT_CHECK_INTERVAL do
                    task.wait(1)
                    elapsed += 1
                end
            else
                task.wait(0.5)
            end
        end
    end)

    -- Anti-AFK
    trackConn(player.Idled:Connect(function()
        if scriptAlive and antiAfkEnabled then
            pcall(function()
                VirtualUser:CaptureController()
                VirtualUser:ClickButton2(Vector2.new())
            end)
        end
    end))

    task.spawn(function()
        while scriptAlive do
            task.wait(60)
            if scriptAlive and antiAfkEnabled then
                pcall(function()
                    VirtualUser:CaptureController()
                    VirtualUser:ClickButton2(Vector2.new())
                end)
            end
        end
    end)

    -- Кликер и бинды
    local function getDelay()
        local m = tonumber(minBox.Text) or 0
        local s = tonumber(secBox.Text) or 0
        local ms = tonumber(msBox.Text) or 0
        return math.max((m * 60) + s + (ms / 1000), 0.005)
    end

    local function toggleClicker()
        if not scriptAlive then return end
        clickerEnabled = not clickerEnabled
        toggleClickerBtn.Text = clickerEnabled and L.clickerOn or L.clickerOff
        toggleClickerBtn.BackgroundColor3 = clickerEnabled and Color3.fromRGB(60, 180, 80) or Color3.fromRGB(200, 60, 60)
    end

    trackConn(toggleClickerBtn.MouseButton1Click:Connect(toggleClicker))
    trackConn(bindClickerBtn.MouseButton1Click:Connect(function()
        bindingTarget = "clicker"
        bindClickerBtn.Text = L.pressKey
    end))
    trackConn(bindMenuBtn.MouseButton1Click:Connect(function()
        bindingTarget = "menu"
        bindMenuBtn.Text = L.pressKey
    end))

    trackConn(UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if not scriptAlive then return end
        if bindingTarget and input.UserInputType == Enum.UserInputType.Keyboard then
            local isClearKey = (input.KeyCode == Enum.KeyCode.Escape or input.KeyCode == Enum.KeyCode.Backspace)
            if bindingTarget == "clicker" then
                toggleKey = isClearKey and nil or input.KeyCode
            elseif bindingTarget == "menu" then
                menuKey = isClearKey and nil or input.KeyCode
            end
            bindingTarget = nil
            updateAllTexts()
            return
        end
        if gameProcessed then return end
        if toggleKey and input.KeyCode == toggleKey then
            toggleClicker()
        elseif menuKey and input.KeyCode == menuKey then
            mainFrame.Visible = not mainFrame.Visible
        end
    end))

    local function cleanupHub()
        if isCleanedUp then return end
        isCleanedUp = true

        scriptAlive = false
        clickerEnabled = false
        antiAfkEnabled = false
        autoHousesEnabled = false
        autoCollectEnabled = false
        for k in pairs(autoMerchants) do
            autoMerchants[k] = false
        end

        for _, conn in ipairs(connections) do
            if conn and conn.Connected then
                pcall(function() conn:Disconnect() end)
            end
        end
        table.clear(connections)

        if screenGui and screenGui.Parent then
            pcall(function() screenGui:Destroy() end)
        end
    end

    trackConn(closeBtn.MouseButton1Click:Connect(cleanupHub))
    trackConn(screenGui.Destroying:Connect(cleanupHub))

    -- Цикл автокликера
    task.spawn(function()
        while scriptAlive do
            if clickerEnabled and not isBuying then
                local mousePos = UserInputService:GetMouseLocation()
                pcall(function()
                    VirtualInputManager:SendMouseButtonEvent(mousePos.X, mousePos.Y, 0, true, game, 1)
                    task.wait(0.015)
                    VirtualInputManager:SendMouseButtonEvent(mousePos.X, mousePos.Y, 0, false, game, 1)
                end)
                task.wait(getDelay())
            else
                task.wait(0.05)
            end
        end
    end)
end

launchMainHub("EN")
