-- =====================================================================
--  QUÂNDZ HUB | BLOX FRUITS V10.0
--  - Trang Chiến Đấu: Kill Aura Tay / Kiếm / Trái / Súng, Auto Aim
--  - Súng: Auto M1 (Dragonstorm bắn nhanh) + Auto chiêu Z/X
--  - Combat 5 lớp: CombatFramework + Tool:Activate + Remote + ảo click + phím chiêu
--    (mỗi cách bọc pcall riêng, không còn chết cả cụm khi 1 cách lỗi)
--  - Tự kiểm tra damage: footer báo "Đánh: OK" hay "đang thử..."
--  - Bay bằng CFrame step (ổn định sau update, không bị physics kéo lại)
-- =====================================================================

repeat task.wait() until game:IsLoaded()

local Players   = game:GetService("Players")
local RS        = game:GetService("ReplicatedStorage")
local Run       = game:GetService("RunService")
local VU        = game:GetService("VirtualUser")
local UIS       = game:GetService("UserInputService")
local TS        = game:GetService("TweenService")
local TP        = game:GetService("TeleportService")
local Http      = game:GetService("HttpService")

local LP = Players.LocalPlayer
while not LP do task.wait() LP = Players.LocalPlayer end

-- =====================================================================
--  DỌN BẢN CŨ (nếu bản V7 còn chạy chung thì tắt hết toggle của nó)
-- =====================================================================

local oldQ = getgenv and getgenv().Q
if type(oldQ) == "table" and oldQ.FarmLv ~= nil then
    pcall(function()
        for k, v in pairs(oldQ) do
            if type(v) == "boolean" then oldQ[k] = false end
        end
        oldQ.ManualFlyTarget = nil
    end)
end
pcall(function()
    local pg = LP:FindFirstChild("PlayerGui")
    if pg then
        for _, g in ipairs(pg:GetChildren()) do
            if g.Name == "QuandzHubV10" or g.Name == "QuandzHubV9" or g.Name == "QuandzHubV8" or g.Name == "QuandzHubV7" or g.Name == "QuandzHubV6" then g:Destroy() end
        end
    end
end)

-- =====================================================================
--  CẤU HÌNH
-- =====================================================================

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
    WeaponType = "Tự động",
    AttackOn = true,
    FastAtk = true,
    AtkDelay = 0.04,
    AutoAim = true,
    AutoGun = true,
    Bring = false,
    Haki = true,
    Ken = false,
    SafeMode = false,
    FlySpeed = 320,
    KillAuraRange = 80,
    AutoSkill = true,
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
    -- Combat method switches
    UseCombat = true,
    UseRemote = true,
    UseClick = true,
}
if getgenv then getgenv().Q = Q end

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

local function getHum()
    local c = LP.Character
    return c and c:FindFirstChildOfClass("Humanoid")
end

local function GetQuestData()
    local lv = 1
    pcall(function() lv = LP.Data.Level.Value end)
    local questTable = Quests[game.PlaceId]
    if not questTable then
        if lv < 700 then questTable = Quests[2753915549]
        elseif lv < 1500 then questTable = Quests[4442272183]
        else questTable = Quests[7449423635] end
    end
    if not questTable then return nil end
    for _, q in ipairs(questTable) do
        if lv <= q[1] then return q[2], q[3], q[4], q[5], q[6] end
    end
    return nil
end

local function CleanMobName(rawName)
    local s = string.lower(rawName)
    s = s:gsub("%b[]", "")
    s = s:gsub("^%s+", ""):gsub("%s+$", "")
    return s
end

local WEAPON_TYPES = { "Tự động", "Melee", "Sword", "Blox Fruit", "Gun" }

local function WantedTypes()
    local wt = Q.WeaponType or "Tự động"
    if wt == "Tự động" then
        return { Q.Wep or "Melee", "Melee", "Sword", "Gun", "Blox Fruit" }
    elseif wt == "Sword" then
        return { "Sword", "Melee" }
    elseif wt == "Gun" then
        return { "Gun" }
    elseif wt == "Blox Fruit" then
        return { "Blox Fruit" }
    end
    return { wt }
end

local function CurrentToolType(tool)
    if not tool then return nil end
    local tt = tool.ToolTip
    if not tt or tt == "" then return "Melee" end
    return tt
end

local function AttackRangeFor(tool)
    local t = CurrentToolType(tool)
    if t == "Gun" then return 55 end
    if t == "Blox Fruit" then return 40 end
    return 14
end

local function EquipWeapon(force)
    local c = LP.Character
    if not c then return nil end
    local hum = c:FindFirstChildOfClass("Humanoid")
    if not hum then return nil end
    local cur = c:FindFirstChildOfClass("Tool")
    local want = WantedTypes()
    if cur and not force then
        for _, w in ipairs(want) do
            if CurrentToolType(cur) == w then return cur end
        end
    end
    local list = LP:FindFirstChild("Backpack")
    if not list then return cur end
    for _, w in ipairs(want) do
        for _, t in ipairs(list:GetChildren()) do
            if t:IsA("Tool") and CurrentToolType(t) == w then
                pcall(function() hum:EquipTool(t) end)
                return t
            end
        end
    end
    return c:FindFirstChildOfClass("Tool")
end

local function EquippedTool()
    local c = LP.Character
    return c and c:FindFirstChildOfClass("Tool")
end

-- =====================================================================
--  BAY (CFrame step - không bị physics kéo lại)
-- =====================================================================

local FlyGoal = nil

local function StopFly()
    FlyGoal = nil
    Q.ManualFlyTarget = nil
end

local function SetFlyGoal(cf)
    if not cf then StopFly() return end
    FlyGoal = cf
end

Run.RenderStepped:Connect(function(dt)
    pcall(function()
        local hrp = getHRP()
        if not hrp then return end
        local bv = hrp:FindFirstChild("QFlyBV")
        if bv then bv:Destroy() end

        local goal = FlyGoal or Q.ManualFlyTarget
        if not goal then return end

        local cur = hrp.Position
        local target = goal.Position
        local dir = target - cur
        local dist = dir.Magnitude
        if dist <= 4 then
            if FlyGoal then FlyGoal = nil end
            if Q.ManualFlyTarget == goal then Q.ManualFlyTarget = nil end
            return
        end
        local spd = math.clamp(Q.FlySpeed or 320, 60, 900)
        local stepDist = math.min(dist, spd * math.max(dt, 0.001))
        local newPos = cur + dir.Unit * stepDist
        if dist <= 2.5 then
            hrp.CFrame = CFrame.new(target)
        else
            hrp.CFrame = CFrame.new(newPos, target)
        end
        hrp.Velocity = Vector3.new(0, 0, 0)
    end)
end)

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

-- =====================================================================
--  TÌM QUÁI (quét cache - không phụ thuộc tên folder)
-- =====================================================================

local MobCache = { t = 0, list = {} }

local function BuildMobCache()
    local list, seen = {}, {}
    local chars = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p.Character then chars[p.Character] = true end
    end

    local function tryAdd(m)
        if seen[m] then return end
        seen[m] = true
        if chars[m] then return end
        local hum = m:FindFirstChildOfClass("Humanoid")
        local hrp = m:FindFirstChild("HumanoidRootPart")
        if hum and hrp and hum.Health > 0 then
            local nm = string.lower(m.Name)
            if not string.find(nm, "npc", 1, true) then
                table.insert(list, { model = m, hum = hum, hrp = hrp })
            end
        end
    end

    local enemies = workspace:FindFirstChild("Enemies")
    if enemies then
        for _, c in ipairs(enemies:GetChildren()) do
            if c:IsA("Model") then tryAdd(c) end
        end
    end

    if #list == 0 then
        -- quét dự phòng: model có Humanoid (tối đa 3 tầng dưới Workspace)
        for _, a in ipairs(workspace:GetChildren()) do
            if a:IsA("Model") then
                tryAdd(a)
                for _, b in ipairs(a:GetChildren()) do
                    if b:IsA("Model") then
                        tryAdd(b)
                        for _, c in ipairs(b:GetChildren()) do
                            if c:IsA("Model") then tryAdd(c) end
                        end
                    end
                end
            elseif a:IsA("Folder") then
                local an = string.lower(a.Name)
                if not string.find(an, "effect", 1, true) and not string.find(an, "debris", 1, true) then
                    for _, b in ipairs(a:GetChildren()) do
                        if b:IsA("Model") then
                            tryAdd(b)
                            for _, c in ipairs(b:GetChildren()) do
                                if c:IsA("Model") then tryAdd(c) end
                            end
                        end
                    end
                end
            end
        end
    end

    MobCache.list = list
    MobCache.t = os.clock()
end

local function GetMobList(force)
    if force or os.clock() - MobCache.t > 1.2 then
        pcall(BuildMobCache)
    end
    return MobCache.list
end

-- proxy để mọi chỗ cũ gọi enemies:GetChildren() vẫn chạy như folder thật
local MobProxy = {
    GetChildren = function()
        local out = {}
        for _, m in ipairs(GetMobList()) do
            table.insert(out, m.model)
        end
        return out
    end,
}

local function GetEnemyFolder()
    pcall(GetMobList)
    return MobProxy
end

local function NearestEnemy(originPos, maxDist, filter)
    local best, bd = nil, maxDist or math.huge
    for _, m in ipairs(GetMobList()) do
        local hum, ehrp = m.hum, m.hrp
        if hum.Parent and ehrp.Parent and hum.Health > 0 then
            local ok = true
            if filter then
                local good, res = pcall(filter, m.model, hum)
                ok = good and res
            end
            if ok then
                local d = (ehrp.Position - originPos).Magnitude
                if d < bd then bd, best = d, m.model end
            end
        end
    end
    return best, bd
