-- =====================================================================
--  QUÂNDZ HUB | BLOX FRUITS V7.0
--  - UI mới (glass dark, 8 tab, toggle động, slider kéo được, search, toast)
--  - Tab Sự Kiện: farm quái / boss / rương trên đảo sự kiện3 trên biển
--  - Fast Attack viết lại (hitbox 70, đánh nhiều mục tiêu)
--  - Fly bằng velocity (mượt), tốc độ 120 - 700
--  - Sửa lỗi: Ken ScreenGui nil, NoClip không trả collision, Chest Hop spam teleport
-- =====================================================================

repeat task.wait() until game:IsLoaded()

local Players = game:GetService("Players")
local RS      = game:GetService("ReplicatedStorage")
local TS      = game:GetService("TweenService")
local Run     = game:GetService("RunService")
local VU      = game:GetService("VirtualUser")
local UIS     = game:GetService("UserInputService")
local TP      = game:GetService("TeleportService")
local Http    = game:GetService("HttpService")

local LP = Players.LocalPlayer
while not LP do task.wait() LP = Players.LocalPlayer end

local Q = {
    -- Auto Farm
    FarmLv = false,
    FarmNear = false,
    FarmBoss = false,
    FarmElite = false,
    FarmFactory = false,
    FarmCakePrince = false,
    Mastery = false,
    Chest = false,
    ChestHop = false,
    Wep = "Melee",
    FastAtk = true,
    Bring = true,
    Haki = true,
    Ken = false,
    SafeMode = false,
    FlySpeed = 300,
    -- Sự Kiện
    EventFarm = false,
    EventBoss = false,
    EventChest = false,
    EventPriority = "Tất cả",
    ESPEvent = false,
    -- Chỉ số
    Stats = false,
    StatPt = "Melee",
    StatStep = 1,
    AutoBone = false,
    -- Raid
    AutoRaid = false,
    KillAura = false,
    AutoAwaken = false,
    RaidChip = "Flame",
    AutoSeaBeast = false,
    AutoRaceV3 = false,
    -- Trái & Shop
    RandFruit = false,
    StoreFruit = false,
    BringFruit = false,
    SnipeFruit = false,
    TargetFruit = "Kitsune-Kitsune",
    -- Định vị
    ESPFruit = false,
    ESPPlr = false,
    ESPChest = false,
    ESPBoss = false,
    ESPIsland = false,
    ESPMob = false,
    -- Dịch chuyển
    Island = "Sea 1 - Khởi Đầu",
    ManualFlyTarget = nil,
    -- Tiện ích
    Aimbot = false,
    AutoDodge = false,
    Speed = false,
    SpeedVal = 150,
    InfJump = false,
    WalkWater = false,
    NoClip = false,
    InfEnergy = false,
    AntiAFK = true,
    White = false,
}
getgenv().Q = Q

-- =====================================================================
--  DỮ LIỆU QUEST
-- =====================================================================

local Quests = {
    [2753915549] = {
        {9,"BanditQuest1",1,"Bandit",CFrame.new(1059,15,1550),CFrame.new(1145,17,1634)}, {14,"JungleQuest",1,"Monkey",CFrame.new(-1598,35,153),CFrame.new(-1448,67,11)},
        {29,"JungleQuest",2,"Gorilla",CFrame.new(-1598,35,153),CFrame.new(-1129,40,-525)}, {39,"BuggyQuest1",1,"Pirate",CFrame.new(-1141,4,3831),CFrame.new(-1103,13,3896)},
        {59,"BuggyQuest1",2,"Brute",CFrame.new(-1141,4,3831),CFrame.new(-1140,14,4322)}, {74,"DesertQuest",1,"Desert Bandit",CFrame.new(894,5,4392),CFrame.new(924,6,4481)},
        {89,"DesertQuest",2,"Desert Officer",CFrame.new(894,5,4392),CFrame.new(1608,8,4371)}, {99,"SnowQuest",1,"Snow Bandit",CFrame.new(1389,88,-1298),CFrame.new(1354,87,-1393)},
        {119,"SnowQuest",2,"Snowman",CFrame.new(1389,88,-1298),CFrame.new(1201,144,-1550)}, {149,"MarineQuest2",1,"Chief Petty Officer",CFrame.new(-5039,27,4324),CFrame.new(-4881,22,4273)},
        {174,"SkyQuest",1,"Sky Bandit",CFrame.new(-4839,717,-2619),CFrame.new(-4953,295,-2899)}, {189,"SkyQuest",2,"Dark Master",CFrame.new(-4839,717,-2619),CFrame.new(-5259,391,-2229)},
        {209,"PrisonerQuest",1,"Prisoner",CFrame.new(5308,1,475),CFrame.new(5098,0,474)}, {249,"PrisonerQuest",2,"Dangerous Prisoner",CFrame.new(5308,1,475),CFrame.new(5654,15,866)},
        {274,"ColosseumQuest",1,"Toga Warrior",CFrame.new(-1580,6,-2986),CFrame.new(-1820,51,-2740)}, {299,"ColosseumQuest",2,"Gladiator",CFrame.new(-1580,6,-2986),CFrame.new(-1292,56,-3339)},
        {324,"MagmaQuest",1,"Military Soldier",CFrame.new(-5313,10,8515),CFrame.new(-5411,11,8454)}, {374,"MagmaQuest",2,"Military Spy",CFrame.new(-5313,10,8515),CFrame.new(-5802,86,8828)},
        {399,"FishmanQuest",1,"Fishman Warrior",CFrame.new(61122,18,1569),CFrame.new(60878,18,1543)}, {449,"FishmanQuest",2,"Fishman Commando",CFrame.new(61122,18,1569),CFrame.new(61922,18,1493)},
        {474,"SkyExp1Quest",1,"God's Guard",CFrame.new(-4721,843,-1949),CFrame.new(-4710,845,-1927)}, {524,"SkyExp1Quest",2,"Shanda",CFrame.new(-7859,5544,-381),CFrame.new(-7678,5566,-497)},
        {549,"SkyExp2Quest",1,"Royal Squad",CFrame.new(-7906,5634,-1411),CFrame.new(-7624,5658,-1467)}, {624,"SkyExp2Quest",2,"Royal Soldier",CFrame.new(-7906,5634,-1411),CFrame.new(-7836,5645,-1790)},
        {649,"FountainQuest",1,"Galley Pirate",CFrame.new(5259,37,4050),CFrame.new(5551,78,3930)}, {9999,"FountainQuest",2,"Galley Captain",CFrame.new(5259,37,4050),CFrame.new(5441,42,4950)}
    },
    [4442272183] = {
        {724,"Area1Quest",1,"Raider",CFrame.new(-429,71,1836),CFrame.new(-728,52,2345)}, {774,"Area1Quest",2,"Mercenary",CFrame.new(-429,71,1836),CFrame.new(-1004,80,1424)},
        {799,"Area2Quest",1,"Swan Pirate",CFrame.new(638,71,918),CFrame.new(1068,137,1322)}, {874,"Area2Quest",2,"Factory Staff",CFrame.new(638,71,918),CFrame.new(73,81,-27)},
        {899,"MarineQuest3",1,"Marine Lieutenant",CFrame.new(-2440,71,-3216),CFrame.new(-2821,75,-3070)}, {949,"MarineQuest3",2,"Marine Captain",CFrame.new(-2440,71,-3216),CFrame.new(-1861,80,-3254)},
        {974,"ZombieQuest",1,"Zombie",CFrame.new(-5497,47,-795),CFrame.new(-5657,78,-928)}, {999,"ZombieQuest",2,"Vampire",CFrame.new(-5497,47,-795),CFrame.new(-6037,32,-1340)},
        {1049,"SnowMountainQuest",1,"Snow Trooper",CFrame.new(609,400,-5372),CFrame.new(549,427,-5563)}, {1099,"SnowMountainQuest",2,"Winter Warrior",CFrame.new(609,400,-5372),CFrame.new(1142,475,-5199)},
        {1124,"IceSideQuest",1,"Lab Subordinate",CFrame.new(-6064,15,-4902),CFrame.new(-5707,15,-4513)}, {1174,"IceSideQuest",2,"Horned Warrior",CFrame.new(-6064,15,-4902),CFrame.new(-6341,15,-5723)},
        {1199,"FireSideQuest",1,"Magma Ninja",CFrame.new(-5428,15,-5299),CFrame.new(-5449,76,-5808)}, {1249,"FireSideQuest",2,"Lava Pirate",CFrame.new(-5428,15,-5299),CFrame.new(-5213,49,-4701)},
        {1274,"ShipQuest1",1,"Ship Deckhand",CFrame.new(1037,125,32911),CFrame.new(1212,150,33059)}, {1299,"ShipQuest1",2,"Ship Engineer",CFrame.new(1037,125,32911),CFrame.new(919,43,32777)},
        {1324,"ShipQuest2",1,"Ship Steward",CFrame.new(968,125,33244),CFrame.new(919,129,33436)}, {1349,"ShipQuest2",2,"Ship Officer",CFrame.new(968,125,33244),CFrame.new(1036,181,33315)},
        {1374,"FrostQuest",1,"Arctic Warrior",CFrame.new(5667,26,-6486),CFrame.new(5966,62,-6179)}, {1424,"FrostQuest",2,"Snow Lurker",CFrame.new(5667,26,-6486),CFrame.new(5407,69,-6880)},
        {1449,"ForgottenQuest",1,"Sea Soldier",CFrame.new(-3054,235,-10142),CFrame.new(-3028,64,-9775)}, {9999,"ForgottenQuest",2,"Water Fighter",CFrame.new(-3054,235,-10142),CFrame.new(-3352,285,-10534)}
    },
    [7449423635] = {
        {1524,"PiratePortQuest",1,"Pirate Millionaire",CFrame.new(-290,42,5581),CFrame.new(-245,47,5584)}, {1574,"PiratePortQuest",2,"Pistol Billionaire",CFrame.new(-290,42,5581),CFrame.new(-187,86,6013)},
        {1599,"AmazonQuest",1,"Female Islander",CFrame.new(5832,51,-1101),CFrame.new(5408,155,-1127)}, {1624,"AmazonQuest",2,"Giant Islander",CFrame.new(5832,51,-1101),CFrame.new(4947,600,-105)},
        {1649,"AmazonQuest2",1,"Marine Commodore",CFrame.new(5446,601,749),CFrame.new(2286,73,-7159)}, {1699,"AmazonQuest2",2,"Marine Rear Admiral",CFrame.new(5446,601,749),CFrame.new(3688,160,-7051)},
        {1724,"DeepForestIsland3",1,"Fishman Raider",CFrame.new(-10581,330,-8761),CFrame.new(-10407,331,-8368)}, {1774,"DeepForestIsland3",2,"Fishman Captain",CFrame.new(-10581,330,-8761),CFrame.new(-10994,352,-9002)},
        {1799,"DeepForestIsland",1,"Forest Pirate",CFrame.new(-13234,331,-7625),CFrame.new(-13274,332,-7769)}, {1824,"DeepForestIsland",2,"Mythological Pirate",CFrame.new(-13234,331,-7625),CFrame.new(-13680,501,-6991)},
        {1849,"DeepForestIsland2",1,"Jungle Pirate",CFrame.new(-12680,388,-9902),CFrame.new(-12256,331,-10485)}, {1899,"DeepForestIsland2",2,"Musketeer Pirate",CFrame.new(-12680,388,-9902),CFrame.new(-13457,391,-9859)},
        {1924,"HauntedQuest1",1,"Reborn Skeleton",CFrame.new(-9479,141,5566),CFrame.new(-8763,165,6159)}, {1974,"HauntedQuest1",2,"Living Zombie",CFrame.new(-9479,141,5566),CFrame.new(-10144,138,5838)},
        {1999,"HauntedQuest2",1,"Demonic Soul",CFrame.new(-9516,172,6078),CFrame.new(-9505,172,6158)}, {2024,"HauntedQuest2",2,"Posessed Mummy",CFrame.new(-9516,172,6078),CFrame.new(-9582,6,6205)},
        {2049,"NutsIslandQuest",1,"Peanut Scout",CFrame.new(-2104,38,-10194),CFrame.new(-2143,47,-10029)}, {2074,"NutsIslandQuest",2,"Peanut President",CFrame.new(-2104,38,-10194),CFrame.new(-1859,38,-10422)},
        {2099,"IceCreamIslandQuest",1,"Ice Cream Chef",CFrame.new(-820,65,-10965),CFrame.new(-872,65,-10919)}, {2124,"IceCreamIslandQuest",2,"Ice Cream Commander",CFrame.new(-820,65,-10965),CFrame.new(-558,112,-11290)},
        {2149,"CakeQuest1",1,"Cookie Crafter",CFrame.new(-2021,37,-12028),CFrame.new(-2374,37,-12125)}, {2199,"CakeQuest1",2,"Cake Guard",CFrame.new(-2021,37,-12028),CFrame.new(-1598,43,-12244)},
        {2224,"CakeQuest2",1,"Baking Staff",CFrame.new(-1927,37,-12842),CFrame.new(-1887,77,-12998)}, {2249,"CakeQuest2",2,"Head Baker",CFrame.new(-1927,37,-12842),CFrame.new(-2216,82,-12869)},
        {2274,"ChocQuest1",1,"Cocoa Warrior",CFrame.new(233,29,-12201),CFrame.new(-21,80,-12352)}, {2299,"ChocQuest1",2,"Chocolate Bar Battler",CFrame.new(233,29,-12201),CFrame.new(582,77,-12463)},
        {2324,"ChocQuest2",1,"Sweet Thief",CFrame.new(150,30,-12774),CFrame.new(165,76,-12600)}, {2349,"ChocQuest2",2,"Candy Rebel",CFrame.new(150,30,-12774),CFrame.new(134,77,-12876)},
        {2374,"CandyQuest1",1,"Candy Pirate",CFrame.new(-1150,20,-14446),CFrame.new(-1310,26,-14562)}, {2399,"CandyQuest1",2,"Snow Demon",CFrame.new(-1150,20,-14446),CFrame.new(-880,71,-14538)},
        {2424,"TikiQuest1",1,"Isle Outlaw",CFrame.new(-16547,61,-173),CFrame.new(-16442,116,-264)}, {2449,"TikiQuest1",2,"Island Boy",CFrame.new(-16547,61,-173),CFrame.new(-16901,84,-192)},
        {2474,"TikiQuest2",1,"Sun-kissed Warrior",CFrame.new(-16539,55,1051),CFrame.new(-16349,92,1123)}, {2524,"TikiQuest2",2,"Isle Champion",CFrame.new(-16539,55,1051),CFrame.new(-16347,92,1122)},
        {9999,"TikiQuest3",1,"Serpent Hunter",CFrame.new(-16665,105,1579),CFrame.new(-16521,106,1488)}
    }
}

