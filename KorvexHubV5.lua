local getgenv = rawget(_G, "getgenv") or function() return _G end

do
  local g = getgenv()
  if type(g.__KORVEX) == "table" and g.__KORVEX.destroy then pcall(g.__KORVEX.destroy) end
end
repeat task.wait(0.1) until game:IsLoaded()
--[[══════════════════════════════════════════════════════════════════════════════
  KORVEXHUB · U31  —  FREE USE · SIN LLAVE · SIN HWID · SIN AUTH   (FIXED)
  Roblox / Blox Fruits · dic-2026 · Base: Switch Hub BF + SHARD HUNTER U31
  Teclas: RightControl = UI · RightShift = Shard ON/OFF · F9 = consola
  FIXES: tap() con Enum.KeyCode · BossAll rota al morir boss · typo TextX corregido
══════════════════════════════════════════════════════════════════════════════]]
getgenv().KORVEX_FREE = true
getgenv().wl_key = getgenv().wl_key or "FREE"
_G.wl_key = getgenv().wl_key

--// 1 ── SERVICIOS ────────────────────────────────────────────────────────────
local Players   = game:GetService("Players")
local LP        = Players.LocalPlayer
local RS        = game:GetService("ReplicatedStorage")
local TS        = game:GetService("TweenService")
local VIM       = game:GetService("VirtualInputManager")
local VU        = game:GetService("VirtualUser")
local UIS       = game:GetService("UserInputService")
local HRS       = game:GetService("HttpService")
local StarterGui= game:GetService("StarterGui")
local PlaceId   = game.PlaceId
local World     = (PlaceId == 2753915549 and 1) or (PlaceId == 4442272183 and 2) or (PlaceId == 7449423635 and 3) or 0

local Remotes   = RS:WaitForChild("Remotes", 20)
local CommF     = Remotes and (Remotes:FindFirstChild("CommF_") or Remotes:FindFirstChild("CommF"))
local CommE     = Remotes and Remotes:FindFirstChild("CommE")
local Validator = Remotes and Remotes:FindFirstChild("Validator")
local RigEvent  = RS:FindFirstChild("RigControllerEvent")
local function inv(...)
  if not CommF then return nil end
  local t = table.pack(pcall(CommF.InvokeServer, CommF, ...))
  if t[1] then return t[2] end
  return nil
end

pcall(function()
  local pg = LP.PlayerGui:WaitForChild("Main", 3)
  local ct = pg and pg:FindFirstChild("ChooseTeam")
  if ct and ct.Visible then
    local side = ct.Container:FindFirstChild("Marines")
    local btn = side and side.Frame.ViewportFrame.TextButton or ct.Container.Pirates.Frame.ViewportFrame.TextButton
    if btn then for _, c in ipairs(getconnections(btn.MouseButton1Click)) do pcall(c.Function) end end
  end
end)

--// 2 ── CONFIG PERSISTENTE ───────────────────────────────────────────────────
local FILE = "KorvexHub.json"
local OLD_FILE = "SwitchShard_U31.json"
local function hasFS()
  return type(writefile) == "function" and type(readfile) == "function"
end
local CFG = {
  SaveMember = true, SaveAll = false,
  AutoFarm = false, FarmMode = "Level",
  FastAttack = true, AttackMode = "Fast",
  Weapon = "", Boss = "", BossLock = "", Monster = "",
  BossAll = false, BossHop = false, AllHop = false,
  FarmBone = false, BoneBuy = false,
  MinHealth = 17, SkillZ = true, SkillX = true, SkillC = true, SkillV = true,
  FarmKen = false, KenHop = false, KenV2 = false,
  GrabChest = false, ChestStopTorch = false, HopChest = false, K_MAX = 50,
  MeleeStat = true, DefStat = false, SwordStat = false, GunStat = false, FruitStat = false, Points = 3,
  AutoBuso = true, AutoKen = true, NoClip = true, ShowDamage = true, AntiAFK = true, Rejoin = true,
  Hunt = {}, NextHunt = false,
  Raid = false, RaidHop = false, RaidMap = "Flame", RaidAwaken = true, RaidNext = false, RaidFruitInv = false,
  Race = "Mink", RaceOn = false, RaceNext = false, RaceHop = false,
  Fly = false, Speed = 15, Aimbot = false, SkillAim = false, PvP = false, Target = "",
  WhiteScreen = false, ESP = {}, Debug = false,
  SH = {
    fruta = "Venom", on = true, seaBeast = true, shipRaid = true, lairs = true, soloPrisma = true,
    altura = 8, rango = 1200, rangoLair = 650, combo = {"Z","X","C","F"}, cadaCombo = 1.1,
    m1 = true, cadaM1 = 0.2, v = true, cadaV = 8, patrulla = 420, paso = 16, moverBarco = true,
  },
  stats = { beasts = 0, ships = 0, lairs = 0, prisma = 0, entradas = 0 },
}
local saveT = 0
local function persist()
  if not hasFS() then return end
  if os.clock() - saveT < 0.6 then return end
  saveT = os.clock()
  task.spawn(function() pcall(writefile, FILE, HRS:JSONEncode(CFG)) end)
end
local notify
local migrationNotice
local function loadCfg()
  local function merge(src)
    if type(src) ~= "table" then return end
    for k, v in pairs(src) do
      if k == "SH" or k == "stats" or k == "ESP" or k == "Hunt" then
        if type(v) == "table" and type(CFG[k]) == "table" then for k2, v2 in pairs(v) do CFG[k][k2] = v2 end end
      elseif CFG[k] ~= nil and type(CFG[k]) ~= "table" then CFG[k] = v
      elseif k == "Weapon" or k == "Boss" or k == "Monster" or k == "FarmMode" or k == "Race" or k == "RaidMap" then CFG[k] = v
      end
    end
  end
  if not hasFS() then return end
  local src
  if isfile and isfile(FILE) then src = FILE
  elseif isfile and isfile(OLD_FILE) then src = OLD_FILE end
  if src then
    local ok, d = pcall(function() return HRS:JSONDecode(readfile(src)) end)
    if ok then merge(d) end
    if src == OLD_FILE then
      persist()
      migrationNotice = "Config migrada ← " .. OLD_FILE
    end
    return
  end
  if isfolder and isfile and isfolder("Switch Hub BF Premium") and isfile("Switch Hub BF Premium/CheckSaveSetting.json") then
    local ok, d = pcall(function() return HRS:JSONDecode(readfile("Switch Hub BF Premium/CheckSaveSetting.json")) end)
    if ok and type(d) == "table" then
      CFG.AutoFarm, CFG.FastAttack, CFG.AutoBuso, CFG.AutoKen = d.AutoFarm or false, d.FastAttack ~= false, d.Auto_Buso ~= false, d.Auto_Ken ~= false
      CFG.NoClip, CFG.ShowDamage, CFG.K_MAX = d.NoClip ~= false, d.Show_Damage ~= false, d.K_MAX or 50
      CFG.Weapon = d.Weapon or ""
    end
  end
end
loadCfg()

local function cfgNumber(tbl, key, mn, mx, fallback)
  local v = tonumber(tbl[key])
  if not v or v ~= v then v = fallback end
  tbl[key] = math.floor(math.clamp(v, mn, mx) + 0.5)
end
for _, k in ipairs({"AutoFarm","FastAttack","BossAll","BossHop","AllHop","FarmBone","BoneBuy","SkillZ","SkillX","SkillC","SkillV","AutoBuso","AutoKen","NoClip","ShowDamage","AntiAFK","Rejoin","RaceOn","RaceNext","RaceHop","Fly","Aimbot","SkillAim","PvP","WhiteScreen","Debug"}) do
  if type(CFG[k]) ~= "boolean" then CFG[k] = false end
end
cfgNumber(CFG, "MinHealth", 1, 40, 17)
cfgNumber(CFG, "Points", 1, 10, 3)
cfgNumber(CFG, "Speed", 8, 120, 15)
cfgNumber(CFG, "K_MAX", 1, 999, 50)
if type(CFG.SH) ~= "table" then CFG.SH = {} end
CFG.SH.fruta = (CFG.SH.fruta == "Dragon") and "Dragon" or "Venom"
for _, k in ipairs({"on","seaBeast","shipRaid","lairs","soloPrisma","m1","v","moverBarco"}) do
  if type(CFG.SH[k]) ~= "boolean" then CFG.SH[k] = (k == "on" or k == "soloPrisma") end
end
for k, lim in pairs({altura={4,30,8}, rango={400,2500,1200}, rangoLair={250,1200,650}, patrulla={150,900,420}, paso={1,100,16}, cadaCombo={0.4,3,1.1}, cadaM1={0.1,0.8,0.2}, cadaV={3,20,8}}) do
  local v = tonumber(CFG.SH[k])
  if not v or v ~= v then v = lim[3] end
  CFG.SH[k] = math.clamp(v, lim[1], lim[2])
end
if type(CFG.SH.combo) ~= "table" or #CFG.SH.combo == 0 then CFG.SH.combo = {"Z","X","C","F"} end
if type(CFG.stats) ~= "table" then CFG.stats = {} end
for _, k in ipairs({"beasts","ships","lairs","prisma","entradas"}) do
  local v = tonumber(CFG.stats[k])
  CFG.stats[k] = v and math.max(0, math.floor(v)) or 0
end