end

local function BringMobs(mob, maxDist)
    local mhrp = mob:FindFirstChild("HumanoidRootPart")
    if not mhrp then return end
    local center = mhrp.CFrame
    for _, m in ipairs(GetMobList()) do
        local eh, ehrp = m.hum, m.hrp
        if eh.Parent and ehrp.Parent and eh.Health > 0 and (ehrp.Position - center.Position).Magnitude <= (maxDist or 250) then
            pcall(function()
                ehrp.CFrame = center
                eh.WalkSpeed = 0
            end)
        end
    end
end

-- =====================================================================
--  COMBAT (nhiều lớp, mỗi lớp pcall riêng)
-- =====================================================================

local Combat = { mod = nil, ctrl = nil, lastTry = 0 }
local RegAtk, RegHit
local RemoteScanAt = 0
local AtkState = { lastHitT = 0, lastObj = nil, lastHp = nil, hits = 0, tries = 0, method = "-" }

local function ViewSize()
    local cam = workspace.CurrentCamera
    return (cam and cam.ViewportSize) or Vector2.new(1280, 720)
end

local function ScanRemotes()
    if os.clock() - RemoteScanAt < 4 then return end
    RemoteScanAt = os.clock()
    RegAtk, RegHit = nil, nil
    pcall(function()
        local modules = RS:FindFirstChild("Modules")
        local net = modules and modules:FindFirstChild("Net")
        if net then
            RegAtk = net:FindFirstChild("RE/RegisterAttack") or net:FindFirstChild("RegisterAttack")
            RegHit = net:FindFirstChild("RE/RegisterHit") or net:FindFirstChild("RegisterHit")
        end
    end)
    if not RegHit then
        pcall(function()
            for _, d in ipairs(RS:GetDescendants()) do
                if d:IsA("RemoteEvent") then
                    local n = string.lower(d.Name)
                    if not RegHit and string.find(n, "registerhit", 1, true) then RegHit = d end
                    if not RegAtk and string.find(n, "registerattack", 1, true) then RegAtk = d end
                    if RegHit and RegAtk then break end
                end
            end
        end)
    end
end

local function GetController()
    if Combat.ctrl then return Combat.ctrl end
    if os.clock() - Combat.lastTry < 1 then return nil end
    Combat.lastTry = os.clock()

    local ok, mod = pcall(function()
        local ps = LP:FindFirstChild("PlayerScripts")
        local cf = ps and ps:FindFirstChild("CombatFramework")
        if not cf then cf = RS:FindFirstChild("CombatFramework", true) end
        if not cf then return nil end
        return require(cf)
    end)
    if ok and mod and type(mod) == "table" then
        Combat.mod = mod
        local c = mod.activeController
        if not c then
            for _, k in ipairs({ "Controller", "controller", "ActiveController" }) do
                if mod[k] then c = mod[k] break end
            end
        end
        if not c then
            pcall(function()
                if debug and debug.getupvalues then
                    local okU, ups = pcall(debug.getupvalues, mod)
                    if okU and type(ups) == "table" then
                        for _, v in pairs(ups) do
                            if type(v) == "table" and v.activeController then c = v.activeController break end
                        end
                    end
                end
            end)
        end
        Combat.ctrl = c
    end
    return Combat.ctrl
end

local function BoostController(ctrl)
    if not ctrl then return end
    pcall(function()
        for k, v in pairs(ctrl) do
            if type(v) == "number" then
                local n = string.lower(tostring(k))
                if string.find(n, "hitbox", 1, true) or string.find(n, "magnitude", 1, true) then
                    if v < 70 then ctrl[k] = 70 end
                elseif string.find(n, "cd", 1, true) or string.find(n, "cooldown", 1, true)
                    or string.find(n, "nextattack", 1, true) or string.find(n, "attacktime", 1, true) then
                    ctrl[k] = 0
                end
            end
        end
    end)
end

local function GetTargets(center, radius)
    local out = {}
    local enemies = GetEnemyFolder()
    if not enemies then return out end
    for _, e in ipairs(enemies:GetChildren()) do
        local hrp = e:FindFirstChild("HumanoidRootPart")
        local hum = e:FindFirstChildOfClass("Humanoid")
        if hrp and hum and hum.Health > 0 and (hrp.Position - center).Magnitude <= radius then
            table.insert(out, hrp)
        end
    end
    return out
end

local function AnyCombatActive()
    return Q.FarmLv or Q.FarmNear or Q.FarmBoss or Q.FarmElite or Q.FarmFactory
        or Q.FarmCakePrince or Q.Mastery or Q.AutoRaid or Q.AutoSeaBeast
        or Q.EventFarm or Q.EventBoss or Q.KillAura
end

local Win   -- khai báo trước, phần giao diện sẽ gán sau

local function AvoidWin(pt)
    if not Win or not Win.Visible then return pt end
    local abs, sz = Win.AbsolutePosition, Win.AbsoluteSize
    if pt.X >= abs.X - 4 and pt.X <= abs.X + sz.X + 4 and pt.Y >= abs.Y - 4 and pt.Y <= abs.Y + sz.Y + 4 then
        local vp = ViewSize()
        local rightSpace = vp.X - (abs.X + sz.X)
        if rightSpace > 60 then
            return Vector2.new(abs.X + sz.X + rightSpace * 0.5, vp.Y * 0.55)
        elseif abs.X > 60 then
            return Vector2.new(abs.X * 0.5, vp.Y * 0.55)
        end
        return Vector2.new(vp.X * 0.5, math.max(8, abs.Y * 0.5))
    end
    return pt
end

local function SafeClickPoint()
    local vp = ViewSize()
    return AvoidWin(Vector2.new(vp.X * 0.5, vp.Y * 0.5))
end

local LastSkillAt = {}

local function PressKey(keyCode)
    pcall(function()
        local VIM = game:GetService("VirtualInputManager")
        VIM:SendKeyEvent(true, keyCode, false, game)
        task.wait(0.03)
        VIM:SendKeyEvent(false, keyCode, false, game)
    end)
end

local function DoAttack()
    local char = LP.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not char or not hrp then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then return end

    local tool = EquipWeapon() or char:FindFirstChildOfClass("Tool")
    local ttype = CurrentToolType(tool)
    local killR = math.max(60, Q.KillAuraRange or 80)
    local reach = (ttype == "Gun" and 90) or (ttype == "Blox Fruit" and 60) or 40
    if Q.KillAura then reach = math.max(reach, killR) end

    local mob, md = NearestEnemy(hrp.Position, reach)
    local mhrp = mob and mob:FindFirstChild("HumanoidRootPart")

    if mhrp then
        -- quay mặt vào quái
        pcall(function()
            hrp.CFrame = CFrame.new(hrp.Position, Vector3.new(mhrp.Position.X, hrp.Position.Y, mhrp.Position.Z))
        end)
        -- súng / trái thì ngắm camera vào quái
        if ttype == "Gun" or ttype == "Blox Fruit" then
            pcall(function()
                local cam = workspace.CurrentCamera
                if cam then cam.CFrame = CFrame.new(cam.CFrame.Position, mhrp.Position) end
            end)
        end
    end

    AtkState.tries = AtkState.tries + 1
    local used = {}

    -- Lớp 1: CombatFramework
    if Q.UseCombat then
        local ok1 = pcall(function()
            local ctrl = GetController()
            if not ctrl then return end
            BoostController(ctrl)
            if type(ctrl.increment) == "number" then ctrl.increment = 3 end
            ctrl.timeToNextAttack = 0
            if type(ctrl.attack) == "function" then ctrl:attack() end
        end)
        if ok1 then table.insert(used, "CF") end
    end

    -- Lớp 2: bật M1 thật của game (tay / kiếm / súng / trái)
    if tool and (ttype ~= "Gun" or mhrp) then
        local ok2 = pcall(function()
            tool:Activate()
            if ttype == "Gun" and Q.AutoGun then
                -- Auto M1 cho súng (Dragonstorm): bắn thêm 1 nhịp trong cùng tick
                tool:Activate()
            end
        end)
        if ok2 then table.insert(used, "Tool") end
    end

    -- Lớp 3: Remote RegisterHit - đánh nhiều mục tiêu cùng lúc (kill aura)
    if Q.UseRemote then
        pcall(function()
            if not RegHit or not RegAtk then ScanRemotes() end
            if RegHit and RegAtk then
                local radius = killR
                local targets = GetTargets(hrp.Position, radius)
                if #targets > 0 then
                    pcall(function() RegAtk:FireServer(0) end)
                    pcall(function() RegHit:FireServer(targets[1], targets) end)
                    table.insert(used, "RE")
                end
            end
        end)
    end

    -- Lớp 4: ảo click vào mục tiêu
    if Q.UseClick and mhrp then
        pcall(function()
            local cam = workspace.CurrentCamera
            local pt = SafeClickPoint()
            if cam and mhrp then
                local v, on = cam:WorldToViewportPoint(mhrp.Position)
                if on and v.Z > 0 then pt = AvoidWin(Vector2.new(v.X, v.Y)) end
            end
            VU:CaptureController()
            VU:ClickButton1(pt)
            table.insert(used, "VU")
        end)
    end

    -- Lớp 5: tự bắn chiêu Z/X (Dragonstorm: Z Draconic Cascade, X Infernal Comet)
    if Q.AutoSkill and mhrp and md and md <= math.max(70, killR) then
        local now = os.clock()
        local skills = { { "Z", Enum.KeyCode.Z, 2.2 }, { "X", Enum.KeyCode.X, 4 } }
        for _, s in ipairs(skills) do
            if now - (LastSkillAt[s[1]] or 0) > s[3] then
                LastSkillAt[s[1]] = now
                PressKey(s[2])
                table.insert(used, "K" .. s[1])
            end
        end
    end

    if #used > 0 then
        AtkState.method = table.concat(used, "+")
    end