-- =====================================================================
--  HÀM DÙNG CHUNG
-- =====================================================================

local function getHRP()
    local c = LP.Character
    return c and c:FindFirstChild("HumanoidRootPart")
end

local function GetQuestData()
    local lv = 1
    pcall(function() lv = LP.Data.Level.Value end)
    local placeId = game.PlaceId
    local questTable = Quests[placeId]
    if not questTable then
        if lv < 700 then questTable = Quests[2753915549]
        elseif lv < 1500 then questTable = Quests[4442272183]
        else questTable = Quests[7449423635] end
    end
    for _, q in ipairs(questTable) do
        if lv <= q[1] then return q[2], q[3], q[4], q[5], q[6] end
    end
    return nil
end

local function CleanMobName(rawName)
    return string.lower(rawName:gsub("%b[]", ""):gsub("^%s+", ""):gsub("%s+$", ""))
end

local function EquipWeapon()
    local c = LP.Character
    if not c then return end
    local hum = c:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    if c:FindFirstChildOfClass("Tool") then return end
    for _, t in ipairs(LP.Backpack:GetChildren()) do
        if t:IsA("Tool") and t.ToolTip == Q.Wep then hum:EquipTool(t) return end
    end
    for _, t in ipairs(LP.Backpack:GetChildren()) do
        if t:IsA("Tool") then hum:EquipTool(t) return end
    end
end

-- =====================================================================
--  BAY (velocity, mượt)
-- =====================================================================

local FlyGoal = nil

local function EnsureBV(hrp)
    local bv = hrp:FindFirstChild("QFlyBV")
    if not bv then
        bv = Instance.new("BodyVelocity")
        bv.Name = "QFlyBV"
        bv.MaxForce = Vector3.new(1e9, 1e9, 1e9)
        bv.P = 12500
        bv.Velocity = Vector3.zero
        bv.Parent = hrp
    end
    return bv
end

local function StopFly()
    FlyGoal = nil
    local hrp = getHRP()
    if hrp then
        local bv = hrp:FindFirstChild("QFlyBV")
        if bv then bv:Destroy() end
    end
end

local function SetFlyGoal(cf)
    if not cf then StopFly() return end
    FlyGoal = cf
end

-- =====================================================================
--  ĐẢO SỰ KIỆN (Prehistoric / Kitsune / Mystic / Haunted / Tiki / Cake)
-- =====================================================================

local EventPatterns = { "prehistoric", "kitsune", "mystic", "haunted", "tiki", "cake" }
local EventCache = { t = 0, list = {} }

local function MatchEventName(name)
    local ln = string.lower(name)
    for _, p in ipairs(EventPatterns) do
        if string.find(ln, p, 1, true) then return p end
    end
    return nil
end

local function CollectEventIslands()
    local list, seen = {}, {}
    local function addObj(o)
        if seen[o] then return end
        seen[o] = true
        local part = o:IsA("BasePart") and o or o:FindFirstChildWhichIsA("BasePart", true)
        if part then
            table.insert(list, { Name = o.Name, Part = part, Pos = part.Position })
        end
    end
    local roots = { workspace }
    local map = workspace:FindFirstChild("Map")
    if map then table.insert(roots, map) end
    for _, root in ipairs(roots) do
        for _, o in ipairs(root:GetChildren()) do
            if (o:IsA("Model") or o:IsA("Folder") or o:IsA("BasePart")) and MatchEventName(o.Name) then
                addObj(o)
            end
        end
    end
    return list
end

local function GetEventIslands(force)
    if force or os.clock() - EventCache.t > 3 then
        EventCache.list = CollectEventIslands()
        EventCache.t = os.clock()
    end
    return EventCache.list
end

local function PickEventIsland()
    local list = GetEventIslands()
    if #list == 0 then return nil end
    local pref = Q.EventPriority
    if pref and pref ~= "Tất cả" then
        for _, isl in ipairs(list) do
            if string.find(string.lower(isl.Name), string.lower(pref), 1, true) then return isl end
        end
    end
    local hrp = getHRP()
    local best, bd = list[1], math.huge
    for _, isl in ipairs(list) do
        local d = hrp and (isl.Pos - hrp.Position).Magnitude or 0
        if d < bd then bd, best = d, isl end
    end
    return best
end

-- =====================================================================
--  RƯƠNG / KẺ ĐỊCH / GOM QUÁI
-- =====================================================================

local ChestCache = { t = 0, list = {} }

local function ScanChests()
    local list = {}
    local function try(o)
        if o:IsA("BasePart") and string.find(string.lower(o.Name), "chest", 1, true) and o:FindFirstChild("TouchInterest") then
            table.insert(list, o)
        end
    end
    for _, o in ipairs(workspace:GetChildren()) do
        try(o)
        if o:IsA("Model") or o:IsA("Folder") then
            for _, ch in ipairs(o:GetChildren()) do try(ch) end
        end
    end
    return list
end

local function GetChests(force)
    if force or os.clock() - ChestCache.t > 1.5 then
        ChestCache.list = ScanChests()
        ChestCache.t = os.clock()
    end
    return ChestCache.list
end

local function NearestEnemy(originPos, maxDist, filter)
    local enemies = workspace:FindFirstChild("Enemies")
    if not enemies then return nil, math.huge end
    local best, bd = nil, maxDist or math.huge
    for _, e in ipairs(enemies:GetChildren()) do
        local hum = e:FindFirstChildOfClass("Humanoid")
        local ehrp = e:FindFirstChild("HumanoidRootPart")
        if hum and ehrp and hum.Health > 0 then
            local ok = true
            if filter then ok = filter(e, hum) end
            if ok then
                local d = (ehrp.Position - originPos).Magnitude
                if d < bd then bd, best = d, e end
            end
        end
    end
    return best, bd
end

local function BringMobs(mob, maxDist)
    local mhrp = mob:FindFirstChild("HumanoidRootPart")
    if not mhrp then return end
    local center = mhrp.CFrame
    local enemies = workspace:FindFirstChild("Enemies")
    if not enemies then return end
    for _, e in ipairs(enemies:GetChildren()) do
        local eh = e:FindFirstChildOfClass("Humanoid")
        local ehrp = e:FindFirstChild("HumanoidRootPart")
        if eh and ehrp and eh.Health > 0 and (ehrp.Position - center.Position).Magnitude <= (maxDist or 250) then
            ehrp.CFrame = center
            eh.WalkSpeed = 0
        end
    end