--// 3 ── UTILS ────────────────────────────────────────────────────────────────
local KILLED = false
local JOBS = {}
local function job(interval, fn) JOBS[#JOBS + 1] = {d = interval, t = 0, f = fn} end
task.spawn(function()
  while not KILLED do
    local now = os.clock()
    for _, j in ipairs(JOBS) do
      if now - j.t >= j.d then
        j.t = now
        local ok, err = pcall(j.f)
        if not ok and CFG.Debug then warn("[Korvex] " .. tostring(err)) end
      end
    end
    task.wait(0.04)
  end
end)

local function notify(txt)
  pcall(StarterGui.SetCore, StarterGui, "SendNotification", {Title = "korvexhub", Text = tostring(txt), Icon = "rbxassetid://9606070311", Duration = 5})
end
local function char() return LP.Character end
local function hrp()
  local c = char()
  return c and (c:FindFirstChild("HumanoidRootPart") or c.PrimaryPart)
end
local function hum()
  local c = char()
  return c and c:FindFirstChildOfClass("Humanoid")
end
local function alive()
  local h = hum()
  return h ~= nil and h.Health > 0
end
local function stat(n)
  local d = LP:FindFirstChild("Data")
  local v = d and d:FindFirstChild(n)
  return v and v.Value
end
local function mainGui() return LP:FindFirstChild("PlayerGui") and LP.PlayerGui:FindFirstChild("Main") end
local function inQuest()
  local m = mainGui(); local q = m and m:FindFirstChild("Quest")
  return q and q.Visible
end
local function questTitle()
  local m = mainGui(); local q = m and m:FindFirstChild("Quest")
  local c = q and q:FindFirstChild("Container")
  local ct = c and c:FindFirstChild("QuestTitle")
  local t = ct and ct:FindFirstChild("Title")
  return t and t.Text or ""
end
local function v3(t) return Vector3.new(t[1], t[2], t[3]) end
local function cf3(t) return CFrame.new(t[1], t[2], t[3]) end

-- FIX: tap() con códigos de tecla reales
local KEYMAP = {
  Z = Enum.KeyCode.Z, X = Enum.KeyCode.X, C = Enum.KeyCode.C,
  V = Enum.KeyCode.V, F = Enum.KeyCode.F, E = Enum.KeyCode.E,
}
local tap
tap = function(k)
  if type(keypress) == "function" and type(keyrelease) == "function" then
    local code = string.byte(tostring(k))
    pcall(keypress, code); task.wait(0.04); pcall(keyrelease, code); return
  end
  local kc = KEYMAP[tostring(k)]
  if kc then
    pcall(function()
      VIM:SendKeyEvent(true, kc, false, game); task.wait(0.03); VIM:SendKeyEvent(false, kc, false, game)
    end)
  end
end

local stopTP = false
local function tweenTo(target, spd)
  if stopTP or not alive() then return end
  local p = hrp(); if not p then return end
  local c = target.Position - p.Position
  local dist = c.Magnitude
  if dist < 6 then p.CFrame = target return end
  spd = spd or (dist < 250 and 9000 or dist < 500 and 900 or dist < 1000 and 420 or 280)
  local t = TS:Create(p, TweenInfo.new(math.max(dist / spd, 0.02), Enum.EasingStyle.Linear), {CFrame = target})
  t:Play()
  return t
end
local function snap(cf)
  local p = hrp(); local h = hum()
  if not p then return end
  if h then h.Sit = false end
  p.CFrame = cf
  pcall(function() p.AssemblyLinearVelocity = Vector3.zero end)
end
local function lockEnemy(v)
  pcall(function()
    local h = v:FindFirstChildOfClass("Humanoid")
    if h:FindFirstChild("Animator") then h.Animator:Destroy() end
    h:ChangeState(11); h.JumpPower = 0; h.WalkSpeed = 0
    v.HumanoidRootPart.CanCollide = false
    v.HumanoidRootPart.Size = Vector3.new(5, 5, 5)
  end)
end
local function equip(name)
  if not name or name == "" then return end
  local c = char(); local h = hum()
  if not c or not h then return end
  if c:FindFirstChildOfClass("Tool") and c:FindFirstChildOfClass("Tool").Name == name then return end
  local t = c:FindFirstChild(name) or LP.Backpack:FindFirstChild(name)
  if t and t:IsA("Tool") then pcall(function() h:EquipTool(t) end) end
end
local function lockCamera()
  pcall(function() require(RS:WaitForChild("Util"):WaitForChild("CameraShaker")):Stop() end)
end
lockCamera()

local hopping = false
local function hopServer()
  if hopping then return end
  hopping = true
  task.spawn(function()
    pcall(function()
      local url = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100", PlaceId)
      local data = HRS:JSONDecode(game:HttpGet(url))
      for _, s in ipairs(data.data or {}) do
        if s.id ~= game.JobId and tonumber(s.maxPlayers) > tonumber(s.playing) then
          game:GetService("TeleportService"):TeleportToPlaceInstance(PlaceId, s.id, LP)
          return
        end
      end
      game:GetService("TeleportService"):Teleport(PlaceId)
    end)
    task.wait(4)
    hopping = false
  end)
end
local function rejoin()
  pcall(function() game:GetService("TeleportService"):Teleport(PlaceId) end)
end

pcall(function()
  LP.Idled:Connect(function()
    if CFG.AntiAFK then VU:CaptureController(); VU:ClickButton2(Vector2.new()) end
  end)
  local cg = game:GetService("CoreGui")
  cg.RobloxPromptGui.promptOverlay.ChildAdded:Connect(function(k)
    if CFG.Rejoin and k.Name == "ErrorPrompt" then task.wait(2); rejoin() end
  end)
end)

--// 4 ── MOTOR DE ATAQUE ──────────────────────────────────────────────────────
local ACmod
local function getAC()
  if ACmod and ACmod.activeController then return ACmod end
  local ok, res = pcall(function()
    local cfm = LP.PlayerScripts:FindFirstChild("CombatFramework") or RS:FindFirstChild("CombatFramework")
    local up = getupvalues(require(cfm))
    return up and up[2]
  end)
  ACmod = (ok and res) or nil
  return ACmod
end
local function atk()
  local ok = pcall(function()
    local a = getAC()
    if not a or not a.activeController then error("ac") end
    local ac = a.activeController
    local rig = require(RS:WaitForChild("CombatFramework"):WaitForChild("RigLib"))
    local hits = rig.getBladeHits(LP.Character, {LP.Character.HumanoidRootPart}, 60) or {}
    local cac, seen = {}, {}
    for _, v in pairs(hits) do
      local mp = v.Parent
      if mp and mp:FindFirstChild("HumanoidRootPart") and not seen[mp] then seen[mp] = true; cac[#cac + 1] = mp.HumanoidRootPart end
    end
    if #cac == 0 then return end
    local att = ac.attack
    local u8 = debug.getupvalue(att, 5) or 0
    local u9 = debug.getupvalue(att, 6) or 1
    local u7 = debug.getupvalue(att, 4) or 0
    local u10 = debug.getupvalue(att, 7) or 0
    local u12 = (u8 * 798405 + u7 * 727595) % u9
    local u13 = u7 * 798405
    u12 = (u12 * u9 + u13) % 1099511627776
    u8 = math.floor(u12 / u9); u7 = u12 - u8 * u9; u10 = u10 + 1
    debug.setupvalue(att, 5, u8); debug.setupvalue(att, 6, u9); debug.setupvalue(att, 4, u7); debug.setupvalue(att, 7, u10)
    if LP.Character:FindFirstChildOfClass("Tool") and ac.blades and ac.blades[1] then
      local blade = ac.blades[1]
      while blade.Parent ~= LP.Character do blade = blade.Parent end
      ac.animator.anims.basic[1]:Play(0.01, 0.01, 0.01)
      if RigEvent then RigEvent:FireServer("weaponChange", tostring(blade)) end
      if Validator then Validator:FireServer(math.floor(u12 / 1099511627776 * 16777215), u10) end
      if RigEvent then RigEvent:FireServer("hit", cac, 1, "") end
    end
  end)
  if not ok then
    pcall(function() VU:CaptureController(); VU:ClickButton1(Vector2.new(1280, 600)) end)
  end
end
local function delayAttack()
  return CFG.AttackMode == "Super Fast" and 0 or (CFG.AttackMode == "Fast" and 0.08 or 0.22)
end
local lastFastAtk = 0
job(0.05, function()
  if CFG.FastAttack and (CFG.AutoFarm or next(CFG.Hunt) or CFG.FarmBone) then
    local now = os.clock()
    local interval = delayAttack()
    if now - lastFastAtk >= interval then
      lastFastAtk = now
      atk()
    end
  end
end)

local skT = 0
local function skillBurst(v)
  if os.clock() - skT < 0.4 then return end
  skT = os.clock()
  local c = char(); if not c then return end
  local fruit = stat("DevilFruit") or ""
  local tool = fruit ~= "" and c:FindFirstChild(fruit)
  if tool and v and tool:FindFirstChild("MousePos") then pcall(function() tool.MousePos.Value = v.HumanoidRootPart.Position end) end
  if CFG.SkillZ then tap("Z") end
  if CFG.SkillX then tap("X") end
  if CFG.SkillC then tap("C") end
  if CFG.SkillV then tap("V") end
end

--// 5 ── DATOS: MONSTRUOS / BOSSES / ENTRADAS ────────────────────────────────
local MON = {
  {1,"Bandit [Lv. 5]","BanditQuest1",1,"Bandit",1059.4,15.4,1550.4,1353.4,3.4,1376.9,1},
  {10,"Monkey [Lv. 14]","JungleQuest",1,"Monkey",-1598.1,35.6,153.4,-1402.7,98.6,90.6,1},
  {15,"Gorilla [Lv. 20]","JungleQuest",2,"Gorilla",-1598.1,35.6,153.4,-1267.9,66.2,-531.8,1},
  {30,"Pirate [Lv. 35]","BuggyQuest1",1,"Pirate",-1141.1,4.1,3831.5,-1169.5,5.1,3933.8,1},
  {40,"Brute [Lv. 45]","BuggyQuest1",2,"Brute",-1141.1,4.1,3831.5,-1165.1,15.2,4363.5,1},
  {60,"Desert Bandit [Lv. 60]","DesertQuest",1,"Desert Bandit",894.5,5.1,4392.4,932.8,6.9,4488.2,1},
  {75,"Desert Officer [Lv. 70]","DesertQuest",2,"Desert Officer",894.5,5.1,4392.4,1617.1,1.6,4295.5,1},
  {90,"Snow Bandit [Lv. 90]","SnowQuest",1,"Snow Bandit",1389.7,86.7,-1298.9,1412.9,55.4,-1260.6,1},
  {100,"Snowman [Lv. 100]","SnowQuest",2,"Snowman",1389.7,86.7,-1298.9,1376.9,97.3,-1396.9,1},
  {120,"Chief Petty Officer [Lv. 120]","MarineQuest2",1,"Chief Petty Officer",-5039.6,27.4,4324.7,-4882.9,22.7,4255.5,1},
  {150,"Sky Bandit [Lv. 150]","SkyQuest",1,"Sky Bandit",-4839.5,716.4,-2619.4,-4959.5,365.4,-2974.6,1},
  {175,"Dark Master [Lv. 175]","SkyQuest",2,"Dark Master",-4839.5,716.4,-2619.4,-5080.0,376.5,-2194.2,1},
  {190,"Prisoner [Lv. 190]","PrisonerQuest",1,"Prisoner",5308.9,1.7,475.1,5433.4,88.7,515.0,1},
  {210,"Dangerous Prisoner [Lv. 210]","PrisonerQuest",2,"Dangerous Prisoner",5308.9,1.7,475.1,5433.4,88.7,515.0,1},
  {250,"Toga Warrior [Lv. 250]","ColosseumQuest",1,"Toga Warrior",-1576.1,7.4,-2983.3,-1780.0,44.6,-2736.4,1},
  {275,"Gladiator [Lv. 275]","ColosseumQuest",2,"Gladiator",-1576.1,7.4,-2983.3,-1274.8,58.2,-3188.2,1},
  {300,"Military Soldier [Lv. 300]","MagmaQuest",1,"Military Soldier",-5316.6,12.2,8517.3,-5363.0,41.5,8548.5,1},
  {325,"Military Spy [Lv. 325]","MagmaQuest",2,"Military Spy",-5316.6,12.2,8517.3,-5788.0,120.9,8762.3,1},
  {375,"Fishman Warrior [Lv. 375]","FishmanQuest",1,"Fishman Warrior",61122.6,18.5,1568.2,60946.6,48.7,1525.9,1},
  {400,"Fishman Commando [Lv. 400]","FishmanQuest",2,"Fishman Commando",61122.6,18.5,1568.2,60946.6,48.7,1525.9,1},
  {450,"God's Guard [Lv. 450]","SkyExp1Quest",1,"God's Guard",-4721.7,845.3,-1954.2,-4717.0,853.1,-1933.9,1},
  {475,"Shanda [Lv. 475]","SkyExp1Quest",2,"Shanda",-7859.1,5544.2,-381.5,-7904.6,5584.4,-459.6,1},
  {525,"Royal Squad [Lv. 525]","SkyExp2Quest",1,"Royal Squad",-7906.8,5634.7,-1412.0,-7555.0,5606.9,-1303.2,1},
  {550,"Royal Soldier [Lv. 550]","SkyExp2Quest",2,"Royal Soldier",-7906.8,5634.7,-1412.0,-7837.3,5649.7,-1791.1,1},
  {625,"Galley Pirate [Lv. 625]","FountainQuest",1,"Galley Pirate",5259.8,37.4,4050.0,5569.8,38.5,3849.0,1},
  {650,"Galley Captain [Lv. 650]","FountainQuest",2,"Galley Captain",5259.8,37.4,4050.0,5782.9,94.5,4716.8,1},
  {700,"Raider [Lv. 700]","Area1Quest",1,"Raider",-429.5,71.8,1836.2,-737.0,10.2,2392.6,2},
  {725,"Mercenary [Lv. 725]","Area1Quest",2,"Mercenary",-429.5,71.8,1836.2,-1022.2,73.0,1891.4,2},
  {775,"Swan Pirate [Lv. 775]","Area2Quest",1,"Swan Pirate",638.4,71.8,918.3,976.5,111.2,1229.1,2},
  {800,"Factory Staff [Lv. 800]","Area2Quest",2,"Factory Staff",638.4,71.8,918.3,336.7,73.2,-224.1,2},
  {875,"Marine Lieutenant [Lv. 875]","MarineQuest3",1,"Marine Lieutenant",-2440.8,71.7,-3216.1,-2842.7,73.0,-2901.9,2},
  {900,"Marine Captain [Lv. 900]","MarineQuest3",2,"Marine Captain",-2440.8,71.7,-3216.1,-1814.7,73.0,-3208.9,2},
  {950,"Zombie [Lv. 950]","ZombieQuest",1,"Zombie",-5497.1,47.6,-795.2,-5649.2,126.1,-737.8,2},
  {975,"Vampire [Lv. 975]","ZombieQuest",2,"Vampire",-5497.1,47.6,-795.2,-6030.3,0.4,-1313.6,2},
  {1000,"Snow Trooper [Lv. 1000]","SnowMountainQuest",1,"Snow Trooper",609.9,400.1,-5372.3,621.0,391.4,-5335.4,2},
  {1050,"Winter Warrior [Lv. 1050]","SnowMountainQuest",2,"Winter Warrior",609.9,400.1,-5372.3,1295.6,429.4,-5087.0,2},
  {1100,"Lab Subordinate [Lv. 1100]","IceSideQuest",1,"Lab Subordinate",-6064.1,15.2,-4903.0,-5769.2,37.9,-4468.4,2},
  {1125,"Horned Warrior [Lv. 1125]","IceSideQuest",2,"Horned Warrior",-6064.1,15.2,-4903.0,-6401.3,16.0,-5948.2,2},
  {1175,"Magma Ninja [Lv. 1175]","FireSideQuest",1,"Magma Ninja",-5428.0,15.1,-5299.4,-5466.1,57.7,-5837.4,2},
  {1200,"Lava Pirate [Lv. 1200]","FireSideQuest",2,"Lava Pirate",-5431.1,16.0,-5296.5,-5169.7,34.1,-4669.7,2},
  {1250,"Ship Deckhand [Lv. 1250]","ShipQuest1",1,"Ship Deckhand",1037.8,125.1,32911.6,1163.8,138.3,33058.4,2},
  {1275,"Ship Engineer [Lv. 1275]","ShipQuest1",2,"Ship Engineer",1037.8,125.1,32911.6,921.3,125.4,32937.3,2},
  {1300,"Ship Steward [Lv. 1300]","ShipQuest2",1,"Ship Steward",968.8,125.1,33244.1,917.9,136.9,33343.4,2},
  {1325,"Ship Officer [Lv. 1325]","ShipQuest2",2,"Ship Officer",968.8,125.1,33244.1,944.4,181.4,33278.9,2},
  {1350,"Arctic Warrior [Lv. 1350]","FrostQuest",1,"Arctic Warrior",5667.7,26.8,-6486.1,5878.2,81.4,-6136.4,2},
  {1375,"Snow Lurker [Lv. 1375]","FrostQuest",2,"Snow Lurker",5667.7,26.8,-6486.1,5513.4,60.5,-6809.9,2},
  {1425,"Sea Soldier [Lv. 1425]","ForgottenQuest",1,"Sea Soldier",-3054.4,235.5,-10142.8,-3115.8,63.9,-9808.4,2},
  {1450,"Water Fighter [Lv. 1450]","ForgottenQuest",2,"Water Fighter",-3054.4,235.5,-10142.8,-3213.0,263.8,-10551.9,2},
  {1500,"Pirate Millionaire [Lv. 1500]","PiratePortQuest",1,"Pirate Millionaire",-290.1,42.9,5581.6,81.2,43.8,5724.7,3},
  {1525,"Pistol Billionaire [Lv. 1525]","PiratePortQuest",2,"Pistol Billionaire",-290.1,42.9,5581.6,81.2,43.8,5724.7,3},
  {1575,"Dragon Crew Warrior [Lv. 1575]","AmazonQuest",1,"Dragon Crew Warrior",5832.8,51.7,-1101.5,6242.0,51.5,-1244.0,3},
  {1600,"Dragon Crew Archer [Lv. 1600]","AmazonQuest",2,"Dragon Crew Archer",5832.8,51.7,-1101.5,6488.9,383.4,-110.7,3},
  {1625,"Female Islander [Lv. 1625]","AmazonQuest2",1,"Female Islander",5448.9,601.5,751.1,4770.5,759.0,1069.9,3},
  {1650,"Giant Islander [Lv. 1650]","AmazonQuest2",2,"Giant Islander",5448.9,601.5,751.1,4530.4,656.8,-131.6,3},
  {1700,"Marine Commodore [Lv. 1700]","MarineTreeIsland",1,"Marine Commodore",2180.5,27.8,-6741.5,2490.1,190.4,-7160.1,3},
  {1725,"Marine Rear Admiral [Lv. 1725]","MarineTreeIsland",2,"Marine Rear Admiral",2180.5,27.8,-6741.5,3951.4,229.1,-6912.8,3},
  {1775,"Fishman Raider [Lv. 1775]","DeepForestIsland3",1,"Fishman Raider",-10581.7,330.9,-8761.2,-10322.4,390.9,-8580.1,3},
  {1800,"Fishman Captain [Lv. 1800]","DeepForestIsland3",2,"Fishman Captain",-10581.7,330.9,-8761.2,-11194.5,442.0,-8608.8,3},
  {1825,"Forest Pirate [Lv. 1825]","DeepForestIsland",1,"Forest Pirate",-13234.0,331.5,-7625.4,-13225.8,428.2,-7753.1,3},
  {1850,"Mythological Pirate [Lv. 1850]","DeepForestIsland",2,"Mythological Pirate",-13234.0,331.5,-7625.4,-13869.2,565.0,-7084.4,3},
  {1900,"Jungle Pirate [Lv. 1900]","DeepForestIsland2",1,"Jungle Pirate",-12680.4,390.0,-9902.0,-11982.2,376.3,-10451.4,3},
  {1925,"Musketeer Pirate [Lv. 1925]","DeepForestIsland2",2,"Musketeer Pirate",-12680.4,390.0,-9902.0,-13282.3,496.2,-9565.2,3},
  {1975,"Reborn Skeleton [Lv. 1975]","HauntedQuest1",1,"Reborn Skeleton",-9480.8,142.1,5566.1,-8817.9,191.2,6298.7,3},
  {2000,"Living Zombie [Lv. 2000]","HauntedQuest1",2,"Living Zombie",-9480.8,142.1,5566.1,-10125.2,183.9,6242.0,3},
  {2025,"Demonic Soul [Lv. 2025]","HauntedQuest2",1,"Demonic Soul",-9517.0,178.0,6078.5,-9712.0,204.7,6193.3,3},
  {2050,"Posessed Mummy [Lv. 2050]","HauntedQuest2",2,"Posessed Mummy",-9517.0,178.0,6078.5,-9545.8,69.6,6339.6,3},
  {2075,"Peanut Scout [Lv. 2075]","NutsIslandQuest",1,"Peanut Scout",-2104.2,38.1,-10194.4,-2098.1,192.6,-10248.9,3},
  {2100,"Peanut President [Lv. 2100]","NutsIslandQuest",2,"Peanut President",-2104.2,38.1,-10194.4,-1877.0,192.6,-10542.3,3},
  {2125,"Ice Cream Chef [Lv. 2125]","IceCreamIslandQuest",1,"Ice Cream Chef",-820.4,65.8,-10965.6,-821.6,208.4,-10990.8,3},
  {2150,"Ice Cream Commander [Lv. 2150]","IceCreamIslandQuest",2,"Ice Cream Commander",-819.4,67.5,-10967.3,-610.1,208.3,-11253.7,3},
  {2200,"Cookie Crafter [Lv. 2200]","CakeQuest1",1,"Cookie Crafter",-2020.6,37.8,-12027.8,-2286.7,146.6,-12226.9,3},
  {2225,"Cake Guard [Lv. 2225]","CakeQuest1",2,"Cake Guard",-2020.6,37.8,-12027.8,-1818.0,209.6,-12288.9,3},
  {2250,"Baking Staff [Lv. 2250]","CakeQuest2",1,"Baking Staff",-1928.3,37.7,-12840.6,-1818.3,93.4,-12887.7,3},
}

local BOSS = {
  {"Saber Expert [Lv. 200] [Boss]",nil,nil,nil,{-1458.9,29.9,-50.6},nil,1},
  {"The Saw [Lv. 100] [Boss]",nil,nil,nil,{-683.5,13.9,1610.9},nil,1},
  {"Greybeard [Lv. 750] [Raid Boss]",nil,nil,nil,{-4955.7,80.8,4305.8},nil,1},
  {"The Gorilla King [Lv. 25] [Boss]","JungleQuest",3,{-1604.1,36.9,154.2},{-1223.5,6.3,-502.3},nil,1},
  {"Bobby [Lv. 55] [Boss]","BuggyQuest1",3,{-1139.6,4.8,3825.2},{-1147.7,32.6,4156.0},nil,1},
  {"Yeti [Lv. 110] [Boss]","SnowQuest",3,{1384.9,87.3,-1296.7},{1221.7,138.0,-1488.8},nil,1},
  {"Mob Leader [Lv. 120] [Boss]",nil,nil,nil,{-2848.6,7.4,5342.4},nil,1},
  {"Vice Admiral [Lv. 130] [Boss]","MarineQuest2",2,{-5035.4,28.7,4324.5},{-5078.5,99.7,4402.2},nil,1},
  {"Warden [Lv. 220] [Boss]","ImpelQuest",1,{4851.4,5.7,743.3},{5232.6,5.3,747.5},nil,1},
  {"Chief Warden [Lv. 230] [Boss]","ImpelQuest",2,{4851.4,5.7,743.3},{5232.6,5.3,747.5},nil,1},
  {"Swan [Lv. 240] [Boss]","ImpelQuest",3,{4851.4,5.7,743.3},{5232.6,5.3,747.5},nil,1},
  {"Magma Admiral [Lv. 350] [Boss]","MagmaQuest",3,{-5317.1,12.3,8517.4},{-5530.1,22.9,8859.9},nil,1},
  {"Fishman Lord [Lv. 425] [Boss]","FishmanQuest",3,{61123.1,18.5,1570.2},{61351.8,31.0,1113.3},{61163.85,11.68,1819.78},1},
  {"Wysper [Lv. 500] [Boss]","SkyExp1Quest",3,{-7862.9,5545.5,-379.8},{-7925.5,5550.8,-636.2},{-4607.82,872.54,-1667.56},1},
  {"Thunder God [Lv. 575] [Boss]","SkyExp2Quest",3,{-7902.8,5636.0,-1412.0},{-7917.5,5616.6,-2277.8},{-4607.82,872.54,-1667.56},1},
  {"Cyborg [Lv. 675] [Boss]","FountainQuest",3,{5253.5,38.5,4050.5},{6041.8,52.7,3907.5},nil,1},
  {"Diamond [Lv. 750] [Boss]","Area1Quest",3,{-424.1,73.0,1836.9},{-1736.3,198.6,-236.4},nil,2},
  {"Jeremy [Lv. 850] [Boss]","Area2Quest",3,{632.7,73.1,918.7},{2203.8,449.0,752.7},nil,2},
  {"Fajita [Lv. 925] [Boss]","MarineQuest3",3,{-2442.7,73.1,-3219.1},{-2297.4,115.4,-3946.5},nil,2},
  {"Don Swan [Lv. 1000] [Boss]",nil,nil,nil,{2288.8,15.2,863.0},nil,2},
  {"Smoke Admiral [Lv. 1150] [Boss]","IceSideQuest",3,{-6060.0,16.0,-4904.7},{-5115.7,23.8,-5338.2},nil,2},
  {"Cursed Captain [Lv. 1325] [Raid Boss]",nil,nil,nil,{916.9,181.1,33422},nil,2},
  {"Darkbeard [Lv. 1000] [Raid Boss]",nil,nil,nil,{3876.0,24.7,-3820.2},nil,2},
  {"Order [Lv. 1250] [Raid Boss]",nil,nil,nil,{-6221.2,16.2,-5045.2},nil,2},
  {"Awakened Ice Admiral [Lv. 1400] [Boss]","FrostQuest",3,{5669.3,28.2,-6481.6},{6407.3,340.2,-6892.5},{-6508.56,89.03,-132.84},2},
  {"Tide Keeper [Lv. 1475] [Boss]","ForgottenQuest",3,{-3053.9,236.9,-10148.2},{-3570.2,123.3,-11555.9},nil,2},
  {"Stone [Lv. 1550] [Boss]","PiratePortQuest",3,{-290,44,5577},{-1085,40,6779},nil,3},
  {"Island Empress [Lv. 1675] [Boss]","AmazonQuest2",3,{5443,602,752},{5659,602,244},nil,3},
  {"Kilo Admiral [Lv. 1750] [Boss]","MarineTreeIsland",3,{2178,29,-6737},{2846,433,-7100},nil,3},
  {"Captain Elephant [Lv. 1875] [Boss]","DeepForestIsland",3,{-13232,333,-7631},{-13221,325,-8405},nil,3},
  {"Beautiful Pirate [Lv. 1950] [Boss]","DeepForestIsland2",3,{-12686,391,-9902},{5182,23,-20},nil,3},
  {"rip_indra True Form [Lv. 5000] [Raid Boss]",nil,nil,nil,{-5359,424,-2735},nil,3},
  {"Longma [Lv. 2000] [Boss]",nil,nil,nil,{-10248.4,353.8,-9306.3},nil,3},
  {"Soul Reaper [Lv. 2100] [Raid Boss]",nil,nil,nil,{-9515.6,315.9,6691.1},nil,3},
  {"Cake Queen [Lv. 2175] [Boss]","IceCreamIslandQuest",3,{-821.3,65.9,-10964.4},{-715.5,381.7,-11019.9},nil,3},
  {"Cake Prince [Lv. 2300] [Raid Boss]",nil,nil,nil,{-2017.5,36.9,-12027.5},nil,3},
}
local ENTR = {
  FishmanQuest = Vector3.new(61163.85, 11.68, 1819.78),
  SkyExp1Quest = Vector3.new(-4607.82, 872.54, -1667.56),
  SkyExp2Quest = Vector3.new(-7894.62, 5547.14, -380.29),
  SkyQuest     = Vector3.new(-4607.82, 872.54, -1667.56),
  ShipQuest1   = Vector3.new(923.21, 126.98, 32852.83),
  ShipQuest2   = Vector3.new(923.21, 126.98, 32852.83),
  FrostQuest   = Vector3.new(-6508.56, 89.03, -132.84),
}
local function bossInfo(name)
  for _, b in ipairs(BOSS) do if b[1] == name then return b end end
end
local function findEnemy(name)
  local out = {}
  local e = workspace:FindFirstChild("Enemies")
  if not e then return out end
  for _, v in ipairs(e:GetChildren()) do
    if v.Name == name and v:FindFirstChild("HumanoidRootPart") then
      local h = v:FindFirstChildOfClass("Humanoid")
      if h and h.Health > 0 then out[#out + 1] = v end
    end
  end
  return out
end

--// 6 ── FARM ENGINE UNIFICADO ────────────────────────────────────────────────
local function toolOfTip(tip)
  local c = char()
  for _, t in ipairs(LP.Backpack:GetChildren()) do
    if t:IsA("Tool") and tostring(t.ToolTip) == tip then return t.Name end
  end
  if c then for _, t in ipairs(c:GetChildren()) do if t:IsA("Tool") and tostring(t.ToolTip) == tip then return t.Name end end end
  return nil
end
local function engage(v, mode)
  if not v or not v.Parent or not v:FindFirstChild("HumanoidRootPart") then return end
  local h = v:FindFirstChildOfClass("Humanoid")
  if not h or h.Health <= 0 then return end
  lockEnemy(v)
  local c = char(); if not c then return end
  local target = v.HumanoidRootPart.CFrame * CFrame.new(0, 30, 1)
  if mode == "Fruit" then
    local fruit = stat("DevilFruit") or ""
    local pct = (h.Health / math.max(h.MaxHealth, 1)) * 100
    if pct <= CFG.MinHealth and fruit ~= "" then
      equip(fruit); snap(v.HumanoidRootPart.CFrame * CFrame.new(0, 18, 2)); skillBurst(v)
    else
      equip(CFG.Weapon); tweenTo(target); atk(); skillBurst(v)
    end
  elseif mode == "Gun" then
    local gun = toolOfTip("Gun")
    equip(gun); tweenTo(target)
    local g = gun and c:FindFirstChild(gun)
    if g and g:FindFirstChild("MousePos") then g.MousePos.Value = v.HumanoidRootPart.Position end
    pcall(function() VU:CaptureController(); VU:Button1Down(Vector2.new(1280, 600)) end)
  elseif mode == "Melee" then
    equip(toolOfTip("Melee") or CFG.Weapon); tweenTo(target); atk()
  elseif mode == "Sword" then
    equip(toolOfTip("Sword") or CFG.Weapon); tweenTo(target); atk()
  else
    equip(CFG.Weapon); tweenTo(target); atk()
  end
end

local function pickMon(lv)
  if CFG.Monster ~= "" then
    for _, m in ipairs(MON) do if m[2] == CFG.Monster then return m end end
  end
  local best
  for _, m in ipairs(MON) do
    if m[12] == World and m[1] <= lv then best = m end
  end
  return best
end

local function farFrom(cfp, d)
  local p = hrp()
  if not p then return true end
  return (p.Position - cfp.Position).Magnitude > (d or 12)
end

local function stepFarming()
  if not (CFG.AutoFarm or CFG.FarmBone or next(CFG.Hunt)) then return end
  if not alive() then return end
  if CFG.FarmBone then
    local list = findEnemy("Reborn Skeleton [Lv. 1975]")
    if #list > 0 then for _, v in ipairs(list) do engage(v, CFG.FarmMode) end
    else
      local ph = RS:FindFirstChild("Reborn Skeleton [Lv. 1975]")
      if ph and ph:FindFirstChild("HumanoidRootPart") then tweenTo(ph.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
      else tweenTo(CFrame.new(-9480.8, 142.1, 5566.1)) end
    end
    return
  end
  if not CFG.AutoFarm then return end
  local mode = CFG.FarmMode
  local lv = tonumber(stat("Level")) or 1
  local m = pickMon(lv)
  if not m then return end
  local name, quest, ql, mon = m[2], m[3], m[4], m[5]
  local qcf, mcf = cf3 {m[6], m[7], m[8]}, cf3 {m[9], m[10], m[11]}
  if not inQuest() then
    local p = hrp(); if not p then return end
    local dist = (qcf.Position - p.Position).Magnitude
    if dist > 12 then
      if ENTR[quest] and dist > 3000 then inv("requestEntrance", ENTR[quest]) else tweenTo(qcf) end
    else
      inv("StartQuest", quest, ql); inv("SetSpawnPoint")
    end
    return
  end
  local title = questTitle()
  if title:find(mon, 1, true) then
    local list = findEnemy(name)
    if #list > 0 then
      for _, v in ipairs(list) do if not CFG.AutoFarm then break end; engage(v, mode) end
    else
      local ph = RS:FindFirstChild(name)
      if ph and ph:FindFirstChild("HumanoidRootPart") then tweenTo(ph.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0)) else tweenTo(mcf) end
    end
  else
    inv("AbandonQuest")
  end
end

-- FIX: BossAll rota solo cuando el boss muere/desaparece
local function stepBoss()
  if not CFG.BossAll and CFG.Boss == "" then return end
  if CFG.BossAll then
    local curName = CFG.Boss
    local cur = bossInfo(curName)
    local aliveNow = cur and (#findEnemy(cur[1]) > 0 or RS:FindFirstChild(cur[1]) ~= nil)
    if not cur or not aliveNow then
      if not CFG.stats.bossDeadAt then CFG.stats.bossDeadAt = os.clock() end
      if os.clock() - CFG.stats.bossDeadAt >= 6 then
        CFG.stats.bossDeadAt = nil
        local idx = ((CFG.stats.bossIdx or 0) % #BOSS) + 1
        CFG.stats.bossIdx = idx
        CFG.Boss = BOSS[idx][1]
      end
    else
      CFG.stats.bossDeadAt = nil
    end
  end
  local b = bossInfo(CFG.Boss)
  if not b then return end
  local at = cf3(b[5])
  local list = findEnemy(b[1])
  local title = questTitle()
  if #list == 0 then
    if b[2] then
      local short = b[1]:gsub("%s*%[.*$", "")
      if not inQuest() or not title:find(short, 1, true) then
        local qcf = cf3(b[4])
        local p = hrp()
        if p and ENTR[b[2]] and (qcf.Position - p.Position).Magnitude > 3000 then inv("requestEntrance", ENTR[b[2]]) return end
        if farFrom(qcf, 14) then tweenTo(qcf) return end
        inv("StartQuest", b[2], b[3] or 1); inv("SetSpawnPoint"); return
      end
    end
    local ph = RS:FindFirstChild(b[1])
    if ph and ph:FindFirstChild("HumanoidRootPart") then tweenTo(ph.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
    else tweenTo(at * CFrame.new(0, 30, 0)) end
    if CFG.BossHop then
      CFG.stats.bossWait = (CFG.stats.bossWait or 0) + 1
      if CFG.stats.bossWait > 24 then CFG.stats.bossWait = 0; hopServer() end
    end
    return
  end
  CFG.stats.bossWait = 0
  for _, v in ipairs(list) do engage(v, CFG.FarmMode == "Fruit" and "Fruit" or "Level") end
end
job(0.15, stepFarming)
job(0.25, stepBoss)

--// 7 ── HUNTS (items) ────────────────────────────────────────────────────────
local HUNT = {
  {id="Saber",      boss="Saber Expert [Lv. 200] [Boss]",  mode="boss"},
  {id="Pole",       boss="Thunder God [Lv. 575] [Boss]",   mode="boss"},
  {id="Rengoku",    boss="Snow Lurker [Lv. 1375]",         mode="rengoku"},
  {id="Trident",    boss="Tide Keeper [Lv. 1475] [Boss]",  mode="boss"},
  {id="TwinHooks",  boss="Captain Elephant [Lv. 1875] [Boss]", mode="boss"},
  {id="Canvander",  boss="Beautiful Pirate [Lv. 1950] [Boss]", mode="boss"},
  {id="Buddy",      boss="Cake Queen [Lv. 2175] [Boss]",   mode="boss"},
  {id="Spikey",     boss="Cake Prince [Lv. 2300] [Raid Boss]", mode="spawn", spawn={-2017.5,36.9,-12027.5}},
  {id="PaleScarf",  boss="Cake Prince [Lv. 2300] [Raid Boss]", mode="spawn", spawn={-2017.5,36.9,-12027.5}},
  {id="Hallow",     boss="Soul Reaper [Lv. 2100] [Raid Boss]", mode="hallow"},
  {id="DarkDagger", boss="rip_indra True Form [Lv. 5000] [Raid Boss]", mode="boss"},
  {id="Valkyrie",   boss="rip_indra True Form [Lv. 5000] [Raid Boss]", mode="boss"},
  {id="Acidum",     boss="Core",                           mode="boss", at={402.4,182.5,-414.7}},
  {id="Serpent",    boss="Island Empress [Lv. 1675] [Boss]", mode="boss"},
  {id="SwanGlass",  boss="Don Swan [Lv. 1000] [Boss]",     mode="boss"},
  {id="DarkCoat",   mode="coat"},
  {id="Yama",       mode="yama"},
  {id="Tushita",    mode="tushita"},
  {id="TTK",        mode="ttk"},
  {id="MeleeV2",    mode="meleev2"},
  {id="Race",       mode="race"},
}
local function huntOn(id) return CFG.Hunt[id] == true end
local function killList(list) for _, v in ipairs(list) do engage(v, "Level") end end
local function huntBoss(h)
  local list = findEnemy(h.boss)
  if #list > 0 then killList(list) return true end
  local ph = RS:FindFirstChild(h.boss)
  if ph and ph:FindFirstChild("HumanoidRootPart") then tweenTo(ph.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0)); return false end
  local info = bossInfo(h.boss)
  local at = h.at and cf3(h.at) or (info and cf3(info[5])) or nil
  if at then
    local p = hrp()
    if p and info and info[6] and (at.Position - p.Position).Magnitude > 3000 then inv("requestEntrance", v3(info[6])) return false end
    tweenTo(at * CFrame.new(0, 30, 0))
  end
  return false
end
local function huntStep()
  for _, h in ipairs(HUNT) do
    if huntOn(h.id) then
      if h.mode == "boss" then
        huntBoss(h)
      elseif h.mode == "spawn" then
        local list = findEnemy(h.boss)
        if #list > 0 then killList(list)
        else
          local c = cf3(h.spawn)
          local p = hrp()
          if p and (p.Position - c.Position).Magnitude > 60 then tweenTo(c) else
            local near = {}
            local enemies = workspace:FindFirstChild("Enemies")
            if enemies then
              for _, v in ipairs(enemies:GetChildren()) do
                local hh = v:FindFirstChildOfClass("Humanoid")
                if hh and hh.Health > 0 and v:FindFirstChild("HumanoidRootPart") and not v.Name:find("Boss") and (v.HumanoidRootPart.Position - c.Position).Magnitude < 900 then near[#near + 1] = v end
              end
            end
            killList(near)
          end
        end
      elseif h.mode == "rengoku" then
        local key = LP.Backpack:FindFirstChild("Hidden Key") or (char() and char():FindFirstChild("Hidden Key"))
        if key then
          equip("Hidden Key"); snap(CFrame.new(6572.3, 295.7, -6966.1))
        else
          huntBoss({boss = "Snow Lurker [Lv. 1375]", at = {-3053.9, 236.9, -10148.2}})
        end
      elseif h.mode == "hallow" then
        local ess = LP.Backpack:FindFirstChild("Hallow Essence") or (char() and char():FindFirstChild("Hallow Essence"))
        if ess then equip("Hallow Essence"); snap(CFrame.new(-8932.9, 143.3, 6063.1))
        elseif not huntBoss(h) then
          inv("Bones", "Check"); inv("Bones", "Buy", 1, 1)
        end
      elseif h.mode == "coat" then
        if not (LP.Backpack:FindFirstChild("Fist of Darkness") or (char() and char():FindFirstChild("Fist of Darkness"))) then
          local best, bd
          local p = hrp()
          for _, v in ipairs(workspace:GetChildren()) do
            if v.Name:find("Chest") and v:IsA("BasePart") and p then
              local d = (v.Position - p.Position).Magnitude
              if d < 1400 and (not bd or d < bd) then best, bd = v, d end
            end
          end
          if best then tweenTo(best.CFrame) end
        else
          equip("Fist of Darkness"); snap(CFrame.new(3778.1, 15.0, -3499.9))
          huntBoss({boss = "Darkbeard [Lv. 1000] [Raid Boss]", at = {3876.0, 24.7, -3820.2}})
        end
      elseif h.mode == "yama" then
        local prog = tonumber(inv("EliteHunter", "Progress")) or 0
        if prog < 30 then
          for _, n in ipairs({"Urban [Lv. 1750]", "Diablo [Lv. 1750]", "Deandre [Lv. 1750]"}) do
            local l = findEnemy(n)
            if #l > 0 then inv("EliteHunter"); killList(l) return end
          end
          inv("EliteHunter")
          local p = hrp()
          if p then tweenTo(CFrame.new(-12548, 337, -7481)) end
        else
          local g = findEnemy("Ghost [Lv. 1500]")
          if #g > 0 then killList(g)
          else
            snap(CFrame.new(-10248.4, 353.8, -9306.3))
            pcall(function() fireclickdetector(workspace.Map.Waterfall.SealedKatana.Handle.ClickDetector) end)
          end
        end
      elseif h.mode == "tushita" then
        local torch = LP.Backpack:FindFirstChild("Holy Torch") or (char() and char():FindFirstChild("Holy Torch"))
        if not torch then huntBoss({boss = "rip_indra True Form [Lv. 5000] [Raid Boss]", at = {-5359, 424, -2735}})
        else
          equip("Holy Torch")
          for i = 1, 5 do inv("TushitaProgress", "Torch", i) end
          huntBoss({boss = "Longma [Lv. 2000] [Boss]", at = {-10248.4, 353.8, -9306.3}})
        end
      elseif h.mode == "ttk" then
        inv("LegendarySwordDealer", "2")
        for _, n in ipairs({"Shisui", "Wando", "Saddi"}) do
          local t = LP.Backpack:FindFirstChild(n) or (char() and char():FindFirstChild(n))
          if t then
            local lv = t:FindFirstChild("Level")
            if lv and lv.Value < 300 then CFG.Weapon = n return end
          end
        end
        if (tonumber(stat("Beli")) or 0) >= 3000000 then
          inv("MysteriousMan", "1"); inv("MysteriousMan", "2")
        end
      elseif h.mode == "meleev2" then
        local function has(n) local c = char(); return LP.Backpack:FindFirstChild(n) or (c and c:FindFirstChild(n)) end
        local function lv(n) local t = has(n); local l = t and t:FindFirstChild("Level"); return l and l.Value or 0 end
        local r = inv("BuySuperhuman")
        if r == 1 or r == 2 then CFG.Weapon = "Superhuman"; CFG.Hunt.MeleeV2 = false; persist(); return end
        local Beli, FG = tonumber(stat("Beli")) or 0, tonumber(stat("Fragments")) or 0
        if not has("Black Leg") and not has("Electro") and not has("Fishman Karate") and not has("Dragon Claw") then inv("BuyElectro"); return end
        if has("Black Leg") and lv("Black Leg") < 300 then CFG.Weapon = "Black Leg" return end
        if has("Black Leg") then inv("BuyElectro") end
        if has("Electro") and lv("Electro") < 300 then CFG.Weapon = "Electro" return end
        if has("Electro") then inv("BuyBlackLeg") end
        if has("Fishman Karate") and lv("Fishman Karate") < 300 then CFG.Weapon = "Fishman Karate" return end
        if has("Fishman Karate") then
          if FG >= 1500 then inv("BlackbeardReward", "DragonClaw", "1"); inv("BlackbeardReward", "DragonClaw", "2") end
          return
        end
        if has("Dragon Claw") and lv("Dragon Claw") < 300 then CFG.Weapon = "Dragon Claw" return end
        if has("Dragon Claw") then
          if Beli >= 300000 then inv("BuySuperhuman") else CFG.Weapon = "Dragon Claw" end
        end
      elseif h.mode == "race" then
        local race = stat("Race") or ""
        if not CFG.RaceHop and race ~= CFG.Race then inv("BlackbeardReward", "Reroll", "2"); return end
        if race ~= CFG.Race then return end
        local st = inv("Alchemist", "1")
        if st ~= -2 then
          inv("Alchemist", "1"); inv("Alchemist", "2")
          local bp = LP.Backpack; local c = char()
          local function has(n) return bp:FindFirstChild(n) or (c and c:FindFirstChild(n)) end
          if not has("Flower 1") and workspace:FindFirstChild("Flower1") then snap(workspace.Flower1.CFrame)
          elseif not has("Flower 2") and workspace:FindFirstChild("Flower2") then snap(workspace.Flower2.CFrame)
          elseif not has("Flower 3") then
            local l = findEnemy("Marine Captain [Lv. 900]")
            if #l > 0 then killList(l) else tweenTo(CFrame.new(-2335.2, 79.8, -3245.9)) end
          elseif has("Flower 1") and has("Flower 2") and has("Flower 3") then
            inv("Alchemist", "1"); inv("Alchemist", "3"); task.wait(1)
          else tweenTo(CFrame.new(-379.7, 73.0, 304.8)) end
        elseif inv("Wenlocktoad", "1") == -2 then
          notify("Raza V3 completada ✓"); CFG.Hunt.Race = false; persist()
        else
          inv("Wenlocktoad", "1"); inv("Wenlocktoad", "2"); inv("Wenlocktoad", "3")
          local l = findEnemy("Don Swan [Lv. 1000] [Boss]")
          if #l > 0 then killList(l) else tweenTo(CFrame.new(2288.8, 15.2, 863.0)) end
        end
      end
    end
  end
end
job(0.2, huntStep)

--// 8 ── SHARD HUNTER U31 ─────────────────────────────────────────────────────
local SHr = {fase = "BUSCAR", vis = {}, pts = nil, tPts = 0, cooldown = 0, tIng = 0, tSin = 0, t0 = 0, contado = nil, tipo = nil, jefe = nil, prismaOk = nil, anchor = nil, ang = 0}
local SHkw = {
  seaBeast = {"seabeast","sea beast","terror","shark","piranha","fishman","leviathan","kraken","rumbling","behemoth"},
  barco    = {"pirate","raider","marine","raid","warship","enemyship","ship"},
  lair     = {"lair","dungeon","portal","mirror","entrance","skyward","demonic","crystal","burning","noxious","aetherion"},
  espejo   = {"mirror","espejo","summon","invoke"},
  jefe     = {"boss","seraph","martyr","warden","tyrant","noxious","aetherion","abyss","guardian"},
  listo    = {"ready","start","boss","fight","begin","enter","door","listo","pelear"},
  sweep    = {"spawner","crystal","altar","key","llave","chest","cofre","door","gate","campfire"},
  prisma   = {Venom = {"noxious","skull","prismatic","prism"}, Dragon = {"aetherion","diamond","prismatic","prism"}},
  noTocar  = {"boat","sloop","brig","galleon","ferry","carpet","cloud","dinghy","caravel","dealer","shop","blacksmith","trainer","mayor","chief","tamer","craftsman","scientist","expert","smith","chef","vendor","bartender","elder"},
}
local METAS = {
  Venom  = {naranja = 680, amarillo = 840, verde = 3720, azul = 60, prisma = 1},
  Dragon = {naranja = 480, amarillo = 560, verde = 816,  azul = 24, prisma = 1},
}
local function shHit(txt, list)
  local s = tostring(txt):lower()
  for _, w in ipairs(list) do if s:find(w, 1, true) then return true end end
  return false
end
local function posOf(o)
  if not o then return nil end
  local ok, pos = pcall(function()
    if o:IsA("BasePart") then return o.Position end
    if o:IsA("Model") then return o:GetPivot().Position end
    local pp = o:FindFirstChildWhichIsA("BasePart", true)
    return pp and pp.Position
  end)
  return ok and pos or nil
end
local function shMove(pos, mirar)
  local p = hrp(); if not p then return end
  if mirar then snap(CFrame.lookAt(pos, mirar)) else snap(CFrame.new(pos)) end
end
local function shHostiles()
  local list, yo = {}, char()
  local function add(h, m)
    if m == yo or Players:GetPlayerFromCharacter(m) then return end
    local n = (m.Name .. "|" .. (m.Parent and m.Parent.Name or "")):lower()
    for _, w in ipairs(SHkw.noTocar) do if n:find(w, 1, true) then return end end
    list[#list + 1] = {hum = h, model = m, pos = h.RootPart.Position, name = m.Name, hp = h.MaxHealth}
  end
  for _, ch in ipairs(workspace:GetChildren()) do
    if ch:IsA("Model") then
      local h = ch:FindFirstChildOfClass("Humanoid")
      if h and h.Health > 0 and h.RootPart then add(h, ch) end
      for _, sub in ipairs(ch:GetChildren()) do
        if sub:IsA("Model") then
          local h2 = sub:FindFirstChildOfClass("Humanoid")
          if h2 and h2 ~= h and h2.Health > 0 and h2.RootPart then add(h2, sub) end
        end
      end
    elseif ch:IsA("Folder") then
      for _, m in ipairs(ch:GetChildren()) do
        if m:IsA("Model") then
          local h = m:FindFirstChildOfClass("Humanoid")
          if h and h.Health > 0 and h.RootPart then add(h, m) end
        end
      end
    end
  end
  return list
end
local shCombo, shM1T, shVT = 1, 0, 0
local function shAttack(pos)
  local S = CFG.SH
  local now = os.clock()
  if S.m1 and now - shM1T >= S.cadaM1 then
    shM1T = now
    local cam = workspace.CurrentCamera
    pcall(function()
      local v = cam:WorldToViewportPoint(pos)
      VU:CaptureController(); VU:ClickButton1(Vector2.new(math.floor(v.X), math.floor(v.Y)))
    end)
  end
  if now - (SHr.tCombo or 0) >= S.cadaCombo then
    SHr.tCombo = now
    if type(S.combo) ~= "table" or #S.combo == 0 then S.combo = {"Z","X","C","F"} end
    shCombo = (shCombo % #S.combo) + 1
    tap(S.combo[shCombo])
  end
  if S.v and now - shVT >= S.cadaV then shVT = now; tap("V") end
end
local function shCombat(pos)
  shMove(pos + Vector3.new(0, CFG.SH.altura, 5), pos)
  shAttack(pos)
end
local function shPrompt(centro, radio, kws)
  local best, bd, bpos
  for _, d in ipairs(workspace:GetDescendants()) do
    if d:IsA("ProximityPrompt") or d:IsA("ClickDetector") then
      local pos = posOf(d.Parent)
      if pos and (pos - centro).Magnitude <= radio then
        local n = (d.Name .. "|" .. (d.Parent and d.Parent.Name or "")):lower()
        if (not kws) or shHit(n, kws) then
          local dd = (pos - centro).Magnitude
          if not bd or dd < bd then best, bd, bpos = d, dd, pos end
        end
      end
    end
  end
  return best, bpos
end
local function shUse(pr)
  if not pr then return end
  local done = false
  if pr:IsA("ProximityPrompt") and type(fireproximityprompt) == "function" then done = pcall(fireproximityprompt, pr, 0) end
  if not done and pr:IsA("ClickDetector") and type(fireclickdetector) == "function" then done = pcall(fireclickdetector, pr, 0) end
  if not done then tap("E") end
end

local function shTipoPortal()
  local obj = SHkw.prisma[CFG.SH.fruta] or {}
  local otros = {}
  for f, l in pairs(SHkw.prisma) do if f ~= CFG.SH.fruta then for _, w in ipairs(l) do otros[#otros + 1] = w end end end
  local hayOtro = false
  for _, d in ipairs(workspace:GetDescendants()) do
    if d:IsA("Model") or d:IsA("BasePart") then
      local n = d.Name:lower()
      if shHit(n, obj) then return "objetivo" end
      if shHit(n, otros) then hayOtro = true end
    end
  end
  if hayOtro then return "otro" end
  return "?"
end

local function shPuntos(centro)
  local pts = {}
  for _, d in ipairs(workspace:GetDescendants()) do
    if d:IsA("BasePart") and d.Transparency < 0.9 then
      local n = (d.Name .. "|" .. (d.Parent and d.Parent.Name or "")):lower()
      if shHit(n, SHkw.sweep) and (d.Position - centro).Magnitude <= CFG.SH.rangoLair then
        pts[#pts + 1] = {p = d.Position, prio = 1}
      end
    end
  end
  local r = 45
  while r < CFG.SH.rangoLair do
    local n = math.max(6, math.floor(r / 16))
    for i = 0, n - 1 do
      local a = (i / n) * math.pi * 2
      pts[#pts + 1] = {p = centro + Vector3.new(math.cos(a) * r, 0, math.sin(a) * r), prio = 2}
    end
    r += 70
  end
  return pts
end

local function shSweep(p, sinEnem)
  if sinEnem >= 1.2 then
    local pr, pp = shPrompt(SHr.centro, CFG.SH.rangoLair, SHkw.listo)
    if pr and pp then shMove(pp + Vector3.new(0, 4, 0), pp); shUse(pr); return end
  end
  local now = os.clock()
  if (not SHr.pts) or now - (SHr.tPts or 0) > 4 then SHr.tPts = now; SHr.pts = shPuntos(SHr.centro) end
  local mejor, bd, bk
  for _, q in ipairs(SHr.pts) do
    local key = string.format("%d_%d", math.floor(q.p.X / 12), math.floor(q.p.Z / 12))
    local visto = SHr.vis[key]
    if (not visto) or now - visto > 35 then
      local d = (q.p - p.Position).Magnitude
      local sc = d + (q.prio == 2 and 60 or 0)
      if (not bd) or sc < bd then mejor, bd, bk = q, sc, key end
    end
  end
  if mejor then
    SHr.vis[bk] = now
    shMove(mejor.p + Vector3.new(0, 4, 0), mejor.p)
    shAttack(mejor.p)
  end
end

local function shAbandon(motivo)
  if SHr.fase ~= "BUSCAR" then
    notify("SH: fuera (" .. tostring(motivo) .. ")")
    SHr.fase = "BUSCAR"; SHr.modelo = nil; SHr.centro = nil; SHr.pts = nil; SHr.vis = {}
    SHr.cooldown = os.clock() + 2.5; SHr.jefe = nil; SHr.prismaOk = nil; SHr.tipo = nil; SHr.contado = nil
    SHr.cacheM, SHr.cacheP = nil, nil
    if SHr.anchor then snap(CFrame.new(SHr.anchor + Vector3.new(0, 25, 0))) end
  end
end

local function shEntrar(m, pos)
  SHr.fase = "ESPEJO"; SHr.modelo = m; SHr.centro = pos
  SHr.t0 = os.clock(); SHr.tIng = 0; SHr.tSin = os.clock()
  SHr.jefe = nil; SHr.prismaOk = nil; SHr.contado = nil; SHr.tipo = nil
  SHr.pts = nil; SHr.vis = {}; SHr.tPts = 0
  CFG.stats.entradas = (CFG.stats.entradas or 0) + 1; persist()
  snap(CFrame.lookAt(pos + Vector3.new(0, 16, 0), pos))
  notify("Lair → " .. tostring(m.Name))
end

local function shBuscarLair(p)
  local now = os.clock()
  if now - (SHr.tCache or 0) > 1.5 then
    SHr.tCache = now
    local best, bd, bpos
    for _, d in ipairs(workspace:GetDescendants()) do
      if d:IsA("Model") or d:IsA("BasePart") then
        local n = d.Name:lower()
        if shHit(n, SHkw.lair) and not shHit(n, SHkw.noTocar) then
          local pos = posOf(d)
          if pos then
            local d2 = (pos - p.Position).Magnitude
            if d2 <= CFG.SH.rango and (not bd or d2 < bd) then best, bd, bpos = d, d2, pos end
          end
        end
      end
    end
    SHr.cacheM, SHr.cacheP = best, bpos
  end
  if SHr.cacheM and SHr.cacheM.Parent then return SHr.cacheM, SHr.cacheP end
  SHr.cacheM, SHr.cacheP = nil, nil
end

local function shLairTick(p)
  local S = CFG.SH
  local sinEnem = os.clock() - (SHr.tSin or SHr.t0)
  local best, bd
  for _, e in ipairs(shHostiles()) do
    local d = (e.pos - SHr.centro).Magnitude
    if d <= S.rangoLair and (not bd or d < bd) then best, bd = e, d end
  end
  if SHr.fase == "ESPEJO" then
    if best then SHr.tSin = os.clock() end
    local pr, pp = shPrompt(SHr.centro, 160, SHkw.espejo)
    if not pr then pr, pp = shPrompt(SHr.centro, 160) end
    if pr and pp then
      shMove(pp + Vector3.new(0, 4, 0), pp)
      if os.clock() - (SHr.tIng or 0) > 0.5 then SHr.tIng = os.clock(); shUse(pr) end
    else shMove(SHr.centro + Vector3.new(0, 14, 0), SHr.centro) end
    if best or os.clock() - SHr.t0 > 10 then SHr.fase = "COPIAS"; SHr.tSin = os.clock(); notify("Lair: copias → pelear") end
    return
  end
  if best then
    SHr.tSin = os.clock()
    local nn = best.name:lower()
    if not SHr.jefe and (shHit(nn, SHkw.jefe) or best.hp >= 4000) then
      SHr.jefe = true; SHr.fase = "JEFE"
      if shHit(nn, SHkw.prisma[S.fruta]) then SHr.prismaOk = true end
      notify("Lair: JEFE → " .. best.name)
    end
    shCombat(best.pos); return
  end
  if SHr.fase == "COPIAS" then
    if sinEnem >= 2.5 then
      SHr.tipo = shTipoPortal()
      if S.soloPrisma and SHr.tipo == "otro" then shAbandon("portal NO " .. S.fruta); return end
      SHr.fase = "LLAVES"; notify("Lair: portal " .. SHr.tipo .. " → llaves/spawners")
    end
    return
  end
  if SHr.fase == "JEFE" and sinEnem >= 3 then SHr.fase = "SALIR"; return end
  if SHr.fase == "LLAVES" or SHr.fase == "JEFE" then shSweep(p, sinEnem); return end
  if SHr.fase == "SALIR" then
    if not SHr.contado then
      SHr.contado = true
      CFG.stats.lairs = (CFG.stats.lairs or 0) + 1
      local pr = (SHr.prismaOk or SHr.tipo == "objetivo")
      if pr then CFG.stats.prisma = (CFG.stats.prisma or 0) + 1 end
      persist()
      notify("★ Lair (" .. CFG.stats.lairs .. ") prisma:" .. (pr and "SÍ" or "no"))
      SHr.t0 = os.clock()
    end
    if os.clock() - SHr.t0 >= 3 then shAbandon("ok") end
  end
end

local shBarco, shBeast = nil, {eng = nil, t0 = 0}
local shEqT = 0
local function shEquip()
  if os.clock() - shEqT < 2 then return end
  shEqT = os.clock()
  local c, h, bp = char(), hum(), LP:FindFirstChild("Backpack")
  if not c or not h or not bp then return end
  local cur = c:FindFirstChildOfClass("Tool")
  if cur and cur.Name:lower():find(CFG.SH.fruta:lower(), 1, true) then return end
  for _, t in ipairs(bp:GetChildren()) do
    if t:IsA("Tool") and t.Name:lower():find(CFG.SH.fruta:lower(), 1, true) then pcall(function() h:EquipTool(t) end) return end
  end
end

local function shNavBoat(p)
  local c = char(); if not c then return nil end
  local h = hum()
  if h and h.SeatPart then
    local m = h.SeatPart:FindFirstAncestorOfClass("Model")
    if m and m ~= c then return m end
  end
  local best, bd
  for _, m in ipairs(workspace:GetChildren()) do
    if m:IsA("Model") and m ~= c and not Players:GetPlayerFromCharacter(m) then
      local n = m.Name:lower()
      if (n:find("boat", 1, true) or n:find("sloop", 1, true) or n:find("brig", 1, true) or n:find("galleon", 1, true)) and not shHit(n, SHkw.barco) then
        local pos = posOf(m)
        if pos then
          local d = (pos - p.Position).Magnitude
          if d <= 220 and (not bd or d < bd) then best, bd = m, d end
        end
      end
    end
  end
  return best
end

local function shMoverBarco(b, delta)
  if not b then return end
  local ok = pcall(function() b:PivotTo(b:GetPivot() + delta) end)
  if not ok then pcall(function() b:SetPrimaryPartCFrame(b:GetPrimaryPartCFrame() + delta) end) end
end

local function shPatrullar(p)
  local S = CFG.SH
  if not SHr.anchor then SHr.anchor = p.Position end
  SHr.ang = (SHr.ang or 0) + S.paso / math.max(S.patrulla, 1)
  local dest = SHr.anchor + Vector3.new(math.cos(SHr.ang) * S.patrulla, 0, math.sin(SHr.ang) * S.patrulla)
  dest = Vector3.new(dest.X, SHr.anchor.Y, dest.Z)
  local h = hum()
  local b = S.moverBarco and shNavBoat(p) or nil
  if b and h and h.SeatPart then
    local bp = posOf(b)
    if bp then shMoverBarco(b, Vector3.new(dest.X - bp.X, 0, dest.Z - bp.Z)) end
  else
    shMove(dest)
    if b then local bp = posOf(b); if bp then shMoverBarco(b, Vector3.new(dest.X - bp.X, 0, dest.Z - bp.Z)) end end
  end
end

local function shBuscarBeast(p)
  local best, bd
  for _, e in ipairs(shHostiles()) do
    if shHit(e.name .. "|" .. (e.model.Parent and e.model.Parent.Name or ""), SHkw.seaBeast) then
      local d = (e.pos - p.Position).Magnitude
      if d <= CFG.SH.rango and (not bd or d < bd) then best, bd = e, d end
    end
  end
  return best
end

local function shBuscarBarco(p)
  local best, bd
  for _, m in ipairs(workspace:GetChildren()) do
    if m:IsA("Model") and m ~= char() and not Players:GetPlayerFromCharacter(m) then
      local n = m.Name:lower()
      if shHit(n, SHkw.barco) and not shHit(n, SHkw.noTocar) then
        local pos = posOf(m)
        if pos then
          local d = (pos - p.Position).Magnitude
          if d <= CFG.SH.rango and (not bd or d < bd) then best, bd = m, d end
        end
      end
    end
  end
  return best
end

local function shTickShip(m)
  local pos = posOf(m); if not pos then return end
  local best, bd
  for _, e in ipairs(shHostiles()) do
    local d = (e.pos - pos).Magnitude
    if d <= 200 and (not bd or d < bd) then best, bd = e, d end
  end
  shCombat(best and best.pos or (pos + Vector3.new(0, 8, 0)))
end

local function shTick()
  local S = CFG.SH
  if not S.on then return end
  local p = hrp(); if not p or not alive() then return end
  shEquip()
  if shBarco and (not shBarco.Parent or not shBarco:IsDescendantOf(workspace)) then
    CFG.stats.ships = (CFG.stats.ships or 0) + 1; shBarco = nil; persist()
    notify("Ship Raid (" .. CFG.stats.ships .. ")")
  end
  if S.lairs and os.clock() >= (SHr.cooldown or 0) then
    if SHr.fase ~= "BUSCAR" then
      if not SHr.modelo or not SHr.modelo.Parent then shAbandon("lair desapareció"); return end
      if os.clock() - SHr.t0 > 320 and SHr.fase ~= "SALIR" then shAbandon("timeout"); return end
      shLairTick(p); return
    end
    local m, pos = shBuscarLair(p)
    if m then shEntrar(m, pos); return end
  end
  if S.seaBeast then
    local bs = shBuscarBeast(p)
    if bs then
      if shBeast.eng ~= bs.model then shBeast.eng = bs.model; shBeast.t0 = os.clock() end
      shCombat(bs.pos); return
    elseif shBeast.eng and os.clock() - shBeast.t0 > 1.5 then
      shBeast.eng = nil
      CFG.stats.beasts = (CFG.stats.beasts or 0) + 1; persist()
      notify("Sea Beast (" .. CFG.stats.beasts .. ")")
    end
  end
  if S.shipRaid then
    local sb = shBuscarBarco(p)
    if sb then shBarco = sb; shTickShip(sb); return end
  end
  shPatrullar(p)
end
job(0.08, shTick)

local function shEscanear()
  local p = hrp(); local base = p and p.Position or Vector3.zero
  print("══════ KORVEXHUB · ESCANEAR (copia nombres raros a CFG.SH / SHkw) ══════")
  local n = 0
  for _, d in ipairs(workspace:GetDescendants()) do
    if d:IsA("Humanoid") and d.Health > 0 and d.RootPart and not Players:GetPlayerFromCharacter(d.Parent) then
      local dist = (d.RootPart.Position - base).Magnitude
      if dist < 1500 then
        print(string.format("[NPC] %-26s padre=%-20s hp=%d dist=%d", tostring(d.Parent.Name), tostring(d.Parent.Parent and d.Parent.Parent.Name), math.floor(d.MaxHealth), math.floor(dist)))
        n += 1; if n >= 25 then break end
      end
    end
  end
  n = 0
  for _, d in ipairs(workspace:GetDescendants()) do
    if d:IsA("ProximityPrompt") or d:IsA("ClickDetector") then
      local pos = posOf(d.Parent)
      if pos and (pos - base).Magnitude < 1500 then
        print(string.format("[%s] %-22s en=%-22s dist=%d", d.ClassName, tostring(d.Name), tostring(d.Parent and d.Parent.Name), math.floor((pos - base).Magnitude)))
        n += 1; if n >= 20 then break end
      end
    end
  end
  n = 0
  for _, ch in ipairs(workspace:GetChildren()) do
    if ch:IsA("Model") then
      local pos = posOf(ch)
      if pos and (pos - base).Magnitude < 1500 then
        print(string.format("[MODEL] %-26s dist=%d", tostring(ch.Name), math.floor((pos - base).Magnitude)))
        n += 1; if n >= 30 then break end
      end
    end
  end
  print("════════════════════════════════════════════════════════════════════════")
end

--// 9 ── UI ──────────────────────────────────────────────────────────────────
local CoreGui = game:GetService("CoreGui")
local ACC = Color3.fromRGB(68, 202, 186)
local function new(cls, props, parent)
  local o = Instance.new(cls)
  for k, v in pairs(props or {}) do o[k] = v end
  if parent then o.Parent = parent end
  return o
end
local function corner(o, r) return new("UICorner", {CornerRadius = UDim.new(0, r or 6)}, o) end

local ui = new("ScreenGui", {Name = "KorvexHub", ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling})
pcall(function()
  if syn and syn.protect_gui then syn.protect_gui(ui) end
end)
ui.Parent = LP:WaitForChild("PlayerGui")  -- FIX Delta: PlayerGui siempre visible

local main = new("Frame", {Size = UDim2.fromOffset(660, 390), Position = UDim2.new(0.5, -330, 0.5, -195), BackgroundColor3 = Color3.fromRGB(24, 26, 32), BorderSizePixel = 0, Parent = ui})
corner(main, 10)
local top = new("Frame", {Size = UDim2.new(1, 0, 0, 30), BackgroundColor3 = Color3.fromRGB(16, 18, 24), BorderSizePixel = 0, Parent = main})
corner(top, 10)

new("TextLabel", {Position = UDim2.fromOffset(12, 0), Size = UDim2.fromOffset(120, 30), BackgroundTransparency = 1, Text = "korvexhub", Font = Enum.Font.GothamBlack, TextSize = 15, TextColor3 = Color3.fromRGB(235, 235, 235), TextXAlignment = Enum.TextXAlignment.Left, Parent = top})
new("TextLabel", {Position = UDim2.fromOffset(132, 0), Size = UDim2.fromOffset(200, 30), BackgroundTransparency = 1, Text = "U31 · dic-2026", Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = ACC, TextXAlignment = Enum.TextXAlignment.Left, Parent = top})
new("TextLabel", {Position = UDim2.new(1, -230, 0, 0), Size = UDim2.fromOffset(130, 30), BackgroundTransparency = 1, Text = "[RightControl]", Font = Enum.Font.Gotham, TextSize = 11, TextColor3 = Color3.fromRGB(120, 120, 130), TextXAlignment = Enum.TextXAlignment.Right, Parent = top})
local minBtn = new("TextButton", {Position = UDim2.new(1, -40, 0, 6), Size = UDim2.fromOffset(30, 18), BackgroundColor3 = Color3.fromRGB(46, 48, 58), Text = "–", Font = Enum.Font.GothamBold, TextSize = 14, TextColor3 = Color3.fromRGB(230, 230, 230), AutoButtonColor = false, Parent = top})
corner(minBtn, 5)
minBtn.MouseButton1Click:Connect(function() main.Visible = not main.Visible end)

local function dragify(bar, obj)
  local s, st, sp
  bar.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then s = true; st = i.Position; sp = obj.Position end end)
  UIS.InputChanged:Connect(function(i)
    if s and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
      local d = i.Position - st
      obj.Position = UDim2.new(sp.X.Scale, sp.X.Offset + d.X, sp.Y.Scale, sp.Y.Offset + d.Y)
    end
  end)
  UIS.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then s = false end end)
end
dragify(top, main)

do
  local free = new("TextLabel", {
    Name = "FREE_USE",
    Position = UDim2.new(1, -102, 0, 6), Size = UDim2.fromOffset(58, 18),
    BackgroundTransparency = 1, Text = "FREE USE",
    Font = Enum.Font.GothamBlack, TextSize = 11,
    TextColor3 = Color3.fromRGB(88, 220, 140),
    TextXAlignment = Enum.TextXAlignment.Right, Parent = top,
  })
  corner(free, 4)
end

local tabBar = new("Frame", {Position = UDim2.fromOffset(10, 36), Size = UDim2.fromOffset(640, 26), BackgroundTransparency = 1, Parent = main})
new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder, Parent = tabBar})
local holder = new("Frame", {Position = UDim2.fromOffset(10, 70), Size = UDim2.fromOffset(640, 312), BackgroundTransparency = 1, Parent = main})
local pages, tbtns = {}, {}
local function mkPage(name, order)
  local b = new("TextButton", {Size = UDim2.fromOffset(72, 26), BackgroundColor3 = Color3.fromRGB(32, 35, 42), Text = name, Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = Color3.fromRGB(200, 205, 212), AutoButtonColor = false, LayoutOrder = order, Parent = tabBar})
  corner(b, 5)
  local pg = new("ScrollingFrame", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3, CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, Visible = false, Parent = holder})
  new("UIListLayout", {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = pg})
  new("UIPadding", {PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4), PaddingTop = UDim.new(0, 2), Parent = pg})
  b.MouseButton1Click:Connect(function()
    for _, p2 in ipairs(pages) do p2.Visible = false end
    for _, bt in ipairs(tbtns) do bt.BackgroundColor3 = Color3.fromRGB(32, 35, 42) end
    pg.Visible = true; b.BackgroundColor3 = Color3.fromRGB(40, 120, 108)
  end)
  pages[#pages + 1] = pg; tbtns[#tbtns + 1] = b
  return pg
end

local function lbl(page, text)
  return new("TextLabel", {Size = UDim2.new(1, -12, 0, 20), BackgroundTransparency = 1, Text = text, Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = ACC, TextXAlignment = Enum.TextXAlignment.Left, Parent = page})
end
local function tog(page, text, key, tbl, cb)
  tbl = tbl or CFG
  local row = new("TextButton", {Size = UDim2.new(1, -12, 0, 28), BackgroundColor3 = Color3.fromRGB(32, 35, 42), Text = "", AutoButtonColor = false, Parent = page})
  corner(row, 5)
  new("TextLabel", {Size = UDim2.new(1, -70, 1, 0), Position = UDim2.fromOffset(10, 0), BackgroundTransparency = 1, Text = text, Font = Enum.Font.GothamSemibold, TextSize = 13, TextColor3 = Color3.fromRGB(228, 228, 228), TextXAlignment = Enum.TextXAlignment.Left, Parent = row})
  local pill = new("Frame", {Size = UDim2.fromOffset(40, 18), Position = UDim2.new(1, -50, 0.5, -9), BackgroundColor3 = Color3.fromRGB(44, 46, 56), Parent = row})
  corner(pill, 9)
  local dot = new("Frame", {Size = UDim2.fromOffset(14, 14), Position = UDim2.fromOffset(2, 2), BackgroundColor3 = Color3.fromRGB(180, 180, 180), Parent = pill})
  corner(dot, 7)
  local on = false
  local function paint()
    pill.BackgroundColor3 = on and ACC or Color3.fromRGB(44, 46, 56)
    dot.BackgroundColor3 = on and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(180, 180, 180)
    dot.Position = on and UDim2.fromOffset(24, 2) or UDim2.fromOffset(2, 2)
  end
  local function set(v)
    on = v and true or false; tbl[key] = on; paint(); persist()
    if cb then pcall(cb, on) end
  end
  row.MouseButton1Click:Connect(function() set(not on) end)
  set(tbl[key])
  return {set = set}
end
local function sld(page, text, key, mn, mx, tbl, cb, scale)
  tbl = tbl or CFG; scale = scale or 1
  local row = new("Frame", {Size = UDim2.new(1, -12, 0, 40), BackgroundColor3 = Color3.fromRGB(32, 35, 42), Parent = page})
  corner(row, 5)
  local cur = math.clamp(math.floor((tonumber(tbl[key]) or mn) * scale + 0.5), mn, mx)
  new("TextLabel", {Position = UDim2.fromOffset(10, 2), Size = UDim2.new(1, -80, 0, 18), BackgroundTransparency = 1, Text = text, Font = Enum.Font.GothamSemibold, TextSize = 13, TextColor3 = Color3.fromRGB(228, 228, 228), TextXAlignment = Enum.TextXAlignment.Left, Parent = row})
  local v = new("TextLabel", {Position = UDim2.new(1, -70, 0, 2), Size = UDim2.fromOffset(60, 18), BackgroundTransparency = 1, Text = tostring(cur), Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = ACC, TextXAlignment = Enum.TextXAlignment.Right, Parent = row})
  local bar = new("Frame", {Position = UDim2.fromOffset(10, 26), Size = UDim2.new(1, -20, 0, 6), BackgroundColor3 = Color3.fromRGB(18, 20, 24), Parent = row})
  corner(bar, 3)
  local fill = new("Frame", {Size = UDim2.new((cur - mn) / (mx - mn), 0, 1, 0), BackgroundColor3 = ACC, Parent = bar})
  corner(fill, 3)
  local dragging = false
  local function apply(x)
    local rel = math.clamp((x - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1), 0, 1)
    local nv = math.floor(mn + rel * (mx - mn) + 0.5)
    tbl[key] = nv / scale; v.Text = tostring(nv); fill.Size = UDim2.new(rel, 0, 1, 0)
    persist(); if cb then pcall(cb, nv / scale) end
  end
  bar.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dragging = true; apply(i.Position.X) end end)
  UIS.InputChanged:Connect(function(i) if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then apply(i.Position.X) end end)
  UIS.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dragging = false end end)
end
local function dd(page, text, key, opts, tbl, cb)
  tbl = tbl or CFG
  local row = new("TextButton", {Size = UDim2.new(1, -12, 0, 28), BackgroundColor3 = Color3.fromRGB(32, 35, 42), Text = "", AutoButtonColor = false, Parent = page})
  corner(row, 5)
  local l = new("TextLabel", {Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -16, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamSemibold, TextSize = 13, TextColor3 = Color3.fromRGB(228, 228, 228), TextXAlignment = Enum.TextXAlignment.Left, Parent = row})
  local idx = 1
  for i, o in ipairs(opts) do if tostring(o) == tostring(tbl[key]) then idx = i break end end
  if tbl[key] == nil or tbl[key] == "" then tbl[key] = opts[idx] end
  local function paint() l.Text = text .. "  ▸ " .. tostring(tbl[key]) end
  local function apply(i)
    idx = ((i - 1) % #opts) + 1; tbl[key] = opts[idx]; paint(); persist()
    if cb then pcall(cb, tbl[key]) end
  end
  paint()
  row.MouseButton1Click:Connect(function() apply(idx + 1) end)
  row.MouseButton2Click:Connect(function() apply(idx - 1) end)
end
local function txt(page, text, key, tbl)
  tbl = tbl or CFG
  local row = new("Frame", {Size = UDim2.new(1, -12, 0, 28), BackgroundColor3 = Color3.fromRGB(32, 35, 42), Parent = page})
  corner(row, 5)
  new("TextLabel", {Position = UDim2.fromOffset(10, 0), Size = UDim2.fromOffset(150, 28), BackgroundTransparency = 1, Text = text, Font = Enum.Font.GothamSemibold, TextSize = 13, TextColor3 = Color3.fromRGB(228, 228, 228), TextXAlignment = Enum.TextXAlignment.Left, Parent = row})
  local box = new("TextBox", {Position = UDim2.new(1, -150, 0, 3), Size = UDim2.fromOffset(140, 22), BackgroundColor3 = Color3.fromRGB(18, 20, 24), Text = tostring(tbl[key] or ""), Font = Enum.Font.Gotham, TextSize = 12, TextColor3 = Color3.fromRGB(230, 230, 230), PlaceholderText = "...", ClearTextOnFocus = false, Parent = row})
  corner(box, 4)
  box.FocusLost:Connect(function() tbl[key] = box.Text; persist(); notify(text .. ": " .. box.Text) end)
end
local function btn(page, text, cb)
  local b = new("TextButton", {Size = UDim2.new(1, -12, 0, 28), BackgroundColor3 = ACC, Text = text, Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = Color3.fromRGB(12, 16, 18), AutoButtonColor = false, Parent = page})
  corner(b, 5)
  b.MouseButton1Click:Connect(function() pcall(cb) end)
  return b
end

--// 10 ── PESTAÑAS ───────────────────────────────────────────────────────────
local farm  = mkPage("Farm", 1)
local items = mkPage("Items", 2)
local raid  = mkPage("Raid", 3)
local race  = mkPage("Raza", 4)
local pvp   = mkPage("PvP", 5)
local shPg  = mkPage("Shard", 6)
local misc  = mkPage("Misc", 7)
pages[1].Visible = true; tbtns[1].BackgroundColor3 = Color3.fromRGB(40, 120, 108)

lbl(farm, "Farm Level")
tog(farm, "Auto Farm", "AutoFarm")
dd(farm, "Modo", "FarmMode", {"Level", "Fruit", "Melee", "Sword", "Gun"})
tog(farm, "Fast Attack", "FastAttack")
dd(farm, "Velocidad", "AttackMode", {"Super Fast", "Fast", "Smooth"})
txt(farm, "Arma", "Weapon")
lbl(farm, "Boss")
local bossNames = {}
for _, b in ipairs(BOSS) do bossNames[#bossNames + 1] = b[1] end
dd(farm, "Boss", "Boss", bossNames)
tog(farm, "Todos los Boss", "BossAll")
tog(farm, "Boss Hop", "BossHop")
tog(farm, "All Hop", "AllHop")
lbl(farm, "Huesos / Skills")
tog(farm, "Farm Bone", "FarmBone")
tog(farm, "Comprar Sorpresa", "BoneBuy")
sld(farm, "Vida mín. % (fruta)", "MinHealth", 1, 40)
tog(farm, "Skill Z", "SkillZ"); tog(farm, "Skill X", "SkillX"); tog(farm, "Skill C", "SkillC"); tog(farm, "Skill V", "SkillV")
tog(farm, "Farm Ken", "FarmKen"); tog(farm, "Ken Hop", "KenHop"); tog(farm, "Ken V2", "KenV2", CFG, function(v) if v then CFG.FarmKen = true end end)
lbl(farm, "Stats")
tog(farm, "Melee", "MeleeStat"); tog(farm, "Defensa", "DefStat"); tog(farm, "Espada", "SwordStat"); tog(farm, "Arma", "GunStat"); tog(farm, "Fruta", "FruitStat")
sld(farm, "Puntos por tick", "Points", 1, 10)
lbl(farm, "Combate")
tog(farm, "Auto Buso", "AutoBuso"); tog(farm, "Auto Ken", "AutoKen"); tog(farm, "No Clip", "NoClip")
tog(farm, "Show Damage", "ShowDamage"); tog(farm, "Anti AFK", "AntiAFK"); tog(farm, "Rejoin", "Rejoin")

local HUNT_UI = {
  {"Saber", "Saber"}, {"Pole", "Pole V1"}, {"Rengoku", "Rengoku"}, {"Trident", "Dragon Trident"},
  {"TwinHooks", "Twin Hooks"}, {"Canvander", "Canvander"}, {"Buddy", "Buddy Sword"}, {"Spikey", "Spikey Trident"},
  {"PaleScarf", "Pale Scarf"}, {"Hallow", "Hallow Essence"}, {"DarkDagger", "Dark Dagger"}, {"Valkyrie", "Valkyrie Helmet"},
  {"Acidum", "Acidum Rifle"}, {"Serpent", "Serpent Bow"}, {"SwanGlass", "Swan Glass"}, {"DarkCoat", "Dark Coat"},
  {"Yama", "Yama"}, {"Tushita", "Tushita"}, {"TTK", "True Triple Katana"}, {"MeleeV2", "Melee V2"}, {"Race", "Raza V3"},
}
lbl(items, "Hunts · Armas · Accesorios")
for _, h in ipairs(HUNT_UI) do tog(items, h[2], h[1], CFG.Hunt) end
tog(items, "Encadenar (NextHunt)", "NextHunt")

lbl(raid, "Raid")
tog(raid, "Auto Raid", "Raid")
tog(raid, "Raid Hop", "RaidHop")
tog(raid, "Auto Awaken", "RaidAwaken")
tog(raid, "Next Islands", "RaidNext")
tog(raid, "Sacar fruta del inventario", "RaidFruitInv")
dd(raid, "Mapa", "RaidMap", {"Flame", "Ice", "Sand", "Dark", "Magma", "Rumble", "Light", "Quake", "Human: Buddha", "Bird: Phoenix"})

lbl(race, "Raza V3")
tog(race, "Auto Raza V3", "RaceOn")
dd(race, "Raza objetivo", "Race", {"Mink", "Human", "Skypiea", "Fishman"})
tog(race, "Reroll si no es la raza", "RaceNext")
tog(race, "Hop si no hay", "RaceHop")

lbl(pvp, "Movimiento")
tog(pvp, "Fly (WASD)", "Fly")
sld(pvp, "Velocidad", "Speed", 8, 120)
lbl(pvp, "PvP")
tog(pvp, "Aimbot cámara", "Aimbot")
tog(pvp, "Skill Aim (MousePos)", "SkillAim")
tog(pvp, "PvP ON", "PvP")
txt(pvp, "Objetivo", "Target")

lbl(shPg, "KORVEXHUB · SHARD")
tog(shPg, "Shard ON (RightShift)", "on", CFG.SH)
dd(shPg, "Fruta", "fruta", {"Venom", "Dragon"}, CFG.SH)
tog(shPg, "Sea Beast", "seaBeast", CFG.SH)
tog(shPg, "Ship Raid", "shipRaid", CFG.SH)
tog(shPg, "Lairs", "lairs", CFG.SH)
tog(shPg, "Solo prisma", "soloPrisma", CFG.SH)
tog(shPg, "M1", "m1", CFG.SH)
tog(shPg, "V (transform)", "v", CFG.SH)
tog(shPg, "Mover barco", "moverBarco", CFG.SH)
sld(shPg, "Altura", "altura", 4, 30, CFG.SH)
sld(shPg, "Rango búsqueda", "rango", 400, 2500, CFG.SH)
sld(shPg, "Rango Lair", "rangoLair", 250, 1200, CFG.SH)
sld(shPg, "Patrulla", "patrulla", 150, 900, CFG.SH)
sld(shPg, "Combo (x0.1 s)", "cadaCombo", 4, 30, CFG.SH, nil, 10)
sld(shPg, "M1 (x0.01 s)", "cadaM1", 10, 80, CFG.SH, nil, 100)
sld(shPg, "V cada (s)", "cadaV", 3, 20, CFG.SH)
btn(shPg, "ESCANEAR (imprime en F9)", shEscanear)

lbl(misc, "Servidor")
btn(misc, "Hop servidor", function() hopServer() end)
btn(misc, "Rejoin", function() rejoin() end)
btn(misc, "Mundo 1", function() inv("TravelMain") end)
btn(misc, "Mundo 2", function() inv("TravelDressrosa") end)
btn(misc, "Mundo 3", function() inv("TravelZou") end)
btn(misc, "Canjear códigos", function()
  if not CommF then notify("CommF no disponible"); return end
  local CODES = {"Sub2Fer999", "Enyu_is_Pro", "Magicbus", "JCWK", "Starcodeheo", "Bluxxy", "THEGREATACE", "SUB2GAMERROBOT_EXP1", "StrawHatMaine", "Sub2OfficialNoobie", "SUB2NOOBMASTER123", "Sub2Daigrock", "Axiore", "TantaiGaming", "STRAWHATMAINE"}
  for _, c2 in ipairs(CODES) do pcall(function() inv("RedeemCode", c2) end) task.wait(0.25) end
  notify("Códigos canjeados")
end)
lbl(misc, "Visual / Debug")
tog(misc, "White Screen (3D off)", "WhiteScreen")
tog(misc, "ESP Jugadores", "Players", CFG.ESP)
tog(misc, "ESP Cofres", "Chests", CFG.ESP)
tog(misc, "Debug (warn en consola)", "Debug")
btn(misc, "FPS Booster", function()
  pcall(function()
    local l = game:GetService("Lighting")
    local t = workspace:FindFirstChildOfClass("Terrain")
    if t then t.WaterWaveSize = 0; t.WaterWaveSpeed = 0; t.WaterReflectance = 0; t.WaterTransparency = 0 end
    l.GlobalShadows = false; l.FogEnd = 9e9
    for _, e in ipairs(l:GetChildren()) do if e:IsA("PostEffect") then e.Enabled = false end end
    for _, v in ipairs(workspace:GetDescendants()) do
      if v:IsA("BasePart") then v.Material = Enum.Material.Plastic; v.Reflectance = 0
      elseif v:IsA("Decal") then v.Transparency = 1
      elseif v:IsA("ParticleEmitter") or v:IsA("Trail") then v.Lifetime = NumberRange.new(0, 0)
      elseif v:IsA("Fire") or v:IsA("Smoke") or v:IsA("Sparkles") or v:IsA("PointLight") then v.Enabled = false end
    end
  end)
  notify("FPS Booster aplicado")
end)

--// 11 ── HUD FLOTANTE ───────────────────────────────────────────────────────
local hud = new("Frame", {Size = UDim2.fromOffset(268, 132), Position = UDim2.new(0, 16, 0.60, 0), BackgroundColor3 = Color3.fromRGB(16, 18, 24), BorderSizePixel = 0, Parent = ui})
corner(hud, 10)
local hudTitle = new("TextLabel", {Size = UDim2.new(1, -16, 0, 22), Position = UDim2.fromOffset(10, 4), BackgroundTransparency = 1, Text = "SHARD HUNTER · U31  (arrastra)", Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = Color3.fromRGB(245, 245, 245), TextXAlignment = Enum.TextXAlignment.Left, Parent = hud})
local function hbtn(t, x, y, w, cb)
  local b = new("TextButton", {Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, 24), BackgroundColor3 = Color3.fromRGB(40, 44, 54), Text = t, Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = Color3.fromRGB(240, 240, 240), AutoButtonColor = false, Parent = hud})
  corner(b, 6)
  b.MouseButton1Click:Connect(cb)
  return b
end
local hOn = hbtn("● ON", 10, 30, 72, function() CFG.SH.on = not CFG.SH.on; persist() end)
local hFr = hbtn("Fruta: " .. tostring(CFG.SH.fruta), 88, 30, 100, function() CFG.SH.fruta = (CFG.SH.fruta == "Venom") and "Dragon" or "Venom"; persist() end)
hbtn("ESCANEAR", 194, 30, 64, shEscanear)
local hEstado = new("TextLabel", {Position = UDim2.fromOffset(10, 60), Size = UDim2.new(1, -20, 0, 30), BackgroundTransparency = 1, Font = Enum.Font.Gotham, TextSize = 11, TextColor3 = Color3.fromRGB(205, 210, 218), TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, TextWrapped = true, Text = "", Parent = hud})
local hStats = new("TextLabel", {Position = UDim2.fromOffset(10, 94), Size = UDim2.new(1, -20, 0, 16), BackgroundTransparency = 1, Font = Enum.Font.Gotham, TextSize = 11, TextColor3 = Color3.fromRGB(170, 175, 185), TextXAlignment = Enum.TextXAlignment.Left, Text = "", Parent = hud})
local hMeta = new("TextLabel", {Position = UDim2.fromOffset(10, 110), Size = UDim2.new(1, -20, 0, 16), BackgroundTransparency = 1, Font = Enum.Font.Gotham, TextSize = 11, TextColor3 = Color3.fromRGB(170, 175, 185), TextXAlignment = Enum.TextXAlignment.Left, Text = "", Parent = hud})
dragify(hudTitle, hud)
job(0.25, function()
  hOn.Text = CFG.SH.on and "● ON" or "○ OFF"
  hOn.BackgroundColor3 = CFG.SH.on and Color3.fromRGB(26, 110, 70) or Color3.fromRGB(46, 48, 58)
  hFr.Text = "Fruta: " .. tostring(CFG.SH.fruta)
  hStats.Text = string.format("Beasts %d · Ships %d · Lairs %d · PRISMA %d", CFG.stats.beasts or 0, CFG.stats.ships or 0, CFG.stats.lairs or 0, CFG.stats.prisma or 0)
  local m = METAS[CFG.SH.fruta] or METAS.Venom
  hMeta.Text = string.format("Meta %s: N %d · A %d · V %d · B %d · P %d", CFG.SH.fruta, m.naranja, m.amarillo, m.verde, m.azul, m.prisma)
  hEstado.Text = "▸ " .. tostring(SHr.fase or "BUSCAR") .. (CFG.SH.on and " · activo" or " · pausado")
end)

--// 12 ── HOTKEYS ────────────────────────────────────────────────────────────
local keys = {w = false, a = false, s = false, d = false}
UIS.InputBegan:Connect(function(i, gp)
  if gp then return end
  if i.KeyCode == Enum.KeyCode.RightControl then main.Visible = not main.Visible; return end
  if i.KeyCode == Enum.KeyCode.RightShift then CFG.SH.on = not CFG.SH.on; persist(); notify("Shard " .. (CFG.SH.on and "ON" or "OFF")); return end
  if UIS:GetFocusedTextBox() then return end
  if i.KeyCode == Enum.KeyCode.W then keys.w = true
  elseif i.KeyCode == Enum.KeyCode.A then keys.a = true
  elseif i.KeyCode == Enum.KeyCode.S then keys.s = true
  elseif i.KeyCode == Enum.KeyCode.D then keys.d = true end
end)
UIS.InputEnded:Connect(function(i)
  if i.KeyCode == Enum.KeyCode.W then keys.w = false
  elseif i.KeyCode == Enum.KeyCode.A then keys.a = false
  elseif i.KeyCode == Enum.KeyCode.S then keys.s = false
  elseif i.KeyCode == Enum.KeyCode.D then keys.d = false end
end)

--// 13 ── FEATURES (jobs) ────────────────────────────────────────────────────
local flyBody, flyGyro
local function stopFly()
  if flyBody then flyBody:Destroy() end
  if flyGyro then flyGyro:Destroy() end
  flyBody, flyGyro = nil, nil
  local h = hum(); if h then h.PlatformStand = false end
end
local function startFly(p)
  stopFly()
  local bp = Instance.new("BodyPosition"); bp.MaxForce = Vector3.new(1e9, 1e9, 1e9); bp.Position = p.Position; bp.Parent = p
  local bg = Instance.new("BodyGyro"); bg.MaxTorque = Vector3.new(9e9, 9e9, 9e9); bg.CFrame = p.CFrame; bg.Parent = p
  flyBody, flyGyro = bp, bg
end
job(0.05, function()
  if not CFG.Fly then if flyBody then stopFly() end return end
  local p, h = hrp(), hum()
  if not p or not h then return end
  if not flyBody or flyBody.Parent ~= p then startFly(p) end
  h.PlatformStand = true
  local cam = workspace.CurrentCamera
  local move = Vector3.zero
  if keys.w then move = move + cam.CFrame.LookVector end
  if keys.s then move = move - cam.CFrame.LookVector end
  if keys.d then move = move + cam.CFrame.RightVector end
  if keys.a then move = move - cam.CFrame.RightVector end
  if move.Magnitude > 0 then flyBody.Position = flyBody.Position + move.Unit * ((CFG.Speed or 15) * 0.4) end
  flyGyro.CFrame = cam.CFrame
end)

job(0.05, function()
  if not CFG.NoClip then return end
  local c = char(); if not c then return end
  for _, v in ipairs(c:GetChildren()) do if v:IsA("BasePart") then v.CanCollide = false end end
end)
job(1, function()
  if not CFG.AutoBuso then return end
  local c = char(); if c and not c:FindFirstChild("HasBuso") then inv("Buso") end
end)
job(5, function()
  if not CFG.AutoKen or not CommE then return end
  pcall(function() CommE:FireServer("Ken", true) end)
end)
local lastSD, lastWS
job(0.4, function()
  if lastSD ~= CFG.ShowDamage then lastSD = CFG.ShowDamage; pcall(function() RS.Assets.GUI.DamageCounter.Enabled = CFG.ShowDamage end) end
  if lastWS ~= CFG.WhiteScreen then lastWS = CFG.WhiteScreen; pcall(function() game:GetService("RunService"):Set3dRenderingEnabled(not CFG.WhiteScreen) end) end
end)
job(0.5, function()
  if (tonumber(stat("Points")) or 0) <= 0 then return end
  local n = CFG.Points or 3
  if CFG.MeleeStat then inv("AddPoint", "Melee", n) end
  if CFG.DefStat then inv("AddPoint", "Defense", n) end
  if CFG.SwordStat then inv("AddPoint", "Sword", n) end
  if CFG.GunStat then inv("AddPoint", "Gun", n) end
  if CFG.FruitStat then inv("AddPoint", "Demon Fruit", n) end
end)
job(1, function()
  if not CFG.BoneBuy then return end
  inv("Bones", "Check"); inv("Bones", "Buy", 1, 1)
end)
job(2, function()
  if not (CFG.FarmKen or CFG.KenHop or CFG.KenV2) then return end
  CFG.AutoFarm = true
  if CFG.KenHop and alive() then
    local p = hrp(); local e = workspace:FindFirstChild("Enemies"); local any = false
    if e and p then
      for _, v in ipairs(e:GetChildren()) do
        local h = v:FindFirstChildOfClass("Humanoid")
        if h and h.Health > 0 and v:FindFirstChild("HumanoidRootPart") and (v.HumanoidRootPart.Position - p.Position).Magnitude < 900 then any = true break end
      end
    end
    if not any then hopServer() end
  end
end)
local prevTimer = false
job(0.6, function()
  if CFG.PvP then inv("EnablePvp") end
  if not CFG.Raid then return end
  if not alive() then return end
  local m = mainGui(); local timer = m and m:FindFirstChild("Timer")
  local running = timer and timer.Visible
  if prevTimer and not running and CFG.RaidAwaken then
    inv("Awakener", "Check"); inv("Awakener", "Awaken")
  end
  prevTimer = running and true or false
  if running then
    if CFG.RaidNext then
      local wo = workspace:FindFirstChild("_WorldOrigin")
      local locs = wo and wo:FindFirstChild("Locations")
      local p = hrp()
      if locs and p then
        for i = 5, 1, -1 do
          local isl = locs:FindFirstChild("Island " .. i)
          if isl and isl:IsA("BasePart") and (isl.Position - p.Position).Magnitude <= 2300 then
            snap(isl.CFrame * CFrame.new(0, 70, 0)); break
          end
        end
      end
    end
    local e = workspace:FindFirstChild("Enemies")
    if e then
      for _, v in ipairs(e:GetChildren()) do
        local h = v:FindFirstChildOfClass("Humanoid")
        if h and h.Health > 0 and v:FindFirstChild("HumanoidRootPart") then engage(v, "Level") end
      end
    end
    return
  end
  if CFG.RaidFruitInv then
    local fr = inv("getInventoryFruits")
    if type(fr) == "table" then for _, f in ipairs(fr) do if type(f) == "table" and f.Name then inv("LoadFruit", f.Name) break end end end
  end
  local chip = LP.Backpack:FindFirstChild("Special Microchip") or (char() and char():FindFirstChild("Special Microchip"))
  if not chip then
    inv("RaidsNpc", "Select", CFG.RaidMap)
    task.wait(0.3)
    local sum
    if World == 2 then
      local mp = workspace:FindFirstChild("Map")
      local ci = mp and mp:FindFirstChild("CircleIsland")
      sum = ci and ci:FindFirstChild("RaidSummon2")
    elseif World == 3 then
      local mp = workspace:FindFirstChild("Map")
      local bc = mp and mp:FindFirstChild("Boat Castle")
      sum = bc and bc:FindFirstChild("RaidSummon2")
    end
    local cd = sum and sum:FindFirstChild("Button") and sum.Button:FindFirstChild("Main") and sum.Button.Main:FindFirstChildOfClass("ClickDetector")
    if cd and type(fireclickdetector) == "function" then pcall(fireclickdetector, cd) end
    if CFG.RaidHop then hopServer() end
  end
end)
job(0.8, function()
  if not CFG.RaceOn then return end
  local race = tostring(stat("Race") or "")
  if race ~= CFG.Race then
    if CFG.RaceNext and (tonumber(stat("Fragments")) or 0) >= 3000 then inv("BlackbeardReward", "Reroll", "2") end
    return
  end
  local c = char()
  local function has(n) local b = LP.Backpack; return b:FindFirstChild(n) or (c and c:FindFirstChild(n)) end
  if inv("Alchemist", "1") ~= -2 then
    inv("Alchemist", "1"); inv("Alchemist", "2")
    if not has("Flower 1") and workspace:FindFirstChild("Flower1") then snap(workspace.Flower1.CFrame)
    elseif not has("Flower 2") and workspace:FindFirstChild("Flower2") then snap(workspace.Flower2.CFrame)
    elseif not has("Flower 3") then
      local l = findEnemy("Marine Captain [Lv. 900]")
      if #l > 0 then for _, v in ipairs(l) do engage(v, "Level") end else tweenTo(CFrame.new(-2335.2, 79.8, -3245.9)) end
    elseif has("Flower 1") and has("Flower 2") and has("Flower 3") then
      inv("Alchemist", "1"); inv("Alchemist", "3")
    else tweenTo(CFrame.new(-379.7, 73.0, 304.8)) end
  elseif inv("Wenlocktoad", "1") == -2 then
    notify("Raza V3 completada ✓"); CFG.RaceOn = false; persist()
  else
    inv("Wenlocktoad", "1"); inv("Wenlocktoad", "2"); inv("Wenlocktoad", "3")
    local l = findEnemy("Don Swan [Lv. 1000] [Boss]")
    if #l > 0 then for _, v in ipairs(l) do engage(v, "Level") end else tweenTo(CFrame.new(2288.8, 15.2, 863.0)) end
  end
end)
job(0.1, function()
  if not (CFG.Aimbot or CFG.SkillAim) then return end
  local t = CFG.Target ~= "" and Players:FindFirstChild(CFG.Target)
  local c = t and t.Character
  local r = c and c:FindFirstChild("HumanoidRootPart")
  if not r then return end
  if CFG.Aimbot then
    local cam = workspace.CurrentCamera
    if cam then cam.CFrame = CFrame.lookAt(cam.CFrame.Position, r.Position) end
  end
  if CFG.SkillAim then
    local ch = char(); local tool = ch and ch:FindFirstChildOfClass("Tool")
    local mp = tool and tool:FindFirstChild("MousePos")
    if mp then mp.Value = r.Position end
  end
end)

local ESP_TAG = "KORVEX_ESP"
local function espEnsure(parent, txt_, col)
  if not parent then return end
  local bb = parent:FindFirstChild(ESP_TAG)
  if not bb then
    bb = new("BillboardGui", {Name = ESP_TAG, Size = UDim2.fromOffset(120, 26), StudsOffset = Vector3.new(0, 2.5, 0), AlwaysOnTop = true, Parent = parent})
    new("TextLabel", {Name = "T", Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = col, TextStrokeTransparency = 0.4, Text = txt_, Parent = bb})
  else
    bb.T.Text = txt_
  end
end
local espWas = false
job(0.35, function()
  if not (CFG.ESP.Players or CFG.ESP.Chests) then
    if espWas then
      espWas = false
      for _, v in ipairs(workspace:GetDescendants()) do
        local g2 = v:FindFirstChild(ESP_TAG)
        if g2 then g2:Destroy() end
      end
    end
    return
  end
  espWas = true
  if CFG.ESP.Players then
    for _, pl in ipairs(Players:GetPlayers()) do
      if pl ~= LP then
        local ch = pl.Character; local hd = ch and ch:FindFirstChild("Head")
        local hm = ch and ch:FindFirstChildOfClass("Humanoid")
        if hd and hm then espEnsure(hd, pl.Name .. " | " .. math.floor(hm.Health) .. "hp", Color3.fromRGB(255, 90, 90)) end
      end
    end
  end
  if CFG.ESP.Chests then
    for _, v in ipairs(workspace:GetChildren()) do
      if v:IsA("BasePart") and (v.Name == "Chest1" or v.Name == "Chest2" or v.Name == "Chest3") then
        espEnsure(v, v.Name, Color3.fromRGB(255, 214, 80))
      end
    end
  end
end)

--// 14 ── NOTIFICACIÓN + LIMPIEZA ───────────────────────────────────────────
pcall(function()
  local G = (getgenv and getgenv()) or _G
  G.__KORVEX = {destroy = function()
    KILLED = true
    stopFly()
    pcall(function() ui:Destroy() end)
  end}
end)

pcall(function() pcall(loadstring("return 1")) end)
notify("korvexhub listo · RC = UI · RShift = Shard")
print("[korvexhub] cargado · dic-2026 · RightControl=UI · RightShift=Shard")

--// 15 ── DELTA / ANDROID SHIM ───────────────────────────────────────────────
local MOBILE = true

tap = function(k)
  if type(keypress) == "function" and type(keyrelease) == "function" then
    local code = string.byte(tostring(k))
    pcall(keypress, code); task.wait(0.04); pcall(keyrelease, code); return
  end
  if type(virtual_press) == "function" then pcall(virtual_press, string.byte(tostring(k))) return end
  local kc = KEYMAP[tostring(k)]
  if kc then pcall(function()
    VIM:SendKeyEvent(true, kc, false, game); task.wait(0.03)
    VIM:SendKeyEvent(false, kc, false, game)
  end) end
end

local _atk, _vuT = atk, 0
atk = function()
  _atk()
  if os.clock() - _vuT < 0.25 then return end
  _vuT = os.clock()
  pcall(function()
    if type(touchsimulation) == "function" then
      touchsimulation("Move", Vector2.new(640, 400))
      touchsimulation("Click", Vector2.new(640, 400))
      return
    end
    VU:CaptureController(); VU:ClickButton1(Vector2.new(1280, 600))
  end)
end

if not hasFS() then CFG.Debug = false end

if MOBILE then
  local vs = workspace.CurrentCamera.ViewportSize
  local sc = math.clamp(math.min(vs.X / 720, vs.Y / 460), 0.55, 1)
  local s1 = Instance.new("UIScale"); s1.Scale = sc; s1.Parent = main
  local s2 = Instance.new("UIScale"); s2.Scale = sc; s2.Parent = hud
  main.Position = UDim2.new(0.5, -330 * sc, 0.5, -195 * sc)
  notify("Delta/Android · UI " .. math.floor(sc * 100) .. "%")
end