end

-- Tự ngắm mục tiêu + giảm cooldown súng (Dragonstorm Auto M1)
local GunTuneAt = 0
local GunCDCache = { at = 0, list = {} }
local function TuneGunCooldown()
    if os.clock() - GunTuneAt < 2.5 then return end
    GunTuneAt = os.clock()
    if type(getgc) ~= "function" then return end
    pcall(function()
        -- chỉ quét lại danh sách mỗi 12 giây (tránh đơ máy), sau đó chỉ bóp số về 0
        if os.clock() - GunCDCache.at > 12 or #GunCDCache.list == 0 then
            GunCDCache.at = os.clock()
            local list = {}
            for _, v in ipairs(getgc(true)) do
                if type(v) == "table" then
                    for k, val in pairs(v) do
                        if type(val) == "number" and val > 0 and val <= 3 then
                            local kn = string.lower(tostring(k))
                            if kn == "cooldown" or kn == "firerate" or kn == "firecooldown"
                                or kn == "reloadtime" or kn == "reloadcooldown"
                                or kn == "shootcooldown" or kn == "attackcooldown" then
                                table.insert(list, { t = v, k = k })
                                break
                            end
                        end
                    end
                end
            end
            GunCDCache.list = list
        end
        for _, h in ipairs(GunCDCache.list) do
            pcall(function()
                if type(h.t[h.k]) == "number" then h.t[h.k] = 0 end
            end)
        end
    end)
end

-- vòng bóp cooldown súng chạy riêng, mượt (không nằm trong khung hình)
task.spawn(function()
    while true do
        task.wait(0.8)
        if Q.AutoGun then
            pcall(function()
                local tool = EquippedTool()
                if tool and CurrentToolType(tool) == "Gun" then
                    local hrp = getHRP()
                    if hrp and NearestEnemy(hrp.Position, math.max(120, Q.KillAuraRange or 80)) then
                        TuneGunCooldown()
                    end
                end
            end)
        end
    end
end)

pcall(function()
    Run:BindToRenderStep("QAutoAim", Enum.RenderPriority.Camera.Value + 1, function()
        if not (Q.AutoAim or Q.AutoGun or Q.AutoSkill) then return end
        if not (AnyCombatActive() or Q.KillAura) then return end
        pcall(function()
            local hrp = getHRP()
            if not hrp then return end
            local mob = NearestEnemy(hrp.Position, math.max(120, Q.KillAuraRange or 80))
            local mhrp = mob and mob:FindFirstChild("HumanoidRootPart")
            if not mhrp then return end
            local cam = workspace.CurrentCamera
            if cam then cam.CFrame = CFrame.new(cam.CFrame.Position, mhrp.Position) end
            if Q.AutoAim then
                hrp.CFrame = CFrame.new(hrp.Position, Vector3.new(mhrp.Position.X, mhrp.Position.Y, mhrp.Position.Z))
            end
        end)
    end)
end)

local function TrackDamage()
    local hrp = getHRP()
    if not hrp then return end
    local enemies = GetEnemyFolder()
    if not enemies then return end
    local best, bd, bhp = nil, 120, nil
    for _, e in ipairs(enemies:GetChildren()) do
        local ehrp = e:FindFirstChild("HumanoidRootPart")
        local hum = e:FindFirstChildOfClass("Humanoid")
        if ehrp and hum and hum.Health > 0 then
            local d = (ehrp.Position - hrp.Position).Magnitude
            if d < bd then bd, best, bhp = d, e, hum.Health end
        end
    end
    if best then
        if AtkState.lastObj == best and AtkState.lastHp and bhp < AtkState.lastHp - 0.5 then
            AtkState.lastHitT = os.clock()
            AtkState.hits = AtkState.hits + 1
        end
        AtkState.lastObj, AtkState.lastHp = best, bhp
    end
end

task.spawn(function()
    while true do
        task.wait(0.02)
        local delay = math.clamp(tonumber(Q.AtkDelay) or (Q.FastAtk and 0.04 or 0.12), 0.02, 0.5)
        if not Q.FastAtk then delay = math.max(delay, 0.12) end
        local nowT = os.clock()
        if nowT - (AtkState.lastTick or 0) >= delay then
            AtkState.lastTick = nowT
            local hrp = getHRP()
            local reach = math.max(60, (Q.KillAura and (Q.KillAuraRange or 80)) or 60)
            local near = hrp and NearestEnemy(hrp.Position, reach)
            if (Q.AttackOn or Q.KillAura) and (AnyCombatActive() or near) then
                pcall(DoAttack)
                pcall(TrackDamage)
            end
        end
    end
end)

-- Kill Aura remote chạy riêng, đánh mọi quái trong bán kính (kể cả khi tắt Auto Attack)
task.spawn(function()
    while true do
        task.wait(0.09)
        if Q.KillAura then
            local hrp = getHRP()
            if hrp then
                if not RegHit or not RegAtk then ScanRemotes() end
                if RegHit and RegAtk then
                    local targets = GetTargets(hrp.Position, Q.KillAuraRange or 80)
                    if #targets > 0 then
                        pcall(function() RegAtk:FireServer(0) end)
                        pcall(function() RegHit:FireServer(targets[1], targets) end)
                    end
                end
            end
        end
    end
end)

-- =====================================================================
--  GIAO DIỆN
-- =====================================================================

local COL = {
    bg     = Color3.fromRGB(9, 11, 16),
    panel  = Color3.fromRGB(15, 17, 23),
    card   = Color3.fromRGB(21, 24, 31),
    card2  = Color3.fromRGB(27, 31, 40),
    line   = Color3.fromRGB(38, 42, 54),
    gold   = Color3.fromRGB(226, 190, 92),
    goldD  = Color3.fromRGB(150, 126, 62),
    text   = Color3.fromRGB(240, 242, 246),
    dim    = Color3.fromRGB(146, 152, 166),
    red    = Color3.fromRGB(210, 70, 70),
    green  = Color3.fromRGB(74, 200, 130),
}

local SG = Instance.new("ScreenGui")
SG.Name = "QuandzHubV10"
SG.ResetOnSpawn = false
SG.IgnoreGuiInset = true
SG.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
SG.DisplayOrder = 999
local okSG = pcall(function() SG.Parent = LP:WaitForChild("PlayerGui", 5) end)
if not okSG or not SG.Parent then SG.Parent = game:GetService("CoreGui") end

local function mk(cls, props, parent)
    local o = Instance.new(cls)
    if props then
        for k, v in pairs(props) do
            o[k] = v
        end
    end
    if parent then o.Parent = parent end
    return o
end

local function corner(o, r)
    local c = Instance.new("UICorner", o)
    c.CornerRadius = UDim.new(0, r or 6)
    return c
end

-- ---------- Cửa sổ chính ----------

Win = mk("Frame", {
    Name = "Win",
    BackgroundColor3 = COL.panel,
    BackgroundTransparency = 0.04,
    BorderSizePixel = 0,
}, SG)
corner(Win, 10)
local WinStroke = mk("UIStroke", { Color = COL.gold, Thickness = 1, Transparency = 0.55 }, Win)

local WANT_W, WANT_H = 640, 420
local function ApplySize(keepPos)
    local vp = ViewSize()
    local w = math.min(WANT_W, math.max(360, vp.X - 20))
    local h = math.min(WANT_H, math.max(240, vp.Y - 20))
    Win.Size = UDim2.fromOffset(w, h)
    if not keepPos then
        Win.Position = UDim2.new(0.5, -w / 2, 0.5, -h / 2)
    end
end
ApplySize()

-- ---------- Header ----------

local Header = mk("Frame", {
    Size = UDim2.new(1, 0, 0, 32),
    BackgroundTransparency = 1,
}, Win)

-- kéo cửa sổ bằng header
do
    local dragging, dragStart, startPos
    Header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            if dragging then return end
            dragging = true
            dragStart = input.Position
            startPos = Win.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local d = input.Position - dragStart
            Win.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
        end
    end)
end

local TitleLbl = mk("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 14, 0, 0),
    Size = UDim2.new(0, 200, 1, 0),
    Font = Enum.Font.GothamBlack,
    TextSize = 15,
    TextColor3 = COL.gold,
    TextXAlignment = Enum.TextXAlignment.Left,
    Text = "QUÂNDZ HUB",
}, Header)

local VerLbl = mk("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 132, 0, 0),
    Size = UDim2.new(0, 90, 1, 0),
    Font = Enum.Font.Gotham,
    TextSize = 11,
    TextColor3 = COL.dim,
    TextXAlignment = Enum.TextXAlignment.Left,
    Text = "v10.0",
}, Header)

local InfoLbl = mk("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(1, -320, 0, 0),
    Size = UDim2.new(0, 260, 1, 0),
    Font = Enum.Font.Gotham,
    TextSize = 11,
    TextColor3 = COL.dim,
    TextXAlignment = Enum.TextXAlignment.Right,
    Text = "",
}, Header)

local CloseBtn = mk("TextButton", {
    Position = UDim2.new(1, -30, 0.5, -11),
    Size = UDim2.fromOffset(22, 22),
    BackgroundColor3 = COL.red,
    Text = "✕",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Font = Enum.Font.GothamBold,
    TextSize = 12,
    AutoButtonColor = false,
}, Header)
corner(CloseBtn, 6)
CloseBtn.MouseButton1Click:Connect(function()
    pcall(function() SG:Destroy() end)
end)