end

-- =====================================================================
--  GIAO DIỆN
-- =====================================================================

local COL_BG     = Color3.fromRGB(10, 11, 17)
local COL_PANEL  = Color3.fromRGB(17, 19, 28)
local COL_CARD   = Color3.fromRGB(23, 26, 37)
local COL_STROKE = Color3.fromRGB(40, 45, 62)
local COL_ACCENT = Color3.fromRGB(250, 204, 21)
local COL_ON     = Color3.fromRGB(34, 197, 94)
local COL_OFF    = Color3.fromRGB(58, 62, 80)
local COL_TEXT   = Color3.fromRGB(232, 235, 245)
local COL_DIM    = Color3.fromRGB(150, 157, 180)

local GuiParent = (function()
    local ok, res = pcall(gethui)
    if ok and res then return res end
    local ok2, cg = pcall(function() return game:GetService("CoreGui") end)
    if ok2 and cg then return cg end
    return LP:WaitForChild("PlayerGui")
end)()

pcall(function()
    for _, v in ipairs(GuiParent:GetChildren()) do
        if string.find(v.Name, "Quandz") then v:Destroy() end
    end
end)

local SG = Instance.new("ScreenGui")
SG.Name = "QuandzHubV7"
SG.ResetOnSpawn = false
SG.IgnoreGuiInset = true
SG.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
local okp = pcall(function() SG.Parent = GuiParent end)
if not okp or not SG.Parent then SG.Parent = LP:WaitForChild("PlayerGui") end

local function MakeDrag(obj)
    local dragging, dragInput, dragStart, startPos
    obj.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging, dragStart, startPos = true, input.Position, obj.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    obj.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            obj.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
end

-- Nút nổi Q
local ToggleBtn = Instance.new("TextButton", SG)
ToggleBtn.Name = "QTogBtn"
ToggleBtn.Size = UDim2.new(0, 50, 0, 50)
ToggleBtn.Position = UDim2.new(0, 18, 0, 150)
ToggleBtn.BackgroundColor3 = COL_PANEL
ToggleBtn.Text = "Q"
ToggleBtn.Font = Enum.Font.GothamBlack
ToggleBtn.TextSize = 20
ToggleBtn.TextColor3 = COL_ACCENT
ToggleBtn.AutoButtonColor = false
ToggleBtn.ZIndex = 30
Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(1, 0)
local TogStroke = Instance.new("UIStroke", ToggleBtn)
TogStroke.Thickness = 2
TogStroke.Color = COL_ACCENT
MakeDrag(ToggleBtn)
Instance.new("UIAspectRatioConstraint", ToggleBtn).AspectRatio = 1

-- Khung chính
local Main = Instance.new("Frame", SG)
Main.Name = "MainFrame"
Main.Size = UDim2.new(0, 560, 0, 430)
Main.Position = UDim2.new(0.5, -280, 0.5, -215)
Main.BackgroundColor3 = COL_BG
Main.BorderSizePixel = 0
Main.ZIndex = 5
MakeDrag(Main)
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 16)
local MainStroke = Instance.new("UIStroke", Main)
MainStroke.Thickness = 1.5

task.spawn(function()
    local hue = 0
    while SG.Parent do
        hue = (hue + 0.004) % 1
        local col = Color3.fromHSV(hue, 0.8, 1)
        pcall(function()
            MainStroke.Color = col
            TogStroke.Color = col
        end)
        task.wait(0.03)
    end
end)

-- Header
local Header = Instance.new("Frame", Main)
Header.Size = UDim2.new(1, 0, 0, 46)
Header.BackgroundColor3 = COL_PANEL
Header.BorderSizePixel = 0
Header.ZIndex = 6
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 16)

local Logo = Instance.new("TextLabel", Header)
Logo.Size = UDim2.new(0, 220, 0, 20)
Logo.Position = UDim2.new(0, 14, 0, 5)
Logo.BackgroundTransparency = 1
Logo.Text = "QUÂNDZ HUB"
Logo.TextColor3 = COL_ACCENT
Logo.Font = Enum.Font.GothamBlack
Logo.TextSize = 15
Logo.TextXAlignment = Enum.TextXAlignment.Left
Logo.ZIndex = 7

local VerLbl = Instance.new("TextLabel", Header)
VerLbl.Size = UDim2.new(0, 220, 0, 14)
VerLbl.Position = UDim2.new(0, 14, 0, 26)
VerLbl.BackgroundTransparency = 1
VerLbl.Text = "V7.0  •  BLOX FRUITS"
VerLbl.TextColor3 = COL_DIM
VerLbl.Font = Enum.Font.GothamMedium
VerLbl.TextSize = 9
VerLbl.TextXAlignment = Enum.TextXAlignment.Left
VerLbl.ZIndex = 7

local LiveInfo = Instance.new("TextLabel", Header)
LiveInfo.Size = UDim2.new(0, 280, 0, 16)
LiveInfo.Position = UDim2.new(1, -320, 0, 6)
LiveInfo.BackgroundTransparency = 1
LiveInfo.Text = "Lv ...  |  FPS --  |  Tiền --"
LiveInfo.TextColor3 = Color3.fromRGB(140, 255, 180)
LiveInfo.Font = Enum.Font.GothamBold
LiveInfo.TextSize = 10
LiveInfo.TextXAlignment = Enum.TextXAlignment.Right
LiveInfo.ZIndex = 7

local CloseBtn = Instance.new("TextButton", Header)
CloseBtn.Size = UDim2.new(0, 24, 0, 24)
CloseBtn.Position = UDim2.new(1, -32, 0.5, -12)
CloseBtn.BackgroundColor3 = Color3.fromRGB(225, 45, 55)
CloseBtn.Text = "—"
CloseBtn.TextColor3 = Color3.new(1, 1, 1)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 12
CloseBtn.AutoButtonColor = false
CloseBtn.ZIndex = 7
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 6)
CloseBtn.MouseButton1Click:Connect(function() Main.Visible = false end)
ToggleBtn.MouseButton1Click:Connect(function() Main.Visible = not Main.Visible end)

task.spawn(function()
    while SG.Parent do
        pcall(function()
            local lv = LP.Data.Level.Value
            local money = 0
            local okm, mv = pcall(function() return LP.Data.Money.Value end)
            if okm then money = mv end
            LiveInfo.Text = string.format("Lv %d  |  FPS %d  |  Tiền %s", lv, math.floor(1 / Run.RenderStepped:Wait()), tostring(money))
        end)
        task.wait(1)
    end
end)

-- Search
local SearchBox = Instance.new("TextBox", Main)
SearchBox.Size = UDim2.new(1, -150, 0, 26)
SearchBox.Position = UDim2.new(0, 138, 0, 54)
SearchBox.BackgroundColor3 = COL_PANEL
SearchBox.PlaceholderText = "🔍 Tìm chức năng..."
SearchBox.PlaceholderColor3 = Color3.fromRGB(110, 116, 140)
SearchBox.Text = ""
SearchBox.ClearTextOnFocus = false
SearchBox.TextColor3 = COL_TEXT
SearchBox.Font = Enum.Font.GothamMedium
SearchBox.TextSize = 11
SearchBox.TextXAlignment = Enum.TextXAlignment.Left
SearchBox.ZIndex = 7
Instance.new("UICorner", SearchBox).CornerRadius = UDim.new(0, 8)
local SearchPad = Instance.new("UIPadding", SearchBox)
SearchPad.PaddingLeft = UDim.new(0, 10)

-- Sidebar
local SideBar = Instance.new("ScrollingFrame", Main)
SideBar.Size = UDim2.new(0, 116, 1, -124)
SideBar.Position = UDim2.new(0, 10, 0, 90)
SideBar.BackgroundColor3 = COL_PANEL
SideBar.BorderSizePixel = 0
SideBar.ScrollBarThickness = 0
SideBar.AutomaticCanvasSize = Enum.AutomaticSize.Y
SideBar.CanvasSize = UDim2.new()
SideBar.ZIndex = 6
Instance.new("UICorner", SideBar).CornerRadius = UDim.new(0, 10)
local SideList = Instance.new("UIListLayout", SideBar)
SideList.Padding = UDim.new(0, 5)
SideList.HorizontalAlignment = Enum.HorizontalAlignment.Center
local SidePad = Instance.new("UIPadding", SideBar)
SidePad.PaddingTop = UDim.new(0, 6)

-- Body
local Body = Instance.new("Frame", Main)
Body.Size = UDim2.new(1, -150, 1, -126)
Body.Position = UDim2.new(0, 132, 0, 90)
Body.BackgroundTransparency = 1
Body.ZIndex = 6

-- Footer
local Footer = Instance.new("TextLabel", Main)
Footer.Size = UDim2.new(1, -20, 0, 18)
Footer.Position = UDim2.new(0, 10, 1, -24)
Footer.BackgroundTransparency = 1
Footer.Text = ""
Footer.TextColor3 = COL_DIM
Footer.Font = Enum.Font.GothamMedium
Footer.TextSize = 9.5
Footer.TextXAlignment = Enum.TextXAlignment.Left
Footer.ZIndex = 7

-- Toast
local Toast = Instance.new("Frame", SG)
Toast.Name = "QToast"
Toast.Size = UDim2.new(0, 340, 0, 34)
Toast.AnchorPoint = Vector2.new(0.5, 0)
Toast.Position = UDim2.new(0.5, 0, 0.9, 0)
Toast.BackgroundColor3 = Color3.fromRGB(22, 26, 40)
Toast.BorderSizePixel = 0
Toast.Visible = false
Toast.ZIndex = 40
Instance.new("UICorner", Toast).CornerRadius = UDim.new(0, 10)
local ToastStroke = Instance.new("UIStroke", Toast)
ToastStroke.Color = COL_ACCENT
ToastStroke.Thickness = 1.2
local ToastLbl = Instance.new("TextLabel", Toast)
ToastLbl.Size = UDim2.new(1, -16, 1, 0)
ToastLbl.Position = UDim2.new(0, 8, 0, 0)
ToastLbl.BackgroundTransparency = 1
ToastLbl.TextColor3 = COL_TEXT
ToastLbl.Font = Enum.Font.GothamBold
ToastLbl.TextSize = 11
ToastLbl.TextWrapped = true
ToastLbl.Text = ""
ToastLbl.ZIndex = 41

