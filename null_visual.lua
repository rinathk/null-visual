-- Null visual | Full Build (Weather, Visuals, ESP, Cosmetics, Emotes, FPS, Misc)

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Stats = game:GetService("Stats")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local camera = Workspace.CurrentCamera
local terrain = Workspace.Terrain

local NV = { Orig = {}, Presets = {}, FX = {}, Cosm = {}, FPS = {}, ESP = {}, UI = {}, Macro = {} }

-- Очистка старых копий
for _, name in ipairs({ "NullVisualsUI", "AtmosphereAndMusicUI" }) do
	local oldUi = playerGui:FindFirstChild(name)
	if oldUi then oldUi:Destroy() end
end
for _, name in ipairs({ "NullVisualsEffects", "ClientVisualEffects" }) do
	local oldEffects = Workspace:FindFirstChild(name)
	if oldEffects then oldEffects:Destroy() end
end
pcall(function() RunService:UnbindFromRenderStep("NullVisuals_AspectRatio") end)

NV.Orig.Lighting = {
	ClockTime = Lighting.ClockTime,
	Brightness = Lighting.Brightness,
	Ambient = Lighting.Ambient,
	OutdoorAmbient = Lighting.OutdoorAmbient,
	EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale,
	EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale,
	ShadowSoftness = Lighting.ShadowSoftness,
	ExposureCompensation = Lighting.ExposureCompensation,
	FogEnd = Lighting.FogEnd,
	FogStart = Lighting.FogStart,
	FogColor = Lighting.FogColor,
	GlobalShadows = Lighting.GlobalShadows,
}

NV.Orig.Water = {
	WaterWaveSize = terrain.WaterWaveSize,
	WaterWaveSpeed = terrain.WaterWaveSpeed,
	WaterReflectance = terrain.WaterReflectance,
	WaterTransparency = terrain.WaterTransparency,
}

NV.Orig.Camera = {
	CameraMode = player.CameraMode,
	MinZoom = player.CameraMinZoomDistance,
	MaxZoom = player.CameraMaxZoomDistance,
}

-- ==========================================
-- КОНФИГ ПО УМОЛЧАНИЮ
-- ==========================================
local DEFAULT_CONFIG = {
	weather = "Clear",        -- "Clear", "Snow", "Leaves", "Fog"
	skyMode = "clear",        -- "clear", "clouds", "overcast", "storm"
	timeMode = "keep",        -- "keep", "day", "sunset", "night"
	ultraMode = false,
	density = 1.0,            -- 0.2 .. 2.5
	wind = 1.0,               -- 0.0 .. 3.0
	liveGusts = true,
	motionBlur = false,
	blurStrength = 2.0,       -- 0.5 .. 6.0
	mouseThreshold = 0.8,     -- 0.3 .. 4.0
	gamma = 0.0,              -- -0.50 .. 0.80
	palette = "auto",         -- "auto", "warm", "cold", "cinema", "vibrant"
	auraColor = "purple",     -- "purple", "cyan", "rose", "emerald", "gold", "white", "rainbow"
	softBloom = false,
	particles = true,
	playerGlow = true,
	orbitTrails = true,
	aurora = false,
	blackHole = false,
	starrySky = false,
	lang = "RU",              -- "RU", "EN"
	uiScale = 1.0,            -- 0.6 .. 1.35
	fontSize = 0,             -- -1, 0, 2
	fontStyle = "modern",     -- "modern", "cosmic", "cyber", "mono", "soft"
	antiAfk = false,
	macroEnabled = false,
	macroMode = "toggle",     -- "toggle", "hold"
	macroAction = "jump",     -- "jump", "click", "key"
	macroTriggerKey = Enum.KeyCode.V,
	macroTargetKey = Enum.KeyCode.E,
	macroInterval = 0.2,      -- 0.05 .. 2.0 сек
	espEnabled = false,
	espChams = true,
	espOutline = true,
	espAlwaysOnTop = true,
	espNames = true,
	espTeamCheck = false,
	espColorPreset = "purple", -- "purple", "cyan", "rose", "emerald", "gold", "rainbow", "team"
	espFillAlpha = 0.55,      -- 0.0 .. 1.0
	espMaxDist = 500,         -- 50 .. 2000
	espSparkles = false,
	espGlowLight = false,
	espOrbitTrails = false,
	fpsCap = 0,               -- 0 = default, 60, 120, 144, 240, 999
	fpsNoShadows = false,
	fpsLowTextures = false,
	fpsNoWorldFx = false,
	fpsLowWater = false,
	fpsMinQuality = false,
	fpsDisable3D = false,
	fpsFastFlags = false,
	fpsNetFlags = false,
	cosmHand = "none",        -- "none", "karambit", "butterfly", "m9"
	cosmColor = "purple",     -- "purple", "cyan", "rose", "gold", "emerald", "white", "rainbow"
	cosmAutoSpin = false,
	cosmSpinSpeed = 1.0,      -- 0.4 .. 3.0
	cosmScale = 1.0,          -- 0.6 .. 1.6
	cosmWingGlow = true,
	catalogWingsId = 0,
	catalogHatId = 0,
	catalogHairId = 0,
	catalogFaceId = 0,
	catalogWeaponId = 0,
	catalogBackId = 0,
	catalogShoulderId = 0,
	catalogSkinKey = "none",
	skinKorblox = false,
	skinHeadless = false,
	-- Доп. визуалы Null visual
	purpleAmbience = false,
	worldShaders = false,
	shaderRelief = 50,        -- 0 .. 100
	shaderGloss = 60,         -- 0 .. 100
	jumpGhosts = false,
	jumpCircle = false,
	targetRing = false,
	hitFlash = false,
	dmgNumbers = false,
	hitParticles = false,
	hitParticleStyle = "stars", -- "stars", "hearts", "cross", "bolts", "skulls", "sparks"
	hitParticleSize = 1.5,    -- 0.6 .. 3.0
	projTrails = false,
	killFx = false,
	hitSound = false,
	hitSoundPreset = "bell",  -- "bell", "bullet", "wood", "moan", "crystal", "metal"
	streamMode = false,
	miniChar = false,
	verityPet = false,
	hudKeys = false,
	smoothTab = false,
	hudHotkeys = true,
	toastEnabled = true,
	bindMenuKey = Enum.KeyCode.M,
	bindInspectKey = Enum.KeyCode.F,
	bindFpKey = Enum.KeyCode.G,
	bindEspKey = false,
	bindPointersKey = Enum.KeyCode.R,
	bindAspectKey = Enum.KeyCode.Z,
	bindFullBrightKey = Enum.KeyCode.B,
	fpViewmodel = false,
	csGloves = "default",
	csArmsModel = "clock_gloves",
	espPointers = false,
	shaderHands = false,
	vmOffsetX = 0.0,
	vmOffsetY = 0.0,
	vmOffsetZ = 0.0,
	vmScale = 1.0,
	aspectRatio = "16:9",
	fullBright = false,
	removals = false,
}

local state = {}
for k, v in pairs(DEFAULT_CONFIG) do state[k] = v end

local BRAND_PURPLE = Color3.fromRGB(168, 85, 247)
local BRAND_PURPLE_DARK = Color3.fromRGB(48, 26, 76)

NV.Presets.Fonts = {
	modern = { Name = "Modern", Bold = Enum.Font.GothamBold, Regular = Enum.Font.GothamMedium },
	cosmic = { Name = "Cosmic", Bold = Enum.Font.SciFi, Regular = Enum.Font.SciFi },
	cyber = { Name = "Cyber", Bold = Enum.Font.Jura, Regular = Enum.Font.Jura },
	mono = { Name = "Mono", Bold = Enum.Font.Code, Regular = Enum.Font.Code },
	soft = { Name = "Soft", Bold = Enum.Font.Nunito, Regular = Enum.Font.Nunito },
}

NV.Presets.EspColors = {
	purple = { Key = "ecPurple", Dot = Color3.fromRGB(168, 85, 247), Color = Color3.fromRGB(168, 85, 247) },
	cyan = { Key = "ecCyan", Dot = Color3.fromRGB(56, 189, 248), Color = Color3.fromRGB(56, 189, 248) },
	rose = { Key = "ecRose", Dot = Color3.fromRGB(244, 63, 94), Color = Color3.fromRGB(244, 63, 94) },
	emerald = { Key = "ecEmerald", Dot = Color3.fromRGB(52, 211, 153), Color = Color3.fromRGB(52, 211, 153) },
	gold = { Key = "ecGold", Dot = Color3.fromRGB(251, 191, 36), Color = Color3.fromRGB(251, 191, 36) },
	rainbow = { Key = "ecRainbow", Dot = Color3.fromRGB(236, 72, 153), Color = nil },
	team = { Key = "ecTeam", Dot = Color3.fromRGB(226, 232, 240), Color = nil },
}

NV.Presets.CosmColors = {
	purple = { Key = "ecPurple", Dot = Color3.fromRGB(168, 85, 247), Color = Color3.fromRGB(168, 85, 247) },
	cyan = { Key = "ecCyan", Dot = Color3.fromRGB(56, 189, 248), Color = Color3.fromRGB(56, 189, 248) },
	rose = { Key = "ecRose", Dot = Color3.fromRGB(244, 63, 94), Color = Color3.fromRGB(244, 63, 94) },
	gold = { Key = "ecGold", Dot = Color3.fromRGB(251, 191, 36), Color = Color3.fromRGB(251, 191, 36) },
	emerald = { Key = "ecEmerald", Dot = Color3.fromRGB(52, 211, 153), Color = Color3.fromRGB(52, 211, 153) },
	white = { Key = "ccWhite", Dot = Color3.fromRGB(245, 248, 255), Color = Color3.fromRGB(245, 248, 255) },
	rainbow = { Key = "ecRainbow", Dot = Color3.fromRGB(236, 72, 153), Color = nil },
}

NV.Presets.AuraColors = {
	purple  = { Key = "ecPurple",  Dot = Color3.fromRGB(168, 85, 247),  Color = Color3.fromRGB(168, 85, 247) },
	cyan    = { Key = "ecCyan",    Dot = Color3.fromRGB(56, 189, 248),  Color = Color3.fromRGB(56, 189, 248) },
	rose    = { Key = "ecRose",    Dot = Color3.fromRGB(244, 63, 94),   Color = Color3.fromRGB(244, 63, 94) },
	emerald = { Key = "ecEmerald", Dot = Color3.fromRGB(52, 211, 153),  Color = Color3.fromRGB(52, 211, 153) },
	gold    = { Key = "ecGold",    Dot = Color3.fromRGB(251, 191, 36),  Color = Color3.fromRGB(251, 191, 36) },
	white   = { Key = "ccWhite",   Dot = Color3.fromRGB(245, 248, 255), Color = Color3.fromRGB(245, 248, 255) },
	rainbow = { Key = "ecRainbow", Dot = Color3.fromRGB(236, 72, 153),  Color = nil },
}

NV.Presets.FpsFlags = {
	{ "DFIntTaskSchedulerTargetFps", "999" },
	{ "FFlagDebugGraphicsPreferD3D11", "True" },
	{ "DFFlagDisableDPIScale", "True" },
	{ "FIntRenderShadowIntensity", "0" },
	{ "DFIntTextureQualityOverride", "1" },
	{ "DFFlagTextureQualityOverrideEnabled", "True" },
	{ "FFlagDisablePostFx", "True" },
	{ "FIntDebugForceMSAASamples", "0" },
	{ "DFFlagDebugRenderForceTechnologyVoxel", "True" },
}

NV.Presets.NetFlags = {
	{ "DFIntConnectionMTUSize", "1392" },
	{ "DFIntMaxProcessPacketsJobScaling", "10000" },
	{ "DFIntMaxProcessPacketsStepsAccumulated", "0" },
	{ "DFIntS2PhysicsSenderRate", "30" },
}

-- ==========================================
-- КОНФИГ 3D UGC АССЕТОВ + КАТАЛОГ ROBLOX
-- ==========================================
local CosmeticAssets = {
	SlotTemplates = {
		Wings    = { Bone = "UpperTorso",   R6Bone = "Torso",    UseAutoAttach = true, AutoOffset = CFrame.new(0, 0.05, 0.22),  Offset = CFrame.new(0, 0.34, 1.08),   R6Offset = CFrame.new(0, 0.42, 1.12),   Scale = 1.32, IsWing = true },
		Hats     = { Bone = "Head",         R6Bone = "Head",     UseAutoAttach = true, AutoOffset = CFrame.new(0, 0.02, 0),     Offset = CFrame.new(0, 0.65, 0),      R6Offset = CFrame.new(0, 0.65, 0),      Scale = 1.0 },
		Hair     = { Bone = "Head",         R6Bone = "Head",     UseAutoAttach = true, AutoOffset = CFrame.new(0, 0.0, 0),      Offset = CFrame.new(0, 0.24, 0.02),   R6Offset = CFrame.new(0, 0.24, 0.02),   Scale = 1.0 },
		Face     = { Bone = "Head",         R6Bone = "Head",     UseAutoAttach = true, AutoOffset = CFrame.new(0, 0.0, 0),      Offset = CFrame.new(0, 0.06, -0.50),  R6Offset = CFrame.new(0, 0.06, -0.50),  Scale = 1.0 },
		Weapons  = { Bone = "UpperTorso",   R6Bone = "Torso",    UseAutoAttach = true, AutoOffset = CFrame.new(0, 0.04, 0.28),  Offset = CFrame.new(0.12, 0.24, 0.96), R6Offset = CFrame.new(0.12, 0.28, 1.00), Scale = 1.08 },
		Back     = { Bone = "UpperTorso",   R6Bone = "Torso",    UseAutoAttach = true, AutoOffset = CFrame.new(0, 0.04, 0.20),  Offset = CFrame.new(0.10, 0.22, 0.90), R6Offset = CFrame.new(0.10, 0.28, 0.94), Scale = 1.05 },
		Shoulder = { Bone = "LeftUpperArm", R6Bone = "Left Arm", UseAutoAttach = true, AutoOffset = CFrame.new(0, 0.12, 0),     Offset = CFrame.new(-0.35, 0.92, 0),  R6Offset = CFrame.new(-0.42, 0.98, 0),  Scale = 1.0 },
	},
	Hand = {},
	Catalog = {
		Wings = {
			{ Id = 107745618362320, Name = "Angel Wings" },
			{ Id = 72470443560312,  Name = "Demon Wings" },
			{ Id = 132283991604541, Name = "Cyber Wings" },
			{ Id = 18790395773,     Name = "Eclipse Wings" },
			{ Id = 134917790080695, Name = "Astralis Wings" },
			{ Id = 6741244059,      Name = "Spider Wings" },
			{ Id = 118498284503730, Name = "Dark Seraph" },
			{ Id = 99687368916346,  Name = "Shadow Fallen" },
			{ Id = 120195313916796, Name = "Valkyrie Steel" },
			{ Id = 96408900755236,  Name = "Neon Crystal" },
			{ Id = 111050068874376, Name = "Archangel" },
			{ Id = 102320462213956, Name = "Phantom Edge" },
			{ Id = 136421127168511, Name = "Abyssal Bones" },
			{ Id = 13376243834,     Name = "Butterfly Aura" },
			{ Id = 113609443423715, Name = "Starlight Feathers" },
			{ Id = 102118003340745, Name = "Crimson Plume" },
		},
		Hats = {
			{ Id = 124173946474858, Name = "Angel Halo", Spin = 1.1 },
			{ Id = 125297087736168, Name = "Blackhole Halo", Spin = 2.2, IsBlackHole = true },
			{ Id = 128190249657146, Name = "Void Crown" },
			{ Id = 18181093613,     Name = "Obsidian Horns" },
			{ Id = 133328020172360, Name = "Royal Top Hat" },
			{ Id = 132884810194296, Name = "Red Cyber Crown" },
			{ Id = 97375822162457,  Name = "Purple Cyber Crown" },
			{ Id = 136350988310647, Name = "White Halo Horns" },
			{ Id = 76442134559017,  Name = "Crimson Demon Halo", Spin = 1.2 },
			{ Id = 129605882751800, Name = "White Cyber Crown" },
			{ Id = 99783156652941,  Name = "Astral Horns Halo", Spin = 1.1 },
			{ Id = 129516272443562, Name = "Blue Demon Halo", Spin = 1.2 },
			{ Id = 75879885345516,  Name = "Rainbow Crown" },
			{ Id = 132228105914241, Name = "Sakura Horns Halo" },
		},
		Back = {
			{ Id = 15589171958,     Name = "Shadow Scythe" },
			{ Id = 73313313433295,  Name = "Angelic Scythe" },
			{ Id = 16524907739,     Name = "Void Katana" },
			{ Id = 18219062830,     Name = "Dark Greatsword" },
			{ Id = 127237945887338, Name = "Tactical Rifle" },
			{ Id = 132343586066196, Name = "Triple Scythe" },
			{ Id = 134455615530343, Name = "Gold Dual Katana" },
			{ Id = 100715741487610, Name = "Cyber Ronin Twin" },
			{ Id = 129667179684454, Name = "Crescent Scythe" },
			{ Id = 113881622094266, Name = "Crimson Katana" },
			{ Id = 12233495247,     Name = "Frost Scythe" },
			{ Id = 116488543249557, Name = "Hacker Neon Scythe" },
			{ Id = 72079171626460,  Name = "Red Cyber Scythe" },
			{ Id = 11654302622,     Name = "Magic Eye Scythe" },
		},
		Shoulder = {
			{ Id = 120966019616410, Name = "Devil & Angel Cats" },
			{ Id = 108194583344331, Name = "Gear 5 Aura" },
			{ Id = 115633829152935, Name = "Shadow Kitty" },
			{ Id = 119934643965525, Name = "Starwisp Pet" },
			{ Id = 150381051,       Name = "Spring Fairy" },
			{ Id = 116905687424394, Name = "Retro Arcade Pal" },
		},
		Hair = {
			{ Id = 98380554005674,  Name = "Black Messy Vkai" },
			{ Id = 114362042661913, Name = "Brown Messy Emo" },
			{ Id = 115061344972599, Name = "Cat Ears Messy Ash" },
			{ Id = 104436634285448, Name = "Gothic Neon Black" },
			{ Id = 80228729237369,  Name = "Goth Pink Leopard" },
			{ Id = 103306768884843, Name = "Goth Gray Leopard" },
			{ Id = 109774816476642, Name = "Y2K White Fluffy" },
			{ Id = 134774983966860, Name = "Y2K Black Red Fluffy" },
			{ Id = 97218589347665,  Name = "Y2K Black White" },
			{ Id = 73197023950518,  Name = "Y2K Black Pink" },
			{ Id = 79027020386066,  Name = "Y2K Black Blue" },
			{ Id = 88122783307722,  Name = "Scene Goth Teal" },
			{ Id = 94442207743638,  Name = "Manga Star Black Bob" },
			{ Id = 135792017129336, Name = "Manga Star White Bob" },
			{ Id = 107054024774918, Name = "Manga Star Pink Bob" },
			{ Id = 139905858555944, Name = "Manga Star Red Bob" },
		},
		Weapons = {
			{ Id = 87541554664427,  Name = "Toji Split Soul Katana" },
			{ Id = 116507637237242, Name = "Crimson Thorn Katana" },
			{ Id = 114035279343990, Name = "Gothic Cross Katana" },
			{ Id = 80918942859494,  Name = "Cyber Ronin Purple" },
			{ Id = 100715741487610, Name = "Cyber Ronin White" },
			{ Id = 95736866097461,  Name = "Cyber Ronin Crimson" },
			{ Id = 92954695896460,  Name = "Purple Demon Scythe" },
			{ Id = 107572874873601, Name = "Eclipse Scythe" },
			{ Id = 139061542499956, Name = "Subzero Scythe" },
			{ Id = 137742685863609, Name = "Dark Fantasy Scythe" },
			{ Id = 139109385845575, Name = "Gothic Knight Sword" },
			{ Id = 89395448163283,  Name = "Crimson Vampire Sword" },
			{ Id = 118480230674247, Name = "Doomfang Sword" },
			{ Id = 83909895837223,  Name = "Silver Moon Sword" },
			{ Id = 15589171958,     Name = "Shadow Scythe" },
			{ Id = 73313313433295,  Name = "Angelic Scythe" },
		},
		Face = {
			{ Id = 136457733167605, Name = "Black Shades" },
			{ Id = 70671047184136,  Name = "Pixel Shades" },
			{ Id = 86314641248471,  Name = "Anime Glasses" },
			{ Id = 73764714382181,  Name = "Y2K Star Glasses" },
			{ Id = 113328152087042, Name = "Cyber Mask" },
			{ Id = 12357839400,     Name = "Shadow Mask" },
			{ Id = 131094711492331, Name = "Obsidian Mask" },
			{ Id = 14131643911,     Name = "Tactical Mask" },
			{ Id = 14784222833,     Name = "Ghost Mask" },
			{ Id = 376526673,       Name = "Stylish Aviators" },
			{ Id = 12599820721,     Name = "Clean Frames" },
			{ Id = 15139628603,     Name = "Slim Glasses" },
		},
		Skins = {
			{ Id = 139607718,       Key = "toggle_korblox",  Name = "Korblox Leg (Вкл/Выкл)", IsToggle = "korblox" },
			{ Id = 134082579,       Key = "toggle_headless", Name = "Headless (Вкл/Выкл)",    IsToggle = "headless" },
			{ Id = 87310447958834,  Key = "alt_goth_kbx",    Name = "Goth Altushka + KBX",    Shirt = 87310447958834,  Pants = 101403473852875, Hair = 104436634285448, Face = 136457733167605, Korblox = true,  Headless = true,  SkinColor = Color3.fromRGB(238, 224, 220) },
			{ Id = 86030637549660,  Key = "pastel_alt",      Name = "Pastel Altushka + KBX",  Shirt = 86030637549660,  Pants = 125973262698361, Hair = 73197023950518,  Face = 73764714382181,  Korblox = true,  Headless = false, SkinColor = Color3.fromRGB(246, 226, 218) },
			{ Id = 84211257369467,  Key = "vamp_alt",        Name = "Vamp Goth + Headless",   Shirt = 84211257369467,  Pants = 131331652528097, Hair = 134774983966860, Face = 12357839400,     Korblox = true,  Headless = true,  SkinColor = Color3.fromRGB(236, 218, 216) },
			{ Id = 125120031628484, Key = "gyaru_y2k",       Name = "Gyaru Emo Y2K",          Shirt = 125120031628484, Pants = 87858593736759,  Hair = 80228729237369,  Face = 86314641248471,  Korblox = true,  Headless = false, SkinColor = Color3.fromRGB(242, 220, 206) },
			{ Id = 107732674093247, Key = "coquette_alt",    Name = "Coquette Goth Maid",     Shirt = 107732674093247, Pants = 138964023093556, Hair = 115061344972599, Face = 70671047184136,  Korblox = false, Headless = true,  SkinColor = Color3.fromRGB(245, 228, 222) },
			{ Id = 107262568151789, Key = "dh_white_y2k",    Name = "DH Pink Star + KBX",     Shirt = 107262568151789, Pants = 72386959338031,  Hair = 109774816476642, Face = 113328152087042, Korblox = true,  Headless = true,  SkinColor = Color3.fromRGB(240, 222, 210) },
			{ Id = 77499648408901,  Key = "dh_street_kbx",   Name = "Da Hood Street + KBX",   Shirt = 77499648408901,  Pants = 128366438416309, Hair = 98380554005674,  Face = 131094711492331, Korblox = true,  Headless = true,  SkinColor = Color3.fromRGB(228, 212, 198) },
			{ Id = 112919231961365, Key = "emo_boy_kbx",     Name = "Vintage Emo + KBX",      Shirt = 112919231961365, Pants = 109006028550737, Hair = 94442207743638,  Face = 14784222833,     Korblox = true,  Headless = false, SkinColor = Color3.fromRGB(234, 220, 212) },
			{ Id = 101070714343532, Key = "vamp_matching",   Name = "Vamp Stylish + KBX",     Shirt = 101070714343532, Pants = 122631552212593, Hair = 134774983966860, Face = 12357839400,     Korblox = true,  Headless = true,  SkinColor = Color3.fromRGB(238, 222, 220) },
			{ Id = 114960185466675, Key = "vkei_grunge",     Name = "Vkei Grunge Emo",        Shirt = 114960185466675, Pants = 90105420752090,  Hair = 97218589347665,  Face = 136457733167605, Korblox = true,  Headless = false, SkinColor = Color3.fromRGB(240, 226, 220) },
			{ Id = 87496061600850,  Key = "cyber_racer",     Name = "Cyber White Racer",      Shirt = 87496061600850,  Pants = 136395141986903, Hair = 135792017129336, Face = 113328152087042, Korblox = true,  Headless = true,  SkinColor = Color3.fromRGB(244, 228, 218) },
			{ Id = 72807653534282,  Key = "white_vamp",      Name = "White Vamp + Headless",  Shirt = 72807653534282,  Pants = 121492790585181, Hair = 109774816476642, Face = 73764714382181,  Korblox = true,  Headless = true,  SkinColor = Color3.fromRGB(242, 224, 216) },
			{ Id = 136129704595106, Key = "grunge_cross",    Name = "Grunge Cross V2",        Shirt = 136129704595106, Pants = 135677140901849, Hair = 114362042661913, Face = 131094711492331, Korblox = true,  Headless = false, SkinColor = Color3.fromRGB(234, 216, 206) },
			{ Id = 121536153146118, Key = "plaid_grunge",    Name = "Plaid Skirt Altushka",   Shirt = 121536153146118, Pants = 127915424567334, Hair = 107054024774918, Face = 86314641248471,  Korblox = true,  Headless = false, SkinColor = Color3.fromRGB(246, 226, 216) },
			{ Id = 73142787092994,  Key = "stone_angel",     Name = "Stone Angel + KBX",      Shirt = 73142787092994,  Pants = 92056504547877,  Hair = 103306768884843, Face = 12599820721,     Korblox = true,  Headless = true,  SkinColor = Color3.fromRGB(232, 230, 236) },
			{ Id = 78948021774572,  Key = "angel_cheer",     Name = "Angel Coquette",         Shirt = 78948021774572,  Pants = 98828256927810,  Hair = 115061344972599, Face = 70671047184136,  Korblox = false, Headless = false, SkinColor = Color3.fromRGB(246, 228, 220) },
			{ Id = 89345009680338,  Key = "anime_larp",      Name = "Anime Street + KBX",     Shirt = 89345009680338,  Pants = 123604138977044, Hair = 79027020386066,  Face = 86314641248471,  Korblox = true,  Headless = true,  SkinColor = Color3.fromRGB(240, 222, 210) },
			{ Id = 70644509991540,  Key = "anime_ghost",     Name = "Moe Ghost Dark",         Shirt = 70644509991540,  Pants = 78427520161171,  Hair = 88122783307722,  Face = 14784222833,     Korblox = true,  Headless = false, SkinColor = Color3.fromRGB(238, 224, 220) },
			{ Id = 72375938235328,  Key = "brown_cyber",     Name = "Brown Envy Y2K",         Shirt = 72375938235328,  Pants = 97494342570982,  Hair = 114362042661913, Face = 376526673,       Korblox = true,  Headless = false, SkinColor = Color3.fromRGB(236, 214, 196) },
			{ Id = 133170734606024, Key = "pink_bape_alt",   Name = "Pink Camo Altushka",     Shirt = 133170734606024, Pants = 75469331670278,  Hair = 139905858555944, Face = 15139628603,     Korblox = true,  Headless = true,  SkinColor = Color3.fromRGB(245, 224, 216) },
		},
		Emotes = {
			{ Id = 122545191641458, Name = "Hypno Dance" },
			{ Id = 92849748107049,  Name = "Rampage Dance" },
			{ Id = 93963717567117,  Name = "Rampage Lonely" },
			{ Id = 113493797213832, Name = "Fright Funk" },
			{ Id = 106715239721951, Name = "Griddy" },
			{ Id = 103789826265487, Name = "Slickback Glide" },
			{ Id = 113879229325064, Name = "Sturdy" },
			{ Id = 111300713902244, Name = "Aura Float" },
			{ Id = 124318283304926, Name = "Passinho Jamal" },
			{ Id = 119077399786258, Name = "Abusadamente" },
			{ Id = 135896867131267, Name = "DOD Groove" },
			{ Id = 138232732666690, Name = "Hugo Shake" },
			{ Id = 102445381604469, Name = "Coping Hard" },
			{ Id = 83223337156258,  Name = "Jenny Dance" },
			{ Id = 85433800707115,  Name = "Prince Rampage" },
			{ Id = 133330001721762, Name = "Eva Rampage" },
		},
	},
}

local LOC = {
	RU = {
		sub = "Погода, космос, аура, ESP, каталог и FPS",
		reset = "Сброс", close = "Закрыть",
		sections = "РАЗДЕЛЫ",
		navAll = "Все", navAllSub = "Полная панель",
		navWeather = "Погода", navWeatherSub = "Снег, небо, ветер",
		navVisual = "Визуал", navVisualSub = "Аура, космос, blur",
		navEsp = "ESP", navEspSub = "Чамсы, контур, ауры",
		navCosm = "Косметика", navCosmSub = "Каталог, скин, эмоции",
		navFps = "FPS", navFpsSub = "Буст, FastFlags, cap",
		navMisc = "Misc", navMiscSub = "Бинды, HUD, AFK",
		ultraSubOff = "Сочность + Отражения", ultraSubOn = "ВКЛ • Максимум RTX",
		hint = "Скрыть / открыть",
		colWeather = "Погода и небо", colVisual = "Визуал, Космос и Аура", colEsp = "ESP • Чамсы, Контур и Эффекты", colCosm = "Косметика • Каталог Roblox, Эмоции и CS", colFps = "FPS • Оптимизация и FastFlags", colMisc = "Misc, Бинды, HUD и Anti-AFK",
		weatherMode = "Режим погоды", skyMode = "Небо и облака",
		density = "Плотность осадков", wind = "Сила ветра", gusts = "● Живые порывы",
		timeTitle = "Время суток (отдельно от погоды)",
		blurTitle = "Настраиваемый Motion Blur", blurStr = "Сила блюра", blurThr = "Порог мыши",
		gammaTitle = "Гамма (Яркость)", palTitle = "ПАЛИТРА (5 РЕЖИМОВ)", auraColorTitle = "ЦВЕТ АУРЫ ИГРОКА (7 РЕЖИМОВ)", bloom = "● Мягкий Bloom",
		partTitle = "Искры вокруг игрока", partSub = "Светлячки в цвет выбранной ауры игрока",
		glowTitle = "Свечение игрока (Glow)", glowSub = "Яркая неоновая обводка контура персонажа",
		orbitTitle = "Неоновые ленты вокруг игрока", orbitSub = "Хаотичные светящиеся полоски огибают персонажа",
		auroraTitle = "Северное сияние (Aurora)", auroraSub = "Переливающиеся волны сияния в небе",
		bhTitle = "Чёрная дыра (Black Hole)", bhSub = "3D чёрная дыра с вращающимся диском в небе",
		starsTitle = "Звёздное небо (Stars)", starsSub = "Плотные яркие звёзды по всему небу",
		purpleAmbienceTitle = "Фиолетовое небо и туман", purpleAmbienceSub = "Пурпурный скайбокс и мягкий атмосферный туман",
		worldShadersTitle = "Рельеф и блики мира", worldShadersSub = "Усиление спекуляра и диффузных отражений",
		shaderReliefTitle = "Сила рельефа", shaderGlossTitle = "Блеск блоков",
		jumpGhostsTitle = "Фантомы прыжка", jumpGhostsSub = "Полупрозрачный силуэт в точке отрыва (700мс)",
		jumpCircleTitle = "Круг при прыжке (Jump Circle)", jumpCircleSub = "Мягкое светящееся кольцо на земле в цвет ауры",
		langTitle = "Язык интерфейса", uiScaleTitle = "Размер UI (Масштаб)", fontTitle = "Размер шрифта",
		fontStyleTitle = "Стиль шрифта",
		fSmall = "Мелкий", fMed = "Средний", fLarge = "Крупный",
		wClear = "Ясно", wSnow = "Снег", wLeaves = "Листва", wFog = "Туман",
		sClear = "Ясно", sClouds = "Тучи", sOvercast = "Пасмурно", sStorm = "Гроза",
		tKeep = "Карта", tDay = "День", tSunset = "Закат", tNight = "Ночь",
		pAuto = "Авто", pWarm = "Тёплая", pCold = "Холод", pCinema = "Кино", pVibrant = "Сочная",
		afkTitle = "Анти-АФК (Anti-AFK)", afkSub = "Сброс таймера бездействия • Сбросов: %d",
		hudKeysTitle = "Виджет клавиш (WASD + мышь)", hudKeysSub = "Перетаскиваемая плашка нажатий со вспышкой",
		smoothTabTitle = "Плавный список игроков (Tab)", smoothTabSub = "Выезд списка сверху по Tab или переключателю",
		streamModeTitle = "Стрим-мод (Скрыть ники)", streamModeSub = "Скрывает все ники в HUD, ESP, Tab и над головами",
		bindNone = "Нет", bindWait = "Нажми клавишу / мышь...",
		macroTitle = "Макросы",
		macroToggle = "Тогл", macroHold = "Удержание",
		macroJump = "Прыжок", macroClick = "ЛКМ", macroKey = "Клавиша",
		macroBindTrig = "Триггер: %s", macroBindKey = "Клавиша: %s", macroPressKey = "Нажми клавишу / мышь...",
		macroIntTitle = "Интервал макроса", macroOn = "● Активен", macroOff = "● Ожидание",
		espMasterTitle = "Включить ESP", espMasterSub = "Общий переключатель подсветки и эффектов игроков",
		espChamsTitle = "Чамсы (Заливка)", espChamsSub = "Светящаяся заливка моделей игроков",
		espOutlineTitle = "Неоновая окантовка", espOutlineSub = "Чёткий яркий контур вокруг каждого игрока",
		espThruTitle = "Сквозь стены (AlwaysOnTop)", espThruSub = "Отображать чамсы и контур поверх препятствий",
		espNamesTitle = "Ник, HP и дистанция", espNamesSub = "Компактная плашка с информацией над головой",
		espTeamTitle = "Игнорировать союзников", espTeamSub = "Скрывать ESP для игроков твоей команды",
		espColorTitle = "ЦВЕТ ESP (7 РЕЖИМОВ)", espFillTitle = "Прозрачность чамсов", espDistTitle = "Макс. дистанция ESP",
		espSparkTitle = "Искры вокруг игроков", espSparkSub = "Светлячки в цвет ESP вокруг каждого игрока",
		espLightTitle = "Свечение игроков (Light)", espLightSub = "Мягкий неоновый свет вокруг персонажей",
		espOrbitTitle = "Неоновые ленты на игроках", espOrbitSub = "Вращающиеся энергетические полосы как у тебя",
		targetRingTitle = "Орбитальная цель", targetRingSub = "Светящиеся маркеры вокруг ближайшего игрока / NPC",
		hitFlashTitle = "Вспышка при ударе", hitFlashSub = "Мгновенная неоновая подсветка при потере HP",
		dmgNumbersTitle = "Цифры урона", dmgNumbersSub = "Всплывающий урон с плавным затуханием",
		hitParticlesTitle = "Частицы при ударе", hitParticlesSub = "Крупный разлёт стилизованных частиц с гравитацией",
		hitParticleStyle = "Стиль частиц удара", partStars = "Звёзды", partHearts = "Сердца", partCross = "Кресты",
		partBolts = "Молнии", partSkulls = "Черепа", partSparks = "Искры",
		hitPartSizeTitle = "Размер частиц удара",
		projTrailsTitle = "След снарядов", projTrailsSub = "Фиолетовый шлейф за летящими объектами",
		killFxTitle = "Эффект убийства", killFxSub = "Вспышка частиц и неоновое кольцо при смерти цели",
		hitSoundTitle = "Звук удара и фрага", hitSoundSub = "Выбор звукового пака при попадании и фраге",
		hitSoundPresetTitle = "Стиль звука удара и фрага",
		sndBell = "Колокол", sndBullet = "Пули", sndWood = "Дерево", sndMoan = "Стоны", sndCrystal = "Кристалл", sndMetal = "Металл",
		ecPurple = "Неон", ecCyan = "Циан", ecRose = "Роза", ecEmerald = "Изумр.", ecGold = "Золото", ecRainbow = "Радуга", ecTeam = "Команда", ccWhite = "Белый",
		fpsStatTitle = "Телеметрия производительности",
		fpsCapTitle = "Лимит FPS (setfpscap)",
		fpsMaxBtn = "МАКС. FPS (Всё сразу)", fpsRestoreBtn = "Откатить графику",
		fpsShadowTitle = "Отключить тени карты", fpsShadowSub = "GlobalShadows = false (большой прирост FPS)",
		fpsTexTitle = "Упростить текстуры (Low Poly)", fpsTexSub = "SmoothPlastic + скрытие декалей/текстур карты",
		fpsFxTitle = "Убрать частицы карты", fpsFxSub = "Отключает лишний дым, огонь и эффекты окружения",
		fpsWaterTitle = "Упростить воду (Terrain)", fpsWaterSub = "Убирает волны и отражения воды",
		fpsQualTitle = "Мин. качество рендера", fpsQualSub = "QualityLevel 1 для слабых ПК",
		fps3dTitle = "Отключить 3D рендер (AFK)", fps3dSub = "Set3dRenderingEnabled(false) — почти 0% GPU",
		fpsFlagsTitle = "FastFlags • FPS Boost", fpsFlagsSub = "D3D11, Voxel, тени 0, текстуры 1, без PostFX",
		fpsNetTitle = "FastFlags • Сеть и пинг", fpsNetSub = "MTU 1392, оптимизация пакетов и физики",
		ffCustomTitle = "Свой FastFlag (setfflag)", ffApply = "Применить",
		ffStatusOk = "Применено: %d", ffStatusNo = "setfflag недоступен",
		cHandTitle = "Нож CS в руке (1-е лицо / Осмотр [F])",
		csKarambitTitle = "Керамбит Fade (CS2)", csKarambitSub = "Публичный 3D керамбит в 1-м лице + осмотр [F] и ЛКМ/ПКМ",
		csFpTitle = "1-е лицо CS2 + Перчатки [G]", csFpSub = "Фиксирует 1-е лицо и показывает руки с перчатками и часами",
		cColorTitle = "ЦВЕТ ПОДСВЕТКИ (7 РЕЖИМОВ)", cScaleTitle = "Размер косметики", cSpinSpeedTitle = "Скорость кручения",
		cAutoSpinTitle = "Постоянное кручение ножа", cAutoSpinSub = "Непрерывный спин ножа в руке со шлейфом",
		cWingGlowTitle = "Мягкое свечение крыльев", cWingGlowSub = "Прозрачная аура, лёгкие частицы и шлейф в цвет темы",
		cInspectBtn = "Крутануть / Осмотр [F]", cClearBtn = "Снять всю косметику",
		miniCharTitle = "Мини-персонаж (0.5x)", miniCharSub = "Уменьшение R6 & R15 персонажа + аксессуаров",
		verityPetTitle = "Питомец Верити (Verity)", verityPetSub = "Парящий жёлтый смайлик-компаньон с глитч-фазой",
		cNone = "Нет", cKarambit = "Керамбит", cButterfly = "Бабочка", cM9 = "M9 Штык",
	},
	EN = {
		sub = "Weather, cosmos, aura, ESP, catalog & FPS",
		reset = "Reset", close = "Close",
		sections = "SECTIONS",
		navAll = "All", navAllSub = "Full dashboard",
		navWeather = "Weather", navWeatherSub = "Snow, sky, wind",
		navVisual = "Visuals", navVisualSub = "Aura, cosmos, blur",
		navEsp = "ESP", navEspSub = "Chams, outline, auras",
		navCosm = "Cosmetics", navCosmSub = "Catalog, preview, emotes",
		navFps = "FPS", navFpsSub = "Boost, FastFlags, cap",
		navMisc = "Misc", navMiscSub = "Keybinds, HUD, AFK",
		ultraSubOff = "Vivid + Reflections", ultraSubOn = "ON • Max Reflections",
		hint = "Toggle menu",
		colWeather = "Weather & Sky", colVisual = "Visuals, Cosmos & Aura", colEsp = "ESP • Chams, Outline & FX", colCosm = "Cosmetics • Roblox Catalog, Emotes & CS", colFps = "FPS • Optimization & FastFlags", colMisc = "Misc, Keybinds, HUD & Anti-AFK",
		weatherMode = "Weather Mode", skyMode = "Sky & Clouds",
		density = "Precipitation Density", wind = "Wind Strength", gusts = "● Live Gusts",
		timeTitle = "Time of Day (independent)",
		blurTitle = "Motion Blur", blurStr = "Blur Strength", blurThr = "Mouse Threshold",
		gammaTitle = "Gamma (Brightness)", palTitle = "PALETTE (5 MODES)", auraColorTitle = "PLAYER AURA COLOR (7 MODES)", bloom = "● Soft Bloom",
		partTitle = "Player Sparkles", partSub = "Glowing sparkles matched to aura color",
		glowTitle = "Player Neon Glow", glowSub = "Bright neon outline around character",
		orbitTitle = "Orbiting Energy Ribbons", orbitSub = "Chaotic glowing tubes swirling around player",
		auroraTitle = "Aurora Borealis", auroraSub = "Shimmering northern lights across the sky",
		bhTitle = "Black Hole", bhSub = "3D black hole with spinning accretion disk",
		starsTitle = "Starry Sky", starsSub = "Dense bright stars across the sky",
		purpleAmbienceTitle = "Purple Sky & Fog", purpleAmbienceSub = "Purple nebula skybox & soft atmospheric fog",
		worldShadersTitle = "World Relief & Gloss", worldShadersSub = "Enhanced specular and diffuse reflections",
		shaderReliefTitle = "Relief Strength", shaderGlossTitle = "Block Gloss",
		jumpGhostsTitle = "Jump Phantoms", jumpGhostsSub = "Translucent jump silhouette fading over 700ms",
		jumpCircleTitle = "Jump Circle", jumpCircleSub = "Soft glowing neon ring on ground matched to aura",
		langTitle = "Interface Language", uiScaleTitle = "UI Scale", fontTitle = "Font Size",
		fontStyleTitle = "Font Style",
		fSmall = "Small", fMed = "Medium", fLarge = "Large",
		wClear = "Clear", wSnow = "Snow", wLeaves = "Leaves", wFog = "Fog",
		sClear = "Clear", sClouds = "Clouds", sOvercast = "Overcast", sStorm = "Storm",
		tKeep = "Map", tDay = "Day", tSunset = "Sunset", tNight = "Night",
		pAuto = "Auto", pWarm = "Warm", pCold = "Cold", pCinema = "Cinema", pVibrant = "Vibrant",
		afkTitle = "Anti-AFK", afkSub = "Prevents idle kick • Resets: %d",
		hudKeysTitle = "Keystrokes HUD (WASD + Mouse)", hudKeysSub = "Draggable keystroke bar with 80ms flash",
		smoothTabTitle = "Smooth Player List (Tab)", smoothTabSub = "Smooth slide-down list via Tab or toggle",
		streamModeTitle = "Stream Mode (Hide Names)", streamModeSub = "Hides all names in HUD, ESP, Tab & overhead",
		bindNone = "None", bindWait = "Press key / mouse...",
		macroTitle = "Macros",
		macroToggle = "Toggle", macroHold = "Hold",
		macroJump = "Jump", macroClick = "LMB", macroKey = "Key",
		macroBindTrig = "Trigger: %s", macroBindKey = "Key: %s", macroPressKey = "Press key / mouse...",
		macroIntTitle = "Macro Interval", macroOn = "● Active", macroOff = "● Idle",
		espMasterTitle = "Enable ESP", espMasterSub = "Master toggle for player highlights and effects",
		espChamsTitle = "Chams (Fill)", espChamsSub = "Glowing body fill on other players",
		espOutlineTitle = "Neon Outline", espOutlineSub = "Crisp bright contour around each player",
		espThruTitle = "Through Walls (AlwaysOnTop)", espThruSub = "Render chams and outline over walls",
		espNamesTitle = "Name, HP & Distance", espNamesSub = "Compact info tag above player head",
		espTeamTitle = "Ignore Teammates", espTeamSub = "Hide ESP for players on your team",
		espColorTitle = "ESP COLOR (7 MODES)", espFillTitle = "Chams Transparency", espDistTitle = "Max ESP Distance",
		espSparkTitle = "Player Sparkles", espSparkSub = "Glowing sparkles in ESP color around players",
		espLightTitle = "Player Glow Light", espLightSub = "Soft neon point light around characters",
		espOrbitTitle = "Orbiting Ribbons", espOrbitSub = "Swirling neon energy trails like local player",
		targetRingTitle = "Target Ring", targetRingSub = "Orbiting markers around nearest player / NPC",
		hitFlashTitle = "Hit Flash", hitFlashSub = "Instant neon highlight flash on damage",
		dmgNumbersTitle = "Damage Numbers", dmgNumbersSub = "Floating damage pop-ups with smooth fade",
		hitParticlesTitle = "Hit Particles", hitParticlesSub = "Large styled particle burst with gravity",
		hitParticleStyle = "Hit Particle Style", partStars = "Stars", partHearts = "Hearts", partCross = "Cross",
		partBolts = "Bolts", partSkulls = "Skulls", partSparks = "Sparks",
		hitPartSizeTitle = "Hit Particle Size",
		projTrailsTitle = "Projectile Trails", projTrailsSub = "Purple ribbon trail on flying objects",
		killFxTitle = "Kill Burst", killFxSub = "Neon burst and expanding ring on target death",
		hitSoundTitle = "Hit & Kill SFX", hitSoundSub = "Customizable audio pack on hit/kill",
		hitSoundPresetTitle = "Hit & Kill Sound Pack",
		sndBell = "Bell", sndBullet = "Bullet", sndWood = "Wood", sndMoan = "Moan", sndCrystal = "Crystal", sndMetal = "Metal",
		ecPurple = "Neon", ecCyan = "Cyan", ecRose = "Rose", ecEmerald = "Emerald", ecGold = "Gold", ecRainbow = "Rainbow", ecTeam = "Team", ccWhite = "White",
		fpsStatTitle = "Performance Telemetry",
		fpsCapTitle = "FPS Limit (setfpscap)",
		fpsMaxBtn = "MAX FPS (Apply All)", fpsRestoreBtn = "Restore Graphics",
		fpsShadowTitle = "Disable Global Shadows", fpsShadowSub = "GlobalShadows = false (major FPS gain)",
		fpsTexTitle = "Low Poly Textures", fpsTexSub = "SmoothPlastic + hide world decals/textures",
		fpsFxTitle = "Disable World Particles", fpsFxSub = "Disables world smoke, fire, trails & beams",
		fpsWaterTitle = "Simplify Terrain Water", fpsWaterSub = "Removes water waves and reflections",
		fpsQualTitle = "Minimum Render Quality", fpsQualSub = "QualityLevel 1 for low-end PCs",
		fps3dTitle = "Disable 3D Render (AFK)", fps3dSub = "Set3dRenderingEnabled(false) — near 0% GPU",
		fpsFlagsTitle = "FastFlags • FPS Boost", fpsFlagsSub = "D3D11, Voxel, 0 shadows, low textures, no PostFX",
		fpsNetTitle = "FastFlags • Network", fpsNetSub = "MTU 1392, packet & physics sender tuning",
		ffCustomTitle = "Custom FastFlag (setfflag)", ffApply = "Apply",
		ffStatusOk = "Applied: %d", ffStatusNo = "setfflag unavailable",
		cHandTitle = "CS Knife in Hand (1st Person / Inspect [F])",
		csKarambitTitle = "Karambit Fade (CS2)", csKarambitSub = "Public 3D Karambit in 1st-person + inspect [F] & LMB/RMB",
		csFpTitle = "CS2 1st-Person + Gloves [G]", csFpSub = "Locks 1st-person camera and shows gloved arms with watch",
		cColorTitle = "OUTLINE COLOR (7 MODES)", cScaleTitle = "Cosmetic Scale", cSpinSpeedTitle = "Spin Speed",
		cAutoSpinTitle = "Auto-Spin Knife", cAutoSpinSub = "Continuous CS-style spin with glowing trail",
		cWingGlowTitle = "Soft Wing Glow & Aura", cWingGlowSub = "Transparent highlight, subtle particles & wing-tip trails",
		cInspectBtn = "Spin / Inspect [F]", cClearBtn = "Unequip All Cosmetics",
		miniCharTitle = "Mini Character (0.5x)", miniCharSub = "Shrink R6 & R15 character body + accessories",
		verityPetTitle = "Verity Pet (Floating Companion)", verityPetSub = "Floating smiling Verity orb with eerie glitch phase",
		cNone = "None", cKarambit = "Karambit", cButterfly = "Butterfly", cM9 = "M9 Bayonet",
	},
}

local function L(key) return LOC[state.lang][key] or key end

-- ==========================================
-- УНИВЕРСАЛЬНЫЕ БИНДЫ (КЛАВИШИ + МЫШЬ + СКМ ПО КАРТОЧКАМ)
-- ==========================================
do
	local Binds = {
		Features = {},
		ById = {},
		Bindings = {},
		CaptureId = nil,
		ArmedAt = 0,
		OnChanged = {},
	}
	NV.Binds = Binds

	function Binds.Format(b)
		if not b then return L("bindNone") end
		if b == Enum.UserInputType.MouseButton1 then return "LMB" end
		if b == Enum.UserInputType.MouseButton2 then return "RMB" end
		if b == Enum.UserInputType.MouseButton3 then return "MMB" end
		local ok, nm = pcall(function() return b.Name end)
		return (ok and nm) or tostring(b)
	end

	function Binds.Matches(input, b)
		if not b or not input then return false end
		local okType, et = pcall(function() return b.EnumType end)
		if okType and et == Enum.UserInputType then
			return input.UserInputType == b
		end
		return input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == b
	end

	function Binds.FromInput(input)
		if not input then return nil end
		local ut = input.UserInputType
		if ut == Enum.UserInputType.MouseButton1 or ut == Enum.UserInputType.MouseButton2 or ut == Enum.UserInputType.MouseButton3 then
			return ut
		end
		if ut == Enum.UserInputType.Keyboard and input.KeyCode ~= Enum.KeyCode.Unknown then
			return input.KeyCode
		end
		return nil
	end

	function Binds.Register(def)
		if not def or not def.Id then return end
		local prev = Binds.ById[def.Id]
		if prev then
			for k, v in pairs(def) do prev[k] = v end
			return prev
		end
		if not def.StateKey and Binds.Bindings[def.Id] == nil then
			Binds.Bindings[def.Id] = def.DefaultBind or false
		end
		Binds.ById[def.Id] = def
		table.insert(Binds.Features, def)
		return def
	end

	function Binds.Get(id)
		local def = Binds.ById[id]
		if def and def.StateKey then
			return state[def.StateKey]
		end
		return Binds.Bindings[id] or false
	end

	function Binds.Notify()
		for _, fn in ipairs(Binds.OnChanged) do
			pcall(fn)
		end
	end

	function Binds.Set(id, val)
		local def = Binds.ById[id]
		local norm = val or false
		if def and def.StateKey then
			state[def.StateKey] = norm
		else
			Binds.Bindings[id] = norm
		end
		Binds.Notify()
	end

	function Binds.StartCapture(id)
		if not Binds.ById[id] then return end
		Binds.CaptureId = id
		Binds.ArmedAt = os.clock() + 0.18
		Binds.Notify()
	end

	function Binds.ResetAll()
		Binds.CaptureId = nil
		for _, def in ipairs(Binds.Features) do
			if not def.StateKey then
				Binds.Bindings[def.Id] = def.DefaultBind or false
			end
		end
		Binds.Notify()
	end

	function Binds.AttachCard(card, id, rightPad, topY)
		if not card or not id or not NV.UI then return end
		local U = NV.UI
		local UI = U.Colors
		local offX = rightPad or 116
		local pill = Instance.new("TextButton")
		pill.Size = UDim2.fromOffset(52, 20)
		pill.Position = topY and UDim2.new(1, -offX, 0, topY) or UDim2.new(1, -offX, 0.5, -10)
		pill.BackgroundColor3 = UI.SubCardBg
		pill.TextColor3 = UI.Muted
		pill.Font = Enum.Font.Code
		pill.TextSize = 9
		pill.AutoButtonColor = false
		pill.BorderSizePixel = 0
		pill.Visible = false
		pill.ZIndex = 4
		pill.Parent = card
		local cr = Instance.new("UICorner"); cr.CornerRadius = UDim.new(0, 6); cr.Parent = pill
		local st = Instance.new("UIStroke"); st.Color = UI.Border; st.Transparency = 0.85; st.Thickness = 1; st.Parent = pill

		local function syncPill()
			local cap = (Binds.CaptureId == id)
			local cur = Binds.Get(id)
			if cap then
				pill.Visible = true
				pill.Text = "..."
				pill.BackgroundColor3 = BRAND_PURPLE_DARK
				pill.TextColor3 = BRAND_PURPLE
				st.Color = BRAND_PURPLE
				st.Transparency = 0.15
			elseif cur then
				pill.Visible = true
				pill.Text = "[" .. Binds.Format(cur) .. "]"
				pill.BackgroundColor3 = UI.SubCardBg
				pill.TextColor3 = BRAND_PURPLE
				st.Color = BRAND_PURPLE
				st.Transparency = 0.45
			else
				pill.Visible = false
			end
		end

		table.insert(Binds.OnChanged, syncPill)
		pill.MouseButton1Click:Connect(function() Binds.StartCapture(id) end)
		card.InputBegan:Connect(function(inp)
			if inp.UserInputType == Enum.UserInputType.MouseButton3 then
				Binds.StartCapture(id)
			end
		end)
		syncPill()
	end
end

-- ==========================================
-- 1 & 2. ОСВЕЩЕНИЕ, ПОГОДА, АУРА
-- ==========================================
do
	local function getOrCreateEffect(className, name, parent)
		parent = parent or Lighting
		local existing = parent:FindFirstChild(name)
		if existing and existing:IsA(className) then return existing end
		local obj = Instance.new(className)
		obj.Name = name
		obj.Parent = parent
		return obj
	end

	local FX = NV.FX
	FX.atmosphere = getOrCreateEffect("Atmosphere", "NullVisuals_Atmosphere", Lighting)
	FX.bloom = getOrCreateEffect("BloomEffect", "NullVisuals_Bloom", Lighting)
	FX.colorCorrection = getOrCreateEffect("ColorCorrectionEffect", "NullVisuals_ColorCorrection", Lighting)
	FX.sunRays = getOrCreateEffect("SunRaysEffect", "NullVisuals_SunRays", Lighting)
	FX.depthOfField = getOrCreateEffect("DepthOfFieldEffect", "NullVisuals_DOF", Lighting)
	FX.motionBlur = getOrCreateEffect("BlurEffect", "NullVisuals_MotionBlur", Lighting)
	FX.clouds = getOrCreateEffect("Clouds", "NullVisuals_Clouds", terrain)
	FX.starSky = nil

	FX.motionBlur.Size = 0
	FX.depthOfField.Enabled = false
	FX.depthOfField.NearIntensity = 0
	FX.depthOfField.FocusDistance = 65
	FX.depthOfField.InFocusRadius = 55
	FX.depthOfField.FarIntensity = 0.16

	NV.Presets.Weather = {
		Clear = { Key = "wClear", Accent = BRAND_PURPLE, AccentBg = BRAND_PURPLE_DARK },
		Snow = { Key = "wSnow", Accent = BRAND_PURPLE, AccentBg = BRAND_PURPLE_DARK },
		Leaves = { Key = "wLeaves", Accent = BRAND_PURPLE, AccentBg = BRAND_PURPLE_DARK },
		Fog = { Key = "wFog", Accent = BRAND_PURPLE, AccentBg = BRAND_PURPLE_DARK },
	}

	function FX.resolveAuraColor(t)
		if state.auraColor == "rainbow" then
			return Color3.fromHSV(((t or os.clock()) * 0.22) % 1, 0.85, 1)
		end
		local pr = NV.Presets.AuraColors[state.auraColor]
		return (pr and pr.Color) or BRAND_PURPLE
	end

	NV.Presets.Sky = {
		clear = { Key = "sClear", Cover = 0.22, Density = 0.35, Color = Color3.fromRGB(245, 248, 255), AtmoDens = 0.18, AtmoHaze = 0.8 },
		clouds = { Key = "sClouds", Cover = 0.76, Density = 0.72, Color = Color3.fromRGB(195, 205, 220), AtmoDens = 0.3, AtmoHaze = 1.6 },
		overcast = { Key = "sOvercast", Cover = 0.94, Density = 0.9, Color = Color3.fromRGB(130, 140, 160), AtmoDens = 0.42, AtmoHaze = 2.8 },
		storm = { Key = "sStorm", Cover = 1.0, Density = 1.0, Color = Color3.fromRGB(72, 78, 98), AtmoDens = 0.5, AtmoHaze = 3.8 },
	}

	NV.Presets.Time = {
		keep = { Key = "tKeep", ClockTime = nil },
		day = { Key = "tDay", ClockTime = 13.5, Brightness = 2.6, Ambient = Color3.fromRGB(120, 128, 145), Outdoor = Color3.fromRGB(145, 152, 168) },
		sunset = { Key = "tSunset", ClockTime = 17.7, Brightness = 2.1, Ambient = Color3.fromRGB(125, 92, 85), Outdoor = Color3.fromRGB(155, 115, 98) },
		night = { Key = "tNight", ClockTime = 23.0, Brightness = 0.9, Ambient = Color3.fromRGB(48, 56, 82), Outdoor = Color3.fromRGB(62, 72, 102) },
	}

	NV.Presets.Palette = {
		auto = { Key = "pAuto", Dot = Color3.fromRGB(168, 85, 247), Tint = Color3.fromRGB(255, 255, 255), Sat = 0.0, Con = 0.0 },
		warm = { Key = "pWarm", Dot = Color3.fromRGB(251, 191, 36), Tint = Color3.fromRGB(255, 232, 205), Sat = 0.2, Con = 0.12 },
		cold = { Key = "pCold", Dot = Color3.fromRGB(56, 189, 248), Tint = Color3.fromRGB(208, 230, 255), Sat = -0.08, Con = 0.14 },
		cinema = { Key = "pCinema", Dot = Color3.fromRGB(100, 116, 139), Tint = Color3.fromRGB(235, 240, 232), Sat = -0.15, Con = 0.25 },
		vibrant = { Key = "pVibrant", Dot = Color3.fromRGB(217, 70, 239), Tint = Color3.fromRGB(255, 248, 252), Sat = 0.38, Con = 0.18 },
	}

	local visualFolder = Instance.new("Folder")
	visualFolder.Name = "NullVisualsEffects"
	visualFolder.Parent = Workspace
	FX.visualFolder = visualFolder

	local function makeVolumePart(name, size, parent)
		local p = Instance.new("Part")
		p.Name = name; p.Size = size; p.Anchored = true; p.CanCollide = false; p.CanQuery = false; p.CanTouch = false; p.CastShadow = false; p.Transparency = 1
		p.Parent = parent or visualFolder
		return p
	end
	FX.makeVolumePart = makeVolumePart

	FX.nearVol = makeVolumePart("WeatherNearVol", Vector3.new(70, 34, 70))
	FX.farVol = makeVolumePart("WeatherFarVol", Vector3.new(190, 48, 190))
	FX.snowEmitters, FX.leafEmitters, FX.fogEmitters = {}, {}, {}

	local function createSnow(parent, baseRate, sizeSeq, speedMin, speedMax)
		local e = Instance.new("ParticleEmitter")
		e.Enabled = false; e.Rate = baseRate; e.Lifetime = NumberRange.new(4.5, 7.5); e.Speed = NumberRange.new(speedMin, speedMax)
		e.EmissionDirection = Enum.NormalId.Bottom; e.SpreadAngle = Vector2.new(28, 28); e.Drag = 0.25; e.RotSpeed = NumberRange.new(-80, 80); e.Rotation = NumberRange.new(0, 360)
		e.LightEmission = 0.45; e.Size = sizeSeq
		e.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.12, 0.08), NumberSequenceKeypoint.new(0.85, 0.15), NumberSequenceKeypoint.new(1, 1) })
		e.Color = ColorSequence.new(Color3.fromRGB(245, 252, 255), Color3.fromRGB(210, 236, 255))
		e.Parent = parent
		table.insert(FX.snowEmitters, { Emitter = e, BaseRate = baseRate, BaseMin = speedMin, BaseMax = speedMax })
	end

	local function createLeaves(parent, baseRate)
		local e = Instance.new("ParticleEmitter")
		e.Enabled = false; e.Rate = baseRate; e.Lifetime = NumberRange.new(4.5, 7.5); e.Speed = NumberRange.new(4, 8)
		e.EmissionDirection = Enum.NormalId.Bottom; e.SpreadAngle = Vector2.new(35, 35); e.Drag = 0.35; e.Rotation = NumberRange.new(0, 360); e.Squash = NumberSequence.new(0.6)
		e.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.28), NumberSequenceKeypoint.new(0.5, 0.52), NumberSequenceKeypoint.new(1, 0.22) })
		e.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.12, 0.05), NumberSequenceKeypoint.new(0.85, 0.1), NumberSequenceKeypoint.new(1, 1) })
		e.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(240, 145, 45)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(215, 75, 40)), ColorSequenceKeypoint.new(1, Color3.fromRGB(250, 195, 65)) })
		e.Parent = parent
		table.insert(FX.leafEmitters, { Emitter = e, BaseRate = baseRate })
	end

	local function createFogMist(parent, baseRate)
		local e = Instance.new("ParticleEmitter")
		e.Enabled = false; e.Rate = baseRate; e.Lifetime = NumberRange.new(5.5, 9.0); e.Speed = NumberRange.new(1.2, 2.8)
		e.SpreadAngle = Vector2.new(180, 18); e.Drag = 0.5; e.RotSpeed = NumberRange.new(-10, 10); e.Rotation = NumberRange.new(0, 360)
		e.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 12), NumberSequenceKeypoint.new(0.5, 22), NumberSequenceKeypoint.new(1, 16) })
		e.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.35, 0.90), NumberSequenceKeypoint.new(0.7, 0.92), NumberSequenceKeypoint.new(1, 1) })
		e.Color = ColorSequence.new(Color3.fromRGB(190, 204, 224))
		e.Parent = parent
		table.insert(FX.fogEmitters, { Emitter = e, BaseRate = baseRate })
	end

	local snowSeq = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.18, 0.32), NumberSequenceKeypoint.new(0.82, 0.24), NumberSequenceKeypoint.new(1, 0) })
	createSnow(FX.nearVol, 170, snowSeq, 4.5, 8.5)
	createSnow(FX.nearVol, 150, NumberSequence.new(0.14), 7.5, 12.0)
	createSnow(FX.farVol, 320, snowSeq, 5.0, 9.0)
	createLeaves(FX.nearVol, 50)
	createLeaves(FX.farVol, 90)
	createFogMist(FX.nearVol, 12)

	FX.ambientPart = makeVolumePart("PlayerAuraEmitter", Vector3.new(6.5, 6.5, 6.5))
	FX.ambientEmitter = Instance.new("ParticleEmitter")
	FX.ambientEmitter.Enabled = state.particles; FX.ambientEmitter.Rate = 24; FX.ambientEmitter.Lifetime = NumberRange.new(1.6, 3.0); FX.ambientEmitter.Speed = NumberRange.new(0.4, 1.4)
	FX.ambientEmitter.SpreadAngle = Vector2.new(180, 180); FX.ambientEmitter.LightEmission = 1; FX.ambientEmitter.Drag = 2.0
	FX.ambientEmitter.RotSpeed = NumberRange.new(-90, 90); FX.ambientEmitter.Rotation = NumberRange.new(0, 360)
	FX.ambientEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.25, 0.24), NumberSequenceKeypoint.new(0.75, 0.18), NumberSequenceKeypoint.new(1, 0) })
	FX.ambientEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.2, 0.05), NumberSequenceKeypoint.new(0.8, 0.1), NumberSequenceKeypoint.new(1, 1) })
	FX.ambientEmitter.Parent = FX.ambientPart

	FX.playerHighlight = Instance.new("Highlight")
	FX.playerHighlight.DepthMode = Enum.HighlightDepthMode.Occluded
	FX.playerHighlight.FillColor = BRAND_PURPLE; FX.playerHighlight.FillTransparency = 0.88
	FX.playerHighlight.OutlineColor = Color3.fromRGB(220, 185, 255); FX.playerHighlight.OutlineTransparency = 0
	FX.playerHighlight.Enabled = state.playerGlow; FX.playerHighlight.Parent = visualFolder

	FX.playerLightPart = makeVolumePart("PlayerGlowLight", Vector3.new(1, 1, 1))
	FX.playerLight = Instance.new("PointLight")
	FX.playerLight.Color = Color3.fromRGB(185, 135, 255); FX.playerLight.Brightness = 1.6; FX.playerLight.Range = 14
	FX.playerLight.Enabled = state.playerGlow; FX.playerLight.Parent = FX.playerLightPart

	local function bindCharacterGlow(char) if char then FX.playerHighlight.Adornee = char end end
	bindCharacterGlow(player.Character)
	player.CharacterAdded:Connect(bindCharacterGlow)

	FX.orbitNodes = {}
	local ORBIT_CONFIGS = {
		{ fx = 2.1, fy = 1.6, fz = 2.4, rx = 3.2, ry = 2.4, rz = 3.2, phase = 0.0, col1 = Color3.fromRGB(235, 225, 255), col2 = BRAND_PURPLE },
		{ fx = -2.5, fy = 1.9, fz = 1.8, rx = 2.8, ry = 2.2, rz = 3.4, phase = 1.5, col1 = Color3.fromRGB(180, 235, 255), col2 = Color3.fromRGB(99, 102, 241) },
		{ fx = 1.7, fy = -2.3, fz = -2.1, rx = 3.5, ry = 1.9, rz = 2.9, phase = 3.1, col1 = Color3.fromRGB(255, 210, 255), col2 = Color3.fromRGB(192, 132, 252) },
		{ fx = -1.9, fy = -1.7, fz = 2.7, rx = 2.6, ry = 2.6, rz = 2.8, phase = 4.6, col1 = Color3.fromRGB(140, 240, 255), col2 = Color3.fromRGB(139, 92, 246) },
		{ fx = 2.8, fy = 1.3, fz = -1.9, rx = 3.1, ry = 2.1, rz = 3.1, phase = 5.4, col1 = Color3.fromRGB(255, 255, 255), col2 = BRAND_PURPLE },
	}
	for i, cfg in ipairs(ORBIT_CONFIGS) do
		local node = makeVolumePart("OrbitRibbon_" .. i, Vector3.new(0.2, 0.2, 0.2))
		local a0 = Instance.new("Attachment"); a0.Position = Vector3.new(0, 0.18, 0); a0.Parent = node
		local a1 = Instance.new("Attachment"); a1.Position = Vector3.new(0, -0.18, 0); a1.Parent = node
		local trail = Instance.new("Trail")
		trail.Attachment0 = a0; trail.Attachment1 = a1; trail.FaceCamera = true; trail.LightEmission = 1; trail.Lifetime = 0.55; trail.MinLength = 0.05
		trail.Color = ColorSequence.new(cfg.col1, cfg.col2)
		trail.WidthScale = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.15), NumberSequenceKeypoint.new(0.25, 1.0), NumberSequenceKeypoint.new(1, 0) })
		trail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.05), NumberSequenceKeypoint.new(0.6, 0.3), NumberSequenceKeypoint.new(1, 1) })
		trail.Enabled = state.orbitTrails; trail.Parent = node
		table.insert(FX.orbitNodes, { Part = node, Trail = trail, Cfg = cfg })
	end
end

-- === КЭШ РИГА ПЕРСОНАЖА + ASSETLOADER + 3D КОСМЕТИКА (UGC) ===
local localRig = {
	Char = nil,
	Hum = nil,
	Root = nil,
	Torso = nil,
	Head = nil,
	RHand = nil,
	LArm = nil,
	Motors = {},
	IsR6 = false,
}

local nvExtra = {}
local AssetLoader = { Cache = {} }

do
	local Cosm = NV.Cosm
	Cosm.Slots = {}
	Cosm.InspectTimer = 0
	Cosm.SwingTimer = 0
	Cosm.HeavySwingTimer = 0
	Cosm.DrawTimer = 0
	Cosm.SwingSide = 1
	Cosm.InspectBlend = 0
	Cosm.LastAccent = nil
	Cosm.SpinAngle = 0
	Cosm.WingPhase = 0
	Cosm.WingAirBlend = 0
	Cosm.CurWingCF = CFrame.new()
	Cosm.CurHandCF = CFrame.new()
	Cosm.CurShoulderCF = CFrame.new()
	Cosm.CurArmRS = CFrame.new()
	Cosm.CurArmRE = CFrame.new()
	Cosm.CurArmRW = CFrame.new()
	Cosm.VmSwayX = 0
	Cosm.VmSwayY = 0
	Cosm.VmBobPhase = 0
	Cosm.VmBobAmp = 0
	local cosmBuildGen = 0

	local cosmFolder = Instance.new("Folder")
	cosmFolder.Name = "NullVisuals_Cosmetics"
	cosmFolder.Parent = NV.FX.visualFolder
	Cosm.Folder = cosmFolder

	function localRig.refresh(char)
		localRig.Char = char
		table.clear(localRig.Motors)
		if not char then
			localRig.Hum = nil; localRig.Root = nil; localRig.Torso = nil
			localRig.Head = nil; localRig.RHand = nil; localRig.LArm = nil
			return
		end
		local hum = char:FindFirstChildOfClass("Humanoid") or char:WaitForChild("Humanoid", 5)
		localRig.Hum = hum
		localRig.IsR6 = hum and (hum.RigType == Enum.HumanoidRigType.R6) or false
		localRig.Root = char:FindFirstChild("HumanoidRootPart") or char:WaitForChild("HumanoidRootPart", 5)
		localRig.Torso = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso") or localRig.Root
		localRig.Head = char:FindFirstChild("Head")
		localRig.RHand = char:FindFirstChild("RightHand") or char:FindFirstChild("Right Arm") or localRig.Torso
		localRig.LArm = char:FindFirstChild("LeftUpperArm") or char:FindFirstChild("Left Arm") or localRig.Torso
		for _, d in ipairs(char:GetDescendants()) do
			if d:IsA("Motor6D") and not d.Name:match("^NullCosm_") then
				localRig.Motors[d.Name] = d
			end
		end
	end

	local function resolveCosmColor(t)
		if state.cosmColor == "rainbow" then
			return Color3.fromHSV((t * 0.25) % 1, 0.85, 1)
		end
		local pr = NV.Presets.CosmColors[state.cosmColor]
		return (pr and pr.Color) or BRAND_PURPLE
	end
	Cosm.resolveColor = resolveCosmColor

	AssetLoader.InFlight = AssetLoader.InFlight or {}

	function AssetLoader.Load(assetId)
		local key = tostring(assetId)
		local cached = AssetLoader.Cache[key]
		if cached then
			return cached:Clone()
		end
		if AssetLoader.InFlight[key] then
			local waited = 0
			while AssetLoader.InFlight[key] and waited < 8 do
				task.wait(0.03)
				waited += 0.03
			end
			if AssetLoader.Cache[key] then
				return AssetLoader.Cache[key]:Clone()
			end
		end
		AssetLoader.InFlight[key] = true
		local obj = nil
		local ok, objs = pcall(function()
			return game:GetObjects("rbxassetid://" .. key)
		end)
		if ok and type(objs) == "table" and objs[1] then
			obj = objs[1]
		else
			local numId = tonumber(assetId)
			if numId then
				local ok2, model = pcall(function()
					return game:GetService("InsertService"):LoadAsset(numId)
				end)
				if ok2 and model then
					obj = model:GetChildren()[1] or model
				end
			end
		end
		AssetLoader.InFlight[key] = nil
		if not obj then return nil end
		AssetLoader.Cache[key] = obj:Clone()
		return obj
	end

	function AssetLoader.ExtractModel(obj, scaleFactor, centerMesh)
		if not obj then return nil, nil end
		local model = Instance.new("Model")
		model.Name = "NullCosm_Model"
		local parts = {}
		local handle = nil

		if obj:IsA("Accessory") then
			local h = obj:FindFirstChild("Handle")
			if h and h:IsA("BasePart") then
				h.Parent = model
				handle = h
				table.insert(parts, h)
			end
			obj:Destroy()
		else
			for _, d in ipairs(obj:GetDescendants()) do
				if d:IsA("Script") or d:IsA("LocalScript") or d:IsA("JointInstance") or d:IsA("WeldConstraint") then
					d:Destroy()
				end
			end
			if obj:IsA("BasePart") then
				obj.Parent = model
				handle = obj
				table.insert(parts, obj)
			else
				for _, d in ipairs(obj:GetDescendants()) do
					if d:IsA("BasePart") then
						d.Parent = model
						table.insert(parts, d)
						if d.Name == "Handle" then handle = d end
					end
				end
				obj:Destroy()
			end
		end

		if #parts == 0 then
			model:Destroy()
			return nil, nil
		end
		if not handle then
			local maxVol = -1
			for _, p in ipairs(parts) do
				local v = p.Size.X * p.Size.Y * p.Size.Z
				if v > maxVol then maxVol = v; handle = p end
			end
		end

		local sc = scaleFactor or 1
		local attachInfo = nil
		for _, ch in ipairs(handle:GetChildren()) do
			if ch:IsA("Attachment") then
				local cf = ch.CFrame
				attachInfo = {
					Name = ch.Name,
					CFrame = CFrame.new(cf.Position * sc) * (cf - cf.Position),
				}
				if ch.Name:match("Attachment$") then
					break
				end
			end
		end

		local origin = handle.CFrame
		for _, p in ipairs(parts) do
			for _, ch in ipairs(p:GetChildren()) do
				if ch:IsA("JointInstance") or ch:IsA("WeldConstraint") or ch:IsA("Attachment") or ch:IsA("Script") or ch:IsA("LocalScript") then
					ch:Destroy()
				elseif ch:IsA("SpecialMesh") then
					ch.Scale *= sc
					if centerMesh then
						ch.Offset = Vector3.zero
					else
						ch.Offset *= sc
					end
				end
			end
			local rel = origin:ToObjectSpace(p.CFrame)
			p.Size *= sc
			p.CFrame = origin * CFrame.new(rel.Position * sc) * (rel - rel.Position)
			p.Anchored = false
			p.CanCollide = false
			p.CanQuery = false
			p.CanTouch = false
			p.Massless = true
			p.CastShadow = false
			if p.Material == Enum.Material.Neon then
				p.Material = Enum.Material.Metal
			elseif p.Material == Enum.Material.Plastic then
				p.Material = Enum.Material.SmoothPlastic
			end
		end

		model.PrimaryPart = handle
		return model, attachInfo
	end

	function AssetLoader.StyleOutline(model, accent)
		local hl = Instance.new("Highlight")
		hl.DepthMode = Enum.HighlightDepthMode.Occluded
		hl.FillColor = accent
		hl.FillTransparency = 0.85
		hl.OutlineColor = accent
		hl.OutlineTransparency = 0.25
		hl.Adornee = model
		hl.Parent = model
		return hl
	end

	function AssetLoader.AttachMotor(model, targetBone, offsetCF, accent, addTrail, isDualWing, nameTag, c1CF)
		local primary = model.PrimaryPart
		if not primary or not targetBone or not targetBone.Parent then
			model:Destroy()
			return nil
		end

		local allParts = {}
		for _, p in ipairs(model:GetChildren()) do
			if p:IsA("BasePart") then table.insert(allParts, p) end
		end

		local useC1 = c1CF or CFrame.new()
		local baseOriginCF = primary.CFrame
		local targetWorldBase = targetBone.CFrame * offsetCF * useC1:Inverse()
		local function weldTo(rootPart, childPart)
			if not rootPart or not childPart or rootPart == childPart then return end
			local wc = Instance.new("WeldConstraint")
			wc.Part0 = rootPart; wc.Part1 = childPart; wc.Parent = rootPart
		end

		local mainMotor = nil
		local wingMode = nil
		local wingMotors = nil
		local wingTipHosts = nil

		if isDualWing then
			local leftParts, rightParts, centerParts = {}, {}, {}
			for _, p in ipairs(allParts) do
				local low = string.lower(p.Name)
				local relX = baseOriginCF:PointToObjectSpace(p.Position).X
				if low:find("left") or low:find("_l") or relX < -0.15 then
					table.insert(leftParts, p)
				elseif low:find("right") or low:find("_r") or relX > 0.15 then
					table.insert(rightParts, p)
				else
					table.insert(centerParts, p)
				end
			end

			local function pickLargest(list)
				local best, bestVol = nil, -1
				for _, p in ipairs(list) do
					local v = p.Size.X * p.Size.Y * p.Size.Z
					if v > bestVol then bestVol = v; best = p end
				end
				return best
			end

			if #leftParts > 0 and #rightParts > 0 then
				local rootL = pickLargest(leftParts)
				local rootR = pickLargest(rightParts)
				local relL = baseOriginCF:ToObjectSpace(rootL.CFrame)
				local relR = baseOriginCF:ToObjectSpace(rootR.CFrame)

				for _, p in ipairs(allParts) do
					p.CFrame = targetWorldBase * baseOriginCF:ToObjectSpace(p.CFrame)
				end
				for _, p in ipairs(leftParts) do weldTo(rootL, p) end
				for _, p in ipairs(rightParts) do weldTo(rootR, p) end

				model.Parent = cosmFolder

				local mL = Instance.new("Motor6D")
				mL.Name = "NullCosm_WingL"
				mL.Part0 = targetBone; mL.Part1 = rootL; mL.C0 = offsetCF; mL.C1 = relL:Inverse() * useC1; mL.Parent = rootL

				local mR = Instance.new("Motor6D")
				mR.Name = "NullCosm_WingR"
				mR.Part0 = targetBone; mR.Part1 = rootR; mR.C0 = offsetCF; mR.C1 = relR:Inverse() * useC1; mR.Parent = rootR

				local mCenter = nil
				if #centerParts > 0 then
					local rootC = pickLargest(centerParts)
					local relC = baseOriginCF:ToObjectSpace(rootC.CFrame)
					for _, p in ipairs(centerParts) do weldTo(rootC, p) end
					mCenter = Instance.new("Motor6D")
					mCenter.Name = "NullCosm_WingCenter"
					mCenter.Part0 = targetBone; mCenter.Part1 = rootC; mCenter.C0 = offsetCF; mCenter.C1 = relC:Inverse() * useC1; mCenter.Parent = rootC
				end

				mainMotor = mL
				wingMode = "dual"
				wingMotors = { L = mL, R = mR, Center = mCenter }
				wingTipHosts = { { Part = rootL, OffsetX = 0 }, { Part = rootR, OffsetX = 0 } }
			else
				for _, p in ipairs(allParts) do weldTo(primary, p) end
				primary.CFrame = targetWorldBase
				model.Parent = cosmFolder
				local m = Instance.new("Motor6D")
				m.Name = "NullCosm_" .. (nameTag or "Wings")
				m.Part0 = targetBone; m.Part1 = primary; m.C0 = offsetCF; m.C1 = useC1; m.Parent = primary
				mainMotor = m
				wingMode = "single"
				local spanX = math.max(primary.Size.X * 0.42, 1.4)
				wingTipHosts = { { Part = primary, OffsetX = -spanX }, { Part = primary, OffsetX = spanX } }
			end
		else
			for _, p in ipairs(allParts) do weldTo(primary, p) end
			primary.CFrame = targetWorldBase
			model.Parent = cosmFolder

			local m = Instance.new("Motor6D")
			m.Name = "NullCosm_" .. (nameTag or "Joint")
			m.Part0 = targetBone; m.Part1 = primary; m.C0 = offsetCF; m.C1 = useC1
			m.Parent = primary
			mainMotor = m
		end

		local tr = nil
		if addTrail then
			local sz = math.max(primary.Size.Y, primary.Size.Z, 1.2)
			local a0 = Instance.new("Attachment"); a0.Position = Vector3.new(0, sz * 0.35, 0); a0.Parent = primary
			local a1 = Instance.new("Attachment"); a1.Position = Vector3.new(0, -sz * 0.35, 0); a1.Parent = primary
			tr = Instance.new("Trail")
			tr.Attachment0 = a0; tr.Attachment1 = a1; tr.FaceCamera = true; tr.LightEmission = 0.55; tr.Lifetime = 0.14; tr.MinLength = 0.04
			tr.Color = ColorSequence.new(Color3.fromRGB(168, 85, 247), Color3.fromRGB(236, 72, 153))
			tr.WidthScale = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.30), NumberSequenceKeypoint.new(1, 0) })
			tr.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.52), NumberSequenceKeypoint.new(1, 1) })
			tr.Enabled = false; tr.Parent = primary
		end

		local hl = AssetLoader.StyleOutline(model, accent)
		local wingEmitter = nil
		local wingTrails = nil
		if isDualWing then
			hl.FillTransparency = 0.88
			hl.OutlineTransparency = 0.30
			hl.Enabled = state.cosmWingGlow

			local softColor = ColorSequence.new(accent:Lerp(Color3.new(1, 1, 1), 0.35), accent)
			wingEmitter = Instance.new("ParticleEmitter")
			wingEmitter.Rate = 10
			wingEmitter.Lifetime = NumberRange.new(0.9, 1.5)
			wingEmitter.Speed = NumberRange.new(0.4, 1.1)
			wingEmitter.SpreadAngle = Vector2.new(120, 120)
			wingEmitter.LightEmission = 0.7
			wingEmitter.Drag = 1.4
			wingEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.12), NumberSequenceKeypoint.new(1, 0) })
			wingEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.32), NumberSequenceKeypoint.new(1, 1) })
			wingEmitter.Color = softColor
			wingEmitter.Enabled = state.cosmWingGlow
			wingEmitter.Parent = primary

			wingTrails = {}
			if wingTipHosts then
				for _, tip in ipairs(wingTipHosts) do
					local ta0 = Instance.new("Attachment"); ta0.Position = Vector3.new(tip.OffsetX, 0.14, 0); ta0.Parent = tip.Part
					local ta1 = Instance.new("Attachment"); ta1.Position = Vector3.new(tip.OffsetX, -0.14, 0); ta1.Parent = tip.Part
					local wtr = Instance.new("Trail")
					wtr.Attachment0 = ta0; wtr.Attachment1 = ta1
					wtr.FaceCamera = true; wtr.LightEmission = 0.75; wtr.Lifetime = 0.35; wtr.MinLength = 0.05
					wtr.Color = softColor
					wtr.WidthScale = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.7), NumberSequenceKeypoint.new(1, 0) })
					wtr.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.45), NumberSequenceKeypoint.new(1, 1) })
					wtr.Enabled = state.cosmWingGlow
					wtr.Parent = tip.Part
					table.insert(wingTrails, wtr)
				end
			end
		end

		return {
			Model = model,
			Primary = primary,
			Motor = mainMotor,
			WingMode = wingMode,
			WingMotors = wingMotors,
			BaseC0 = offsetCF,
			BaseC1 = useC1,
			Highlight = hl,
			Trail = tr,
			WingEmitter = wingEmitter,
			WingTrails = wingTrails,
			InFirstPerson = false,
		}
	end

	-- ==========================================
	-- REAL 3D 1ST-PERSON VIEWMODEL ARMS (COUNTER BLOX CT / CS:GO) + KNIFE ANCHOR
	-- ==========================================
	local CS_CUSTOM_ASSETS = {
		KarambitAssetId = 13290314307, -- Karambit Fade (public Creator Store)
		ArmsAssetId     = 14179894403, -- Arms with Gloves & Clock (public Creator Store)
		ArmsFallbackId  = 15296481693, -- ThoughtMars Gloves fallback
	}

	local CS_ARMS_IDS = {
		cb_ct = 8797201933,
		csgo  = 14351919300,
	}

	local CS_GLOVE_TINTS = {
		default        = nil,
		pandora        = Color3.fromRGB(138, 66, 232),
		vice           = Color3.fromRGB(244, 72, 168),
		crimson        = Color3.fromRGB(210, 32, 42),
		superconductor = Color3.fromRGB(56, 189, 248),
		fade           = Color3.fromRGB(236, 72, 153),
		nocts          = Color3.fromRGB(22, 22, 26),
	}

	local vmArmMdl = Instance.new("Model")
	vmArmMdl.Name = "NullVisuals_VmArm"
	vmArmMdl.Parent = NV.FX.visualFolder

	local gloveTintHl = Instance.new("Highlight")
	gloveTintHl.Name = "NullVisuals_GloveTint"
	gloveTintHl.DepthMode = Enum.HighlightDepthMode.Occluded
	gloveTintHl.FillTransparency = 0.68
	gloveTintHl.OutlineTransparency = 0.92
	gloveTintHl.Adornee = vmArmMdl
	gloveTintHl.Enabled = false
	gloveTintHl.Parent = vmArmMdl

	Cosm.ActiveCSKnife = nil
	Cosm.CSKnifeModel = nil
	Cosm.VmArm = {
		Model = vmArmMdl,
	}

	local realArmsData = nil
	local armsGen = 0
	local armsLoadingKey = nil
	local vmArmVisible = false

	local function clearRealArms()
		for _, ch in ipairs(vmArmMdl:GetChildren()) do
			if ch ~= gloveTintHl then ch:Destroy() end
		end
		realArmsData = nil
		vmArmVisible = false
	end

	local function isWeaponOrHelperPart(p)
		if p.Transparency >= 0.99 then return true end
		local low = string.lower(p.Name)
		local pLow = p.Parent and string.lower(p.Parent.Name) or ""
		for _, badTok in ipairs({ "deagle", "pistol", "gun", "rifle", "weapon", "slide", "mag", "bullet", "trigger", "barrel", "sight", "muzzle", "knife", "fakecam", "camroot", "camera", "humanoidrootpart", "rootpart", "torso", "fake", "pivot" }) do
			if low:find(badTok, 1, true) or pLow:find(badTok, 1, true) then
				return true
			end
		end
		if p:IsA("Part") and not p:FindFirstChildOfClass("SpecialMesh") and not p:FindFirstChildOfClass("FileMesh") and p.Shape == Enum.PartType.Block then
			if p.Size.Magnitude < 1.1 or low == "head" or low == "root" or low == "handle" then
				return true
			end
		end
		return false
	end

	local function buildCharFallbackArms()
		local char = localRig.Char
		if not char then return nil end
		local leftList, rightList = {}, {}
		local leftNames = { LeftUpperArm = true, LeftLowerArm = true, LeftHand = true, ["Left Arm"] = true }
		local rightNames = { RightUpperArm = true, RightLowerArm = true, RightHand = true, ["Right Arm"] = true }
		for _, p in ipairs(char:GetChildren()) do
			if p:IsA("BasePart") and (leftNames[p.Name] or rightNames[p.Name]) then
				local cl = p:Clone()
				for _, ch in ipairs(cl:GetChildren()) do
					if ch:IsA("JointInstance") or ch:IsA("WeldConstraint") or ch:IsA("Attachment") or ch:IsA("Script") or ch:IsA("LocalScript") then
						ch:Destroy()
					end
				end
				cl.Anchored = true; cl.CanCollide = false; cl.CanQuery = false; cl.CanTouch = false; cl.CastShadow = false
				if leftNames[p.Name] then table.insert(leftList, cl) else table.insert(rightList, cl) end
			end
		end
		if #leftList == 0 or #rightList == 0 then return nil end
		local temp = Instance.new("Model")
		for _, p in ipairs(leftList) do p.Parent = temp end
		for _, p in ipairs(rightList) do p.Parent = temp end
		return temp
	end

	local function ingestArmsRoot(rootObj)
		if not rootObj then return nil end

		-- Если пак содержит несколько вложенных моделей, выбираем лучшую модель рук
		local subModels = {}
		for _, ch in ipairs(rootObj:GetChildren()) do
			if ch:IsA("Model") then
				local cnt = 0
				for _, d in ipairs(ch:GetDescendants()) do
					if d:IsA("BasePart") and not isWeaponOrHelperPart(d) then cnt += 1 end
				end
				if cnt >= 2 then table.insert(subModels, { Mdl = ch, Cnt = cnt, Name = string.lower(ch.Name) }) end
			end
		end
		local chosenRoot = rootObj
		if #subModels > 0 then
			table.sort(subModels, function(a, b)
				local aArm = (a.Name:find("arm") or a.Name:find("vm") or a.Name:find("glove") or a.Name:find("hand") or a.Name:find("view")) and 1 or 0
				local bArm = (b.Name:find("arm") or b.Name:find("vm") or b.Name:find("glove") or b.Name:find("hand") or b.Name:find("view")) and 1 or 0
				if aArm ~= bArm then return aArm > bArm end
				return a.Cnt > b.Cnt
			end)
			chosenRoot = subModels[1].Mdl
		end

		local nativeCamCF = nil
		for _, d in ipairs(chosenRoot:GetDescendants()) do
			if d:IsA("BasePart") then
				local low = string.lower(d.Name)
				if low == "camera" or low == "fakecamera" or low == "cam" or low == "head" or low == "humanoidrootpart" or low == "camroot" then
					nativeCamCF = d.CFrame
					break
				end
			end
		end

		local kept = {}
		for _, d in ipairs(chosenRoot:GetDescendants()) do
			if d:IsA("BasePart") and not isWeaponOrHelperPart(d) then
				table.insert(kept, d)
			end
		end
		if #kept == 0 then
			rootObj:Destroy()
			return nil
		end

		local minV = Vector3.new(math.huge, math.huge, math.huge)
		local maxV = Vector3.new(-math.huge, -math.huge, -math.huge)
		local lSum, lCnt, rSum, rCnt = Vector3.zero, 0, Vector3.zero, 0
		local camPosSum = Vector3.zero

		for _, p in ipairs(kept) do
			local cf = p.CFrame
			local half = p.Size * 0.5
			minV = minV:Min(cf.Position - half)
			maxV = maxV:Max(cf.Position + half)
			if nativeCamCF then
				camPosSum += nativeCamCF:PointToObjectSpace(cf.Position)
			end
			local low = string.lower(p.Name)
			if low:find("left") or low:find("_l") or low:find("l_") then
				lSum += cf.Position; lCnt += 1
			elseif low:find("right") or low:find("_r") or low:find("r_") then
				rSum += cf.Position; rCnt += 1
			end
		end

		local useNativeCam = false
		if nativeCamCF then
			local avgInCam = camPosSum / #kept
			if avgInCam.Z < -0.25 and avgInCam.Magnitude < 6.0 then
				useNativeCam = true
			end
		end

		local bbCenter = (minV + maxV) * 0.5
		local bbSize = maxV - minV
		local maxSpan = math.max(bbSize.X, bbSize.Y, bbSize.Z, 0.25)
		local normScale = useNativeCam and 1.0 or (2.65 / maxSpan)

		-- Авто-ориентация: если нет нативной камеры, крутим по Y на 90° чтобы правая рука была на +X, а кисти смотрели в -Z
		local rotFix = CFrame.new()
		if not useNativeCam then
			if lCnt > 0 and rCnt > 0 then
				local rightVec = (rSum / rCnt) - (lSum / lCnt)
				local bestDot, bestRot = -math.huge, rotFix
				for _, ang in ipairs({ 0, math.pi * 0.5, math.pi, -math.pi * 0.5 }) do
					local cand = CFrame.Angles(0, ang, 0)
					local rx = cand:VectorToWorldSpace(rightVec).X
					if rx > bestDot then
						bestDot = rx
						bestRot = cand
					end
				end
				rotFix = bestRot
			end

			local hZSum, hCnt, sZSum, sCnt = 0, 0, 0, 0
			for _, p in ipairs(kept) do
				local low = string.lower(p.Name)
				local localPos = (rotFix * CFrame.new(p.Position - bbCenter)).Position
				if low:find("hand") or low:find("glove") or low:find("finger") then
					hZSum += localPos.Z; hCnt += 1
				elseif low:find("sleeve") or low:find("arm") or low:find("forearm") or low:find("upper") then
					sZSum += localPos.Z; sCnt += 1
				end
			end
			if hCnt > 0 and sCnt > 0 and (hZSum / hCnt) > (sZSum / sCnt) and not (lCnt > 0 and rCnt > 0) then
				rotFix = rotFix * CFrame.Angles(0, math.pi, 0)
			end
		end

		local leftList, rightList = {}, {}
		local leftPosSum, rightPosSum = Vector3.zero, Vector3.zero

		for _, p in ipairs(kept) do
			p.Parent = vmArmMdl
			for _, ch in ipairs(p:GetChildren()) do
				if ch:IsA("JointInstance") or ch:IsA("WeldConstraint") or ch:IsA("Motor6D") or ch:IsA("Script") or ch:IsA("LocalScript") then
					ch:Destroy()
				end
			end
			local sm = p:FindFirstChildOfClass("SpecialMesh")
			p.Anchored = true
			p.CanCollide = false
			p.CanQuery = false
			p.CanTouch = false
			p.CastShadow = false

			local normCF
			if useNativeCam then
				normCF = nativeCamCF:ToObjectSpace(p.CFrame)
			else
				local origRel = CFrame.new(p.Position - bbCenter) * (p.CFrame - p.CFrame.Position)
				local aligned = rotFix * origRel
				normCF = CFrame.new(aligned.Position * normScale) * (aligned - aligned.Position)
			end

			local rec = {
				Part = p,
				BaseSize = p.Size * normScale,
				SM = sm,
				BaseMeshScale = sm and (sm.Scale * normScale) or nil,
				OrigColor = p.Color,
				OrigMat = p.Material,
				OrigTrans = p.Transparency,
				NormCF = normCF,
				LowName = string.lower(p.Name),
			}
			p.Transparency = 1
			p.CFrame = CFrame.new(0, -10000, 0)

			local low = rec.LowName
			local isL = low:find("left") or low:find("_l") or low:find("l_")
			local isR = low:find("right") or low:find("_r") or low:find("r_")
			if isL and not isR then
				table.insert(leftList, rec); leftPosSum += normCF.Position
			elseif isR and not isL then
				table.insert(rightList, rec); rightPosSum += normCF.Position
			elseif normCF.Position.X < 0 then
				table.insert(leftList, rec); leftPosSum += normCF.Position
			else
				table.insert(rightList, rec); rightPosSum += normCF.Position
			end
		end

		rootObj:Destroy()
		if #rightList == 0 then
			clearRealArms()
			return nil
		end

		local leftCenter = (#leftList > 0) and (leftPosSum / #leftList) or Vector3.new(-0.55, 0, 0)
		local rightCenter = rightPosSum / #rightList

		for _, rec in ipairs(leftList) do
			rec.RelCF = CFrame.new(rec.NormCF.Position - leftCenter) * (rec.NormCF - rec.NormCF.Position)
		end

		local baseEyeOffset = useNativeCam and Vector3.zero or Vector3.new(0, -0.58, -1.18)
		local bestGripZ, gripVec = math.huge, Vector3.new(0, 0.04, -0.25)
		for _, rec in ipairs(rightList) do
			rec.RelCF = CFrame.new(rec.NormCF.Position - rightCenter) * (rec.NormCF - rec.NormCF.Position)
			local isHand = rec.LowName:find("hand") or rec.LowName:find("glove") or rec.LowName:find("finger")
			if (isHand or bestGripZ == math.huge) and rec.RelCF.Position.Z < bestGripZ then
				bestGripZ = rec.RelCF.Position.Z
				gripVec = rec.RelCF.Position + Vector3.new(-0.04, 0.05, -0.10)
			end
		end

		local gripInEye = baseEyeOffset + rightCenter + gripVec
		local clampedEye = Vector3.new(
			math.clamp(gripInEye.X, 0.32, 0.86),
			math.clamp(gripInEye.Y, -0.68, -0.26),
			math.clamp(gripInEye.Z, -1.68, -1.05)
		)
		gripVec = clampedEye - (baseEyeOffset + rightCenter)

		return {
			LeftItems = leftList,
			RightItems = rightList,
			LeftCenter = leftCenter,
			RightCenter = rightCenter,
			RightGripLocal = gripVec,
			UseNativeCam = useNativeCam,
		}
	end

	Cosm.CSKnifeParts = nil
	local karamLoading = false

	function Cosm.ensureCSKarambit()
		if Cosm.CSKnifeModel and Cosm.CSKnifeModel.Parent and Cosm.CSKnifeParts and #Cosm.CSKnifeParts > 0 then
			return true
		end
		if karamLoading then return false end
		karamLoading = true
		if Cosm.CSKnifeModel then Cosm.CSKnifeModel:Destroy() end
		local mdl = Instance.new("Model")
		mdl.Name = "NullVisuals_CSKarambit"
		mdl.Parent = NV.FX.visualFolder
		Cosm.CSKnifeModel = mdl
		Cosm.CSKnifeParts = {}

		task.spawn(function()
			local raw = AssetLoader.Load(CS_CUSTOM_ASSETS.KarambitAssetId)
			karamLoading = false
			if not raw then return end
			if Cosm.CSKnifeModel ~= mdl or not mdl.Parent then
				raw:Destroy(); return
			end
			for _, d in ipairs(raw:GetDescendants()) do
				if d:IsA("LuaSourceContainer") or d:IsA("JointInstance") or d:IsA("WeldConstraint") then
					d:Destroy()
				end
			end
			local boxCF = raw:IsA("Model") and select(1, raw:GetBoundingBox()) or raw.CFrame
			local list = {}
			for _, d in ipairs(raw:GetDescendants()) do
				if d:IsA("BasePart") then
					local relCF = boxCF:Inverse() * d.CFrame
					local sm = d:FindFirstChildOfClass("SpecialMesh") or d:FindFirstChildOfClass("FileMesh")
					d.Anchored = true; d.CanCollide = false; d.CanQuery = false; d.CanTouch = false; d.CastShadow = false
					d.CFrame = CFrame.new(0, -10000, 0)
					table.insert(list, {
						Part = d,
						RelCF = relCF,
						BaseSize = d.Size,
						SM = sm,
						BaseMeshScale = sm and sm.Scale or nil,
					})
				end
			end
			for _, item in ipairs(list) do item.Part.Parent = mdl end
			raw:Destroy()
			Cosm.CSKnifeParts = list
		end)
		return false
	end

	function Cosm.updateCSKarambit(visible, targetCF, vScale)
		if not visible or not targetCF then
			Cosm.hideCSKarambit()
			return
		end
		if not Cosm.ensureCSKarambit() then return end
		local s = vScale or 1.0
		for _, item in ipairs(Cosm.CSKnifeParts) do
			local p = item.Part
			if p and p.Parent then
				p.Size = item.BaseSize * s
				if item.SM and item.BaseMeshScale then
					item.SM.Scale = item.BaseMeshScale * s
				end
				p.CFrame = targetCF * CFrame.new(item.RelCF.Position * s) * (item.RelCF - item.RelCF.Position)
			end
		end
	end

	function Cosm.hideCSKarambit()
		if Cosm.CSKnifeParts then
			for _, item in ipairs(Cosm.CSKnifeParts) do
				if item.Part and item.Part.Parent then
					item.Part.CFrame = CFrame.new(0, -10000, 0)
				end
			end
		end
	end

	function Cosm.loadRealArms(styleKey)
		local key = styleKey or state.csArmsModel or "clock_gloves"
		armsLoadingKey = key
		armsGen += 1
		local myGen = armsGen
		clearRealArms()

		task.spawn(function()
			local primaryId = (key == "clock_gloves") and CS_CUSTOM_ASSETS.ArmsAssetId or (CS_ARMS_IDS[key] or CS_CUSTOM_ASSETS.ArmsAssetId)
			local raw = AssetLoader.Load(primaryId) or AssetLoader.Load(CS_CUSTOM_ASSETS.ArmsFallbackId) or buildCharFallbackArms()
			if myGen ~= armsGen or not vmArmMdl.Parent then
				if raw then raw:Destroy() end
				return
			end
			if not raw then return end

			for _, d in ipairs(raw:GetDescendants()) do
				if d:IsA("LuaSourceContainer") or d:IsA("JointInstance") or d:IsA("WeldConstraint") then
					d:Destroy()
				end
			end

			local fakeCam = raw:FindFirstChild("FakeCamera", true)
			local la = raw:FindFirstChild("Left Arm", true)
			local ra = raw:FindFirstChild("Right Arm", true)
			local lg = raw:FindFirstChild("LeftGlove", true)
			local rg = raw:FindFirstChild("Glove", true)

			if fakeCam and la and ra and lg and rg then
				local armMid = (la.Position + ra.Position) * 0.5
				local gloveMid = (lg.Position + rg.Position) * 0.5
				local fwd = (gloveMid - armMid).Unit
				local srcBasis = CFrame.lookAt(fakeCam.Position, fakeCam.Position + fwd)
				local delta = CFrame.new(0, 0.14, 0.35) * srcBasis:Inverse()

				local tempParts = {}
				for _, d in ipairs(raw:GetDescendants()) do
					if d:IsA("BasePart") and not isWeaponOrHelperPart(d) then
						local camSpaceCF = delta * d.CFrame
						table.insert(tempParts, { P = d, CF = camSpaceCF, IsLeft = (camSpaceCF.Position.X < 0) })
					end
				end

				local lgPos = (delta * lg.CFrame).Position
				local rgPos = (delta * rg.CFrame).Position
				local lTuck = CFrame.new(lgPos + Vector3.new(0.42, 0.02, -0.10)) * CFrame.Angles(0, math.rad(-14), 0) * CFrame.new(-lgPos)
				local rTuck = CFrame.new(rgPos + Vector3.new(-0.45, 0.08, -0.10)) * CFrame.Angles(0, math.rad(16), 0) * CFrame.new(-rgPos)

				local lCenter = (lTuck * lgPos)
				local rCenter = (rTuck * rgPos)
				local leftList, rightList = {}, {}

				for _, tp in ipairs(tempParts) do
					local d = tp.P
					local finalCF = (tp.IsLeft and lTuck or rTuck) * tp.CF
					local center = tp.IsLeft and lCenter or rCenter
					local relCF = CFrame.new(finalCF.Position - center) * (finalCF - finalCF.Position)
					local sm = d:FindFirstChildOfClass("SpecialMesh") or d:FindFirstChildOfClass("FileMesh")
					d.Anchored = true; d.CanCollide = false; d.CanQuery = false; d.CanTouch = false; d.CastShadow = false
					d.CFrame = CFrame.new(0, -10000, 0)
					d.Parent = vmArmMdl
					local rec = {
						Part = d,
						RelCF = relCF,
						BaseSize = d.Size,
						SM = sm,
						BaseMeshScale = sm and sm.Scale or nil,
						OrigMat = d.Material,
						OrigColor = d.Color,
						OrigTrans = d.Transparency,
					}
					if tp.IsLeft then table.insert(leftList, rec) else table.insert(rightList, rec) end
				end
				raw:Destroy()
				realArmsData = {
					LeftItems = leftList,
					RightItems = rightList,
					LeftCenter = lCenter,
					RightCenter = rCenter,
					RightGripLocal = Vector3.zero,
					UseNativeCam = true,
				}
			else
				realArmsData = ingestArmsRoot(raw)
			end
		end)
	end

	local function updateArmPartGroup(list, armWorldCF, s, accent)
		local shaderOn = state.shaderHands
		for _, item in ipairs(list) do
			local p = item.Part
			if p and p.Parent then
				p.Size = item.BaseSize * s
				if item.SM and item.BaseMeshScale then
					item.SM.Scale = item.BaseMeshScale * s
				end
				p.CFrame = armWorldCF * CFrame.new(item.RelCF.Position * s) * (item.RelCF - item.RelCF.Position)
				if shaderOn then
					p.Material = Enum.Material.ForceField
					p.Color = accent
					p.Transparency = 0.16
				else
					p.Material = item.OrigMat
					p.Color = item.OrigColor
					p.Transparency = item.OrigTrans
				end
			end
		end
	end

	local function hideArmGroup(list)
		for _, item in ipairs(list) do
			local p = item.Part
			if p and p.Parent then
				p.Transparency = 1
				p.CFrame = CFrame.new(0, -10000, 0)
			end
		end
	end

	function Cosm.updateCSViewmodel(visible, camCF, animData, sc, accent)
		if not visible or not camCF then
			if vmArmVisible then
				vmArmVisible = false
				if realArmsData then
					hideArmGroup(realArmsData.LeftItems)
					hideArmGroup(realArmsData.RightItems)
				end
				gloveTintHl.Enabled = false
			end
			return nil
		end

		local wantKey = state.csArmsModel or "cb_ct"
		if armsLoadingKey ~= wantKey then
			Cosm.loadRealArms(wantKey)
		end

		if not realArmsData then
			gloveTintHl.Enabled = false
			return nil
		end

		vmArmVisible = true
		local s = sc or 1.0
		local col = accent or BRAND_PURPLE
		local offX, offY, offZ = (state.vmOffsetX or 0), (state.vmOffsetY or 0), (state.vmOffsetZ or 0)
		local swayCF = (animData and animData.SwayCF) or CFrame.new()
		local bobCF = (animData and animData.BobCF) or CFrame.new()
		local rightAnim = (animData and animData.RightArmCF) or CFrame.new()
		local leftAnim = (animData and animData.LeftArmCF) or CFrame.new()

		local baseOrigin = realArmsData.UseNativeCam
			and (camCF * CFrame.new(offX, offY, offZ) * swayCF * bobCF)
			or (camCF * CFrame.new(offX, -0.58 + offY, -1.18 + offZ) * swayCF * bobCF)
		local leftCF = baseOrigin * CFrame.new(realArmsData.LeftCenter * s) * leftAnim
		local rightCF = baseOrigin * CFrame.new(realArmsData.RightCenter * s) * rightAnim

		updateArmPartGroup(realArmsData.LeftItems, leftCF, s, col)
		updateArmPartGroup(realArmsData.RightItems, rightCF, s, col)

		local tint = CS_GLOVE_TINTS[state.csGloves]
		if tint and not state.shaderHands then
			gloveTintHl.FillColor = tint
			gloveTintHl.OutlineColor = tint:Lerp(Color3.new(1, 1, 1), 0.25)
			gloveTintHl.Enabled = true
		else
			gloveTintHl.Enabled = false
		end

		return rightCF * CFrame.new(realArmsData.RightGripLocal * s)
	end

	function Cosm.updateVmArm(visible)
		if not visible then
			Cosm.updateCSViewmodel(false)
		end
	end

	function Cosm.setFirstPerson(enable)
		state.fpViewmodel = (enable == true)
		pcall(function()
			if state.fpViewmodel then
				player.CameraMode = Enum.CameraMode.LockFirstPerson
				player.CameraMinZoomDistance = 0.5
				player.CameraMaxZoomDistance = 0.5
			elseif NV.Orig.Camera then
				player.CameraMinZoomDistance = NV.Orig.Camera.MinZoom
				player.CameraMaxZoomDistance = NV.Orig.Camera.MaxZoom
				player.CameraMode = NV.Orig.Camera.CameraMode
			end
		end)
		if not state.fpViewmodel then
			Cosm.updateCSViewmodel(false)
		end
	end

	local function clearCosmSlot(slotName)
		local s = Cosm.Slots[slotName]
		if s then
			if s.WingMotors then
				if s.WingMotors.L then s.WingMotors.L:Destroy() end
				if s.WingMotors.R then s.WingMotors.R:Destroy() end
				if s.WingMotors.Center then s.WingMotors.Center:Destroy() end
			elseif s.Motor then
				s.Motor:Destroy()
			end
			if s.Model then s.Model:Destroy() end
			Cosm.Slots[slotName] = nil
		end
	end
	Cosm.clearSlot = clearCosmSlot

	function Cosm.applyWingGlow()
		local wSlot = Cosm.Slots.Wings
		if not wSlot then return end
		local en = state.cosmWingGlow
		if wSlot.Highlight then wSlot.Highlight.Enabled = en end
		if wSlot.WingEmitter then wSlot.WingEmitter.Enabled = en end
		if wSlot.WingTrails then
			for _, wtr in ipairs(wSlot.WingTrails) do
				if wtr then wtr.Enabled = en end
			end
		end
	end

	Cosm.AssetLoader = AssetLoader

	function Cosm.findCatalogMeta(cat, assetId)
		local idNum = tonumber(assetId) or 0
		if idNum <= 0 then return nil end
		local list = CosmeticAssets.Catalog[cat]
		if list then
			for _, it in ipairs(list) do
				if it.Id == idNum then return it end
			end
		end
		return nil
	end

	function Cosm.buildDynamicConfig(slotKey, assetId)
		local idNum = tonumber(assetId) or 0
		if idNum <= 0 then return nil end
		local tpl = CosmeticAssets.SlotTemplates[slotKey]
		if not tpl then return nil end
		local meta = Cosm.findCatalogMeta(slotKey, idNum)
		local cfg = {}
		for k, v in pairs(tpl) do cfg[k] = v end
		cfg.Id = idNum
		if meta then
			if meta.Spin then cfg.Spin = meta.Spin end
			if meta.IsBlackHole then cfg.IsBlackHole = true end
		elseif slotKey == "Hats" then
			-- Автоопределение спина для нимбов из поиска каталога по ключевому слову
			local nm = meta and string.lower(meta.Name or "") or ""
			if nm:find("halo") or nm:find("нимб") then cfg.Spin = 1.1 end
		end
		return cfg
	end

	local slotBuildGen = {}
	local SLOT_STATE_MAP = {
		Wings    = "catalogWingsId",
		Hats     = "catalogHatId",
		Hair     = "catalogHairId",
		Face     = "catalogFaceId",
		Weapons  = "catalogWeaponId",
		Shoulder = "catalogShoulderId",
		Back     = "catalogBackId",
	}

	local function spawnSingleSlot(slotKey, cfg, addTrail, isWing, isBlackHole)
		local mySlotGen = (slotBuildGen[slotKey] or 0) + 1
		slotBuildGen[slotKey] = mySlotGen
		clearCosmSlot(slotKey)
		if not cfg then return end

		local char = localRig.Char
		if not char then return end
		local baseScale = state.cosmScale * (state.miniChar and 0.58 or 1.0)
		local isR6 = localRig.IsR6

		task.spawn(function()
			local raw = AssetLoader.Load(cfg.Id)
			if not raw and cfg.FallbackId then
				raw = AssetLoader.Load(cfg.FallbackId)
			end
			if slotBuildGen[slotKey] ~= mySlotGen or not localRig.Char or localRig.Char ~= char then
				if raw then raw:Destroy() end
				return
			end
			local boneName = isR6 and (cfg.R6Bone or cfg.Bone) or cfg.Bone
			local targetBone = char:FindFirstChild(boneName) or localRig.Torso
			if not targetBone then
				if raw then raw:Destroy() end
				return
			end
			local model, attachInfo = AssetLoader.ExtractModel(raw, baseScale * (cfg.Scale or 1.0), cfg.CenterMesh)
			if not model then return end
			if slotBuildGen[slotKey] ~= mySlotGen or not targetBone.Parent then
				model:Destroy(); return
			end
			local attachBone = targetBone
			local motorC0, motorC1
			if cfg.UseAutoAttach and attachInfo then
				local charAtt = targetBone:FindFirstChild(attachInfo.Name) or char:FindFirstChild(attachInfo.Name, true)
				if charAtt and charAtt:IsA("Attachment") and charAtt.Parent and charAtt.Parent:IsA("BasePart") then
					attachBone = charAtt.Parent
					local autoOff = cfg.AutoOffset or CFrame.new()
					motorC0 = charAtt.CFrame * CFrame.new(autoOff.Position * baseScale) * (autoOff - autoOff.Position)
					motorC1 = attachInfo.CFrame
				end
			end
			if not motorC0 then
				local off = (isR6 and cfg.R6Offset) and cfg.R6Offset or cfg.Offset
				motorC0 = CFrame.new(off.Position * baseScale) * (off - off.Position)
				motorC1 = CFrame.new()
			end
			local slot = AssetLoader.AttachMotor(model, attachBone, motorC0, resolveCosmColor(os.clock()), addTrail, isWing, slotKey, motorC1)
			if slot then
				slot.Config = cfg
				slot.VmNormScale = 1.0
				Cosm.Slots[slotKey] = slot
				if (isBlackHole or cfg.IsBlackHole) and model.PrimaryPart then
					local pe = Instance.new("ParticleEmitter")
					pe.Rate = 16; pe.Lifetime = NumberRange.new(0.8, 1.5); pe.Speed = NumberRange.new(0.3, 1.0)
					pe.SpreadAngle = Vector2.new(180, 180); pe.LightEmission = 0.9; pe.Drag = 1.8
					pe.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.14), NumberSequenceKeypoint.new(1, 0) })
					pe.Color = ColorSequence.new(Color3.fromRGB(168, 85, 247), Color3.fromRGB(76, 29, 149))
					pe.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.15), NumberSequenceKeypoint.new(1, 1) })
					pe.Parent = model.PrimaryPart
				end
			end
		end)
	end

	local origNativeHairTr = setmetatable({}, { __mode = "k" })
	function Cosm.syncNativeHairVisibility(ch)
		if not ch or not ch.Parent then return end
		local hideNative = ((tonumber(state.catalogHairId) or 0) > 0)
		for _, acc in ipairs(ch:GetChildren()) do
			if acc:IsA("Accessory") and not acc.Name:match("^NullCosm_") then
				local isHair = (acc.AccessoryType == Enum.AccessoryType.Hair) or (acc:FindFirstChild("HairAttachment", true) ~= nil)
				if isHair then
					for _, p in ipairs(acc:GetDescendants()) do
						if p:IsA("BasePart") then
							if hideNative then
								if origNativeHairTr[p] == nil then origNativeHairTr[p] = p.Transparency end
								p.Transparency = 1
							elseif origNativeHairTr[p] ~= nil then
								p.Transparency = origNativeHairTr[p]
							end
						end
					end
				end
			end
		end
	end

	function Cosm.rebuildSlot(slotKey)
		local sKey = SLOT_STATE_MAP[slotKey]
		if not sKey then return end
		Cosm.LastAccent = nil
		if slotKey == "Hair" and localRig.Char then
			Cosm.syncNativeHairVisibility(localRig.Char)
		end
		local assetId = tonumber(state[sKey]) or 0
		if assetId <= 0 then
			slotBuildGen[slotKey] = (slotBuildGen[slotKey] or 0) + 1
			clearCosmSlot(slotKey)
			return
		end
		local cfg = Cosm.buildDynamicConfig(slotKey, assetId)
		spawnSingleSlot(slotKey, cfg, false, slotKey == "Wings", cfg and cfg.IsBlackHole)
	end

	function Cosm.rebuild()
		cosmBuildGen += 1
		Cosm.LastAccent = nil
		if localRig.Char then Cosm.syncNativeHairVisibility(localRig.Char) end
		for _, slotKey in ipairs({ "Wings", "Hats", "Hair", "Face", "Weapons", "Shoulder", "Back" }) do
			Cosm.rebuildSlot(slotKey)
		end
		clearCosmSlot("Hand")
	end
end

-- === ОПТИМИЗАЦИЯ МИРА И FASTFLAGS ===
do
	local FPS = NV.FPS
	local savedMaterials = setmetatable({}, { __mode = "k" })
	local savedTextures = setmetatable({}, { __mode = "k" })
	local savedWorldFx = setmetatable({}, { __mode = "k" })
	local origQualityLevel = nil
	local appliedFFlagCount = 0

	function FPS.hasSetFFlag() return type(setfflag) == "function" end
	function FPS.getAppliedCount() return appliedFFlagCount end

	function FPS.applyFFlag(name, val)
		if not FPS.hasSetFFlag() then return false end
		local ok = pcall(setfflag, name, tostring(val))
		if ok then appliedFFlagCount += 1 end
		return ok
	end

	function FPS.applyFFlagList(list)
		if not FPS.hasSetFFlag() then return 0 end
		local okCount = 0
		for _, pair in ipairs(list) do
			if pcall(setfflag, pair[1], tostring(pair[2])) then okCount += 1 end
		end
		appliedFFlagCount += okCount
		return okCount
	end

	function FPS.applyFpsCap(cap)
		if type(setfpscap) == "function" then pcall(setfpscap, cap) end
		if FPS.hasSetFFlag() and cap > 0 then pcall(setfflag, "DFIntTaskSchedulerTargetFps", tostring(cap)) end
	end

	function FPS.applyLowTextures(enable)
		local vf = NV.FX.visualFolder
		if enable then
			for _, inst in ipairs(Workspace:GetDescendants()) do
				if not inst:IsDescendantOf(vf) then
					if inst:IsA("BasePart") and not inst:IsA("Terrain") then
						if savedMaterials[inst] == nil then savedMaterials[inst] = inst.Material end
						inst.Material = Enum.Material.SmoothPlastic
					elseif inst:IsA("Decal") or inst:IsA("Texture") then
						if savedTextures[inst] == nil then savedTextures[inst] = inst.Transparency end
						inst.Transparency = 1
					end
				end
			end
		else
			for inst, mat in pairs(savedMaterials) do if inst and inst.Parent then inst.Material = mat end end
			table.clear(savedMaterials)
			for inst, tr in pairs(savedTextures) do if inst and inst.Parent then inst.Transparency = tr end end
			table.clear(savedTextures)
		end
	end

	function FPS.applyNoWorldFx(enable)
		local vf = NV.FX.visualFolder
		if enable then
			for _, inst in ipairs(Workspace:GetDescendants()) do
				if not inst:IsDescendantOf(vf) then
					if inst:IsA("ParticleEmitter") or inst:IsA("Trail") or inst:IsA("Beam") or inst:IsA("Fire") or inst:IsA("Smoke") or inst:IsA("Sparkles") then
						if savedWorldFx[inst] == nil then savedWorldFx[inst] = inst.Enabled end
						inst.Enabled = false
					end
				end
			end
		else
			for inst, en in pairs(savedWorldFx) do if inst and inst.Parent then inst.Enabled = en end end
			table.clear(savedWorldFx)
		end
	end

	function FPS.applyOptimizations()
		Lighting.GlobalShadows = state.fpsNoShadows and false or NV.Orig.Lighting.GlobalShadows
		local ow = NV.Orig.Water
		if state.fpsLowWater then
			terrain.WaterWaveSize = 0; terrain.WaterWaveSpeed = 0; terrain.WaterReflectance = 0; terrain.WaterTransparency = 1
		else
			terrain.WaterWaveSize = ow.WaterWaveSize; terrain.WaterWaveSpeed = ow.WaterWaveSpeed; terrain.WaterReflectance = ow.WaterReflectance; terrain.WaterTransparency = ow.WaterTransparency
		end
		pcall(function()
			local rSettings = settings().Rendering
			if state.fpsMinQuality then
				if origQualityLevel == nil then origQualityLevel = rSettings.QualityLevel end
				rSettings.QualityLevel = Enum.QualityLevel.Level01
			elseif origQualityLevel ~= nil then
				rSettings.QualityLevel = origQualityLevel; origQualityLevel = nil
			end
		end)
		pcall(function() RunService:Set3dRenderingEnabled(not state.fpsDisable3D) end)
		if state.fpsCap > 0 then FPS.applyFpsCap(state.fpsCap) end
	end
end

-- === ESP КОНТЕЙНЕР, АВРОРА, ЧЁРНАЯ ДЫРА И applyAllVisuals ===
do
	local FX = NV.FX
	local ESP = NV.ESP
	local espFolder = Instance.new("Folder")
	espFolder.Name = "NullVisuals_ESP"; espFolder.Parent = FX.visualFolder
	ESP.Folder = espFolder
	ESP.Entries = {}
	ESP.WasEnabled = false

	local ESP_ORBIT_CFG = {
		{ fx = 2.2, fy = 1.7, fz = 2.3, rx = 2.7, ry = 2.0, rz = 2.7, phase = 0.0 },
		{ fx = -2.4, fy = -1.6, fz = 2.1, rx = 2.5, ry = 1.8, rz = 2.9, phase = 3.14 },
	}

	function ESP.destroyEntry(other)
		local e = ESP.Entries[other]
		if not e then return end
		if e.Folder then e.Folder:Destroy() end
		ESP.Entries[other] = nil
	end

	function ESP.hideEntry(entry)
		if not entry.Active then return end
		entry.Active = false
		entry.Highlight.Enabled = false
		entry.Billboard.Enabled = false
		entry.SparkEmit.Enabled = false
		entry.PointLight.Enabled = false
		for _, orb in ipairs(entry.Orbits) do orb.Trail.Enabled = false end
	end

	function ESP.resolveColor(other, t)
		if state.espColorPreset == "rainbow" then
			return Color3.fromHSV((t * 0.22) % 1, 0.85, 1)
		elseif state.espColorPreset == "team" then
			return (other.Team and other.TeamColor and other.TeamColor.Color) or BRAND_PURPLE
		end
		local pr = NV.Presets.EspColors[state.espColorPreset]
		return (pr and pr.Color) or BRAND_PURPLE
	end

	function ESP.createEntry(other)
		if other == player or ESP.Entries[other] then return end
		local f = Instance.new("Folder"); f.Name = "ESP_" .. other.Name; f.Parent = espFolder
		local hl = Instance.new("Highlight"); hl.Enabled = false; hl.Parent = f

		local bb = Instance.new("BillboardGui")
		bb.Name = "InfoTag"; bb.Size = UDim2.fromOffset(170, 38); bb.StudsOffset = Vector3.new(0, 3.1, 0); bb.AlwaysOnTop = true; bb.Enabled = false; bb.Parent = f

		local bg = Instance.new("Frame"); bg.Size = UDim2.fromScale(1, 1); bg.BackgroundColor3 = Color3.fromRGB(11, 13, 22); bg.BackgroundTransparency = 0.22; bg.BorderSizePixel = 0; bg.Parent = bb
		local bgCorner = Instance.new("UICorner"); bgCorner.CornerRadius = UDim.new(0, 8); bgCorner.Parent = bg
		local bgStroke = Instance.new("UIStroke"); bgStroke.Thickness = 1.2; bgStroke.Transparency = 0.25; bgStroke.Color = BRAND_PURPLE; bgStroke.Parent = bg

		local nameLbl = Instance.new("TextLabel"); nameLbl.Size = UDim2.new(1, -10, 0, 17); nameLbl.Position = UDim2.fromOffset(5, 2); nameLbl.BackgroundTransparency = 1
		nameLbl.Font = Enum.Font.GothamBold; nameLbl.TextSize = 12; nameLbl.TextColor3 = Color3.fromRGB(244, 246, 252); nameLbl.TextStrokeTransparency = 0.6; nameLbl.Text = other.DisplayName; nameLbl.Parent = bg

		local metaLbl = Instance.new("TextLabel"); metaLbl.Size = UDim2.new(1, -10, 0, 14); metaLbl.Position = UDim2.fromOffset(5, 20); metaLbl.BackgroundTransparency = 1
		metaLbl.Font = Enum.Font.Code; metaLbl.TextSize = 10; metaLbl.TextColor3 = Color3.fromRGB(168, 180, 205); metaLbl.Text = "100 HP • 0m"; metaLbl.Parent = bg

		local sparkPart = FX.makeVolumePart("ESPSpark_" .. other.Name, Vector3.new(5.5, 5.5, 5.5), f)
		local sparkEmit = Instance.new("ParticleEmitter")
		sparkEmit.Enabled = false; sparkEmit.Rate = 18; sparkEmit.Lifetime = NumberRange.new(1.3, 2.4); sparkEmit.Speed = NumberRange.new(0.4, 1.3)
		sparkEmit.SpreadAngle = Vector2.new(180, 180); sparkEmit.LightEmission = 1; sparkEmit.Drag = 2.0
		sparkEmit.RotSpeed = NumberRange.new(-90, 90); sparkEmit.Rotation = NumberRange.new(0, 360)
		sparkEmit.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.25, 0.22), NumberSequenceKeypoint.new(0.75, 0.16), NumberSequenceKeypoint.new(1, 0) })
		sparkEmit.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.2, 0.08), NumberSequenceKeypoint.new(0.8, 0.15), NumberSequenceKeypoint.new(1, 1) })
		sparkEmit.Parent = sparkPart

		local lightPart = FX.makeVolumePart("ESPLight_" .. other.Name, Vector3.new(1, 1, 1), f)
		local pLight = Instance.new("PointLight"); pLight.Brightness = 1.4; pLight.Range = 12; pLight.Enabled = false; pLight.Parent = lightPart

		local orbits = {}
		for i, cfg in ipairs(ESP_ORBIT_CFG) do
			local node = FX.makeVolumePart("ESPOrbit_" .. i, Vector3.new(0.2, 0.2, 0.2), f)
			local a0 = Instance.new("Attachment"); a0.Position = Vector3.new(0, 0.15, 0); a0.Parent = node
			local a1 = Instance.new("Attachment"); a1.Position = Vector3.new(0, -0.15, 0); a1.Parent = node
			local tr = Instance.new("Trail")
			tr.Attachment0 = a0; tr.Attachment1 = a1; tr.FaceCamera = true; tr.LightEmission = 1; tr.Lifetime = 0.45; tr.MinLength = 0.05
			tr.WidthScale = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.15), NumberSequenceKeypoint.new(0.25, 1.0), NumberSequenceKeypoint.new(1, 0) })
			tr.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.08), NumberSequenceKeypoint.new(0.6, 0.35), NumberSequenceKeypoint.new(1, 1) })
			tr.Enabled = false; tr.Parent = node
			table.insert(orbits, { Part = node, Trail = tr, Cfg = cfg })
		end

		ESP.Entries[other] = {
			Folder = f, Highlight = hl, Billboard = bb, Stroke = bgStroke, NameLbl = nameLbl, MetaLbl = metaLbl,
			SparkPart = sparkPart, SparkEmit = sparkEmit, LightPart = lightPart, PointLight = pLight, Orbits = orbits,
			Active = false, LastColor = nil, LastMeta = "",
		}
	end

	for _, p in ipairs(Players:GetPlayers()) do ESP.createEntry(p) end
	Players.PlayerAdded:Connect(ESP.createEntry)
	Players.PlayerRemoving:Connect(ESP.destroyEntry)

	FX.auroraBands = {}
	FX.bhCore = Instance.new("Part")
	FX.bhSparks = Instance.new("ParticleEmitter")
	FX.bhDiskBeams = {}

	local auroraFolder = Instance.new("Folder"); auroraFolder.Name = "AuroraBorealis"; auroraFolder.Parent = FX.visualFolder
	local AURORA_DEFS = {
		{ Offset = Vector3.new(-110, 130, -170), Span = 280, Width = 62, Phase = 0.0, C1 = Color3.fromRGB(45, 255, 175), C2 = Color3.fromRGB(130, 85, 255) },
		{ Offset = Vector3.new(50, 150, -220),   Span = 320, Width = 82, Phase = 1.6, C1 = Color3.fromRGB(56, 220, 255), C2 = Color3.fromRGB(190, 75, 255) },
		{ Offset = Vector3.new(-40, 140, 185),   Span = 270, Width = 58, Phase = 3.2, C1 = Color3.fromRGB(80, 255, 160), C2 = Color3.fromRGB(99, 102, 241) },
		{ Offset = Vector3.new(130, 138, 120),   Span = 290, Width = 74, Phase = 4.7, C1 = Color3.fromRGB(72, 240, 210), C2 = Color3.fromRGB(168, 85, 247) },
	}
	for i, def in ipairs(AURORA_DEFS) do
		local p0 = FX.makeVolumePart("AuroraA_" .. i, Vector3.new(1, 1, 1), auroraFolder)
		local p1 = FX.makeVolumePart("AuroraB_" .. i, Vector3.new(1, 1, 1), auroraFolder)
		local a0 = Instance.new("Attachment"); a0.Orientation = Vector3.new(0, 0, 0); a0.Parent = p0
		local a1 = Instance.new("Attachment"); a1.Orientation = Vector3.new(0, 0, 0); a1.Parent = p1
		local beam = Instance.new("Beam")
		beam.Attachment0 = a0; beam.Attachment1 = a1; beam.Width0 = def.Width; beam.Width1 = def.Width * 1.1
		beam.LightEmission = 0.9; beam.LightInfluence = 0; beam.Segments = 36; beam.FaceCamera = false
		beam.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, def.C1), ColorSequenceKeypoint.new(0.5, def.C2), ColorSequenceKeypoint.new(1, def.C1) })
		beam.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1.0), NumberSequenceKeypoint.new(0.25, 0.72), NumberSequenceKeypoint.new(0.5, 0.56), NumberSequenceKeypoint.new(0.75, 0.72), NumberSequenceKeypoint.new(1, 1.0) })
		beam.Enabled = state.aurora; beam.Parent = p0
		table.insert(FX.auroraBands, { P0 = p0, P1 = p1, Beam = beam, Def = def })
	end

	local bhModel = Instance.new("Model"); bhModel.Name = "SkyBlackHole"; bhModel.Parent = FX.visualFolder
	FX.bhCore.Shape = Enum.PartType.Ball; FX.bhCore.Size = Vector3.new(26, 26, 26)
	FX.bhCore.Anchored = true; FX.bhCore.CanCollide = false; FX.bhCore.CanQuery = false; FX.bhCore.CanTouch = false; FX.bhCore.CastShadow = false
	FX.bhCore.Material = Enum.Material.SmoothPlastic; FX.bhCore.Color = Color3.new(0, 0, 0); FX.bhCore.Reflectance = 0; FX.bhCore.Transparency = 1; FX.bhCore.Parent = bhModel

	local bhPhotonGui = Instance.new("BillboardGui")
	bhPhotonGui.Name = "PhotonRing"; bhPhotonGui.Size = UDim2.fromScale(29.5, 29.5); bhPhotonGui.AlwaysOnTop = false; bhPhotonGui.LightInfluence = 0; bhPhotonGui.Enabled = state.blackHole; bhPhotonGui.Parent = FX.bhCore
	local bhPhotonFrame = Instance.new("Frame"); bhPhotonFrame.Size = UDim2.fromScale(1, 1); bhPhotonFrame.BackgroundTransparency = 1; bhPhotonFrame.Parent = bhPhotonGui
	local bhPhotonCorner = Instance.new("UICorner"); bhPhotonCorner.CornerRadius = UDim.new(1, 0); bhPhotonCorner.Parent = bhPhotonFrame
	local bhPhotonStroke = Instance.new("UIStroke"); bhPhotonStroke.Thickness = 2.5; bhPhotonStroke.Color = Color3.fromRGB(216, 180, 254); bhPhotonStroke.Transparency = 0.25; bhPhotonStroke.Parent = bhPhotonFrame
	FX.bhPhotonGui = bhPhotonGui

	FX.bhDiskPivot = FX.makeVolumePart("BlackHoleDiskPivot", Vector3.new(1, 1, 1), bhModel)
	local BH_RING_DEFS = {
		{ Radius = 24, Width = 9,  Tr = 0.30, C1 = Color3.fromRGB(216, 180, 254), C2 = Color3.fromRGB(168, 85, 247) },
		{ Radius = 35, Width = 14, Tr = 0.52, C1 = Color3.fromRGB(168, 85, 247),  C2 = Color3.fromRGB(129, 140, 248) },
		{ Radius = 48, Width = 10, Tr = 0.72, C1 = Color3.fromRGB(99, 102, 241),  C2 = Color3.fromRGB(56, 189, 248) },
	}
	for rIdx, rd in ipairs(BH_RING_DEFS) do
		local atts = {}
		for q = 0, 3 do
			local ang = q * (math.pi * 0.5)
			local c, s = math.cos(ang), math.sin(ang)
			local att = Instance.new("Attachment")
			att.Name = "BhRing_" .. rIdx .. "_" .. q
			att.CFrame = CFrame.fromMatrix(Vector3.new(rd.Radius * c, 0, rd.Radius * s), Vector3.new(-s, 0, c), Vector3.new(c, 0, s))
			att.Parent = FX.bhDiskPivot
			table.insert(atts, att)
		end
		local curve = rd.Radius * 0.5523
		local rCol = ColorSequence.new(rd.C1, rd.C2)
		local rTr = NumberSequence.new(rd.Tr)
		for q = 1, 4 do
			local nq = (q % 4) + 1
			local bm = Instance.new("Beam")
			bm.Attachment0 = atts[q]; bm.Attachment1 = atts[nq]
			bm.CurveSize0 = curve; bm.CurveSize1 = curve
			bm.Width0 = rd.Width; bm.Width1 = rd.Width
			bm.Segments = 16; bm.FaceCamera = false; bm.LightEmission = 0.85; bm.LightInfluence = 0
			bm.Color = rCol; bm.Transparency = rTr; bm.Enabled = state.blackHole; bm.Parent = FX.bhDiskPivot
			table.insert(FX.bhDiskBeams, bm)
		end
	end

	FX.bhSparks.Enabled = false; FX.bhSparks.Rate = 45; FX.bhSparks.Lifetime = NumberRange.new(1.5, 3.0); FX.bhSparks.Speed = NumberRange.new(8, 18); FX.bhSparks.SpreadAngle = Vector2.new(180, 25); FX.bhSparks.LightEmission = 1; FX.bhSparks.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1.4), NumberSequenceKeypoint.new(1, 0) }); FX.bhSparks.Color = ColorSequence.new(Color3.fromRGB(230, 180, 255), Color3.fromRGB(90, 170, 255)); FX.bhSparks.Parent = FX.bhDiskPivot

	NV.Orig.MapAtmos = NV.Orig.MapAtmos or {}
	local function cacheMapAtmospheres()
		local list = {}
		for _, ch in ipairs(Lighting:GetChildren()) do
			if ch:IsA("Atmosphere") and ch ~= FX.atmosphere then
				if NV.Orig.MapAtmos[ch] == nil then
					NV.Orig.MapAtmos[ch] = {
						Density = ch.Density,
						Haze = ch.Haze,
						Offset = ch.Offset,
						Color = ch.Color,
						Decay = ch.Decay,
						Glare = ch.Glare,
					}
				end
				table.insert(list, ch)
			end
		end
		return list
	end

	local function applyAtmoValues(useCustom, dens, haze, off, col, decay, glare, tweenInfo)
		local mapList = cacheMapAtmospheres()
		if #mapList > 0 then
			FX.atmosphere.Density = 0
			FX.atmosphere.Haze = 0
			FX.atmosphere.Glare = 0
			if useCustom then
				local targetAtmo = mapList[1]
				if tweenInfo then
					TweenService:Create(targetAtmo, tweenInfo, { Density = dens, Haze = haze, Offset = off, Color = col, Decay = decay, Glare = glare }):Play()
				else
					targetAtmo.Density = dens; targetAtmo.Haze = haze; targetAtmo.Offset = off; targetAtmo.Color = col; targetAtmo.Decay = decay; targetAtmo.Glare = glare
				end
			else
				for _, ch in ipairs(mapList) do
					local orig = NV.Orig.MapAtmos[ch]
					if orig then
						ch.Density = orig.Density; ch.Haze = orig.Haze; ch.Offset = orig.Offset; ch.Color = orig.Color; ch.Decay = orig.Decay; ch.Glare = orig.Glare
					end
				end
			end
		elseif useCustom then
			if tweenInfo then
				TweenService:Create(FX.atmosphere, tweenInfo, { Density = dens, Haze = haze, Offset = off, Color = col, Decay = decay, Glare = glare }):Play()
			else
				FX.atmosphere.Density = dens; FX.atmosphere.Haze = haze; FX.atmosphere.Offset = off; FX.atmosphere.Color = col; FX.atmosphere.Decay = decay; FX.atmosphere.Glare = glare
			end
		else
			FX.atmosphere.Density = 0
			FX.atmosphere.Haze = 0
			FX.atmosphere.Glare = 0
		end
	end

	function FX.applyAllVisuals()
		local ol = NV.Orig.Lighting
		local sky = NV.Presets.Sky[state.skyMode]
		local tPreset = NV.Presets.Time[state.timeMode]
		local pal = NV.Presets.Palette[state.palette]
		local ti = TweenInfo.new(0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)

		if state.timeMode == "keep" then
			TweenService:Create(Lighting, ti, { ClockTime = ol.ClockTime, Brightness = ol.Brightness * (state.ultraMode and 1.15 or 1.0), Ambient = ol.Ambient, OutdoorAmbient = ol.OutdoorAmbient }):Play()
		else
			TweenService:Create(Lighting, ti, { ClockTime = tPreset.ClockTime, Brightness = tPreset.Brightness * (state.ultraMode and 1.15 or 1.0), Ambient = tPreset.Ambient, OutdoorAmbient = tPreset.Outdoor }):Play()
		end

		FX.clouds.Enabled = (state.skyMode ~= "clear")
		if FX.clouds.Enabled then
			TweenService:Create(FX.clouds, ti, { Cover = sky.Cover, Density = sky.Density, Color = sky.Color }):Play()
		end

		local isFog = (state.weather == "Fog")
		if isFog then
			local fogDens = math.clamp(0.56 + state.density * 0.22, 0.48, 0.92)
			local fogHaze = math.clamp(4.5 + state.density * 3.5, 3.0, 10.0)
			local fogCol = state.purpleAmbience and Color3.fromRGB(165, 115, 225) or Color3.fromRGB(184, 198, 220)
			local fogDec = state.purpleAmbience and Color3.fromRGB(82, 32, 128) or Color3.fromRGB(104, 120, 144)
			applyAtmoValues(true, fogDens, fogHaze, 0.0, fogCol, fogDec, 0, ti)
			Lighting.FogColor = fogCol
			Lighting.FogStart = 4
			Lighting.FogEnd = math.clamp(140 / math.max(state.density, 0.4), 45, 220)
		elseif state.skyMode ~= "clear" then
			applyAtmoValues(true, sky.AtmoDens, sky.AtmoHaze, 0.25, sky.Color, Color3.fromRGB(106, 112, 125), state.ultraMode and 0.45 or 0.08, ti)
			if not state.purpleAmbience then
				Lighting.FogStart = ol.FogStart
				Lighting.FogEnd = ol.FogEnd
				Lighting.FogColor = ol.FogColor
			end
		elseif not state.purpleAmbience then
			applyAtmoValues(false)
			Lighting.FogStart = ol.FogStart
			Lighting.FogEnd = ol.FogEnd
			Lighting.FogColor = ol.FogColor
		end

		Lighting.EnvironmentSpecularScale = state.ultraMode and 1.0 or ol.EnvironmentSpecularScale
		Lighting.EnvironmentDiffuseScale = state.ultraMode and 1.0 or ol.EnvironmentDiffuseScale
		Lighting.ShadowSoftness = state.ultraMode and 0.15 or ol.ShadowSoftness
		local baseExp = state.ultraMode and 0.16 or ol.ExposureCompensation
		Lighting.ExposureCompensation = baseExp + (state.gamma * 2.4)

		local ccOn = (state.palette ~= "auto") or state.ultraMode or (math.abs(state.gamma) > 0.005)
		FX.colorCorrection.Enabled = ccOn
		if ccOn then
			TweenService:Create(FX.colorCorrection, ti, { TintColor = pal.Tint, Saturation = pal.Sat + (state.ultraMode and 0.28 or 0), Contrast = pal.Con + (state.ultraMode and 0.14 or 0) }):Play()
			FX.colorCorrection.Brightness = state.gamma * 0.45
		else
			FX.colorCorrection.Saturation = 0
			FX.colorCorrection.Contrast = 0
			FX.colorCorrection.Brightness = 0
			FX.colorCorrection.TintColor = Color3.new(1, 1, 1)
		end

		FX.bloom.Enabled = state.softBloom or state.ultraMode
		FX.bloom.Intensity = state.ultraMode and 0.72 or 0.52
		FX.bloom.Size = state.ultraMode and 30 or 24
		FX.bloom.Threshold = state.ultraMode and 0.92 or 1.05
		FX.sunRays.Enabled = state.ultraMode
		FX.sunRays.Intensity = state.ultraMode and 0.24 or 0
		FX.depthOfField.Enabled = state.ultraMode

		if state.starrySky then
			if not FX.starSky or not FX.starSky.Parent then
				FX.starSky = Instance.new("Sky"); FX.starSky.Name = "NullVisuals_StarSky"; FX.starSky.StarCount = 5000; FX.starSky.CelestialBodiesShown = true; FX.starSky.Parent = Lighting
			end
		elseif FX.starSky then FX.starSky:Destroy(); FX.starSky = nil end

		for _, item in ipairs(FX.snowEmitters) do item.Emitter.Enabled = (state.weather == "Snow"); item.Emitter.Rate = item.BaseRate * state.density end
		for _, item in ipairs(FX.leafEmitters) do item.Emitter.Enabled = (state.weather == "Leaves"); item.Emitter.Rate = item.BaseRate * state.density end
		for _, item in ipairs(FX.fogEmitters) do item.Emitter.Enabled = isFog; item.Emitter.Rate = item.BaseRate * state.density end

		local auraCol = FX.resolveAuraColor(os.clock())
		local auraSoftSeq = ColorSequence.new(auraCol:Lerp(Color3.new(1, 1, 1), 0.35), auraCol)
		FX.ambientEmitter.Enabled = state.particles; FX.ambientEmitter.Color = auraSoftSeq
		FX.playerHighlight.Enabled = state.playerGlow; FX.playerHighlight.OutlineColor = auraCol; FX.playerHighlight.FillColor = auraCol
		FX.playerLight.Enabled = state.playerGlow; FX.playerLight.Color = auraCol
		for _, o in ipairs(FX.orbitNodes) do
			o.Trail.Enabled = state.orbitTrails
			o.Trail.Color = auraSoftSeq
		end
		for _, b in ipairs(FX.auroraBands) do b.Beam.Enabled = state.aurora end

		FX.bhCore.Transparency = state.blackHole and 0 or 1
		FX.bhPhotonGui.Enabled = state.blackHole
		for _, bm in ipairs(FX.bhDiskBeams) do bm.Enabled = state.blackHole end
		FX.bhSparks.Enabled = state.blackHole

		NV.FPS.applyOptimizations()
	end

	function FX.enforceLockedLighting()
		if state.fullBright then return end
		local ol = NV.Orig.Lighting
		if state.timeMode ~= "keep" then
			local tp = NV.Presets.Time[state.timeMode]
			if tp and tp.ClockTime then
				if math.abs(Lighting.ClockTime - tp.ClockTime) > 0.05 then
					Lighting.ClockTime = tp.ClockTime
				end
				Lighting.Brightness = tp.Brightness * (state.ultraMode and 1.15 or 1.0)
				Lighting.Ambient = tp.Ambient
				Lighting.OutdoorAmbient = tp.Outdoor
			end
		end
		if state.weather == "Fog" then
			local fogDens = math.clamp(0.56 + state.density * 0.22, 0.48, 0.92)
			local fogHaze = math.clamp(4.5 + state.density * 3.5, 3.0, 10.0)
			local fogCol = state.purpleAmbience and Color3.fromRGB(165, 115, 225) or Color3.fromRGB(184, 198, 220)
			local fogDec = state.purpleAmbience and Color3.fromRGB(82, 32, 128) or Color3.fromRGB(104, 120, 144)
			applyAtmoValues(true, fogDens, fogHaze, 0.0, fogCol, fogDec, 0)
			Lighting.FogColor = fogCol
			Lighting.FogStart = 4
			Lighting.FogEnd = math.clamp(140 / math.max(state.density, 0.4), 45, 220)
		elseif state.skyMode ~= "clear" then
			local sky = NV.Presets.Sky[state.skyMode]
			FX.clouds.Enabled = true
			FX.clouds.Cover = sky.Cover
			FX.clouds.Density = sky.Density
			FX.clouds.Color = sky.Color
			applyAtmoValues(true, sky.AtmoDens, sky.AtmoHaze, 0.25, sky.Color, Color3.fromRGB(106, 112, 125), state.ultraMode and 0.45 or 0.08)
		end
		if state.purpleAmbience then
			Lighting.FogColor = Color3.fromRGB(92, 34, 138)
			Lighting.FogEnd = math.min(Lighting.FogEnd, 280)
		end
		if math.abs(state.gamma) > 0.005 or state.ultraMode then
			Lighting.ExposureCompensation = (state.ultraMode and 0.16 or ol.ExposureCompensation) + (state.gamma * 2.4)
		end
	end

	Lighting:GetPropertyChangedSignal("ClockTime"):Connect(function()
		if state.timeMode ~= "keep" and not state.fullBright then
			local tp = NV.Presets.Time[state.timeMode]
			if tp and tp.ClockTime and math.abs(Lighting.ClockTime - tp.ClockTime) > 0.05 then
				Lighting.ClockTime = tp.ClockTime
			end
		end
	end)
end

-- ==========================================
-- 3. ЧИСТЫЙ БЕЗРАМОЧНЫЙ UI
-- ==========================================
do
	local U = NV.UI
	local UI = {
		ShellBg = Color3.fromRGB(11, 13, 22),
		HeaderBg = Color3.fromRGB(8, 10, 17),
		SidebarBg = Color3.fromRGB(9, 11, 19),
		CardBg = Color3.fromRGB(22, 26, 40),
		SubCardBg = Color3.fromRGB(13, 16, 26),
		Track = Color3.fromRGB(38, 43, 60),
		Text = Color3.fromRGB(244, 246, 252),
		Muted = Color3.fromRGB(148, 160, 184),
		Dim = Color3.fromRGB(100, 114, 138),
		Border = Color3.fromRGB(255, 255, 255),
	}
	U.Colors = UI

	local screenGui = Instance.new("ScreenGui")
	screenGui.Name = "NullVisualsUI"
	screenGui.DisplayOrder = 999
	screenGui.ResetOnSpawn = false
	screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	screenGui.Parent = playerGui
	U.ScreenGui = screenGui

	local function addCorner(inst, r) local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, r); c.Parent = inst; return c end
	local function addStroke(inst, tr, col, thick)
		local s = Instance.new("UIStroke")
		s.Color = col or UI.Border; s.Transparency = tr or 0.88; s.Thickness = thick or 1; s.Parent = inst
		return s
	end
	U.addCorner = addCorner
	U.addStroke = addStroke

	local function addBounce(btn)
		local sc = Instance.new("UIScale"); sc.Scale = 1; sc.Parent = btn
		btn.MouseEnter:Connect(function() TweenService:Create(sc, TweenInfo.new(0.16, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.03 }):Play() end)
		btn.MouseLeave:Connect(function() TweenService:Create(sc, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1.0 }):Play() end)
		btn.MouseButton1Down:Connect(function() TweenService:Create(sc, TweenInfo.new(0.08), { Scale = 0.94 }):Play() end)
		btn.MouseButton1Up:Connect(function() TweenService:Create(sc, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.02 }):Play() end)
	end
	U.addBounce = addBounce

	local fontItems, locItems = {}, {}
	U.FontItems = fontItems
	U.LocItems = locItems
	local function regFont(inst, baseSize, isBold)
		inst.TextSize = baseSize + state.fontSize
		table.insert(fontItems, { Obj = inst, Base = baseSize, Bold = (isBold ~= false) })
	end
	local function regLoc(inst, locKey) inst.Text = L(locKey); table.insert(locItems, { Obj = inst, Key = locKey }) end
	U.regFont = regFont
	U.regLoc = regLoc

	local function makeDraggable(frame, handle, onClickIfNoDrag)
		local dragging, moved = false, false
		local dragStart, startPos
		handle.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				dragging, moved = true, false; dragStart = input.Position; startPos = frame.Position
			end
		end)
		UserInputService.InputChanged:Connect(function(input)
			if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
				local d = input.Position - dragStart
				if d.Magnitude > 5 then moved = true end
				frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
			end
		end)
		UserInputService.InputEnded:Connect(function(input)
			if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
				dragging = false
				if not moved and onClickIfNoDrag then onClickIfNoDrag() end
			end
		end)
	end
	U.makeDraggable = makeDraggable

	-- Островок сверху справа
	local topHud = Instance.new("Frame")
	topHud.Name = "NullIsland"
	topHud.AnchorPoint = Vector2.new(1, 0)
	topHud.AutomaticSize = Enum.AutomaticSize.X
	topHud.Size = UDim2.fromOffset(0, 28)
	topHud.Position = UDim2.new(1, -14, 0, 8)
	topHud.BackgroundColor3 = UI.ShellBg
	topHud.BackgroundTransparency = 0.08
	topHud.BorderSizePixel = 0
	topHud.Visible = false
	topHud.ZIndex = 25
	topHud.Parent = screenGui
	addCorner(topHud, 8)
	U.TopHud = topHud

	local islandStrokeGrad = Instance.new("UIGradient")
	do
		local topHudPad = Instance.new("UIPadding"); topHudPad.PaddingLeft = UDim.new(0, 10); topHudPad.PaddingRight = UDim.new(0, 10); topHudPad.Parent = topHud
		local topHudStroke = addStroke(topHud, 0.25, BRAND_PURPLE, 1.3)
		islandStrokeGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, BRAND_PURPLE),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(99, 102, 241)),
			ColorSequenceKeypoint.new(1, BRAND_PURPLE),
		})
		islandStrokeGrad.Parent = topHudStroke
	end
	U.IslandStrokeGrad = islandStrokeGrad

	local topHudScale = Instance.new("UIScale"); topHudScale.Scale = 1; topHudScale.Parent = topHud
	local topHudText = Instance.new("TextLabel")
	topHudText.AutomaticSize = Enum.AutomaticSize.X
	topHudText.Size = UDim2.fromOffset(0, 28)
	topHudText.BackgroundTransparency = 1
	topHudText.RichText = true
	topHudText.TextColor3 = UI.Text
	regFont(topHudText, 12, true)
	topHudText.Parent = topHud
	U.TopHudScale = topHudScale
	U.TopHudText = topHudText

	topHud.MouseEnter:Connect(function() TweenService:Create(topHudScale, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.04 }):Play() end)
	topHud.MouseLeave:Connect(function() TweenService:Create(topHudScale, TweenInfo.new(0.18, Enum.EasingStyle.Quad), { Scale = 1.0 }):Play() end)

	-- Главное окно
	local mainContainer = Instance.new("Frame")
	mainContainer.Name = "MainMenuContainer"
	mainContainer.Size = UDim2.fromOffset(860, 535)
	mainContainer.Position = UDim2.new(0.5, -430, 0.5, -267)
	mainContainer.BackgroundTransparency = 1
	mainContainer.ZIndex = 5
	mainContainer.Parent = screenGui
	U.MainContainer = mainContainer

	local mainScale = Instance.new("UIScale"); mainScale.Scale = state.uiScale; mainScale.Parent = mainContainer
	U.MainScale = mainScale

	do
		local grip = Instance.new("TextButton")
		grip.Size = UDim2.fromOffset(22, 22); grip.Position = UDim2.new(1, -24, 1, -24); grip.BackgroundTransparency = 1
		grip.Text = "◢"; grip.TextColor3 = UI.Muted; grip.TextTransparency = 0.35; grip.Font = Enum.Font.GothamBold; grip.TextSize = 11; grip.ZIndex = 30; grip.Parent = mainContainer

		local resizing, resStart, resBase = false, nil, 1
		grip.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then resizing, resStart, resBase = true, i.Position, state.uiScale end end)
		UserInputService.InputChanged:Connect(function(i)
			if resizing and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
				state.uiScale = math.clamp(resBase + ((i.Position.X - resStart.X) + (i.Position.Y - resStart.Y)) / 420, 0.6, 1.35)
				mainScale.Scale = state.uiScale
			end
		end)
		UserInputService.InputEnded:Connect(function(i) if resizing and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then resizing = false end end)
	end

	local mainWin = Instance.new("Frame")
	mainWin.Size = UDim2.fromScale(1, 1)
	mainWin.BackgroundColor3 = UI.ShellBg
	mainWin.BackgroundTransparency = 0.06
	mainWin.BorderSizePixel = 0
	mainWin.ClipsDescendants = true
	mainWin.ZIndex = 5
	mainWin.Parent = mainContainer
	addCorner(mainWin, 20)
	U.MainWin = mainWin

	-- Шапка
	do
		local header = Instance.new("Frame")
		header.Size = UDim2.new(1, 0, 0, 60); header.BackgroundColor3 = UI.HeaderBg; header.BackgroundTransparency = 0.25; header.BorderSizePixel = 0; header.Parent = mainWin
		addCorner(header, 20); makeDraggable(mainContainer, header)

		local logoWrap = Instance.new("Frame")
		logoWrap.Size = UDim2.fromOffset(38, 38); logoWrap.Position = UDim2.fromOffset(16, 11); logoWrap.BackgroundTransparency = 1; logoWrap.Parent = header

		local logoGlowOuter = Instance.new("Frame")
		logoGlowOuter.AnchorPoint = Vector2.new(0.5, 0.5); logoGlowOuter.Position = UDim2.fromScale(0.5, 0.5); logoGlowOuter.Size = UDim2.fromOffset(52, 52)
		logoGlowOuter.BackgroundColor3 = BRAND_PURPLE; logoGlowOuter.BackgroundTransparency = 0.84; logoGlowOuter.BorderSizePixel = 0; logoGlowOuter.Parent = logoWrap; addCorner(logoGlowOuter, 16)
		U.LogoGlowOuter = logoGlowOuter

		local logoGlowInner = Instance.new("Frame")
		logoGlowInner.AnchorPoint = Vector2.new(0.5, 0.5); logoGlowInner.Position = UDim2.fromScale(0.5, 0.5); logoGlowInner.Size = UDim2.fromOffset(44, 44)
		logoGlowInner.BackgroundColor3 = Color3.fromRGB(192, 132, 252); logoGlowInner.BackgroundTransparency = 0.72; logoGlowInner.BorderSizePixel = 0; logoGlowInner.Parent = logoWrap; addCorner(logoGlowInner, 14)
		U.LogoGlowInner = logoGlowInner

		local badgeIcon = Instance.new("Frame")
		badgeIcon.Size = UDim2.fromScale(1, 1); badgeIcon.BackgroundColor3 = Color3.fromRGB(130, 60, 225); badgeIcon.BorderSizePixel = 0; badgeIcon.ZIndex = 2; badgeIcon.Parent = logoWrap; addCorner(badgeIcon, 11)

		local badgeGrad = Instance.new("UIGradient")
		badgeGrad.Color = ColorSequence.new(Color3.fromRGB(192, 110, 255), Color3.fromRGB(98, 48, 210)); badgeGrad.Rotation = 135; badgeGrad.Parent = badgeIcon

		local nGlowText = Instance.new("TextLabel")
		nGlowText.Size = UDim2.fromScale(1, 1); nGlowText.BackgroundTransparency = 1; nGlowText.Text = "N"; nGlowText.TextColor3 = Color3.fromRGB(230, 195, 255); nGlowText.TextTransparency = 0.5; nGlowText.Font = Enum.Font.GothamBlack; nGlowText.TextSize = 23; nGlowText.ZIndex = 3; nGlowText.Parent = badgeIcon

		local badgeGlyph = Instance.new("TextLabel")
		badgeGlyph.Size = UDim2.fromScale(1, 1); badgeGlyph.BackgroundTransparency = 1; badgeGlyph.Text = "N"; badgeGlyph.TextColor3 = Color3.fromRGB(255, 255, 255); badgeGlyph.Font = Enum.Font.GothamBlack; badgeGlyph.TextSize = 19; badgeGlyph.ZIndex = 4; badgeGlyph.Parent = badgeIcon

		local headerTitle = Instance.new("TextLabel"); headerTitle.Size = UDim2.fromOffset(220, 20); headerTitle.Position = UDim2.fromOffset(66, 12); headerTitle.BackgroundTransparency = 1; headerTitle.Text = "Null visual"; headerTitle.TextXAlignment = Enum.TextXAlignment.Left; headerTitle.TextColor3 = BRAND_PURPLE; regFont(headerTitle, 16, true); headerTitle.Parent = header
		local headerSub = Instance.new("TextLabel"); headerSub.Size = UDim2.fromOffset(440, 16); headerSub.Position = UDim2.fromOffset(66, 33); headerSub.BackgroundTransparency = 1; headerSub.TextXAlignment = Enum.TextXAlignment.Left; headerSub.TextColor3 = UI.Muted; regFont(headerSub, 11, false); regLoc(headerSub, "sub"); headerSub.Parent = header

		local resetBtn = Instance.new("TextButton"); resetBtn.Size = UDim2.fromOffset(80, 30); resetBtn.Position = UDim2.new(1, -176, 0.5, -15); resetBtn.BackgroundColor3 = UI.CardBg; resetBtn.BackgroundTransparency = 0.25; resetBtn.TextColor3 = UI.Text; resetBtn.AutoButtonColor = false; resetBtn.BorderSizePixel = 0; regFont(resetBtn, 11, true); regLoc(resetBtn, "reset"); resetBtn.Parent = header; addCorner(resetBtn, 10); addBounce(resetBtn)
		local closeBtn = Instance.new("TextButton"); closeBtn.Size = UDim2.fromOffset(78, 30); closeBtn.Position = UDim2.new(1, -90, 0.5, -15); closeBtn.BackgroundColor3 = Color3.fromRGB(72, 22, 36); closeBtn.BackgroundTransparency = 0.15; closeBtn.TextColor3 = Color3.fromRGB(254, 205, 211); closeBtn.AutoButtonColor = false; closeBtn.BorderSizePixel = 0; regFont(closeBtn, 11, true); regLoc(closeBtn, "close"); closeBtn.Parent = header; addCorner(closeBtn, 10); addBounce(closeBtn)
		U.ResetBtn = resetBtn
		U.CloseBtn = closeBtn
	end

	-- Сайдбар (7 разделов + ULTRA RTX + подсказка)
	local navButtons = {}
	U.NavButtons = navButtons
	do
		local sidebar = Instance.new("Frame"); sidebar.Size = UDim2.new(0, 192, 1, -72); sidebar.Position = UDim2.fromOffset(8, 64); sidebar.BackgroundColor3 = UI.SidebarBg; sidebar.BackgroundTransparency = 0.25; sidebar.BorderSizePixel = 0; sidebar.Parent = mainWin
		addCorner(sidebar, 16)

		local navHeader = Instance.new("TextLabel"); navHeader.Size = UDim2.new(1, -24, 0, 14); navHeader.Position = UDim2.fromOffset(14, 9); navHeader.BackgroundTransparency = 1; navHeader.TextXAlignment = Enum.TextXAlignment.Left; navHeader.TextColor3 = UI.Dim; regFont(navHeader, 10, true); regLoc(navHeader, "sections"); navHeader.Parent = sidebar
		local navSlider = Instance.new("Frame"); navSlider.Size = UDim2.fromOffset(3, 20); navSlider.Position = UDim2.fromOffset(4, 36); navSlider.BackgroundColor3 = BRAND_PURPLE; navSlider.BorderSizePixel = 0; navSlider.ZIndex = 12; navSlider.Parent = sidebar; addCorner(navSlider, 99)
		U.NavSlider = navSlider

		local function makeNavCard(yPos, key, titleKey, subKey, iconColor)
			local b = Instance.new("TextButton"); b.Size = UDim2.new(1, -18, 0, 36); b.Position = UDim2.fromOffset(9, yPos); b.BackgroundColor3 = UI.CardBg; b.BackgroundTransparency = 1; b.Text = ""; b.AutoButtonColor = false; b.BorderSizePixel = 0; b.Parent = sidebar
			addCorner(b, 10); local st = addStroke(b, 1, UI.Border, 1); addBounce(b)
			local ic = Instance.new("Frame"); ic.Size = UDim2.fromOffset(22, 22); ic.Position = UDim2.fromOffset(8, 7); ic.BackgroundColor3 = iconColor; ic.BackgroundTransparency = 0.82; ic.BorderSizePixel = 0; ic.Parent = b; addCorner(ic, 7)
			local icDot = Instance.new("Frame"); icDot.Size = UDim2.fromOffset(8, 8); icDot.AnchorPoint = Vector2.new(0.5, 0.5); icDot.Position = UDim2.fromScale(0.5, 0.5); icDot.BackgroundColor3 = iconColor; icDot.BorderSizePixel = 0; icDot.Parent = ic; addCorner(icDot, 99)
			local t = Instance.new("TextLabel"); t.Size = UDim2.new(1, -40, 0, 14); t.Position = UDim2.fromOffset(36, 4); t.BackgroundTransparency = 1; t.TextXAlignment = Enum.TextXAlignment.Left; t.TextColor3 = UI.Text; regFont(t, 11, true); regLoc(t, titleKey); t.Parent = b
			local s = Instance.new("TextLabel"); s.Size = UDim2.new(1, -40, 0, 12); s.Position = UDim2.fromOffset(36, 19); s.BackgroundTransparency = 1; s.TextXAlignment = Enum.TextXAlignment.Left; s.TextColor3 = UI.Muted; regFont(s, 9, false); regLoc(s, subKey); s.Parent = b
			navButtons[key] = { Btn = b, Stroke = st, Title = t, Y = yPos }
		end

		makeNavCard(28, "all", "navAll", "navAllSub", BRAND_PURPLE)
		makeNavCard(68, "weather", "navWeather", "navWeatherSub", Color3.fromRGB(56, 189, 248))
		makeNavCard(108, "visual", "navVisual", "navVisualSub", Color3.fromRGB(192, 132, 252))
		makeNavCard(148, "esp", "navEsp", "navEspSub", Color3.fromRGB(244, 63, 94))
		makeNavCard(188, "cosm", "navCosm", "navCosmSub", Color3.fromRGB(236, 72, 153))
		makeNavCard(228, "fps", "navFps", "navFpsSub", Color3.fromRGB(34, 197, 94))
		makeNavCard(268, "misc", "navMisc", "navMiscSub", Color3.fromRGB(52, 211, 153))

		local ultraBtn = Instance.new("TextButton"); ultraBtn.Size = UDim2.new(1, -18, 0, 42); ultraBtn.Position = UDim2.fromOffset(9, 314); ultraBtn.BackgroundColor3 = UI.CardBg; ultraBtn.BackgroundTransparency = 0.4; ultraBtn.Text = ""; ultraBtn.AutoButtonColor = false; ultraBtn.BorderSizePixel = 0; ultraBtn.Parent = sidebar; addCorner(ultraBtn, 11)
		local ultraStroke = addStroke(ultraBtn, 0.85, Color3.fromRGB(251, 191, 36), 1.2); addBounce(ultraBtn)
		local ultraTitle = Instance.new("TextLabel"); ultraTitle.Size = UDim2.new(1, -18, 0, 14); ultraTitle.Position = UDim2.fromOffset(12, 5); ultraTitle.BackgroundTransparency = 1; ultraTitle.Text = "ULTRA RTX"; ultraTitle.TextXAlignment = Enum.TextXAlignment.Left; ultraTitle.TextColor3 = UI.Text; regFont(ultraTitle, 11, true); ultraTitle.Parent = ultraBtn
		local ultraSub = Instance.new("TextLabel"); ultraSub.Size = UDim2.new(1, -18, 0, 12); ultraSub.Position = UDim2.fromOffset(12, 21); ultraSub.BackgroundTransparency = 1; ultraSub.TextXAlignment = Enum.TextXAlignment.Left; ultraSub.TextColor3 = UI.Muted; regFont(ultraSub, 9, false); ultraSub.Parent = ultraBtn
		NV.Binds.Register({
			Id = "ultraMode",
			NameRu = "ULTRA RTX",
			NameEn = "ULTRA RTX",
			IsOnFn = function() return state.ultraMode end,
			ToggleFn = function()
				state.ultraMode = not state.ultraMode
				NV.FX.applyAllVisuals()
				if U.refreshUI then U.refreshUI() end
			end,
		})
		NV.Binds.AttachCard(ultraBtn, "ultraMode", 60, 11)
		U.UltraBtn = ultraBtn
		U.UltraStroke = ultraStroke
		U.UltraTitle = ultraTitle
		U.UltraSub = ultraSub

		local hintBar = Instance.new("Frame"); hintBar.Size = UDim2.new(1, -18, 0, 30); hintBar.Position = UDim2.new(0, 9, 1, -38); hintBar.BackgroundColor3 = UI.CardBg; hintBar.BackgroundTransparency = 0.65; hintBar.BorderSizePixel = 0; hintBar.Parent = sidebar; addCorner(hintBar, 10)
		local hintLbl = Instance.new("TextLabel"); hintLbl.Size = UDim2.new(1, -50, 1, 0); hintLbl.Position = UDim2.fromOffset(10, 0); hintLbl.BackgroundTransparency = 1; hintLbl.TextXAlignment = Enum.TextXAlignment.Left; hintLbl.TextColor3 = UI.Muted; regFont(hintLbl, 10, false); regLoc(hintLbl, "hint"); hintLbl.Parent = hintBar
		local hintKey = Instance.new("TextLabel"); hintKey.Size = UDim2.fromOffset(34, 18); hintKey.Position = UDim2.new(1, -40, 0.5, -9); hintKey.BackgroundColor3 = UI.Track; hintKey.Text = NV.Binds.Format(state.bindMenuKey); hintKey.TextColor3 = UI.Text; hintKey.Font = Enum.Font.Code; hintKey.TextSize = 9; hintKey.BorderSizePixel = 0; hintKey.Parent = hintBar; addCorner(hintKey, 6)
		U.HintKey = hintKey
	end

	-- Правая прокручиваемая область
	do
		local contentScroll = Instance.new("ScrollingFrame")
		contentScroll.Size = UDim2.new(1, -214, 1, -72); contentScroll.Position = UDim2.fromOffset(208, 64)
		contentScroll.BackgroundTransparency = 1; contentScroll.BorderSizePixel = 0; contentScroll.ScrollBarThickness = 4; contentScroll.ScrollBarImageColor3 = BRAND_PURPLE
		contentScroll.CanvasSize = UDim2.new(0, 0, 0, 0); contentScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y; contentScroll.Parent = mainWin

		local colsHolder = Instance.new("Frame"); colsHolder.Size = UDim2.new(1, -10, 0, 0); colsHolder.AutomaticSize = Enum.AutomaticSize.Y; colsHolder.BackgroundTransparency = 1; colsHolder.Parent = contentScroll
		local padBot = Instance.new("UIPadding"); padBot.PaddingBottom = UDim.new(0, 18); padBot.Parent = colsHolder
		U.ColsHolder = colsHolder

		local function makeCol(sz, pos, vis)
			local f = Instance.new("Frame"); f.Size = sz; if pos then f.Position = pos end
			f.AutomaticSize = Enum.AutomaticSize.Y; f.BackgroundTransparency = 1; f.Visible = vis; f.Parent = colsHolder
			local ly = Instance.new("UIListLayout"); ly.Padding = UDim.new(0, 10); ly.SortOrder = Enum.SortOrder.LayoutOrder; ly.Parent = f
			return f
		end

		U.ColWeather = makeCol(UDim2.new(0.5, -6, 0, 0), nil, true)
		U.ColVisual = makeCol(UDim2.new(0.5, -6, 0, 0), UDim2.new(0.5, 6, 0, 0), true)
		U.ColEsp = makeCol(UDim2.new(1, 0, 0, 0), nil, false)
		U.ColCosm = makeCol(UDim2.new(1, 0, 0, 0), nil, false)
		U.ColFps = makeCol(UDim2.new(1, 0, 0, 0), nil, false)
		U.ColMisc = makeCol(UDim2.new(1, 0, 0, 0), nil, false)
	end

	local accentElements, sliderUpdaters, toggleUpdaters = {}, {}, {}
	U.AccentElements = accentElements
	U.SliderUpdaters = sliderUpdaters
	U.ToggleUpdaters = toggleUpdaters

	local function makeColHeader(parent, locKey, tag, order)
		local h = Instance.new("Frame"); h.Size = UDim2.new(1, 0, 0, 26); h.BackgroundTransparency = 1; h.LayoutOrder = order; h.Parent = parent
		local t = Instance.new("TextLabel"); t.Size = UDim2.new(1, -76, 1, 0); t.BackgroundTransparency = 1; t.TextXAlignment = Enum.TextXAlignment.Left; t.TextColor3 = UI.Text; regFont(t, 14, true); regLoc(t, locKey); t.Parent = h
		local tg = Instance.new("TextLabel"); tg.Size = UDim2.fromOffset(66, 20); tg.Position = UDim2.new(1, -66, 0.5, -10); tg.BackgroundColor3 = UI.CardBg; tg.BackgroundTransparency = 0.45; tg.Text = tag; tg.TextColor3 = UI.Muted; tg.Font = Enum.Font.Code; tg.TextSize = 9; tg.BorderSizePixel = 0; tg.Parent = h; addCorner(tg, 8)
	end
	U.makeColHeader = makeColHeader

	local function makeCard(parent, height, order)
		local f = Instance.new("Frame"); f.Size = UDim2.new(1, 0, 0, height); f.BackgroundColor3 = UI.CardBg; f.BackgroundTransparency = 0.52; f.BorderSizePixel = 0; f.LayoutOrder = order; f.Parent = parent
		addCorner(f, 14)
		local st = addStroke(f, 0.9)
		f.MouseEnter:Connect(function()
			TweenService:Create(f, TweenInfo.new(0.16), { BackgroundTransparency = 0.36 }):Play()
			TweenService:Create(st, TweenInfo.new(0.16), { Transparency = 0.65, Color = NV.Presets.Weather[state.weather].Accent }):Play()
		end)
		f.MouseLeave:Connect(function()
			TweenService:Create(f, TweenInfo.new(0.2), { BackgroundTransparency = 0.52 }):Play()
			TweenService:Create(st, TweenInfo.new(0.2), { Transparency = 0.9, Color = UI.Border }):Play()
		end)
		return f
	end
	U.makeCard = makeCard

	local function makeSwitch(parent, pos, getVal, onToggle)
		local sw = Instance.new("TextButton"); sw.Size = UDim2.fromOffset(42, 22); sw.Position = pos; sw.Text = ""; sw.AutoButtonColor = false; sw.BorderSizePixel = 0; sw.Parent = parent; addCorner(sw, 99)
		local dot = Instance.new("Frame"); dot.Size = UDim2.fromOffset(16, 16); dot.BackgroundColor3 = Color3.fromRGB(255, 255, 255); dot.BorderSizePixel = 0; dot.Parent = sw; addCorner(dot, 99)
		local function refresh()
			local on = getVal()
			TweenService:Create(sw, TweenInfo.new(0.22), { BackgroundColor3 = on and NV.Presets.Weather[state.weather].Accent or UI.Track }):Play()
			TweenService:Create(dot, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = on and UDim2.fromOffset(23, 3) or UDim2.fromOffset(3, 3) }):Play()
		end
		table.insert(toggleUpdaters, refresh)
		sw.MouseButton1Click:Connect(function() onToggle(not getVal()); refresh() end)
		refresh()
	end
	U.makeSwitch = makeSwitch

	local function makeToggleRowCard(parent, order, titleKey, subKey, getVal, onToggle, bindId, bindStateKey)
		local c = makeCard(parent, 52, order)
		local t = Instance.new("TextLabel"); t.Size = UDim2.new(1, -124, 0, 18); t.Position = UDim2.fromOffset(12, 8); t.BackgroundTransparency = 1; t.TextXAlignment = Enum.TextXAlignment.Left; t.TextColor3 = UI.Text; regFont(t, 12, true); regLoc(t, titleKey); t.Parent = c
		local s = Instance.new("TextLabel"); s.Size = UDim2.new(1, -124, 0, 14); s.Position = UDim2.fromOffset(12, 28); s.BackgroundTransparency = 1; s.TextXAlignment = Enum.TextXAlignment.Left; s.TextColor3 = UI.Muted; regFont(s, 10, false); regLoc(s, subKey); s.Parent = c
		makeSwitch(c, UDim2.new(1, -54, 0.5, -11), getVal, onToggle)
		local id = bindId or titleKey
		NV.Binds.Register({
			Id = id,
			NameRu = LOC.RU[titleKey] or titleKey,
			NameEn = LOC.EN[titleKey] or titleKey,
			StateKey = bindStateKey,
			IsOnFn = getVal,
			ToggleFn = function()
				onToggle(not getVal())
				if U.refreshUI then U.refreshUI() end
			end,
		})
		NV.Binds.AttachCard(c, id, 116)
		return c
	end
	U.makeToggleRowCard = makeToggleRowCard

	local function attachSlider(container, yPos, minVal, maxVal, getVal, formatFn, setVal, valLabel)
		local track = Instance.new("Frame"); track.Size = UDim2.new(1, -24, 0, 6); track.Position = UDim2.fromOffset(12, yPos); track.BackgroundColor3 = UI.Track; track.BorderSizePixel = 0; track.Parent = container; addCorner(track, 99)
		local fill = Instance.new("Frame"); fill.Size = UDim2.new(0, 0, 1, 0); fill.BackgroundColor3 = NV.Presets.Weather[state.weather].Accent; fill.BorderSizePixel = 0; fill.Parent = track; addCorner(fill, 99); table.insert(accentElements, { Obj = fill, Prop = "BackgroundColor3" })
		local knob = Instance.new("Frame"); knob.Size = UDim2.fromOffset(14, 14); knob.AnchorPoint = Vector2.new(0.5, 0.5); knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255); knob.BorderSizePixel = 0; knob.Parent = track; addCorner(knob, 99)
		local kst = addStroke(knob, 0, NV.Presets.Weather[state.weather].Accent, 2.2); table.insert(accentElements, { Obj = kst, Prop = "Color" })

		local function refresh()
			local v = getVal()
			local rel = math.clamp((v - minVal) / (maxVal - minVal), 0, 1)
			fill.Size = UDim2.new(rel, 0, 1, 0); knob.Position = UDim2.new(rel, 0, 0.5, 0); valLabel.Text = formatFn(v)
		end
		table.insert(sliderUpdaters, refresh)

		local dragging = false
		local function setFromX(x)
			local rel = math.clamp((x - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
			setVal(minVal + (maxVal - minVal) * rel); refresh()
		end
		track.InputBegan:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
				dragging = true; TweenService:Create(knob, TweenInfo.new(0.14, Enum.EasingStyle.Back), { Size = UDim2.fromOffset(18, 18) }):Play(); setFromX(i.Position.X)
			end
		end)
		UserInputService.InputChanged:Connect(function(i) if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then setFromX(i.Position.X) end end)
		UserInputService.InputEnded:Connect(function(i)
			if dragging and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then
				dragging = false; TweenService:Create(knob, TweenInfo.new(0.14), { Size = UDim2.fromOffset(14, 14) }):Play()
			end
		end)
		refresh()
	end
	U.attachSlider = attachSlider

	local function makeSliderCard(parent, order, titleKey, minVal, maxVal, getVal, formatFn, setVal)
		local c = makeCard(parent, 62, order)
		local t = Instance.new("TextLabel"); t.Size = UDim2.new(0.68, 0, 0, 18); t.Position = UDim2.fromOffset(12, 10); t.BackgroundTransparency = 1; t.TextXAlignment = Enum.TextXAlignment.Left; t.TextColor3 = UI.Text; regFont(t, 12, true); regLoc(t, titleKey); t.Parent = c
		local valLbl = Instance.new("TextLabel"); valLbl.Size = UDim2.fromOffset(60, 20); valLbl.Position = UDim2.new(1, -72, 0, 9); valLbl.BackgroundColor3 = UI.SubCardBg; valLbl.TextColor3 = NV.Presets.Weather[state.weather].Accent; valLbl.Font = Enum.Font.Code; valLbl.TextSize = 11; valLbl.BorderSizePixel = 0; valLbl.Parent = c; addCorner(valLbl, 8); table.insert(accentElements, { Obj = valLbl, Prop = "TextColor3" })
		attachSlider(c, 40, minVal, maxVal, getVal, formatFn, setVal, valLbl)
		return c
	end
	U.makeSliderCard = makeSliderCard

	local function makeSelectorCard(parent, order, titleKey, opts, cols, onSelect)
		local rows = math.ceil(#opts / cols)
		local card = makeCard(parent, 34 + rows * 34, order)
		local ttl = Instance.new("TextLabel"); ttl.Size = UDim2.new(1, -24, 0, 16); ttl.Position = UDim2.fromOffset(12, 8); ttl.BackgroundTransparency = 1; ttl.TextXAlignment = Enum.TextXAlignment.Left; ttl.TextColor3 = UI.Text; regFont(ttl, 11, true); regLoc(ttl, titleKey); ttl.Parent = card
		local holder = Instance.new("Frame"); holder.Size = UDim2.new(1, -24, 0, rows * 34 - 4); holder.Position = UDim2.fromOffset(12, 28); holder.BackgroundTransparency = 1; holder.Parent = card
		local grid = Instance.new("UIGridLayout"); grid.CellSize = UDim2.new(1 / cols, -5, 0, 28); grid.CellPadding = UDim2.fromOffset(6, 6); grid.Parent = holder
		local grp = {}
		for _, opt in ipairs(opts) do
			local b = Instance.new("TextButton"); b.BackgroundColor3 = UI.SubCardBg; b.TextColor3 = UI.Text; b.AutoButtonColor = false; b.BorderSizePixel = 0; regFont(b, 10, true); regLoc(b, opt.Loc); b.Parent = holder
			addCorner(b, 9); local st = addStroke(b, 0.88); addBounce(b)
			b.MouseButton1Click:Connect(function()
				onSelect(opt.Key)
				if U.refreshUI then U.refreshUI() end
			end)
			grp[opt.Key] = { Btn = b, Stroke = st }
		end
		return grp
	end
	U.makeSelectorCard = makeSelectorCard

	U.Refs = {}
end

NV.Macro = { Running = false, Timer = 0, BindingTarget = nil }

-- === КОЛОНКА 1: ПОГОДА И КОСМОС ===
do
local U = NV.UI; local UI = U.Colors; local P = NV.Presets; local uiRefs = U.Refs; local colWeather = U.ColWeather
local makeColHeader, makeCard, regFont, regLoc, addCorner, addStroke, addBounce, attachSlider, makeToggleRowCard, makeSliderCard = U.makeColHeader, U.makeCard, U.regFont, U.regLoc, U.addCorner, U.addStroke, U.addBounce, U.attachSlider, U.makeToggleRowCard, U.makeSliderCard
local accentElements = U.AccentElements
local WEATHER_META, SKY_PRESETS = P.Weather, P.Sky
local function refreshUI() if U.refreshUI then U.refreshUI() end end
local applyAllVisuals = NV.FX.applyAllVisuals
makeColHeader(colWeather, "colWeather", "4 MODES", 1)

local weatherCard = makeCard(colWeather, 74, 2)
local wcTitle = Instance.new("TextLabel"); wcTitle.Size = UDim2.new(1, -24, 0, 16); wcTitle.Position = UDim2.fromOffset(12, 8); wcTitle.BackgroundTransparency = 1; wcTitle.TextXAlignment = Enum.TextXAlignment.Left; wcTitle.TextColor3 = UI.Text; regFont(wcTitle, 11, true); regLoc(wcTitle, "weatherMode"); wcTitle.Parent = weatherCard
local wGridHolder = Instance.new("Frame"); wGridHolder.Size = UDim2.new(1, -24, 0, 36); wGridHolder.Position = UDim2.fromOffset(12, 28); wGridHolder.BackgroundTransparency = 1; wGridHolder.Parent = weatherCard
local wGrid = Instance.new("UIGridLayout"); wGrid.CellSize = UDim2.new(0.25, -5, 1, 0); wGrid.CellPadding = UDim2.fromOffset(6, 6); wGrid.Parent = wGridHolder
uiRefs.weatherButtons = {}
for _, key in ipairs({ "Clear", "Snow", "Leaves", "Fog" }) do
	local b = Instance.new("TextButton"); b.BackgroundColor3 = UI.SubCardBg; b.TextColor3 = UI.Text; b.AutoButtonColor = false; b.BorderSizePixel = 0; regFont(b, 10, true); regLoc(b, WEATHER_META[key].Key); b.Parent = wGridHolder
	addCorner(b, 10); local st = addStroke(b, 0.88); addBounce(b)
	b.MouseButton1Click:Connect(function() state.weather = key; applyAllVisuals(); refreshUI() end)
	uiRefs.weatherButtons[key] = { Btn = b, Stroke = st }
end

local skyCard = makeCard(colWeather, 68, 3)
local skTitle = Instance.new("TextLabel"); skTitle.Size = UDim2.new(1, -24, 0, 16); skTitle.Position = UDim2.fromOffset(12, 8); skTitle.BackgroundTransparency = 1; skTitle.TextXAlignment = Enum.TextXAlignment.Left; skTitle.TextColor3 = UI.Text; regFont(skTitle, 11, true); regLoc(skTitle, "skyMode"); skTitle.Parent = skyCard
local skHolder = Instance.new("Frame"); skHolder.Size = UDim2.new(1, -24, 0, 30); skHolder.Position = UDim2.fromOffset(12, 28); skHolder.BackgroundTransparency = 1; skHolder.Parent = skyCard
local skGrid = Instance.new("UIGridLayout"); skGrid.CellSize = UDim2.new(0.25, -5, 1, 0); skGrid.CellPadding = UDim2.fromOffset(6, 6); skGrid.Parent = skHolder
uiRefs.skyButtons = {}
for _, key in ipairs({ "clear", "clouds", "overcast", "storm" }) do
	local b = Instance.new("TextButton"); b.BackgroundColor3 = UI.SubCardBg; b.TextColor3 = UI.Text; b.AutoButtonColor = false; b.BorderSizePixel = 0; regFont(b, 10, true); regLoc(b, SKY_PRESETS[key].Key); b.Parent = skHolder
	addCorner(b, 10); local st = addStroke(b, 0.88); addBounce(b)
	b.MouseButton1Click:Connect(function() state.skyMode = key; applyAllVisuals(); refreshUI() end)
	uiRefs.skyButtons[key] = { Btn = b, Stroke = st }
end

local densCard = makeCard(colWeather, 62, 4)
local dTitle = Instance.new("TextLabel"); dTitle.Size = UDim2.new(0.7, 0, 0, 18); dTitle.Position = UDim2.fromOffset(12, 10); dTitle.BackgroundTransparency = 1; dTitle.TextXAlignment = Enum.TextXAlignment.Left; dTitle.TextColor3 = UI.Text; regFont(dTitle, 12, true); regLoc(dTitle, "density"); dTitle.Parent = densCard
local dVal = Instance.new("TextLabel"); dVal.Size = UDim2.fromOffset(52, 20); dVal.Position = UDim2.new(1, -64, 0, 9); dVal.BackgroundColor3 = UI.SubCardBg; dVal.TextColor3 = WEATHER_META[state.weather].Accent; dVal.Font = Enum.Font.Code; dVal.TextSize = 11; dVal.BorderSizePixel = 0; dVal.Parent = densCard; addCorner(dVal, 8); table.insert(accentElements, { Obj = dVal, Prop = "TextColor3" })
attachSlider(densCard, 40, 0.2, 2.5, function() return state.density end, function(v) return string.format("%d%%", math.floor(v * 100)) end, function(v) state.density = v; applyAllVisuals() end, dVal)

local windCard = makeCard(colWeather, 62, 5)
local wTitle = Instance.new("TextLabel"); wTitle.Size = UDim2.fromOffset(88, 18); wTitle.Position = UDim2.fromOffset(12, 10); wTitle.BackgroundTransparency = 1; wTitle.TextXAlignment = Enum.TextXAlignment.Left; wTitle.TextColor3 = UI.Text; regFont(wTitle, 12, true); regLoc(wTitle, "wind"); wTitle.Parent = windCard
local gustPill = Instance.new("TextButton"); gustPill.Size = UDim2.fromOffset(96, 18); gustPill.Position = UDim2.fromOffset(102, 10); gustPill.BackgroundColor3 = Color3.fromRGB(16, 54, 44); gustPill.TextColor3 = Color3.fromRGB(110, 231, 183); gustPill.AutoButtonColor = false; gustPill.BorderSizePixel = 0; regFont(gustPill, 9, false); regLoc(gustPill, "gusts"); gustPill.Parent = windCard; addCorner(gustPill, 99); addBounce(gustPill)
uiRefs.gustPill = gustPill
gustPill.MouseButton1Click:Connect(function() state.liveGusts = not state.liveGusts; refreshUI() end)
local wVal = Instance.new("TextLabel"); wVal.Size = UDim2.fromOffset(52, 20); wVal.Position = UDim2.new(1, -64, 0, 9); wVal.BackgroundColor3 = UI.SubCardBg; wVal.TextColor3 = WEATHER_META[state.weather].Accent; wVal.Font = Enum.Font.Code; wVal.TextSize = 11; wVal.BorderSizePixel = 0; wVal.Parent = windCard; addCorner(wVal, 8); table.insert(accentElements, { Obj = wVal, Prop = "TextColor3" })
attachSlider(windCard, 40, 0.0, 3.0, function() return state.wind end, function(v) return string.format("%.1fx", v) end, function(v) state.wind = v end, wVal)

makeToggleRowCard(colWeather, 6, "auroraTitle", "auroraSub", function() return state.aurora end, function(v) state.aurora = v; applyAllVisuals() end)
makeToggleRowCard(colWeather, 7, "bhTitle", "bhSub", function() return state.blackHole end, function(v) state.blackHole = v; applyAllVisuals() end)
makeToggleRowCard(colWeather, 8, "starsTitle", "starsSub", function() return state.starrySky end, function(v) state.starrySky = v; applyAllVisuals() end)
makeToggleRowCard(colWeather, 9, "purpleAmbienceTitle", "purpleAmbienceSub", function() return state.purpleAmbience end, function(v) state.purpleAmbience = v; if nvExtra.applyPurpleAmbience then nvExtra.applyPurpleAmbience(v) end end)
makeToggleRowCard(colWeather, 10, "worldShadersTitle", "worldShadersSub", function() return state.worldShaders end, function(v) state.worldShaders = v; if nvExtra.applyWorldShaders then nvExtra.applyWorldShaders(v) end end)
makeSliderCard(colWeather, 11, "shaderReliefTitle", 0, 100, function() return state.shaderRelief end, function(v) return string.format("%d%%", math.floor(v)) end, function(v) state.shaderRelief = v; if state.worldShaders and nvExtra.applyWorldShaders then nvExtra.applyWorldShaders(true) end end)
makeSliderCard(colWeather, 12, "shaderGlossTitle", 0, 100, function() return state.shaderGloss end, function(v) return string.format("%d%%", math.floor(v)) end, function(v) state.shaderGloss = v; if state.worldShaders and nvExtra.applyWorldShaders then nvExtra.applyWorldShaders(true) end end)
end

-- === КОЛОНКА 2: ВИЗУАЛ, АУРА И ПОСТ-ОБРАБОТКА ===
do
local U = NV.UI; local UI = U.Colors; local P = NV.Presets; local uiRefs = U.Refs; local colVisual = U.ColVisual
local makeColHeader, makeCard, regFont, regLoc, addCorner, addStroke, addBounce, attachSlider, makeSwitch, makeToggleRowCard = U.makeColHeader, U.makeCard, U.regFont, U.regLoc, U.addCorner, U.addStroke, U.addBounce, U.attachSlider, U.makeSwitch, U.makeToggleRowCard
local accentElements = U.AccentElements
local WEATHER_META, TIME_PRESETS, PALETTE_PRESETS = P.Weather, P.Time, P.Palette
local function refreshUI() if U.refreshUI then U.refreshUI() end end
local applyAllVisuals = NV.FX.applyAllVisuals
makeColHeader(colVisual, "colVisual", "POST-FX", 1)

local timeCard = makeCard(colVisual, 68, 2)
local tTitle = Instance.new("TextLabel"); tTitle.Size = UDim2.new(1, -24, 0, 16); tTitle.Position = UDim2.fromOffset(12, 8); tTitle.BackgroundTransparency = 1; tTitle.TextXAlignment = Enum.TextXAlignment.Left; tTitle.TextColor3 = UI.Text; regFont(tTitle, 11, true); regLoc(tTitle, "timeTitle"); tTitle.Parent = timeCard
local tHolder = Instance.new("Frame"); tHolder.Size = UDim2.new(1, -24, 0, 30); tHolder.Position = UDim2.fromOffset(12, 28); tHolder.BackgroundTransparency = 1; tHolder.Parent = timeCard
local tGrid = Instance.new("UIGridLayout"); tGrid.CellSize = UDim2.new(0.25, -5, 1, 0); tGrid.CellPadding = UDim2.fromOffset(6, 6); tGrid.Parent = tHolder
uiRefs.timeButtons = {}
for _, key in ipairs({ "keep", "day", "sunset", "night" }) do
	local b = Instance.new("TextButton"); b.BackgroundColor3 = UI.SubCardBg; b.TextColor3 = UI.Text; b.AutoButtonColor = false; b.BorderSizePixel = 0; regFont(b, 10, true); regLoc(b, TIME_PRESETS[key].Key); b.Parent = tHolder
	addCorner(b, 10); local st = addStroke(b, 0.88); addBounce(b)
	b.MouseButton1Click:Connect(function() state.timeMode = key; applyAllVisuals(); refreshUI() end)
	uiRefs.timeButtons[key] = { Btn = b, Stroke = st }
end

makeToggleRowCard(colVisual, 3, "glowTitle", "glowSub", function() return state.playerGlow end, function(v) state.playerGlow = v; applyAllVisuals() end)
makeToggleRowCard(colVisual, 4, "orbitTitle", "orbitSub", function() return state.orbitTrails end, function(v) state.orbitTrails = v; applyAllVisuals() end)
makeToggleRowCard(colVisual, 5, "partTitle", "partSub", function() return state.particles end, function(v) state.particles = v; applyAllVisuals() end)

local auraColorCard = makeCard(colVisual, 76, 5.5)
local acHdr = Instance.new("TextLabel"); acHdr.Size = UDim2.new(1, -24, 0, 16); acHdr.Position = UDim2.fromOffset(12, 8); acHdr.BackgroundTransparency = 1; acHdr.TextXAlignment = Enum.TextXAlignment.Left; acHdr.TextColor3 = UI.Muted; regFont(acHdr, 9, true); regLoc(acHdr, "auraColorTitle"); acHdr.Parent = auraColorCard
local acHolder = Instance.new("Frame"); acHolder.Size = UDim2.new(1, -24, 0, 42); acHolder.Position = UDim2.fromOffset(12, 26); acHolder.BackgroundTransparency = 1; acHolder.Parent = auraColorCard
local acGrid = Instance.new("UIGridLayout"); acGrid.CellSize = UDim2.new(1 / 7, -5, 1, 0); acGrid.CellPadding = UDim2.fromOffset(5, 5); acGrid.Parent = acHolder
uiRefs.auraColorButtons = {}
for _, key in ipairs({ "purple", "cyan", "rose", "emerald", "gold", "white", "rainbow" }) do
	local pr = P.AuraColors[key]
	local b = Instance.new("TextButton"); b.BackgroundColor3 = UI.SubCardBg; b.Text = ""; b.AutoButtonColor = false; b.BorderSizePixel = 0; b.Parent = acHolder; addCorner(b, 10)
	local st = addStroke(b, 0.88); addBounce(b)
	local cDot = Instance.new("Frame"); cDot.Size = UDim2.fromOffset(12, 12); cDot.AnchorPoint = Vector2.new(0.5, 0); cDot.Position = UDim2.new(0.5, 0, 0, 6); cDot.BackgroundColor3 = pr.Dot; cDot.BorderSizePixel = 0; cDot.Parent = b; addCorner(cDot, 99)
	local pt = Instance.new("TextLabel"); pt.Size = UDim2.new(1, 0, 0, 14); pt.Position = UDim2.new(0, 0, 1, -17); pt.BackgroundTransparency = 1; pt.TextColor3 = UI.Muted; regFont(pt, 9, true); regLoc(pt, pr.Key); pt.Parent = b
	b.MouseButton1Click:Connect(function() state.auraColor = key; applyAllVisuals(); refreshUI() end)
	uiRefs.auraColorButtons[key] = { Btn = b, Stroke = st, Label = pt }
end

local blurCard = makeCard(colVisual, 108, 6)
local bTitle = Instance.new("TextLabel"); bTitle.Size = UDim2.new(1, -124, 0, 18); bTitle.Position = UDim2.fromOffset(12, 10); bTitle.BackgroundTransparency = 1; bTitle.TextXAlignment = Enum.TextXAlignment.Left; bTitle.TextColor3 = UI.Text; regFont(bTitle, 12, true); regLoc(bTitle, "blurTitle"); bTitle.Parent = blurCard
makeSwitch(blurCard, UDim2.new(1, -54, 0, 10), function() return state.motionBlur end, function(v) state.motionBlur = v end)
NV.Binds.Register({
	Id = "motionBlur",
	NameRu = LOC.RU.blurTitle,
	NameEn = LOC.EN.blurTitle,
	IsOnFn = function() return state.motionBlur end,
	ToggleFn = function() state.motionBlur = not state.motionBlur; refreshUI() end,
})
NV.Binds.AttachCard(blurCard, "motionBlur", 116, 11)

local subBox1 = Instance.new("Frame"); subBox1.Size = UDim2.new(0.5, -16, 0, 54); subBox1.Position = UDim2.fromOffset(12, 42); subBox1.BackgroundColor3 = UI.SubCardBg; subBox1.BorderSizePixel = 0; subBox1.Parent = blurCard; addCorner(subBox1, 11); addStroke(subBox1, 0.9)
local bsLbl = Instance.new("TextLabel"); bsLbl.Size = UDim2.new(0.65, 0, 0, 16); bsLbl.Position = UDim2.fromOffset(10, 8); bsLbl.BackgroundTransparency = 1; bsLbl.TextXAlignment = Enum.TextXAlignment.Left; bsLbl.TextColor3 = UI.Text; regFont(bsLbl, 10, false); regLoc(bsLbl, "blurStr"); bsLbl.Parent = subBox1
local bsVal = Instance.new("TextLabel"); bsVal.Size = UDim2.fromOffset(38, 16); bsVal.Position = UDim2.new(1, -46, 0, 8); bsVal.BackgroundTransparency = 1; bsVal.TextXAlignment = Enum.TextXAlignment.Right; bsVal.TextColor3 = WEATHER_META[state.weather].Accent; bsVal.Font = Enum.Font.Code; bsVal.TextSize = 10; bsVal.Parent = subBox1; table.insert(accentElements, { Obj = bsVal, Prop = "TextColor3" })
attachSlider(subBox1, 34, 0.5, 6.0, function() return state.blurStrength end, function(v) return string.format("%.1fx", v) end, function(v) state.blurStrength = v end, bsVal)

local subBox2 = Instance.new("Frame"); subBox2.Size = UDim2.new(0.5, -16, 0, 54); subBox2.Position = UDim2.new(0.5, 4, 0, 42); subBox2.BackgroundColor3 = UI.SubCardBg; subBox2.BorderSizePixel = 0; subBox2.Parent = blurCard; addCorner(subBox2, 11); addStroke(subBox2, 0.9)
local btLbl = Instance.new("TextLabel"); btLbl.Size = UDim2.new(0.65, 0, 0, 16); btLbl.Position = UDim2.fromOffset(10, 8); btLbl.BackgroundTransparency = 1; btLbl.TextXAlignment = Enum.TextXAlignment.Left; btLbl.TextColor3 = UI.Text; regFont(btLbl, 10, false); regLoc(btLbl, "blurThr"); btLbl.Parent = subBox2
local btVal = Instance.new("TextLabel"); btVal.Size = UDim2.fromOffset(38, 16); btVal.Position = UDim2.new(1, -46, 0, 8); btVal.BackgroundTransparency = 1; btVal.TextXAlignment = Enum.TextXAlignment.Right; btVal.TextColor3 = WEATHER_META[state.weather].Accent; btVal.Font = Enum.Font.Code; btVal.TextSize = 10; btVal.Parent = subBox2; table.insert(accentElements, { Obj = btVal, Prop = "TextColor3" })
attachSlider(subBox2, 34, 0.3, 4.0, function() return state.mouseThreshold end, function(v) return string.format("%.1f", v) end, function(v) state.mouseThreshold = v end, btVal)

local gammaCard = makeCard(colVisual, 134, 7)
local gTitle = Instance.new("TextLabel"); gTitle.Size = UDim2.new(0.65, 0, 0, 18); gTitle.Position = UDim2.fromOffset(12, 10); gTitle.BackgroundTransparency = 1; gTitle.TextXAlignment = Enum.TextXAlignment.Left; gTitle.TextColor3 = UI.Text; regFont(gTitle, 12, true); regLoc(gTitle, "gammaTitle"); gTitle.Parent = gammaCard
local gVal = Instance.new("TextLabel"); gVal.Size = UDim2.fromOffset(52, 20); gVal.Position = UDim2.new(1, -64, 0, 9); gVal.BackgroundColor3 = UI.SubCardBg; gVal.TextColor3 = WEATHER_META[state.weather].Accent; gVal.Font = Enum.Font.Code; gVal.TextSize = 11; gVal.BorderSizePixel = 0; gVal.Parent = gammaCard; addCorner(gVal, 8); table.insert(accentElements, { Obj = gVal, Prop = "TextColor3" })
attachSlider(gammaCard, 38, -0.50, 0.80, function() return state.gamma end, function(v) return string.format("%+.2f", v) end, function(v) state.gamma = v; applyAllVisuals() end, gVal)

local pHdr = Instance.new("TextLabel"); pHdr.Size = UDim2.fromOffset(130, 16); pHdr.Position = UDim2.fromOffset(12, 58); pHdr.BackgroundTransparency = 1; pHdr.TextXAlignment = Enum.TextXAlignment.Left; pHdr.TextColor3 = UI.Muted; regFont(pHdr, 9, true); regLoc(pHdr, "palTitle"); pHdr.Parent = gammaCard
local bloomPill = Instance.new("TextButton"); bloomPill.Size = UDim2.fromOffset(92, 18); bloomPill.Position = UDim2.new(1, -104, 0, 56); bloomPill.BackgroundColor3 = Color3.fromRGB(58, 44, 18); bloomPill.TextColor3 = Color3.fromRGB(253, 230, 138); bloomPill.AutoButtonColor = false; bloomPill.BorderSizePixel = 0; regFont(bloomPill, 9, true); regLoc(bloomPill, "bloom"); bloomPill.Parent = gammaCard; addCorner(bloomPill, 99); addBounce(bloomPill)
uiRefs.bloomPill = bloomPill
bloomPill.MouseButton1Click:Connect(function() state.softBloom = not state.softBloom; applyAllVisuals(); refreshUI() end)

local palHolder = Instance.new("Frame"); palHolder.Size = UDim2.new(1, -24, 0, 44); palHolder.Position = UDim2.fromOffset(12, 80); palHolder.BackgroundTransparency = 1; palHolder.Parent = gammaCard
local pGrid = Instance.new("UIGridLayout"); pGrid.CellSize = UDim2.new(0.2, -5, 1, 0); pGrid.CellPadding = UDim2.fromOffset(5, 5); pGrid.Parent = palHolder
uiRefs.palButtons = {}
for _, key in ipairs({ "auto", "warm", "cold", "cinema", "vibrant" }) do
	local pr = PALETTE_PRESETS[key]
	local b = Instance.new("TextButton"); b.BackgroundColor3 = UI.SubCardBg; b.Text = ""; b.AutoButtonColor = false; b.BorderSizePixel = 0; b.Parent = palHolder; addCorner(b, 10)
	local st = addStroke(b, 0.88); addBounce(b)
	local cDot = Instance.new("Frame"); cDot.Size = UDim2.fromOffset(12, 12); cDot.AnchorPoint = Vector2.new(0.5, 0); cDot.Position = UDim2.new(0.5, 0, 0, 7); cDot.BackgroundColor3 = pr.Dot; cDot.BorderSizePixel = 0; cDot.Parent = b; addCorner(cDot, 99)
	local pt = Instance.new("TextLabel"); pt.Size = UDim2.new(1, 0, 0, 14); pt.Position = UDim2.new(0, 0, 1, -18); pt.BackgroundTransparency = 1; pt.TextColor3 = UI.Muted; regFont(pt, 9, true); regLoc(pt, pr.Key); pt.Parent = b
	b.MouseButton1Click:Connect(function() state.palette = key; applyAllVisuals(); refreshUI() end)
	uiRefs.palButtons[key] = { Btn = b, Stroke = st, Label = pt }
end
makeToggleRowCard(colVisual, 10, "jumpGhostsTitle", "jumpGhostsSub", function() return state.jumpGhosts end, function(v) state.jumpGhosts = v end)
makeToggleRowCard(colVisual, 11, "jumpCircleTitle", "jumpCircleSub", function() return state.jumpCircle end, function(v) state.jumpCircle = v end)
end

-- === КОЛОНКА 3: ESP ===
do
local U = NV.UI; local UI = U.Colors; local P = NV.Presets; local uiRefs = U.Refs; local colEsp = U.ColEsp
local makeColHeader, makeCard, regFont, regLoc, addCorner, addStroke, addBounce, attachSlider, makeToggleRowCard, makeSelectorCard, makeSliderCard = U.makeColHeader, U.makeCard, U.regFont, U.regLoc, U.addCorner, U.addStroke, U.addBounce, U.attachSlider, U.makeToggleRowCard, U.makeSelectorCard, U.makeSliderCard
local accentElements = U.AccentElements
local WEATHER_META, ESP_COLOR_PRESETS = P.Weather, P.EspColors
local function refreshUI() if U.refreshUI then U.refreshUI() end end
local applyAllVisuals = NV.FX.applyAllVisuals
makeColHeader(colEsp, "colEsp", "ESP", 1)

makeToggleRowCard(colEsp, 2, "espMasterTitle", "espMasterSub", function() return state.espEnabled end, function(v) state.espEnabled = v; applyAllVisuals() end, "esp", "bindEspKey")
makeToggleRowCard(colEsp, 3, "espChamsTitle", "espChamsSub", function() return state.espChams end, function(v) state.espChams = v end)
makeToggleRowCard(colEsp, 4, "espOutlineTitle", "espOutlineSub", function() return state.espOutline end, function(v) state.espOutline = v end)
makeToggleRowCard(colEsp, 5, "espThruTitle", "espThruSub", function() return state.espAlwaysOnTop end, function(v) state.espAlwaysOnTop = v end)
makeToggleRowCard(colEsp, 6, "espNamesTitle", "espNamesSub", function() return state.espNames end, function(v) state.espNames = v end)
makeToggleRowCard(colEsp, 7, "espTeamTitle", "espTeamSub", function() return state.espTeamCheck end, function(v) state.espTeamCheck = v end)

local espStyleCard = makeCard(colEsp, 174, 8)
local ecHdr = Instance.new("TextLabel"); ecHdr.Size = UDim2.new(1, -24, 0, 16); ecHdr.Position = UDim2.fromOffset(12, 8); ecHdr.BackgroundTransparency = 1; ecHdr.TextXAlignment = Enum.TextXAlignment.Left; ecHdr.TextColor3 = UI.Muted; regFont(ecHdr, 9, true); regLoc(ecHdr, "espColorTitle"); ecHdr.Parent = espStyleCard

local ecHolder = Instance.new("Frame"); ecHolder.Size = UDim2.new(1, -24, 0, 44); ecHolder.Position = UDim2.fromOffset(12, 28); ecHolder.BackgroundTransparency = 1; ecHolder.Parent = espStyleCard
local ecGrid = Instance.new("UIGridLayout"); ecGrid.CellSize = UDim2.new(1 / 7, -5, 1, 0); ecGrid.CellPadding = UDim2.fromOffset(5, 5); ecGrid.Parent = ecHolder
uiRefs.espColorButtons = {}
for _, key in ipairs({ "purple", "cyan", "rose", "emerald", "gold", "rainbow", "team" }) do
	local pr = ESP_COLOR_PRESETS[key]
	local b = Instance.new("TextButton"); b.BackgroundColor3 = UI.SubCardBg; b.Text = ""; b.AutoButtonColor = false; b.BorderSizePixel = 0; b.Parent = ecHolder; addCorner(b, 10)
	local st = addStroke(b, 0.88); addBounce(b)
	local cDot = Instance.new("Frame"); cDot.Size = UDim2.fromOffset(12, 12); cDot.AnchorPoint = Vector2.new(0.5, 0); cDot.Position = UDim2.new(0.5, 0, 0, 7); cDot.BackgroundColor3 = pr.Dot; cDot.BorderSizePixel = 0; cDot.Parent = b; addCorner(cDot, 99)
	local pt = Instance.new("TextLabel"); pt.Size = UDim2.new(1, 0, 0, 14); pt.Position = UDim2.new(0, 0, 1, -18); pt.BackgroundTransparency = 1; pt.TextColor3 = UI.Muted; regFont(pt, 9, true); regLoc(pt, pr.Key); pt.Parent = b
	b.MouseButton1Click:Connect(function() state.espColorPreset = key; refreshUI() end)
	uiRefs.espColorButtons[key] = { Btn = b, Stroke = st, Label = pt }
end

local efTitle = Instance.new("TextLabel"); efTitle.Size = UDim2.new(0.65, 0, 0, 18); efTitle.Position = UDim2.fromOffset(12, 82); efTitle.BackgroundTransparency = 1; efTitle.TextXAlignment = Enum.TextXAlignment.Left; efTitle.TextColor3 = UI.Text; regFont(efTitle, 11, true); regLoc(efTitle, "espFillTitle"); efTitle.Parent = espStyleCard
local efVal = Instance.new("TextLabel"); efVal.Size = UDim2.fromOffset(52, 18); efVal.Position = UDim2.new(1, -64, 0, 82); efVal.BackgroundColor3 = UI.SubCardBg; efVal.TextColor3 = WEATHER_META[state.weather].Accent; efVal.Font = Enum.Font.Code; efVal.TextSize = 10; efVal.BorderSizePixel = 0; efVal.Parent = espStyleCard; addCorner(efVal, 8); table.insert(accentElements, { Obj = efVal, Prop = "TextColor3" })
attachSlider(espStyleCard, 108, 0.0, 1.0, function() return state.espFillAlpha end, function(v) return string.format("%d%%", math.floor(v * 100 + 0.5)) end, function(v) state.espFillAlpha = v end, efVal)

local edTitle = Instance.new("TextLabel"); edTitle.Size = UDim2.new(0.65, 0, 0, 18); edTitle.Position = UDim2.fromOffset(12, 126); edTitle.BackgroundTransparency = 1; edTitle.TextXAlignment = Enum.TextXAlignment.Left; edTitle.TextColor3 = UI.Text; regFont(edTitle, 11, true); regLoc(edTitle, "espDistTitle"); edTitle.Parent = espStyleCard
local edVal = Instance.new("TextLabel"); edVal.Size = UDim2.fromOffset(58, 18); edVal.Position = UDim2.new(1, -70, 0, 126); edVal.BackgroundColor3 = UI.SubCardBg; edVal.TextColor3 = WEATHER_META[state.weather].Accent; edVal.Font = Enum.Font.Code; edVal.TextSize = 10; edVal.BorderSizePixel = 0; edVal.Parent = espStyleCard; addCorner(edVal, 8); table.insert(accentElements, { Obj = edVal, Prop = "TextColor3" })
attachSlider(espStyleCard, 152, 50, 2000, function() return state.espMaxDist end, function(v) return string.format("%dm", math.floor(v + 0.5)) end, function(v) state.espMaxDist = v end, edVal)

makeToggleRowCard(colEsp, 9, "espSparkTitle", "espSparkSub", function() return state.espSparkles end, function(v) state.espSparkles = v end)
makeToggleRowCard(colEsp, 10, "espLightTitle", "espLightSub", function() return state.espGlowLight end, function(v) state.espGlowLight = v end)
makeToggleRowCard(colEsp, 11, "espOrbitTitle", "espOrbitSub", function() return state.espOrbitTrails end, function(v) state.espOrbitTrails = v end)
makeToggleRowCard(colEsp, 14, "targetRingTitle", "targetRingSub", function() return state.targetRing end, function(v) state.targetRing = v end)
makeToggleRowCard(colEsp, 15, "hitFlashTitle", "hitFlashSub", function() return state.hitFlash end, function(v) state.hitFlash = v end)
makeToggleRowCard(colEsp, 16, "dmgNumbersTitle", "dmgNumbersSub", function() return state.dmgNumbers end, function(v) state.dmgNumbers = v end)
makeToggleRowCard(colEsp, 17, "hitParticlesTitle", "hitParticlesSub", function() return state.hitParticles end, function(v) state.hitParticles = v end)
uiRefs.hitPartStyleButtons = makeSelectorCard(colEsp, 18, "hitParticleStyle", {
	{ Key = "stars", Loc = "partStars" },
	{ Key = "hearts", Loc = "partHearts" },
	{ Key = "cross", Loc = "partCross" },
	{ Key = "bolts", Loc = "partBolts" },
	{ Key = "skulls", Loc = "partSkulls" },
	{ Key = "sparks", Loc = "partSparks" },
}, 3, function(v) state.hitParticleStyle = v end)
makeSliderCard(colEsp, 18.5, "hitPartSizeTitle", 0.6, 3.0, function() return state.hitParticleSize end, function(v) return string.format("%.1fx", v) end, function(v) state.hitParticleSize = v end)
makeToggleRowCard(colEsp, 19, "projTrailsTitle", "projTrailsSub", function() return state.projTrails end, function(v) state.projTrails = v end)
makeToggleRowCard(colEsp, 20, "killFxTitle", "killFxSub", function() return state.killFx end, function(v) state.killFx = v end)
makeToggleRowCard(colEsp, 21, "hitSoundTitle", "hitSoundSub", function() return state.hitSound end, function(v) state.hitSound = v end)
uiRefs.hitSoundButtons = makeSelectorCard(colEsp, 22, "hitSoundPresetTitle", {
	{ Key = "bell", Loc = "sndBell" },
	{ Key = "bullet", Loc = "sndBullet" },
	{ Key = "wood", Loc = "sndWood" },
	{ Key = "moan", Loc = "sndMoan" },
	{ Key = "crystal", Loc = "sndCrystal" },
	{ Key = "metal", Loc = "sndMetal" },
}, 3, function(v)
	state.hitSoundPreset = v
	if nvExtra.playHitSoundPreview then nvExtra.playHitSoundPreview(v) end
end)
end

-- === КОЛОНКА 4: КОСМЕТИКА (КАТАЛОГ + 3D ПРЕВЬЮ + ЭМОЦИИ + CS) ===
do
local U = NV.UI; local UI = U.Colors; local P = NV.Presets; local uiRefs = U.Refs; local colCosm = U.ColCosm
local makeColHeader, makeCard, regFont, regLoc, addCorner, addStroke, addBounce, attachSlider, makeToggleRowCard, makeSelectorCard = U.makeColHeader, U.makeCard, U.regFont, U.regLoc, U.addCorner, U.addStroke, U.addBounce, U.attachSlider, U.makeToggleRowCard, U.makeSelectorCard
local accentElements = U.AccentElements
local WEATHER_META, COSM_COLOR_PRESETS = P.Weather, P.CosmColors
local function refreshUI() if U.refreshUI then U.refreshUI() end end
local applyAllVisuals = NV.FX.applyAllVisuals
local rebuildCosmetics = NV.Cosm.rebuild
makeColHeader(colCosm, "colCosm", "STUDIO", 1)

makeToggleRowCard(colCosm, 3, "cWingGlowTitle", "cWingGlowSub", function() return state.cosmWingGlow end, function(v)
	state.cosmWingGlow = v
	if NV.Cosm.applyWingGlow then NV.Cosm.applyWingGlow() end
end)

local cosmStyleCard = makeCard(colCosm, 174, 4)
local ccHdr = Instance.new("TextLabel"); ccHdr.Size = UDim2.new(1, -24, 0, 16); ccHdr.Position = UDim2.fromOffset(12, 8); ccHdr.BackgroundTransparency = 1; ccHdr.TextXAlignment = Enum.TextXAlignment.Left; ccHdr.TextColor3 = UI.Muted; regFont(ccHdr, 9, true); regLoc(ccHdr, "cColorTitle"); ccHdr.Parent = cosmStyleCard

local ccHolder = Instance.new("Frame"); ccHolder.Size = UDim2.new(1, -24, 0, 44); ccHolder.Position = UDim2.fromOffset(12, 28); ccHolder.BackgroundTransparency = 1; ccHolder.Parent = cosmStyleCard
local ccGrid = Instance.new("UIGridLayout"); ccGrid.CellSize = UDim2.new(1 / 7, -5, 1, 0); ccGrid.CellPadding = UDim2.fromOffset(5, 5); ccGrid.Parent = ccHolder
uiRefs.cosmColorButtons = {}
for _, key in ipairs({ "purple", "cyan", "rose", "gold", "emerald", "white", "rainbow" }) do
	local pr = COSM_COLOR_PRESETS[key]
	local b = Instance.new("TextButton"); b.BackgroundColor3 = UI.SubCardBg; b.Text = ""; b.AutoButtonColor = false; b.BorderSizePixel = 0; b.Parent = ccHolder; addCorner(b, 10)
	local st = addStroke(b, 0.88); addBounce(b)
	local cDot = Instance.new("Frame"); cDot.Size = UDim2.fromOffset(12, 12); cDot.AnchorPoint = Vector2.new(0.5, 0); cDot.Position = UDim2.new(0.5, 0, 0, 7); cDot.BackgroundColor3 = pr.Dot; cDot.BorderSizePixel = 0; cDot.Parent = b; addCorner(cDot, 99)
	local pt = Instance.new("TextLabel"); pt.Size = UDim2.new(1, 0, 0, 14); pt.Position = UDim2.new(0, 0, 1, -18); pt.BackgroundTransparency = 1; pt.TextColor3 = UI.Muted; regFont(pt, 9, true); regLoc(pt, pr.Key); pt.Parent = b
	b.MouseButton1Click:Connect(function() state.cosmColor = key; NV.Cosm.LastAccent = nil; refreshUI() end)
	uiRefs.cosmColorButtons[key] = { Btn = b, Stroke = st, Label = pt }
end

local csTitle = Instance.new("TextLabel"); csTitle.Size = UDim2.new(0.65, 0, 0, 18); csTitle.Position = UDim2.fromOffset(12, 82); csTitle.BackgroundTransparency = 1; csTitle.TextXAlignment = Enum.TextXAlignment.Left; csTitle.TextColor3 = UI.Text; regFont(csTitle, 11, true); regLoc(csTitle, "cScaleTitle"); csTitle.Parent = cosmStyleCard
local csVal = Instance.new("TextLabel"); csVal.Size = UDim2.fromOffset(52, 18); csVal.Position = UDim2.new(1, -64, 0, 82); csVal.BackgroundColor3 = UI.SubCardBg; csVal.TextColor3 = WEATHER_META[state.weather].Accent; csVal.Font = Enum.Font.Code; csVal.TextSize = 10; csVal.BorderSizePixel = 0; csVal.Parent = cosmStyleCard; addCorner(csVal, 8); table.insert(accentElements, { Obj = csVal, Prop = "TextColor3" })
attachSlider(cosmStyleCard, 108, 0.6, 1.6, function() return state.cosmScale end, function(v) return string.format("%d%%", math.floor(v * 100 + 0.5)) end, function(v) state.cosmScale = v; rebuildCosmetics(); if nvExtra.syncPreview then nvExtra.syncPreview() end end, csVal)

local cspTitle = Instance.new("TextLabel"); cspTitle.Size = UDim2.new(0.65, 0, 0, 18); cspTitle.Position = UDim2.fromOffset(12, 126); cspTitle.BackgroundTransparency = 1; cspTitle.TextXAlignment = Enum.TextXAlignment.Left; cspTitle.TextColor3 = UI.Text; regFont(cspTitle, 11, true); regLoc(cspTitle, "cSpinSpeedTitle"); cspTitle.Parent = cosmStyleCard
local cspVal = Instance.new("TextLabel"); cspVal.Size = UDim2.fromOffset(52, 18); cspVal.Position = UDim2.new(1, -64, 0, 126); cspVal.BackgroundColor3 = UI.SubCardBg; cspVal.TextColor3 = WEATHER_META[state.weather].Accent; cspVal.Font = Enum.Font.Code; cspVal.TextSize = 10; cspVal.BorderSizePixel = 0; cspVal.Parent = cosmStyleCard; addCorner(cspVal, 8); table.insert(accentElements, { Obj = cspVal, Prop = "TextColor3" })
attachSlider(cosmStyleCard, 152, 0.4, 3.0, function() return state.cosmSpinSpeed end, function(v) return string.format("%.1fx", v) end, function(v) state.cosmSpinSpeed = v end, cspVal)

makeToggleRowCard(colCosm, 4.5, "miniCharTitle", "miniCharSub", function() return state.miniChar end, function(v)
	state.miniChar = v
	if nvExtra.applyMiniChar then nvExtra.applyMiniChar(v) end
	rebuildCosmetics()
end)

makeToggleRowCard(colCosm, 4.7, "verityPetTitle", "verityPetSub", function() return state.verityPet end, function(v)
	state.verityPet = v
	if nvExtra.setVerityPet then nvExtra.setVerityPet(v) end
end, "verityPet")

makeToggleRowCard(colCosm, 5, "csKarambitTitle", "csKarambitSub", function() return state.cosmHand == "karambit" end, function(v)
	state.cosmHand = v and "karambit" or "none"
	if v then
		NV.Cosm.DrawTimer = 0.35
		NV.Cosm.ensureCSKarambit()
	else
		NV.Cosm.hideCSKarambit()
		NV.Cosm.updateCSViewmodel(false)
	end
end, "csKarambit")

makeToggleRowCard(colCosm, 5.2, "csFpTitle", "csFpSub", function() return state.fpViewmodel end, function(v)
	if NV.Cosm.setFirstPerson then NV.Cosm.setFirstPerson(v) end
end, "fpViewmodel")

local cosmActCard = makeCard(colCosm, 48, 8)
local cClearBtn = Instance.new("TextButton"); cClearBtn.Size = UDim2.new(1, -24, 0, 30); cClearBtn.Position = UDim2.fromOffset(12, 9); cClearBtn.BackgroundColor3 = UI.SubCardBg; cClearBtn.TextColor3 = UI.Text; cClearBtn.AutoButtonColor = false; cClearBtn.BorderSizePixel = 0; regFont(cClearBtn, 10, true); regLoc(cClearBtn, "cClearBtn"); cClearBtn.Parent = cosmActCard; addCorner(cClearBtn, 9); addStroke(cClearBtn, 0.88); addBounce(cClearBtn)
cClearBtn.MouseButton1Click:Connect(function()
	state.catalogWingsId = 0; state.catalogHatId = 0; state.catalogHairId = 0; state.catalogFaceId = 0; state.catalogWeaponId = 0; state.catalogBackId = 0; state.catalogShoulderId = 0
	state.catalogSkinKey = "none"; state.skinKorblox = false; state.skinHeadless = false; state.verityPet = false; state.cosmHand = "none"; state.cosmAutoSpin = false
	NV.Cosm.InspectTimer = 0; NV.Cosm.SwingTimer = 0; NV.Cosm.HeavySwingTimer = 0; NV.Cosm.DrawTimer = 0
	nvExtra.KnifeArmPose = nil
	if nvExtra.setVerityPet then nvExtra.setVerityPet(false) end
	if nvExtra.resetSkin then nvExtra.resetSkin() end
	if NV.Cosm.setFirstPerson then NV.Cosm.setFirstPerson(false) end
	rebuildCosmetics(); applyAllVisuals(); refreshUI()
	if nvExtra.syncPreview then nvExtra.syncPreview() end
	if nvExtra.refreshCatalogGrid then nvExtra.refreshCatalogGrid() end
end)
end

-- === КОЛОНКА 7: FPS, ОПТИМИЗАЦИЯ И FASTFLAGS ===
do
local U = NV.UI; local UI = U.Colors; local P = NV.Presets; local F = NV.FPS; local uiRefs = U.Refs; local colFps = U.ColFps
local makeColHeader, makeCard, regFont, regLoc, addCorner, addStroke, addBounce, makeToggleRowCard = U.makeColHeader, U.makeCard, U.regFont, U.regLoc, U.addCorner, U.addStroke, U.addBounce, U.makeToggleRowCard
local FPS_FFLAGS, NET_FFLAGS = P.FpsFlags, P.NetFlags
local hasSetFFlag, applyFFlag, applyFFlagList, applyFpsCap, applyLowTextures, applyNoWorldFx, applyFpsOptimizations = F.hasSetFFlag, F.applyFFlag, F.applyFFlagList, F.applyFpsCap, F.applyLowTextures, F.applyNoWorldFx, F.applyOptimizations
local function refreshUI() if U.refreshUI then U.refreshUI() end end
local applyAllVisuals = NV.FX.applyAllVisuals
makeColHeader(colFps, "colFps", "FPS", 1)

local fpsTopCard = makeCard(colFps, 94, 2)
local fpsStatTitle = Instance.new("TextLabel"); fpsStatTitle.Size = UDim2.new(0.55, 0, 0, 16); fpsStatTitle.Position = UDim2.fromOffset(12, 8); fpsStatTitle.BackgroundTransparency = 1; fpsStatTitle.TextXAlignment = Enum.TextXAlignment.Left; fpsStatTitle.TextColor3 = UI.Muted; regFont(fpsStatTitle, 10, true); regLoc(fpsStatTitle, "fpsStatTitle"); fpsStatTitle.Parent = fpsTopCard
local fpsStatVal = Instance.new("TextLabel"); fpsStatVal.Size = UDim2.new(1, -24, 0, 22); fpsStatVal.Position = UDim2.fromOffset(12, 26); fpsStatVal.BackgroundTransparency = 1; fpsStatVal.TextXAlignment = Enum.TextXAlignment.Left; fpsStatVal.TextColor3 = UI.Text; fpsStatVal.Font = Enum.Font.Code; fpsStatVal.TextSize = 12; fpsStatVal.Text = "FPS: --  •  Ping: -- ms  •  RAM: -- MB"; fpsStatVal.Parent = fpsTopCard
uiRefs.fpsStatVal = fpsStatVal

local fpsActHolder = Instance.new("Frame"); fpsActHolder.Size = UDim2.new(1, -24, 0, 30); fpsActHolder.Position = UDim2.fromOffset(12, 54); fpsActHolder.BackgroundTransparency = 1; fpsActHolder.Parent = fpsTopCard
local fpsActGrid = Instance.new("UIGridLayout"); fpsActGrid.CellSize = UDim2.new(0.5, -4, 1, 0); fpsActGrid.CellPadding = UDim2.fromOffset(8, 0); fpsActGrid.Parent = fpsActHolder

local fpsMaxBtn = Instance.new("TextButton"); fpsMaxBtn.BackgroundColor3 = Color3.fromRGB(16, 62, 42); fpsMaxBtn.TextColor3 = Color3.fromRGB(134, 239, 172); fpsMaxBtn.AutoButtonColor = false; fpsMaxBtn.BorderSizePixel = 0; regFont(fpsMaxBtn, 10, true); regLoc(fpsMaxBtn, "fpsMaxBtn"); fpsMaxBtn.Parent = fpsActHolder; addCorner(fpsMaxBtn, 9); addStroke(fpsMaxBtn, 0.55, Color3.fromRGB(34, 197, 94), 1); addBounce(fpsMaxBtn)
local fpsRestoreBtn = Instance.new("TextButton"); fpsRestoreBtn.BackgroundColor3 = UI.SubCardBg; fpsRestoreBtn.TextColor3 = UI.Text; fpsRestoreBtn.AutoButtonColor = false; fpsRestoreBtn.BorderSizePixel = 0; regFont(fpsRestoreBtn, 10, true); regLoc(fpsRestoreBtn, "fpsRestoreBtn"); fpsRestoreBtn.Parent = fpsActHolder; addCorner(fpsRestoreBtn, 9); addStroke(fpsRestoreBtn, 0.85); addBounce(fpsRestoreBtn)

local fpsCapCard = makeCard(colFps, 68, 3)
local fcTitle = Instance.new("TextLabel"); fcTitle.Size = UDim2.new(1, -24, 0, 16); fcTitle.Position = UDim2.fromOffset(12, 8); fcTitle.BackgroundTransparency = 1; fcTitle.TextXAlignment = Enum.TextXAlignment.Left; fcTitle.TextColor3 = UI.Text; regFont(fcTitle, 11, true); regLoc(fcTitle, "fpsCapTitle"); fcTitle.Parent = fpsCapCard
local fcHolder = Instance.new("Frame"); fcHolder.Size = UDim2.new(1, -24, 0, 30); fcHolder.Position = UDim2.fromOffset(12, 28); fcHolder.BackgroundTransparency = 1; fcHolder.Parent = fpsCapCard
local fcGrid = Instance.new("UIGridLayout"); fcGrid.CellSize = UDim2.new(0.2, -5, 1, 0); fcGrid.CellPadding = UDim2.fromOffset(6, 0); fcGrid.Parent = fcHolder
uiRefs.fpsCapButtons = {}
for _, opt in ipairs({ { Val = 60, Txt = "60" }, { Val = 120, Txt = "120" }, { Val = 144, Txt = "144" }, { Val = 240, Txt = "240" }, { Val = 999, Txt = "Unlim" } }) do
	local b = Instance.new("TextButton"); b.BackgroundColor3 = UI.SubCardBg; b.Text = opt.Txt; b.TextColor3 = UI.Text; b.AutoButtonColor = false; b.BorderSizePixel = 0; regFont(b, 10, true); b.Parent = fcHolder
	addCorner(b, 9); local st = addStroke(b, 0.88); addBounce(b)
	b.MouseButton1Click:Connect(function() state.fpsCap = opt.Val; applyFpsCap(opt.Val); refreshUI() end)
	uiRefs.fpsCapButtons[opt.Val] = { Btn = b, Stroke = st }
end

makeToggleRowCard(colFps, 4, "fpsShadowTitle", "fpsShadowSub", function() return state.fpsNoShadows end, function(v) state.fpsNoShadows = v; applyFpsOptimizations() end)
makeToggleRowCard(colFps, 5, "fpsTexTitle", "fpsTexSub", function() return state.fpsLowTextures end, function(v) state.fpsLowTextures = v; applyLowTextures(v) end)
makeToggleRowCard(colFps, 6, "fpsFxTitle", "fpsFxSub", function() return state.fpsNoWorldFx end, function(v) state.fpsNoWorldFx = v; applyNoWorldFx(v) end)
makeToggleRowCard(colFps, 7, "fpsWaterTitle", "fpsWaterSub", function() return state.fpsLowWater end, function(v) state.fpsLowWater = v; applyFpsOptimizations() end)
makeToggleRowCard(colFps, 8, "fpsQualTitle", "fpsQualSub", function() return state.fpsMinQuality end, function(v) state.fpsMinQuality = v; applyFpsOptimizations() end)
makeToggleRowCard(colFps, 9, "fps3dTitle", "fps3dSub", function() return state.fpsDisable3D end, function(v) state.fpsDisable3D = v; applyFpsOptimizations() end)

local ffStatusLbl
local function updateFFStatus()
	if not ffStatusLbl then return end
	if hasSetFFlag() then
		ffStatusLbl.Text = string.format(L("ffStatusOk"), F.getAppliedCount())
		ffStatusLbl.TextColor3 = Color3.fromRGB(110, 231, 183)
	else
		ffStatusLbl.Text = L("ffStatusNo")
		ffStatusLbl.TextColor3 = UI.Muted
	end
end
uiRefs.updateFFStatus = updateFFStatus

makeToggleRowCard(colFps, 10, "fpsFlagsTitle", "fpsFlagsSub", function() return state.fpsFastFlags end, function(v)
	state.fpsFastFlags = v
	if v then applyFFlagList(FPS_FFLAGS) end
	updateFFStatus()
end)

makeToggleRowCard(colFps, 11, "fpsNetTitle", "fpsNetSub", function() return state.fpsNetFlags end, function(v)
	state.fpsNetFlags = v
	if v then applyFFlagList(NET_FFLAGS) end
	updateFFStatus()
end)

local ffCustomCard = makeCard(colFps, 76, 12)
local ffTitle = Instance.new("TextLabel"); ffTitle.Size = UDim2.new(0.6, 0, 0, 18); ffTitle.Position = UDim2.fromOffset(12, 8); ffTitle.BackgroundTransparency = 1; ffTitle.TextXAlignment = Enum.TextXAlignment.Left; ffTitle.TextColor3 = UI.Text; regFont(ffTitle, 11, true); regLoc(ffTitle, "ffCustomTitle"); ffTitle.Parent = ffCustomCard
ffStatusLbl = Instance.new("TextLabel"); ffStatusLbl.Size = UDim2.new(0.4, -16, 0, 18); ffStatusLbl.Position = UDim2.new(0.6, 4, 0, 8); ffStatusLbl.BackgroundTransparency = 1; ffStatusLbl.TextXAlignment = Enum.TextXAlignment.Right; ffStatusLbl.Font = Enum.Font.Code; ffStatusLbl.TextSize = 10; ffStatusLbl.Parent = ffCustomCard

local ffNameBox = Instance.new("TextBox"); ffNameBox.Size = UDim2.new(0.54, -16, 0, 30); ffNameBox.Position = UDim2.fromOffset(12, 34); ffNameBox.BackgroundColor3 = UI.SubCardBg; ffNameBox.TextColor3 = UI.Text; ffNameBox.PlaceholderText = "DFIntTaskSchedulerTargetFps"; ffNameBox.PlaceholderColor3 = UI.Dim; ffNameBox.Text = ""; ffNameBox.ClearTextOnFocus = false; ffNameBox.Font = Enum.Font.Code; ffNameBox.TextSize = 10; ffNameBox.BorderSizePixel = 0; ffNameBox.Parent = ffCustomCard; addCorner(ffNameBox, 9); addStroke(ffNameBox, 0.88)
local ffValBox = Instance.new("TextBox"); ffValBox.Size = UDim2.new(0.24, -8, 0, 30); ffValBox.Position = UDim2.new(0.54, 2, 0, 34); ffValBox.BackgroundColor3 = UI.SubCardBg; ffValBox.TextColor3 = UI.Text; ffValBox.PlaceholderText = "999"; ffValBox.PlaceholderColor3 = UI.Dim; ffValBox.Text = ""; ffValBox.ClearTextOnFocus = false; ffValBox.Font = Enum.Font.Code; ffValBox.TextSize = 10; ffValBox.BorderSizePixel = 0; ffValBox.Parent = ffCustomCard; addCorner(ffValBox, 9); addStroke(ffValBox, 0.88)
local ffApplyBtn = Instance.new("TextButton"); ffApplyBtn.Size = UDim2.new(0.22, -12, 0, 30); ffApplyBtn.Position = UDim2.new(0.78, 0, 0, 34); ffApplyBtn.BackgroundColor3 = BRAND_PURPLE_DARK; ffApplyBtn.TextColor3 = BRAND_PURPLE; ffApplyBtn.AutoButtonColor = false; ffApplyBtn.BorderSizePixel = 0; regFont(ffApplyBtn, 10, true); regLoc(ffApplyBtn, "ffApply"); ffApplyBtn.Parent = ffCustomCard; addCorner(ffApplyBtn, 9); addStroke(ffApplyBtn, 0.4, BRAND_PURPLE, 1); addBounce(ffApplyBtn)

ffApplyBtn.MouseButton1Click:Connect(function()
	local n = ffNameBox.Text:gsub("^%s+", ""):gsub("%s+$", "")
	local v = ffValBox.Text:gsub("^%s+", ""):gsub("%s+$", "")
	if n ~= "" and v ~= "" then
		applyFFlag(n, v)
		updateFFStatus()
	end
end)

fpsMaxBtn.MouseButton1Click:Connect(function()
	state.ultraMode = false
	state.softBloom = false
	state.motionBlur = false
	state.particles = false
	state.orbitTrails = false
	state.aurora = false
	state.blackHole = false
	state.fpsCap = 999
	state.fpsNoShadows = true
	state.fpsLowTextures = true
	state.fpsNoWorldFx = true
	state.fpsLowWater = true
	state.fpsMinQuality = true
	state.fpsFastFlags = true
	state.fpsNetFlags = true
	applyFpsCap(999)
	applyLowTextures(true)
	applyNoWorldFx(true)
	applyFFlagList(FPS_FFLAGS)
	applyFFlagList(NET_FFLAGS)
	applyAllVisuals()
	refreshUI()
end)

fpsRestoreBtn.MouseButton1Click:Connect(function()
	state.fpsCap = 0
	state.fpsNoShadows = false
	state.fpsLowTextures = false
	state.fpsNoWorldFx = false
	state.fpsLowWater = false
	state.fpsMinQuality = false
	state.fpsDisable3D = false
	state.fpsFastFlags = false
	state.fpsNetFlags = false
	applyLowTextures(false)
	applyNoWorldFx(false)
	applyFpsOptimizations()
	refreshUI()
end)
end

-- === КОЛОНКА 8: MISC (+ МАКРОСЫ И ANTI-AFK) ===
do
local U = NV.UI; local UI = U.Colors; local P = NV.Presets; local M = NV.Macro; local uiRefs = U.Refs; local colMisc = U.ColMisc
local mainScale = U.MainScale
local makeColHeader, makeCard, regFont, regLoc, addCorner, addStroke, addBounce, attachSlider, makeSwitch, makeToggleRowCard = U.makeColHeader, U.makeCard, U.regFont, U.regLoc, U.addCorner, U.addStroke, U.addBounce, U.attachSlider, U.makeSwitch, U.makeToggleRowCard
local accentElements = U.AccentElements
local WEATHER_META, FONT_STYLES = P.Weather, P.Fonts
local function refreshUI() if U.refreshUI then U.refreshUI() end end
makeColHeader(colMisc, "colMisc", "MISC", 1)

local langCard = makeCard(colMisc, 68, 2)
local lTitle = Instance.new("TextLabel"); lTitle.Size = UDim2.new(1, -24, 0, 18); lTitle.Position = UDim2.fromOffset(12, 8); lTitle.BackgroundTransparency = 1; lTitle.TextXAlignment = Enum.TextXAlignment.Left; lTitle.TextColor3 = UI.Text; regFont(lTitle, 12, true); regLoc(lTitle, "langTitle"); lTitle.Parent = langCard
local lHolder = Instance.new("Frame"); lHolder.Size = UDim2.new(1, -24, 0, 30); lHolder.Position = UDim2.fromOffset(12, 30); lHolder.BackgroundTransparency = 1; lHolder.Parent = langCard
local lGrid = Instance.new("UIGridLayout"); lGrid.CellSize = UDim2.new(0.5, -5, 1, 0); lGrid.CellPadding = UDim2.fromOffset(8, 8); lGrid.Parent = lHolder
uiRefs.langButtons = {}
for _, code in ipairs({ "RU", "EN" }) do
	local b = Instance.new("TextButton"); b.BackgroundColor3 = UI.SubCardBg; b.Text = (code == "RU") and "Русский" or "English"; b.TextColor3 = UI.Text; b.AutoButtonColor = false; b.BorderSizePixel = 0; regFont(b, 11, true); b.Parent = lHolder
	addCorner(b, 10); local st = addStroke(b, 0.88); addBounce(b)
	b.MouseButton1Click:Connect(function() state.lang = code; refreshUI() end)
	uiRefs.langButtons[code] = { Btn = b, Stroke = st }
end

local scaleCard = makeCard(colMisc, 66, 3)
local scTitle = Instance.new("TextLabel"); scTitle.Size = UDim2.new(0.7, 0, 0, 18); scTitle.Position = UDim2.fromOffset(12, 10); scTitle.BackgroundTransparency = 1; scTitle.TextXAlignment = Enum.TextXAlignment.Left; scTitle.TextColor3 = UI.Text; regFont(scTitle, 12, true); regLoc(scTitle, "uiScaleTitle"); scTitle.Parent = scaleCard
local scVal = Instance.new("TextLabel"); scVal.Size = UDim2.fromOffset(52, 20); scVal.Position = UDim2.new(1, -64, 0, 9); scVal.BackgroundColor3 = UI.SubCardBg; scVal.TextColor3 = WEATHER_META[state.weather].Accent; scVal.Font = Enum.Font.Code; scVal.TextSize = 11; scVal.BorderSizePixel = 0; scVal.Parent = scaleCard; addCorner(scVal, 8); table.insert(accentElements, { Obj = scVal, Prop = "TextColor3" })
attachSlider(scaleCard, 42, 0.6, 1.35, function() return state.uiScale end, function(v) return string.format("%d%%", math.floor(v * 100)) end, function(v) state.uiScale = v; mainScale.Scale = v end, scVal)

local fontCard = makeCard(colMisc, 68, 4)
local fTitle = Instance.new("TextLabel"); fTitle.Size = UDim2.new(1, -24, 0, 18); fTitle.Position = UDim2.fromOffset(12, 8); fTitle.BackgroundTransparency = 1; fTitle.TextXAlignment = Enum.TextXAlignment.Left; fTitle.TextColor3 = UI.Text; regFont(fTitle, 12, true); regLoc(fTitle, "fontTitle"); fTitle.Parent = fontCard
local fHolder = Instance.new("Frame"); fHolder.Size = UDim2.new(1, -24, 0, 30); fHolder.Position = UDim2.fromOffset(12, 30); fHolder.BackgroundTransparency = 1; fHolder.Parent = fontCard
local fGrid = Instance.new("UIGridLayout"); fGrid.CellSize = UDim2.new(0.333, -6, 1, 0); fGrid.CellPadding = UDim2.fromOffset(8, 8); fGrid.Parent = fHolder
uiRefs.fontButtons = {}
for _, opt in ipairs({ { Val = -1, Key = "fSmall" }, { Val = 0, Key = "fMed" }, { Val = 2, Key = "fLarge" } }) do
	local b = Instance.new("TextButton"); b.BackgroundColor3 = UI.SubCardBg; b.TextColor3 = UI.Text; b.AutoButtonColor = false; b.BorderSizePixel = 0; regFont(b, 11, true); regLoc(b, opt.Key); b.Parent = fHolder
	addCorner(b, 10); local st = addStroke(b, 0.88); addBounce(b)
	b.MouseButton1Click:Connect(function() state.fontSize = opt.Val; refreshUI() end)
	uiRefs.fontButtons[opt.Val] = { Btn = b, Stroke = st }
end

local styleFontCard = makeCard(colMisc, 72, 5)
local sfTitle = Instance.new("TextLabel"); sfTitle.Size = UDim2.new(1, -24, 0, 18); sfTitle.Position = UDim2.fromOffset(12, 8); sfTitle.BackgroundTransparency = 1; sfTitle.TextXAlignment = Enum.TextXAlignment.Left; sfTitle.TextColor3 = UI.Text; regFont(sfTitle, 12, true); regLoc(sfTitle, "fontStyleTitle"); sfTitle.Parent = styleFontCard
local sfHolder = Instance.new("Frame"); sfHolder.Size = UDim2.new(1, -24, 0, 32); sfHolder.Position = UDim2.fromOffset(12, 30); sfHolder.BackgroundTransparency = 1; sfHolder.Parent = styleFontCard
local sfGrid = Instance.new("UIGridLayout"); sfGrid.CellSize = UDim2.new(0.2, -5, 1, 0); sfGrid.CellPadding = UDim2.fromOffset(6, 6); sfGrid.Parent = sfHolder
uiRefs.fontStyleButtons = {}
for _, key in ipairs({ "modern", "cosmic", "cyber", "mono", "soft" }) do
	local fs = FONT_STYLES[key]
	local b = Instance.new("TextButton"); b.BackgroundColor3 = UI.SubCardBg; b.Text = fs.Name; b.TextColor3 = UI.Text; b.Font = fs.Bold; b.TextSize = 11; b.AutoButtonColor = false; b.BorderSizePixel = 0; b.Parent = sfHolder
	addCorner(b, 10); local st = addStroke(b, 0.88); addBounce(b)
	b.MouseButton1Click:Connect(function() state.fontStyle = key; refreshUI() end)
	uiRefs.fontStyleButtons[key] = { Btn = b, Stroke = st }
end

local afkCount = 0

local afkCard = makeCard(colMisc, 54, 6)
local afkTitle = Instance.new("TextLabel")
afkTitle.Size = UDim2.new(1, -74, 0, 18); afkTitle.Position = UDim2.fromOffset(12, 8)
afkTitle.BackgroundTransparency = 1; afkTitle.TextXAlignment = Enum.TextXAlignment.Left; afkTitle.TextColor3 = UI.Text
regFont(afkTitle, 12, true); regLoc(afkTitle, "afkTitle"); afkTitle.Parent = afkCard

local afkSub = Instance.new("TextLabel")
afkSub.Size = UDim2.new(1, -74, 0, 14); afkSub.Position = UDim2.fromOffset(12, 29)
afkSub.BackgroundTransparency = 1; afkSub.TextXAlignment = Enum.TextXAlignment.Left; afkSub.TextColor3 = UI.Muted
regFont(afkSub, 10, false); afkSub.Parent = afkCard

local function updateAfkLabel()
	afkSub.Text = string.format(L("afkSub"), afkCount)
end
uiRefs.updateAfkLabel = updateAfkLabel

makeSwitch(afkCard, UDim2.new(1, -54, 0.5, -11), function() return state.antiAfk end, function(v)
	state.antiAfk = v
	updateAfkLabel()
end)
NV.Binds.Register({
	Id = "antiAfk",
	NameRu = LOC.RU.afkTitle,
	NameEn = LOC.EN.afkTitle,
	IsOnFn = function() return state.antiAfk end,
	ToggleFn = function()
		state.antiAfk = not state.antiAfk
		updateAfkLabel()
		refreshUI()
	end,
})
NV.Binds.AttachCard(afkCard, "antiAfk", 116)

player.Idled:Connect(function()
	if not state.antiAfk then return end
	afkCount += 1
	local ok = pcall(function()
		local vu = game:GetService("VirtualUser")
		vu:CaptureController()
		vu:ClickButton2(Vector2.new(0, 0))
	end)
	if not ok then
		local char = player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if hum then hum.Jump = true end
	end
	updateAfkLabel()
end)

local macroCard = makeCard(colMisc, 212, 7)
local mTitle = Instance.new("TextLabel")
mTitle.Size = UDim2.fromOffset(140, 18); mTitle.Position = UDim2.fromOffset(12, 10)
mTitle.BackgroundTransparency = 1; mTitle.TextXAlignment = Enum.TextXAlignment.Left; mTitle.TextColor3 = UI.Text
regFont(mTitle, 12, true); regLoc(mTitle, "macroTitle"); mTitle.Parent = macroCard

local mStatus = Instance.new("TextLabel")
mStatus.Size = UDim2.fromOffset(100, 18); mStatus.Position = UDim2.new(1, -162, 0, 10)
mStatus.BackgroundColor3 = UI.SubCardBg; mStatus.TextColor3 = UI.Muted; mStatus.BorderSizePixel = 0
regFont(mStatus, 9, true); mStatus.Parent = macroCard; addCorner(mStatus, 99)

local function updateMacroStatus()
	local active = state.macroEnabled and M.Running
	mStatus.Text = active and L("macroOn") or L("macroOff")
	mStatus.TextColor3 = active and Color3.fromRGB(110, 231, 183) or UI.Muted
end
uiRefs.updateMacroStatus = updateMacroStatus

makeSwitch(macroCard, UDim2.new(1, -54, 0, 9), function() return state.macroEnabled end, function(v)
	state.macroEnabled = v
	if not v then M.Running = false end
	updateMacroStatus()
end)

local mModeHolder = Instance.new("Frame")
mModeHolder.Size = UDim2.new(1, -24, 0, 28); mModeHolder.Position = UDim2.fromOffset(12, 38)
mModeHolder.BackgroundTransparency = 1; mModeHolder.Parent = macroCard
local mModeGrid = Instance.new("UIGridLayout")
mModeGrid.CellSize = UDim2.new(0.5, -4, 1, 0); mModeGrid.CellPadding = UDim2.fromOffset(8, 0); mModeGrid.Parent = mModeHolder
uiRefs.macroModeButtons = {}
for _, opt in ipairs({ { Key = "toggle", Loc = "macroToggle" }, { Key = "hold", Loc = "macroHold" } }) do
	local b = Instance.new("TextButton")
	b.BackgroundColor3 = UI.SubCardBg; b.TextColor3 = UI.Text; b.AutoButtonColor = false; b.BorderSizePixel = 0
	regFont(b, 10, true); regLoc(b, opt.Loc); b.Parent = mModeHolder
	addCorner(b, 9); local st = addStroke(b, 0.88); addBounce(b)
	b.MouseButton1Click:Connect(function()
		state.macroMode = opt.Key
		M.Running = false
		refreshUI()
	end)
	uiRefs.macroModeButtons[opt.Key] = { Btn = b, Stroke = st }
end

local mActHolder = Instance.new("Frame")
mActHolder.Size = UDim2.new(1, -24, 0, 28); mActHolder.Position = UDim2.fromOffset(12, 74)
mActHolder.BackgroundTransparency = 1; mActHolder.Parent = macroCard
local mActGrid = Instance.new("UIGridLayout")
mActGrid.CellSize = UDim2.new(0.333, -5, 1, 0); mActGrid.CellPadding = UDim2.fromOffset(7, 0); mActGrid.Parent = mActHolder
uiRefs.macroActionButtons = {}
for _, opt in ipairs({
	{ Key = "jump", Loc = "macroJump" },
	{ Key = "click", Loc = "macroClick" },
	{ Key = "key", Loc = "macroKey" },
}) do
	local b = Instance.new("TextButton")
	b.BackgroundColor3 = UI.SubCardBg; b.TextColor3 = UI.Text; b.AutoButtonColor = false; b.BorderSizePixel = 0
	regFont(b, 10, true); regLoc(b, opt.Loc); b.Parent = mActHolder
	addCorner(b, 9); local st = addStroke(b, 0.88); addBounce(b)
	b.MouseButton1Click:Connect(function()
		state.macroAction = opt.Key
		refreshUI()
	end)
	uiRefs.macroActionButtons[opt.Key] = { Btn = b, Stroke = st }
end

local mBindHolder = Instance.new("Frame")
mBindHolder.Size = UDim2.new(1, -24, 0, 28); mBindHolder.Position = UDim2.fromOffset(12, 110)
mBindHolder.BackgroundTransparency = 1; mBindHolder.Parent = macroCard
local mBindGrid = Instance.new("UIGridLayout")
mBindGrid.CellSize = UDim2.new(0.5, -4, 1, 0); mBindGrid.CellPadding = UDim2.fromOffset(8, 0); mBindGrid.Parent = mBindHolder

local trigBindBtn = Instance.new("TextButton")
uiRefs.trigBindBtn = trigBindBtn
trigBindBtn.BackgroundColor3 = UI.SubCardBg; trigBindBtn.TextColor3 = UI.Text; trigBindBtn.AutoButtonColor = false; trigBindBtn.BorderSizePixel = 0
regFont(trigBindBtn, 10, true); trigBindBtn.Parent = mBindHolder; addCorner(trigBindBtn, 9); addStroke(trigBindBtn, 0.88); addBounce(trigBindBtn)
trigBindBtn.MouseButton1Click:Connect(function() M.BindingTarget = "trigger"; M.ArmedAt = os.clock() + 0.14; refreshUI() end)

local keyBindBtn = Instance.new("TextButton")
uiRefs.keyBindBtn = keyBindBtn
keyBindBtn.BackgroundColor3 = UI.SubCardBg; keyBindBtn.TextColor3 = UI.Text; keyBindBtn.AutoButtonColor = false; keyBindBtn.BorderSizePixel = 0
regFont(keyBindBtn, 10, true); keyBindBtn.Parent = mBindHolder; addCorner(keyBindBtn, 9); addStroke(keyBindBtn, 0.88); addBounce(keyBindBtn)
keyBindBtn.MouseButton1Click:Connect(function() M.BindingTarget = "target"; M.ArmedAt = os.clock() + 0.14; refreshUI() end)

local mIntLbl = Instance.new("TextLabel")
mIntLbl.Size = UDim2.new(0.65, 0, 0, 18); mIntLbl.Position = UDim2.fromOffset(12, 150)
mIntLbl.BackgroundTransparency = 1; mIntLbl.TextXAlignment = Enum.TextXAlignment.Left; mIntLbl.TextColor3 = UI.Text
regFont(mIntLbl, 11, true); regLoc(mIntLbl, "macroIntTitle"); mIntLbl.Parent = macroCard

local mIntVal = Instance.new("TextLabel")
mIntVal.Size = UDim2.fromOffset(60, 20); mIntVal.Position = UDim2.new(1, -72, 0, 149)
mIntVal.BackgroundColor3 = UI.SubCardBg; mIntVal.TextColor3 = WEATHER_META[state.weather].Accent
mIntVal.Font = Enum.Font.Code; mIntVal.TextSize = 11; mIntVal.BorderSizePixel = 0; mIntVal.Parent = macroCard
addCorner(mIntVal, 8); table.insert(accentElements, { Obj = mIntVal, Prop = "TextColor3" })

attachSlider(macroCard, 182, 0.05, 2.0,
	function() return state.macroInterval end,
	function(v) return string.format("%d ms", math.floor(v * 1000 + 0.5)) end,
	function(v) state.macroInterval = v end,
	mIntVal
)

makeToggleRowCard(colMisc, 8, "hudKeysTitle", "hudKeysSub", function() return state.hudKeys end, function(v) state.hudKeys = v; if nvExtra.setHudKeys then nvExtra.setHudKeys(v) end end)
makeToggleRowCard(colMisc, 9, "smoothTabTitle", "smoothTabSub", function() return state.smoothTab end, function(v) state.smoothTab = v end)
makeToggleRowCard(colMisc, 9.5, "streamModeTitle", "streamModeSub", function() return state.streamMode end, function(v) state.streamMode = v; if nvExtra.applyStreamMode then nvExtra.applyStreamMode(v) end end, "streamMode")

end

do
	local U = NV.UI
	local UI = U.Colors
	local P = NV.Presets
	local F = NV.FPS
	local FX = NV.FX
	local C = NV.Cosm
	local E = NV.ESP
	local M = NV.Macro
	local uiRefs = U.Refs

	local WEATHER_META = P.Weather
	local FONT_STYLES = P.Fonts
	local navButtons = U.NavButtons
	local navSlider = U.NavSlider
	local colWeather, colVisual, colEsp, colCosm, colFps, colMisc = U.ColWeather, U.ColVisual, U.ColEsp, U.ColCosm, U.ColFps, U.ColMisc
	local colsHolder = U.ColsHolder
	local mainScale, mainContainer, topHud, topHudScale, topHudText = U.MainScale, U.MainContainer, U.TopHud, U.TopHudScale, U.TopHudText
	local ultraBtn, ultraStroke, ultraTitle, ultraSub = U.UltraBtn, U.UltraStroke, U.UltraTitle, U.UltraSub
	local resetBtn, closeBtn = U.ResetBtn, U.CloseBtn
	local logoGlowOuter, logoGlowInner, islandStrokeGrad = U.LogoGlowOuter, U.LogoGlowInner, U.IslandStrokeGrad

	local function runMacroAction()
		if state.macroAction == "jump" then
			local char = player.Character
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			if hum then hum.Jump = true end
		elseif state.macroAction == "click" then
			local ok = pcall(function()
				local vim = game:GetService("VirtualInputManager")
				vim:SendMouseButtonEvent(0, 0, 0, true, game, 0)
				task.delay(0.02, function()
					pcall(function() vim:SendMouseButtonEvent(0, 0, 0, false, game, 0) end)
				end)
			end)
			if not ok then
				pcall(function()
					local vu = game:GetService("VirtualUser")
					vu:Button1Down(Vector2.new(0, 0))
					task.delay(0.02, function()
						pcall(function() vu:Button1Up(Vector2.new(0, 0)) end)
					end)
				end)
			end
		elseif state.macroAction == "key" then
			pcall(function()
				local vim = game:GetService("VirtualInputManager")
				vim:SendKeyEvent(true, state.macroTargetKey, false, game)
				task.delay(0.02, function()
					pcall(function() vim:SendKeyEvent(false, state.macroTargetKey, false, game) end)
				end)
			end)
		end
	end

	local function refreshUI()
		local meta = WEATHER_META[state.weather]
		local fStyle = FONT_STYLES[state.fontStyle] or FONT_STYLES.modern

		for _, item in ipairs(U.LocItems) do item.Obj.Text = L(item.Key) end
		for _, item in ipairs(U.FontItems) do
			item.Obj.TextSize = math.max(8, item.Base + state.fontSize)
			item.Obj.Font = item.Bold and fStyle.Bold or fStyle.Regular
		end
		for _, item in ipairs(U.AccentElements) do TweenService:Create(item.Obj, TweenInfo.new(0.22), { [item.Prop] = meta.Accent }):Play() end

		local function styleGroup(grp, activeKey)
			for k, info in pairs(grp) do
				local act = (k == activeKey)
				TweenService:Create(info.Btn, TweenInfo.new(0.2), { BackgroundColor3 = act and meta.AccentBg or UI.SubCardBg }):Play()
				if info.Label then info.Label.TextColor3 = act and UI.Text or UI.Muted else info.Btn.TextColor3 = act and meta.Accent or UI.Text end
				info.Stroke.Color = act and meta.Accent or UI.Border
				info.Stroke.Transparency = act and 0.15 or 0.88
			end
		end
		styleGroup(uiRefs.weatherButtons, state.weather)
		styleGroup(uiRefs.skyButtons, state.skyMode)
		styleGroup(uiRefs.timeButtons, state.timeMode)
		styleGroup(uiRefs.palButtons, state.palette)
		if uiRefs.auraColorButtons then styleGroup(uiRefs.auraColorButtons, state.auraColor) end
		styleGroup(uiRefs.espColorButtons, state.espColorPreset)
		styleGroup(uiRefs.cosmColorButtons, state.cosmColor)
		if uiRefs.hitPartStyleButtons then styleGroup(uiRefs.hitPartStyleButtons, state.hitParticleStyle) end
		if uiRefs.hitSoundButtons then styleGroup(uiRefs.hitSoundButtons, state.hitSoundPreset) end
		styleGroup(uiRefs.fpsCapButtons, state.fpsCap)
		styleGroup(uiRefs.langButtons, state.lang)
		styleGroup(uiRefs.fontButtons, state.fontSize)
		styleGroup(uiRefs.fontStyleButtons, state.fontStyle)
		styleGroup(uiRefs.macroModeButtons, state.macroMode)
		styleGroup(uiRefs.macroActionButtons, state.macroAction)

		uiRefs.trigBindBtn.Text = (M.BindingTarget == "trigger") and L("macroPressKey") or string.format(L("macroBindTrig"), NV.Binds.Format(state.macroTriggerKey))
		uiRefs.keyBindBtn.Text = (M.BindingTarget == "target") and L("macroPressKey") or string.format(L("macroBindKey"), NV.Binds.Format(state.macroTargetKey))
		uiRefs.keyBindBtn.TextTransparency = (state.macroAction == "key") and 0 or 0.5
		if U.HintKey then U.HintKey.Text = NV.Binds.Format(state.bindMenuKey) end
		uiRefs.updateAfkLabel()
		uiRefs.updateMacroStatus()
		uiRefs.updateFFStatus()

		uiRefs.gustPill.BackgroundTransparency = state.liveGusts and 0.1 or 0.65
		uiRefs.gustPill.TextTransparency = state.liveGusts and 0 or 0.5
		uiRefs.bloomPill.BackgroundTransparency = state.softBloom and 0.1 or 0.65
		uiRefs.bloomPill.TextTransparency = state.softBloom and 0 or 0.5

		if state.ultraMode then
			ultraStroke.Color = Color3.fromRGB(251, 191, 36); ultraStroke.Transparency = 0.1
			ultraTitle.TextColor3 = Color3.fromRGB(251, 191, 36); ultraSub.Text = L("ultraSubOn")
		else
			ultraStroke.Color = UI.Border; ultraStroke.Transparency = 0.88
			ultraTitle.TextColor3 = UI.Text; ultraSub.Text = L("ultraSubOff")
		end

		for _, fn in ipairs(U.SliderUpdaters) do fn() end
		for _, fn in ipairs(U.ToggleUpdaters) do fn() end
		NV.Binds.Notify()
	end
	U.refreshUI = refreshUI

	local function setTab(tab)
		for key, info in pairs(navButtons) do
			local act = (key == tab)
			TweenService:Create(info.Btn, TweenInfo.new(0.2), { BackgroundTransparency = act and 0.35 or 1 }):Play()
			info.Stroke.Transparency = act and 0.85 or 1
			info.Title.TextColor3 = act and UI.Text or UI.Muted
			if act then
				TweenService:Create(navSlider, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.fromOffset(4, info.Y + 8) }):Play()
			end
		end
		colWeather.Visible = (tab == "all" or tab == "weather")
		colVisual.Visible = (tab == "all" or tab == "visual")
		colEsp.Visible = (tab == "esp")
		colCosm.Visible = (tab == "cosm")
		colFps.Visible = (tab == "fps")
		colMisc.Visible = (tab == "misc")

		if tab == "all" then
			colWeather.Size = UDim2.new(0.5, -6, 0, 0); colWeather.Position = UDim2.fromOffset(0, 0)
			colVisual.Size = UDim2.new(0.5, -6, 0, 0); colVisual.Position = UDim2.new(0.5, 6, 0, 0)
		elseif tab == "weather" then
			colWeather.Size = UDim2.new(1, 0, 0, 0); colWeather.Position = UDim2.fromOffset(0, 0)
		elseif tab == "visual" then
			colVisual.Size = UDim2.new(1, 0, 0, 0); colVisual.Position = UDim2.fromOffset(0, 0)
		end

		colsHolder.Position = UDim2.fromOffset(0, 12)
		TweenService:Create(colsHolder, TweenInfo.new(0.24, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Position = UDim2.fromOffset(0, 0) }):Play()
	end
	U.setTab = setTab

	for key, info in pairs(navButtons) do
		info.Btn.MouseButton1Click:Connect(function() setTab(key) end)
	end

	ultraBtn.MouseButton1Click:Connect(function() state.ultraMode = not state.ultraMode; FX.applyAllVisuals(); refreshUI() end)
	resetBtn.MouseButton1Click:Connect(function()
		for k, v in pairs(DEFAULT_CONFIG) do state[k] = v end
		M.Running = false
		M.BindingTarget = nil
		C.InspectTimer = 0; C.SwingTimer = 0; C.HeavySwingTimer = 0; C.DrawTimer = 0
		C.WingPhase = 0; C.WingAirBlend = 0
		C.CurWingCF = CFrame.new(); C.CurHandCF = CFrame.new(); C.CurShoulderCF = CFrame.new()
		C.CurArmRS = CFrame.new(); C.CurArmRE = CFrame.new(); C.CurArmRW = CFrame.new()
		C.VmSwayX = 0; C.VmSwayY = 0; C.VmBobPhase = 0; C.VmBobAmp = 0
		nvExtra.KnifeArmPose = nil
		F.applyLowTextures(false)
		F.applyNoWorldFx(false)
		if nvExtra.resetSkin then nvExtra.resetSkin() end
		if nvExtra.resetAll then nvExtra.resetAll() end
		if nvExtra.resetDelta then nvExtra.resetDelta() end
		NV.Binds.ResetAll()
		C.rebuild()
		mainScale.Scale = state.uiScale
		FX.applyAllVisuals(); refreshUI()
	end)

	local menuOpen = true
	local function setMenuOpen(open)
		menuOpen = open
		if open then
			topHud.Visible = false
			mainScale.Scale = state.uiScale * 0.9
			mainContainer.Visible = true
			TweenService:Create(mainScale, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = state.uiScale }):Play()
		else
			local t = TweenService:Create(mainScale, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Scale = state.uiScale * 0.9 })
			t:Play()
			t.Completed:Connect(function()
				if not menuOpen then
					mainContainer.Visible = false
					topHud.Visible = true
					topHudScale.Scale = 0.85
					TweenService:Create(topHudScale, TweenInfo.new(0.26, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.0 }):Play()
				end
			end)
		end
	end
	U.SetMenuOpen = setMenuOpen
	U.IsMenuOpen = function() return menuOpen end

	closeBtn.MouseButton1Click:Connect(function() setMenuOpen(false) end)
	U.makeDraggable(topHud, topHud, function() setMenuOpen(true) end)

	UserInputService.InputBegan:Connect(function(input, gp)
		if M.BindingTarget then
			if M.ArmedAt and os.clock() < M.ArmedAt then return end
			if input.KeyCode == Enum.KeyCode.Escape then
				M.BindingTarget = nil
				refreshUI()
				return
			end
			local captured = (M.BindingTarget == "trigger") and NV.Binds.FromInput(input) or ((input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode ~= Enum.KeyCode.Unknown) and input.KeyCode or nil)
			if captured then
				if M.BindingTarget == "trigger" then
					state.macroTriggerKey = captured
				elseif M.BindingTarget == "target" then
					state.macroTargetKey = captured
				end
				M.BindingTarget = nil
				refreshUI()
				return
			end
		end
		if NV.Binds.CaptureId then return end
		if gp then return end
		if state.macroEnabled and NV.Binds.Matches(input, state.macroTriggerKey) then
			if state.macroMode == "toggle" then
				M.Running = not M.Running
			else
				M.Running = true
			end
			M.Timer = state.macroInterval
			uiRefs.updateMacroStatus()
		end
		if NV.Binds.Matches(input, state.bindFpKey) then
			C.setFirstPerson(not state.fpViewmodel)
			refreshUI()
		elseif state.cosmHand == "karambit" and NV.Binds.Matches(input, state.bindInspectKey) then
			C.InspectTimer = 1.35
		elseif state.cosmHand == "karambit" and (state.fpViewmodel or (camera and localRig.Head and localRig.Head.Parent and (camera.CFrame.Position - localRig.Head.Position).Magnitude < 1.8)) then
			if input.UserInputType == Enum.UserInputType.MouseButton1 then
				C.SwingTimer = 0.26
			elseif input.UserInputType == Enum.UserInputType.MouseButton2 then
				C.HeavySwingTimer = 0.40
			end
		end
	end)

	UserInputService.InputEnded:Connect(function(input)
		if state.macroMode == "hold" and NV.Binds.Matches(input, state.macroTriggerKey) and M.Running then
			M.Running = false
			uiRefs.updateMacroStatus()
		end
	end)

	if player.Character then
		localRig.refresh(player.Character)
	end
	player.CharacterAdded:Connect(function(ch)
		task.wait(0.15)
		localRig.refresh(ch)
		C.rebuild()
		if nvExtra.onCharAdded then nvExtra.onCharAdded(ch) end
	end)
	player.CharacterRemoving:Connect(function()
		localRig.refresh(nil)
		nvExtra.KnifeArmPose = nil
	end)

	setTab("all")
	C.rebuild()
	FX.applyAllVisuals()
	refreshUI()

	-- ==========================================
	-- 4. ОПТИМИЗИРОВАННЫЙ ГЛАВНЫЙ ЦИКЛ (ЕДИНЫЙ RenderStepped)
	-- ==========================================
	local function getPingMs()
		local ok, val = pcall(function() return Stats.Network.ServerStatsItem["Data Ping"]:GetValue() end)
		if ok and type(val) == "number" then return math.floor(val + 0.5) end
		local ok2, val2 = pcall(function() return player:GetNetworkPing() * 1000 end)
		return (ok2 and type(val2) == "number") and math.floor(val2 + 0.5) or 0
	end

	local function getMemMb()
		local ok, val = pcall(function() return Stats:GetTotalMemoryUsageMb() end)
		return (ok and type(val) == "number") and math.floor(val + 0.5) or 0
	end

	local lastLook = camera and camera.CFrame.LookVector or Vector3.zAxis
	local curBlur, lightningTimer, elapsed = 0, 0, 0
	local nextLightning = math.random(5, 11)
	local fpsFrames, windTimer, espTextTimer = 0, 0, 0
	local fpsLastTick = os.clock()

	local function spawnSkyLightning(basePos)
		local baseExp = (state.ultraMode and 0.16 or NV.Orig.Lighting.ExposureCompensation) + (state.gamma * 2.4)
		Lighting.ExposureCompensation = baseExp + 0.35
		task.delay(0.08, function()
			local targetExp = (state.ultraMode and 0.16 or NV.Orig.Lighting.ExposureCompensation) + (state.gamma * 2.4)
			TweenService:Create(Lighting, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { ExposureCompensation = targetExp }):Play()
		end)

		local ang = math.random() * math.pi * 2
		local dist = math.random(150, 250)
		local topPos = basePos + Vector3.new(math.cos(ang) * dist, math.random(165, 215), math.sin(ang) * dist)
		local boltFolder = Instance.new("Folder"); boltFolder.Name = "SkyLightningBolt"; boltFolder.Parent = FX.visualFolder
		local pts = {
			topPos,
			topPos + Vector3.new(math.random(-14, 14), -36, math.random(-14, 14)),
			topPos + Vector3.new(math.random(-18, 18), -74, math.random(-18, 18)),
			topPos + Vector3.new(math.random(-22, 22), -math.random(95, 125), math.random(-22, 22)),
		}
		local prevAtt = nil
		local bColor = ColorSequence.new(Color3.fromRGB(235, 240, 255), Color3.fromRGB(168, 130, 255))
		for idx, ptPos in ipairs(pts) do
			local node = FX.makeVolumePart("BoltPt_" .. idx, Vector3.new(0.2, 0.2, 0.2), boltFolder)
			node.CFrame = CFrame.new(ptPos)
			local att = Instance.new("Attachment"); att.Parent = node
			if prevAtt then
				local bm = Instance.new("Beam")
				bm.Attachment0 = prevAtt; bm.Attachment1 = att
				bm.Width0 = 1.4; bm.Width1 = 0.5
				bm.LightEmission = 1; bm.LightInfluence = 0; bm.FaceCamera = true; bm.Segments = 4
				bm.Color = bColor; bm.Transparency = NumberSequence.new(0.15)
				bm.Parent = node
			end
			prevAtt = att
		end
		task.delay(0.12, function()
			if not boltFolder or not boltFolder.Parent then return end
			for _, d in ipairs(boltFolder:GetDescendants()) do
				if d:IsA("Beam") then d.Transparency = NumberSequence.new(0.7) end
			end
		end)
		task.delay(0.26, function()
			if boltFolder then boltFolder:Destroy() end
		end)
	end

	RunService.RenderStepped:Connect(function(dt)
		camera = Workspace.CurrentCamera
		if not camera then return end
		local safeDt = math.min(math.max(dt, 1 / 240), 0.05)
		elapsed += safeDt

		if menuOpen then
			local pulse = 0.5 + 0.5 * math.sin(elapsed * 2.6)
			logoGlowOuter.BackgroundTransparency = 0.8 + pulse * 0.09
			logoGlowInner.BackgroundTransparency = 0.66 + pulse * 0.1
		else
			islandStrokeGrad.Rotation = (islandStrokeGrad.Rotation + safeDt * 55) % 360
		end

		fpsFrames += 1
		local nowFpsTick = os.clock()
		local fpsDt = nowFpsTick - fpsLastTick
		if fpsDt >= 0.5 then
			local fps = math.floor((fpsFrames / fpsDt) + 0.5)
			fpsFrames = 0
			fpsLastTick = nowFpsTick
			if FX.enforceLockedLighting then FX.enforceLockedLighting() end
			local ping = getPingMs()
			if not menuOpen then
				topHudText.Text = string.format(
					'<font color="#A855F7">Null visual</font>  <font color="#64748B">•</font>  %s  <font color="#64748B">•</font>  %d FPS  <font color="#64748B">•</font>  %d ms  <font color="#64748B">•</font>  %s',
					state.streamMode and "Hidden" or player.Name, fps, ping, os.date("%H:%M")
				)
			elseif colFps.Visible then
				uiRefs.fpsStatVal.Text = string.format("FPS: %d  •  Ping: %d ms  •  RAM: %d MB", fps, ping, getMemMb())
			end
		end

		local char = localRig.Char
		local hum = localRig.Hum
		local root = localRig.Root
		local anchorPos = (root and root.Parent) and root.Position or camera.CFrame.Position

		if state.skyMode == "storm" then
			lightningTimer += safeDt
			if lightningTimer >= nextLightning then
				lightningTimer = 0; nextLightning = math.random(5, 12)
				spawnSkyLightning(anchorPos)
			end
		end

		if state.weather ~= "Clear" then
			FX.nearVol.CFrame = CFrame.new(anchorPos + Vector3.new(0, 15, 0))
			FX.farVol.CFrame = CFrame.new(anchorPos + Vector3.new(0, 22, 0))
		end
		local inFpNow = (state.fpViewmodel == true) or (camera and localRig.Head and localRig.Head.Parent and ((camera.CFrame.Position - localRig.Head.Position).Magnitude < 1.8))
		if state.auraColor == "rainbow" and (state.particles or state.playerGlow or state.orbitTrails) then
			local auraCol = FX.resolveAuraColor(elapsed)
			local auraSoftSeq = ColorSequence.new(auraCol:Lerp(Color3.new(1, 1, 1), 0.35), auraCol)
			FX.playerHighlight.OutlineColor = auraCol
			FX.playerHighlight.FillColor = auraCol
			FX.playerLight.Color = auraCol
			FX.ambientEmitter.Color = auraSoftSeq
			for _, o in ipairs(FX.orbitNodes) do
				o.Trail.Color = auraSoftSeq
			end
		end
		if state.particles then
			FX.ambientPart.CFrame = CFrame.new(anchorPos + Vector3.new(0, 0.5, 0))
			FX.ambientEmitter.Enabled = not inFpNow
		end
		if state.playerGlow then
			FX.playerLightPart.CFrame = CFrame.new(anchorPos)
		end

		if state.orbitTrails then
			for _, o in ipairs(FX.orbitNodes) do
				o.Trail.Enabled = not inFpNow
				if not inFpNow then
					local c = o.Cfg; local t = elapsed + c.phase
					local ox = math.cos(t * c.fx) * c.rx + math.sin(t * 0.9 + c.phase) * 0.7
					local oy = math.sin(t * c.fy) * c.ry + 0.4
					local oz = math.sin(t * c.fz) * c.rz + math.cos(t * 1.1 + c.phase) * 0.7
					o.Part.CFrame = CFrame.new(anchorPos + Vector3.new(ox, oy, oz))
				end
			end
		end

		-- UGC Косметика (Motor6D анимации + подсветка Highlight)
		if char and char.Parent and next(C.Slots) ~= nil then
			local cCol = C.resolveColor(elapsed)
			if C.LastAccent ~= cCol then
				C.LastAccent = cCol
				local softSeq = ColorSequence.new(cCol:Lerp(Color3.new(1, 1, 1), 0.35), cCol)
				for _, slot in pairs(C.Slots) do
					if slot.Highlight then
						slot.Highlight.FillColor = cCol
						slot.Highlight.OutlineColor = cCol
					end
					if slot.Trail then
						slot.Trail.Color = ColorSequence.new(Color3.new(1, 1, 1), cCol)
					end
					if slot.WingEmitter then
						slot.WingEmitter.Color = softSeq
					end
					if slot.WingTrails then
						for _, wtr in ipairs(slot.WingTrails) do
							if wtr then wtr.Color = softSeq end
						end
					end
				end
			end

			local wSlot = C.Slots.Wings
			if wSlot and wSlot.Motor and wSlot.Motor.Parent then
				local inAir = (hum and hum.FloorMaterial == Enum.Material.Air) and 1 or 0
				C.WingAirBlend = (C.WingAirBlend or 0) + (inAir - (C.WingAirBlend or 0)) * (1 - math.exp(-7 * safeDt))
				C.WingPhase = (C.WingPhase or 0) + safeDt * (1.8 + C.WingAirBlend * 2.4)
				if wSlot.WingMode == "dual" and wSlot.WingMotors and wSlot.WingMotors.L and wSlot.WingMotors.R then
					local flapY = math.sin(C.WingPhase) * math.rad(14 + C.WingAirBlend * 14)
					local lagZ = math.sin(C.WingPhase - 0.35) * math.rad(4 + C.WingAirBlend * 5)
					local bobY = math.sin(C.WingPhase) * (0.04 + C.WingAirBlend * 0.04)
					wSlot.WingMotors.L.Transform = CFrame.new(0, bobY, 0) * CFrame.Angles(0, flapY, lagZ)
					wSlot.WingMotors.R.Transform = CFrame.new(0, bobY, 0) * CFrame.Angles(0, -flapY, -lagZ)
				else
					local pitchX = math.sin(C.WingPhase) * math.rad(3.5 + C.WingAirBlend * 4.5)
					local bobY = math.sin(C.WingPhase - 0.4) * (0.06 + C.WingAirBlend * 0.05)
					local swayZ = math.sin(C.WingPhase * 0.5) * math.rad(1.2)
					local goalW = CFrame.new(0, bobY, 0) * CFrame.Angles(pitchX, 0, swayZ)
					C.CurWingCF = (C.CurWingCF or CFrame.new()):Lerp(goalW, 1 - math.exp(-10 * safeDt))
					wSlot.Motor.Transform = C.CurWingCF
				end
			end

			local hSlot = C.Slots.Hats
			if hSlot and hSlot.Motor and hSlot.Motor.Parent and hSlot.Config and hSlot.Config.Spin then
				hSlot.Motor.Transform = CFrame.new(0, math.sin(elapsed * 2.4) * 0.07, 0) * CFrame.Angles(0, elapsed * hSlot.Config.Spin, 0)
			end

			local sSlot = C.Slots.Shoulder
			if sSlot and sSlot.Motor and sSlot.Motor.Parent then
				local relYaw = 0
				if root and root.Parent then
					local camFlat = Vector3.new(camera.CFrame.LookVector.X, 0, camera.CFrame.LookVector.Z)
					local rootFlat = Vector3.new(root.CFrame.LookVector.X, 0, root.CFrame.LookVector.Z)
					if camFlat.Magnitude > 0.01 and rootFlat.Magnitude > 0.01 then
						local camUnit = camFlat.Unit
						local rootUnit = rootFlat.Unit
						local crossY = rootUnit.X * camUnit.Z - rootUnit.Z * camUnit.X
						local dot = math.clamp(rootUnit:Dot(camUnit), -1, 1)
						relYaw = math.clamp(math.atan2(-crossY, dot) * 0.45, math.rad(-35), math.rad(35))
					end
				end
				local goalS = CFrame.new(0, math.sin(elapsed * 3.8) * 0.08, 0) * CFrame.Angles(0, relYaw + math.sin(elapsed * 1.5) * 0.06, 0)
				C.CurShoulderCF = (C.CurShoulderCF or CFrame.new()):Lerp(goalS, 1 - math.exp(-12 * safeDt))
				sSlot.Motor.Transform = C.CurShoulderCF
			end
			nvExtra.KnifeArmPose = nil
		else
			nvExtra.KnifeArmPose = nil
		end

		if (state.cosmHand == "karambit" or state.fpViewmodel) and inFpNow and camera then
			local vScale = state.vmScale or 1.0
			local cCol = C.resolveColor(elapsed)
			local lookDelta = camera.CFrame.LookVector - lastLook
			C.VmSwayX = (C.VmSwayX or 0) + (math.clamp(-lookDelta.X * 1.4, -0.09, 0.09) - (C.VmSwayX or 0)) * (1 - math.exp(-14 * safeDt))
			C.VmSwayY = (C.VmSwayY or 0) + (math.clamp(-lookDelta.Y * 1.4, -0.07, 0.07) - (C.VmSwayY or 0)) * (1 - math.exp(-14 * safeDt))
			local moveMag = (hum and hum.MoveDirection.Magnitude) or 0
			C.VmBobPhase = (C.VmBobPhase or 0) + safeDt * (moveMag > 0.1 and 10.5 or 1.8)
			C.VmBobAmp = (C.VmBobAmp or 0) + ((moveMag > 0.1 and 0.028 or 0.004) - (C.VmBobAmp or 0)) * (1 - math.exp(-10 * safeDt))

			local swayCF = CFrame.new(C.VmSwayX, C.VmSwayY, 0) * CFrame.Angles(C.VmSwayY * 0.9, -C.VmSwayX * 1.1, 0)
			local bobCF = CFrame.new(math.cos(C.VmBobPhase) * C.VmBobAmp, math.abs(math.sin(C.VmBobPhase)) * C.VmBobAmp, 0)

			local drawCF, inspectCF, swingCF = CFrame.new(), CFrame.new(), CFrame.new()
			if (C.DrawTimer or 0) > 0 then
				C.DrawTimer = math.max(0, C.DrawTimer - safeDt)
				local p = C.DrawTimer / 0.35
				drawCF = CFrame.new(0, -0.35 * p, 0.25 * p) * CFrame.Angles(math.rad(-45 * p), 0, math.rad(140 * p))
			end
			if (C.InspectTimer or 0) > 0 then
				C.InspectTimer = math.max(0, C.InspectTimer - safeDt)
				local p = 1 - (C.InspectTimer / 1.35)
				local ease = math.sin(p * math.pi)
				inspectCF = CFrame.new(-0.08 * ease, 0.06 * ease, 0.05 * ease) * CFrame.Angles(math.rad(18 * ease), math.rad(-28 * ease), math.rad(360 * p * (state.cosmSpinSpeed or 1)))
			end
			if (C.SwingTimer or 0) > 0 then
				C.SwingTimer = math.max(0, C.SwingTimer - safeDt)
				local s = math.sin((C.SwingTimer / 0.26) * math.pi)
				swingCF = CFrame.new(-0.22 * s, -0.08 * s, -0.24 * s) * CFrame.Angles(math.rad(-42 * s), math.rad(35 * s), math.rad(-25 * s))
			elseif (C.HeavySwingTimer or 0) > 0 then
				C.HeavySwingTimer = math.max(0, C.HeavySwingTimer - safeDt)
				local s = math.sin((C.HeavySwingTimer / 0.40) * math.pi)
				swingCF = CFrame.new(-0.12 * s, 0.06 * s, -0.34 * s) * CFrame.Angles(math.rad(-60 * s), math.rad(15 * s), math.rad(-15 * s))
			end

			C.updateCSViewmodel(true, camera.CFrame, {
				SwayCF = swayCF,
				BobCF = bobCF,
				RightArmCF = drawCF * (swingCF * 0.5),
				LeftArmCF = bobCF * 0.4,
			}, vScale, cCol)

			if state.cosmHand == "karambit" then
				local offX, offY, offZ = (state.vmOffsetX or 0), (state.vmOffsetY or 0), (state.vmOffsetZ or 0)
				local kCF = camera.CFrame * CFrame.new(0.66 + offX, -0.26 + offY, -2.92 + offZ) * swayCF * bobCF * CFrame.Angles(math.rad(-14), math.rad(135), math.rad(-92)) * drawCF * inspectCF * swingCF
				C.updateCSKarambit(true, kCF, vScale)
			else
				C.hideCSKarambit()
			end
		else
			C.updateCSViewmodel(false)
			C.hideCSKarambit()
		end

		if state.aurora then
			for _, b in ipairs(FX.auroraBands) do
				local d = b.Def; local sway = math.sin(elapsed * 0.55 + d.Phase) * 28
				local center = anchorPos + d.Offset
				b.P0.CFrame = CFrame.new(center + Vector3.new(-d.Span * 0.5, sway * 0.4, sway))
				b.P1.CFrame = CFrame.new(center + Vector3.new(d.Span * 0.5, -sway * 0.4, -sway))
				b.Beam.CurveSize0 = math.sin(elapsed * 0.7 + d.Phase) * 65
				b.Beam.CurveSize1 = math.cos(elapsed * 0.6 + d.Phase) * 65
			end
		end

		if state.blackHole then
			local bhPos = anchorPos + Vector3.new(110, 135, -185)
			FX.bhCore.CFrame = CFrame.new(bhPos)
			FX.bhDiskPivot.CFrame = CFrame.new(bhPos) * CFrame.Angles(math.rad(22), elapsed * 0.85, math.rad(-14))
		end

		windTimer += safeDt
		if windTimer >= 0.066 then
			windTimer = 0
			local gust = state.liveGusts and (1 + math.sin(elapsed * 0.75) * 0.3 + math.cos(elapsed * 1.45) * 0.18) or 1
			local w = state.wind * gust

			if state.weather == "Snow" then
				for _, item in ipairs(FX.snowEmitters) do
					item.Emitter.Acceleration = Vector3.new(4.5 * w, -3.2, 2.0 * w)
					item.Emitter.Speed = NumberRange.new(item.BaseMin + 1.5 * w, item.BaseMax + 2.5 * w)
				end
			elseif state.weather == "Leaves" then
				for _, item in ipairs(FX.leafEmitters) do
					item.Emitter.Acceleration = Vector3.new(6 * w, -3.0, 3 * w)
					item.Emitter.Speed = NumberRange.new(4 + 2 * w, 8 + 4 * w)
					item.Emitter.RotSpeed = NumberRange.new(-150 * (0.6 + w * 0.5), 150 * (0.6 + w * 0.5))
				end
			elseif state.weather == "Fog" then
				for _, item in ipairs(FX.fogEmitters) do
					item.Emitter.Acceleration = Vector3.new(2.0 * w, 0, 1.0 * w)
				end
			end
			if state.particles then
				FX.ambientEmitter.Acceleration = Vector3.new(1.2 * w, 0.5, 0.6 * w)
			end
		end

		if state.espEnabled then
			E.WasEnabled = true
			espTextTimer += safeDt
			local updateSlow = (espTextTimer >= 0.12)
			if updateSlow then espTextTimer = 0 end

			for other, entry in pairs(E.Entries) do
				local oChar = other.Character
				local oRoot = oChar and oChar:FindFirstChild("HumanoidRootPart")
				local oHum = oChar and oChar:FindFirstChildOfClass("Humanoid")
				local alive = oChar and oRoot and oHum and oHum.Health > 0
				local skipTeam = state.espTeamCheck and player.Team ~= nil and other.Team == player.Team
				local dist = alive and (oRoot.Position - anchorPos).Magnitude or math.huge
				local show = alive and (not skipTeam) and (dist <= state.espMaxDist)

				if show then
					entry.Active = true
					local col = E.resolveColor(other, elapsed)
					local colChanged = (entry.LastColor ~= col)
					local brightOutline = colChanged and col:Lerp(Color3.new(1, 1, 1), 0.25) or nil

					entry.Highlight.Adornee = oChar
					entry.Highlight.Enabled = state.espChams or state.espOutline
					entry.Highlight.DepthMode = state.espAlwaysOnTop and Enum.HighlightDepthMode.AlwaysOnTop or Enum.HighlightDepthMode.Occluded
					entry.Highlight.FillTransparency = state.espChams and state.espFillAlpha or 1
					entry.Highlight.OutlineTransparency = state.espOutline and 0 or 1
					if colChanged then
						entry.Highlight.FillColor = col
						entry.Highlight.OutlineColor = brightOutline
						entry.Stroke.Color = col
						entry.PointLight.Color = col
						local seq = ColorSequence.new(brightOutline, col)
						entry.SparkEmit.Color = seq
						for _, orb in ipairs(entry.Orbits) do orb.Trail.Color = seq end
						entry.LastColor = col
					end

					entry.Billboard.Enabled = state.espNames
					if state.espNames then
						entry.Billboard.Adornee = oChar:FindFirstChild("Head") or oRoot
						local dispNm = state.streamMode and "Player" or other.DisplayName
						if entry.NameLbl.Text ~= dispNm then entry.NameLbl.Text = dispNm end
						if updateSlow then
							local metaTxt = string.format("%d/%d HP • %dm", math.floor(oHum.Health + 0.5), math.floor(oHum.MaxHealth + 0.5), math.floor(dist + 0.5))
							if entry.LastMeta ~= metaTxt then
								entry.MetaLbl.Text = metaTxt
								entry.LastMeta = metaTxt
							end
						end
					end

					entry.SparkEmit.Enabled = state.espSparkles
					if state.espSparkles then
						entry.SparkPart.CFrame = CFrame.new(oRoot.Position + Vector3.new(0, 0.4, 0))
					end

					entry.PointLight.Enabled = state.espGlowLight
					if state.espGlowLight then
						entry.LightPart.CFrame = CFrame.new(oRoot.Position)
					end

					for _, orb in ipairs(entry.Orbits) do
						orb.Trail.Enabled = state.espOrbitTrails
						if state.espOrbitTrails then
							local c = orb.Cfg
							local t = elapsed + c.phase
							local ox = math.cos(t * c.fx) * c.rx
							local oy = math.sin(t * c.fy) * c.ry + 0.3
							local oz = math.sin(t * c.fz) * c.rz
							orb.Part.CFrame = CFrame.new(oRoot.Position + Vector3.new(ox, oy, oz))
						end
					end
				else
					E.hideEntry(entry)
				end
			end
		elseif E.WasEnabled then
			E.WasEnabled = false
			for _, entry in pairs(E.Entries) do E.hideEntry(entry) end
		end

		if state.motionBlur or curBlur > 0.01 then
			if not FX.motionBlur or not FX.motionBlur.Parent then
				local b = Lighting:FindFirstChild("NullVisuals_MotionBlur")
				if not b then
					b = Instance.new("BlurEffect")
					b.Name = "NullVisuals_MotionBlur"
					b.Parent = Lighting
				end
				FX.motionBlur = b
			end
			local curLook = camera.CFrame.LookVector
			local angSpeed = math.min(math.acos(math.clamp(lastLook:Dot(curLook), -1, 1)) / safeDt, 14)
			lastLook = curLook

			local targetBlur = 0
			if state.motionBlur and angSpeed > state.mouseThreshold then
				targetBlur = math.clamp((angSpeed - state.mouseThreshold) * state.blurStrength * 3.2, 0, 26)
			end
			curBlur += (targetBlur - curBlur) * math.clamp(safeDt * 14, 0, 1)
			if curBlur < 0.05 then curBlur = 0 end
			FX.motionBlur.Enabled = (curBlur > 0)
			FX.motionBlur.Size = curBlur
		else
			lastLook = camera.CFrame.LookVector
			if FX.motionBlur and FX.motionBlur.Parent then
				FX.motionBlur.Enabled = false
				FX.motionBlur.Size = 0
			end
		end

		if state.macroEnabled and M.Running then
			M.Timer += safeDt
			if M.Timer >= state.macroInterval then
				M.Timer = 0
				runMacroAction()
			end
		else
			M.Timer = 0
		end

		if nvExtra.UpdateEmotes then
			nvExtra.UpdateEmotes(safeDt, localRig)
		end
		if nvExtra.StepStudio then
			nvExtra.StepStudio(safeDt)
		end
		if nvExtra.Step then
			nvExtra.Step(safeDt, elapsed, camera, localRig)
		end
		if nvExtra.StepDelta then
			nvExtra.StepDelta(safeDt, elapsed, camera, localRig)
		end
	end)
end

-- ==========================================
-- 5. КАТАЛОГ ROBLOX, 3D ПРЕВЬЮ СКИНА, ЭМОЦИИ И ИЗБРАННОЕ
-- ==========================================
do
	local HttpService = game:GetService("HttpService")
	local U = NV.UI
	local UI = U.Colors
	local C = NV.Cosm
	local WEATHER_META = NV.Presets.Weather
	local colCosm, regFont, addCorner, addStroke, addBounce, makeCard = U.ColCosm, U.regFont, U.addCorner, U.addStroke, U.addBounce, U.makeCard
	local isRU = (state.lang ~= "EN")

	local FAV_FILE = "NullVisuals_Favorites.json"
	local favoritesList = {}
	local emoteAnimCache = {}
	local activeEmoteId = 0
	local customTrack = nil
	local previewTrack = nil

	local function loadFavorites()
		table.clear(favoritesList)
		if type(isfile) == "function" and type(readfile) == "function" then
			local okExist, exists = pcall(isfile, FAV_FILE)
			if okExist and exists then
				local okRead, raw = pcall(readfile, FAV_FILE)
				if okRead and type(raw) == "string" and raw ~= "" then
					local okDec, decoded = pcall(function() return HttpService:JSONDecode(raw) end)
					if okDec and type(decoded) == "table" then
						for _, item in ipairs(decoded) do
							if type(item) == "table" and tonumber(item.Id) then
								table.insert(favoritesList, {
									Id = tonumber(item.Id),
									Name = tostring(item.Name or ("Item " .. tostring(item.Id))),
									Cat = tostring(item.Cat or "Wings"),
								})
							end
						end
					end
				end
			end
		end
	end

	local function saveFavorites()
		if type(writefile) == "function" then
			pcall(function()
				writefile(FAV_FILE, HttpService:JSONEncode(favoritesList))
			end)
		end
	end

	local function isFavorite(id, cat)
		local num = tonumber(id)
		for idx, it in ipairs(favoritesList) do
			if it.Id == num and (not cat or it.Cat == cat) then
				return idx
			end
		end
		return nil
	end

	local function toggleFavorite(item, cat)
		local idx = isFavorite(item.Id, cat)
		if idx then
			table.remove(favoritesList, idx)
		else
			table.insert(favoritesList, 1, { Id = tonumber(item.Id), Name = tostring(item.Name or ("ID " .. item.Id)), Cat = cat })
		end
		saveFavorites()
	end

	loadFavorites()

	local STUDIO_SLOT_STATE = {
		Wings    = "catalogWingsId",
		Hats     = "catalogHatId",
		Hair     = "catalogHairId",
		Face     = "catalogFaceId",
		Weapons  = "catalogWeaponId",
		Back     = "catalogBackId",
		Shoulder = "catalogShoulderId",
	}

	local CATALOG_SEARCH_META = {
		Wings    = { Cat = 11, Sub = 25, Kw = "Wings" },
		Hats     = { Cat = 11, Sub = 54, Kw = "" },
		Hair     = { Cat = 18, Sub = 20, Kw = "" },
		Face     = { Cat = 11, Sub = 21, Kw = "" },
		Weapons  = { Cat = 11, Sub = 25, Kw = "Katana" },
		Back     = { Cat = 11, Sub = 25, Kw = "Sword" },
		Shoulder = { Cat = 11, Sub = 23, Kw = "" },
		Emotes   = { Cat = 12, Sub = 39, Kw = "" },
	}

	-- Карточка Avatar Studio (LayoutOrder = 2 в Косметике)
	local studioCard = makeCard(colCosm, 434, 2)

	-- Левая панель: 3D Превью твоего скина
	local leftPane = Instance.new("Frame")
	leftPane.Size = UDim2.new(0.36, -12, 1, -16)
	leftPane.Position = UDim2.fromOffset(8, 8)
	leftPane.BackgroundColor3 = UI.SubCardBg
	leftPane.BorderSizePixel = 0
	leftPane.Parent = studioCard
	addCorner(leftPane, 12)
	addStroke(leftPane, 0.88)

	local vpTitle = Instance.new("TextLabel")
	vpTitle.Size = UDim2.new(1, -16, 0, 18); vpTitle.Position = UDim2.fromOffset(8, 6)
	vpTitle.BackgroundTransparency = 1; vpTitle.TextXAlignment = Enum.TextXAlignment.Left; vpTitle.TextColor3 = UI.Muted
	vpTitle.Text = isRU and "3D ПРЕВЬЮ (КРУТИ МЫШЬЮ)" or "3D PREVIEW (DRAG TO SPIN)"
	regFont(vpTitle, 9, true); vpTitle.Parent = leftPane

	local vpFrame = Instance.new("ViewportFrame")
	vpFrame.Size = UDim2.new(1, -12, 1, -126)
	vpFrame.Position = UDim2.fromOffset(6, 26)
	vpFrame.BackgroundColor3 = Color3.fromRGB(11, 14, 24)
	vpFrame.Ambient = Color3.fromRGB(185, 190, 215)
	vpFrame.LightColor = Color3.fromRGB(255, 250, 255)
	vpFrame.LightDirection = Vector3.new(-1, -1, -0.8)
	vpFrame.BorderSizePixel = 0
	vpFrame.Parent = leftPane
	addCorner(vpFrame, 10)
	addStroke(vpFrame, 0.82, BRAND_PURPLE, 1)

	local worldMdl = Instance.new("WorldModel")
	worldMdl.Parent = vpFrame
	local vpCam = Instance.new("Camera")
	vpCam.FieldOfView = 38
	vpCam.Parent = vpFrame
	vpFrame.CurrentCamera = vpCam

	local previewYaw = 0.35
	local vpDragging = false
	local vpLastX = 0
	vpFrame.InputBegan:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
			vpDragging = true
			vpLastX = inp.Position.X
		end
	end)
	UserInputService.InputChanged:Connect(function(inp)
		if vpDragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
			local dx = inp.Position.X - vpLastX
			vpLastX = inp.Position.X
			previewYaw -= dx * 0.014
		end
	end)
	UserInputService.InputEnded:Connect(function(inp)
		if vpDragging and (inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch) then
			vpDragging = false
		end
	end)

	local idInput = Instance.new("TextBox")
	idInput.Size = UDim2.new(0.62, -6, 0, 26); idInput.Position = UDim2.new(0, 6, 1, -92)
	idInput.BackgroundColor3 = UI.CardBg; idInput.TextColor3 = UI.Text
	idInput.PlaceholderText = "Catalog AssetId..."; idInput.PlaceholderColor3 = UI.Dim
	idInput.Text = ""; idInput.ClearTextOnFocus = false; idInput.Font = Enum.Font.Code; idInput.TextSize = 10
	idInput.BorderSizePixel = 0; idInput.Parent = leftPane; addCorner(idInput, 7); addStroke(idInput, 0.88)

	local idApplyBtn = Instance.new("TextButton")
	idApplyBtn.Size = UDim2.new(0.38, -10, 0, 26); idApplyBtn.Position = UDim2.new(0.62, 4, 1, -92)
	idApplyBtn.BackgroundColor3 = BRAND_PURPLE_DARK; idApplyBtn.TextColor3 = BRAND_PURPLE
	idApplyBtn.Text = isRU and "Надеть" or "Equip"; idApplyBtn.AutoButtonColor = false; idApplyBtn.BorderSizePixel = 0
	regFont(idApplyBtn, 10, true); idApplyBtn.Parent = leftPane; addCorner(idApplyBtn, 7); addStroke(idApplyBtn, 0.4, BRAND_PURPLE, 1); addBounce(idApplyBtn)

	local stopEmoteBtn = Instance.new("TextButton")
	stopEmoteBtn.Size = UDim2.new(0.5, -9, 0, 26); stopEmoteBtn.Position = UDim2.new(0, 6, 1, -60)
	stopEmoteBtn.BackgroundColor3 = UI.CardBg; stopEmoteBtn.TextColor3 = UI.Text
	stopEmoteBtn.Text = isRU and "Стоп эмоцию" or "Stop Emote"; stopEmoteBtn.AutoButtonColor = false; stopEmoteBtn.BorderSizePixel = 0
	regFont(stopEmoteBtn, 9, true); stopEmoteBtn.Parent = leftPane; addCorner(stopEmoteBtn, 7); addStroke(stopEmoteBtn, 0.88); addBounce(stopEmoteBtn)

	local stripAllBtn = Instance.new("TextButton")
	stripAllBtn.Size = UDim2.new(0.5, -9, 0, 26); stripAllBtn.Position = UDim2.new(0.5, 3, 1, -60)
	stripAllBtn.BackgroundColor3 = Color3.fromRGB(68, 22, 34); stripAllBtn.TextColor3 = Color3.fromRGB(254, 205, 211)
	stripAllBtn.Text = isRU and "Снять всё" or "Unequip All"; stripAllBtn.AutoButtonColor = false; stripAllBtn.BorderSizePixel = 0
	regFont(stripAllBtn, 9, true); stripAllBtn.Parent = leftPane; addCorner(stripAllBtn, 7); addStroke(stripAllBtn, 0.65, Color3.fromRGB(244, 63, 94), 1); addBounce(stripAllBtn)

	local vpStatusLbl = Instance.new("TextLabel")
	vpStatusLbl.Size = UDim2.new(1, -12, 0, 24); vpStatusLbl.Position = UDim2.new(0, 6, 1, -28)
	vpStatusLbl.BackgroundColor3 = UI.CardBg; vpStatusLbl.BackgroundTransparency = 0.35; vpStatusLbl.TextColor3 = UI.Muted
	vpStatusLbl.Text = isRU and "Выбери предмет или эмоцию ->" or "Pick item or emote ->"
	vpStatusLbl.TextTruncate = Enum.TextTruncate.AtEnd; vpStatusLbl.BorderSizePixel = 0
	regFont(vpStatusLbl, 9, false); vpStatusLbl.Parent = leftPane; addCorner(vpStatusLbl, 6)

	-- Превью модель + синхронизация аксессуаров в ViewportFrame
	local prevChar = nil
	local prevRoot = nil
	local prevFocusY = 0.4
	local prevSlotModels = {}
	local prevSyncGen = 0
	local prevCharGen = 0
	local origSkinBackup = nil

	local function clearPreviewSlots()
		for _, mdl in pairs(prevSlotModels) do
			if mdl then mdl:Destroy() end
		end
		table.clear(prevSlotModels)
	end

	local function syncPreviewSlot(cat)
		local stateKey = STUDIO_SLOT_STATE[cat]
		if not stateKey then return end
		if prevSlotModels[cat] then
			prevSlotModels[cat]:Destroy()
			prevSlotModels[cat] = nil
		end
		if not prevChar or not prevChar.Parent then return end
		local idNum = tonumber(state[stateKey]) or 0
		if cat == "Hair" and prevChar then
			C.syncNativeHairVisibility(prevChar)
		end
		if idNum <= 0 then return end

		local myGen = prevSyncGen
		local prevHum = prevChar:FindFirstChildOfClass("Humanoid")
		local prevIsR6 = prevHum and (prevHum.RigType == Enum.HumanoidRigType.R6) or false
		local baseScale = state.cosmScale
		local cfg = C.buildDynamicConfig(cat, idNum)
		if not cfg then return end

		task.spawn(function()
			task.wait(0.05)
			local raw = C.AssetLoader.Load(cfg.Id)
			if not raw then return end
			if myGen ~= prevSyncGen or not prevChar or not prevChar.Parent then
				raw:Destroy(); return
			end
			if tonumber(state[stateKey]) ~= idNum then
				raw:Destroy(); return
			end
			local boneName = prevIsR6 and (cfg.R6Bone or cfg.Bone) or cfg.Bone
			local targetBone = prevChar:FindFirstChild(boneName) or prevChar:FindFirstChild("UpperTorso") or prevChar:FindFirstChild("Torso") or prevRoot
			if not targetBone then raw:Destroy(); return end
			local model, attachInfo = C.AssetLoader.ExtractModel(raw, baseScale * (cfg.Scale or 1.0), cfg.CenterMesh)
			if not model then return end
			if myGen ~= prevSyncGen or not targetBone.Parent or tonumber(state[stateKey]) ~= idNum then
				model:Destroy(); return
			end

			local attachBone = targetBone
			local motorC0, motorC1
			if cfg.UseAutoAttach and attachInfo then
				local charAtt = targetBone:FindFirstChild(attachInfo.Name) or prevChar:FindFirstChild(attachInfo.Name, true)
				if charAtt and charAtt:IsA("Attachment") and charAtt.Parent and charAtt.Parent:IsA("BasePart") then
					attachBone = charAtt.Parent
					local autoOff = cfg.AutoOffset or CFrame.new()
					motorC0 = charAtt.CFrame * CFrame.new(autoOff.Position * baseScale) * (autoOff - autoOff.Position)
					motorC1 = attachInfo.CFrame
				end
			end
			if not motorC0 then
				local off = (prevIsR6 and cfg.R6Offset) and cfg.R6Offset or cfg.Offset
				motorC0 = CFrame.new(off.Position * baseScale) * (off - off.Position)
				motorC1 = CFrame.new()
			end

			local pri = model.PrimaryPart
			if not pri then model:Destroy(); return end
			for _, p in ipairs(model:GetChildren()) do
				if p:IsA("BasePart") then
					p.Anchored = false
					if p ~= pri then
						local wc = Instance.new("WeldConstraint")
						wc.Part0 = pri; wc.Part1 = p; wc.Parent = pri
					end
				end
			end
			if prevSlotModels[cat] then
				prevSlotModels[cat]:Destroy()
				prevSlotModels[cat] = nil
			end
			model.Parent = prevChar
			local m = Instance.new("Motor6D")
			m.Name = "PrevCosm_" .. cat
			m.Part0 = attachBone; m.Part1 = pri; m.C0 = motorC0; m.C1 = motorC1; m.Parent = pri
			prevSlotModels[cat] = model
		end)
	end

	local function syncPreviewAccessories()
		prevSyncGen += 1
		clearPreviewSlots()
		if not prevChar or not prevChar.Parent then return end
		for cat, _ in pairs(STUDIO_SLOT_STATE) do
			syncPreviewSlot(cat)
		end
	end
	nvExtra.syncPreview = syncPreviewAccessories

	local function captureOrigSkin(ch)
		if origSkinBackup or not ch then return end
		local sh = ch:FindFirstChildOfClass("Shirt")
		local pa = ch:FindFirstChildOfClass("Pants")
		local bc = ch:FindFirstChildOfClass("BodyColors")
		origSkinBackup = {
			HasShirt = sh ~= nil,
			ShirtTpl = sh and sh.ShirtTemplate or "",
			HasPants = pa ~= nil,
			PantsTpl = pa and pa.PantsTemplate or "",
			Colors = bc and {
				HeadColor3 = bc.HeadColor3,
				TorsoColor3 = bc.TorsoColor3,
				LeftArmColor3 = bc.LeftArmColor3,
				RightArmColor3 = bc.RightArmColor3,
				LeftLegColor3 = bc.LeftLegColor3,
				RightLegColor3 = bc.RightLegColor3,
			} or nil,
		}
	end

	local function applyClothingToRig(ch, shirtId, pantsId, skinColorOrTable)
		if not ch or not ch.Parent then return end
		local function resolveTpl(assetId, className, propName)
			local numId = tonumber(assetId) or 0
			if numId <= 0 then return nil end
			local raw = C.AssetLoader.Load(numId)
			if raw then
				local inst = raw:IsA(className) and raw or raw:FindFirstChildWhichIsA(className, true)
				local tpl = inst and inst[propName] or nil
				raw:Destroy()
				if type(tpl) == "string" and tpl ~= "" then return tpl end
			end
			local okIns, loaded = pcall(function()
				return game:GetService("InsertService"):LoadAsset(numId)
			end)
			if okIns and loaded then
				local inst = loaded:IsA(className) and loaded or loaded:FindFirstChildWhichIsA(className, true)
				local tpl = inst and inst[propName] or nil
				loaded:Destroy()
				if type(tpl) == "string" and tpl ~= "" then return tpl end
			end
			return nil
		end

		if shirtId and shirtId > 0 then
			task.spawn(function()
				local tpl = resolveTpl(shirtId, "Shirt", "ShirtTemplate")
				if not tpl or not ch or not ch.Parent then return end
				local sh = ch:FindFirstChildOfClass("Shirt")
				if not sh then sh = Instance.new("Shirt"); sh.Name = "NullVisuals_Shirt"; sh.Parent = ch end
				sh.ShirtTemplate = tpl
			end)
		end
		if pantsId and pantsId > 0 then
			task.spawn(function()
				local tpl = resolveTpl(pantsId, "Pants", "PantsTemplate")
				if not tpl or not ch or not ch.Parent then return end
				local pa = ch:FindFirstChildOfClass("Pants")
				if not pa then pa = Instance.new("Pants"); pa.Name = "NullVisuals_Pants"; pa.Parent = ch end
				pa.PantsTemplate = tpl
			end)
		end
		if skinColorOrTable then
			local bc = ch:FindFirstChildOfClass("BodyColors")
			if not bc then bc = Instance.new("BodyColors"); bc.Name = "NullVisuals_BodyColors"; bc.Parent = ch end
			if typeof(skinColorOrTable) == "Color3" then
				bc.HeadColor3 = skinColorOrTable
				bc.TorsoColor3 = skinColorOrTable
				bc.LeftArmColor3 = skinColorOrTable
				bc.RightArmColor3 = skinColorOrTable
				bc.LeftLegColor3 = skinColorOrTable
				bc.RightLegColor3 = skinColorOrTable
			elseif type(skinColorOrTable) == "table" then
				for prop, val in pairs(skinColorOrTable) do bc[prop] = val end
			end
		end
	end

	local origKorbloxData = setmetatable({}, { __mode = "k" })
	local origHeadlessData = setmetatable({}, { __mode = "k" })

	local function applyKorblox(ch, enable)
		if not ch or not ch.Parent then return end
		local oldPeg = ch:FindFirstChild("NullVisuals_KorbloxLeg")
		if oldPeg then oldPeg:Destroy() end

		local limbNames = { "RightUpperLeg", "RightLowerLeg", "RightFoot", "Right Leg" }
		local saved = origKorbloxData[ch]
		if not saved then
			saved = {}
			for _, ln in ipairs(limbNames) do
				local lp = ch:FindFirstChild(ln)
				if lp and lp:IsA("BasePart") then saved[lp] = lp.Transparency end
			end
			origKorbloxData[ch] = saved
		end

		if not enable then
			for lp, tr in pairs(saved) do
				if lp and lp.Parent then lp.Transparency = tr end
			end
			return
		end

		for lp, _ in pairs(saved) do
			if lp and lp.Parent then lp.Transparency = 1 end
		end

		local anchorLeg = ch:FindFirstChild("RightUpperLeg") or ch:FindFirstChild("Right Leg")
		local isR6Rig = (ch:FindFirstChild("RightUpperLeg") == nil)
		if anchorLeg and anchorLeg:IsA("BasePart") then
			local peg = Instance.new("Part")
			peg.Name = "NullVisuals_KorbloxLeg"
			peg.Size = Vector3.new(0.9, 1.8, 0.9)
			peg.CanCollide = false; peg.CanQuery = false; peg.CanTouch = false; peg.Massless = true
			peg.CFrame = anchorLeg.CFrame * (isR6Rig and CFrame.new(0, 0.05, 0) or CFrame.new(0, -0.55, 0))
			local sm = Instance.new("SpecialMesh")
			sm.MeshType = Enum.MeshType.FileMesh
			sm.MeshId = "rbxassetid://101851696"
			sm.TextureId = "rbxassetid://101851582"
			sm.Scale = Vector3.new(1, 1, 1)
			sm.Parent = peg
			peg.Parent = ch
			local wc = Instance.new("WeldConstraint")
			wc.Part0 = anchorLeg; wc.Part1 = peg; wc.Parent = peg
		end
	end

	local function applyHeadless(ch, enable)
		if not ch or not ch.Parent then return end
		local head = ch:FindFirstChild("Head")
		if not head or not head:IsA("BasePart") then return end
		local face = head:FindFirstChild("face") or head:FindFirstChildOfClass("Decal")
		local saved = origHeadlessData[ch]
		if not saved then
			saved = { HeadTr = head.Transparency, Face = face, FaceTr = (face and face:IsA("Decal")) and face.Transparency or nil }
			origHeadlessData[ch] = saved
		end
		if enable then
			head.Transparency = 1
			if face and face:IsA("Decal") then face.Transparency = 1 end
		else
			head.Transparency = saved.HeadTr or 0
			if saved.Face and saved.Face.Parent and saved.FaceTr ~= nil then
				saved.Face.Transparency = saved.FaceTr
			end
		end
	end

	nvExtra.applySkinExtras = function(ch)
		if not ch or not ch.Parent then return end
		if state.catalogSkinKey and state.catalogSkinKey ~= "none" and not state.catalogSkinKey:match("^user:") then
			for _, sk in ipairs(CosmeticAssets.Catalog.Skins) do
				if (sk.Key or tostring(sk.Id)) == state.catalogSkinKey then
					captureOrigSkin(ch)
					applyClothingToRig(ch, sk.Shirt, sk.Pants, sk.SkinColor)
					break
				end
			end
		end
		if state.skinKorblox then applyKorblox(ch, true) end
		if state.skinHeadless then applyHeadless(ch, true) end
		C.syncNativeHairVisibility(ch)
	end

	local function resetSkin()
		local ch = localRig.Char or player.Character
		if ch and origSkinBackup then
			local sh = ch:FindFirstChildOfClass("Shirt")
			if origSkinBackup.HasShirt then
				if not sh then sh = Instance.new("Shirt"); sh.Parent = ch end
				sh.ShirtTemplate = origSkinBackup.ShirtTpl
			elseif sh and sh.Name == "NullVisuals_Shirt" then
				sh:Destroy()
			end
			local pa = ch:FindFirstChildOfClass("Pants")
			if origSkinBackup.HasPants then
				if not pa then pa = Instance.new("Pants"); pa.Parent = ch end
				pa.PantsTemplate = origSkinBackup.PantsTpl
			elseif pa and pa.Name == "NullVisuals_Pants" then
				pa:Destroy()
			end
			local bc = ch:FindFirstChildOfClass("BodyColors")
			if bc and origSkinBackup.Colors then
				for prop, val in pairs(origSkinBackup.Colors) do bc[prop] = val end
			elseif bc and bc.Name == "NullVisuals_BodyColors" then
				bc:Destroy()
			end
		end
		state.catalogSkinKey = "none"
		state.skinKorblox = false
		state.skinHeadless = false
		if ch then applyKorblox(ch, false); applyHeadless(ch, false) end
		if prevChar then applyKorblox(prevChar, false); applyHeadless(prevChar, false) end
	end
	nvExtra.resetSkin = resetSkin

	local function applySkinPreset(item)
		local ch = localRig.Char or player.Character
		captureOrigSkin(ch)
		state.catalogSkinKey = item.Key or tostring(item.Id)
		applyClothingToRig(ch, item.Shirt, item.Pants, item.SkinColor)
		applyClothingToRig(prevChar, item.Shirt, item.Pants, item.SkinColor)
		if item.Hair and item.Hair > 0 then
			state.catalogHairId = item.Hair
			C.rebuildSlot("Hair")
			syncPreviewSlot("Hair")
		end
		if item.Face and item.Face > 0 then
			state.catalogFaceId = item.Face
			C.rebuildSlot("Face")
			syncPreviewSlot("Face")
		end
		state.skinKorblox = (item.Korblox == true)
		state.skinHeadless = (item.Headless == true)
		applyKorblox(ch, state.skinKorblox)
		applyHeadless(ch, state.skinHeadless)
		applyKorblox(prevChar, state.skinKorblox)
		applyHeadless(prevChar, state.skinHeadless)
		NV.FX.applyAllVisuals()
	end

	local function rebuildPreviewChar()
		prevCharGen += 1
		local myGen = prevCharGen
		clearPreviewSlots()
		if prevChar then prevChar:Destroy(); prevChar = nil; prevRoot = nil end

		local function mountModel(clone)
			if not clone or myGen ~= prevCharGen then
				if clone then clone:Destroy() end
				return
			end
			for _, d in ipairs(clone:GetDescendants()) do
				if d:IsA("Script") or d:IsA("LocalScript") or d:IsA("Sound") or d:IsA("Highlight") or d:IsA("ParticleEmitter") or d:IsA("Trail") then
					d:Destroy()
				end
			end
			local r = clone:FindFirstChild("HumanoidRootPart") or clone:FindFirstChild("Torso") or clone:FindFirstChild("UpperTorso")
			if not r then clone:Destroy(); return end
			r.Anchored = true
			clone.PrimaryPart = r
			clone:PivotTo(CFrame.new(0, 0, 0))
			clone.Parent = worldMdl
			prevChar = clone
			prevRoot = r
			local h = clone:FindFirstChildOfClass("Humanoid")
			if h then
				h.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
			end
			prevFocusY = 0.45
			syncPreviewAccessories()
			C.syncNativeHairVisibility(prevChar)
			applyKorblox(prevChar, state.skinKorblox)
			applyHeadless(prevChar, state.skinHeadless)
		end

		-- Сначала ставим живой клон персонажа, затем пытаемся подгрузить R15-описание для анимаций эмоций
		local ch = localRig.Char or player.Character
		if ch then
			local prevArch = ch.Archivable
			ch.Archivable = true
			local quickClone = ch:Clone()
			ch.Archivable = prevArch
			mountModel(quickClone)
		end

		task.spawn(function()
			local okR15, r15Model = pcall(function()
				return Players:CreateHumanoidModelFromUserId(player.UserId)
			end)
			if myGen ~= prevCharGen then
				if okR15 and r15Model then r15Model:Destroy() end
				return
			end
			if okR15 and r15Model then
				if prevChar then prevChar:Destroy(); prevChar = nil end
				mountModel(r15Model)
			end
		end)
	end

	-- Плеер эмоций (Работает на R15 + живой R15 -> R6 ретаргет для R6 игр вроде TSB)
	local emoteDriverVp = Instance.new("ViewportFrame")
	emoteDriverVp.Name = "NullVisuals_EmoteDriver"
	emoteDriverVp.Size = UDim2.fromOffset(2, 2)
	emoteDriverVp.Position = UDim2.fromOffset(0, 0)
	emoteDriverVp.BackgroundTransparency = 1
	emoteDriverVp.ImageTransparency = 0.99
	emoteDriverVp.BorderSizePixel = 0
	emoteDriverVp.Visible = true
	emoteDriverVp.Parent = U.ScreenGui

	local emoteDriverWorld = Instance.new("WorldModel")
	emoteDriverWorld.Parent = emoteDriverVp
	local r15DriverChar, r15DriverHum, r15DriverTrack = nil, nil, nil
	local r15DriverMotors = {}

	local function ensureR15Driver()
		if r15DriverChar and r15DriverChar.Parent and r15DriverHum then
			return r15DriverHum
		end
		if r15DriverChar then r15DriverChar:Destroy(); r15DriverChar = nil end
		table.clear(r15DriverMotors)
		local okM, mdl = pcall(function()
			return Players:CreateHumanoidModelFromUserId(player.UserId)
		end)
		if not okM or not mdl then return nil end
		for _, d in ipairs(mdl:GetDescendants()) do
			if d:IsA("Script") or d:IsA("LocalScript") or d:IsA("Sound") then d:Destroy() end
		end
		local r = mdl:FindFirstChild("HumanoidRootPart")
		local h = mdl:FindFirstChildOfClass("Humanoid")
		if not r or not h or h.RigType ~= Enum.HumanoidRigType.R15 then
			mdl:Destroy()
			return nil
		end
		r.Anchored = true
		mdl.PrimaryPart = r
		mdl:PivotTo(CFrame.new(0, 0, 0))
		mdl.Parent = emoteDriverWorld
		h.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
		for _, m in ipairs(mdl:GetDescendants()) do
			if m:IsA("Motor6D") then r15DriverMotors[m.Name] = m end
		end
		r15DriverChar = mdl
		r15DriverHum = h
		return h
	end

	local function resetR6EmotePose()
		if localRig.IsR6 and localRig.Motors then
			for _, jName in ipairs({ "RootJoint", "Neck", "Right Shoulder", "Left Shoulder", "Right Hip", "Left Hip" }) do
				local m = localRig.Motors[jName]
				if m and m.Parent then m.Transform = CFrame.new() end
			end
		end
	end

	local function stopAllEmotes()
		if customTrack then
			pcall(function() customTrack:Stop(0.20) end)
			customTrack = nil
		end
		if previewTrack then
			pcall(function() previewTrack:Stop(0.20) end)
			previewTrack = nil
		end
		if r15DriverTrack then
			pcall(function() r15DriverTrack:Stop(0.15) end)
			r15DriverTrack = nil
		end
		activeEmoteId = 0
		resetR6EmotePose()
	end
	nvExtra.stopEmotes = stopAllEmotes

	local function resolveEmoteAnimId(assetIdNum)
		local key = tostring(assetIdNum)
		if emoteAnimCache[key] then return emoteAnimCache[key] end
		local ok, objs = pcall(function()
			return game:GetObjects("rbxassetid://" .. key)
		end)
		if ok and type(objs) == "table" and objs[1] then
			local rootObj = objs[1]
			local animObj = rootObj:IsA("Animation") and rootObj or rootObj:FindFirstChildWhichIsA("Animation", true)
			local aid = animObj and animObj.AnimationId or ""
			pcall(function() rootObj:Destroy() end)
			if aid ~= "" then
				emoteAnimCache[key] = aid
				return aid
			end
		end
		local direct = "rbxassetid://" .. key
		emoteAnimCache[key] = direct
		return direct
	end

	local function loadAndPlayOnHum(hum, animId)
		if not hum then return nil end
		local anim = Instance.new("Animation")
		anim.AnimationId = animId
		local animator = hum:FindFirstChildOfClass("Animator")
		if not animator then
			animator = Instance.new("Animator")
			animator.Parent = hum
		end
		local ok, track = pcall(function() return animator:LoadAnimation(anim) end)
		if (not ok or not track) and animator ~= hum then
			ok, track = pcall(function() return hum:LoadAnimation(anim) end)
		end
		anim:Destroy()
		if ok and track then
			track.Priority = Enum.AnimationPriority.Action4
			track.Looped = true
			track:Play(0.18)
			return track
		end
		return nil
	end

	local function applyR15ToR6(r6Name, r15CF)
		local m = localRig.Motors[r6Name]
		if not m or not m.Parent or not r15CF then return end
		local R = m.C0 - m.C0.Position
		m.Transform = R:Inverse() * r15CF * R
	end

	RunService.Stepped:Connect(function()
		if activeEmoteId == 0 or not localRig.IsR6 or not r15DriverTrack then return end
		if not localRig.Char or not localRig.Motors or next(r15DriverMotors) == nil then return end
		local rRoot = r15DriverMotors.Root and r15DriverMotors.Root.Transform or CFrame.new()
		local rWaist = r15DriverMotors.Waist and r15DriverMotors.Waist.Transform or CFrame.new()
		local rNeck = r15DriverMotors.Neck and r15DriverMotors.Neck.Transform or CFrame.new()
		local rRS = r15DriverMotors.RightShoulder and r15DriverMotors.RightShoulder.Transform or CFrame.new()
		local rRE = r15DriverMotors.RightElbow and r15DriverMotors.RightElbow.Transform or CFrame.new()
		local rLS = r15DriverMotors.LeftShoulder and r15DriverMotors.LeftShoulder.Transform or CFrame.new()
		local rLE = r15DriverMotors.LeftElbow and r15DriverMotors.LeftElbow.Transform or CFrame.new()
		local rRH = r15DriverMotors.RightHip and r15DriverMotors.RightHip.Transform or CFrame.new()
		local rRK = r15DriverMotors.RightKnee and r15DriverMotors.RightKnee.Transform or CFrame.new()
		local rLH = r15DriverMotors.LeftHip and r15DriverMotors.LeftHip.Transform or CFrame.new()
		local rLK = r15DriverMotors.LeftKnee and r15DriverMotors.LeftKnee.Transform or CFrame.new()

		applyR15ToR6("RootJoint", rRoot * rWaist)
		applyR15ToR6("Neck", rNeck)
		applyR15ToR6("Right Shoulder", rRS * rRE)
		applyR15ToR6("Left Shoulder", rLS * rLE)
		applyR15ToR6("Right Hip", rRH * rRK)
		applyR15ToR6("Left Hip", rLH * rLK)
	end)

	local function playCatalogEmote(idNum, displayName)
		stopAllEmotes()
		activeEmoteId = idNum
		vpStatusLbl.Text = (isRU and "Загрузка: " or "Loading: ") .. (displayName or tostring(idNum))
		task.spawn(function()
			local animId = resolveEmoteAnimId(idNum)
			if activeEmoteId ~= idNum then return end
			if localRig.IsR6 then
				local drvHum = ensureR15Driver()
				if activeEmoteId ~= idNum then return end
				if drvHum then
					r15DriverTrack = loadAndPlayOnHum(drvHum, animId)
				end
			elseif localRig.Hum then
				customTrack = loadAndPlayOnHum(localRig.Hum, animId)
			end
			if prevChar and prevChar.Parent then
				local ph = prevChar:FindFirstChildOfClass("Humanoid")
				if ph then
					previewTrack = loadAndPlayOnHum(ph, animId)
				end
			end
			vpStatusLbl.Text = "▶ " .. (displayName or tostring(idNum))
			updateCatalogCardStates()
		end)
	end

	-- Правая панель: Категории, Живой поиск Roblox Catalog, Сетка карточек
	local rightPane = Instance.new("Frame")
	rightPane.Size = UDim2.new(0.64, -10, 1, -16)
	rightPane.Position = UDim2.new(0.36, 4, 0, 8)
	rightPane.BackgroundColor3 = UI.SubCardBg
	rightPane.BorderSizePixel = 0
	rightPane.Parent = studioCard
	addCorner(rightPane, 12)
	addStroke(rightPane, 0.88)

	local catTabBar = Instance.new("Frame")
	catTabBar.Size = UDim2.new(1, -12, 0, 52); catTabBar.Position = UDim2.fromOffset(6, 6)
	catTabBar.BackgroundTransparency = 1; catTabBar.Parent = rightPane
	local catTabGrid = Instance.new("UIGridLayout")
	catTabGrid.CellSize = UDim2.new(0.2, -4, 0, 24); catTabGrid.CellPadding = UDim2.fromOffset(4, 4)
	catTabGrid.Parent = catTabBar

	local CAT_TABS = {
		{ Key = "Wings",     RU = "Крылья",  EN = "Wings" },
		{ Key = "Hats",      RU = "Шляпы",   EN = "Hats" },
		{ Key = "Hair",      RU = "Волосы",  EN = "Hair" },
		{ Key = "Face",      RU = "Лицо",    EN = "Face" },
		{ Key = "Weapons",   RU = "Оружие",  EN = "Weapons" },
		{ Key = "Back",      RU = "Спина",   EN = "Back" },
		{ Key = "Shoulder",  RU = "Плечо",   EN = "Shoulder" },
		{ Key = "Skins",     RU = "Скины",   EN = "Skins" },
		{ Key = "Emotes",    RU = "Эмоции",  EN = "Emotes" },
		{ Key = "Favorites", RU = "★ Избр.", EN = "★ Favs" },
	}

	local activeCat = "Wings"
	local catBtns = {}
	local searchResultsCache = {}

	local searchBox = Instance.new("TextBox")
	searchBox.Size = UDim2.new(0.72, -10, 0, 28); searchBox.Position = UDim2.fromOffset(6, 64)
	searchBox.BackgroundColor3 = UI.CardBg; searchBox.TextColor3 = UI.Text
	searchBox.PlaceholderText = isRU and "Поиск каталога / Ник в Скинах..." or "Search catalog / Nick in Skins..."
	searchBox.PlaceholderColor3 = UI.Dim; searchBox.Text = ""; searchBox.ClearTextOnFocus = false
	searchBox.Font = Enum.Font.GothamMedium; searchBox.TextSize = 11; searchBox.BorderSizePixel = 0
	searchBox.Parent = rightPane; addCorner(searchBox, 8); addStroke(searchBox, 0.88)

	local searchBtn = Instance.new("TextButton")
	searchBtn.Size = UDim2.new(0.28, -8, 0, 28); searchBtn.Position = UDim2.new(0.72, 2, 0, 64)
	searchBtn.BackgroundColor3 = BRAND_PURPLE_DARK; searchBtn.TextColor3 = BRAND_PURPLE
	searchBtn.Text = isRU and "Поиск" or "Search"; searchBtn.AutoButtonColor = false; searchBtn.BorderSizePixel = 0
	regFont(searchBtn, 10, true); searchBtn.Parent = rightPane; addCorner(searchBtn, 8); addStroke(searchBtn, 0.4, BRAND_PURPLE, 1); addBounce(searchBtn)

	local catalogScroll = Instance.new("ScrollingFrame")
	catalogScroll.Size = UDim2.new(1, -12, 1, -104)
	catalogScroll.Position = UDim2.fromOffset(6, 98)
	catalogScroll.BackgroundTransparency = 1; catalogScroll.BorderSizePixel = 0
	catalogScroll.ScrollBarThickness = 4; catalogScroll.ScrollBarImageColor3 = BRAND_PURPLE
	catalogScroll.CanvasSize = UDim2.new(0, 0, 0, 0); catalogScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
	catalogScroll.Parent = rightPane

	local catalogGrid = Instance.new("UIGridLayout")
	catalogGrid.CellSize = UDim2.new(0.333, -6, 0, 114)
	catalogGrid.CellPadding = UDim2.fromOffset(6, 6)
	catalogGrid.SortOrder = Enum.SortOrder.LayoutOrder
	catalogGrid.Parent = catalogScroll

	local function doHttpGet(url)
		local reqFn = request or http_request or (syn and syn.request)
		if type(reqFn) == "function" then
			local ok, res = pcall(reqFn, { Url = url, Method = "GET" })
			if ok and type(res) == "table" and res.StatusCode == 200 and res.Body then
				return res.Body
			end
		end
		local ok2, body = pcall(function() return game:HttpGet(url) end)
		if ok2 and type(body) == "string" and body ~= "" then return body end
		return nil
	end

	local function getDisplayItems()
		local q = string.lower(searchBox.Text:gsub("^%s+", ""):gsub("%s+$", ""))
		if activeCat == "Favorites" then
			if q == "" then return favoritesList end
			local out = {}
			for _, it in ipairs(favoritesList) do
				if string.lower(it.Name):find(q, 1, true) or tostring(it.Id):find(q, 1, true) then
					table.insert(out, it)
				end
			end
			return out
		end

		local cacheKey = activeCat .. "|" .. q
		if searchResultsCache[cacheKey] then
			return searchResultsCache[cacheKey]
		end

		local base = CosmeticAssets.Catalog[activeCat] or {}
		if q == "" then return base end
		local filtered = {}
		for _, it in ipairs(base) do
			if string.lower(it.Name):find(q, 1, true) or tostring(it.Id):find(q, 1, true) then
				table.insert(filtered, it)
			end
		end
		return filtered
	end

	local function refreshCatTabStyles()
		local accent = WEATHER_META[state.weather].Accent
		local accentBg = WEATHER_META[state.weather].AccentBg
		for k, info in pairs(catBtns) do
			local act = (k == activeCat)
			info.Btn.BackgroundColor3 = act and accentBg or UI.CardBg
			info.Btn.TextColor3 = act and accent or UI.Text
			info.St.Color = act and accent or UI.Border
			info.St.Transparency = act and 0.15 or 0.88
		end
	end

	local function isItemActive(item, effCat)
		if effCat == "Emotes" then
			return activeEmoteId == item.Id
		end
		if effCat == "Skins" then
			if item.IsToggle == "korblox" then return state.skinKorblox == true end
			if item.IsToggle == "headless" then return state.skinHeadless == true end
			return state.catalogSkinKey == (item.Key or tostring(item.Id))
		end
		local sKey = STUDIO_SLOT_STATE[effCat]
		return sKey and (tonumber(state[sKey]) == item.Id) or false
	end

	local cardEntries = {}
	local function updateCatalogCardStates()
		local accent = WEATHER_META[state.weather].Accent
		local accentBg = WEATHER_META[state.weather].AccentBg
		for _, entry in ipairs(cardEntries) do
			local act = isItemActive(entry.Item, entry.EffCat)
			local fav = (isFavorite(entry.Item.Id, entry.EffCat) ~= nil)
			entry.Card.BackgroundColor3 = act and accentBg or UI.CardBg
			entry.Card.BackgroundTransparency = act and 0.25 or 0.35
			entry.Stroke.Color = act and accent or UI.Border
			entry.Stroke.Transparency = act and 0.15 or 0.85
			entry.Stroke.Thickness = act and 1.4 or 1
			entry.NameLbl.TextColor3 = act and accent or UI.Text
			entry.FavBtn.Text = fav and "★" or "☆"
			entry.FavBtn.TextColor3 = fav and Color3.fromRGB(251, 191, 36) or UI.Muted
		end
	end

	local function onSelectCatalogItem(item, effCat)
		if effCat == "Emotes" then
			if activeEmoteId == item.Id then
				stopAllEmotes()
				vpStatusLbl.Text = isRU and "Эмоция остановлена" or "Emote stopped"
				updateCatalogCardStates()
			else
				playCatalogEmote(item.Id, item.Name)
			end
			return
		end
		if effCat == "Skins" then
			local ch = localRig.Char or player.Character
			if item.IsToggle == "korblox" then
				state.skinKorblox = not state.skinKorblox
				applyKorblox(ch, state.skinKorblox)
				applyKorblox(prevChar, state.skinKorblox)
				vpStatusLbl.Text = (isRU and "Korblox: " or "Korblox: ") .. (state.skinKorblox and "ON" or "OFF")
				updateCatalogCardStates()
				return
			elseif item.IsToggle == "headless" then
				state.skinHeadless = not state.skinHeadless
				applyHeadless(ch, state.skinHeadless)
				applyHeadless(prevChar, state.skinHeadless)
				vpStatusLbl.Text = (isRU and "Headless: " or "Headless: ") .. (state.skinHeadless and "ON" or "OFF")
				updateCatalogCardStates()
				return
			end
			local sKey = item.Key or tostring(item.Id)
			if state.catalogSkinKey == sKey then
				resetSkin()
				state.catalogHairId = 0
				state.catalogFaceId = 0
				C.rebuildSlot("Hair")
				C.rebuildSlot("Face")
				syncPreviewSlot("Hair")
				syncPreviewSlot("Face")
				NV.FX.applyAllVisuals()
				vpStatusLbl.Text = isRU and "Скин сброшен" or "Skin reset"
			else
				applySkinPreset(item)
				vpStatusLbl.Text = "✓ " .. item.Name
			end
			updateCatalogCardStates()
			return
		end
		local sKey = STUDIO_SLOT_STATE[effCat]
		if not sKey then return end
		if tonumber(state[sKey]) == item.Id then
			state[sKey] = 0
			vpStatusLbl.Text = (isRU and "Снято: " or "Unequipped: ") .. item.Name
		else
			state[sKey] = item.Id
			vpStatusLbl.Text = "✓ " .. item.Name
		end
		C.rebuildSlot(effCat)
		NV.FX.applyAllVisuals()
		syncPreviewSlot(effCat)
		updateCatalogCardStates()
	end

	local renderSeq = 0
	local function refreshCatalogGrid()
		renderSeq += 1
		table.clear(cardEntries)
		for _, ch in ipairs(catalogScroll:GetChildren()) do
			if ch:IsA("Frame") then ch:Destroy() end
		end

		local items = getDisplayItems()
		local accent = WEATHER_META[state.weather].Accent
		local accentBg = WEATHER_META[state.weather].AccentBg

		for idx, item in ipairs(items) do
			local effCat = item.Cat or activeCat
			local act = isItemActive(item, effCat)
			local fav = (isFavorite(item.Id, effCat) ~= nil)

			local card = Instance.new("Frame")
			card.BackgroundColor3 = act and accentBg or UI.CardBg
			card.BackgroundTransparency = act and 0.25 or 0.35
			card.BorderSizePixel = 0
			card.LayoutOrder = idx
			card.Parent = catalogScroll
			addCorner(card, 10)
			local cStroke = addStroke(card, act and 0.15 or 0.85, act and accent or UI.Border, act and 1.4 or 1)

			local clickBtn = Instance.new("TextButton")
			clickBtn.Size = UDim2.fromScale(1, 1)
			clickBtn.BackgroundTransparency = 1
			clickBtn.Text = ""
			clickBtn.AutoButtonColor = false
			clickBtn.ZIndex = 2
			clickBtn.Parent = card

			local thumb = Instance.new("ImageLabel")
			thumb.Size = UDim2.fromOffset(66, 66)
			thumb.AnchorPoint = Vector2.new(0.5, 0)
			thumb.Position = UDim2.new(0.5, 0, 0, 8)
			thumb.BackgroundColor3 = UI.SubCardBg
			thumb.BackgroundTransparency = 0.25
			thumb.Image = "rbxthumb://type=Asset&id=" .. tostring(item.Id) .. "&w=150&h=150"
			thumb.ScaleType = Enum.ScaleType.Fit
			thumb.BorderSizePixel = 0
			thumb.Parent = card
			addCorner(thumb, 8)

			local favBtn = Instance.new("TextButton")
			favBtn.Size = UDim2.fromOffset(22, 22)
			favBtn.Position = UDim2.new(1, -25, 0, 4)
			favBtn.BackgroundColor3 = UI.SubCardBg
			favBtn.BackgroundTransparency = 0.2
			favBtn.Text = fav and "★" or "☆"
			favBtn.TextColor3 = fav and Color3.fromRGB(251, 191, 36) or UI.Muted
			favBtn.Font = Enum.Font.GothamBold
			favBtn.TextSize = 12
			favBtn.BorderSizePixel = 0
			favBtn.ZIndex = 6
			favBtn.Parent = card
			addCorner(favBtn, 99)

			local nameLbl = Instance.new("TextLabel")
			nameLbl.Size = UDim2.new(1, -10, 0, 28)
			nameLbl.Position = UDim2.new(0, 5, 1, -31)
			nameLbl.BackgroundTransparency = 1
			nameLbl.TextColor3 = act and accent or UI.Text
			nameLbl.TextWrapped = true
			nameLbl.TextTruncate = Enum.TextTruncate.AtEnd
			nameLbl.Text = item.Name
			regFont(nameLbl, 9, true)
			nameLbl.Parent = card

			table.insert(cardEntries, {
				Card = card, Stroke = cStroke, NameLbl = nameLbl, FavBtn = favBtn, Item = item, EffCat = effCat,
			})

			favBtn.MouseButton1Click:Connect(function()
				toggleFavorite(item, effCat)
				if activeCat == "Favorites" then
					refreshCatalogGrid()
				else
					updateCatalogCardStates()
				end
			end)
			clickBtn.MouseButton1Click:Connect(function()
				onSelectCatalogItem(item, effCat)
			end)
		end
	end
	nvExtra.refreshCatalogGrid = refreshCatalogGrid

	local function fetchLiveCatalog(cat, query)
		local meta = CATALOG_SEARCH_META[cat]
		if not meta then return end
		local kw = (query ~= "" and query) or meta.Kw
		local cacheKey = cat .. "|" .. string.lower(query)
		local url = "https://catalog.roblox.com/v1/search/items/details?Category=" .. tostring(meta.Cat)
			.. "&Limit=30&SortType=3&Keyword=" .. HttpService:UrlEncode(kw)
		if meta.Sub then
			url = url .. "&Subcategory=" .. tostring(meta.Sub)
		end
		task.spawn(function()
			local body = doHttpGet(url)
			if not body then return end
			local ok, data = pcall(function() return HttpService:JSONDecode(body) end)
			if not ok or type(data) ~= "table" or type(data.data) ~= "table" then return end
			local list = {}
			for _, row in ipairs(data.data) do
				if row and row.id then
					table.insert(list, {
						Id = tonumber(row.id),
						Name = tostring(row.name or ("Item " .. tostring(row.id))),
						Cat = cat,
					})
				end
			end
			if #list > 0 then
				searchResultsCache[cacheKey] = list
				if activeCat == cat then
					refreshCatalogGrid()
				end
			end
		end)
	end

	for _, tab in ipairs(CAT_TABS) do
		local b = Instance.new("TextButton")
		b.BackgroundColor3 = UI.CardBg; b.Text = isRU and tab.RU or tab.EN; b.TextColor3 = UI.Text
		b.AutoButtonColor = false; b.BorderSizePixel = 0; regFont(b, 9, true); b.Parent = catTabBar
		addCorner(b, 8); local st = addStroke(b, 0.88); addBounce(b)
		b.MouseButton1Click:Connect(function()
			activeCat = tab.Key
			refreshCatTabStyles()
			refreshCatalogGrid()
			if activeCat ~= "Favorites" and not searchResultsCache[activeCat .. "|"] then
				fetchLiveCatalog(activeCat, "")
			end
		end)
		catBtns[tab.Key] = { Btn = b, St = st }
	end

	local function applySkinByUsername(username)
		vpStatusLbl.Text = (isRU and "Скин: " or "Skin: ") .. username .. "..."
		task.spawn(function()
			local okId, uid = pcall(function() return Players:GetUserIdFromNameAsync(username) end)
			if not okId or not uid then
				vpStatusLbl.Text = isRU and "Игрок не найден" or "User not found"
				return
			end
			local okDesc, desc = pcall(function() return Players:GetHumanoidDescriptionFromUserId(uid) end)
			if not okDesc or not desc then
				vpStatusLbl.Text = isRU and "Ошибка скина" or "Description error"
				return
			end
			local ch = localRig.Char or player.Character
			captureOrigSkin(ch)
			state.catalogSkinKey = "user:" .. string.lower(username)
			local shirtId = tonumber(desc.Shirt) or 0
			local pantsId = tonumber(desc.Pants) or 0
			local colTbl = {
				HeadColor3 = desc.HeadColor,
				TorsoColor3 = desc.TorsoColor,
				LeftArmColor3 = desc.LeftArmColor,
				RightArmColor3 = desc.RightArmColor,
				LeftLegColor3 = desc.LeftLegColor,
				RightLegColor3 = desc.RightLegColor,
			}
			applyClothingToRig(ch, shirtId, pantsId, colTbl)
			applyClothingToRig(prevChar, shirtId, pantsId, colTbl)
			local hairNum = tonumber((tostring(desc.HairAccessory):match("(%d+)")))
			if hairNum and hairNum > 0 then
				state.catalogHairId = hairNum
				C.rebuildSlot("Hair")
				syncPreviewSlot("Hair")
			end
			local faceNum = tonumber((tostring(desc.FaceAccessory):match("(%d+)")))
			if faceNum and faceNum > 0 then
				state.catalogFaceId = faceNum
				C.rebuildSlot("Face")
				syncPreviewSlot("Face")
			end
			NV.FX.applyAllVisuals()
			updateCatalogCardStates()
			vpStatusLbl.Text = "✓ @" .. username
		end)
	end

	local function triggerSearch()
		local q = searchBox.Text:gsub("^%s+", ""):gsub("%s+$", "")
		if activeCat == "Skins" and q ~= "" and not q:find(" ") then
			applySkinByUsername(q)
			return
		end
		refreshCatalogGrid()
		if activeCat ~= "Favorites" and activeCat ~= "Skins" and q ~= "" then
			fetchLiveCatalog(activeCat, q)
		end
	end
	searchBtn.MouseButton1Click:Connect(triggerSearch)
	searchBox.FocusLost:Connect(function(enterPressed)
		if enterPressed then triggerSearch() end
	end)

	idApplyBtn.MouseButton1Click:Connect(function()
		local idNum = tonumber((idInput.Text:gsub("%D", "")))
		if not idNum or idNum <= 0 then return end
		local targetCat = (activeCat == "Favorites" or activeCat == "Skins") and "Wings" or activeCat
		onSelectCatalogItem({ Id = idNum, Name = "Custom #" .. tostring(idNum), Cat = targetCat }, targetCat)
	end)

	stopEmoteBtn.MouseButton1Click:Connect(function()
		stopAllEmotes()
		vpStatusLbl.Text = isRU and "Эмоция остановлена" or "Emote stopped"
		updateCatalogCardStates()
	end)

	stripAllBtn.MouseButton1Click:Connect(function()
		state.catalogWingsId = 0; state.catalogHatId = 0; state.catalogHairId = 0; state.catalogFaceId = 0; state.catalogWeaponId = 0; state.catalogBackId = 0; state.catalogShoulderId = 0
		resetSkin()
		stopAllEmotes()
		C.rebuild()
		NV.FX.applyAllVisuals()
		syncPreviewAccessories()
		refreshCatalogGrid()
		vpStatusLbl.Text = isRU and "Косметика снята" or "Cosmetics cleared"
	end)

	nvExtra.StepStudio = function(safeDt)
		if not vpFrame.Visible then return end
		if not prevChar or not prevChar.Parent then
			if localRig.Char then
				rebuildPreviewChar()
			end
			return
		end
		if not vpDragging then
			previewYaw += safeDt * 0.25
		end
		local center = prevRoot and prevRoot.Position or Vector3.new(0, 0, 0)
		local focus = center + Vector3.new(0, prevFocusY, 0)
		local dist = 6.2
		local camPos = focus + Vector3.new(math.sin(previewYaw) * dist, 0.7, math.cos(previewYaw) * dist)
		vpCam.CFrame = CFrame.lookAt(camPos, focus)
	end

	nvExtra.UpdateEmotes = function(_dt, rig)
		if activeEmoteId == 0 then return end
		local hum = rig.Hum
		if not rig.Char or not hum or hum.Health <= 0 or hum.MoveDirection.Magnitude > 0.1 then
			stopAllEmotes()
			updateCatalogCardStates()
		end
	end

	refreshCatTabStyles()
	refreshCatalogGrid()
	if localRig.Char then
		task.defer(rebuildPreviewChar)
	end
end

-- ==========================================
-- 6. ДОПОЛНИТЕЛЬНЫЕ ВИЗУАЛЫ (HUD, МИР, PVP, ПАРТИКЛЫ, MINI R6/R15)
-- ==========================================
do
	local U = NV.UI
	local UI = U.Colors
	local FX = NV.FX
	local C = NV.Cosm
	local ORIG_LIGHTING = NV.Orig.Lighting
	local screenGui = U.ScreenGui
	local visualFolder = FX.visualFolder
	local atmosphere = FX.atmosphere
	local makeVolumePart = FX.makeVolumePart
	local addCorner, addStroke, makeDraggable = U.addCorner, U.addStroke, U.makeDraggable
	local applyAllVisuals = FX.applyAllVisuals
	local rebuildCosmetics = C.rebuild

	local NV_PURPLE = Color3.fromRGB(138, 43, 226)
	local NV_PINK = Color3.fromRGB(199, 21, 133)
	local NV_MAGENTA = Color3.fromRGB(255, 0, 255)

	local extraFolder = Instance.new("Folder")
	extraFolder.Name = "NullVisuals_Extra"
	extraFolder.Parent = visualFolder

	-- 1. Keystrokes HUD (W/A/S/D + SPACE + LMB/RMB)
	local keyHud = Instance.new("Frame")
	keyHud.Name = "NullVisuals_KeyHud"
	keyHud.Size = UDim2.fromOffset(146, 134)
	keyHud.Position = UDim2.new(0, 16, 1, -152)
	keyHud.BackgroundTransparency = 1
	keyHud.Visible = state.hudKeys
	keyHud.ZIndex = 20
	keyHud.Parent = screenGui
	makeDraggable(keyHud, keyHud)

	nvExtra.setHudKeys = function(v)
		keyHud.Visible = v
	end

	local keyCaps = {}
	local function makeKeyCap(id, text, x, y, w, h)
		local f = Instance.new("Frame")
		f.Size = UDim2.fromOffset(w, h)
		f.Position = UDim2.fromOffset(x, y)
		f.BackgroundColor3 = UI.ShellBg
		f.BackgroundTransparency = 0.25
		f.BorderSizePixel = 0
		f.Parent = keyHud
		addCorner(f, 8)
		local st = addStroke(f, 0.55, NV_PURPLE, 1.1)
		local lbl = Instance.new("TextLabel")
		lbl.Size = UDim2.fromScale(1, 1)
		lbl.BackgroundTransparency = 1
		lbl.Text = text
		lbl.TextColor3 = UI.Text
		lbl.Font = Enum.Font.GothamBold
		lbl.TextSize = 11
		lbl.Parent = f
		keyCaps[id] = { Frame = f, Stroke = st, Label = lbl, Active = false }
	end
	makeKeyCap("W", "W", 50, 0, 44, 34)
	makeKeyCap("A", "A", 0, 38, 44, 34)
	makeKeyCap("S", "S", 50, 38, 44, 34)
	makeKeyCap("D", "D", 100, 38, 44, 34)
	makeKeyCap("LMB", "LMB", 0, 76, 69, 26)
	makeKeyCap("RMB", "RMB", 75, 76, 69, 26)
	makeKeyCap("SPACE", "SPACE", 0, 106, 144, 24)

	local function setKeyCapState(id, down)
		local cap = keyCaps[id]
		if not cap or cap.Active == down then return end
		cap.Active = down
		TweenService:Create(cap.Frame, TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			BackgroundColor3 = down and NV_PURPLE or UI.ShellBg,
			BackgroundTransparency = down and 0.08 or 0.25,
		}):Play()
		TweenService:Create(cap.Label, TweenInfo.new(0.08), {
			TextColor3 = down and Color3.fromRGB(12, 10, 20) or UI.Text,
		}):Play()
		cap.Stroke.Color = down and NV_PINK or NV_PURPLE
		cap.Stroke.Transparency = down and 0.1 or 0.55
	end

	-- 2. Smooth Player List (Tab)
	local tabListPanel = Instance.new("Frame")
	tabListPanel.Name = "NullVisuals_TabList"
	tabListPanel.AnchorPoint = Vector2.new(0.5, 0)
	tabListPanel.Size = UDim2.fromOffset(320, 0)
	tabListPanel.AutomaticSize = Enum.AutomaticSize.Y
	tabListPanel.Position = UDim2.new(0.5, 0, 0, -24)
	tabListPanel.BackgroundColor3 = UI.ShellBg
	tabListPanel.BackgroundTransparency = 0.14
	tabListPanel.BorderSizePixel = 0
	tabListPanel.Visible = false
	tabListPanel.ZIndex = 24
	tabListPanel.Parent = screenGui
	addCorner(tabListPanel, 12)
	addStroke(tabListPanel, 0.25, NV_PURPLE, 1.2)
	local tabPad = Instance.new("UIPadding"); tabPad.PaddingTop = UDim.new(0, 8); tabPad.PaddingBottom = UDim.new(0, 8); tabPad.PaddingLeft = UDim.new(0, 10); tabPad.PaddingRight = UDim.new(0, 10); tabPad.Parent = tabListPanel
	local tabListLayout = Instance.new("UIListLayout"); tabListLayout.Padding = UDim.new(0, 4); tabListLayout.Parent = tabListPanel

	local tabKeyHeld = false
	local tabShown = false
	local tabRefreshTimer = 0
	local function setTabListVisible(show)
		if tabShown == show then return end
		tabShown = show
		if show then
			tabListPanel.Position = UDim2.new(0.5, 0, 0, -24)
			tabListPanel.Visible = true
			TweenService:Create(tabListPanel, TweenInfo.new(0.18, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), { Position = UDim2.new(0.5, 0, 0, 14) }):Play()
		else
			local tw = TweenService:Create(tabListPanel, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Position = UDim2.new(0.5, 0, 0, -24) })
			tw:Play()
			tw.Completed:Connect(function()
				if not tabShown then tabListPanel.Visible = false end
			end)
		end
	end

	local function refreshTabListRows()
		for _, ch in ipairs(tabListPanel:GetChildren()) do
			if ch:IsA("Frame") then ch:Destroy() end
		end
		for _, p in ipairs(Players:GetPlayers()) do
			local row = Instance.new("Frame")
			row.Size = UDim2.new(1, 0, 0, 22)
			row.BackgroundColor3 = UI.CardBg
			row.BackgroundTransparency = 0.45
			row.BorderSizePixel = 0
			row.Parent = tabListPanel
			addCorner(row, 6)
			local dot = Instance.new("Frame")
			dot.Size = UDim2.fromOffset(7, 7)
			dot.Position = UDim2.fromOffset(8, 7)
			dot.BackgroundColor3 = (p == player) and NV_PINK or NV_PURPLE
			dot.BorderSizePixel = 0
			dot.Parent = row
			addCorner(dot, 99)
			local nm = Instance.new("TextLabel")
			nm.Size = UDim2.new(1, -76, 1, 0)
			nm.Position = UDim2.fromOffset(22, 0)
			nm.BackgroundTransparency = 1
			nm.TextXAlignment = Enum.TextXAlignment.Left
			nm.Font = Enum.Font.GothamMedium
			nm.TextSize = 11
			nm.TextColor3 = UI.Text
			nm.Text = state.streamMode and "Hidden Player" or (p.DisplayName .. " (@" .. p.Name .. ")")
			nm.Parent = row
			local hpLbl = Instance.new("TextLabel")
			hpLbl.Size = UDim2.fromOffset(50, 22)
			hpLbl.Position = UDim2.new(1, -54, 0, 0)
			hpLbl.BackgroundTransparency = 1
			hpLbl.TextXAlignment = Enum.TextXAlignment.Right
			hpLbl.Font = Enum.Font.Code
			hpLbl.TextSize = 10
			hpLbl.TextColor3 = Color3.fromRGB(168, 180, 205)
			local h = p.Character and p.Character:FindFirstChildOfClass("Humanoid")
			hpLbl.Text = h and (math.floor(h.Health) .. " HP") or "--"
			hpLbl.Parent = row
		end
	end

	-- 3. Mini Character (0.5x body, 0.75x head — полная поддержка R15 и R6)
	local origScales = {}
	local origR6Data = { Char = nil, Parts = {}, Meshes = {}, Motors = {}, HipHeight = nil }

	local function restoreR6MiniChar()
		for p, sz in pairs(origR6Data.Parts) do
			if p and p.Parent then p.Size = sz end
		end
		for m, sc in pairs(origR6Data.Meshes) do
			if m and m.Parent then m.Scale = sc end
		end
		for j, cfPair in pairs(origR6Data.Motors) do
			if j and j.Parent then j.C0 = cfPair[1]; j.C1 = cfPair[2] end
		end
		if origR6Data.Char and origR6Data.HipHeight ~= nil then
			local h = origR6Data.Char:FindFirstChildOfClass("Humanoid")
			if h and h.Parent then h.HipHeight = origR6Data.HipHeight end
		end
		table.clear(origR6Data.Parts)
		table.clear(origR6Data.Meshes)
		table.clear(origR6Data.Motors)
		origR6Data.HipHeight = nil
		origR6Data.Char = nil
	end

	nvExtra.applyMiniChar = function(enable)
		local char = localRig.Char
		local hum = localRig.Hum
		if not char or not hum then
			if not enable then
				table.clear(origScales)
				restoreR6MiniChar()
			end
			return
		end

		local hasR15Scales = (hum.RigType == Enum.HumanoidRigType.R15) and (hum:FindFirstChild("BodyHeightScale") ~= nil)
		if hasR15Scales then
			restoreR6MiniChar()
			for _, k in ipairs({ "BodyDepthScale", "BodyHeightScale", "BodyWidthScale", "HeadScale" }) do
				local val = hum:FindFirstChild(k)
				if val and val:IsA("NumberValue") then
					if enable then
						if origScales[k] == nil then origScales[k] = val.Value end
						val.Value = (k == "HeadScale") and (origScales[k] * 0.75) or (origScales[k] * 0.5)
					elseif origScales[k] ~= nil then
						val.Value = origScales[k]
					end
				end
			end
			if not enable then table.clear(origScales) end
			return
		end

		-- R6 масштабирование частей, аксессуаров и Motor6D
		if not enable then
			restoreR6MiniChar()
			return
		end
		if origR6Data.Char ~= char then
			restoreR6MiniChar()
			origR6Data.Char = char
		end
		if origR6Data.HipHeight == nil then
			origR6Data.HipHeight = hum.HipHeight
		end

		local BODY_R6 = {
			HumanoidRootPart = 0.5,
			Torso = 0.5,
			["Left Arm"] = 0.5,
			["Right Arm"] = 0.5,
			["Left Leg"] = 0.5,
			["Right Leg"] = 0.5,
			Head = 0.75,
		}
		for partName, mult in pairs(BODY_R6) do
			local p = char:FindFirstChild(partName)
			if p and p:IsA("BasePart") then
				if origR6Data.Parts[p] == nil then origR6Data.Parts[p] = p.Size end
				p.Size = origR6Data.Parts[p] * mult
			end
		end
		for _, ch in ipairs(char:GetChildren()) do
			if ch:IsA("Accessory") then
				local mult = (ch.AccessoryType == Enum.AccessoryType.Hat or ch.AccessoryType == Enum.AccessoryType.Hair or ch.AccessoryType == Enum.AccessoryType.Face) and 0.75 or 0.5
				local h = ch:FindFirstChild("Handle")
				if h and h:IsA("BasePart") then
					if origR6Data.Parts[h] == nil then origR6Data.Parts[h] = h.Size end
					h.Size = origR6Data.Parts[h] * mult
					for _, sm in ipairs(h:GetChildren()) do
						if sm:IsA("SpecialMesh") or sm:IsA("FileMesh") then
							if origR6Data.Meshes[sm] == nil then origR6Data.Meshes[sm] = sm.Scale end
							sm.Scale = origR6Data.Meshes[sm] * mult
						end
					end
					for _, w in ipairs(h:GetChildren()) do
						if w:IsA("JointInstance") then
							if origR6Data.Motors[w] == nil then origR6Data.Motors[w] = { w.C0, w.C1 } end
							local oc0, oc1 = origR6Data.Motors[w][1], origR6Data.Motors[w][2]
							w.C0 = CFrame.new(oc0.Position * mult) * (oc0 - oc0.Position)
							w.C1 = CFrame.new(oc1.Position * mult) * (oc1 - oc1.Position)
						end
					end
				end
			end
		end
		for _, d in ipairs(char:GetDescendants()) do
			if d:IsA("Motor6D") and not d.Name:match("^NullCosm_") and not d:FindFirstAncestorOfClass("Accessory") then
				if origR6Data.Motors[d] == nil then origR6Data.Motors[d] = { d.C0, d.C1 } end
				local oc0, oc1 = origR6Data.Motors[d][1], origR6Data.Motors[d][2]
				d.C0 = CFrame.new(oc0.Position * 0.5) * (oc0 - oc0.Position)
				d.C1 = CFrame.new(oc1.Position * 0.5) * (oc1 - oc1.Position)
			end
		end
		hum.HipHeight = origR6Data.HipHeight
	end

	-- 4. World Shaders (Relief & Gloss)
	nvExtra.applyWorldShaders = function(enable)
		if enable then
			Lighting.EnvironmentSpecularScale = math.clamp(state.shaderGloss / 100, 0, 1)
			Lighting.EnvironmentDiffuseScale = math.clamp(state.shaderRelief / 100, 0, 1)
		else
			Lighting.EnvironmentSpecularScale = state.ultraMode and 1.0 or ORIG_LIGHTING.EnvironmentSpecularScale
			Lighting.EnvironmentDiffuseScale = state.ultraMode and 1.0 or ORIG_LIGHTING.EnvironmentDiffuseScale
		end
	end

	-- 5. Purple Sky & Fog
	local ambSky
	nvExtra.applyPurpleAmbience = function(enable)
		if enable then
			if not ambSky or not ambSky.Parent then
				ambSky = Instance.new("Sky")
				ambSky.Name = "NullVisuals_AmbienceSky"
				ambSky.StarCount = 3500
				ambSky.Parent = Lighting
			end
			Lighting.FogColor = Color3.fromRGB(92, 34, 138)
			Lighting.FogEnd = math.min(Lighting.FogEnd, 280)
			atmosphere.Color = Color3.fromRGB(165, 85, 235)
			atmosphere.Decay = Color3.fromRGB(110, 35, 145)
			atmosphere.Haze = math.max(atmosphere.Haze, 2.2)
		else
			if ambSky then ambSky:Destroy(); ambSky = nil end
			applyAllVisuals()
		end
	end

	-- 6. Jump Phantoms
	local function spawnJumpGhost(char)
		for _, p in ipairs(char:GetChildren()) do
			if p:IsA("BasePart") and p.Transparency < 1 then
				local g = Instance.new("Part")
				g.Size = p.Size
				g.CFrame = p.CFrame
				g.Anchored = true; g.CanCollide = false; g.CanQuery = false; g.CanTouch = false; g.CastShadow = false
				g.Material = Enum.Material.ForceField
				g.Color = NV_PURPLE
				g.Transparency = 0.3
				g.Parent = extraFolder
				local tw = TweenService:Create(g, TweenInfo.new(0.7, Enum.EasingStyle.Linear), { Transparency = 1 })
				tw:Play()
				tw.Completed:Connect(function() if g then g:Destroy() end end)
			end
		end
	end

	-- 7. Jump Circle (Мягкое светящееся неоновое кольцо на земле в цвет ауры)
	local jumpRayParams = RaycastParams.new()
	jumpRayParams.FilterType = Enum.RaycastFilterType.Exclude
	local function spawnJumpCircle(pos)
		local excl = { visualFolder, extraFolder }
		if localRig.Char then table.insert(excl, localRig.Char) end
		jumpRayParams.FilterDescendantsInstances = excl

		local hit = Workspace:Raycast(pos + Vector3.new(0, 0.5, 0), Vector3.new(0, -14, 0), jumpRayParams)
		local gPos = hit and hit.Position or (pos - Vector3.new(0, 2.75, 0))
		local gNorm = (hit and hit.Normal.Magnitude > 0.1) and hit.Normal.Unit or Vector3.yAxis

		local groundCF
		if gNorm.Y > 0.95 then
			groundCF = CFrame.new(gPos + Vector3.new(0, 0.08, 0))
		else
			local ref = (math.abs(gNorm.Y) < 0.92) and Vector3.yAxis or Vector3.zAxis
			local right = gNorm:Cross(ref).Unit
			local back = right:Cross(gNorm).Unit
			groundCF = CFrame.fromMatrix(gPos + gNorm * 0.08, right, gNorm, back)
		end

		local col = FX.resolveAuraColor(os.clock())
		local ring = Instance.new("Part")
		ring.Name = "NullVisuals_JumpCircle"
		ring.Size = Vector3.new(1.4, 0.05, 1.4)
		ring.CFrame = groundCF
		ring.Anchored = true; ring.CanCollide = false; ring.CanQuery = false; ring.CanTouch = false; ring.CastShadow = false
		ring.Transparency = 1
		ring.Parent = extraFolder

		local pl = Instance.new("PointLight")
		pl.Color = col; pl.Brightness = 2.2; pl.Range = 12; pl.Parent = ring
		TweenService:Create(pl, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Brightness = 0 }):Play()

		local sGui = Instance.new("SurfaceGui")
		sGui.Face = Enum.NormalId.Top
		sGui.LightInfluence = 0
		sGui.Brightness = 2.2
		sGui.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
		sGui.CanvasSize = Vector2.new(512, 512)
		sGui.Parent = ring

		local twInfo = TweenInfo.new(0.68, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		local sizeTw = TweenInfo.new(0.68, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out)
		TweenService:Create(ring, sizeTw, { Size = Vector3.new(8.2, 0.05, 8.2) }):Play()

		local layers = {
			{ Inset = 44, Thick = 44, Trans = 0.74, Col = col },
			{ Inset = 44, Thick = 26, Trans = 0.45, Col = col },
			{ Inset = 44, Thick = 14, Trans = 0.06, Col = col:Lerp(Color3.new(1, 1, 1), 0.15) },
			{ Inset = 44, Thick = 5,  Trans = 0.18, Col = col:Lerp(Color3.new(1, 1, 1), 0.55) },
		}
		for _, cfg in ipairs(layers) do
			local f = Instance.new("Frame")
			f.Size = UDim2.new(1, -(cfg.Inset * 2), 1, -(cfg.Inset * 2))
			f.Position = UDim2.fromOffset(cfg.Inset, cfg.Inset)
			f.BackgroundTransparency = 1
			f.Parent = sGui
			addCorner(f, 999)
			local st = addStroke(f, cfg.Trans, cfg.Col, cfg.Thick)
			TweenService:Create(st, twInfo, { Transparency = 1 }):Play()
		end

		task.delay(0.72, function()
			if ring and ring.Parent then ring:Destroy() end
		end)
	end

	-- 7.5 Питомец Верити (Парящий жёлтый смайлик-компаньон с глитч-фазой)
	local verityOrb, verityEyeL, verityEyeR, veritySmileOuter, veritySmileMask, verityLight, veritySpark, verityTagLbl
	local verityPos = nil
	local verityNextGlitch = os.clock() + math.random(16, 24)
	local verityGlitchUntil = 0

	local function buildVerityPet()
		if verityOrb and verityOrb.Parent then return end
		local orb = Instance.new("Part")
		orb.Name = "NullVisuals_VerityPet"
		orb.Shape = Enum.PartType.Ball
		orb.Size = Vector3.new(1.55, 1.55, 1.55)
		orb.Material = Enum.Material.SmoothPlastic
		orb.Color = Color3.fromRGB(255, 224, 52)
		orb.Reflectance = 0
		orb.Anchored = true
		orb.CanCollide = false
		orb.CanQuery = false
		orb.CanTouch = false
		orb.CastShadow = false
		orb.Parent = extraFolder

		local pl = Instance.new("PointLight")
		pl.Color = Color3.fromRGB(255, 225, 95)
		pl.Brightness = 1.5
		pl.Range = 10
		pl.Parent = orb

		local pe = Instance.new("ParticleEmitter")
		pe.Rate = 12
		pe.Lifetime = NumberRange.new(0.8, 1.5)
		pe.Speed = NumberRange.new(0.4, 1.4)
		pe.SpreadAngle = Vector2.new(180, 180)
		pe.LightEmission = 0.85
		pe.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.14), NumberSequenceKeypoint.new(1, 0) })
		pe.Color = ColorSequence.new(Color3.fromRGB(255, 242, 130), Color3.fromRGB(250, 204, 21))
		pe.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
		pe.Parent = orb

		local sGui = Instance.new("SurfaceGui")
		sGui.Face = Enum.NormalId.Front
		sGui.LightInfluence = 0
		sGui.Brightness = 1.25
		sGui.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
		sGui.CanvasSize = Vector2.new(256, 256)
		sGui.Parent = orb

		local faceHold = Instance.new("Frame")
		faceHold.Size = UDim2.fromScale(1, 1)
		faceHold.BackgroundTransparency = 1
		faceHold.ClipsDescendants = true
		faceHold.Parent = sGui

		local eyeL = Instance.new("Frame")
		eyeL.Size = UDim2.fromOffset(26, 46)
		eyeL.Position = UDim2.fromOffset(72, 64)
		eyeL.BackgroundColor3 = Color3.fromRGB(12, 12, 14)
		eyeL.BorderSizePixel = 0
		eyeL.ZIndex = 3
		eyeL.Parent = faceHold
		addCorner(eyeL, 99)

		local eyeR = Instance.new("Frame")
		eyeR.Size = UDim2.fromOffset(26, 46)
		eyeR.Position = UDim2.fromOffset(158, 64)
		eyeR.BackgroundColor3 = Color3.fromRGB(12, 12, 14)
		eyeR.BorderSizePixel = 0
		eyeR.ZIndex = 3
		eyeR.Parent = faceHold
		addCorner(eyeR, 99)

		local smileWrap = Instance.new("Frame")
		smileWrap.Size = UDim2.fromOffset(150, 88)
		smileWrap.Position = UDim2.fromOffset(53, 118)
		smileWrap.BackgroundTransparency = 1
		smileWrap.ClipsDescendants = true
		smileWrap.Parent = faceHold

		local sOuter = Instance.new("Frame")
		sOuter.Size = UDim2.fromOffset(136, 112)
		sOuter.Position = UDim2.fromOffset(7, -34)
		sOuter.BackgroundColor3 = Color3.fromRGB(12, 12, 14)
		sOuter.BorderSizePixel = 0
		sOuter.ZIndex = 2
		sOuter.Parent = smileWrap
		addCorner(sOuter, 99)

		local sMask = Instance.new("Frame")
		sMask.Size = UDim2.fromOffset(134, 108)
		sMask.Position = UDim2.fromOffset(8, -48)
		sMask.BackgroundColor3 = Color3.fromRGB(255, 224, 52)
		sMask.BorderSizePixel = 0
		sMask.ZIndex = 3
		sMask.Parent = smileWrap
		addCorner(sMask, 99)

		local bb = Instance.new("BillboardGui")
		bb.Size = UDim2.fromOffset(100, 22)
		bb.StudsOffset = Vector3.new(0, 1.25, 0)
		bb.AlwaysOnTop = false
		bb.Parent = orb

		local tagLbl = Instance.new("TextLabel")
		tagLbl.Size = UDim2.fromScale(1, 1)
		tagLbl.BackgroundTransparency = 1
		tagLbl.Font = Enum.Font.GothamBold
		tagLbl.TextSize = 12
		tagLbl.TextColor3 = Color3.fromRGB(255, 232, 110)
		tagLbl.TextStrokeTransparency = 0.25
		tagLbl.TextStrokeColor3 = Color3.new(0, 0, 0)
		tagLbl.Text = "Verity"
		tagLbl.Parent = bb

		verityOrb = orb
		verityEyeL = eyeL
		verityEyeR = eyeR
		veritySmileOuter = sOuter
		veritySmileMask = sMask
		verityLight = pl
		veritySpark = pe
		verityTagLbl = tagLbl
		verityPos = nil
	end

	local function destroyVerityPet()
		if verityOrb then verityOrb:Destroy(); verityOrb = nil end
		verityEyeL, verityEyeR, veritySmileOuter, veritySmileMask = nil, nil, nil, nil
		verityLight, veritySpark, verityTagLbl = nil, nil, nil
		verityPos = nil
	end

	nvExtra.setVerityPet = function(enable)
		if enable then
			buildVerityPet()
		else
			destroyVerityPet()
		end
	end
	if state.verityPet then buildVerityPet() end

	-- 8. DamageNumbers + HitParticles + KillBurst + HitSound + HitFlash + StreamMode
	local activeHitParticles = {}
	local activeDmgLabels = {}
	local SoundService = game:GetService("SoundService")
	local StarterGui = game:GetService("StarterGui")

	local HIT_SOUND_PACKS = {
		bell    = { Hit = "rbxassetid://9126073001", Kill = "rbxassetid://9125485591", Vol = 0.85 },
		bullet  = { Hit = "rbxassetid://9117399569", Kill = "rbxassetid://9118173988", Vol = 0.85 },
		wood    = { Hit = "rbxassetid://9120888980", Kill = "rbxassetid://9113225986", Vol = 0.90 },
		moan    = { Hit = "rbxassetid://9119446673", Kill = "rbxassetid://9114399356", Vol = 0.90 },
		crystal = { Hit = "rbxassetid://9125530803", Kill = "rbxassetid://9114590297", Vol = 0.85 },
		metal   = { Hit = "rbxassetid://9125672726", Kill = "rbxassetid://9125675123", Vol = 0.85 },
	}

	local function playPackSound(kind, overridePreset)
		if not overridePreset and not state.hitSound then return end
		local key = overridePreset or state.hitSoundPreset or "bell"
		local pack = HIT_SOUND_PACKS[key] or HIT_SOUND_PACKS.bell
		local id = (kind == "Kill") and pack.Kill or pack.Hit
		pcall(function()
			local s = Instance.new("Sound")
			s.SoundId = id
			s.Volume = pack.Vol or 0.85
			s.Parent = SoundService
			s:Play()
			s.Ended:Connect(function() s:Destroy() end)
			task.delay(3.0, function() if s and s.Parent then s:Destroy() end end)
		end)
	end
	nvExtra.playHitSoundPreview = function(presetKey)
		playPackSound("Hit", presetKey)
	end

	local function spawnDamageNumber(pos, dmg)
		local p = makeVolumePart("NullVisuals_Dmg", Vector3.new(0.2, 0.2, 0.2), extraFolder)
		p.CFrame = CFrame.new(pos + Vector3.new((math.random() - 0.5) * 1.4, 2.4, (math.random() - 0.5) * 1.4))
		local bb = Instance.new("BillboardGui")
		bb.Size = UDim2.fromOffset(105, 36); bb.AlwaysOnTop = true; bb.Parent = p
		local lbl = Instance.new("TextLabel")
		lbl.Size = UDim2.fromScale(1, 1); lbl.BackgroundTransparency = 1
		lbl.Font = Enum.Font.GothamBlack; lbl.TextSize = 18
		lbl.TextColor3 = NV_PINK; lbl.TextStrokeTransparency = 0.15; lbl.TextStrokeColor3 = Color3.new(0, 0, 0)
		lbl.Text = string.format("-%d ♥", math.max(1, math.floor(dmg + 0.5)))
		lbl.Parent = bb
		table.insert(activeDmgLabels, {
			Part = p, Label = lbl, StartPos = p.Position,
			Vel = Vector3.new((math.random() - 0.5) * 2.4, 4.4, (math.random() - 0.5) * 2.4),
			Age = 0, Life = 0.85,
		})
	end

	local HIT_GLYPHS = {
		stars = "★",
		hearts = "♥",
		cross = "✦",
		bolts = "⚡",
		skulls = "☠",
		sparks = "❖",
	}

	local function spawnHitParticles(pos, count, sizeMult)
		local glyph = HIT_GLYPHS[state.hitParticleStyle] or "★"
		local sz = (state.hitParticleSize or 1.5) * (sizeMult or 1.0)
		local px = math.clamp(math.floor(42 * sz), 22, 130)
		local txtSz = math.clamp(math.floor(34 * sz), 16, 96)
		local auraCol = FX.resolveAuraColor(os.clock())
		for i = 1, (count or 12) do
			local p = makeVolumePart("NullVisuals_HitP", Vector3.new(0.2, 0.2, 0.2), extraFolder)
			p.CFrame = CFrame.new(pos)
			local bb = Instance.new("BillboardGui")
			bb.Size = UDim2.fromOffset(px, px); bb.AlwaysOnTop = true; bb.Parent = p
			local lbl = Instance.new("TextLabel")
			lbl.Size = UDim2.fromScale(1, 1); lbl.BackgroundTransparency = 1
			lbl.Font = Enum.Font.GothamBlack; lbl.TextSize = txtSz
			lbl.TextColor3 = (i % 3 == 0) and auraCol or ((i % 2 == 0) and NV_PINK or NV_PURPLE)
			lbl.TextStrokeTransparency = 0.1; lbl.TextStrokeColor3 = Color3.new(0, 0, 0)
			lbl.Text = glyph; lbl.Parent = bb
			table.insert(activeHitParticles, {
				Part = p, Label = lbl, Pos = pos,
				Vel = Vector3.new((math.random() - 0.5) * 16, math.random(6, 15), (math.random() - 0.5) * 16),
				Age = 0, Life = 0.72,
			})
		end
	end

	local function spawnKillBurst(pos)
		spawnHitParticles(pos, 26, 1.35)
		local auraCol = FX.resolveAuraColor(os.clock())
		local ring = Instance.new("Part")
		ring.Size = Vector3.new(1.6, 0.05, 1.6)
		ring.CFrame = CFrame.new(pos)
		ring.Anchored = true; ring.CanCollide = false; ring.CanQuery = false; ring.CanTouch = false; ring.CastShadow = false
		ring.Transparency = 1; ring.Parent = extraFolder
		local pl = Instance.new("PointLight")
		pl.Color = auraCol; pl.Brightness = 4.5; pl.Range = 20; pl.Parent = ring
		TweenService:Create(pl, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Brightness = 0 }):Play()
		local sGui = Instance.new("SurfaceGui"); sGui.Face = Enum.NormalId.Top; sGui.LightInfluence = 0; sGui.Brightness = 2.5
		sGui.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize; sGui.CanvasSize = Vector2.new(256, 256); sGui.Parent = ring
		local frm = Instance.new("Frame"); frm.Size = UDim2.new(1, -24, 1, -24); frm.Position = UDim2.fromOffset(12, 12); frm.BackgroundTransparency = 1; frm.Parent = sGui
		addCorner(frm, 999)
		local st = addStroke(frm, 0.05, NV_PINK, 16)
		TweenService:Create(ring, TweenInfo.new(0.55, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), { Size = Vector3.new(12, 0.05, 12) }):Play()
		TweenService:Create(st, TweenInfo.new(0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1 }):Play()

		local beam = Instance.new("Part")
		beam.Shape = Enum.PartType.Cylinder
		beam.Material = Enum.Material.Neon
		beam.Color = auraCol
		beam.Size = Vector3.new(18, 1.4, 1.4)
		beam.CFrame = CFrame.new(pos + Vector3.new(0, 7, 0)) * CFrame.Angles(0, 0, math.pi * 0.5)
		beam.Anchored = true; beam.CanCollide = false; beam.CanQuery = false; beam.CanTouch = false; beam.CastShadow = false
		beam.Transparency = 0.25; beam.Parent = extraFolder
		TweenService:Create(beam, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			Size = Vector3.new(24, 3.6, 3.6), Transparency = 1,
		}):Play()
		task.delay(0.65, function()
			if ring and ring.Parent then ring:Destroy() end
			if beam and beam.Parent then beam:Destroy() end
		end)
	end

	local function flashHitColor(char)
		local hl = Instance.new("Highlight")
		hl.DepthMode = Enum.HighlightDepthMode.Occluded
		hl.FillColor = NV_MAGENTA; hl.OutlineColor = NV_PINK
		hl.FillTransparency = 0.12; hl.OutlineTransparency = 0
		hl.Adornee = char; hl.Parent = extraFolder
		local tw = TweenService:Create(hl, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			FillTransparency = 1, OutlineTransparency = 1,
		})
		tw:Play()
		tw.Completed:Connect(function() if hl then hl:Destroy() end end)
	end

	local hookedHums = setmetatable({}, { __mode = "k" })
	local function getModelRoot(mdl)
		return mdl:FindFirstChild("HumanoidRootPart") or mdl.PrimaryPart or mdl:FindFirstChild("Torso") or mdl:FindFirstChild("UpperTorso")
	end

	local function hookHumanoidModel(mdl)
		if not mdl or not mdl:IsA("Model") or mdl:IsDescendantOf(visualFolder) then return end
		if player.Character and mdl == player.Character then return end
		local hum = mdl:FindFirstChildOfClass("Humanoid")
		if not hum or hookedHums[hum] then return end
		hookedHums[hum] = true
		local initRoot = getModelRoot(mdl)
		local lastPos = initRoot and initRoot.Position or Vector3.zero
		local lastHp = hum.Health
		local killedFired = (lastHp <= 0)

		local function triggerKill()
			if killedFired then return end
			killedFired = true
			local r = getModelRoot(mdl)
			local pos = (r and r.Position) or lastPos
			local myRoot = localRig.Root
			if myRoot and myRoot.Parent and (myRoot.Position - pos).Magnitude > 190 then return end
			if state.killFx then spawnKillBurst(pos) end
			playPackSound("Kill")
		end

		hum.HealthChanged:Connect(function(newHp)
			if player.Character and mdl == player.Character then return end
			local root = getModelRoot(mdl)
			if root then lastPos = root.Position end
			local diff = lastHp - newHp
			lastHp = newHp
			if newHp > 1 then killedFired = false end
			if diff <= 0.1 then return end
			local pos = (root and root.Position) or lastPos
			local myRoot = localRig.Root
			if myRoot and myRoot.Parent and (myRoot.Position - pos).Magnitude > 170 then return end
			if state.hitFlash then flashHitColor(mdl) end
			if state.dmgNumbers then spawnDamageNumber(pos, diff) end
			if state.hitParticles then spawnHitParticles(pos, 12) end
			if newHp <= 0.05 then
				triggerKill()
			else
				playPackSound("Hit")
			end
		end)
		hum.Died:Connect(function()
			if player.Character and mdl == player.Character then return end
			triggerKill()
		end)
	end

	local function hookPlayerEffects(other)
		if other == player then return end
		if other.Character then task.spawn(function() hookHumanoidModel(other.Character) end) end
		other.CharacterAdded:Connect(function(ch)
			ch:WaitForChild("Humanoid", 5)
			hookHumanoidModel(ch)
		end)
	end
	for _, p in ipairs(Players:GetPlayers()) do hookPlayerEffects(p) end
	Players.PlayerAdded:Connect(hookPlayerEffects)

	local origHumDisplay = setmetatable({}, { __mode = "k" })
	local origGuiTexts = setmetatable({}, { __mode = "k" })
	local function escapePat(s)
		return (s:gsub("([%^%$%(%)%%%.%[%]%*%+%-%?])", "%%%1"))
	end
	local function applyStreamToHum(hum, enable)
		if not hum or not hum:IsA("Humanoid") then return end
		if enable then
			if origHumDisplay[hum] == nil then origHumDisplay[hum] = hum.DisplayDistanceType end
			hum.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
		elseif origHumDisplay[hum] ~= nil then
			hum.DisplayDistanceType = origHumDisplay[hum]
		end
	end
	local function applyStreamToGuiObj(obj, enable)
		if not obj or obj:IsDescendantOf(screenGui) then return end
		if not (obj:IsA("TextLabel") or obj:IsA("TextButton")) then return end
		if enable then
			local txt = obj.Text
			if type(txt) ~= "string" or txt == "" then return end
			local hasName = txt:find(player.Name, 1, true) ~= nil
			local hasDisp = (player.DisplayName ~= "") and (txt:find(player.DisplayName, 1, true) ~= nil)
			if hasName or hasDisp then
				if origGuiTexts[obj] == nil then origGuiTexts[obj] = txt end
				local masked = txt
				if hasDisp then masked = masked:gsub(escapePat(player.DisplayName), "Hidden") end
				if hasName then masked = masked:gsub(escapePat(player.Name), "Hidden") end
				obj.Text = masked
			end
		elseif origGuiTexts[obj] ~= nil then
			obj.Text = origGuiTexts[obj]
		end
	end

	nvExtra.applyStreamMode = function(enable)
		pcall(function() StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, not enable) end)
		for _, inst in ipairs(Workspace:GetDescendants()) do
			if inst:IsA("Humanoid") then applyStreamToHum(inst, enable) end
		end
		for _, inst in ipairs(playerGui:GetDescendants()) do
			applyStreamToGuiObj(inst, enable)
		end
		if not enable then
			table.clear(origHumDisplay)
			table.clear(origGuiTexts)
		end
		refreshTabListRows()
	end

	playerGui.DescendantAdded:Connect(function(obj)
		if state.streamMode then
			task.defer(applyStreamToGuiObj, obj, true)
		end
	end)

	-- Скан NPC / Dummies (TSB Workspace.Live и другие плейсы)
	for _, d in ipairs(Workspace:GetDescendants()) do
		if d:IsA("Humanoid") and d.Parent and d.Parent:IsA("Model") then
			hookHumanoidModel(d.Parent)
		end
	end
	Workspace.DescendantAdded:Connect(function(obj)
		if obj:IsA("Humanoid") and obj.Parent and obj.Parent:IsA("Model") then
			task.defer(function()
				hookHumanoidModel(obj.Parent)
				if state.streamMode then applyStreamToHum(obj, true) end
			end)
		end
	end)

	-- Local player hooks
	local lastJumpFxTick = 0
	local function bindLocalExtra(char)
		local hum = char:WaitForChild("Humanoid", 5)
		if not hum then return end
		local function onLocalJump()
			local now = os.clock()
			if now - lastJumpFxTick < 0.22 then return end
			lastJumpFxTick = now
			local root = localRig.Root or char:FindFirstChild("HumanoidRootPart")
			if state.jumpGhosts then spawnJumpGhost(char) end
			if state.jumpCircle and root then spawnJumpCircle(root.Position) end
		end
		hum.Jumping:Connect(function(active)
			if active then onLocalJump() end
		end)
		hum.StateChanged:Connect(function(_, newState)
			if newState == Enum.HumanoidStateType.Jumping then onLocalJump() end
		end)
		char.ChildAdded:Connect(function(ch)
			if (tonumber(state.catalogHairId) or 0) > 0 and ch:IsA("Accessory") and not ch.Name:match("^NullCosm_") then
				task.defer(NV.Cosm.syncNativeHairVisibility, char)
			end
		end)
		if state.miniChar then task.defer(function() nvExtra.applyMiniChar(true); rebuildCosmetics() end) end
		if nvExtra.applySkinExtras then
			task.defer(nvExtra.applySkinExtras, char)
			task.delay(0.45, function()
				if char and char.Parent and nvExtra.applySkinExtras then
					nvExtra.applySkinExtras(char)
				end
			end)
		end
		task.delay(0.25, function()
			applyAllVisuals()
			if FX.enforceLockedLighting then FX.enforceLockedLighting() end
		end)
	end
	if player.Character then task.spawn(bindLocalExtra, player.Character) end
	nvExtra.onCharAdded = bindLocalExtra

	-- 9. Target Ring (Игроки + ближайшие NPC/Dummy)
	local targetMarkers = {}
	for i = 1, 4 do
		local mp = makeVolumePart("NullVisuals_TargM_" .. i, Vector3.new(0.28, 0.28, 0.28), extraFolder)
		mp.Material = Enum.Material.Neon
		mp.Color = (i % 2 == 0) and NV_PINK or NV_PURPLE
		mp.Shape = Enum.PartType.Ball
		mp.Transparency = 1
		table.insert(targetMarkers, mp)
	end
	local targetScanTimer = 0
	local cachedTargetRoot = nil

	-- 10. Projectile Trails (С учётом задержки старта скорости в TSB)
	Workspace.DescendantAdded:Connect(function(obj)
		if not state.projTrails then return end
		if not obj:IsA("BasePart") or obj:IsDescendantOf(visualFolder) then return end
		task.delay(0.03, function()
			if not obj or not obj.Parent or obj.Anchored then return end
			if obj.AssemblyLinearVelocity.Magnitude < 18 then return end
			local mdl = obj:FindFirstAncestorOfClass("Model")
			if mdl and mdl == player.Character then return end
			local a0 = Instance.new("Attachment"); a0.Position = Vector3.new(0, 0.15, 0); a0.Parent = obj
			local a1 = Instance.new("Attachment"); a1.Position = Vector3.new(0, -0.15, 0); a1.Parent = obj
			local tr = Instance.new("Trail")
			tr.Attachment0 = a0; tr.Attachment1 = a1; tr.LightEmission = 0.9; tr.Lifetime = 0.42
			tr.Color = ColorSequence.new(NV_PURPLE, NV_PINK)
			tr.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(1, 1) })
			tr.Parent = obj
		end)
	end)

	-- 11. Input hooks
	UserInputService.InputBegan:Connect(function(input, gp)
		if input.KeyCode == Enum.KeyCode.Tab then
			tabKeyHeld = true
			refreshTabListRows()
			setTabListVisible(true)
		end
		if gp then return end
		if input.KeyCode == Enum.KeyCode.W then setKeyCapState("W", true)
		elseif input.KeyCode == Enum.KeyCode.A then setKeyCapState("A", true)
		elseif input.KeyCode == Enum.KeyCode.S then setKeyCapState("S", true)
		elseif input.KeyCode == Enum.KeyCode.D then setKeyCapState("D", true)
		elseif input.KeyCode == Enum.KeyCode.Space then setKeyCapState("SPACE", true)
		elseif input.UserInputType == Enum.UserInputType.MouseButton1 then setKeyCapState("LMB", true)
		elseif input.UserInputType == Enum.UserInputType.MouseButton2 then setKeyCapState("RMB", true) end
	end)

	UserInputService.InputEnded:Connect(function(input)
		if input.KeyCode == Enum.KeyCode.Tab then
			tabKeyHeld = false
			if not state.smoothTab then setTabListVisible(false) end
		end
		if input.KeyCode == Enum.KeyCode.W then setKeyCapState("W", false)
		elseif input.KeyCode == Enum.KeyCode.A then setKeyCapState("A", false)
		elseif input.KeyCode == Enum.KeyCode.S then setKeyCapState("S", false)
		elseif input.KeyCode == Enum.KeyCode.D then setKeyCapState("D", false)
		elseif input.KeyCode == Enum.KeyCode.Space then setKeyCapState("SPACE", false)
		elseif input.UserInputType == Enum.UserInputType.MouseButton1 then setKeyCapState("LMB", false)
		elseif input.UserInputType == Enum.UserInputType.MouseButton2 then setKeyCapState("RMB", false) end
	end)

	nvExtra.resetAll = function()
		keyHud.Visible = false
		setTabListVisible(false)
		nvExtra.applyMiniChar(false)
		nvExtra.applyWorldShaders(false)
		nvExtra.applyPurpleAmbience(false)
		nvExtra.applyStreamMode(false)
		destroyVerityPet()
		if nvExtra.stopEmotes then nvExtra.stopEmotes() end
	end

	-- 12. Шаг обновления (вызывается из единого RenderStepped)
	nvExtra.Step = function(safeDt, tNow, cam, rig)
		local wantTab = state.smoothTab or tabKeyHeld
		if wantTab ~= tabShown then
			if wantTab then refreshTabListRows() end
			setTabListVisible(wantTab)
		end
		if tabShown then
			tabRefreshTimer += safeDt
			if tabRefreshTimer >= 0.8 then
				tabRefreshTimer = 0
				refreshTabListRows()
			end
		end

		local myRoot = (rig.Root and rig.Root.Parent) and rig.Root or nil
		if state.verityPet then
			if not verityOrb or not verityOrb.Parent then buildVerityPet() end
			if verityOrb and myRoot then
				local bob = math.sin(tNow * 2.6) * 0.35
				local targetPos = (myRoot.CFrame * CFrame.new(2.3, 1.85 + bob, 0.35)).Position
				if not verityPos then verityPos = targetPos end
				verityPos = verityPos:Lerp(targetPos, 1 - math.exp(-7 * safeDt))

				local nowClk = os.clock()
				if nowClk >= verityNextGlitch then
					verityGlitchUntil = nowClk + 1.45
					verityNextGlitch = nowClk + math.random(17, 25)
				end
				local inGlitch = (nowClk < verityGlitchUntil)
				local drawPos = verityPos
				if inGlitch then
					drawPos += Vector3.new((math.random() - 0.5) * 0.14, (math.random() - 0.5) * 0.14, (math.random() - 0.5) * 0.14)
					if verityEyeL then verityEyeL.BackgroundColor3 = Color3.fromRGB(239, 68, 68) end
					if verityEyeR then verityEyeR.BackgroundColor3 = Color3.fromRGB(239, 68, 68) end
					if veritySmileOuter then veritySmileOuter.BackgroundColor3 = Color3.fromRGB(185, 28, 28) end
					if verityTagLbl then verityTagLbl.Text = "I see you..."; verityTagLbl.TextColor3 = Color3.fromRGB(248, 113, 113) end
					if verityLight then verityLight.Color = Color3.fromRGB(239, 68, 68) end
				else
					if verityEyeL then verityEyeL.BackgroundColor3 = Color3.fromRGB(12, 12, 14) end
					if verityEyeR then verityEyeR.BackgroundColor3 = Color3.fromRGB(12, 12, 14) end
					if veritySmileOuter then veritySmileOuter.BackgroundColor3 = Color3.fromRGB(12, 12, 14) end
					if verityTagLbl then verityTagLbl.Text = "Verity"; verityTagLbl.TextColor3 = Color3.fromRGB(255, 232, 110) end
					if verityLight then verityLight.Color = Color3.fromRGB(255, 225, 95) end
				end

				local headPos = myRoot.Position + Vector3.new(0, 1.4, 0)
				local lookAtTarget = (cam and headPos:Lerp(cam.CFrame.Position, 0.7)) or headPos
				if (lookAtTarget - drawPos).Magnitude > 0.05 then
					verityOrb.CFrame = CFrame.lookAt(drawPos, lookAtTarget) * CFrame.Angles(0, 0, math.sin(tNow * 1.8) * math.rad(4))
				else
					verityOrb.CFrame = CFrame.new(drawPos)
				end
			end
		elseif verityOrb then
			destroyVerityPet()
		end

		if state.targetRing and myRoot then
			targetScanTimer += safeDt
			if targetScanTimer >= 0.15 or (cachedTargetRoot and not cachedTargetRoot.Parent) then
				targetScanTimer = 0
				cachedTargetRoot = nil
				local bestDist = 80
				for _, p in ipairs(Players:GetPlayers()) do
					if p ~= player and p.Character then
						local h = p.Character:FindFirstChildOfClass("Humanoid")
						local r = getModelRoot(p.Character)
						if h and h.Health > 0 and r then
							local d = (r.Position - myRoot.Position).Magnitude
							if d < bestDist then bestDist = d; cachedTargetRoot = r end
						end
					end
				end
				if not cachedTargetRoot then
					local liveFolder = Workspace:FindFirstChild("Live") or Workspace
					for _, ch in ipairs(liveFolder:GetChildren()) do
						if ch:IsA("Model") and ch ~= player.Character and not ch:IsDescendantOf(visualFolder) then
							local h = ch:FindFirstChildOfClass("Humanoid")
							local r = getModelRoot(ch)
							if h and h.Health > 0 and r then
								local d = (r.Position - myRoot.Position).Magnitude
								if d < bestDist then bestDist = d; cachedTargetRoot = r end
							end
						end
					end
				end
			end
			if cachedTargetRoot then
				local yOsc = math.sin(tNow * (math.pi * 2 / 1.2)) * 2.2
				for i, mp in ipairs(targetMarkers) do
					local ang = tNow * 4.2 + (i * math.pi / 2)
					mp.Transparency = 0.1
					mp.CFrame = CFrame.new(cachedTargetRoot.Position + Vector3.new(math.cos(ang) * 2.2, yOsc, math.sin(ang) * 2.2))
				end
			else
				for _, mp in ipairs(targetMarkers) do mp.Transparency = 1 end
			end
		elseif cachedTargetRoot then
			cachedTargetRoot = nil
			for _, mp in ipairs(targetMarkers) do mp.Transparency = 1 end
		end

		for i = #activeDmgLabels, 1, -1 do
			local d = activeDmgLabels[i]
			d.Age += safeDt
			local alpha = d.Age / d.Life
			if alpha >= 1 or not d.Part or not d.Part.Parent then
				if d.Part then d.Part:Destroy() end
				table.remove(activeDmgLabels, i)
			else
				local ease = 1 - (1 - alpha) * (1 - alpha)
				d.Part.CFrame = CFrame.new(d.StartPos + d.Vel * ease)
				d.Label.TextTransparency = alpha
				d.Label.TextStrokeTransparency = 0.15 + alpha * 0.85
			end
		end

		for i = #activeHitParticles, 1, -1 do
			local pt = activeHitParticles[i]
			pt.Age += safeDt
			local alpha = pt.Age / pt.Life
			if alpha >= 1 or not pt.Part or not pt.Part.Parent then
				if pt.Part then pt.Part:Destroy() end
				table.remove(activeHitParticles, i)
			else
				pt.Vel += Vector3.new(0, -24 * safeDt, 0)
				pt.Pos += pt.Vel * safeDt
				pt.Part.CFrame = CFrame.new(pt.Pos)
				pt.Label.TextTransparency = alpha
				pt.Label.TextStrokeTransparency = 0.1 + alpha * 0.9
			end
		end
	end
end

-- ==========================================
-- 7. DELTA-STYLE VISUAL, VIEWMODEL & HUD EXTENSIONS
-- ==========================================
do
	local U = NV.UI
	local UI = U.Colors
	local FX = NV.FX
	local C = NV.Cosm
	local E = NV.ESP
	local GuiService = game:GetService("GuiService")
	local screenGui = U.ScreenGui
	local visualFolder = FX.visualFolder
	local makeVolumePart = FX.makeVolumePart
	local addCorner, addStroke, addBounce, makeDraggable = U.addCorner, U.addStroke, U.addBounce, U.makeDraggable

	local Binds = NV.Binds
	local DELTA_PURPLE = Color3.fromRGB(168, 85, 247)
	local DELTA_PINK = Color3.fromRGB(236, 72, 153)
	local isRU = (state.lang ~= "EN")

	local DEFAULTS_EXT = {
		hudHotkeys = true,
		toastEnabled = true,
		bindMenuKey = Enum.KeyCode.M,
		bindInspectKey = Enum.KeyCode.F,
		bindFpKey = Enum.KeyCode.G,
		bindEspKey = false,
		bindPointersKey = Enum.KeyCode.R,
		bindAspectKey = Enum.KeyCode.Z,
		bindFullBrightKey = Enum.KeyCode.B,
		fpViewmodel = false,
		csGloves = "default",
		csArmsModel = "clock_gloves",
		espPointers = false,
		shaderHands = false,
		vmOffsetX = 0.0,
		vmOffsetY = 0.0,
		vmOffsetZ = 0.0,
		vmScale = 1.0,
		aspectRatio = "16:9",
		fullBright = false,
		removals = false,
	}
	for k, v in pairs(DEFAULTS_EXT) do
		if state[k] == nil then state[k] = v end
	end

	local deltaFolder = Instance.new("Folder")
	deltaFolder.Name = "NullVisuals_DeltaModules"
	deltaFolder.Parent = visualFolder

	-- A. Toast Notifications
	local toastHolder = Instance.new("Frame")
	toastHolder.Name = "NullVisuals_Toasts"
	toastHolder.AnchorPoint = Vector2.new(1, 1)
	toastHolder.Size = UDim2.fromOffset(250, 220)
	toastHolder.Position = UDim2.new(1, -16, 1, -16)
	toastHolder.BackgroundTransparency = 1
	toastHolder.ZIndex = 40
	toastHolder.Parent = screenGui

	local toastLayout = Instance.new("UIListLayout")
	toastLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
	toastLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
	toastLayout.Padding = UDim.new(0, 6)
	toastLayout.Parent = toastHolder

	local function notifyToast(titleText, isOn)
		if not state.toastEnabled then return end
		local card = Instance.new("Frame")
		card.Size = UDim2.fromOffset(236, 38)
		card.BackgroundColor3 = UI.ShellBg
		card.BackgroundTransparency = 0.08
		card.BorderSizePixel = 0
		card.ClipsDescendants = true
		card.Parent = toastHolder
		addCorner(card, 10)
		local accent = isOn and DELTA_PURPLE or Color3.fromRGB(100, 116, 139)
		addStroke(card, 0.25, accent, 1.2)

		local dot = Instance.new("Frame")
		dot.Size = UDim2.fromOffset(8, 8)
		dot.Position = UDim2.fromOffset(10, 14)
		dot.BackgroundColor3 = isOn and Color3.fromRGB(52, 211, 153) or Color3.fromRGB(244, 63, 94)
		dot.BorderSizePixel = 0
		dot.Parent = card
		addCorner(dot, 99)

		local lbl = Instance.new("TextLabel")
		lbl.Size = UDim2.new(1, -68, 0, 34)
		lbl.Position = UDim2.fromOffset(24, 0)
		lbl.BackgroundTransparency = 1
		lbl.TextXAlignment = Enum.TextXAlignment.Left
		lbl.Font = Enum.Font.GothamBold
		lbl.TextSize = 11
		lbl.TextColor3 = UI.Text
		lbl.TextTruncate = Enum.TextTruncate.AtEnd
		lbl.Text = titleText
		lbl.Parent = card

		local statusLbl = Instance.new("TextLabel")
		statusLbl.Size = UDim2.fromOffset(38, 34)
		statusLbl.Position = UDim2.new(1, -44, 0, 0)
		statusLbl.BackgroundTransparency = 1
		statusLbl.TextXAlignment = Enum.TextXAlignment.Right
		statusLbl.Font = Enum.Font.Code
		statusLbl.TextSize = 10
		statusLbl.TextColor3 = isOn and Color3.fromRGB(52, 211, 153) or Color3.fromRGB(244, 63, 94)
		statusLbl.Text = isOn and "ON" or "OFF"
		statusLbl.Parent = card

		local bar = Instance.new("Frame")
		bar.Size = UDim2.new(1, 0, 0, 2)
		bar.Position = UDim2.new(0, 0, 1, -2)
		bar.BackgroundColor3 = accent
		bar.BorderSizePixel = 0
		bar.Parent = card

		local sc = Instance.new("UIScale"); sc.Scale = 0.88; sc.Parent = card
		TweenService:Create(sc, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play()
		local barTw = TweenService:Create(bar, TweenInfo.new(2.0, Enum.EasingStyle.Linear), { Size = UDim2.new(0, 0, 0, 2) })
		barTw:Play()
		barTw.Completed:Connect(function()
			if card and card.Parent then
				local outTw = TweenService:Create(sc, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Scale = 0.85 })
				outTw:Play()
				outTw.Completed:Connect(function() if card then card:Destroy() end end)
			end
		end)
	end

	-- B. Виджет активных биндов (Hot-keys HUD)
	local hkPanel = Instance.new("Frame")
	hkPanel.Name = "NullVisuals_Hotkeys"
	hkPanel.Size = UDim2.fromOffset(182, 0)
	hkPanel.AutomaticSize = Enum.AutomaticSize.Y
	hkPanel.Position = UDim2.new(0, 16, 0.5, -60)
	hkPanel.BackgroundColor3 = UI.ShellBg
	hkPanel.BackgroundTransparency = 0.14
	hkPanel.BorderSizePixel = 0
	hkPanel.Visible = false
	hkPanel.ZIndex = 22
	hkPanel.Parent = screenGui
	addCorner(hkPanel, 11)
	addStroke(hkPanel, 0.28, DELTA_PURPLE, 1.2)
	makeDraggable(hkPanel, hkPanel)

	local hkPad = Instance.new("UIPadding")
	hkPad.PaddingTop = UDim.new(0, 7); hkPad.PaddingBottom = UDim.new(0, 7)
	hkPad.PaddingLeft = UDim.new(0, 9); hkPad.PaddingRight = UDim.new(0, 9)
	hkPad.Parent = hkPanel

	local hkLayout = Instance.new("UIListLayout")
	hkLayout.Padding = UDim.new(0, 4)
	hkLayout.SortOrder = Enum.SortOrder.LayoutOrder
	hkLayout.Parent = hkPanel

	local hkHeader = Instance.new("TextLabel")
	hkHeader.Size = UDim2.new(1, 0, 0, 15)
	hkHeader.BackgroundTransparency = 1
	hkHeader.TextXAlignment = Enum.TextXAlignment.Left
	hkHeader.Font = Enum.Font.GothamBold
	hkHeader.TextSize = 10
	hkHeader.TextColor3 = DELTA_PURPLE
	hkHeader.Text = "HOT-KEYS"
	hkHeader.LayoutOrder = 0
	hkHeader.Parent = hkPanel

	local hkRows = {}
	local function syncHotkeysHud()
		if not state.hudHotkeys then
			hkPanel.Visible = false
			return
		end
		local activeList = {}
		for _, def in ipairs(Binds.Features) do
			local b = Binds.Get(def.Id)
			if b then
				local show = false
				local dispName = (state.lang == "EN") and (def.NameEn or def.Id) or (def.NameRu or def.Id)
				if def.Id == "menu" then
					show = true
					dispName = "Menu"
				elseif def.Id == "macro" then
					show = (state.macroEnabled == true)
					dispName = "Macro"
				elseif def.Id == "aspect" then
					show = (state.aspectRatio ~= "16:9")
					dispName = "Aspect " .. tostring(state.aspectRatio)
				elseif def.IsOnFn and def.IsOnFn() then
					show = true
				end
				if show then
					table.insert(activeList, { Name = dispName, Key = Binds.Format(b) })
				end
			end
		end

		hkPanel.Visible = (#activeList > 0)
		for i, item in ipairs(activeList) do
			local row = hkRows[i]
			if not row then
				local f = Instance.new("Frame")
				f.Size = UDim2.new(1, 0, 0, 20)
				f.BackgroundColor3 = UI.CardBg
				f.BackgroundTransparency = 0.42
				f.BorderSizePixel = 0
				f.LayoutOrder = i
				f.Parent = hkPanel
				addCorner(f, 6)

				local nLbl = Instance.new("TextLabel")
				nLbl.Size = UDim2.new(1, -54, 1, 0)
				nLbl.Position = UDim2.fromOffset(7, 0)
				nLbl.BackgroundTransparency = 1
				nLbl.TextXAlignment = Enum.TextXAlignment.Left
				nLbl.Font = Enum.Font.GothamMedium
				nLbl.TextSize = 10
				nLbl.TextColor3 = UI.Text
				nLbl.TextTruncate = Enum.TextTruncate.AtEnd
				nLbl.Parent = f

				local kLbl = Instance.new("TextLabel")
				kLbl.Size = UDim2.fromOffset(44, 14)
				kLbl.Position = UDim2.new(1, -48, 0.5, -7)
				kLbl.BackgroundColor3 = UI.SubCardBg
				kLbl.Font = Enum.Font.Code
				kLbl.TextSize = 9
				kLbl.TextColor3 = DELTA_PURPLE
				kLbl.BorderSizePixel = 0
				kLbl.Parent = f
				addCorner(kLbl, 4)

				row = { Frame = f, NameLbl = nLbl, KeyLbl = kLbl }
				hkRows[i] = row
			end
			row.Frame.Visible = true
			row.NameLbl.Text = item.Name
			row.KeyLbl.Text = "[" .. item.Key .. "]"
		end
		for i = #activeList + 1, #hkRows do
			hkRows[i].Frame.Visible = false
		end
	end

	-- C. Pointers (Стрелки-радар вокруг прицела)
	local pointerGui = Instance.new("Frame")
	pointerGui.Name = "NullVisuals_Pointers"
	pointerGui.Size = UDim2.fromScale(1, 1)
	pointerGui.BackgroundTransparency = 1
	pointerGui.ZIndex = 18
	pointerGui.Parent = screenGui

	local pointerPool = {}
	local function getPointerArrow(idx)
		if pointerPool[idx] then return pointerPool[idx] end
		local holder = Instance.new("Frame")
		holder.AnchorPoint = Vector2.new(0.5, 0.5)
		holder.Size = UDim2.fromOffset(18, 18)
		holder.BackgroundTransparency = 1
		holder.Visible = false
		holder.Parent = pointerGui

		local arrow = Instance.new("TextLabel")
		arrow.Size = UDim2.fromScale(1, 1)
		arrow.BackgroundTransparency = 1
		arrow.Font = Enum.Font.GothamBlack
		arrow.TextSize = 15
		arrow.Text = "▲"
		arrow.TextColor3 = DELTA_PURPLE
		arrow.TextStrokeTransparency = 0.35
		arrow.TextStrokeColor3 = Color3.new(0, 0, 0)
		arrow.Parent = holder

		pointerPool[idx] = { Holder = holder, Arrow = arrow }
		return pointerPool[idx]
	end

	-- D. Full Bright
	local function applyFullBright(enable)
		if enable then
			Lighting.ClockTime = 14
			Lighting.Ambient = Color3.fromRGB(255, 255, 255)
			Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
			Lighting.Brightness = 2.4
			Lighting.ExposureCompensation = 0.25
			Lighting.GlobalShadows = false
			Lighting.FogEnd = 100000
			if FX.atmosphere then
				FX.atmosphere.Density = 0
				FX.atmosphere.Haze = 0
			end
		else
			Lighting.GlobalShadows = state.fpsNoShadows and false or NV.Orig.Lighting.GlobalShadows
			FX.applyAllVisuals()
		end
	end

	-- E. Пункты меню во вкладках Визуал, ESP и Misc + СКМ-бинды
	local function addSimpleToggle(parent, order, titleTxt, subTxt, getVal, onToggle, bindId, bindStateKey, nameRu, nameEn)
		local c = U.makeCard(parent, 52, order)
		local t = Instance.new("TextLabel"); t.Size = UDim2.new(1, -124, 0, 18); t.Position = UDim2.fromOffset(12, 8); t.BackgroundTransparency = 1; t.TextXAlignment = Enum.TextXAlignment.Left; t.TextColor3 = UI.Text; t.Text = titleTxt; U.regFont(t, 12, true); t.Parent = c
		local s = Instance.new("TextLabel"); s.Size = UDim2.new(1, -124, 0, 14); s.Position = UDim2.fromOffset(12, 28); s.BackgroundTransparency = 1; s.TextXAlignment = Enum.TextXAlignment.Left; s.TextColor3 = UI.Muted; s.Text = subTxt; U.regFont(s, 10, false); s.Parent = c
		U.makeSwitch(c, UDim2.new(1, -54, 0.5, -11), getVal, function(nv)
			onToggle(nv)
			notifyToast(titleTxt, nv)
		end)
		if bindId then
			Binds.Register({
				Id = bindId,
				NameRu = nameRu or titleTxt,
				NameEn = nameEn or titleTxt,
				StateKey = bindStateKey,
				IsOnFn = getVal,
				ToggleFn = function()
					local nv = not getVal()
					onToggle(nv)
					if U.refreshUI then U.refreshUI() end
				end,
			})
			Binds.AttachCard(c, bindId, 116)
		end
		return c
	end

	local refreshAr
	do
		local arCard = U.makeCard(U.ColVisual, 68, 20)
		local arTitle = Instance.new("TextLabel"); arTitle.Size = UDim2.new(1, -84, 0, 16); arTitle.Position = UDim2.fromOffset(12, 8); arTitle.BackgroundTransparency = 1; arTitle.TextXAlignment = Enum.TextXAlignment.Left; arTitle.TextColor3 = UI.Text; arTitle.Text = isRU and "Aspect Ratio (Растяг экрана)" or "Aspect Ratio"; U.regFont(arTitle, 11, true); arTitle.Parent = arCard
		local arHolder = Instance.new("Frame"); arHolder.Size = UDim2.new(1, -24, 0, 30); arHolder.Position = UDim2.fromOffset(12, 28); arHolder.BackgroundTransparency = 1; arHolder.Parent = arCard
		local arGrid = Instance.new("UIGridLayout"); arGrid.CellSize = UDim2.new(0.2, -5, 1, 0); arGrid.CellPadding = UDim2.fromOffset(6, 6); arGrid.Parent = arHolder
		local arBtns = {}
		refreshAr = function()
			for k, inf in pairs(arBtns) do
				local act = (k == state.aspectRatio)
				inf.Btn.BackgroundColor3 = act and Color3.fromRGB(48, 26, 76) or UI.SubCardBg
				inf.Btn.TextColor3 = act and DELTA_PURPLE or UI.Text
				inf.St.Color = act and DELTA_PURPLE or UI.Border
				inf.St.Transparency = act and 0.15 or 0.88
			end
		end
		for _, k in ipairs({ "16:9", "16:10", "5:4", "4:3", "Super" }) do
			local b = Instance.new("TextButton"); b.BackgroundColor3 = UI.SubCardBg; b.Text = k; b.TextColor3 = UI.Text; b.AutoButtonColor = false; b.BorderSizePixel = 0; U.regFont(b, 10, true); b.Parent = arHolder
			addCorner(b, 10); local st = addStroke(b, 0.88); addBounce(b)
			b.MouseButton1Click:Connect(function()
				state.aspectRatio = k
				refreshAr()
				Binds.Notify()
				notifyToast("Aspect Ratio (" .. k .. ")", k ~= "16:9")
			end)
			arBtns[k] = { Btn = b, St = st }
		end
		refreshAr()
		Binds.Register({
			Id = "aspect",
			NameRu = "Растяг экрана (16:9 / 4:3 / Super)",
			NameEn = "Aspect Ratio (4:3 / Super)",
			StateKey = "bindAspectKey",
			IsOnFn = function() return state.aspectRatio ~= "16:9" end,
			ToggleFn = function()
				state.aspectRatio = (state.aspectRatio == "16:9") and "4:3" or ((state.aspectRatio == "4:3") and "Super" or "16:9")
				refreshAr()
				Binds.Notify()
			end,
		})
		Binds.AttachCard(arCard, "aspect", 64, 6)

		addSimpleToggle(U.ColVisual, 21, isRU and "Full Bright (Без темноты)" or "Full Bright", isRU and "Полная освещённость мира без теней" or "Full world illumination", function() return state.fullBright end, function(v) state.fullBright = v; applyFullBright(v) end, "fb", "bindFullBrightKey", "Full Bright (Яркость мира)", "Full Bright")
		addSimpleToggle(U.ColVisual, 22, isRU and "Removals (Без тряски и тумана)" or "Removals", isRU and "Убирает тряску камеры, туман и чужие вспышки" or "Removes shake, fog & flashes", function() return state.removals end, function(v) state.removals = v end, "removals", nil, "Removals (Без тряски)", "Removals")
	end

	-- Вкладка ESP: Pointers
	addSimpleToggle(U.ColEsp, 25, isRU and "Pointers (Стрелки-радар)" or "Pointers", isRU and "Неоновые стрелки вокруг прицела к игрокам" or "Radar arrows around crosshair", function() return state.espPointers end, function(v) state.espPointers = v end, "pointers", "bindPointersKey", "Стрелки-радар (Pointers)", "ESP Pointers")

	-- F. Вкладка Misc: Hot-keys HUD + Тосты + Динамическая Сводка биндов (СКМ по карточке / клик)
	local refreshBindLabels
	do
		Binds.Register({
			Id = "menu",
			NameRu = "Меню (Открыть / Скрыть)",
			NameEn = "Toggle Menu",
			StateKey = "bindMenuKey",
			IsOnFn = function() return U.IsMenuOpen and U.IsMenuOpen() or false end,
			ToggleFn = function()
				if U.SetMenuOpen then U.SetMenuOpen(not U.IsMenuOpen()) end
			end,
		})
		Binds.Register({
			Id = "macro",
			NameRu = "Триггер макроса",
			NameEn = "Macro Trigger",
			StateKey = "macroTriggerKey",
			IsOnFn = function() return state.macroEnabled end,
			ToggleFn = nil,
		})

		addSimpleToggle(U.ColMisc, 20, isRU and "Виджет активных биндов" or "Active Keybinds HUD", isRU and "Панель включённых функций с клавишами слева" or "Left HUD with active keybinds", function() return state.hudHotkeys end, function(v) state.hudHotkeys = v; syncHotkeysHud() end, "hudHotkeys", nil, "Виджет биндов", "Hot-keys HUD")
		addSimpleToggle(U.ColMisc, 21, isRU and "Тост-уведомления" or "Toast Notifications", isRU and "Всплывающие плашки при переключении функций" or "Slide-in status popups", function() return state.toastEnabled end, function(v) state.toastEnabled = v end, "toastEnabled", nil, "Тост-уведомления", "Toasts")

		local CORE_ORDER = { menu = 1, esp = 2, pointers = 3, aspect = 4, fb = 5, macro = 6 }

		local kbCard = U.makeCard(U.ColMisc, 0, 22)
		kbCard.AutomaticSize = Enum.AutomaticSize.Y
		local kbPad = Instance.new("UIPadding"); kbPad.PaddingBottom = UDim.new(0, 10); kbPad.Parent = kbCard
		local kbHdr = Instance.new("TextLabel"); kbHdr.Size = UDim2.new(1, -24, 0, 16); kbHdr.Position = UDim2.fromOffset(12, 8); kbHdr.BackgroundTransparency = 1; kbHdr.TextXAlignment = Enum.TextXAlignment.Left; kbHdr.TextColor3 = UI.Muted; kbHdr.Text = isRU and "СВОДКА БИНДОВ (СКМ ПО ФУНКЦИИ / КЛИК • ESC ОТМЕНА)" or "KEYBINDS SUMMARY (MMB ON ANY CARD • ESC CANCEL)"; U.regFont(kbHdr, 9, true); kbHdr.Parent = kbCard

		local kbList = Instance.new("Frame"); kbList.Size = UDim2.new(1, -24, 0, 0); kbList.AutomaticSize = Enum.AutomaticSize.Y; kbList.Position = UDim2.fromOffset(12, 28); kbList.BackgroundTransparency = 1; kbList.Parent = kbCard
		local kbLayout = Instance.new("UIListLayout"); kbLayout.Padding = UDim.new(0, 4); kbLayout.SortOrder = Enum.SortOrder.LayoutOrder; kbLayout.Parent = kbList

		local bindRows = {}
		local function ensureBindRow(def, orderIdx)
			if bindRows[def.Id] then return bindRows[def.Id] end
			local row = Instance.new("Frame")
			row.Size = UDim2.new(1, 0, 0, 28)
			row.BackgroundColor3 = UI.SubCardBg
			row.BorderSizePixel = 0
			row.LayoutOrder = orderIdx
			row.Parent = kbList
			addCorner(row, 8)
			addStroke(row, 0.92)

			local nm = Instance.new("TextLabel")
			nm.Size = UDim2.new(1, -138, 1, 0)
			nm.Position = UDim2.fromOffset(10, 0)
			nm.BackgroundTransparency = 1
			nm.TextXAlignment = Enum.TextXAlignment.Left
			nm.TextColor3 = UI.Text
			nm.TextTruncate = Enum.TextTruncate.AtEnd
			nm.Text = isRU and (def.NameRu or def.Id) or (def.NameEn or def.Id)
			U.regFont(nm, 10, true)
			nm.Parent = row

			local bindBtn = Instance.new("TextButton")
			bindBtn.Size = UDim2.fromOffset(96, 22)
			bindBtn.Position = UDim2.new(1, -126, 0.5, -11)
			bindBtn.BackgroundColor3 = UI.CardBg
			bindBtn.TextColor3 = UI.Text
			bindBtn.AutoButtonColor = false
			bindBtn.BorderSizePixel = 0
			bindBtn.Font = Enum.Font.Code
			bindBtn.TextSize = 9
			bindBtn.Parent = row
			addCorner(bindBtn, 6)
			local bst = addStroke(bindBtn, 0.88)
			addBounce(bindBtn)

			local clrBtn = Instance.new("TextButton")
			clrBtn.Size = UDim2.fromOffset(22, 22)
			clrBtn.Position = UDim2.new(1, -26, 0.5, -11)
			clrBtn.BackgroundColor3 = Color3.fromRGB(54, 20, 32)
			clrBtn.TextColor3 = Color3.fromRGB(254, 205, 211)
			clrBtn.Text = "✕"
			clrBtn.AutoButtonColor = false
			clrBtn.BorderSizePixel = 0
			clrBtn.Font = Enum.Font.GothamBold
			clrBtn.TextSize = 10
			clrBtn.Parent = row
			addCorner(clrBtn, 6)
			addBounce(clrBtn)

			bindBtn.MouseButton1Click:Connect(function()
				Binds.StartCapture(def.Id)
			end)
			clrBtn.MouseButton1Click:Connect(function()
				if Binds.CaptureId == def.Id then Binds.CaptureId = nil end
				Binds.Set(def.Id, false)
				if U.refreshUI then U.refreshUI() end
			end)

			bindRows[def.Id] = { Row = row, NameLbl = nm, Btn = bindBtn, Stroke = bst, Def = def }
			return bindRows[def.Id]
		end

		refreshBindLabels = function()
			local extraIdx = 0
			for _, def in ipairs(Binds.Features) do
				local cur = Binds.Get(def.Id)
				local capturing = (Binds.CaptureId == def.Id)
				local visible = CORE_ORDER[def.Id] ~= nil or (cur ~= false and cur ~= nil) or capturing
				local rowInfo = bindRows[def.Id]
				if visible then
					extraIdx += 1
					rowInfo = ensureBindRow(def, CORE_ORDER[def.Id] or (100 + extraIdx))
					rowInfo.Row.Visible = true
					rowInfo.NameLbl.Text = (state.lang == "EN") and (def.NameEn or def.Id) or (def.NameRu or def.Id)
					rowInfo.Btn.Text = capturing and L("bindWait") or Binds.Format(cur)
					rowInfo.Btn.BackgroundColor3 = capturing and Color3.fromRGB(48, 26, 76) or UI.CardBg
					rowInfo.Btn.TextColor3 = capturing and DELTA_PURPLE or (cur and UI.Text or UI.Muted)
					rowInfo.Stroke.Color = capturing and DELTA_PURPLE or UI.Border
					rowInfo.Stroke.Transparency = capturing and 0.15 or 0.88
				elseif rowInfo then
					rowInfo.Row.Visible = false
				end
			end
			if U.HintKey then
				U.HintKey.Text = Binds.Format(Binds.Get("menu"))
			end
			syncHotkeysHud()
		end
		table.insert(Binds.OnChanged, refreshBindLabels)
		refreshBindLabels()

		UserInputService.InputBegan:Connect(function(input, gp)
			if Binds.CaptureId then
				if os.clock() < Binds.ArmedAt then return end
				if input.KeyCode == Enum.KeyCode.Escape then
					Binds.CaptureId = nil
					Binds.Notify()
					return
				end
				if input.KeyCode == Enum.KeyCode.Backspace or input.KeyCode == Enum.KeyCode.Delete then
					local capId = Binds.CaptureId
					Binds.CaptureId = nil
					Binds.Set(capId, false)
					if U.refreshUI then U.refreshUI() end
					return
				end
				local captured = Binds.FromInput(input)
				if captured then
					local capId = Binds.CaptureId
					Binds.CaptureId = nil
					Binds.Set(capId, captured)
					if U.refreshUI then U.refreshUI() end
					return
				end
				return
			end
			if NV.Macro.BindingTarget then return end
			if UserInputService:GetFocusedTextBox() then return end

			for _, def in ipairs(Binds.Features) do
				if def.ToggleFn then
					if not (gp and def.Id ~= "menu") and Binds.Matches(input, Binds.Get(def.Id)) then
						def.ToggleFn()
						if def.Id ~= "menu" then
							local lbl = (state.lang == "EN") and (def.NameEn or def.Id) or (def.NameRu or def.Id)
							notifyToast(lbl, def.IsOnFn and def.IsOnFn() or true)
						end
					end
				end
			end
		end)
	end

	-- G. Aspect Ratio + Шаг обновлений (вызывается из единого RenderStepped)
	local ASPECT_SCALE = {
		["16:9"]  = 1.0,
		["16:10"] = 0.88,
		["5:4"]   = 0.78,
		["4:3"]   = 0.68,
		["Super"] = 0.52,
	}

	pcall(function() RunService:UnbindFromRenderStep("NullVisuals_AspectRatio") end)
	RunService:BindToRenderStep("NullVisuals_AspectRatio", Enum.RenderPriority.Last.Value, function()
		local cam = Workspace.CurrentCamera
		if not cam then return end
		local sy = ASPECT_SCALE[state.aspectRatio] or 1.0
		if sy ~= 1.0 then
			cam.CFrame = cam.CFrame * CFrame.new(0, 0, 0, 1, 0, 0, 0, sy, 0, 0, 0, 1)
		end
	end)

	nvExtra.resetDelta = function()
		Binds.CaptureId = nil
		applyFullBright(false)
		if refreshAr then refreshAr() end
		if refreshBindLabels then refreshBindLabels() end
		if nvExtra.syncPreview then nvExtra.syncPreview() end
		if nvExtra.refreshCatalogGrid then nvExtra.refreshCatalogGrid() end
		syncHotkeysHud()
	end

	local slowDeltaTimer = 0
	nvExtra.StepDelta = function(safeDt, _elapsed, cam, _rig)
		local now = os.clock()

		-- Removals
		if state.removals then
			if localRig.Hum and localRig.Hum.Parent then
				localRig.Hum.CameraOffset = Vector3.zero
			end
			Lighting.FogEnd = 100000
			for _, eff in ipairs(Lighting:GetChildren()) do
				if not eff.Name:match("^NullVisuals_") then
					if eff:IsA("ColorCorrectionEffect") or eff:IsA("BlurEffect") then
						eff.Enabled = false
					end
				end
			end
		end

		-- Pointers
		local usedPointers = 0
		if state.espPointers and cam then
			local vp = cam.ViewportSize
			local inset = GuiService:GetGuiInset()
			local cx, cy = vp.X * 0.5, vp.Y * 0.5 - inset.Y * 0.5
			local radius = 115
			local camCF = cam.CFrame
			for _, other in ipairs(Players:GetPlayers()) do
				if other ~= player and other.Character then
					local oRoot = other.Character:FindFirstChild("HumanoidRootPart")
					local oHum = other.Character:FindFirstChildOfClass("Humanoid")
					if oRoot and oHum and oHum.Health > 0 then
						local skipTeam = state.espTeamCheck and player.Team ~= nil and other.Team == player.Team
						local dist = (oRoot.Position - camCF.Position).Magnitude
						if not skipTeam and dist <= state.espMaxDist then
							local rel = camCF:PointToObjectSpace(oRoot.Position)
							local ang = math.atan2(rel.X, -rel.Z)
							usedPointers += 1
							local ptr = getPointerArrow(usedPointers)
							local px = cx + math.sin(ang) * radius
							local py = cy - math.cos(ang) * radius
							ptr.Holder.Position = UDim2.fromOffset(px, py)
							ptr.Holder.Rotation = math.deg(ang)
							ptr.Arrow.TextColor3 = E.resolveColor(other, now)
							ptr.Holder.Visible = true
						end
					end
				end
			end
		end
		for i = usedPointers + 1, #pointerPool do
			pointerPool[i].Holder.Visible = false
		end

		-- Синхронизация Hotkeys HUD и FullBright
		slowDeltaTimer += safeDt
		if slowDeltaTimer >= 0.25 then
			slowDeltaTimer = 0
			syncHotkeysHud()
			if state.fullBright then
				Lighting.ClockTime = 14
				Lighting.Ambient = Color3.fromRGB(255, 255, 255)
				Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
				Lighting.Brightness = 2.4
				Lighting.ExposureCompensation = 0.25
				Lighting.GlobalShadows = false
				if FX.atmosphere then
					FX.atmosphere.Density = 0
					FX.atmosphere.Haze = 0
				end
			end
		end
	end

	syncHotkeysHud()
end