-- ---------- Sidebar ----------

local Side = mk("Frame", {
    Position = UDim2.new(0, 8, 0, 38),
    Size = UDim2.new(0, 156, 1, -62),
    BackgroundColor3 = COL.bg,
    BackgroundTransparency = 0.25,
    BorderSizePixel = 0,
}, Win)
corner(Side, 8)

local SearchBox = mk("TextBox", {
    Position = UDim2.new(0, 6, 0, 6),
    Size = UDim2.new(1, -12, 0, 26),
    BackgroundColor3 = COL.card,
    BorderSizePixel = 0,
    Font = Enum.Font.Gotham,
    TextSize = 11,
    TextColor3 = COL.text,
    PlaceholderText = "🔍 Tìm mục hoặc chức năng...",
    PlaceholderColor3 = COL.dim,
    Text = "",
    ClearTextOnFocus = false,
}, Side)
corner(SearchBox, 6)

local SideList = mk("ScrollingFrame", {
    Position = UDim2.new(0, 6, 0, 38),
    Size = UDim2.new(1, -12, 1, -44),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ScrollingDirection = Enum.ScrollingDirection.Y,
    ScrollBarThickness = 0,
}, Side)
local SideLayout = mk("UIListLayout", { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder }, SideList)

-- ---------- Nội dung phải ----------

local Right = mk("Frame", {
    Position = UDim2.new(0, 172, 0, 38),
    Size = UDim2.new(1, -180, 1, -62),
    BackgroundTransparency = 1,
}, Win)

local PageTitle = mk("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 2, 0, 0),
    Size = UDim2.new(1, -8, 0, 20),
    Font = Enum.Font.GothamBold,
    TextSize = 14,
    TextColor3 = COL.text,
    TextXAlignment = Enum.TextXAlignment.Left,
    Text = "",
}, Right)

local PageHost = mk("Frame", {
    Position = UDim2.new(0, 0, 0, 24),
    Size = UDim2.new(1, 0, 1, -24),
    BackgroundTransparency = 1,
}, Right)

-- ---------- Footer ----------

local Footer = mk("TextLabel", {
    Position = UDim2.new(0, 14, 1, -24),
    Size = UDim2.new(1, -28, 0, 18),
    BackgroundTransparency = 1,
    Font = Enum.Font.Gotham,
    TextSize = 11,
    TextColor3 = COL.dim,
    TextXAlignment = Enum.TextXAlignment.Left,
    Text = "",
}, Win)

-- ---------- Toast ----------

local Toast = mk("Frame", {
    Position = UDim2.new(0.5, -170, 1, -56),
    Size = UDim2.fromOffset(340, 32),
    BackgroundColor3 = COL.panel,
    BackgroundTransparency = 0.05,
    BorderSizePixel = 0,
    Visible = false,
}, SG)
corner(Toast, 8)
local ToastStroke = mk("UIStroke", { Color = COL.gold, Thickness = 1, Transparency = 0.4 }, Toast)
local ToastLbl = mk("TextLabel", {
    Size = UDim2.new(1, -16, 1, 0),
    Position = UDim2.new(0, 8, 0, 0),
    BackgroundTransparency = 1,
    Font = Enum.Font.GothamBold,
    TextSize = 12,
    TextColor3 = COL.text,
    Text = "",
}, Toast)

local ToastQueue, ToastBusy = {}, false
local function Notify(msg)
    table.insert(ToastQueue, tostring(msg))
    if ToastBusy then return end
    ToastBusy = true
    task.spawn(function()
        while #ToastQueue > 0 do
            local m = table.remove(ToastQueue, 1)
            ToastLbl.Text = m
            Toast.Visible = true
            task.wait(2)
        end
        Toast.Visible = false
        ToastBusy = false
    end)
end

-- ---------- Quản lý trang ----------

local Pages = {}
local Tabs = {}
local ToggleKeys = {}
local AllRows = {}
local RefreshFns = {}
local CurrentPageName = nil
local SideButtons = {}

local function NewPage(name, icon)
    local sf = mk("ScrollingFrame", {
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.new(0, 0, 0, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        ScrollBarThickness = 2,
        ScrollBarImageColor3 = COL.gold,
        Visible = false,
    }, PageHost)
    mk("UIListLayout", { Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder }, sf)
    mk("UIPadding", { PaddingRight = UDim.new(0, 6), PaddingBottom = UDim.new(0, 10) }, sf)
    Pages[name] = sf

    -- tab ở sidebar
    local btn = mk("TextButton", {
        Size = UDim2.new(1, 0, 0, 28),
        BackgroundColor3 = COL.card,
        BackgroundTransparency = 0.25,
        BorderSizePixel = 0,
        Font = Enum.Font.Gotham,
        TextSize = 12,
        TextColor3 = COL.dim,
        TextXAlignment = Enum.TextXAlignment.Left,
        Text = "   " .. (icon or "") .. "  " .. name,
        AutoButtonColor = false,
    }, SideList)
    corner(btn, 5)
    local bar = mk("Frame", {
        Size = UDim2.new(0, 3, 1, -8),
        Position = UDim2.new(0, 0, 0, 4),
        BackgroundColor3 = COL.gold,
        BorderSizePixel = 0,
        Visible = false,
    }, btn)
    corner(bar, 2)

    Tabs[name] = { btn = btn, bar = bar }
    table.insert(SideButtons, name)

    btn.MouseButton1Click:Connect(function()
        ShowPage(name)
    end)
    return sf
end

function ShowPage(name)
    if not Pages[name] then return end
    CurrentPageName = name
    for n, p in pairs(Pages) do
        p.Visible = (n == name)
    end
    for n, t in pairs(Tabs) do
        local on = (n == name)
        t.bar.Visible = on
        t.btn.BackgroundColor3 = on and COL.card2 or COL.card
        t.btn.BackgroundTransparency = on and 0 or 0.35
        t.btn.TextColor3 = on and COL.text or COL.dim
    end
    PageTitle.Text = name
end

-- ---------- Row builders ----------

local function NewRow(page, h)
    local f = mk("Frame", {
        Size = UDim2.new(1, -2, 0, h),
        BackgroundColor3 = COL.card,
        BorderSizePixel = 0,
    }, page)
    corner(f, 6)
    table.insert(AllRows, { obj = f, page = page, title = "", desc = "" })
    return f, AllRows[#AllRows]
end

local function AddSection(page, text)
    local f = mk("Frame", {
        Size = UDim2.new(1, -2, 0, 26),
        BackgroundTransparency = 1,
    }, page)
    mk("TextLabel", {
        Size = UDim2.new(1, 0, 0, 20),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextColor3 = COL.gold,
        Text = text,
    }, f)
    mk("Frame", {
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, 21),
        Size = UDim2.fromOffset(90, 1),
        BackgroundColor3 = COL.gold,
        BackgroundTransparency = 0.35,
        BorderSizePixel = 0,
    }, f)
    table.insert(AllRows, { obj = f, page = page, title = text, desc = "" })
    return f
end

local function AddToggle(page, title, desc, key)
    local row, meta = NewRow(page, desc and 50 or 34)
    table.insert(ToggleKeys, key)
    meta.title = title
    meta.desc = desc or ""

    local t = mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 12, 0, desc and 5 or 0),
        Size = UDim2.new(1, -56, 0, desc and 16 or 34),
        Font = Enum.Font.GothamBold,
        TextSize = 13,
        TextColor3 = COL.text,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = desc and Enum.TextYAlignment.Top or Enum.TextYAlignment.Center,
        Text = title,
    }, row)

    if desc then
        mk("TextLabel", {
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 12, 0, 21),
            Size = UDim2.new(1, -56, 0, 24),
            Font = Enum.Font.Gotham,
            TextSize = 10,
            TextColor3 = COL.dim,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top,
            TextWrapped = true,
            Text = desc,
        }, row)
    end

    local box = mk("Frame", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -12, 0.5, 0),
        Size = UDim2.fromOffset(22, 22),
        BackgroundColor3 = COL.panel,
        BorderSizePixel = 0,
        ZIndex = 2,
    }, row)
    corner(box, 4)
    local st = mk("UIStroke", { Color = COL.goldD, Thickness = 1.5 }, box)
    local chk = mk("TextLabel", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 14,
        TextColor3 = Color3.fromRGB(20, 20, 20),
        Text = "✓",
        Visible = false,
    }, box)

    local function refresh()
        local on = Q[key] and true or false
        box.BackgroundColor3 = on and COL.gold or COL.panel
        st.Color = on and COL.gold or COL.goldD
        chk.Visible = on
        t.TextColor3 = on and COL.gold or COL.text
    end
    refresh()
    if not RefreshFns[key] then RefreshFns[key] = {} end
    table.insert(RefreshFns[key], refresh)

    local hit = mk("TextButton", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Text = "",
        ZIndex = 5,
    }, row)
    hit.MouseButton1Click:Connect(function()
        Q[key] = not Q[key]
        refresh()
    end)
    return row
end