local ToastQueue = {}
local ToastBusy = false
local function Notify(msg)
    table.insert(ToastQueue, tostring(msg))
    if ToastBusy then return end
    ToastBusy = true
    task.spawn(function()
        while #ToastQueue > 0 do
            local m = table.remove(ToastQueue, 1)
            ToastLbl.Text = m
            Toast.Visible = true
            task.wait(2.2)
            Toast.Visible = false
            task.wait(0.1)
        end
        ToastBusy = false
    end)
end

-- Bộ tạo tab + phần tử
local Pages, TabBtns, CardList, ToggleKeys = {}, {}, {}, {}

local function UpdateFooter()
    local n = 0
    for _, k in ipairs(ToggleKeys) do
        if Q[k] then n = n + 1 end
    end
    Footer.Text = string.format("Đang bật: %d chức năng   •   [RightShift] ẩn/hiện GUI", n)
end

local function CreateTab(name)
    local btn = Instance.new("TextButton", SideBar)
    btn.Size = UDim2.new(1, -10, 0, 30)
    btn.BackgroundColor3 = Color3.fromRGB(26, 29, 41)
    btn.Text = name
    btn.TextColor3 = COL_DIM
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 11
    btn.AutoButtonColor = false
    btn.ZIndex = 7
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 7)

    local page = Instance.new("ScrollingFrame", Body)
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 3
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.CanvasSize = UDim2.new()
    page.Visible = false
    page.ZIndex = 7

    local layout = Instance.new("UIListLayout", page)
    layout.Padding = UDim.new(0, 6)
    layout.SortOrder = Enum.SortOrder.LayoutOrder

    TabBtns[name], Pages[name] = btn, page

    btn.MouseButton1Click:Connect(function()
        for k, v in pairs(Pages) do
            v.Visible = (k == name)
            TabBtns[k].BackgroundColor3 = (k == name) and COL_ACCENT or Color3.fromRGB(26, 29, 41)
            TabBtns[k].TextColor3 = (k == name) and Color3.fromRGB(15, 15, 20) or COL_DIM
        end
    end)
    return page
end

local function NewCard(page, h, text)
    local card = Instance.new("Frame")
    card.Size = UDim2.new(1, -8, 0, h)
    card.BackgroundColor3 = COL_CARD
    card.BorderSizePixel = 0
    card.ZIndex = 8
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 9)
    local st = Instance.new("UIStroke", card)
    st.Color = COL_STROKE
    st.Thickness = 1
    card.Parent = page
    table.insert(CardList, { obj = card, text = string.lower(text) })
    return card
end

local function AddToggle(page, text, key)
    local card = NewCard(page, 34, text)

    local lbl = Instance.new("TextLabel", card)
    lbl.Size = UDim2.new(1, -56, 1, 0)
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = COL_TEXT
    lbl.Font = Enum.Font.GothamMedium
    lbl.TextSize = 11.5
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.TextTruncate = Enum.TextTruncate.AtEnd
    lbl.ZIndex = 9

    local pill = Instance.new("TextButton", card)
    pill.Size = UDim2.new(0, 36, 0, 19)
    pill.Position = UDim2.new(1, -46, 0.5, -9.5)
    pill.BackgroundColor3 = Q[key] and COL_ON or COL_OFF
    pill.Text = ""
    pill.AutoButtonColor = false
    pill.ZIndex = 9
    Instance.new("UICorner", pill).CornerRadius = UDim.new(1, 0)

    local dot = Instance.new("Frame", pill)
    dot.Size = UDim2.new(0, 15, 0, 15)
    dot.Position = Q[key] and UDim2.new(1, -17, 0.5, -7.5) or UDim2.new(0, 2, 0.5, -7.5)
    dot.BackgroundColor3 = Color3.new(1, 1, 1)
    dot.ZIndex = 10
    Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

    table.insert(ToggleKeys, key)

    local function refresh()
        local on = Q[key] and true or false
        TS:Create(pill, TweenInfo.new(0.16), { BackgroundColor3 = on and COL_ON or COL_OFF }):Play()
        TS:Create(dot, TweenInfo.new(0.16), { Position = on and UDim2.new(1, -17, 0.5, -7.5) or UDim2.new(0, 2, 0.5, -7.5) }):Play()
        UpdateFooter()
    end

    pill.MouseButton1Click:Connect(function()
        Q[key] = not Q[key]
        refresh()
    end)

    return card
end

local function AddSlider(page, text, key, min, max, step)
    local card = NewCard(page, 46, text)

    local lbl = Instance.new("TextLabel", card)
    lbl.Size = UDim2.new(0.62, 0, 0, 18)
    lbl.Position = UDim2.new(0, 10, 0, 4)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = COL_TEXT
    lbl.Font = Enum.Font.GothamMedium
    lbl.TextSize = 11.5
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.TextTruncate = Enum.TextTruncate.AtEnd
    lbl.ZIndex = 9

    local valLbl = Instance.new("TextLabel", card)
    valLbl.Size = UDim2.new(0, 60, 0, 18)
    valLbl.AnchorPoint = Vector2.new(1, 0)
    valLbl.Position = UDim2.new(1, -10, 0, 4)
    valLbl.BackgroundTransparency = 1
    valLbl.Text = tostring(Q[key])
    valLbl.TextColor3 = COL_ACCENT
    valLbl.Font = Enum.Font.GothamBold
    valLbl.TextSize = 11
    valLbl.TextXAlignment = Enum.TextXAlignment.Right
    valLbl.ZIndex = 9

    local track = Instance.new("Frame", card)
    track.Size = UDim2.new(1, -20, 0, 6)
    track.Position = UDim2.new(0, 10, 0, 30)
    track.BackgroundColor3 = Color3.fromRGB(45, 49, 66)
    track.BorderSizePixel = 0
    track.ZIndex = 9
    Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

    local fill = Instance.new("Frame", track)
    fill.Size = UDim2.new(0.5, 0, 1, 0)
    fill.BackgroundColor3 = COL_ACCENT
    fill.BorderSizePixel = 0
    fill.ZIndex = 10
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("Frame", track)
    knob.Size = UDim2.new(0, 14, 0, 14)
    knob.AnchorPoint = Vector2.new(0.5, 0.5)
    knob.Position = UDim2.new(0.5, 0, 0.5, 0)
    knob.BackgroundColor3 = Color3.new(1, 1, 1)
    knob.BorderSizePixel = 0
    knob.ZIndex = 11
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local function setVal(v)
        v = math.clamp(v, min, max)
        v = min + math.floor((v - min) / step + 0.5) * step
        v = math.clamp(v, min, max)
        Q[key] = v
        local a = (v - min) / (max - min)
        fill.Size = UDim2.new(a, 0, 1, 0)
        knob.Position = UDim2.new(a, 0, 0.5, 0)
        valLbl.Text = tostring(math.floor(v))
    end

    local dragging = false
    local function fromInput(input)
        local rel = math.clamp((input.Position.X - track.AbsolutePosition.X) / math.max(1, track.AbsoluteSize.X), 0, 1)
        setVal(min + (max - min) * rel)
    end

    track.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            fromInput(input)
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            fromInput(input)
        end
    end)
    UIS.InputEnded:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
            dragging = false
        end
    end)

    setVal(Q[key] or min)
    return card
end

local function AddSelect(page, text, key, opts)
    local card = NewCard(page, 34, text)

    local lbl = Instance.new("TextLabel", card)
    lbl.Size = UDim2.new(1, -176, 1, 0)
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = COL_TEXT
    lbl.Font = Enum.Font.GothamMedium
    lbl.TextSize = 11.5
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.TextTruncate = Enum.TextTruncate.AtEnd
    lbl.ZIndex = 9

    local idx = 1
    for i, v in ipairs(opts) do
        if tostring(Q[key]) == tostring(v) then idx = i end
    end
    Q[key] = opts[idx]

    local btn = Instance.new("TextButton", card)
    btn.Size = UDim2.new(0, 150, 0, 22)
    btn.AnchorPoint = Vector2.new(1, 0.5)
    btn.Position = UDim2.new(1, -8, 0.5, 0)
    btn.BackgroundColor3 = Color3.fromRGB(30, 34, 48)
    btn.Text = tostring(opts[idx])
    btn.TextColor3 = COL_ACCENT
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 10.5
    btn.TextTruncate = Enum.TextTruncate.AtEnd
    btn.AutoButtonColor = false
    btn.ZIndex = 9
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    local st = Instance.new("UIStroke", btn)
    st.Color = COL_ACCENT
    st.Thickness = 0.8

    btn.MouseButton1Click:Connect(function()
        idx = idx % #opts + 1
        Q[key] = opts[idx]
        btn.Text = tostring(opts[idx])
    end)
    return card
end

local function AddButton(page, text, color, cb)
    local card = NewCard(page, 34, text)

    local btn = Instance.new("TextButton", card)
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundColor3 = color or Color3.fromRGB(37, 99, 235)
    btn.BorderSizePixel = 0
    btn.Text = text
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 11
    btn.TextTruncate = Enum.TextTruncate.AtEnd
    btn.ZIndex = 9
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 9)

    local base = color or Color3.fromRGB(37, 99, 235)
    local hover = Color3.new(math.clamp(base.R + 0.10, 0, 1), math.clamp(base.G + 0.10, 0, 1), math.clamp(base.B + 0.10, 0, 1))
    btn.MouseEnter:Connect(function() btn.BackgroundColor3 = hover end)
    btn.MouseLeave:Connect(function() btn.BackgroundColor3 = base end)

    btn.MouseButton1Click:Connect(function()
        pcall(cb, btn)
    end)
    return btn
end

-- Tabs
local TabFarm  = CreateTab("⚔️ Auto Farm")
local TabEvent = CreateTab("🏝️ Sự Kiện")
local TabStats = CreateTab("📊 Chỉ Số")
local TabRaid  = CreateTab("🔥 Raid & Sea")
local TabFruit = CreateTab("🍎 Trái & Shop")
local TabESP   = CreateTab("👁️ Định Vị")
local TabTele  = CreateTab("🚀 Dịch Chuyển")
local TabMisc  = CreateTab("⚙️ Tiện Ích")

do
    Pages["⚔️ Auto Farm"].Visible = true
    TabBtns["⚔️ Auto Farm"].BackgroundColor3 = COL_ACCENT
    TabBtns["⚔️ Auto Farm"].TextColor3 = Color3.fromRGB(15, 15, 20)
end

-- Lọc theo search
SearchBox.Changed:Connect(function(prop)
    if prop == "Text" then
        local q = string.lower(SearchBox.Text)
        for _, c in ipairs(CardList) do
            c.obj.Visible = (q == "" or string.find(c.text, q, 1, true) ~= nil)
        end
    end
end)