local function AddSlider(page, title, key, min, max, step, suffix)
    local row, meta = NewRow(page, 44)
    meta.title = title

    mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 12, 0, 5),
        Size = UDim2.new(1, -80, 0, 16),
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextColor3 = COL.text,
        TextXAlignment = Enum.TextXAlignment.Left,
        Text = title,
    }, row)

    local val = mk("TextLabel", {
        AnchorPoint = Vector2.new(1, 0),
        BackgroundTransparency = 1,
        Position = UDim2.new(1, -12, 0, 5),
        Size = UDim2.fromOffset(80, 16),
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextColor3 = COL.gold,
        TextXAlignment = Enum.TextXAlignment.Right,
        Text = tostring(Q[key] or min) .. (suffix or ""),
    }, row)

    local track = mk("Frame", {
        Position = UDim2.new(0, 12, 0, 32),
        Size = UDim2.new(1, -24, 0, 5),
        BackgroundColor3 = COL.line,
        BorderSizePixel = 0,
        ZIndex = 1,
    }, row)
    corner(track, 3)
    local fill = mk("Frame", {
        Size = UDim2.new(0, 0, 1, 0),
        BackgroundColor3 = COL.gold,
        BorderSizePixel = 0,
        ZIndex = 2,
    }, track)
    corner(fill, 3)
    local knob = mk("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0, 0, 0.5, 0),
        Size = UDim2.fromOffset(12, 12),
        BackgroundColor3 = COL.gold,
        BorderSizePixel = 0,
        ZIndex = 3,
    }, track)
    corner(knob, 6)

    local function refresh()
        local v = tonumber(Q[key]) or min
        local rel = (v - min) / math.max(1, (max - min))
        rel = math.clamp(rel, 0, 1)
        fill.Size = UDim2.new(rel, 0, 1, 0)
        knob.Position = UDim2.new(rel, 0, 0.5, 0)
        if step < 1 then
            val.Text = string.format("%.2f", v) .. (suffix or "")
        else
            val.Text = tostring(math.floor(v)) .. (suffix or "")
        end
    end

    local function setFromX(x)
        local a = track.AbsolutePosition.X
        local w = math.max(1, track.AbsoluteSize.X)
        local rel = math.clamp((x - a) / w, 0, 1)
        local raw = min + (max - min) * rel
        local v = math.floor((raw - min) / step + 0.5) * step + min
        v = math.clamp(v, min, max)
        Q[key] = v
        refresh()
    end

    local hit = mk("TextButton", {
        Position = UDim2.new(0, 0, 0, 24),
        Size = UDim2.new(1, 0, 0, 20),
        BackgroundTransparency = 1,
        Text = "",
        ZIndex = 4,
    }, row)
    local dragging = false
    hit.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            setFromX(input.Position.X)
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            setFromX(input.Position.X)
        end
    end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)

    refresh()
    if not RefreshFns[key] then RefreshFns[key] = {} end
    table.insert(RefreshFns[key], refresh)
    return row
end

-- popup chọn nhiều đáp án
local Popup = nil
local function ClosePopup()
    if Popup then
        Popup:Destroy()
        Popup = nil
    end
end

local function OpenPopup(title, options, current, onPick)
    ClosePopup()
    local holder = mk("Frame", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        ZIndex = 60,
    }, SG)
    Popup = holder

    local bgBtn = mk("TextButton", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundColor3 = Color3.new(0, 0, 0),
        BackgroundTransparency = 0.45,
        Text = "",
        AutoButtonColor = false,
        ZIndex = 60,
    }, holder)
    bgBtn.MouseButton1Click:Connect(ClosePopup)

    local vp = ViewSize()
    local w = math.min(280, vp.X - 40)
    local h = math.min(360, vp.Y - 60)

    local box = mk("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.fromOffset(w, h),
        BackgroundColor3 = COL.panel,
        BorderSizePixel = 0,
        ZIndex = 61,
    }, holder)
    corner(box, 8)
    mk("UIStroke", { Color = COL.gold, Thickness = 1, Transparency = 0.4 }, box)

    mk("TextLabel", {
        Size = UDim2.new(1, -24, 0, 28),
        Position = UDim2.new(0, 12, 0, 4),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 13,
        TextColor3 = COL.gold,
        TextXAlignment = Enum.TextXAlignment.Left,
        Text = title,
        ZIndex = 62,
    }, box)

    local list = mk("ScrollingFrame", {
        Position = UDim2.new(0, 8, 0, 34),
        Size = UDim2.new(1, -16, 1, -42),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        ScrollBarThickness = 2,
        ZIndex = 62,
    }, box)
    mk("UIListLayout", { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder }, list)

    for _, opt in ipairs(options) do
        local sel = (opt == current)
        local b = mk("TextButton", {
            Size = UDim2.new(1, -4, 0, 28),
            BackgroundColor3 = sel and COL.card2 or COL.card,
            BorderSizePixel = 0,
            Font = Enum.Font.Gotham,
            TextSize = 12,
            TextColor3 = sel and COL.gold or COL.text,
            TextXAlignment = Enum.TextXAlignment.Left,
            Text = "   " .. tostring(opt) .. (sel and "   ✓" or ""),
            AutoButtonColor = false,
            ZIndex = 62,
        }, list)
        corner(b, 5)
        b.MouseButton1Click:Connect(function()
            onPick(opt)
            ClosePopup()
        end)
    end
end

local function AddSelect(page, title, key, options)
    local row, meta = NewRow(page, 34)
    meta.title = title

    mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 12, 0, 0),
        Size = UDim2.new(1, -140, 1, 0),
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextColor3 = COL.text,
        TextXAlignment = Enum.TextXAlignment.Left,
        Text = title,
    }, row)

    local val = mk("TextLabel", {
        AnchorPoint = Vector2.new(1, 0),
        BackgroundTransparency = 1,
        Position = UDim2.new(1, -30, 0, 0),
        Size = UDim2.fromOffset(120, 34),
        Font = Enum.Font.Gotham,
        TextSize = 12,
        TextColor3 = COL.gold,
        TextXAlignment = Enum.TextXAlignment.Right,
        Text = "   " .. tostring(Q[key] or "") .. "  ›",
    }, row)

    local function refresh()
        val.Text = "   " .. tostring(Q[key] or "") .. "  ›"
    end
    if not RefreshFns[key] then RefreshFns[key] = {} end
    table.insert(RefreshFns[key], refresh)

    local hit = mk("TextButton", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Text = "",
        ZIndex = 5,
    }, row)
    hit.MouseButton1Click:Connect(function()
        OpenPopup(title, options, Q[key], function(opt)
            Q[key] = opt
            refresh()
        end)
    end)
    return row
end

local function AddButton(page, title, desc, cb)
    local row, meta = NewRow(page, desc and 50 or 36)
    meta.title = title
    meta.desc = desc or ""

    mk("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 12, 0, desc and 5 or 0),
        Size = UDim2.new(1, -92, 0, desc and 16 or 36),
        Font = Enum.Font.GothamBold,
        TextSize = 13,
        TextColor3 = COL.text,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = desc and Enum.TextYAlignment.Top or Enum.TextYAlignment.Center,
        Text = title,
    }, row)

    if desc then
        mk("TextLabel", {
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 12, 0, 21),
            Size = UDim2.new(1, -92, 0, 24),
            Font = Enum.Font.Gotham,
            TextSize = 10,
            TextColor3 = COL.dim,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top,
            TextWrapped = true,
            Text = desc,
        }, row)
    end

    local btn = mk("TextButton", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -10, 0.5, 0),
        Size = UDim2.fromOffset(72, 24),
        BackgroundColor3 = COL.gold,
        BorderSizePixel = 0,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextColor3 = Color3.fromRGB(25, 22, 12),
        Text = "Click",
        AutoButtonColor = false,
        ZIndex = 3,
    }, row)
    corner(btn, 5)
    btn.MouseButton1Click:Connect(function()
        if cb then
            local ok, err = pcall(cb)
            if not ok then Notify("Lỗi: " .. tostring(err)) end
        end
    end)
    return row
end

-- lọc theo ô tìm kiếm
local function ApplyFilter()
    local q = string.lower(SearchBox.Text or "")
    q = q:gsub("^%s+", ""):gsub("%s+$", "")
    local firstPage = nil
    for _, r in ipairs(AllRows) do
        local hit = (q == "" or string.find(string.lower(r.title .. " " .. (r.desc or "")), q, 1, true) ~= nil)
        r.obj.Visible = hit
        if hit and q ~= "" and not firstPage then firstPage = r.page end
    end
    if q ~= "" and firstPage then
        for n, p in pairs(Pages) do
            if p == firstPage then ShowPage(n) end
        end
    end
end

SearchBox.Changed:Connect(function(prop)
    if prop == "Text" then
        pcall(ApplyFilter)
    end
end)

-- =====================================================================
--  CÁC TRANG
-- =====================================================================

-- ---------- 1. Auto Farm ----------
local P_Farm = NewPage("Auto Farm", "⚔️")

AddSection(P_Farm, "Farm Level")
AddToggle(P_Farm, "Auto Farm Level", "Tự nhận quest theo cấp, bay tới quái, tự đánh và trả quest. Chạy 3 Hải, có chuỗi Tiki.", "FarmLv")
AddToggle(P_Farm, "Auto Farm Quái Gần Nhất", "Bay tới và đánh mọi quái đang sống quanh người chơi.", "FarmNear")
AddToggle(P_Farm, "Auto Săn Boss", "Tìm boss còn sống trên bản đồ rồi bay tới đánh.", "FarmBoss")
AddToggle(P_Farm, "Auto Săn Elite Hunter", "Tự nhận Elite Hunter và đi đánh.", "FarmElite")
AddToggle(P_Farm, "Auto Cake Prince / Dough King", "Đánh Cake Prince, Dough King hoặc quái trong đảo bánh.", "FarmCakePrince")
AddToggle(P_Farm, "Auto Đánh Nhà Máy (Factory)", "Bay vào Core của Factory và đánh.", "FarmFactory")
AddToggle(P_Farm, "Auto Luyện Mastery", "Đánh quái gần nhất bằng vũ khí đang cầm để lên Mastery.", "Mastery")
AddToggle(P_Farm, "Auto Bay Nhặt Rương", "Bay tới rương tiền/chest gần nhất và nhặt.", "Chest")
AddToggle(P_Farm, "Tự Đổi Server Khi Hết Rương", "Nếu hết rương thì tìm server khác ít người rồi chuyển.", "ChestHop")

AddSection(P_Farm, "Chiến Đấu")
AddToggle(P_Farm, "Tự Đánh (Auto Attack)", "Luôn tự vung vũ khí khi đang farm. Tắt cái này thì không đánh gì cả.", "AttackOn")
AddToggle(P_Farm, "Gom Quái Một Chỗ", "Kéo quái trong bán kính 280 stud về một chỗ để đánh nhanh.", "Bring")
AddToggle(P_Farm, "Tự Bật Haki Vũ Trang", "Tự bật Buso Haki khi đang farm.", "Haki")
AddToggle(P_Farm, "Tự Bật Haki Quan Sát (Ken)", "Tự bật Ken khi đang farm.", "Ken")
AddToggle(P_Farm, "Safe Mode", "Máu dưới 25% thì bay lên cao tránh chết.", "SafeMode")

AddSection(P_Farm, "Cấu Hình")
AddSelect(P_Farm, "Vũ Khí", "Wep", { "Melee", "Sword", "Blox Fruit", "Gun" })
AddSlider(P_Farm, "Tốc độ bay", "FlySpeed", 120, 700, 10)
AddToggle(P_Farm, "Đánh bằng CombatFramework", "Tắt thử nếu cách này gây lỗi (mặc định nên bật).", "UseCombat")
AddToggle(P_Farm, "Đánh bằng Ảo Click", "Giả lập click chuột (VirtualUser).", "UseClick")

-- ---------- 2. Chiến Đấu (Kill Aura / Auto M1) ----------
local P_Combat = NewPage("Chiến Đấu", "⚔️")

AddSection(P_Combat, "Kill Aura (Tay / Kiếm / Trái / Súng)")
AddToggle(P_Combat, "Kill Aura Mọi Vũ Khí", "Tự đánh TẤT CẢ quái trong bán kính — bật là chạy, không cần bật farm.", "KillAura")
AddSlider(P_Combat, "Bán kính Kill Aura", "KillAuraRange", 30, 250, 5)
AddToggle(P_Combat, "Đánh Siêu Nhanh (Fast Attack)", "Đánh liên tục theo nhịp bên dưới, hitbox to hơn.", "FastAtk")
AddSlider(P_Combat, "Nhịp đánh (giây)", "AtkDelay", 0.02, 0.20, 0.01)
AddToggle(P_Combat, "Tự Ngắm Mục Tiêu (Auto Aim)", "Khóa camera + hướng nhân vật vào quái gần nhất.", "AutoAim")
AddToggle(P_Combat, "Đánh Nhiều Mục Tiêu (Remote Hit)", "Bắn RegisterHit cho toàn bộ quái trong bán kính.", "UseRemote")

AddSection(P_Combat, "Súng / Dragonstorm")
AddToggle(P_Combat, "Tự Bắn Súng (Auto M1)", "Tự cầm súng, ngắm và bắn M1 liên tục — dùng cho Dragonstorm.", "AutoGun")
AddToggle(P_Combat, "Tự Bắn Chiêu Z/X", "Tự bấm Z và X khi quái vào tầm (chiêu súng / trái).", "AutoSkill")
AddButton(P_Combat, "Test Bắn 1 Phát", "Cầm súng/trái rồi bấm thử 1 nhịp đánh + 1 phát bắn.", function()
    pcall(DoAttack)
    Notify("Đã bắn thử — cách đánh: " .. tostring(AtkState.method))
end)

AddSection(P_Combat, "Loại Vũ Khí")
AddSelect(P_Combat, "Loại Vũ Khí Dùng", "WeaponType", { "Tự động", "Melee", "Sword", "Blox Fruit", "Gun" })

-- ---------- 2. Sự Kiện ----------
local P_Event = NewPage("Sự Kiện", "🏝️")

AddSection(P_Event, "Đảo Sự Kiện Trên Biển")
AddToggle(P_Event, "Auto Farm Đảo Sự Kiện", "Tự tìm đảo sự kiện ngoài biển, bay tới và đánh quái trên đó.", "EventFarm")
AddToggle(P_Event, "Auto Săn Boss Đảo Sự Kiện", "Chỉ đánh boss trên đảo sự kiện.", "EventBoss")
AddToggle(P_Event, "Auto Mở Rương Đảo Sự Kiện", "Bay tới chest trên đảo sự kiện và mở.", "EventChest")
AddSelect(P_Event, "Ưu Tiên Đảo", "EventPriority", { "Tất cả", "Prehistoric", "Kitsune", "Mystic", "Haunted", "Tiki", "Cake" })
AddToggle(P_Event, "ESP Đảo Sự Kiện", "Hiện tên + khoảng cách đảo sự kiện trên màn hình.", "ESPEvent")
AddButton(P_Event, "Quét Đảo Sự Kiện", "Tìm các đảo sự kiện đang xuất hiện và báo tên.", function()
    local list = CollectEventIslands()
    EventCache.list = list
    EventCache.t = os.clock()
    if #list == 0 then
        Notify("Không thấy đảo sự kiện nào đang xuất hiện")
    else
        local names = {}
        for _, isl in ipairs(list) do table.insert(names, isl.Name) end
        Notify("Đảo sự kiện: " .. table.concat(names, ", "))
    end
end)
AddButton(P_Event, "Bay Tới Đảo Sự Kiện", "Bay tới đảo sự kiện gần nhất / đảo ưu tiên.", function()
    local isl = PickEventIsland()
    if isl then
        Q.ManualFlyTarget = CFrame.new(isl.Pos + Vector3.new(0, 45, 0))
        Notify("Đang bay tới " .. isl.Name)
    else
        Notify("Không có đảo sự kiện nào")
    end
end)
AddButton(P_Event, "Dừng Bay", "Dừng ngay mục tiêu bay hiện tại.", function()
    StopFly()
    Notify("Đã dừng bay")
end)

-- ---------- 3. Chỉ Số ----------
local P_Stats = NewPage("Chỉ Số", "📊")

AddSection(P_Stats, "Cộng Điểm")
AddToggle(P_Stats, "Auto Cộng Điểm (Stats)", "Tự cộng điểm vào chỉ số đã chọn khi có điểm.", "Stats")
AddSelect(P_Stats, "Ưu Tiên", "StatPt", { "Melee", "Defense", "Sword", "Blox Fruit", "Gun" })
AddSlider(P_Stats, "Điểm mỗi nhịp", "StatStep", 1, 10, 1)
AddToggle(P_Stats, "Auto Đổi Xương (Random Bone)", "Tự đổi xương ngẫu nhiên.", "AutoBone")

AddSection(P_Stats, "Code & Khác")
AddButton(P_Stats, "Nhập Toàn Bộ Code x2 EXP", "Thử nhập hết danh sách code còn dùng được.", function()
    local codes = {"KITT_RESET","Sub2CaptainMaui","kittgaming","Sub2Fer999","Enyu_is_Pro","Magicbus","JCWK","Starcodeheo","Bluxxy","fudd10_v2","SUB2GAMERROBOT_EXP1","Sub2NoobMaster123","Sub2UncleKizaru","Sub2Daigrock","Axiore","TantaiGaming","StrawHatMaine","Sub2OfficialNoobie","Fudd10","Bignews","TheGreatAce","SECRET_ADMIN"}
    for _, c in ipairs(codes) do
        pcall(function() RS.Remotes.Redeem:InvokeServer(c) end)
        task.wait(0.08)
    end
    Notify("Đã nhập xong danh sách code")
end)
AddButton(P_Stats, "Reset Chỉ Số (2,500 F)", "Hoàn lại toàn bộ điểm chỉ số.", function()
    RS.Remotes.CommF_:InvokeServer("BlackbeardReward", "Refund", "2")
end)
AddButton(P_Stats, "Đổi Tộc Ngẫu Nhiên (3,000 F)", "Reroll tộc.", function()
    RS.Remotes.CommF_:InvokeServer("BlackbeardReward", "Reroll", "2")
end)
AddButton(P_Stats, "Học Toàn Bộ Võ Cơ Bản", "Thử mua các võ cơ bản.", function()
    for _, style in ipairs({"BuyBlackLeg","BuyElectro","BuyFishmanKarate","BuyDragonTalon","BuySuperhuman","BuyDeathStep","BuySharkmanKarate","BuyElectricClaw","BuyGodhuman","BuySanguineArt"}) do
        pcall(function() RS.Remotes.CommF_:InvokeServer(style) end)
    end
end)
AddButton(P_Stats, "Cầu Nguyện Bia Mộ (Sea 3)", "Tương tác bia mộ Sea 3.", function()
    RS.Remotes.CommF_:InvokeServer("gravestoneEvent", 2)
end)

-- ---------- 4. Raid & Sea ----------
local P_Raid = NewPage("Raid & Sea", "🔥")

AddSection(P_Raid, "Raid")
AddSelect(P_Raid, "Chip Raid", "RaidChip", { "Flame", "Ice", "Quake", "Light", "Dark", "String", "Rumble", "Magma", "Human: Buddha", "Sand", "Phoenix", "Dough" })
AddButton(P_Raid, "Mua Chip Raid Đã Chọn", "Gọi NPC mua chip raid theo tên đã chọn.", function()
    RS.Remotes.CommF_:InvokeServer("RaidsNpc", "Select", Q.RaidChip)
end)
AddToggle(P_Raid, "Auto Đánh Quái Trong Raid", "Bay vào đánh quái trong raid.", "AutoRaid")
AddToggle(P_Raid, "Auto Thức Tỉnh Chiêu (Awaken)", "Tự gọi Awakener.", "AutoAwaken")