-- =====================================================================
--  TAB: AUTO FARM
-- =====================================================================

AddToggle(TabFarm, "Auto Farm Level (3 Hải - gồm Tiki)", "FarmLv")
AddToggle(TabFarm, "Auto Farm Quái Gần Nhất", "FarmNear")
AddToggle(TabFarm, "Auto Săn Boss Đang Sống", "FarmBoss")
AddToggle(TabFarm, "Auto Săn Elite Hunter", "FarmElite")
AddToggle(TabFarm, "Auto Farm Cake Prince / Katakuri", "FarmCakePrince")
AddToggle(TabFarm, "Auto Đánh Nhà Máy (Factory)", "FarmFactory")
AddToggle(TabFarm, "Auto Luyện Mastery Vũ Khí", "Mastery")
AddToggle(TabFarm, "Auto Bay Nhặt Rương", "Chest")
AddToggle(TabFarm, "Tự Đổi Server Khi Hết Rương", "ChestHop")
AddSelect(TabFarm, "Vũ Khí", "Wep", { "Melee", "Sword", "Blox Fruit" })
AddSlider(TabFarm, "Tốc độ bay", "FlySpeed", 120, 700, 10)
AddToggle(TabFarm, "Đánh Siêu Nhanh (Fast Attack)", "FastAtk")
AddToggle(TabFarm, "Gom Quái 1 Chỗ (Bring Mob)", "Bring")
AddToggle(TabFarm, "Tự Bật Haki Vũ Trang", "Haki")
AddToggle(TabFarm, "Tự Bật Haki Quan Sát (Ken)", "Ken")
AddToggle(TabFarm, "Safe Mode (Bay Lên Khi Máu Yếu)", "SafeMode")

-- =====================================================================
--  TAB: SỰ KIỆN
-- =====================================================================

AddToggle(TabEvent, "Auto Farm Đảo Sự Kiện", "EventFarm")
AddToggle(TabEvent, "Auto Săn Boss Đảo Sự Kiện", "EventBoss")
AddToggle(TabEvent, "Auto Mở Rương Đảo Sự Kiện", "EventChest")
AddSelect(TabEvent, "Ưu Tiên Đảo", "EventPriority", { "Tất cả", "Prehistoric", "Kitsune", "Mystic", "Haunted", "Tiki", "Cake" })
AddButton(TabEvent, "🔎 Quét Đảo Sự Kiện", Color3.fromRGB(37, 99, 235), function()
    local list = CollectEventIslands()
    EventCache.list = list
    EventCache.t = os.clock()
    if #list == 0 then
        Notify("Không thấy đảo sự kiện nào đang xuất hiện trên biển")
    else
        local names = {}
        for _, isl in ipairs(list) do table.insert(names, isl.Name) end
        Notify("Đảo sự kiện: " .. table.concat(names, ", "))
    end
end)
AddButton(TabEvent, "✈️ Bay Tới Đảo Sự Kiện", Color3.fromRGB(22, 163, 74), function()
    local isl = PickEventIsland()
    if isl then
        Q.ManualFlyTarget = CFrame.new(isl.Pos + Vector3.new(0, 45, 0))
        Notify("Đang bay tới " .. isl.Name)
    else
        Notify("Không có đảo sự kiện nào")
    end
end)
AddButton(TabEvent, "🛑 Dừng Bay", Color3.fromRGB(220, 38, 38), function()
    Q.ManualFlyTarget = nil
    StopFly()
    Notify("Đã dừng bay")
end)
AddToggle(TabEvent, "ESP Đảo Sự Kiện", "ESPEvent")

-- =====================================================================
--  TAB: CHỈ SỐ
-- =====================================================================

AddToggle(TabStats, "Auto Cộng Điểm (Stats)", "Stats")
AddSelect(TabStats, "Ưu Tiên", "StatPt", { "Melee", "Defense", "Sword", "Blox Fruit", "Gun" })
AddSlider(TabStats, "Điểm mỗi nhịp", "StatStep", 1, 10, 1)
AddToggle(TabStats, "Auto Đổi Xương (Random Bone)", "AutoBone")
AddButton(TabStats, "🎁 Nhập Toàn Bộ Code x2 EXP", Color3.fromRGB(22, 163, 74), function()
    local codes = {"KITT_RESET","Sub2CaptainMaui","kittgaming","Sub2Fer999","Enyu_is_Pro","Magicbus","JCWK","Starcodeheo","Bluxxy","fudd10_v2","SUB2GAMERROBOT_EXP1","Sub2NoobMaster123","Sub2UncleKizaru","Sub2Daigrock","Axiore","TantaiGaming","StrawHatMaine","Sub2OfficialNoobie","Fudd10","Bignews","TheGreatAce","SECRET_ADMIN"}
    for _, c in ipairs(codes) do
        pcall(function() RS.Remotes.Redeem:InvokeServer(c) end)
        task.wait(0.08)
    end
    Notify("Đã nhập xong danh sách code")
end)
AddButton(TabStats, "🔄 Reset Chỉ Số (2,500 F)", Color3.fromRGB(217, 119, 6), function()
    RS.Remotes.CommF_:InvokeServer("BlackbeardReward", "Refund", "2")
end)
AddButton(TabStats, "🎲 Đổi Tộc Ngẫu Nhiên (3,000 F)", Color3.fromRGB(124, 58, 237), function()
    RS.Remotes.CommF_:InvokeServer("BlackbeardReward", "Reroll", "2")
end)
AddButton(TabStats, "🥋 Học Toàn Bộ Võ Cơ Bản", Color3.fromRGB(37, 99, 235), function()
    for _, style in ipairs({"BuyBlackLeg","BuyElectro","BuyFishmanKarate","BuyDragonTalon","BuySuperhuman","BuyDeathStep","BuySharkmanKarate","BuyElectricClaw","BuyGodhuman","BuySanguineArt"}) do
        pcall(function() RS.Remotes.CommF_:InvokeServer(style) end)
    end
end)
AddButton(TabStats, "🙏 Cầu Nguyện Bia Mộ (Sea 3)", Color3.fromRGB(71, 85, 105), function()
    RS.Remotes.CommF_:InvokeServer("gravestoneEvent", 2)
end)

-- =====================================================================
--  TAB: RAID & SEA
-- =====================================================================

AddSelect(TabRaid, "Chip Raid", "RaidChip", { "Flame", "Ice", "Quake", "Light", "Dark", "String", "Rumble", "Magma", "Human: Buddha", "Sand", "Phoenix", "Dough" })
AddButton(TabRaid, "🎫 Mua Chip Raid Đã Chọn", Color3.fromRGB(234, 88, 12), function()
    RS.Remotes.CommF_:InvokeServer("RaidsNpc", "Select", Q.RaidChip)
end)
AddToggle(TabRaid, "Auto Đánh Quái Trong Raid", "AutoRaid")
AddToggle(TabRaid, "Kill Aura Quái Raid", "KillAura")
AddToggle(TabRaid, "Auto Thức Tỉnh Chiêu (Awaken)", "AutoAwaken")
AddToggle(TabRaid, "Auto Săn Thủy Quái (Sea Beast)", "AutoSeaBeast")
AddToggle(TabRaid, "Tự Bật Kỹ Năng Tộc V3", "AutoRaceV3")
AddButton(TabRaid, "⚡ Bật Hóa Thức Tỉnh Tộc V4", Color3.fromRGB(147, 51, 234), function()
    RS.Remotes.CommE:FireServer("ActivateAbility")
end)

-- =====================================================================
--  TAB: TRÁI & SHOP
-- =====================================================================

AddToggle(TabFruit, "Auto Random Trái Ác Quỷ", "RandFruit")
AddToggle(TabFruit, "Auto Cất Trái Vào Kho", "StoreFruit")
AddToggle(TabFruit, "Hút Trái Rơi Dưới Đất", "BringFruit")
AddToggle(TabFruit, "Tự Mua Trái Hiếm Trong Shop", "SnipeFruit")
AddSelect(TabFruit, "Trái Săn", "TargetFruit", { "Kitsune-Kitsune", "Dragon-Dragon", "Leopard-Leopard", "Dough-Dough", "T-Rex-T-Rex", "Buddha-Buddha", "Portal-Portal" })
AddButton(TabFruit, "🎲 Random Trái Ngay Lập Tức", Color3.fromRGB(22, 163, 74), function()
    RS.Remotes.CommF_:InvokeServer("Cousin", "Buy")
end)
AddButton(TabFruit, "🖤 Mua Haki Vũ Trang (Buso)", Color3.fromRGB(51, 65, 85), function()
    RS.Remotes.CommF_:InvokeServer("BuyHaki", "Buso")
end)
AddButton(TabFruit, "👁️ Mua Haki Quan Sát (Ken)", Color3.fromRGB(51, 65, 85), function()
    RS.Remotes.CommF_:InvokeServer("KenTalk", "Buy")
end)
AddButton(TabFruit, "🌈 Mua Haki Màu Huyền Thoại", Color3.fromRGB(190, 24, 93), function()
    RS.Remotes.CommF_:InvokeServer("ColorsDealer", "2")
end)
AddButton(TabFruit, "🗡️ Mua Kiếm Huyền Thoại", Color3.fromRGB(180, 83, 9), function()
    RS.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "2")
end)

-- =====================================================================
--  TAB: ĐỊNH VỊ
-- =====================================================================

AddToggle(TabESP, "Định Vị Trái Ác Quỷ", "ESPFruit")
AddToggle(TabESP, "Định Vị Người Chơi", "ESPPlr")
AddToggle(TabESP, "Định Vị Rương Tiền", "ESPChest")
AddToggle(TabESP, "Định Vị Boss", "ESPBoss")
AddToggle(TabESP, "Định Vị Đảo Bí Ẩn / Mirage", "ESPIsland")
AddToggle(TabESP, "Định Vị Quái (ESP Mob)", "ESPMob")
AddButton(TabESP, "✈️ Bay Tới Trái Gần Nhất", Color3.fromRGB(37, 99, 235), function()
    local hrp = getHRP()
    if not hrp then return end
    local best, bd
    for _, o in ipairs(workspace:GetChildren()) do
        if string.find(o.Name, "Fruit") and o:FindFirstChild("Handle") then
            local d = (o.Handle.Position - hrp.Position).Magnitude
            if not bd or d < bd then bd, best = d, o end
        end
    end
    if best then
        Q.ManualFlyTarget = CFrame.new(best.Handle.Position + Vector3.new(0, 6, 0))
        Notify("Đang bay tới " .. best.Name)
    else
        Notify("Không tìm thấy trái nào gần đây")
    end
end)
AddButton(TabESP, "✈️ Bay Tới Rương Gần Nhất", Color3.fromRGB(22, 163, 74), function()
    local hrp = getHRP()
    if not hrp then return end
    local best, bd
    for _, o in ipairs(GetChests(true)) do
        local d = (o.Position - hrp.Position).Magnitude
        if not bd or d < bd then bd, best = d, o end
    end
    if best then
        Q.ManualFlyTarget = CFrame.new(best.Position + Vector3.new(0, 5, 0))
        Notify("Đang bay tới rương")
    else
        Notify("Không tìm thấy rương nào")
    end
end)