AddSection(P_Raid, "Biển & Tộc")
AddToggle(P_Raid, "Auto Săn Thủy Quái (Sea Beast)", "Bay tới Sea Beast và đánh.", "AutoSeaBeast")
AddToggle(P_Raid, "Tự Bật Kỹ Năng Tộc V3", "Bật kỹ năng tộc V3 liên tục.", "AutoRaceV3")
AddButton(P_Raid, "Bật Hóa Thức Tỉnh Tộc V4", "Kích hoạt kỹ năng V4.", function()
    RS.Remotes.CommE:FireServer("ActivateAbility")
end)

-- ---------- 5. Trái & Shop ----------
local P_Fruit = NewPage("Trái & Shop", "🍎")

AddSection(P_Fruit, "Trái Ác Quỷ")
AddToggle(P_Fruit, "Auto Random Trái Ác Quỷ", "Tự random trái ở Cousin.", "RandFruit")
AddToggle(P_Fruit, "Auto Cất Trái Vào Kho", "Cất trái đang có vào kho.", "StoreFruit")
AddToggle(P_Fruit, "Hút Trái Rơi Dưới Đất", "Kéo trái rơi về chỗ đang đứng.", "BringFruit")
AddToggle(P_Fruit, "Tự Mua Trái Hiếm Trong Shop", "Mua trái đã chọn nếu shop có.", "SnipeFruit")
AddSelect(P_Fruit, "Trái Săn", "TargetFruit", { "Kitsune-Kitsune", "Dragon-Dragon", "Leopard-Leopard", "Dough-Dough", "T-Rex-T-Rex", "Buddha-Buddha", "Portal-Portal" })
AddButton(P_Fruit, "Random Trái Ngay Lập Tức", "Gọi mua random trái một lần.", function()
    RS.Remotes.CommF_:InvokeServer("Cousin", "Buy")
end)

AddSection(P_Fruit, "Shop Khác")
AddButton(P_Fruit, "Mua Haki Vũ Trang (Buso)", "", function() RS.Remotes.CommF_:InvokeServer("BuyHaki", "Buso") end)
AddButton(P_Fruit, "Mua Haki Quan Sát (Ken)", "", function() RS.Remotes.CommF_:InvokeServer("KenTalk", "Buy") end)
AddButton(P_Fruit, "Mua Haki Màu Huyền Thoại", "", function() RS.Remotes.CommF_:InvokeServer("ColorsDealer", "2") end)
AddButton(P_Fruit, "Mua Kiếm Huyền Thoại", "", function() RS.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "2") end)

-- ---------- 6. Định Vị ----------
local P_ESP = NewPage("Định Vị", "👁️")

AddSection(P_ESP, "ESP")
AddToggle(P_ESP, "Định Vị Trái Ác Quỷ", "Hiện tên + khoảng cách trái đang nằm ngoài bản đồ.", "ESPFruit")
AddToggle(P_ESP, "Định Vị Người Chơi", "Hiện tên + khoảng cách người chơi khác.", "ESPPlr")
AddToggle(P_ESP, "Định Vị Rương Tiền", "Hiện rương xung quanh.", "ESPChest")
AddToggle(P_ESP, "Định Vị Boss", "Hiện boss trên bản đồ.", "ESPBoss")
AddToggle(P_ESP, "Định Vị Đảo Bí Ẩn / Mirage", "Hiện đảo Mystic / Kitsune.", "ESPIsland")
AddToggle(P_ESP, "Định Vị Quái (ESP Mob)", "Hiện quái thường và % máu.", "ESPMob")

AddSection(P_ESP, "Bay Nhanh")
AddButton(P_ESP, "Bay Tới Trái Gần Nhất", "Tìm trái gần nhất quanh bạn rồi bay tới.", function()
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
AddButton(P_ESP, "Bay Tới Rương Gần Nhất", "", function()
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

-- ---------- 7. Dịch Chuyển ----------
local P_Tele = NewPage("Dịch Chuyển", "🚀")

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

AddSection(P_Tele, "Đảo")
AddSelect(P_Tele, "Đảo", "Island", INames)
AddButton(P_Tele, "Bay Tới Đảo Đã Chọn", "", function()
    local cf = Islands[Q.Island]
    if cf then
        Q.ManualFlyTarget = cf + Vector3.new(0, 15, 0)
        Notify("Đang bay tới " .. Q.Island)
    end
end)
AddButton(P_Tele, "Dừng Bay Ngay Lập Tức", "", function()
    StopFly()
end)

AddSection(P_Tele, "Đổi Hải")
AddButton(P_Tele, "Dịch Chuyển Sang Sea 1", "", function() RS.Remotes.CommF_:InvokeServer("TravelMain") end)
AddButton(P_Tele, "Dịch Chuyển Sang Sea 2", "", function() RS.Remotes.CommF_:InvokeServer("TravelDressrosa") end)
AddButton(P_Tele, "Dịch Chuyển Sang Sea 3", "", function() RS.Remotes.CommF_:InvokeServer("TravelZou") end)

-- ---------- 8. Tiện Ích ----------
local P_Misc = NewPage("Tiện Ích", "⚙️")

AddSection(P_Misc, "Cơ Bản")
AddToggle(P_Misc, "Aimbot Khóa Mục Tiêu (PvP)", "Khóa camera vào người chơi gần nhất.", "Aimbot")
AddToggle(P_Misc, "Tự Né Chiêu (Auto Dodge)", "Bị người chơi lại gần thì bay lên.", "AutoDodge")
AddToggle(P_Misc, "Chạy Siêu Nhanh (Speed)", "Tăng tốc chạy.", "Speed")
AddSlider(P_Misc, "Tốc độ chạy", "SpeedVal", 50, 400, 10)
AddToggle(P_Misc, "Nhảy Vô Hạn Trên Không", "Nhảy liên tục trên không.", "InfJump")
AddToggle(P_Misc, "Đi Bộ Trên Mặt Nước", "Hạ mặt nước để đi bộ.", "WalkWater")
AddToggle(P_Misc, "Đi Xuyên Tường (NoClip)", "Tắt va chạm để đi xuyên mọi thứ.", "NoClip")
AddToggle(P_Misc, "Vô Hạn Nội Năng", "Đầy nội năng liên tục.", "InfEnergy")
AddToggle(P_Misc, "Anti-AFK Treo Cloud 24/7", "Chống bị kick khi treo máy.", "AntiAFK")
AddToggle(P_Misc, "Màn Hình Trắng Giảm Lag", "Tắt render 3D cho nhẹ máy.", "White")

AddSection(P_Misc, "Server & Chẩn Đoán")
AddButton(P_Misc, "Chẩn Đoán Combat", "Xem script có tìm thấy CombatFramework, remote, tool không.", function()
    ScanRemotes()
    local ctrl = GetController()
    local tool = EquippedTool()
    local enemies = GetEnemyFolder()
    local n = 0
    if enemies then
        for _, e in ipairs(enemies:GetChildren()) do
            local h = e:FindFirstChildOfClass("Humanoid")
            if h and h.Health > 0 then n = n + 1 end
        end
    end
    local parts = {
        "CF: " .. (ctrl and "OK" or "không"),
        "Remote: " .. ((RegHit and "OK") or "không"),
        "Tool: " .. ((tool and tool.Name) or "không"),
        "Quái: " .. tostring(n),
        "Cách đánh: " .. tostring(AtkState.method),
        "Hit: " .. tostring(AtkState.hits),
    }
    Notify(table.concat(parts, " • "))
    print("[QUANDZ] " .. table.concat(parts, " | "))
    if ctrl then
        local fields = {}
        pcall(function()
            for k, v in pairs(ctrl) do
                if type(v) == "number" or type(v) == "boolean" then
                    table.insert(fields, tostring(k) .. "=" .. tostring(v))
                end
            end
        end)
        if #fields > 0 then print("[QUANDZ] controller: " .. table.concat(fields, ", ")) end
    end
end)
AddButton(P_Misc, "Xóa Hiệu Ứng (FPS Boost)", "Tắt hạt, vệt, khói và đổi vật liệu cho nhẹ máy.", function()
    for _, v in ipairs(workspace:GetDescendants()) do
        if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Smoke") then
            pcall(function() v.Enabled = false end)
        elseif v:IsA("BasePart") then
            pcall(function() v.Material = Enum.Material.SmoothPlastic end)
        end
    end
    Notify("Đã xóa hiệu ứng")
end)
AddButton(P_Misc, "Đổi Server Ít Người", "Tìm server còn chỗ rồi chuyển.", function()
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
AddButton(P_Misc, "Vào Lại Server (Rejoin)", "", function()
    TP:Teleport(game.PlaceId, LP)
end)
AddButton(P_Misc, "HỦY SCRIPT (Xóa GUI)", "", function()
    StopFly()
    SG:Destroy()
end)

-- =====================================================================
--  VÒNG LẶP: NOCLIP (chỉ khi bay hoặc bật NoClip)
-- =====================================================================

local NoClipSaved = {}

local function WantNoClip()
    return Q.NoClip or ((FlyGoal ~= nil) or (Q.ManualFlyTarget ~= nil))
end

Run.Stepped:Connect(function()
    pcall(function()
        local c = LP.Character
        if not c then return end
        if WantNoClip() then
            for _, p in ipairs(c:GetDescendants()) do
                if p:IsA("BasePart") and p.CanCollide then
                    NoClipSaved[p] = true
                    p.CanCollide = false
                end
            end
        elseif next(NoClipSaved) ~= nil then
            for p in pairs(NoClipSaved) do
                if p.Parent then pcall(function() p.CanCollide = true end) end
            end
            table.clear(NoClipSaved)
        end
    end)
end)

-- =====================================================================
--  VÒNG LẶP: SPEED / ENERGY / WATER / JUMP / ANTI-AFK
-- =====================================================================

local LastSpeedOn = false
Run.Stepped:Connect(function()
    pcall(function()
        local c = LP.Character
        if not c then return end
        local hum = c:FindFirstChildOfClass("Humanoid")
        if hum then
            if Q.Speed then
                local sp = Q.SpeedVal or 150
                if hum.WalkSpeed ~= sp then hum.WalkSpeed = sp end
                LastSpeedOn = true
            elseif LastSpeedOn then
                LastSpeedOn = false
                if hum.WalkSpeed > 16 then hum.WalkSpeed = 16 end
            end
        end
        if Q.InfEnergy and c:FindFirstChild("Energy") then
            c.Energy.Value = c.Energy.MaxValue
        end
        local map = workspace:FindFirstChild("Map")
        local water = map and map:FindFirstChild("WaterBase-Plane")
        if water then
            local want = Q.WalkWater and 112 or 80
            if math.abs(water.Size.Y - want) > 1 then
                water.Size = Vector3.new(1000, want, 1000)
            end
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
        pcall(function()
            VU:CaptureController()
            VU:ClickButton2(Vector2.new(0, 0))
        end)
    end
end)

UIS.JumpRequest:Connect(function()
    if Q.InfJump then
        local hum = getHum()
        if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)

-- =====================================================================
--  VÒNG LẶP: QUEST + AUTO FARM / SỰ KIỆN / RƯƠNG
-- =====================================================================

local QuestUICache = { t = 0, obj = nil }

local function FindQuestUI()
    if QuestUICache.obj and QuestUICache.obj.Parent then return QuestUICache.obj end
    if os.clock() - QuestUICache.t < 2 then return QuestUICache.obj end
    QuestUICache.t = os.clock()
    local pg = LP:FindFirstChild("PlayerGui")
    if not pg then return nil end
    local main = pg:FindFirstChild("Main")
    local q = main and main:FindFirstChild("Quest")
    if not q then
        pcall(function() q = pg:FindFirstChild("Quest", true) end)
    end
    QuestUICache.obj = q
    return q
end

local function GetQuestTitle()
    local q = FindQuestUI()
    if not q then return nil end
    if not q.Visible then return "" end
    local txt = ""
    pcall(function() txt = q.Container.QuestTitle.Title.Text end)
    if txt == "" or not txt then
        pcall(function()
            for _, d in ipairs(q:GetDescendants()) do
                if d:IsA("TextLabel") and d.Name == "Title" and (d.Text or "") ~= "" then
                    txt = d.Text
                    break
                end
            end
        end)
    end
    return txt or ""
end

local function StartQuest(qn, ql)
    pcall(function() RS.Remotes.CommF_:InvokeServer("StartQuest", qn, ql) end)
end

local function AbandonQuest()
    pcall(function() RS.Remotes.CommF_:InvokeServer("AbandonQuest") end)
end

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
                local qTitle = GetQuestTitle()
                local lowerMn = string.lower(mn)

                -- quest UI không đọc được -> cứ đánh quái theo tên
                if qTitle == nil then
                    local mob = NearestEnemy(hrp.Position, 2500, function(e)
                        return string.find(CleanMobName(e.Name), lowerMn, 1, true) ~= nil
                    end)
                    if mob then
                        EquipWeapon()
                        if Q.Bring then BringMobs(mob, 280) end
                        local mhrp = mob.HumanoidRootPart
                        SetFlyGoal(CFrame.new(mhrp.Position + Vector3.new(0, 14, 0), mhrp.Position))
                    else
                        SetFlyGoal(mp + Vector3.new(0, 20, 0))
                    end
                    return
                end

                if qTitle ~= "" and not string.find(string.lower(qTitle), lowerMn, 1, true) then
                    AbandonQuest()
                    task.wait(0.2)
                    return
                end

                if qTitle == "" then
                    if (qp.Position - hrp.Position).Magnitude > 16 then
                        SetFlyGoal(qp)
                        return
                    end
                    StartQuest(qn, ql)
                    task.wait(0.25)
                    return
                end

                local mob = NearestEnemy(hrp.Position, 2500, function(e)
                    return string.find(CleanMobName(e.Name), lowerMn, 1, true) ~= nil
                end)
                if mob then
                    local tl = EquipWeapon()
                    local want = AttackRangeFor(tl)
                    if Q.Bring then BringMobs(mob, 280) end
                    local mhrp = mob.HumanoidRootPart
                    local dist = (mhrp.Position - hrp.Position).Magnitude
                    if dist > want then
                        local dir = hrp.Position - mhrp.Position
                        if dir.Magnitude < 1 then dir = Vector3.new(0, 0, 1) end
                        local stopPos = mhrp.Position + dir.Unit * math.max(want - 6, 4) + Vector3.new(0, 8, 0)
                        SetFlyGoal(CFrame.new(stopPos, mhrp.Position))
                    else
                        SetFlyGoal(nil)
                    end
                else
                    SetFlyGoal(mp + Vector3.new(0, 20, 0))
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
                local enemies = GetEnemyFolder()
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
                local qg = FindQuestUI()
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
                local enemies = GetEnemyFolder()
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
                    local tl = EquipWeapon()
                    local want = AttackRangeFor(tl)
                    local nhrp = near.HumanoidRootPart
                    local dist = (nhrp.Position - hrp.Position).Magnitude
                    if dist > want then
                        local dir = hrp.Position - nhrp.Position
                        if dir.Magnitude < 1 then dir = Vector3.new(0, 0, 1) end
                        local stopPos = nhrp.Position + dir.Unit * math.max(want - 6, 4) + Vector3.new(0, 8, 0)
                        SetFlyGoal(CFrame.new(stopPos, nhrp.Position))
                    else
                        SetFlyGoal(nil)
                    end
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
        bg.Size = UDim2.new(0, 170, 0, 24)
        bg.AlwaysOnTop = true
        local t = Instance.new("TextLabel", bg)
        t.Name = "Lbl"
        t.Size = UDim2.new(1, 0, 1, 0)
        t.BackgroundTransparency = 1
        t.TextColor3 = color
        t.TextStrokeTransparency = 0.2
        t.Font = Enum.Font.GothamBold
        t.TextSize = 11
    end
    bg.Lbl.Text = text
    bg.Lbl.TextColor3 = color
end

task.spawn(function()
    while task.wait(0.6) do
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

            local enemies = GetEnemyFolder()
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
--  NÚT NỔI + PHÍM TẮT + CẬP NHẬT TRẠNG THÁI
-- =====================================================================

local FloatBtn = mk("TextButton", {
    Size = UDim2.fromOffset(46, 46),
    Position = UDim2.new(0, 14, 0, 150),
    BackgroundColor3 = COL.panel,
    BorderSizePixel = 0,
    Font = Enum.Font.GothamBlack,
    TextSize = 18,
    TextColor3 = COL.gold,
    Text = "Q",
    AutoButtonColor = false,
    Visible = false,
}, SG)
corner(FloatBtn, 23)
mk("UIStroke", { Color = COL.gold, Thickness = 1.5, Transparency = 0.3 }, FloatBtn)

local FloatDragging, FloatStart, FloatPos = false, nil, nil
FloatBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        FloatDragging = true
        FloatStart = input.Position
        FloatPos = FloatBtn.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then FloatDragging = false end
        end)
    end
end)
UIS.InputChanged:Connect(function(input)
    if FloatDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local d = input.Position - FloatStart
        FloatBtn.Position = UDim2.new(FloatPos.X.Scale, FloatPos.X.Offset + d.X, FloatPos.Y.Scale, FloatPos.Y.Offset + d.Y)
    end
end)
FloatBtn.MouseButton1Click:Connect(function()
    Win.Visible = true
    FloatBtn.Visible = false
end)

local function SetVisible(v)
    Win.Visible = v
    FloatBtn.Visible = not v
end

UIS.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        SetVisible(not Win.Visible)
    end
end)

-- cập nhật trạng thái + refresh toggle mỗi 0.5s
task.spawn(function()
    while task.wait(0.5) do
        pcall(function()
            -- refresh UI theo Q
            for key, list in pairs(RefreshFns) do
                for _, fn in ipairs(list) do
                    fn()
                end
            end

            local n = 0
            for _, k in ipairs(ToggleKeys) do
                if Q[k] then n = n + 1 end
            end

            local parts = {}
            if AnyCombatActive() then
                local ok = (os.clock() - AtkState.lastHitT) < 3
                table.insert(parts, ok and "⚔ Đánh: OK" or "⚔ Đánh: đang thử...")
                if not ok then table.insert(parts, "(" .. tostring(AtkState.method) .. ")") end
            end
            local hrp = getHRP()
            if hrp then
                local lv = 0
                pcall(function() lv = LP.Data.Level.Value end)
                table.insert(parts, "Lv " .. tostring(lv))
            end
            table.insert(parts, "Bật: " .. tostring(n))
            Footer.Text = table.concat(parts, "   |   ")

            InfoLbl.Text = "QUÂNDZ HUB v10.0"
        end)
    end
end)

-- căn lại kích thước khi xoay màn hình
pcall(function()
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
        ApplySize(true)
    end)
end)

ShowPage("Auto Farm")
Notify("QUÂNDZ HUB V10.0 đã sẵn sàng — Kill Aura / Auto M1 đã có trong trang Chiến Đấu")