-- =====================================================================
--  TAB: DỊCH CHUYỂN
-- =====================================================================

local Islands = {
    ["Sea 1 - Khởi Đầu"] = CFrame.new(1059,16,1550), ["Sea 1 - Rừng Khỉ"] = CFrame.new(-1598,36,153), ["Sea 1 - Làng Hải Tặc"] = CFrame.new(-1141,5,3831),
    ["Sea 1 - Đảo Tuyết"] = CFrame.new(1389,88,-1298), ["Sea 1 - Hải Quân"] = CFrame.new(-5039,28,4324), ["Sea 1 - Skypiea"] = CFrame.new(-4839,718,-2619),
    ["Sea 1 - Nhà Tù"] = CFrame.new(5308,2,475), ["Sea 1 - Người Cá"] = CFrame.new(61122,19,1569), ["Sea 2 - Quán Cafe"] = CFrame.new(-380,77,255),
    ["Sea 2 - Hoa Hồng"] = CFrame.new(-429,72,1836), ["Sea 2 - Đảo Zombie"] = CFrame.new(-5497,48,-795), ["Sea 2 - Tàu Ma"] = CFrame.new(1037,126,32911),
    ["Sea 3 - Cảng Hải Tặc"] = CFrame.new(-290,44,5581), ["Sea 3 - Lâu Đài"] = CFrame.new(-5075,315,-3150), ["Sea 3 - Dinh Thự"] = CFrame.new(-12550,337,-7476),
    ["Sea 3 - Đảo Bánh"] = CFrame.new(-2021,38,-12028), ["Sea 3 - Tiki Outpost"] = CFrame.new(-16547,62,-173)
}
local INames = {}
for k in pairs(Islands) do table.insert(INames, k) end
table.sort(INames)

AddSelect(TabTele, "Đảo", "Island", INames)
AddButton(TabTele, "🚀 Bay Tới Đảo Đã Chọn", Color3.fromRGB(37, 99, 235), function()
    local cf = Islands[Q.Island]
    if cf then
        Q.ManualFlyTarget = cf + Vector3.new(0, 15, 0)
        Notify("Đang bay tới " .. Q.Island)
    end
end)
AddButton(TabTele, "🛑 Dừng Bay Ngay Lập Tức", Color3.fromRGB(220, 38, 38), function()
    Q.ManualFlyTarget = nil
    StopFly()
end)
AddButton(TabTele, "🌊 Dịch Chuyển Sang Sea 1", Color3.fromRGB(14, 116, 144), function()
    RS.Remotes.CommF_:InvokeServer("TravelMain")
end)
AddButton(TabTele, "🌊 Dịch Chuyển Sang Sea 2", Color3.fromRGB(14, 116, 144), function()
    RS.Remotes.CommF_:InvokeServer("TravelDressrosa")
end)
AddButton(TabTele, "🌊 Dịch Chuyển Sang Sea 3", Color3.fromRGB(14, 116, 144), function()
    RS.Remotes.CommF_:InvokeServer("TravelZou")
end)

-- =====================================================================
--  TAB: TIỆN ÍCH
-- =====================================================================

AddToggle(TabMisc, "Aimbot Khóa Mục Tiêu (PvP)", "Aimbot")
AddToggle(TabMisc, "Tự Né Chiêu (Auto Dodge)", "AutoDodge")
AddToggle(TabMisc, "Chạy Siêu Nhanh (Speed)", "Speed")
AddSlider(TabMisc, "Tốc độ chạy", "SpeedVal", 50, 400, 10)
AddToggle(TabMisc, "Nhảy Vô Hạn Trên Không", "InfJump")
AddToggle(TabMisc, "Đi Bộ Trên Mặt Nước", "WalkWater")
AddToggle(TabMisc, "Đi Xuyên Tường (NoClip)", "NoClip")
AddToggle(TabMisc, "Vô Hạn Nội Năng", "InfEnergy")
AddToggle(TabMisc, "Anti-AFK Treo Cloud 24/7", "AntiAFK")
AddToggle(TabMisc, "Màn Hình Trắng Giảm Lag", "White")
AddButton(TabMisc, "⚡ Xóa Hiệu Ứng (FPS Boost)", Color3.fromRGB(22, 163, 74), function()
    for _, v in ipairs(workspace:GetDescendants()) do
        if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Smoke") then
            v.Enabled = false
        elseif v:IsA("BasePart") then
            v.Material = Enum.Material.SmoothPlastic
        end
    end
    Notify("Đã xóa hiệu ứng")
end)
AddButton(TabMisc, "🔁 Đổi Server Ít Người", Color3.fromRGB(217, 119, 6), function()
    local ok, body = pcall(function()
        return Http:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"))
    end)
    if ok and body and body.data then
        for _, v in ipairs(body.data) do
            if v.playing < v.maxPlayers and v.id ~= game.JobId then
                TP:TeleportToPlaceInstance(game.PlaceId, v.id, LP)
                break
            end
        end
    end
end)
AddButton(TabMisc, "🔄 Vào Lại Server (Rejoin)", Color3.fromRGB(71, 85, 105), function()
    TP:Teleport(game.PlaceId, LP)
end)
AddButton(TabMisc, "❌ HỦY SCRIPT (Xóa GUI)", Color3.fromRGB(220, 38, 38), function()
    StopFly()
    SG:Destroy()
end)

UpdateFooter()

-- =====================================================================
--  VÒNG LẶP: BAY (velocity)
-- =====================================================================

Run.Heartbeat:Connect(function()
    pcall(function()
        local hrp = getHRP()
        if not hrp then return end
        local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
        if hum and hum.Health <= 0 then
            StopFly()
            Q.ManualFlyTarget = nil
            return
        end

        local goal = FlyGoal or Q.ManualFlyTarget
        if not goal then
            local bv = hrp:FindFirstChild("QFlyBV")
            if bv then bv:Destroy() end
            return
        end

        local bv = EnsureBV(hrp)
        local dir = goal.Position - hrp.Position
        local dist = dir.Magnitude
        if dist <= 6 then
            bv.Velocity = Vector3.zero
            if FlyGoal then FlyGoal = nil end
            if Q.ManualFlyTarget == goal then Q.ManualFlyTarget = nil end
            return
        end
        local spd = math.clamp(Q.FlySpeed or 300, 60, 900)
        bv.Velocity = dir.Unit * spd
        hrp.AssemblyAngularVelocity = Vector3.zero
    end)
end)

-- =====================================================================
--  VÒNG LẶP: NOCLIP (có lưu collision để trả lại)
-- =====================================================================

local NoClipSaved = {}

local function WantNoClip()
    return Q.NoClip or Q.FarmLv or Q.FarmNear or Q.FarmBoss or Q.FarmElite or Q.FarmFactory
        or Q.FarmCakePrince or Q.Mastery or Q.Chest or Q.AutoRaid or Q.AutoSeaBeast
        or Q.EventFarm or Q.EventBoss or Q.EventChest or (Q.ManualFlyTarget ~= nil)
end

Run.Stepped:Connect(function()
    pcall(function()
        local c = LP.Character
        if not c then return end
        if WantNoClip() then
            for _, p in ipairs(c:GetDescendants()) do
                if p:IsA("BasePart") and p.CanCollide and not NoClipSaved[p] then
                    NoClipSaved[p] = true
                    p.CanCollide = false
                end
            end
        elseif next(NoClipSaved) ~= nil then
            for p in pairs(NoClipSaved) do
                if p.Parent then p.CanCollide = true end
            end
            table.clear(NoClipSaved)
        end
    end)
end)

-- =====================================================================
--  VÒNG LẶP: SPEED / ENERGY / WATER / JUMP / ANTI-AFK
-- =====================================================================

Run.Stepped:Connect(function()
    pcall(function()
        local c = LP.Character
        if not c then return end
        local hum = c:FindFirstChildOfClass("Humanoid")
        if hum then
            local sp = Q.Speed and (Q.SpeedVal or 150) or 16
            if hum.WalkSpeed ~= sp and hum.WalkSpeed ~= 0 then hum.WalkSpeed = sp end
        end
        if Q.InfEnergy and c:FindFirstChild("Energy") then
            c.Energy.Value = c.Energy.MaxValue
        end
        local map = workspace:FindFirstChild("Map")
        local water = map and map:FindFirstChild("WaterBase-Plane")
        if water then
            water.Size = Q.WalkWater and Vector3.new(1000, 112, 1000) or Vector3.new(1000, 80, 1000)
        end
    end)
end)

local LastWhite = false
Run.Stepped:Connect(function()
    if Q.White ~= LastWhite then
        LastWhite = Q.White
        pcall(function() Run:Set3dRenderingEnabled(not LastWhite) end)
    end
end)

LP.Idled:Connect(function()
    if Q.AntiAFK then
        pcall(function() VU:CaptureController() VU:ClickButton2(Vector2.new()) end)
    end
end)

UIS.JumpRequest:Connect(function()
    if Q.InfJump then
        local c = LP.Character
        local hum = c and c:FindFirstChildOfClass("Humanoid")
        if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)

-- =====================================================================
--  FAST ATTACK (hitbox 70, nhiều mục tiêu)
-- =====================================================================

local RegAtk, RegHit
pcall(function()
    local Net = RS:WaitForChild("Modules", 10)
    if Net then
        Net = Net:WaitForChild("Net", 10)
        if Net then
            RegAtk = Net:FindFirstChild("RE/RegisterAttack")
            RegHit = Net:FindFirstChild("RE/RegisterHit")
        end
    end
end)

local function AnyCombatActive()
    return Q.FarmLv or Q.FarmNear or Q.FarmBoss or Q.FarmElite or Q.FarmFactory
        or Q.FarmCakePrince or Q.Mastery or Q.AutoRaid or Q.AutoSeaBeast
        or Q.EventFarm or Q.EventBoss
end

task.spawn(function()
    while task.wait(0.05) do
        if AnyCombatActive() and Q.FastAtk then
            pcall(function()
                local c = LP.Character
                if not c then return end
                local hrp = c:FindFirstChild("HumanoidRootPart")
                if not hrp then return end
                local tool = c:FindFirstChildOfClass("Tool")
                if not tool then
                    EquipWeapon()
                    tool = c:FindFirstChildOfClass("Tool")
                end

                local cf = LP.PlayerScripts:FindFirstChild("CombatFramework")
                if cf then
                    local okc, mod = pcall(require, cf)
                    if okc and mod then
                        local upvalues = debug.getupvalues(mod)
                        for _, v in pairs(upvalues) do
                            if type(v) == "table" and v.activeController then
                                v.activeController.hitboxMagnitude = 70
                                v.activeController.timeToNextAttack = 0
                                v.activeController.attacking = false
                                pcall(function() v.activeController:attack() end)
                                break
                            end
                        end
                    end
                end

                if RegAtk and RegHit then
                    RegAtk:FireServer(0)
                    local targets = {}
                    local enemies = workspace:FindFirstChild("Enemies")
                    if enemies then
                        for _, e in ipairs(enemies:GetChildren()) do
                            local eHrp = e:FindFirstChild("HumanoidRootPart")
                            local eHum = e:FindFirstChildOfClass("Humanoid")
                            if eHrp and eHum and eHum.Health > 0 and (eHrp.Position - hrp.Position).Magnitude <= 70 then
                                table.insert(targets, eHrp)
                            end
                        end
                    end
                    if #targets > 0 then RegHit:FireServer(targets[1], targets) end
                end

                if tool then tool:Activate() end
                VU:CaptureController()
                VU:ClickButton1(Vector2.new(1280, 672))
            end)
        end
    end
end)

-- =====================================================================
--  VÒNG LẶP: AUTO FARM / SỰ KIỆN / RƯƠNG
-- =====================================================================

local LockedChest = nil
local LastHop = 0

local function TryHopServer()
    if os.clock() - LastHop < 10 then return end
    LastHop = os.clock()
    local ok, body = pcall(function()
        return Http:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"))
    end)
    if ok and body and body.data then
        for _, v in ipairs(body.data) do
            if v.playing < v.maxPlayers and v.id ~= game.JobId then
                TP:TeleportToPlaceInstance(game.PlaceId, v.id, LP)
                break
            end
        end
    end
end

task.spawn(function()
    while task.wait(0.1) do
        pcall(function()
            local c = LP.Character
            local hrp = c and c:FindFirstChild("HumanoidRootPart")
            local hum = c and c:FindFirstChildOfClass("Humanoid")
            if not c or not hrp or not hum or hum.Health <= 0 then
                SetFlyGoal(nil)
                LockedChest = nil
                return
            end
            local anyFarm = AnyCombatActive() or Q.Chest or Q.EventChest
            if not anyFarm and not (Q.ManualFlyTarget ~= nil) then
                SetFlyGoal(nil)
                LockedChest = nil
                return
            end
            if Q.SafeMode and hum.Health < (hum.MaxHealth * 0.25) then
                SetFlyGoal(hrp.CFrame + Vector3.new(0, 150, 0))
                return
            end
            if Q.Haki and anyFarm and not c:FindFirstChild("HasBuso") then
                pcall(function() RS.Remotes.CommF_:InvokeServer("Buso") end)
            end
            if Q.Ken and anyFarm then
                pcall(function()
                    local pg = LP.PlayerGui
                    local sg = pg and pg:FindFirstChild("ScreenGui")
                    if sg and not sg:FindFirstChild("ImageLabel") then
                        RS.Remotes.CommE:FireServer("Ken", true)
                    end
                end)
            end

            if Q.EventFarm then
                local isl = PickEventIsland()
                if isl then
                    local mob = NearestEnemy(isl.Pos, 900)
                    if mob then
                        EquipWeapon()
                        if Q.Bring then BringMobs(mob, 250) end
                        local mhrp = mob.HumanoidRootPart
                        SetFlyGoal(CFrame.new(mhrp.Position + Vector3.new(0, 14, 0), mhrp.Position))
                    else
                        SetFlyGoal(isl.Part.CFrame + Vector3.new(0, 30, 0))
                    end
                else
                    SetFlyGoal(nil)
                end

            elseif Q.EventBoss then
                local isl = PickEventIsland()
                if isl then
                    local boss = NearestEnemy(isl.Pos, 1000, function(e, h)
                        return h.MaxHealth >= 5000
                    end)
                    if boss then
                        EquipWeapon()
                        if Q.Bring then BringMobs(boss, 250) end
                        local bhrp = boss.HumanoidRootPart
                        SetFlyGoal(CFrame.new(bhrp.Position + Vector3.new(0, 16, 0), bhrp.Position))
                    else
                        SetFlyGoal(isl.Part.CFrame + Vector3.new(0, 30, 0))
                    end
                else
                    SetFlyGoal(nil)
                end

            elseif Q.EventChest then
                local isl = PickEventIsland()
                if isl then
                    if not LockedChest or not LockedChest.Parent or not LockedChest:FindFirstChild("TouchInterest") then
                        LockedChest = nil
                        local best, bd = nil, 900
                        for _, o in ipairs(GetChests()) do
                            local d = (o.Position - isl.Pos).Magnitude
                            if d < bd then bd, best = d, o end
                        end
                        LockedChest = best
                    end
                    if LockedChest then
                        SetFlyGoal(LockedChest.CFrame)
                        if (LockedChest.Position - hrp.Position).Magnitude <= 14 then
                            pcall(function()
                                firetouchinterest(hrp, LockedChest, 0)
                                firetouchinterest(hrp, LockedChest, 1)
                            end)
                        end
                    else
                        SetFlyGoal(isl.Part.CFrame + Vector3.new(0, 30, 0))
                    end
                else
                    SetFlyGoal(nil)
                end

            elseif Q.FarmLv then
                local qn, ql, mn, qp, mp = GetQuestData()
                if not qn then
                    SetFlyGoal(nil)
                    return
                end
                local main = LP.PlayerGui:FindFirstChild("Main")
                local qg = main and main:FindFirstChild("Quest")
                if not qg then return end
                local qTitle = ""
                pcall(function() qTitle = qg.Container.QuestTitle.Title.Text end)
                if qg.Visible and qTitle ~= "" and not string.find(string.lower(qTitle), string.lower(mn), 1, true) then
                    pcall(function() RS.Remotes.CommF_:InvokeServer("AbandonQuest") end)
                    task.wait(0.2)
                    return
                end
                if not qg.Visible then
                    SetFlyGoal(qp)
                    if (qp.Position - hrp.Position).Magnitude <= 15 then
                        pcall(function() RS.Remotes.CommF_:InvokeServer("StartQuest", qn, ql) end)
                        task.wait(0.3)
                    end
                else
                    local mob = NearestEnemy(hrp.Position, math.huge, function(e)
                        return string.find(CleanMobName(e.Name), string.lower(mn), 1, true) ~= nil
                    end)
                    if mob then
                        EquipWeapon()
                        if Q.Bring then BringMobs(mob, 280) end
                        local mhrp = mob.HumanoidRootPart
                        SetFlyGoal(CFrame.new(mhrp.Position + Vector3.new(0, 14, 0), mhrp.Position))
                    else
                        SetFlyGoal(mp + Vector3.new(0, 20, 0))
                    end
                end

            elseif Q.Chest then
                if LockedChest and (not LockedChest.Parent or not LockedChest:FindFirstChild("TouchInterest")) then
                    LockedChest = nil
                end
                if not LockedChest then
                    local best, bd = nil, math.huge
                    for _, o in ipairs(GetChests()) do
                        local d = (o.Position - hrp.Position).Magnitude
                        if d < bd then bd, best = d, o end
                    end
                    LockedChest = best
                end
                if LockedChest then
                    SetFlyGoal(LockedChest.CFrame)
                    if (LockedChest.Position - hrp.Position).Magnitude <= 14 then
                        pcall(function()
                            firetouchinterest(hrp, LockedChest, 0)
                            firetouchinterest(hrp, LockedChest, 1)
                        end)
                    end
                else
                    SetFlyGoal(nil)
                    if Q.ChestHop then TryHopServer() end
                end

            elseif Q.Mastery then
                local mob = NearestEnemy(hrp.Position, 2000)
                if mob then
                    EquipWeapon()
                    if Q.Bring then BringMobs(mob, 220) end
                    local mhrp = mob.HumanoidRootPart
                    SetFlyGoal(CFrame.new(mhrp.Position + Vector3.new(0, 14, 0), mhrp.Position))
                else
                    SetFlyGoal(nil)
                end

            elseif Q.FarmCakePrince then
                local enemies = workspace:FindFirstChild("Enemies")
                local boss
                if enemies then
                    for _, e in ipairs(enemies:GetChildren()) do
                        if (string.find(e.Name, "Cake Prince") or string.find(e.Name, "Dough King")) and e:FindFirstChild("Humanoid") and e.Humanoid.Health > 0 then
                            boss = e
                            break
                        end
                    end
                end
                if boss and boss:FindFirstChild("HumanoidRootPart") then
                    EquipWeapon()
                    local bhrp = boss.HumanoidRootPart
                    SetFlyGoal(CFrame.new(bhrp.Position + Vector3.new(0, 18, 0), bhrp.Position))
                else
                    local cakeMob
                    if enemies then
                        for _, e in ipairs(enemies:GetChildren()) do
                            if (string.find(e.Name, "Cookie") or string.find(e.Name, "Cake Guard") or string.find(e.Name, "Baking") or string.find(e.Name, "Head Baker"))
                                and e:FindFirstChild("Humanoid") and e.Humanoid.Health > 0 then
                                cakeMob = e
                                break
                            end
                        end
                    end
                    if cakeMob and cakeMob:FindFirstChild("HumanoidRootPart") then
                        EquipWeapon()
                        local mhrp = cakeMob.HumanoidRootPart
                        SetFlyGoal(CFrame.new(mhrp.Position + Vector3.new(0, 14, 0), mhrp.Position))
                    else
                        SetFlyGoal(CFrame.new(-2021, 55, -12028))
                    end
                end

            elseif Q.FarmElite then
                local main = LP.PlayerGui:FindFirstChild("Main")
                local qg = main and main:FindFirstChild("Quest")
                if qg and not qg.Visible then
                    pcall(function() RS.Remotes.CommF_:InvokeServer("EliteHunter") end)
                end
                local elite = NearestEnemy(hrp.Position, math.huge, function(e)
                    return string.find(e.Name, "Diablo") or string.find(e.Name, "Deandre") or string.find(e.Name, "Urban")
                end)
                if elite and elite:FindFirstChild("HumanoidRootPart") then
                    EquipWeapon()
                    local ehrp = elite.HumanoidRootPart
                    SetFlyGoal(CFrame.new(ehrp.Position + Vector3.new(0, 15, 0), ehrp.Position))
                end

            elseif Q.FarmFactory then
                local enemies = workspace:FindFirstChild("Enemies")
                local core = enemies and enemies:FindFirstChild("Core")
                if core and core:FindFirstChild("Humanoid") and core.Humanoid.Health > 0 and core:FindFirstChild("HumanoidRootPart") then
                    EquipWeapon()
                    local chrp = core.HumanoidRootPart
                    SetFlyGoal(CFrame.new(chrp.Position + Vector3.new(0, 12, 0), chrp.Position))
                end

            elseif Q.AutoSeaBeast then
                local sbFolder = workspace:FindFirstChild("SeaBeasts")
                local sb = sbFolder and sbFolder:FindFirstChildOfClass("Model")
                if sb and sb:FindFirstChild("HumanoidRootPart") then
                    EquipWeapon()
                    SetFlyGoal(sb.HumanoidRootPart.CFrame + Vector3.new(0, 45, 0))
                end

            elseif Q.FarmBoss then
                local boss = NearestEnemy(hrp.Position, math.huge, function(e, h)
                    return h.MaxHealth >= 15000
                end)
                if boss then
                    EquipWeapon()
                    local bhrp = boss.HumanoidRootPart
                    SetFlyGoal(CFrame.new(bhrp.Position + Vector3.new(0, 16, 0), bhrp.Position))
                end

            elseif Q.AutoRaid then
                local mob = NearestEnemy(hrp.Position, math.huge)
                if mob then
                    EquipWeapon()
                    local mhrp = mob.HumanoidRootPart
                    SetFlyGoal(CFrame.new(mhrp.Position + Vector3.new(0, 14, 0), mhrp.Position))
                end

            elseif Q.FarmNear then
                local near = NearestEnemy(hrp.Position, 1500)
                if near then
                    EquipWeapon()
                    local nhrp = near.HumanoidRootPart
                    SetFlyGoal(CFrame.new(nhrp.Position + Vector3.new(0, 14, 0), nhrp.Position))
                end
            end
        end)
    end
end)

-- =====================================================================
--  VÒNG LẶP: STATS / BONE / FRUIT / RAID / KILL AURA
-- =====================================================================

task.spawn(function()
    while task.wait(0.35) do
        pcall(function()
            if Q.Stats then
                local pts = 0
                pcall(function() pts = LP.Data.Points.Value end)
                if pts > 0 then
                    local step = math.clamp(Q.StatStep or 1, 1, 10)
                    pcall(function() RS.Remotes.CommF_:InvokeServer("AddPoint", Q.StatPt, math.min(step, pts)) end)
                end
            end
            if Q.AutoBone then
                pcall(function() RS.Remotes.CommF_:InvokeServer("Bones", "Buy", 1, 1) end)
            end
            if Q.AutoRaceV3 then
                pcall(function() RS.Remotes.CommE:FireServer("ActivateAbility") end)
            end
            if Q.AutoAwaken then
                pcall(function() RS.Remotes.CommF_:InvokeServer("Awakener", "Awaken") end)
            end
            if Q.KillAura then
                local enemies = workspace:FindFirstChild("Enemies")
                if enemies then
                    for _, e in ipairs(enemies:GetChildren()) do
                        local h = e:FindFirstChildOfClass("Humanoid")
                        if h and h.Health > 0 then h.Health = 0 end
                    end
                end
            end
            if Q.RandFruit then
                pcall(function() RS.Remotes.CommF_:InvokeServer("Cousin", "Buy") end)
            end
            if Q.SnipeFruit then
                pcall(function() RS.Remotes.CommF_:InvokeServer("BuyFruit", Q.TargetFruit, false) end)
            end
            if Q.StoreFruit then
                for _, i in ipairs(LP.Backpack:GetChildren()) do
                    if string.find(i.Name, "Fruit") then
                        local n = i.Name:gsub(" Fruit", "")
                        pcall(function() RS.Remotes.CommF_:InvokeServer("StoreFruit", n .. "-" .. n, i) end)
                    end
                end
            end
            if Q.BringFruit then
                local hrp = getHRP()
                if hrp then
                    for _, o in ipairs(workspace:GetChildren()) do
                        if string.find(o.Name, "Fruit") and o:FindFirstChild("Handle") then
                            o.Handle.CFrame = hrp.CFrame
                        end
                    end
                end
            end
        end)
    end
end)

-- =====================================================================
--  VÒNG LẶP: ESP
-- =====================================================================

local function UpdateESP(obj, text, color)
    local bg = obj:FindFirstChild("QESP")
    if not bg then
        bg = Instance.new("BillboardGui", obj)
        bg.Name = "QESP"
        bg.Size = UDim2.new(0, 170, 0, 26)
        bg.AlwaysOnTop = true
        local t = Instance.new("TextLabel", bg)
        t.Name = "Lbl"
        t.Size = UDim2.new(1, 0, 1, 0)
        t.BackgroundTransparency = 1
        t.TextColor3 = color
        t.TextStrokeTransparency = 0
        t.Font = Enum.Font.GothamBold
        t.TextSize = 11
    end
    bg.Lbl.Text = text
end

task.spawn(function()
    while task.wait(0.7) do
        pcall(function()
            local hrp = getHRP()

            for _, o in ipairs(workspace:GetChildren()) do
                if string.find(o.Name, "Fruit") and o:FindFirstChild("Handle") then
                    if Q.ESPFruit then
                        local d = hrp and math.floor((o.Handle.Position - hrp.Position).Magnitude) or 0
                        UpdateESP(o.Handle, string.format("🍎 %s [%dm]", o.Name, d), Color3.fromRGB(255, 85, 85))
                    elseif o.Handle:FindFirstChild("QESP") then
                        o.Handle.QESP:Destroy()
                    end
                end
            end

            for _, p in ipairs(Players:GetPlayers()) do
                local ch = p.Character
                local head = ch and ch:FindFirstChild("Head")
                if p ~= LP and head then
                    if Q.ESPPlr then
                        local d = hrp and math.floor((head.Position - hrp.Position).Magnitude) or 0
                        UpdateESP(head, string.format("👤 %s [%dm]", p.Name, d), Color3.fromRGB(255, 225, 65))
                    elseif head:FindFirstChild("QESP") then
                        head.QESP:Destroy()
                    end
                end
            end

            local enemies = workspace:FindFirstChild("Enemies")
            if enemies then
                for _, e in ipairs(enemies:GetChildren()) do
                    local head = e:FindFirstChild("Head")
                    local hum = e:FindFirstChildOfClass("Humanoid")
                    if head and hum then
                        local isBoss = hum.MaxHealth >= 15000
                        local showBoss = Q.ESPBoss and isBoss
                        local showMob = Q.ESPMob and not isBoss and hum.Health > 0
                        if showBoss or showMob then
                            local d = hrp and math.floor((head.Position - hrp.Position).Magnitude) or 0
                            local pct = math.floor((hum.Health / math.max(1, hum.MaxHealth)) * 100)
                            if isBoss then
                                UpdateESP(head, string.format("👑 %s [%dm] %d%%", e.Name, d, pct), Color3.fromRGB(255, 50, 220))
                            else
                                UpdateESP(head, string.format("👹 %s [%dm] %d%%", e.Name, d, pct), Color3.fromRGB(255, 140, 60))
                            end
                        elseif head:FindFirstChild("QESP") then
                            head.QESP:Destroy()
                        end
                    end
                end
            end

            for _, o in ipairs(GetChests()) do
                if Q.ESPChest then
                    local d = hrp and math.floor((o.Position - hrp.Position).Magnitude) or 0
                    UpdateESP(o, string.format("💰 Rương [%dm]", d), Color3.fromRGB(70, 255, 140))
                elseif o:FindFirstChild("QESP") then
                    o.QESP:Destroy()
                end
            end

            local map = workspace:FindFirstChild("Map")
            if map then
                for _, isl in ipairs(map:GetChildren()) do
                    if string.find(isl.Name, "MysticIsland") or string.find(isl.Name, "KitsuneIsland") then
                        local part = isl:FindFirstChildWhichIsA("BasePart", true)
                        if part then
                            if Q.ESPIsland then
                                local d = hrp and math.floor((part.Position - hrp.Position).Magnitude) or 0
                                UpdateESP(part, string.format("🏝️ %s [%dm]", isl.Name, d), Color3.fromRGB(0, 225, 255))
                            elseif part:FindFirstChild("QESP") then
                                part.QESP:Destroy()
                            end
                        end
                    end
                end
            end

            if Q.ESPEvent then
                for _, isl in ipairs(GetEventIslands()) do
                    local d = hrp and math.floor((isl.Pos - hrp.Position).Magnitude) or 0
                    UpdateESP(isl.Part, string.format("🎉 %s [%dm]", isl.Name, d), Color3.fromRGB(255, 105, 180))
                end
            end
        end)
    end
end)

-- =====================================================================
--  AIMBOT / AUTO DODGE
-- =====================================================================

Run.RenderStepped:Connect(function()
    pcall(function()
        local hrp = getHRP()
        if not hrp then return end
        if Q.Aimbot then
            local target, minDist = nil, 400
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= LP and p.Character then
                    local thrp = p.Character:FindFirstChild("HumanoidRootPart")
                    local thum = p.Character:FindFirstChildOfClass("Humanoid")
                    if thrp and thum and thum.Health > 0 then
                        local d = (thrp.Position - hrp.Position).Magnitude
                        if d < minDist then minDist, target = d, thrp end
                    end
                end
            end
            if target then
                workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position, target.Position)
            end
        end
        if Q.AutoDodge then
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= LP and p.Character then
                    local thrp = p.Character:FindFirstChild("HumanoidRootPart")
                    if thrp and (thrp.Position - hrp.Position).Magnitude < 18 then
                        hrp.CFrame = hrp.CFrame + Vector3.new(0, 25, 0)
                    end
                end
            end
        end
    end)
end)

-- =====================================================================
--  PHÍM TẮT
-- =====================================================================

UIS.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        Main.Visible = not Main.Visible
    end
end)

Notify("QUÂNDZ HUB V7.0 đã sẵn sàng")
