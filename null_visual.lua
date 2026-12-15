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
	motionBlur = true,
	blurStrength = 1.5,       -- 0.5 .. 6.0
	mouseThreshold = 1.2,     -- 0.3 .. 4.0
	gamma = 0.0,              -- -0.25 .. 0.35
	palette = "auto",         -- "auto", "warm", "cold", "cinema", "vibrant"
	softBloom = true,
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
	cosmWings = "none",       -- "none", "angel", "demon", "cyber", "eclipse", "astralis", "spider"
	cosmHat = "none",         -- "none", "halo", "blackhole_halo", "crown", "horns", "tophat"
	cosmBack = "none",        -- "none", "scythe", "angelscythe", "katana", "greatsword"
	cosmHand = "none",        -- "none", "karambit", "butterfly", "m9", "scythe", "angelscythe", "katana"
	cosmShoulder = "none",    -- "none", "demon"
	cosmColor = "purple",     -- "purple", "cyan", "rose", "gold", "emerald", "white", "rainbow"
	cosmAutoSpin = false,
	cosmSpinSpeed = 1.0,      -- 0.4 .. 3.0
	cosmScale = 1.0,          -- 0.6 .. 1.6
	cosmWingGlow = true,
	-- Доп. визуалы Null visual
	purpleAmbience = false,
	worldShaders = false,
	shaderRelief = 50,        -- 0 .. 100
	shaderGloss = 60,         -- 0 .. 100
	ribbonTrail = false,
	jumpGhosts = false,
	jumpCircle = false,
	worldText = false,
	worldTextLines = "Null visual • Neon Dreams • Night Drive • No Limits",
	screenVignette = false,
	targetRing = false,
	hitFlash = false,
	dmgNumbers = false,
	hitParticles = false,
	hitParticleStyle = "stars", -- "stars", "hearts", "cross"
	projTrails = false,
	killFx = false,
	hitSound = false,
	miniChar = false,
	petDog = false,
	hudKeys = false,
	smoothTab = false,
	hudHotkeys = true,
	toastEnabled = true,
	bindInspectKey = Enum.KeyCode.F,
	bindFpKey = Enum.KeyCode.G,
	bindPointersKey = Enum.KeyCode.R,
	bindAspectKey = Enum.KeyCode.Z,
	bindFullBrightKey = Enum.KeyCode.B,
	fpViewmodel = false,
	csGloves = "pandora",
	espPointers = false,
	shaderHands = false,
	vmOffsetX = 0.0,
	vmOffsetY = 0.0,
	vmOffsetZ = 0.0,
	vmScale = 1.0,
	aspectRatio = "16:9",
	fullBright = false,
	seeInvisibles = false,
	removals = false,
	predictions = false,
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
-- КОНФИГ РЕАЛЬНЫХ 3D UGC АССЕТОВ (rbxassetid://)
-- ==========================================
local CosmeticAssets = {
	Wings = {
		angel    = { Id = 107745618362320, Bone = "UpperTorso", R6Bone = "Torso", UseAutoAttach = true, AutoOffset = CFrame.new(0, 0.04, 0.18), Offset = CFrame.new(0, 0.36, 1.12), R6Offset = CFrame.new(0, 0.46, 1.15), Scale = 1.45 },
		demon    = { Id = 72470443560312,  Bone = "UpperTorso", R6Bone = "Torso", UseAutoAttach = true, AutoOffset = CFrame.new(0, 0.04, 0.18), Offset = CFrame.new(0, 0.34, 1.10), R6Offset = CFrame.new(0, 0.44, 1.14), Scale = 1.42 },
		cyber    = { Id = 132283991604541, Bone = "UpperTorso", R6Bone = "Torso", UseAutoAttach = true, AutoOffset = CFrame.new(0, 0.04, 0.18), Offset = CFrame.new(0, 0.34, 1.08), R6Offset = CFrame.new(0, 0.44, 1.12), Scale = 1.40 },
		eclipse  = { Id = 18790395773,     Bone = "UpperTorso", R6Bone = "Torso", UseAutoAttach = true, AutoOffset = CFrame.new(0, 0.04, 0.18), Offset = CFrame.new(0, 0.36, 1.12), R6Offset = CFrame.new(0, 0.46, 1.15), Scale = 1.45 },
		astralis = { Id = 134917790080695, Bone = "UpperTorso", R6Bone = "Torso", UseAutoAttach = true, AutoOffset = CFrame.new(0, 0.04, 0.18), Offset = CFrame.new(0, 0.36, 1.12), R6Offset = CFrame.new(0, 0.46, 1.15), Scale = 1.45 },
		spider   = { Id = 6741244059,      Bone = "UpperTorso", R6Bone = "Torso", UseAutoAttach = true, AutoOffset = CFrame.new(0, 0.04, 0.18), Offset = CFrame.new(0, 0.24, 1.00), R6Offset = CFrame.new(0, 0.34, 1.04), Scale = 1.40 },
	},
	Hats = {
		halo           = { Id = 124173946474858, Bone = "Head", R6Bone = "Head", UseAutoAttach = true, AutoOffset = CFrame.new(0, 0.12, 0), Offset = CFrame.new(0, 0.95, 0), Scale = 1.0, Spin = 1.1 },
		blackhole_halo = { Id = 125297087736168, Bone = "Head", R6Bone = "Head", UseAutoAttach = true, AutoOffset = CFrame.new(0, 0.12, 0), Offset = CFrame.new(0, 0.95, 0), Scale = 1.0, Spin = 2.2 },
		crown          = { Id = 128190249657146, Bone = "Head", R6Bone = "Head", UseAutoAttach = true, AutoOffset = CFrame.new(), Offset = CFrame.new(0, 0.62, 0), Scale = 1.0 },
		horns          = { Id = 18181093613,     Bone = "Head", R6Bone = "Head", UseAutoAttach = true, AutoOffset = CFrame.new(), Offset = CFrame.new(0, 0.55, -0.1), Scale = 1.0 },
		tophat         = { Id = 133328020172360, Bone = "Head", R6Bone = "Head", UseAutoAttach = true, AutoOffset = CFrame.new(), Offset = CFrame.new(0, 0.65, 0), Scale = 1.0 },
	},
	Shoulder = {
		demon = { ProceduralOrb = true, Bone = "LeftUpperArm", R6Bone = "Left Arm", Offset = CFrame.new(-0.42, 0.92, 0.05), R6Offset = CFrame.new(-0.48, 1.05, 0.05), Scale = 1.0 },
	},
	Pets = {
		dog = { Id = 139873216588067, Scale = 1.15 },
	},
	Back = {
		scythe      = { Id = 15589171958,     Bone = "UpperTorso", R6Bone = "Torso", UseAutoAttach = true, AutoOffset = CFrame.new(0, 0, 0.10), Offset = CFrame.new(0.14, 0.22, 0.88) * CFrame.Angles(0, 0, math.rad(-38)), R6Offset = CFrame.new(0.14, 0.30, 0.90) * CFrame.Angles(0, 0, math.rad(-38)), Scale = 1.0 },
		angelscythe = { Id = 73313313433295,  Bone = "UpperTorso", R6Bone = "Torso", UseAutoAttach = true, AutoOffset = CFrame.new(0, 0, 0.10), Offset = CFrame.new(0.14, 0.22, 0.88) * CFrame.Angles(0, 0, math.rad(-38)), R6Offset = CFrame.new(0.14, 0.30, 0.90) * CFrame.Angles(0, 0, math.rad(-38)), Scale = 1.0 },
		katana      = { Id = 16524907739,     Bone = "UpperTorso", R6Bone = "Torso", UseAutoAttach = true, AutoOffset = CFrame.new(0, 0, 0.10), Offset = CFrame.new(0.18, 0.24, 0.92) * CFrame.Angles(math.rad(2), 0, math.rad(-48)), R6Offset = CFrame.new(0.18, 0.32, 0.94) * CFrame.Angles(math.rad(2), 0, math.rad(-48)), Scale = 1.05 },
		greatsword  = { Id = 18219062830,     Bone = "UpperTorso", R6Bone = "Torso", UseAutoAttach = true, AutoOffset = CFrame.new(0, 0, 0.10), Offset = CFrame.new(0.10, 0.22, 0.90) * CFrame.Angles(0, 0, math.rad(-42)), R6Offset = CFrame.new(0.10, 0.30, 0.92) * CFrame.Angles(0, 0, math.rad(-42)), Scale = 1.0 },
		rifle       = { Id = 127237945887338, Bone = "UpperTorso", R6Bone = "Torso", UseAutoAttach = true, AutoOffset = CFrame.new(0, 0, 0.10), Offset = CFrame.new(0.06, 0.20, 0.90) * CFrame.Angles(0, 0, math.rad(-38)), R6Offset = CFrame.new(0.06, 0.28, 0.92) * CFrame.Angles(0, 0, math.rad(-38)), Scale = 1.0 },
	},
	Hand = {
		karambit    = { Id = 113965694376526, Bone = "RightHand", R6Bone = "Right Arm", Offset = CFrame.new(0.14, -0.16, -0.46) * CFrame.Angles(math.rad(-82), 0, math.rad(-8)), R6Offset = CFrame.new(0.18, -1.02, -0.52) * CFrame.Angles(math.rad(-82), 0, math.rad(-8)), VmAngles = CFrame.Angles(math.rad(-14), math.rad(-155), math.rad(18)), Scale = 1.0, IsCSKnife = true, KnifeStyle = "karambit", CenterMesh = true },
		butterfly   = { Id = 74868690845752,  Bone = "RightHand", R6Bone = "Right Arm", Offset = CFrame.new(0.15, -0.16, -0.50) * CFrame.Angles(math.rad(-82), 0, math.rad(-8)), R6Offset = CFrame.new(0.18, -1.02, -0.56) * CFrame.Angles(math.rad(-82), 0, math.rad(-8)), VmAngles = CFrame.Angles(math.rad(-10), math.rad(-165), math.rad(10)), Scale = 1.0, Balisong = true, IsCSKnife = true, KnifeStyle = "butterfly", CenterMesh = true },
		m9          = { Id = 13937231284,     Bone = "RightHand", R6Bone = "Right Arm", Offset = CFrame.new(0.16, -0.16, -0.54) * CFrame.Angles(math.rad(-82), 0, math.rad(-8)), R6Offset = CFrame.new(0.20, -1.02, -0.60) * CFrame.Angles(math.rad(-82), 0, math.rad(-8)), VmAngles = CFrame.Angles(math.rad(-12), math.rad(-160), math.rad(8)),  Scale = 1.0, IsCSKnife = true, KnifeStyle = "m9", CenterMesh = true },
		scythe      = { Id = 15589171958,     Bone = "RightHand", R6Bone = "Right Arm", Offset = CFrame.new(0.20, -0.18, -0.60) * CFrame.Angles(math.rad(-76), 0, math.rad(-10)), R6Offset = CFrame.new(0.24, -1.04, -0.66) * CFrame.Angles(math.rad(-76), 0, math.rad(-10)), VmAngles = CFrame.Angles(math.rad(-14), math.rad(-155), math.rad(12)), Scale = 1.0, CenterMesh = true },
		angelscythe = { Id = 73313313433295,  Bone = "RightHand", R6Bone = "Right Arm", Offset = CFrame.new(0.20, -0.18, -0.60) * CFrame.Angles(math.rad(-76), 0, math.rad(-10)), R6Offset = CFrame.new(0.24, -1.04, -0.66) * CFrame.Angles(math.rad(-76), 0, math.rad(-10)), VmAngles = CFrame.Angles(math.rad(-14), math.rad(-155), math.rad(12)), Scale = 1.0, CenterMesh = true },
		katana      = { Id = 16524907739,     Bone = "RightHand", R6Bone = "Right Arm", Offset = CFrame.new(0.18, -0.16, -0.62) * CFrame.Angles(math.rad(-78), 0, math.rad(-10)), R6Offset = CFrame.new(0.22, -1.02, -0.68) * CFrame.Angles(math.rad(-78), 0, math.rad(-10)), VmAngles = CFrame.Angles(math.rad(-14), math.rad(-155), math.rad(12)), Scale = 1.0, CenterMesh = true },
	},
}

local LOC = {
	RU = {
		sub = "Погода, космос, аура, ESP, косметика и FPS",
		reset = "Сброс", close = "Закрыть",
		sections = "РАЗДЕЛЫ",
		navAll = "Все", navAllSub = "Полная панель",
		navWeather = "Погода", navWeatherSub = "Снег, небо, ветер",
		navVisual = "Визуал", navVisualSub = "Аура, космос, blur",
		navEsp = "ESP", navEspSub = "Чамсы, контур, ауры",
		navCosm = "Косметика", navCosmSub = "Крылья, ножи, эмоции",
		navFps = "FPS", navFpsSub = "Буст, FastFlags, cap",
		navMisc = "Misc", navMiscSub = "Язык, HUD, AFK",
		ultraSubOff = "Сочность + Отражения", ultraSubOn = "ВКЛ • Максимум RTX",
		hint = "Скрыть / открыть",
		colWeather = "Погода и небо", colVisual = "Визуал, Космос и Аура", colEsp = "ESP • Чамсы, Контур и Эффекты", colCosm = "Косметика • UGC Ассеты и Эмоции", colFps = "FPS • Оптимизация и FastFlags", colMisc = "Misc, HUD, Макросы и Anti-AFK",
		weatherMode = "Режим погоды", skyMode = "Небо и облака",
		density = "Плотность осадков", wind = "Сила ветра", gusts = "● Живые порывы",
		timeTitle = "Время суток (отдельно от погоды)",
		blurTitle = "Настраиваемый Motion Blur", blurStr = "Сила блюра", blurThr = "Порог мыши",
		gammaTitle = "Гамма (Яркость)", palTitle = "ПАЛИТРА (5 РЕЖИМОВ)", bloom = "● Мягкий Bloom",
		partTitle = "Искры вокруг игрока", partSub = "Светлячки, меняющие цвет под погоду",
		glowTitle = "Свечение игрока (Glow)", glowSub = "Яркая неоновая обводка контура персонажа",
		orbitTitle = "Неоновые ленты вокруг игрока", orbitSub = "Хаотичные светящиеся полоски огибают персонажа",
		auroraTitle = "Северное сияние (Aurora)", auroraSub = "Переливающиеся волны сияния в небе",
		bhTitle = "Чёрная дыра (Black Hole)", bhSub = "3D чёрная дыра с вращающимся диском в небе",
		starsTitle = "Звёздное небо (Stars)", starsSub = "Плотные яркие звёзды по всему небу",
		purpleAmbienceTitle = "Фиолетовое небо и туман", purpleAmbienceSub = "Пурпурный скайбокс и мягкий атмосферный туман",
		worldShadersTitle = "Рельеф и блики мира", worldShadersSub = "Усиление спекуляра и диффузных отражений",
		shaderReliefTitle = "Сила рельефа", shaderGlossTitle = "Блеск блоков",
		ribbonTrailTitle = "Неоновый шлейф", ribbonTrailSub = "Плавная 3D-лента за персонажем",
		jumpGhostsTitle = "Фантомы прыжка", jumpGhostsSub = "Полупрозрачный силуэт в точке отрыва (700мс)",
		jumpCircleTitle = "Круг при прыжке", jumpCircleSub = "Расширяющееся неоновое кольцо под ногами",
		worldTextTitle = "3D-текст в мире", worldTextSub = "Парящие строки вдоль пути и взгляда",
		worldTextPh = "Строки через • (например: Line 1 • Line 2)",
		screenVignetteTitle = "Виньетка экрана", screenVignetteSub = "Пульсирующая неоновая рамка по краям",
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
		macroTitle = "Макросы",
		macroToggle = "Тогл", macroHold = "Удержание",
		macroJump = "Прыжок", macroClick = "ЛКМ", macroKey = "Клавиша",
		macroBindTrig = "Триггер: %s", macroBindKey = "Клавиша: %s", macroPressKey = "Нажми клавишу...",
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
		targetRingTitle = "Орбитальная цель", targetRingSub = "Светящиеся маркеры вокруг ближайшего игрока",
		hitFlashTitle = "Вспышка при ударе", hitFlashSub = "Мгновенная неоновая подсветка при потере HP",
		dmgNumbersTitle = "Цифры урона", dmgNumbersSub = "Всплывающий урон с плавным затуханием",
		hitParticlesTitle = "Частицы при ударе", hitParticlesSub = "Разлёт звёзд/сердец с гравитацией",
		hitParticleStyle = "Стиль частиц удара", partStars = "Звёзды", partHearts = "Сердца", partCross = "Кресты",
		projTrailsTitle = "След снарядов", projTrailsSub = "Фиолетовый шлейф за летящими объектами",
		killFxTitle = "Эффект убийства", killFxSub = "Вспышка частиц при смерти игрока рядом",
		hitSoundTitle = "Звук удара и фрага", hitSoundSub = "Чистый звуковой отклик при попадании",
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
		cWingsTitle = "Крылья UGC (Motor6D взмахи)", cHatTitle = "Шляпы и головные уборы UGC",
		cShoulderTitle = "Сфера на плече (левитация)", cShoulderDemon = "Энерго-сфера",
		cBackTitle = "Оружие за спиной UGC", cHandTitle = "Ножи CS и косы в руке (Осмотр [F])",
		cColorTitle = "ЦВЕТ ПОДСВЕТКИ (7 РЕЖИМОВ)", cScaleTitle = "Размер косметики", cSpinSpeedTitle = "Скорость кручения",
		cAutoSpinTitle = "Постоянное кручение в руке", cAutoSpinSub = "Непрерывный спин ножа / оружия со шлейфом",
		cWingGlowTitle = "Мягкое свечение крыльев", cWingGlowSub = "Прозрачная аура, лёгкие частицы и шлейф в цвет темы",
		cInspectBtn = "Крутануть / Осмотр [F]", cClearBtn = "Снять всю косметику",
		miniCharTitle = "Мини-персонаж (0.5x)", miniCharSub = "Уменьшение тела 0.5x и головы 0.75x + ассеты",
		petDogTitle = "Компаньон (Пёс)", petDogSub = "UGC питомец следует за персонажем",
		cNone = "Нет", cAngel = "Ангел", cDemon = "Демон", cCyber = "Кибер",
		cEclipse = "Затмение", cAstralis = "Астралис", cSpider = "Паук",
		cHalo = "Нимб", cBhHalo = "Ч.Дыра", cCrown = "Корона", cHorns = "Рога", cTophat = "Цилиндр",
		cScythe = "Тёмная коса", cAngelScythe = "Ангел. коса", cKatana = "Катана", cGreatsword = "Меч", cRifle = "Ружьё",
		cKarambit = "Керамбит", cButterfly = "Бабочка", cM9 = "M9 Штык",
	},
	EN = {
		sub = "Weather, cosmos, aura, ESP, cosmetics & FPS",
		reset = "Reset", close = "Close",
		sections = "SECTIONS",
		navAll = "All", navAllSub = "Full dashboard",
		navWeather = "Weather", navWeatherSub = "Snow, sky, wind",
		navVisual = "Visuals", navVisualSub = "Aura, cosmos, blur",
		navEsp = "ESP", navEspSub = "Chams, outline, auras",
		navCosm = "Cosmetics", navCosmSub = "Wings, knives, emotes",
		navFps = "FPS", navFpsSub = "Boost, FastFlags, cap",
		navMisc = "Misc", navMiscSub = "Language, HUD, AFK",
		ultraSubOff = "Vivid + Reflections", ultraSubOn = "ON • Max Reflections",
		hint = "Toggle menu",
		colWeather = "Weather & Sky", colVisual = "Visuals, Cosmos & Aura", colEsp = "ESP • Chams, Outline & FX", colCosm = "Cosmetics • UGC Assets & Emotes", colFps = "FPS • Optimization & FastFlags", colMisc = "Misc, HUD, Macros & Anti-AFK",
		weatherMode = "Weather Mode", skyMode = "Sky & Clouds",
		density = "Precipitation Density", wind = "Wind Strength", gusts = "● Live Gusts",
		timeTitle = "Time of Day (independent)",
		blurTitle = "Motion Blur", blurStr = "Blur Strength", blurThr = "Mouse Threshold",
		gammaTitle = "Gamma (Brightness)", palTitle = "PALETTE (5 MODES)", bloom = "● Soft Bloom",
		partTitle = "Player Sparkles", partSub = "Glowing sparkles matched to weather",
		glowTitle = "Player Neon Glow", glowSub = "Bright neon outline around character",
		orbitTitle = "Orbiting Energy Ribbons", orbitSub = "Chaotic glowing tubes swirling around player",
		auroraTitle = "Aurora Borealis", auroraSub = "Shimmering northern lights across the sky",
		bhTitle = "Black Hole", bhSub = "3D black hole with spinning accretion disk",
		starsTitle = "Starry Sky", starsSub = "Dense bright stars across the sky",
		purpleAmbienceTitle = "Purple Sky & Fog", purpleAmbienceSub = "Purple nebula skybox & soft atmospheric fog",
		worldShadersTitle = "World Relief & Gloss", worldShadersSub = "Enhanced specular and diffuse reflections",
		shaderReliefTitle = "Relief Strength", shaderGlossTitle = "Block Gloss",
		ribbonTrailTitle = "Neon Ribbon Trail", ribbonTrailSub = "Smooth 3D ribbon trail behind character",
		jumpGhostsTitle = "Jump Phantoms", jumpGhostsSub = "Translucent jump silhouette fading over 700ms",
		jumpCircleTitle = "Jump Ring", jumpCircleSub = "Expanding neon ring under feet on jump",
		worldTextTitle = "3D World Text", worldTextSub = "Floating neon phrases along path and gaze",
		worldTextPh = "Lines separated by • (e.g. Line 1 • Line 2)",
		screenVignetteTitle = "Screen Vignette", screenVignetteSub = "Pulsing neon frame around screen edges",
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
		macroTitle = "Macros",
		macroToggle = "Toggle", macroHold = "Hold",
		macroJump = "Jump", macroClick = "LMB", macroKey = "Key",
		macroBindTrig = "Trigger: %s", macroBindKey = "Key: %s", macroPressKey = "Press a key...",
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
		targetRingTitle = "Target Ring", targetRingSub = "Orbiting markers around nearest player",
		hitFlashTitle = "Hit Flash", hitFlashSub = "Instant neon highlight flash on damage",
		dmgNumbersTitle = "Damage Numbers", dmgNumbersSub = "Floating damage pop-ups with smooth fade",
		hitParticlesTitle = "Hit Particles", hitParticlesSub = "Radial stars/hearts burst with gravity",
		hitParticleStyle = "Hit Particle Style", partStars = "Stars", partHearts = "Hearts", partCross = "Cross",
		projTrailsTitle = "Projectile Trails", projTrailsSub = "Purple ribbon trail on flying objects",
		killFxTitle = "Kill Burst", killFxSub = "Neon particle burst on nearby player death",
		hitSoundTitle = "Hit & Kill SFX", hitSoundSub = "Crisp audio feedback on hit/kill",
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
		cWingsTitle = "UGC Wings (Motor6D flap)", cHatTitle = "UGC Hats & Headwear",
		cShoulderTitle = "Shoulder Orb (levitation)", cShoulderDemon = "Void Orb",
		cBackTitle = "UGC Back Weapons", cHandTitle = "CS Knives & Scythes (Inspect [F])",
		cColorTitle = "OUTLINE COLOR (7 MODES)", cScaleTitle = "Cosmetic Scale", cSpinSpeedTitle = "Spin Speed",
		cAutoSpinTitle = "Auto-Spin in Hand", cAutoSpinSub = "Continuous CS-style spin with glowing trail",
		cWingGlowTitle = "Soft Wing Glow & Aura", cWingGlowSub = "Transparent highlight, subtle particles & wing-tip trails",
		cInspectBtn = "Spin / Inspect [F]", cClearBtn = "Unequip All Cosmetics",
		miniCharTitle = "Mini Character (0.5x)", miniCharSub = "0.5x body & 0.75x head scale + assets",
		petDogTitle = "Companion Dog", petDogSub = "UGC dog companion follows your character",
		cNone = "None", cAngel = "Angel", cDemon = "Demon", cCyber = "Cyber",
		cEclipse = "Eclipse", cAstralis = "Astralis", cSpider = "Spider",
		cHalo = "Halo", cBhHalo = "BlackHole", cCrown = "Crown", cHorns = "Horns", cTophat = "Top Hat",
		cScythe = "Shadow Scythe", cAngelScythe = "Angelic Scythe", cKatana = "Katana", cGreatsword = "Greatsword", cRifle = "Rifle",
		cKarambit = "Karambit", cButterfly = "Butterfly", cM9 = "M9 Bayonet",
	},
}

local function L(key) return LOC[state.lang][key] or key end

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
		Clear = { Key = "wClear", Accent = BRAND_PURPLE, AccentBg = BRAND_PURPLE_DARK, AmbientColor = ColorSequence.new(Color3.fromRGB(190, 130, 255), Color3.fromRGB(120, 200, 255)) },
		Snow = { Key = "wSnow", Accent = Color3.fromRGB(103, 232, 249), AccentBg = Color3.fromRGB(18, 52, 62), AmbientColor = ColorSequence.new(Color3.fromRGB(215, 248, 255), Color3.fromRGB(125, 205, 255)) },
		Leaves = { Key = "wLeaves", Accent = Color3.fromRGB(251, 146, 60), AccentBg = Color3.fromRGB(62, 34, 16), AmbientColor = ColorSequence.new(Color3.fromRGB(255, 200, 110), Color3.fromRGB(255, 140, 75)) },
		Fog = { Key = "wFog", Accent = Color3.fromRGB(165, 180, 215), AccentBg = Color3.fromRGB(36, 44, 62), AmbientColor = ColorSequence.new(Color3.fromRGB(200, 215, 235), Color3.fromRGB(150, 170, 200)) },
	}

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
		auto = { Key = "pAuto", Dot = Color3.fromRGB(168, 85, 247), Tint = Color3.fromRGB(255, 255, 255), Sat = 0.04, Con = 0.04 },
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
		e.Enabled = false; e.Rate = baseRate; e.Lifetime = NumberRange.new(5.0, 8.0); e.Speed = NumberRange.new(1.5, 3.5)
		e.SpreadAngle = Vector2.new(180, 20); e.Drag = 0.4; e.RotSpeed = NumberRange.new(-15, 15); e.Rotation = NumberRange.new(0, 360)
		e.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 6), NumberSequenceKeypoint.new(0.5, 14), NumberSequenceKeypoint.new(1, 10) })
		e.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.35, 0.84), NumberSequenceKeypoint.new(0.7, 0.86), NumberSequenceKeypoint.new(1, 1) })
		e.Color = ColorSequence.new(Color3.fromRGB(205, 218, 235))
		e.Parent = parent
		table.insert(FX.fogEmitters, { Emitter = e, BaseRate = baseRate })
	end

	local snowSeq = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.18, 0.32), NumberSequenceKeypoint.new(0.82, 0.24), NumberSequenceKeypoint.new(1, 0) })
	createSnow(FX.nearVol, 170, snowSeq, 4.5, 8.5)
	createSnow(FX.nearVol, 150, NumberSequence.new(0.14), 7.5, 12.0)
	createSnow(FX.farVol, 320, snowSeq, 5.0, 9.0)
	createLeaves(FX.nearVol, 50)
	createLeaves(FX.farVol, 90)
	createFogMist(FX.nearVol, 22)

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

	function AssetLoader.Load(assetId)
		local key = tostring(assetId)
		local cached = AssetLoader.Cache[key]
		if cached then
			return cached:Clone()
		end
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
			local a0 = Instance.new("Attachment"); a0.Position = Vector3.new(0, sz * 0.4, 0); a0.Parent = primary
			local a1 = Instance.new("Attachment"); a1.Position = Vector3.new(0, -sz * 0.4, 0); a1.Parent = primary
			tr = Instance.new("Trail")
			tr.Attachment0 = a0; tr.Attachment1 = a1; tr.FaceCamera = true; tr.LightEmission = 0.9; tr.Lifetime = 0.28; tr.MinLength = 0.04
			tr.Color = ColorSequence.new(Color3.fromRGB(168, 85, 247), Color3.fromRGB(236, 72, 153))
			tr.WidthScale = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.85), NumberSequenceKeypoint.new(1, 0) })
			tr.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.22), NumberSequenceKeypoint.new(1, 1) })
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
	-- CS2 1ST-PERSON VIEWMODEL (ДУАЛ-ПЕРЧАТКИ + КЕРАМБИТ / БАБОЧКА / M9)
	-- ==========================================
	local CS_GLOVE_PRESETS = {
		pandora        = { Sleeve = Color3.fromRGB(26, 24, 38), Primary = Color3.fromRGB(118, 56, 214), Accent = Color3.fromRGB(168, 85, 247), Palm = Color3.fromRGB(22, 22, 30), Knuckle = Color3.fromRGB(46, 34, 82), Strap = Color3.fromRGB(82, 40, 152) },
		vice           = { Sleeve = Color3.fromRGB(26, 28, 38), Primary = Color3.fromRGB(238, 70, 166), Accent = Color3.fromRGB(45, 212, 224), Palm = Color3.fromRGB(24, 26, 34), Knuckle = Color3.fromRGB(45, 212, 224), Strap = Color3.fromRGB(238, 70, 166) },
		crimson        = { Sleeve = Color3.fromRGB(22, 22, 26), Primary = Color3.fromRGB(198, 28, 38), Accent = Color3.fromRGB(238, 58, 68), Palm = Color3.fromRGB(20, 20, 24), Knuckle = Color3.fromRGB(48, 48, 56), Strap = Color3.fromRGB(145, 22, 30) },
		superconductor = { Sleeve = Color3.fromRGB(28, 32, 42), Primary = Color3.fromRGB(104, 118, 140), Accent = Color3.fromRGB(56, 189, 248), Palm = Color3.fromRGB(24, 28, 36), Knuckle = Color3.fromRGB(56, 189, 248), Strap = Color3.fromRGB(70, 86, 110) },
		fade           = { Sleeve = Color3.fromRGB(26, 24, 34), Primary = Color3.fromRGB(236, 72, 153), Accent = Color3.fromRGB(251, 191, 36), Palm = Color3.fromRGB(22, 22, 28), Knuckle = Color3.fromRGB(139, 92, 246), Strap = Color3.fromRGB(168, 85, 247) },
		nocts          = { Sleeve = Color3.fromRGB(20, 20, 24), Primary = Color3.fromRGB(28, 28, 34), Accent = Color3.fromRGB(74, 78, 90), Palm = Color3.fromRGB(16, 16, 20), Knuckle = Color3.fromRGB(46, 48, 58), Strap = Color3.fromRGB(34, 36, 44) },
	}

	local vmArmMdl = Instance.new("Model")
	vmArmMdl.Name = "NullVisuals_VmArm"
	vmArmMdl.Parent = NV.FX.visualFolder

	local csKnifeMdl = Instance.new("Model")
	csKnifeMdl.Name = "NullVisuals_CSKnife"
	csKnifeMdl.Parent = NV.FX.visualFolder

	local function makeVmPart(parent, pName, sz, mat, ref)
		local p = Instance.new("Part")
		p.Name = pName
		p.Size = sz
		p.Material = mat or Enum.Material.SmoothPlastic
		p.Reflectance = ref or 0
		p.Anchored = true
		p.CanCollide = false
		p.CanQuery = false
		p.CanTouch = false
		p.CastShadow = false
		p.Transparency = 1
		p.CFrame = CFrame.new(0, -10000, 0)
		p.Parent = parent
		return p
	end

	local function buildCSArm(sideSign)
		local prefix = (sideSign == 1) and "R_" or "L_"
		local items = {}
		local function addItem(name, sz, cf, role, mat, ref, fixedCol)
			local p = makeVmPart(vmArmMdl, prefix .. name, sz, mat, ref)
			table.insert(items, { Part = p, BaseSize = sz, LocalCF = cf, Role = role, Mat = mat or Enum.Material.SmoothPlastic, FixedCol = fixedCol })
			return p
		end

		-- Рукав + манжета + ремешок перчатки + основа ладони + спинка с рисунком
		addItem("Sleeve",       Vector3.new(0.34, 0.30, 1.15), CFrame.new(0.08 * sideSign, -0.09, 1.04) * CFrame.Angles(math.rad(-6), math.rad(6 * sideSign), 0), "Sleeve", Enum.Material.Fabric)
		addItem("SleeveCuff",   Vector3.new(0.32, 0.27, 0.14), CFrame.new(0.02 * sideSign, -0.03, 0.46), "Sleeve", Enum.Material.Fabric)
		addItem("Wrist",        Vector3.new(0.25, 0.17, 0.12), CFrame.new(0, -0.01, 0.34), "Palm", Enum.Material.SmoothPlastic)
		addItem("Strap",        Vector3.new(0.29, 0.18, 0.085), CFrame.new(0, 0.005, 0.25), "Strap", Enum.Material.Fabric)
		addItem("Buckle",       Vector3.new(0.065, 0.024, 0.055), CFrame.new(0.06 * sideSign, 0.096, 0.25), "Fixed", Enum.Material.Metal, 0.35, Color3.fromRGB(48, 52, 62))
		addItem("Palm",         Vector3.new(0.28, 0.155, 0.33), CFrame.new(0, 0, 0.04), "Palm", Enum.Material.Fabric)
		addItem("BackPlate",    Vector3.new(0.27, 0.042, 0.30), CFrame.new(0, 0.084, 0.04), "Primary", Enum.Material.Fabric)
		addItem("AccentStripe", Vector3.new(0.17, 0.022, 0.23), CFrame.new(0.015 * sideSign, 0.098, 0.04) * CFrame.Angles(0, math.rad(-14 * sideSign), 0), "Accent", Enum.Material.SmoothPlastic)

		-- 4 формованных костяшки на тыльной стороне перчатки
		for i = 1, 4 do
			local kx = (-0.092 + (i - 1) * 0.061) * sideSign
			addItem("Knuckle" .. i, Vector3.new(0.052, 0.048, 0.080), CFrame.new(kx, 0.092, -0.095), "Knuckle", Enum.Material.SmoothPlastic, 0.1)
		end

		-- 4 пальца (правая рука в хвате ножа, левая чуть расслаблена)
		local fCurl1 = (sideSign == 1) and -44 or -24
		local fCurl2 = (sideSign == 1) and -92 or -54
		for i = 1, 4 do
			local fx = (-0.092 + (i - 1) * 0.061) * sideSign
			local len1 = (i == 4) and 0.115 or 0.135
			addItem("F" .. i .. "A", Vector3.new(0.054, 0.054, len1), CFrame.new(fx, 0.032, -0.17) * CFrame.Angles(math.rad(fCurl1), 0, 0), "Primary", Enum.Material.Fabric)
			addItem("F" .. i .. "B", Vector3.new(0.048, 0.048, len1 * 0.85), CFrame.new(fx, (sideSign == 1) and -0.048 or -0.022, -0.22) * CFrame.Angles(math.rad(fCurl2), 0, 0), "Palm", Enum.Material.SmoothPlastic)
		end

		-- Большой палец (2 фаланги)
		addItem("ThumbA", Vector3.new(0.064, 0.062, 0.14), CFrame.new(-0.145 * sideSign, 0.015, -0.045) * CFrame.Angles(math.rad(-16), math.rad(26 * sideSign), math.rad(-20 * sideSign)), "Primary", Enum.Material.Fabric)
		addItem("ThumbB", Vector3.new(0.056, 0.054, 0.11), CFrame.new(-0.185 * sideSign, -0.015, -0.135) * CFrame.Angles(math.rad(-24), math.rad(14 * sideSign), 0), "Palm", Enum.Material.SmoothPlastic)

		-- Тактические часы на левом запястье
		if sideSign == -1 then
			addItem("WatchCase", Vector3.new(0.095, 0.028, 0.095), CFrame.new(0, 0.096, 0.33), "Fixed", Enum.Material.Metal, 0.45, Color3.fromRGB(36, 40, 48))
			addItem("WatchDial", Vector3.new(0.072, 0.012, 0.072), CFrame.new(0, 0.108, 0.33), "Accent", Enum.Material.Glass, 0.25)
		end

		return { Items = items }
	end

	local armL = buildCSArm(-1)
	local armR = buildCSArm(1)

	-- Скульптурные CS2 ножи (Karambit, Butterfly с 2 подвижными рукоятями, M9 с зубцами и долом)
	local csKnives = {}
	local function addKPart(list, name, sz, cf, role, mat, ref, fixedCol)
		local p = makeVmPart(csKnifeMdl, name, sz, mat, ref)
		table.insert(list, { Part = p, BaseSize = sz, LocalCF = cf, Role = role, Mat = mat or Enum.Material.Metal, FixedCol = fixedCol })
		return p
	end

	-- 1) KARAMBIT (pivot at index finger ring)
	do
		local items = {}
		local ringSegs = 6
		for s = 1, ringSegs do
			local a = ((s - 1) / ringSegs) * math.pi * 2
			local rPos = Vector3.new(0, math.sin(a) * 0.046, math.cos(a) * 0.046)
			addKPart(items, "KRing" .. s, Vector3.new(0.026, 0.050, 0.024), CFrame.new(rPos) * CFrame.Angles(-a, 0, 0), "Steel", Enum.Material.Metal, 0.5)
		end
		addKPart(items, "KGrip1", Vector3.new(0.036, 0.095, 0.052), CFrame.new(0, -0.075, -0.010) * CFrame.Angles(math.rad(-14), 0, 0), "Grip", Enum.Material.SmoothPlastic, 0.05, Color3.fromRGB(24, 24, 30))
		addKPart(items, "KGrip2", Vector3.new(0.038, 0.105, 0.056), CFrame.new(0, -0.165, -0.042) * CFrame.Angles(math.rad(-26), 0, 0), "Grip", Enum.Material.SmoothPlastic, 0.05, Color3.fromRGB(24, 24, 30))
		addKPart(items, "KGrip3", Vector3.new(0.034, 0.070, 0.052), CFrame.new(0, -0.225, -0.092) * CFrame.Angles(math.rad(-44), 0, 0), "Steel", Enum.Material.Metal, 0.4)
		addKPart(items, "KBlade1", Vector3.new(0.018, 0.078, 0.125), CFrame.new(0, -0.238, -0.185) * CFrame.Angles(math.rad(16), 0, 0), "Blade", Enum.Material.Metal, 0.45)
		addKPart(items, "KBlade2", Vector3.new(0.016, 0.068, 0.120), CFrame.new(0, -0.195, -0.290) * CFrame.Angles(math.rad(34), 0, 0), "Blade", Enum.Material.Metal, 0.45)
		addKPart(items, "KBlade3", Vector3.new(0.014, 0.052, 0.115), CFrame.new(0, -0.118, -0.378) * CFrame.Angles(math.rad(52), 0, 0), "Blade", Enum.Material.Metal, 0.45)
		addKPart(items, "KBlade4", Vector3.new(0.010, 0.032, 0.095), CFrame.new(0, -0.025, -0.440) * CFrame.Angles(math.rad(68), 0, 0), "Bevel", Enum.Material.Metal, 0.65)
		local trP0 = addKPart(items, "KTrail0", Vector3.new(0.02, 0.02, 0.02), CFrame.new(0, 0.01, -0.46), "Hidden")
		local trP1 = addKPart(items, "KTrail1", Vector3.new(0.02, 0.02, 0.02), CFrame.new(0, -0.20, -0.24), "Hidden")
		csKnives.karambit = {
			Items = items,
			GripOffset = CFrame.new(-0.07, 0.02, -0.175) * CFrame.Angles(math.rad(10), math.rad(-14), math.rad(-10)),
			TrailP0 = trP0,
			TrailP1 = trP1,
		}
	end

	-- 2) BUTTERFLY KNIFE (central blade + independently articulating SafeHandle & BiteHandle)
	do
		local items = {}
		local safeItems, biteItems = {}, {}
		addKPart(items, "BBlade1", Vector3.new(0.016, 0.072, 0.25), CFrame.new(0, 0, -0.155) * CFrame.Angles(math.rad(4), 0, 0), "Blade", Enum.Material.Metal, 0.48)
		addKPart(items, "BBlade2", Vector3.new(0.014, 0.058, 0.18), CFrame.new(0, 0.022, -0.345) * CFrame.Angles(math.rad(14), 0, 0), "Blade", Enum.Material.Metal, 0.48)
		addKPart(items, "BBlade3", Vector3.new(0.010, 0.032, 0.11), CFrame.new(0, 0.056, -0.455) * CFrame.Angles(math.rad(24), 0, 0), "Bevel", Enum.Material.Metal, 0.65)
		addKPart(items, "BEdge1",  Vector3.new(0.010, 0.018, 0.24), CFrame.new(0, -0.036, -0.160) * CFrame.Angles(math.rad(4), 0, 0), "Bevel", Enum.Material.Metal, 0.65)
		addKPart(items, "BPivot",  Vector3.new(0.060, 0.055, 0.055), CFrame.new(0, 0, -0.025), "Steel", Enum.Material.Metal, 0.5)

		addKPart(safeItems, "BSafeTop",  Vector3.new(0.018, 0.026, 0.34), CFrame.new(0, 0.020, -0.185), "Grip", Enum.Material.Metal, 0.28, Color3.fromRGB(30, 32, 40))
		addKPart(safeItems, "BSafeBot",  Vector3.new(0.018, 0.024, 0.34), CFrame.new(0, -0.020, -0.185), "Grip", Enum.Material.Metal, 0.28, Color3.fromRGB(30, 32, 40))
		addKPart(safeItems, "BSafeInl",  Vector3.new(0.020, 0.016, 0.24), CFrame.new(0, 0, -0.185), "Blade", Enum.Material.Metal, 0.45)
		addKPart(safeItems, "BSafeEnd",  Vector3.new(0.022, 0.056, 0.038), CFrame.new(0, 0, -0.355), "Steel", Enum.Material.Metal, 0.5)

		addKPart(biteItems, "BBiteTop",  Vector3.new(0.018, 0.026, 0.34), CFrame.new(0, 0.020, -0.185), "Grip", Enum.Material.Metal, 0.28, Color3.fromRGB(30, 32, 40))
		addKPart(biteItems, "BBiteBot",  Vector3.new(0.018, 0.024, 0.34), CFrame.new(0, -0.020, -0.185), "Grip", Enum.Material.Metal, 0.28, Color3.fromRGB(30, 32, 40))
		addKPart(biteItems, "BBiteInl",  Vector3.new(0.020, 0.016, 0.24), CFrame.new(0, 0, -0.185), "Blade", Enum.Material.Metal, 0.45)
		addKPart(biteItems, "BBiteLatch", Vector3.new(0.024, 0.056, 0.052), CFrame.new(0, 0, -0.360), "Bevel", Enum.Material.Metal, 0.6)

		local trP0 = addKPart(items, "BTrail0", Vector3.new(0.02, 0.02, 0.02), CFrame.new(0, 0.06, -0.49), "Hidden")
		local trP1 = addKPart(items, "BTrail1", Vector3.new(0.02, 0.02, 0.02), CFrame.new(0, 0, -0.18), "Hidden")
		csKnives.butterfly = {
			Items = items,
			SafeItems = safeItems,
			BiteItems = biteItems,
			SafePivotCF = CFrame.new(-0.020, 0, -0.02),
			BitePivotCF = CFrame.new(0.020, 0, -0.02),
			GripOffset = CFrame.new(-0.02, 0.015, -0.29) * CFrame.Angles(math.rad(-22), math.rad(14), math.rad(-14)),
			TrailP0 = trP0,
			TrailP1 = trP1,
		}
	end

	-- 3) M9 BAYONET (heavy bowie blade, fuller, sawback spine, guard + muzzle ring)
	do
		local items = {}
		addKPart(items, "MPommel",  Vector3.new(0.068, 0.078, 0.048), CFrame.new(0, 0, 0.165), "Steel", Enum.Material.Metal, 0.45)
		addKPart(items, "MGrip",    Vector3.new(0.062, 0.076, 0.245), CFrame.new(0, 0, 0.025), "Grip", Enum.Material.SmoothPlastic, 0.06, Color3.fromRGB(22, 24, 28))
		addKPart(items, "MGuard",   Vector3.new(0.072, 0.155, 0.032), CFrame.new(0, 0.012, -0.105), "Steel", Enum.Material.Metal, 0.45)
		addKPart(items, "MRing",    Vector3.new(0.048, 0.048, 0.034), CFrame.new(0, 0.095, -0.105), "Steel", Enum.Material.Metal, 0.5)
		addKPart(items, "MBlade",   Vector3.new(0.026, 0.105, 0.420), CFrame.new(0, 0.010, -0.325), "Blade", Enum.Material.Metal, 0.48)
		addKPart(items, "MTip",     Vector3.new(0.020, 0.072, 0.145), CFrame.new(0, -0.004, -0.565) * CFrame.Angles(math.rad(-14), 0, 0), "Blade", Enum.Material.Metal, 0.52)
		addKPart(items, "MFuller",  Vector3.new(0.030, 0.024, 0.300), CFrame.new(0, 0.016, -0.295), "Grip", Enum.Material.Metal, 0.2, Color3.fromRGB(18, 20, 26))
		addKPart(items, "MBevel",   Vector3.new(0.014, 0.022, 0.440), CFrame.new(0, -0.048, -0.335), "Bevel", Enum.Material.Metal, 0.7)
		for t = 1, 5 do
			addKPart(items, "MTooth" .. t, Vector3.new(0.022, 0.024, 0.026), CFrame.new(0, 0.068, -0.175 - (t - 1) * 0.056) * CFrame.Angles(math.rad(-25), 0, 0), "Steel", Enum.Material.Metal, 0.5)
		end
		local trP0 = addKPart(items, "MTrail0", Vector3.new(0.02, 0.02, 0.02), CFrame.new(0, 0.01, -0.60), "Hidden")
		local trP1 = addKPart(items, "MTrail1", Vector3.new(0.02, 0.02, 0.02), CFrame.new(0, -0.02, -0.24), "Hidden")
		csKnives.m9 = {
			Items = items,
			GripOffset = CFrame.new(-0.02, -0.01, -0.17) * CFrame.Angles(math.rad(-20), math.rad(14), math.rad(-10)),
			TrailP0 = trP0,
			TrailP1 = trP1,
		}
	end

	-- Один чистый Trail для активного CS2 ножа
	local csTrailAtt0 = Instance.new("Attachment"); csTrailAtt0.Name = "CS_T0"
	local csTrailAtt1 = Instance.new("Attachment"); csTrailAtt1.Name = "CS_T1"
	local csBladeTrail = Instance.new("Trail")
	csBladeTrail.Attachment0 = csTrailAtt0
	csBladeTrail.Attachment1 = csTrailAtt1
	csBladeTrail.FaceCamera = true
	csBladeTrail.LightEmission = 0.72
	csBladeTrail.Lifetime = 0.14
	csBladeTrail.MinLength = 0.03
	csBladeTrail.WidthScale = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.65), NumberSequenceKeypoint.new(1, 0) })
	csBladeTrail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.32), NumberSequenceKeypoint.new(1, 1) })
	csBladeTrail.Enabled = false
	csBladeTrail.Parent = csKnifeMdl

	local vmArmVisible = false
	Cosm.ActiveCSKnife = nil
	Cosm.CSKnifeModel = csKnifeMdl
	Cosm.VmArm = {
		Model = vmArmMdl,
	}

	local function hidePartList(list)
		for _, item in ipairs(list) do
			item.Part.Transparency = 1
			item.Part.CFrame = CFrame.new(0, -10000, 0)
		end
	end

	local function hideAllCSKnives()
		for _, k in pairs(csKnives) do
			hidePartList(k.Items)
			if k.SafeItems then hidePartList(k.SafeItems) end
			if k.BiteItems then hidePartList(k.BiteItems) end
		end
		csBladeTrail.Enabled = false
		Cosm.ActiveCSKnife = nil
	end

	local function applyArmList(armData, armOriginCF, s, glove, accent)
		local shaderOn = state.shaderHands
		for _, item in ipairs(armData.Items) do
			local p = item.Part
			p.Size = item.BaseSize * s
			local pos = item.LocalCF.Position * s
			p.CFrame = armOriginCF * CFrame.new(pos) * (item.LocalCF - item.LocalCF.Position)
			if shaderOn then
				p.Material = Enum.Material.ForceField
				p.Color = accent
				p.Transparency = (item.Role == "Palm" or item.Role == "Knuckle") and 0.25 or 0.15
			else
				p.Material = item.Mat
				p.Transparency = 0
				if item.Role == "Fixed" then
					p.Color = item.FixedCol
				else
					p.Color = glove[item.Role] or glove.Palm
				end
			end
		end
	end

	local function applyKnifeList(list, worldCF, s, accent)
		local bladeCol = accent
		local bevelCol = accent:Lerp(Color3.new(1, 1, 1), 0.58)
		local steelCol = Color3.fromRGB(162, 170, 184)
		for _, item in ipairs(list) do
			local p = item.Part
			p.Size = item.BaseSize * s
			local pos = item.LocalCF.Position * s
			p.CFrame = worldCF * CFrame.new(pos) * (item.LocalCF - item.LocalCF.Position)
			if item.Role == "Hidden" then
				p.Transparency = 1
			elseif state.shaderHands then
				p.Material = Enum.Material.ForceField
				p.Color = accent
				p.Transparency = 0.14
			else
				p.Material = item.Mat
				p.Transparency = 0
				if item.Role == "Blade" then
					p.Color = bladeCol
				elseif item.Role == "Bevel" then
					p.Color = bevelCol
				elseif item.Role == "Steel" then
					p.Color = steelCol
				elseif item.Role == "Grip" then
					p.Color = item.FixedCol or Color3.fromRGB(24, 24, 30)
				end
			end
		end
	end

	function Cosm.updateCSViewmodel(visible, camCF, kStyle, animData, sc, accent)
		if not visible or not camCF then
			if vmArmVisible or Cosm.ActiveCSKnife then
				vmArmVisible = false
				hidePartList(armL.Items)
				hidePartList(armR.Items)
				hideAllCSKnives()
			end
			return false
		end

		vmArmVisible = true
		local s = sc or 1.0
		local col = accent or BRAND_PURPLE
		local glove = CS_GLOVE_PRESETS[state.csGloves] or CS_GLOVE_PRESETS.pandora
		local offX, offY, offZ = (state.vmOffsetX or 0), (state.vmOffsetY or 0), (state.vmOffsetZ or 0)
		local swayCF = (animData and animData.SwayCF) or CFrame.new()
		local bobCF = (animData and animData.BobCF) or CFrame.new()
		local rightAnim = (animData and animData.RightArmCF) or CFrame.new()
		local leftAnim = (animData and animData.LeftArmCF) or CFrame.new()

		local leftArmCF = camCF
			* CFrame.new(-0.72 - offX * 0.25, -0.58 + offY * 0.35, -1.32 + offZ * 0.35)
			* CFrame.Angles(math.rad(-10), math.rad(-18), math.rad(-14))
			* swayCF * bobCF * leftAnim
		local rightArmCF = camCF
			* CFrame.new(0.56 + offX, -0.52 + offY, -1.42 + offZ)
			* CFrame.Angles(math.rad(-8), math.rad(14), math.rad(12))
			* swayCF * bobCF * rightAnim

		applyArmList(armL, leftArmCF, s, glove, col)
		applyArmList(armR, rightArmCF, s, glove, col)

		local kDef = kStyle and csKnives[kStyle] or nil
		if not kDef then
			hideAllCSKnives()
			return false
		end

		if Cosm.ActiveCSKnife ~= kStyle then
			hideAllCSKnives()
			Cosm.ActiveCSKnife = kStyle
		end

		local gripScaled = CFrame.new(kDef.GripOffset.Position * s) * (kDef.GripOffset - kDef.GripOffset.Position)
		local knifeWorldCF = rightArmCF * gripScaled * ((animData and animData.KnifeCF) or CFrame.new())
		applyKnifeList(kDef.Items, knifeWorldCF, s, col)

		if kStyle == "butterfly" and kDef.SafeItems and kDef.BiteItems then
			local safeA = (animData and animData.SafeAngle) or math.pi
			local biteA = (animData and animData.BiteAngle) or -math.pi
			local spCF = CFrame.new(kDef.SafePivotCF.Position * s) * (kDef.SafePivotCF - kDef.SafePivotCF.Position)
			local bpCF = CFrame.new(kDef.BitePivotCF.Position * s) * (kDef.BitePivotCF - kDef.BitePivotCF.Position)
			applyKnifeList(kDef.SafeItems, knifeWorldCF * spCF * CFrame.Angles(0, safeA, 0), s, col)
			applyKnifeList(kDef.BiteItems, knifeWorldCF * bpCF * CFrame.Angles(0, biteA, 0), s, col)
		end

		if kDef.TrailP0 and kDef.TrailP1 then
			csTrailAtt0.Parent = kDef.TrailP0
			csTrailAtt1.Parent = kDef.TrailP1
			csBladeTrail.Parent = kDef.TrailP0
			csBladeTrail.Color = ColorSequence.new(col:Lerp(Color3.new(1, 1, 1), 0.5), col)
			csBladeTrail.Enabled = (animData and animData.TrailOn == true) or false
		end

		return true
	end

	function Cosm.updateVmArm(visible)
		if not visible then
			Cosm.updateCSViewmodel(false)
		end
	end

	function Cosm.setFirstPerson(enable)
		state.fpViewmodel = (enable == true)
		if state.fpViewmodel then
			pcall(function()
				player.CameraMinZoomDistance = 0.5
				player.CameraMaxZoomDistance = 0.5
			end)
			if state.cosmHand == "none" then
				state.cosmHand = "karambit"
				Cosm.rebuild()
			elseif Cosm.Slots.Hand then
				Cosm.DrawTimer = 0.72
			end
		else
			pcall(function()
				if NV.Orig.Camera then
					player.CameraMinZoomDistance = NV.Orig.Camera.MinZoom
					player.CameraMaxZoomDistance = NV.Orig.Camera.MaxZoom
					player.CameraMode = NV.Orig.Camera.CameraMode
				end
			end)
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

	function Cosm.rebuild()
		cosmBuildGen += 1
		local myGen = cosmBuildGen
		for k in pairs(Cosm.Slots) do clearCosmSlot(k) end
		cosmFolder:ClearAllChildren()
		Cosm.LastAccent = nil

		local char = localRig.Char
		if not char then return end
		local baseScale = state.cosmScale * (state.miniChar and 0.58 or 1.0)
		local isR6 = localRig.IsR6

		local function spawnSlot(slotKey, cfg, addTrail, isWing, isBlackHole)
			if not cfg then return end
			if cfg.ProceduralOrb then
				local boneName = isR6 and (cfg.R6Bone or cfg.Bone) or cfg.Bone
				local targetBone = char:FindFirstChild(boneName) or localRig.Torso
				if not targetBone then return end

				local accent = resolveCosmColor(os.clock())
				local sc = baseScale * (cfg.Scale or 1.0)
				local mdl = Instance.new("Model")
				mdl.Name = "NullCosm_ShoulderOrb"

				local core = Instance.new("Part")
				core.Name = "OrbCore"
				core.Shape = Enum.PartType.Ball
				core.Size = Vector3.new(0.46, 0.46, 0.46) * sc
				core.Material = Enum.Material.SmoothPlastic
				core.Color = Color3.fromRGB(16, 12, 26)
				core.Reflectance = 0.25
				core.Anchored = false; core.CanCollide = false; core.CanQuery = false; core.CanTouch = false; core.Massless = true; core.CastShadow = false
				core.Parent = mdl

				local ringPart = Instance.new("Part")
				ringPart.Name = "OrbRing"
				ringPart.Size = Vector3.new(1, 1, 1)
				ringPart.CFrame = core.CFrame * CFrame.Angles(math.rad(22), 0, math.rad(-14))
				ringPart.Material = Enum.Material.Glass
				ringPart.Color = accent
				ringPart.Transparency = 0.42
				ringPart.Anchored = false; ringPart.CanCollide = false; ringPart.CanQuery = false; ringPart.CanTouch = false; ringPart.Massless = true; ringPart.CastShadow = false
				local rMesh = Instance.new("SpecialMesh")
				rMesh.MeshType = Enum.MeshType.Sphere
				rMesh.Scale = Vector3.new(0.86, 0.08, 0.86) * sc
				rMesh.Parent = ringPart
				ringPart.Parent = mdl

				mdl.PrimaryPart = core
				local off = (isR6 and cfg.R6Offset) and cfg.R6Offset or cfg.Offset
				local scaledOff = CFrame.new(off.Position * baseScale) * (off - off.Position)
				local slot = AssetLoader.AttachMotor(mdl, targetBone, scaledOff, accent, false, false, slotKey)
				if slot then
					slot.Config = cfg
					slot.RingPart = ringPart
					local pe = Instance.new("ParticleEmitter")
					pe.Rate = 12; pe.Lifetime = NumberRange.new(0.7, 1.3); pe.Speed = NumberRange.new(0.25, 0.8)
					pe.SpreadAngle = Vector2.new(180, 180); pe.LightEmission = 0.85; pe.Drag = 1.5
					pe.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.10), NumberSequenceKeypoint.new(1, 0) })
					pe.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.25), NumberSequenceKeypoint.new(1, 1) })
					pe.Color = ColorSequence.new(accent:Lerp(Color3.new(1, 1, 1), 0.35), accent)
					pe.Parent = core
					slot.OrbEmitter = pe
					Cosm.Slots[slotKey] = slot
				end
				return
			end
			task.spawn(function()
				local raw = AssetLoader.Load(cfg.Id)
				if myGen ~= cosmBuildGen or not localRig.Char or localRig.Char ~= char then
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
				if myGen ~= cosmBuildGen or not targetBone.Parent then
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
					Cosm.Slots[slotKey] = slot
					if cfg.IsCSKnife or cfg.Balisong then Cosm.DrawTimer = 0.72 end
					if isBlackHole and model.PrimaryPart then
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

		if state.cosmWings ~= "none" then spawnSlot("Wings", CosmeticAssets.Wings[state.cosmWings], false, true, false) end
		if state.cosmHat ~= "none" then spawnSlot("Hats", CosmeticAssets.Hats[state.cosmHat], false, false, state.cosmHat == "blackhole_halo") end
		if state.cosmShoulder ~= "none" then spawnSlot("Shoulder", CosmeticAssets.Shoulder[state.cosmShoulder], false, false, false) end
		if state.cosmBack ~= "none" then spawnSlot("Back", CosmeticAssets.Back[state.cosmBack], false, false, false) end
		if state.cosmHand ~= "none" then spawnSlot("Hand", CosmeticAssets.Hand[state.cosmHand], true, false, false) end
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

	function FX.applyAllVisuals()
		local ol = NV.Orig.Lighting
		local meta = NV.Presets.Weather[state.weather]
		local sky = NV.Presets.Sky[state.skyMode]
		local tPreset = NV.Presets.Time[state.timeMode]
		local pal = NV.Presets.Palette[state.palette]
		local ti = TweenInfo.new(0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)

		if state.timeMode == "keep" then
			TweenService:Create(Lighting, ti, { ClockTime = ol.ClockTime, Brightness = ol.Brightness * (state.ultraMode and 1.15 or 1.0), Ambient = ol.Ambient, OutdoorAmbient = ol.OutdoorAmbient }):Play()
		else
			TweenService:Create(Lighting, ti, { ClockTime = tPreset.ClockTime, Brightness = tPreset.Brightness * (state.ultraMode and 1.15 or 1.0), Ambient = tPreset.Ambient, OutdoorAmbient = tPreset.Outdoor }):Play()
		end

		FX.clouds.Enabled = true
		TweenService:Create(FX.clouds, ti, { Cover = sky.Cover, Density = sky.Density, Color = sky.Color }):Play()

		local isFog = (state.weather == "Fog")
		TweenService:Create(FX.atmosphere, ti, { Density = isFog and 0.68 or sky.AtmoDens, Haze = isFog and 6.5 or sky.AtmoHaze, Offset = isFog and 0.15 or 0.25, Color = isFog and Color3.fromRGB(195, 210, 230) or sky.Color, Glare = state.ultraMode and 0.45 or 0.08 }):Play()
		Lighting.FogStart = isFog and 12 or ol.FogStart
		Lighting.FogEnd = isFog and 145 or ol.FogEnd

		Lighting.EnvironmentSpecularScale = state.ultraMode and 1.0 or ol.EnvironmentSpecularScale
		Lighting.EnvironmentDiffuseScale = state.ultraMode and 1.0 or ol.EnvironmentDiffuseScale
		Lighting.ShadowSoftness = state.ultraMode and 0.15 or ol.ShadowSoftness
		Lighting.ExposureCompensation = state.ultraMode and 0.16 or ol.ExposureCompensation

		TweenService:Create(FX.colorCorrection, ti, { TintColor = pal.Tint, Saturation = pal.Sat + (state.ultraMode and 0.28 or 0), Contrast = pal.Con + (state.ultraMode and 0.14 or 0) }):Play()
		FX.colorCorrection.Brightness = state.gamma

		FX.bloom.Enabled = state.softBloom or state.ultraMode or state.playerGlow or state.orbitTrails or state.espEnabled or state.cosmWings ~= "none" or state.cosmHat ~= "none" or state.cosmBack ~= "none" or state.cosmHand ~= "none"
		FX.bloom.Intensity = state.ultraMode and 0.72 or (state.softBloom and 0.52 or 0.25)
		FX.bloom.Size = state.ultraMode and 30 or 24
		FX.bloom.Threshold = state.ultraMode and 0.92 or 1.05
		FX.sunRays.Intensity = state.ultraMode and 0.24 or 0.08
		FX.depthOfField.Enabled = state.ultraMode

		if state.starrySky then
			if not FX.starSky or not FX.starSky.Parent then
				FX.starSky = Instance.new("Sky"); FX.starSky.Name = "NullVisuals_StarSky"; FX.starSky.StarCount = 5000; FX.starSky.CelestialBodiesShown = true; FX.starSky.Parent = Lighting
			end
		elseif FX.starSky then FX.starSky:Destroy(); FX.starSky = nil end

		for _, item in ipairs(FX.snowEmitters) do item.Emitter.Enabled = (state.weather == "Snow"); item.Emitter.Rate = item.BaseRate * state.density end
		for _, item in ipairs(FX.leafEmitters) do item.Emitter.Enabled = (state.weather == "Leaves"); item.Emitter.Rate = item.BaseRate * state.density end
		for _, item in ipairs(FX.fogEmitters) do item.Emitter.Enabled = isFog; item.Emitter.Rate = item.BaseRate * state.density end

		FX.ambientEmitter.Enabled = state.particles; FX.ambientEmitter.Color = meta.AmbientColor
		FX.playerHighlight.Enabled = state.playerGlow; FX.playerHighlight.OutlineColor = meta.Accent
		FX.playerLight.Enabled = state.playerGlow; FX.playerLight.Color = meta.Accent
		for _, o in ipairs(FX.orbitNodes) do o.Trail.Enabled = state.orbitTrails end
		for _, b in ipairs(FX.auroraBands) do b.Beam.Enabled = state.aurora end

		FX.bhCore.Transparency = state.blackHole and 0 or 1
		FX.bhPhotonGui.Enabled = state.blackHole
		for _, bm in ipairs(FX.bhDiskBeams) do bm.Enabled = state.blackHole end
		FX.bhSparks.Enabled = state.blackHole

		NV.FPS.applyOptimizations()
	end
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
		U.UltraBtn = ultraBtn
		U.UltraStroke = ultraStroke
		U.UltraTitle = ultraTitle
		U.UltraSub = ultraSub

		local hintBar = Instance.new("Frame"); hintBar.Size = UDim2.new(1, -18, 0, 30); hintBar.Position = UDim2.new(0, 9, 1, -38); hintBar.BackgroundColor3 = UI.CardBg; hintBar.BackgroundTransparency = 0.65; hintBar.BorderSizePixel = 0; hintBar.Parent = sidebar; addCorner(hintBar, 10)
		local hintLbl = Instance.new("TextLabel"); hintLbl.Size = UDim2.new(1, -40, 1, 0); hintLbl.Position = UDim2.fromOffset(10, 0); hintLbl.BackgroundTransparency = 1; hintLbl.TextXAlignment = Enum.TextXAlignment.Left; hintLbl.TextColor3 = UI.Muted; regFont(hintLbl, 10, false); regLoc(hintLbl, "hint"); hintLbl.Parent = hintBar
		local hintKey = Instance.new("TextLabel"); hintKey.Size = UDim2.fromOffset(22, 18); hintKey.Position = UDim2.new(1, -30, 0.5, -9); hintKey.BackgroundColor3 = UI.Track; hintKey.Text = "M"; hintKey.TextColor3 = UI.Text; hintKey.Font = Enum.Font.Code; hintKey.TextSize = 10; hintKey.BorderSizePixel = 0; hintKey.Parent = hintBar; addCorner(hintKey, 6)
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

	local function makeToggleRowCard(parent, order, titleKey, subKey, getVal, onToggle)
		local c = makeCard(parent, 52, order)
		local t = Instance.new("TextLabel"); t.Size = UDim2.new(1, -74, 0, 18); t.Position = UDim2.fromOffset(12, 8); t.BackgroundTransparency = 1; t.TextXAlignment = Enum.TextXAlignment.Left; t.TextColor3 = UI.Text; regFont(t, 12, true); regLoc(t, titleKey); t.Parent = c
		local s = Instance.new("TextLabel"); s.Size = UDim2.new(1, -74, 0, 14); s.Position = UDim2.fromOffset(12, 28); s.BackgroundTransparency = 1; s.TextXAlignment = Enum.TextXAlignment.Left; s.TextColor3 = UI.Muted; regFont(s, 10, false); regLoc(s, subKey); s.Parent = c
		makeSwitch(c, UDim2.new(1, -54, 0.5, -11), getVal, onToggle)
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

local blurCard = makeCard(colVisual, 108, 6)
local bTitle = Instance.new("TextLabel"); bTitle.Size = UDim2.new(1, -70, 0, 18); bTitle.Position = UDim2.fromOffset(12, 10); bTitle.BackgroundTransparency = 1; bTitle.TextXAlignment = Enum.TextXAlignment.Left; bTitle.TextColor3 = UI.Text; regFont(bTitle, 12, true); regLoc(bTitle, "blurTitle"); bTitle.Parent = blurCard
makeSwitch(blurCard, UDim2.new(1, -54, 0, 10), function() return state.motionBlur end, function(v) state.motionBlur = v end)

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
attachSlider(gammaCard, 38, -0.25, 0.35, function() return state.gamma end, function(v) return string.format("%+.2f", v) end, function(v) state.gamma = v; applyAllVisuals() end, gVal)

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
makeToggleRowCard(colVisual, 9, "ribbonTrailTitle", "ribbonTrailSub", function() return state.ribbonTrail end, function(v) state.ribbonTrail = v; if nvExtra.updateRibbonTrail then nvExtra.updateRibbonTrail(v) end end)
makeToggleRowCard(colVisual, 10, "jumpGhostsTitle", "jumpGhostsSub", function() return state.jumpGhosts end, function(v) state.jumpGhosts = v end)
makeToggleRowCard(colVisual, 11, "jumpCircleTitle", "jumpCircleSub", function() return state.jumpCircle end, function(v) state.jumpCircle = v end)
makeToggleRowCard(colVisual, 12, "worldTextTitle", "worldTextSub", function() return state.worldText end, function(v) state.worldText = v end)

local wtCard = makeCard(colVisual, 46, 13)
local wtBox = Instance.new("TextBox")
wtBox.Size = UDim2.new(1, -24, 0, 28); wtBox.Position = UDim2.fromOffset(12, 9)
wtBox.BackgroundColor3 = UI.SubCardBg; wtBox.TextColor3 = UI.Text
wtBox.PlaceholderText = L("worldTextPh"); wtBox.PlaceholderColor3 = UI.Dim
wtBox.Text = state.worldTextLines; wtBox.ClearTextOnFocus = false
wtBox.Font = Enum.Font.GothamMedium; wtBox.TextSize = 11; wtBox.BorderSizePixel = 0; wtBox.Parent = wtCard
addCorner(wtBox, 8); addStroke(wtBox, 0.88)
wtBox.FocusLost:Connect(function()
	local txt = wtBox.Text:gsub("^%s+", ""):gsub("%s+$", "")
	if txt ~= "" then state.worldTextLines = txt end
end)

makeToggleRowCard(colVisual, 14, "screenVignetteTitle", "screenVignetteSub", function() return state.screenVignette end, function(v) state.screenVignette = v end)
end

-- === КОЛОНКА 3: ESP ===
do
local U = NV.UI; local UI = U.Colors; local P = NV.Presets; local uiRefs = U.Refs; local colEsp = U.ColEsp
local makeColHeader, makeCard, regFont, regLoc, addCorner, addStroke, addBounce, attachSlider, makeToggleRowCard, makeSelectorCard = U.makeColHeader, U.makeCard, U.regFont, U.regLoc, U.addCorner, U.addStroke, U.addBounce, U.attachSlider, U.makeToggleRowCard, U.makeSelectorCard
local accentElements = U.AccentElements
local WEATHER_META, ESP_COLOR_PRESETS = P.Weather, P.EspColors
local function refreshUI() if U.refreshUI then U.refreshUI() end end
local applyAllVisuals = NV.FX.applyAllVisuals
makeColHeader(colEsp, "colEsp", "ESP", 1)

makeToggleRowCard(colEsp, 2, "espMasterTitle", "espMasterSub", function() return state.espEnabled end, function(v) state.espEnabled = v; applyAllVisuals() end)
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
}, 3, function(v) state.hitParticleStyle = v end)
makeToggleRowCard(colEsp, 19, "projTrailsTitle", "projTrailsSub", function() return state.projTrails end, function(v) state.projTrails = v end)
makeToggleRowCard(colEsp, 20, "killFxTitle", "killFxSub", function() return state.killFx end, function(v) state.killFx = v end)
makeToggleRowCard(colEsp, 21, "hitSoundTitle", "hitSoundSub", function() return state.hitSound end, function(v) state.hitSound = v end)
end

-- === КОЛОНКА 4: КОСМЕТИКА + ЭМОЦИИ ===
do
local U = NV.UI; local UI = U.Colors; local P = NV.Presets; local uiRefs = U.Refs; local colCosm = U.ColCosm
local makeColHeader, makeCard, regFont, regLoc, addCorner, addStroke, addBounce, attachSlider, makeToggleRowCard, makeSelectorCard = U.makeColHeader, U.makeCard, U.regFont, U.regLoc, U.addCorner, U.addStroke, U.addBounce, U.attachSlider, U.makeToggleRowCard, U.makeSelectorCard
local accentElements = U.AccentElements
local WEATHER_META, COSM_COLOR_PRESETS = P.Weather, P.CosmColors
local function refreshUI() if U.refreshUI then U.refreshUI() end end
local applyAllVisuals = NV.FX.applyAllVisuals
local rebuildCosmetics = NV.Cosm.rebuild
makeColHeader(colCosm, "colCosm", "3D FX", 1)

local function makeCosmSelectorCard(order, titleKey, opts, cols, setKey)
	return makeSelectorCard(colCosm, order, titleKey, opts, cols, function(k)
		setKey(k)
		rebuildCosmetics()
		applyAllVisuals()
	end)
end

uiRefs.cosmWingButtons = makeCosmSelectorCard(2, "cWingsTitle", {
	{ Key = "none", Loc = "cNone" },
	{ Key = "angel", Loc = "cAngel" },
	{ Key = "demon", Loc = "cDemon" },
	{ Key = "cyber", Loc = "cCyber" },
	{ Key = "eclipse", Loc = "cEclipse" },
	{ Key = "astralis", Loc = "cAstralis" },
	{ Key = "spider", Loc = "cSpider" },
}, 4, function(v) state.cosmWings = v end)

uiRefs.cosmHatButtons = makeCosmSelectorCard(3, "cHatTitle", {
	{ Key = "none", Loc = "cNone" },
	{ Key = "halo", Loc = "cHalo" },
	{ Key = "blackhole_halo", Loc = "cBhHalo" },
	{ Key = "crown", Loc = "cCrown" },
	{ Key = "horns", Loc = "cHorns" },
	{ Key = "tophat", Loc = "cTophat" },
}, 3, function(v) state.cosmHat = v end)

uiRefs.cosmShoulderButtons = makeCosmSelectorCard(3.5, "cShoulderTitle", {
	{ Key = "none", Loc = "cNone" },
	{ Key = "demon", Loc = "cShoulderDemon" },
}, 2, function(v) state.cosmShoulder = v end)

uiRefs.cosmBackButtons = makeCosmSelectorCard(4, "cBackTitle", {
	{ Key = "none", Loc = "cNone" },
	{ Key = "scythe", Loc = "cScythe" },
	{ Key = "angelscythe", Loc = "cAngelScythe" },
	{ Key = "katana", Loc = "cKatana" },
	{ Key = "greatsword", Loc = "cGreatsword" },
	{ Key = "rifle", Loc = "cRifle" },
}, 3, function(v) state.cosmBack = v end)

uiRefs.cosmHandButtons = makeCosmSelectorCard(5, "cHandTitle", {
	{ Key = "none", Loc = "cNone" },
	{ Key = "karambit", Loc = "cKarambit" },
	{ Key = "butterfly", Loc = "cButterfly" },
	{ Key = "m9", Loc = "cM9" },
	{ Key = "scythe", Loc = "cScythe" },
	{ Key = "angelscythe", Loc = "cAngelScythe" },
	{ Key = "katana", Loc = "cKatana" },
}, 4, function(v) state.cosmHand = v end)

local cosmActCard = makeCard(colCosm, 48, 8)
local caHolder = Instance.new("Frame"); caHolder.Size = UDim2.new(1, -24, 0, 30); caHolder.Position = UDim2.fromOffset(12, 9); caHolder.BackgroundTransparency = 1; caHolder.Parent = cosmActCard
local caGrid = Instance.new("UIGridLayout"); caGrid.CellSize = UDim2.new(0.5, -4, 1, 0); caGrid.CellPadding = UDim2.fromOffset(8, 0); caGrid.Parent = caHolder

local cInspectBtn = Instance.new("TextButton"); cInspectBtn.BackgroundColor3 = BRAND_PURPLE_DARK; cInspectBtn.TextColor3 = BRAND_PURPLE; cInspectBtn.AutoButtonColor = false; cInspectBtn.BorderSizePixel = 0; regFont(cInspectBtn, 10, true); regLoc(cInspectBtn, "cInspectBtn"); cInspectBtn.Parent = caHolder; addCorner(cInspectBtn, 9); addStroke(cInspectBtn, 0.4, BRAND_PURPLE, 1); addBounce(cInspectBtn)
cInspectBtn.MouseButton1Click:Connect(function()
	if state.cosmHand ~= "none" then
		NV.Cosm.InspectTimer = 1.85
		NV.Cosm.SwingTimer = 0
		NV.Cosm.HeavySwingTimer = 0
	end
end)

local cClearBtn = Instance.new("TextButton"); cClearBtn.BackgroundColor3 = UI.SubCardBg; cClearBtn.TextColor3 = UI.Text; cClearBtn.AutoButtonColor = false; cClearBtn.BorderSizePixel = 0; regFont(cClearBtn, 10, true); regLoc(cClearBtn, "cClearBtn"); cClearBtn.Parent = caHolder; addCorner(cClearBtn, 9); addStroke(cClearBtn, 0.88); addBounce(cClearBtn)
cClearBtn.MouseButton1Click:Connect(function()
	state.cosmWings = "none"; state.cosmHat = "none"; state.cosmBack = "none"; state.cosmHand = "none"; state.cosmShoulder = "none"; state.cosmAutoSpin = false
	NV.Cosm.InspectTimer = 0; NV.Cosm.SwingTimer = 0; NV.Cosm.HeavySwingTimer = 0; NV.Cosm.DrawTimer = 0
	nvExtra.KnifeArmPose = nil
	if NV.Cosm.setFirstPerson then NV.Cosm.setFirstPerson(false) end
	rebuildCosmetics(); applyAllVisuals(); refreshUI()
end)

makeToggleRowCard(colCosm, 9, "cAutoSpinTitle", "cAutoSpinSub", function() return state.cosmAutoSpin end, function(v) state.cosmAutoSpin = v end)
makeToggleRowCard(colCosm, 10, "cWingGlowTitle", "cWingGlowSub", function() return state.cosmWingGlow end, function(v)
	state.cosmWingGlow = v
	if NV.Cosm.applyWingGlow then NV.Cosm.applyWingGlow() end
end)

local cosmStyleCard = makeCard(colCosm, 174, 11)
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
attachSlider(cosmStyleCard, 108, 0.6, 1.6, function() return state.cosmScale end, function(v) return string.format("%d%%", math.floor(v * 100 + 0.5)) end, function(v) state.cosmScale = v; rebuildCosmetics() end, csVal)

local cspTitle = Instance.new("TextLabel"); cspTitle.Size = UDim2.new(0.65, 0, 0, 18); cspTitle.Position = UDim2.fromOffset(12, 126); cspTitle.BackgroundTransparency = 1; cspTitle.TextXAlignment = Enum.TextXAlignment.Left; cspTitle.TextColor3 = UI.Text; regFont(cspTitle, 11, true); regLoc(cspTitle, "cSpinSpeedTitle"); cspTitle.Parent = cosmStyleCard
local cspVal = Instance.new("TextLabel"); cspVal.Size = UDim2.fromOffset(52, 18); cspVal.Position = UDim2.new(1, -64, 0, 126); cspVal.BackgroundColor3 = UI.SubCardBg; cspVal.TextColor3 = WEATHER_META[state.weather].Accent; cspVal.Font = Enum.Font.Code; cspVal.TextSize = 10; cspVal.BorderSizePixel = 0; cspVal.Parent = cosmStyleCard; addCorner(cspVal, 8); table.insert(accentElements, { Obj = cspVal, Prop = "TextColor3" })
attachSlider(cosmStyleCard, 152, 0.4, 3.0, function() return state.cosmSpinSpeed end, function(v) return string.format("%.1fx", v) end, function(v) state.cosmSpinSpeed = v end, cspVal)
makeToggleRowCard(colCosm, 12, "miniCharTitle", "miniCharSub", function() return state.miniChar end, function(v)
	state.miniChar = v
	if nvExtra.applyMiniChar then nvExtra.applyMiniChar(v) end
	rebuildCosmetics()
end)
makeToggleRowCard(colCosm, 13, "petDogTitle", "petDogSub", function() return state.petDog end, function(v)
	state.petDog = v
	if nvExtra.rebuildPetDog then nvExtra.rebuildPetDog(v) end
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
trigBindBtn.MouseButton1Click:Connect(function() M.BindingTarget = "trigger"; refreshUI() end)

local keyBindBtn = Instance.new("TextButton")
uiRefs.keyBindBtn = keyBindBtn
keyBindBtn.BackgroundColor3 = UI.SubCardBg; keyBindBtn.TextColor3 = UI.Text; keyBindBtn.AutoButtonColor = false; keyBindBtn.BorderSizePixel = 0
regFont(keyBindBtn, 10, true); keyBindBtn.Parent = mBindHolder; addCorner(keyBindBtn, 9); addStroke(keyBindBtn, 0.88); addBounce(keyBindBtn)
keyBindBtn.MouseButton1Click:Connect(function() M.BindingTarget = "target"; refreshUI() end)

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
		styleGroup(uiRefs.espColorButtons, state.espColorPreset)
		styleGroup(uiRefs.cosmWingButtons, state.cosmWings)
		styleGroup(uiRefs.cosmHatButtons, state.cosmHat)
		styleGroup(uiRefs.cosmShoulderButtons, state.cosmShoulder)
		styleGroup(uiRefs.cosmBackButtons, state.cosmBack)
		styleGroup(uiRefs.cosmHandButtons, state.cosmHand)
		styleGroup(uiRefs.cosmColorButtons, state.cosmColor)
		if uiRefs.hitPartStyleButtons then styleGroup(uiRefs.hitPartStyleButtons, state.hitParticleStyle) end
		styleGroup(uiRefs.fpsCapButtons, state.fpsCap)
		styleGroup(uiRefs.langButtons, state.lang)
		styleGroup(uiRefs.fontButtons, state.fontSize)
		styleGroup(uiRefs.fontStyleButtons, state.fontStyle)
		styleGroup(uiRefs.macroModeButtons, state.macroMode)
		styleGroup(uiRefs.macroActionButtons, state.macroAction)

		uiRefs.trigBindBtn.Text = (M.BindingTarget == "trigger") and L("macroPressKey") or string.format(L("macroBindTrig"), state.macroTriggerKey.Name)
		uiRefs.keyBindBtn.Text = (M.BindingTarget == "target") and L("macroPressKey") or string.format(L("macroBindKey"), state.macroTargetKey.Name)
		uiRefs.keyBindBtn.TextTransparency = (state.macroAction == "key") and 0 or 0.5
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
		if nvExtra.resetAll then nvExtra.resetAll() end
		if nvExtra.resetDelta then nvExtra.resetDelta() end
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

	closeBtn.MouseButton1Click:Connect(function() setMenuOpen(false) end)
	U.makeDraggable(topHud, topHud, function() setMenuOpen(true) end)

	UserInputService.InputBegan:Connect(function(input, gp)
		if M.BindingTarget and input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode ~= Enum.KeyCode.Unknown then
			if M.BindingTarget == "trigger" then
				state.macroTriggerKey = input.KeyCode
			elseif M.BindingTarget == "target" then
				state.macroTargetKey = input.KeyCode
			end
			M.BindingTarget = nil
			refreshUI()
			return
		end
		if gp then return end
		if input.UserInputType == Enum.UserInputType.MouseButton1 and state.cosmHand ~= "none" then
			C.SwingSide = -(C.SwingSide or 1)
			C.SwingTimer = 0.36
			C.HeavySwingTimer = 0
			C.InspectTimer = 0
		end
		if input.UserInputType == Enum.UserInputType.MouseButton2 and state.cosmHand ~= "none" then
			C.HeavySwingTimer = 0.48
			C.SwingTimer = 0
			C.InspectTimer = 0
		end
		if input.KeyCode == Enum.KeyCode.M then
			setMenuOpen(not menuOpen)
			return
		end
		if input.KeyCode == (state.bindInspectKey or Enum.KeyCode.F) and state.cosmHand ~= "none" then
			C.InspectTimer = 1.85
			C.SwingTimer = 0
			C.HeavySwingTimer = 0
		end
		if state.macroEnabled and input.KeyCode == state.macroTriggerKey then
			if state.macroMode == "toggle" then
				M.Running = not M.Running
			else
				M.Running = true
			end
			M.Timer = state.macroInterval
			uiRefs.updateMacroStatus()
		end
	end)

	UserInputService.InputEnded:Connect(function(input)
		if state.macroMode == "hold" and input.KeyCode == state.macroTriggerKey and M.Running then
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
	local fpsFrames, fpsTimer, windTimer, espTextTimer = 0, 0, 0, 0

	local function spawnSkyLightning(basePos)
		local baseExp = state.ultraMode and 0.16 or NV.Orig.Lighting.ExposureCompensation
		Lighting.ExposureCompensation = baseExp + 0.35
		task.delay(0.08, function()
			local targetExp = state.ultraMode and 0.16 or NV.Orig.Lighting.ExposureCompensation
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
		fpsTimer += safeDt
		if fpsTimer >= 0.5 then
			local fps = math.floor((fpsFrames / fpsTimer) + 0.5)
			fpsFrames, fpsTimer = 0, 0
			local ping = getPingMs()
			if not menuOpen then
				topHudText.Text = string.format(
					'<font color="#A855F7">Null visual</font>  <font color="#64748B">•</font>  %s  <font color="#64748B">•</font>  %d FPS  <font color="#64748B">•</font>  %d ms  <font color="#64748B">•</font>  %s',
					player.Name, fps, ping, os.date("%H:%M")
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
		if state.particles then
			FX.ambientPart.CFrame = CFrame.new(anchorPos + Vector3.new(0, 0.5, 0))
		end
		if state.playerGlow then
			FX.playerLightPart.CFrame = CFrame.new(anchorPos)
		end

		if state.orbitTrails then
			for _, o in ipairs(FX.orbitNodes) do
				local c = o.Cfg; local t = elapsed + c.phase
				local ox = math.cos(t * c.fx) * c.rx + math.sin(t * 0.9 + c.phase) * 0.7
				local oy = math.sin(t * c.fy) * c.ry + 0.4
				local oz = math.sin(t * c.fz) * c.rz + math.cos(t * 1.1 + c.phase) * 0.7
				o.Part.CFrame = CFrame.new(anchorPos + Vector3.new(ox, oy, oz))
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
					if slot.OrbEmitter then
						slot.OrbEmitter.Color = softSeq
					end
					if slot.RingPart then
						slot.RingPart.Color = cCol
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
				if sSlot.Config and sSlot.Config.ProceduralOrb then
					local orbGoal = CFrame.new(0, math.sin(elapsed * 2.8) * 0.12, 0) * CFrame.Angles(math.sin(elapsed * 1.8) * math.rad(10), elapsed * 1.35, 0)
					C.CurShoulderCF = (C.CurShoulderCF or CFrame.new()):Lerp(orbGoal, 1 - math.exp(-10 * safeDt))
					sSlot.Motor.Transform = C.CurShoulderCF
				else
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
					local goalS = CFrame.new(0, math.sin(elapsed * 3.8) * 0.1, 0) * CFrame.Angles(0, relYaw + math.sin(elapsed * 1.5) * 0.08, 0)
					C.CurShoulderCF = (C.CurShoulderCF or CFrame.new()):Lerp(goalS, 1 - math.exp(-12 * safeDt))
					sSlot.Motor.Transform = C.CurShoulderCF
				end
			end

			local handSlot = C.Slots.Hand
			if handSlot and handSlot.Motor and handSlot.Motor.Parent then
				if C.InspectTimer > 0 then C.InspectTimer = math.max(0, C.InspectTimer - safeDt) end
				if C.SwingTimer > 0 then C.SwingTimer = math.max(0, C.SwingTimer - safeDt) end
				if C.HeavySwingTimer > 0 then C.HeavySwingTimer = math.max(0, C.HeavySwingTimer - safeDt) end
				if C.DrawTimer > 0 then C.DrawTimer = math.max(0, C.DrawTimer - safeDt) end

				local spinOn = state.cosmAutoSpin
				if spinOn then
					C.SpinAngle = (C.SpinAngle + safeDt * 11 * state.cosmSpinSpeed) % (math.pi * 2)
				else
					C.SpinAngle *= math.max(0, 1 - safeDt * 12)
				end

				local cfg = handSlot.Config
				local isCS = cfg and cfg.IsCSKnife
				local kStyle = cfg and cfg.KnifeStyle
				local armPose = nil
				local animCF = CFrame.new()
				local rightGoalCF = CFrame.new()
				local leftGoalCF = CFrame.new()
				local safeA, biteA = math.pi, -math.pi
				local trailOn = false

				if C.InspectTimer > 0 then
					local t = 1.85 - C.InspectTimer
					local p = math.clamp(t / 1.85, 0, 1)
					local env = (p < 0.14) and (1 - (1 - p / 0.14) ^ 2)
						or ((p > 0.82) and (1 - ((p - 0.82) / 0.18) ^ 2) or 1)
					trailOn = (p < 0.78)

					if kStyle == "karambit" then
						-- Быстрое кручение вокруг указательного пальца + показ лезвия + обратный прокрут
						local ringPitch = 0
						if p < 0.42 then
							local sp = p / 0.42
							ringPitch = (1 - (1 - sp) ^ 2) * math.pi * 4
						elseif p < 0.74 then
							ringPitch = math.pi * 4
						else
							local sp = (p - 0.74) / 0.26
							ringPitch = math.pi * 4 - (sp * sp) * math.pi * 2
						end
						animCF = CFrame.Angles(ringPitch, math.rad(16 * env), math.rad(-18 * env))
						rightGoalCF = CFrame.new(-0.14 * env, 0.14 * env, -0.06 * env) * CFrame.Angles(math.rad(14 * env), math.rad(18 * env), math.rad(-12 * env))
						leftGoalCF = CFrame.new(0, -0.08 * env, 0.04 * env) * CFrame.Angles(math.rad(-8 * env), 0, 0)
						armPose = {
							RS = CFrame.Angles(math.rad(16 * env), math.rad(-10 * env), math.rad(6 * env)),
							RE = CFrame.Angles(math.rad(28 * env), 0, 0),
							RW = CFrame.Angles(math.rad(-8 * env), math.rad(18 * env), math.rad(-12 * env)),
						}
					elseif kStyle == "butterfly" then
						-- Многофазный CS2 флип: перехват + раскрытие/схлопывание двух рукоятей + фиксация
						local spinPitch, rollZ, yawY = 0, 0, 0
						if p < 0.28 then
							local sp = p / 0.28
							safeA = math.pi * (1 - sp)
							biteA = -math.pi * (1 - sp * 0.4)
							spinPitch = sp * math.pi * 2
							rollZ = math.sin(sp * math.pi) * math.rad(26)
						elseif p < 0.62 then
							local sp = (p - 0.28) / 0.34
							safeA = math.sin(sp * math.pi * 2) * math.pi * 0.85
							biteA = -math.pi * 0.6 + math.cos(sp * math.pi * 2) * math.pi * 0.65
							spinPitch = math.pi * 2 + sp * math.pi * 2
							yawY = math.sin(sp * math.pi) * math.rad(34)
							rollZ = math.sin(sp * math.pi * 2) * math.rad(22)
						elseif p < 0.84 then
							local sp = (p - 0.62) / 0.22
							local e = 1 - (1 - sp) ^ 3
							safeA = math.pi * e
							biteA = -math.pi * e
							spinPitch = math.pi * 4
							yawY = math.rad(20 * (1 - e))
						else
							safeA, biteA = math.pi, -math.pi
							spinPitch = math.pi * 4
						end
						animCF = CFrame.new(0, math.sin(math.clamp(p / 0.85, 0, 1) * math.pi) * 0.08, 0) * CFrame.Angles(spinPitch, yawY, rollZ)
						rightGoalCF = CFrame.new(-0.16 * env, 0.14 * env, -0.08 * env) * CFrame.Angles(math.rad(12 * env), math.rad(14 * env), math.rad(-10 * env))
						leftGoalCF = CFrame.new(0.04 * env, -0.06 * env, 0.04 * env) * CFrame.Angles(math.rad(-8 * env), 0, 0)
						armPose = {
							RS = CFrame.Angles(math.rad(12 * env), math.rad(-8 * env), 0),
							RE = CFrame.Angles(math.rad(22 * env), 0, 0),
						}
					elseif kStyle == "m9" then
						-- CS2 осмотр M9: показ лицевой стороны -> разворот запястья к зубцам -> подброс-спин
						local wristRoll, flipLift, flipSpin = 0, 0, 0
						if p < 0.35 then
							local sp = p / 0.35
							wristRoll = math.sin(sp * math.pi * 0.5) * math.rad(-35)
						elseif p < 0.68 then
							local sp = (p - 0.35) / 0.33
							wristRoll = math.rad(-35) + sp * math.rad(180)
						else
							local sp = (p - 0.68) / 0.32
							local e = 1 - (1 - sp) ^ 2
							wristRoll = math.rad(145) * (1 - e)
							flipLift = math.sin(sp * math.pi) * 0.10
							flipSpin = e * math.pi * 2
						end
						animCF = CFrame.new(0, flipLift, 0) * CFrame.Angles(flipSpin, math.rad(24 * env), wristRoll)
						rightGoalCF = CFrame.new(-0.18 * env, 0.14 * env, -0.08 * env) * CFrame.Angles(math.rad(12 * env), math.rad(18 * env), math.rad(-12 * env))
						leftGoalCF = CFrame.new(0, -0.08 * env, 0.04 * env) * CFrame.Angles(math.rad(-10 * env), 0, 0)
						armPose = {
							RS = CFrame.Angles(math.rad(14 * env), math.rad(-12 * env), 0),
							RE = CFrame.Angles(math.rad(24 * env), 0, 0),
							RW = CFrame.Angles(math.rad(-8 * env), math.rad(16 * env), math.rad(-10 * env)),
						}
					else
						local tossArc = math.sin(p * math.pi)
						local rollZ = p * math.pi * 2 * state.cosmSpinSpeed
						animCF = CFrame.new(0, tossArc * 0.24, -0.08 * env) * CFrame.Angles(math.rad(-20 * tossArc), math.rad(34 * math.sin(p * math.pi * 2)), rollZ)
						rightGoalCF = CFrame.new(-0.12 * env, 0.10 * env, -0.04 * env) * CFrame.Angles(math.rad(10 * env), math.rad(14 * env), 0)
					end
				elseif C.DrawTimer > 0 then
					local p = 1 - (C.DrawTimer / 0.72)
					local e = 1 - (1 - p) ^ 3
					trailOn = (p > 0.15 and p < 0.90)
					if kStyle == "karambit" then
						-- Доставание Karambit: подъем снизу + резкий прокрут кольца на пальце
						animCF = CFrame.Angles((1 - e) * math.pi * 2, 0, math.rad(-22 * (1 - e)))
						rightGoalCF = CFrame.new(0.10 * (1 - e), -0.34 * (1 - e), 0.20 * (1 - e)) * CFrame.Angles(math.rad(-24 * (1 - e)), 0, 0)
						leftGoalCF = CFrame.new(0, -0.22 * (1 - e), 0.12 * (1 - e))
					elseif kStyle == "butterfly" then
						-- Доставание Бабочки: раскрытие из закрытого положения по очереди двумя рукоятями
						if p < 0.38 then
							local sp = p / 0.38
							safeA = 0
							biteA = -math.pi * sp
							animCF = CFrame.Angles(sp * math.rad(35), sp * math.rad(24), math.rad(-18 * sp))
						elseif p < 0.74 then
							local sp = (p - 0.38) / 0.36
							safeA = math.pi * sp
							biteA = -math.pi
							animCF = CFrame.Angles(math.rad(35) - sp * math.rad(50), math.rad(24 * (1 - sp)), math.rad(-18 + sp * 28))
						else
							local sp = (p - 0.74) / 0.26
							safeA, biteA = math.pi, -math.pi
							animCF = CFrame.Angles(math.rad(-15 * (1 - sp)), 0, math.rad(10 * (1 - sp)))
						end
						rightGoalCF = CFrame.new(0, -0.26 * (1 - e), 0.16 * (1 - e)) * CFrame.Angles(math.rad(-18 * (1 - e)), 0, 0)
						leftGoalCF = CFrame.new(0, -0.20 * (1 - e), 0.10 * (1 - e))
					elseif kStyle == "m9" then
						-- Доставание M9: классический перехват-флип вперед
						animCF = CFrame.Angles((1 - e) * math.pi * 2, 0, math.rad(18 * (1 - e)))
						rightGoalCF = CFrame.new(0, -0.32 * (1 - e), 0.18 * (1 - e)) * CFrame.Angles(math.rad(-26 * (1 - e)), 0, 0)
						leftGoalCF = CFrame.new(0, -0.22 * (1 - e), 0.12 * (1 - e))
					else
						local k = 1 - p
						animCF = CFrame.Angles(math.sin(p * math.pi) * 0.85, k * math.pi * 2, k * 1.1)
						rightGoalCF = CFrame.new(0, -0.28 * (1 - e), 0.16 * (1 - e))
						leftGoalCF = CFrame.new(0, -0.20 * (1 - e), 0.10 * (1 - e))
					end
				elseif C.HeavySwingTimer > 0 then
					-- ПКМ: Тяжёлый удар / бэкстаб в стиле CS2
					local p = 1 - (C.HeavySwingTimer / 0.48)
					local wind = (p < 0.24) and (p / 0.24) or math.max(0, 1 - (p - 0.24) / 0.18)
					local hit = (p >= 0.20 and p < 0.48) and ((p - 0.20) / 0.28) or ((p >= 0.48) and (1 - ((p - 0.48) / 0.52) ^ 2) or 0)
					local easeHit = math.sin(math.clamp(hit, 0, 1) * math.pi * 0.5)
					trailOn = (p >= 0.18 and p <= 0.62)
					if kStyle == "karambit" then
						-- Резкий рубящий выпад сверху-вниз когтем керамбита
						rightGoalCF = CFrame.new(0.10 * wind - 0.34 * easeHit, 0.16 * wind - 0.18 * easeHit, 0.16 * wind - 0.42 * easeHit)
							* CFrame.Angles(math.rad(22 * wind - 48 * easeHit), math.rad(18 * easeHit), math.rad(18 * easeHit))
						leftGoalCF = CFrame.new(-0.08 * easeHit, -0.06 * easeHit, 0.12 * easeHit) * CFrame.Angles(math.rad(-10 * easeHit), 0, 0)
						animCF = CFrame.Angles(math.rad(14 * wind - 24 * easeHit), 0, math.rad(14 * easeHit))
					else
						-- Мощный колющий выпад в центр экрана
						rightGoalCF = CFrame.new(0.12 * wind - 0.28 * easeHit, 0.12 * wind - 0.08 * easeHit, 0.18 * wind - 0.48 * easeHit)
							* CFrame.Angles(math.rad(18 * wind - 28 * easeHit), math.rad(22 * easeHit), math.rad(-26 * easeHit))
						leftGoalCF = CFrame.new(-0.08 * easeHit, -0.08 * easeHit, 0.14 * easeHit) * CFrame.Angles(math.rad(-12 * easeHit), 0, 0)
						animCF = CFrame.Angles(math.rad(-20 * easeHit), 0, math.rad(46 * easeHit))
					end
				elseif C.SwingTimer > 0 then
					-- ЛКМ: Быстрые диагональные слэши (Чередование Slash 1 / Slash 2)
					local p = 1 - (C.SwingTimer / 0.36)
					local side = C.SwingSide or 1
					local strike = (p < 0.36) and (p / 0.36) or (1 - ((p - 0.36) / 0.64) ^ 2)
					local sweep = math.sin(math.clamp(p < 0.38 and (p / 0.38) or (1 - (p - 0.38) / 0.62), 0, 1) * math.pi * 0.5)
					trailOn = (p >= 0.05 and p <= 0.56)
					if isCS then
						if side == 1 then
							-- Слэш 1: справа-сверху по диагонали влево-вниз через прицел
							rightGoalCF = CFrame.new(-0.62 * sweep, -0.14 * strike + 0.06 * (1 - sweep), -0.32 * strike)
								* CFrame.Angles(math.rad(-26 * strike), math.rad(38 * sweep), math.rad(42 * sweep))
							leftGoalCF = CFrame.new(-0.06 * strike, -0.05 * strike, 0.08 * strike)
							animCF = CFrame.Angles(math.rad(-24 * strike), math.rad(22 * sweep), math.rad(28 * strike))
						else
							-- Слэш 2: обратный слэш слева-снизу вправо
							rightGoalCF = CFrame.new(-0.32 + 0.44 * sweep, -0.10 * strike, -0.26 * strike)
								* CFrame.Angles(math.rad(-20 * strike), math.rad(-32 * sweep), math.rad(-36 * sweep))
							leftGoalCF = CFrame.new(-0.04 * strike, -0.04 * strike, 0.06 * strike)
							animCF = CFrame.Angles(math.rad(-18 * strike), math.rad(-24 * sweep), math.rad(-24 * strike))
						end
					else
						animCF = CFrame.Angles(math.rad(-68 * strike), 0, math.rad(-28 * strike))
						rightGoalCF = CFrame.new(-0.36 * sweep, -0.12 * strike, -0.24 * strike) * CFrame.Angles(math.rad(-32 * strike), math.rad(22 * side * sweep), 0)
					end
				elseif spinOn then
					trailOn = true
					if kStyle == "karambit" then
						animCF = CFrame.Angles(C.SpinAngle, 0, 0)
					elseif kStyle == "butterfly" then
						safeA = math.pi * 0.5 + math.sin(C.SpinAngle * 2) * math.pi * 0.5
						biteA = -math.pi * 0.5 - math.cos(C.SpinAngle * 2) * math.pi * 0.5
						animCF = CFrame.Angles(C.SpinAngle, math.sin(C.SpinAngle * 2) * 0.65, C.SpinAngle * 0.45)
					else
						animCF = CFrame.Angles(C.SpinAngle, 0, math.sin(C.SpinAngle) * 0.35)
					end
				end

				local armSmooth = 1 - math.exp(-20 * safeDt)
				C.CurHandCF = (C.CurHandCF or CFrame.new()):Lerp(animCF, armSmooth)
				C.CurRightArmCF = (C.CurRightArmCF or CFrame.new()):Lerp(rightGoalCF, armSmooth)
				C.CurLeftArmCF = (C.CurLeftArmCF or CFrame.new()):Lerp(leftGoalCF, armSmooth)

				local head = localRig.Head
				local camCF = CFrame.lookAt(camera.CFrame.Position, camera.CFrame.Position + camera.CFrame.LookVector)
				local isFirstPerson = (state.fpViewmodel == true) or (isCS and head and head.Parent and ((camCF.Position - head.Position).Magnitude < 1.8))
				if isFirstPerson and handSlot.Primary and handSlot.Primary.Parent then
					if not handSlot.InFirstPerson then
						handSlot.InFirstPerson = true
						handSlot.Motor.Enabled = false
						handSlot.Primary.Anchored = true
					end
					local md = UserInputService:GetMouseDelta()
					local tx = math.clamp(-md.X * 0.004, -0.09, 0.09)
					local ty = math.clamp(md.Y * 0.004, -0.07, 0.07)
					local swayLerp = 1 - math.exp(-10 * safeDt)
					C.VmSwayX = (C.VmSwayX or 0) + (tx - (C.VmSwayX or 0)) * swayLerp
					C.VmSwayY = (C.VmSwayY or 0) + (ty - (C.VmSwayY or 0)) * swayLerp
					local swayCF = CFrame.new(C.VmSwayX, C.VmSwayY, 0) * CFrame.Angles(C.VmSwayY * 1.4, -C.VmSwayX * 1.6, -C.VmSwayX * 2.2)

					local isMoving = hum and hum.MoveDirection.Magnitude > 0.1 and hum.FloorMaterial ~= Enum.Material.Air
					C.VmBobAmp = (C.VmBobAmp or 0) + ((isMoving and 1 or 0) - (C.VmBobAmp or 0)) * (1 - math.exp(-8 * safeDt))
					C.VmBobPhase = (C.VmBobPhase or 0) + safeDt * (isMoving and 8.5 or 2.0)
					local bobX = math.cos(C.VmBobPhase * 0.5) * 0.030 * C.VmBobAmp
					local bobY = math.abs(math.sin(C.VmBobPhase * 0.5)) * -0.026 * C.VmBobAmp + math.sin(elapsed * 2.0) * 0.007
					local bobCF = CFrame.new(bobX, bobY, 0) * CFrame.Angles(0, 0, math.cos(C.VmBobPhase * 0.5) * math.rad(1.6) * C.VmBobAmp)

					local vmData = {
						SwayCF = swayCF,
						BobCF = bobCF,
						RightArmCF = C.CurRightArmCF,
						LeftArmCF = C.CurLeftArmCF,
						KnifeCF = C.CurHandCF,
						SafeAngle = safeA,
						BiteAngle = biteA,
						TrailOn = trailOn,
					}
					local usedCSKnife = C.updateCSViewmodel(true, camCF, isCS and kStyle or nil, vmData, state.vmScale or 1.0, C.LastAccent or BRAND_PURPLE)
					if usedCSKnife then
						if not handSlot.HiddenByCS then
							handSlot.HiddenByCS = true
							for _, p in ipairs(handSlot.Model:GetChildren()) do
								if p:IsA("BasePart") then p.LocalTransparencyModifier = 1 end
							end
							if handSlot.Highlight then handSlot.Highlight.Enabled = false end
						end
						handSlot.Primary.CFrame = CFrame.new(0, -10000, 0)
					else
						if handSlot.HiddenByCS then
							handSlot.HiddenByCS = false
							for _, p in ipairs(handSlot.Model:GetChildren()) do
								if p:IsA("BasePart") then p.LocalTransparencyModifier = 0 end
							end
						end
						local vmBase = (cfg and cfg.VmAngles) or CFrame.Angles(math.rad(-12), math.rad(-160), math.rad(10))
						local anchorCF = camCF * CFrame.new(0.56 + (state.vmOffsetX or 0), -0.52 + (state.vmOffsetY or 0), -1.42 + (state.vmOffsetZ or 0)) * CFrame.Angles(math.rad(-8), math.rad(14), math.rad(12)) * swayCF * bobCF * C.CurRightArmCF
						handSlot.Primary.CFrame = anchorCF * CFrame.new(0, 0, -0.22) * vmBase * C.CurHandCF
					end
					nvExtra.KnifeArmPose = nil
				else
					C.updateCSViewmodel(false)
					if handSlot.HiddenByCS and handSlot.Model then
						handSlot.HiddenByCS = false
						for _, p in ipairs(handSlot.Model:GetChildren()) do
							if p:IsA("BasePart") then p.LocalTransparencyModifier = 0 end
						end
						if handSlot.Highlight then handSlot.Highlight.Enabled = not state.shaderHands end
					end
					if handSlot.InFirstPerson and handSlot.Primary and handSlot.Primary.Parent then
						handSlot.InFirstPerson = false
						handSlot.Primary.Anchored = false
						handSlot.Motor.Enabled = true
					end
					if handSlot.BaseC0 then
						handSlot.Motor.C0 = handSlot.BaseC0 * CFrame.new(state.vmOffsetX or 0, state.vmOffsetY or 0, state.vmOffsetZ or 0)
					end
					handSlot.Motor.Transform = C.CurHandCF
					nvExtra.KnifeArmPose = armPose
				end
				if handSlot.Trail then
					handSlot.Trail.Enabled = (not handSlot.HiddenByCS) and (spinOn or (C.InspectTimer > 0) or (C.SwingTimer > 0) or (C.HeavySwingTimer > 0) or (C.DrawTimer > 0))
				end
			else
				C.updateCSViewmodel(false)
				nvExtra.KnifeArmPose = nil
				C.CurHandCF = CFrame.new()
			end
		else
			C.updateCSViewmodel(false)
			nvExtra.KnifeArmPose = nil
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
			local curLook = camera.CFrame.LookVector
			local angSpeed = math.acos(math.clamp(lastLook:Dot(curLook), -1, 1)) / safeDt
			lastLook = curLook

			local targetBlur = 0
			if state.motionBlur and angSpeed > state.mouseThreshold then
				targetBlur = math.clamp((angSpeed - state.mouseThreshold) * state.blurStrength, 0, 18)
			end
			curBlur += (targetBlur - curBlur) * math.clamp(safeDt * 14, 0, 1)
			if curBlur < 0.01 then curBlur = 0 end
			FX.motionBlur.Size = curBlur
		else
			lastLook = camera.CFrame.LookVector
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
		if nvExtra.Step then
			nvExtra.Step(safeDt, elapsed, camera, localRig)
		end
		if nvExtra.StepDelta then
			nvExtra.StepDelta(safeDt, elapsed, camera, localRig)
		end
	end)
end

-- ==========================================
-- 5. ЭМОЦИИ ROBLOX (OFFICIAL R15 ANIMATION IDS + CUSTOM ID)
-- ==========================================
do
	local U = NV.UI
	local UI = U.Colors
	local WEATHER_META = NV.Presets.Weather
	local colCosm, regFont, addCorner, addStroke, addBounce, makeCard = U.ColCosm, U.regFont, U.addCorner, U.addStroke, U.addBounce, U.makeCard

	local activeEmote = "none"
	local customTrack = nil

	local OFFICIAL_EMOTES = {
		breakdance = "rbxassetid://5915648917",
		rocker     = "rbxassetid://5915714366",
		disco      = "rbxassetid://3333136415",
		monkey     = "rbxassetid://3333499508",
		river      = "rbxassetid://3333432454",
		greatest   = "rbxassetid://3338042785",
		godlike    = "rbxassetid://3337994105",
		tpose      = "rbxassetid://3338010159",
		jacks      = "rbxassetid://3338066331",
		salute     = "rbxassetid://3333474484",
		happy      = "rbxassetid://4841405708",
		clap       = "rbxassetid://5915693819",
		rbx1       = "rbxassetid://507771019",
		rbx2       = "rbxassetid://507776043",
		rbx3       = "rbxassetid://507777268",
	}

	local emoteCard = makeCard(colCosm, 214, 14)
	local emTitle = Instance.new("TextLabel")
	emTitle.Size = UDim2.new(1, -24, 0, 16); emTitle.Position = UDim2.fromOffset(12, 8)
	emTitle.BackgroundTransparency = 1; emTitle.TextXAlignment = Enum.TextXAlignment.Left; emTitle.TextColor3 = UI.Text
	emTitle.Text = (state.lang == "RU") and "Эмоции Roblox (R15 Official)" or "Roblox Emotes (R15 Official)"
	regFont(emTitle, 11, true); emTitle.Parent = emoteCard

	local emHolder = Instance.new("Frame")
	emHolder.Size = UDim2.new(1, -24, 0, 134); emHolder.Position = UDim2.fromOffset(12, 28)
	emHolder.BackgroundTransparency = 1; emHolder.Parent = emoteCard
	local emGrid = Instance.new("UIGridLayout"); emGrid.CellSize = UDim2.new(0.25, -5, 0, 28); emGrid.CellPadding = UDim2.fromOffset(6, 6); emGrid.Parent = emHolder

	local EMOTE_LIST = {
		{ Key = "none",       Label = "Stop" },
		{ Key = "breakdance", Label = "Breakdance" },
		{ Key = "rocker",     Label = "Rocker" },
		{ Key = "disco",      Label = "Disco" },
		{ Key = "monkey",     Label = "The Monkey" },
		{ Key = "river",      Label = "River Dance" },
		{ Key = "greatest",   Label = "Greatest" },
		{ Key = "godlike",    Label = "Godlike" },
		{ Key = "tpose",      Label = "T-Pose" },
		{ Key = "jacks",      Label = "Jacks" },
		{ Key = "salute",     Label = "Salute" },
		{ Key = "happy",      Label = "Happy" },
		{ Key = "clap",       Label = "Applaud" },
		{ Key = "rbx1",       Label = "Dance 1" },
		{ Key = "rbx2",       Label = "Dance 2" },
		{ Key = "rbx3",       Label = "Dance 3" },
	}

	local emoteBtns = {}
	local function stopAllEmotes()
		if customTrack then
			pcall(function() customTrack:Stop(0.20) end)
			customTrack = nil
		end
		activeEmote = "none"
	end
	nvExtra.stopEmotes = stopAllEmotes

	local function refreshEmoteBtns()
		local accent = WEATHER_META[state.weather].Accent
		local accentBg = WEATHER_META[state.weather].AccentBg
		for k, info in pairs(emoteBtns) do
			local act = (k == activeEmote)
			info.Btn.BackgroundColor3 = act and accentBg or UI.SubCardBg
			info.Btn.TextColor3 = act and accent or UI.Text
			info.Stroke.Color = act and accent or UI.Border
			info.Stroke.Transparency = act and 0.15 or 0.88
		end
	end

	local function playEmote(animId)
		local hum = localRig.Hum
		if not hum then return end
		stopAllEmotes()
		local anim = Instance.new("Animation")
		anim.AnimationId = animId
		local animator = hum:FindFirstChildOfClass("Animator") or hum
		local ok, track = pcall(function() return animator:LoadAnimation(anim) end)
		if (not ok or not track) and animator ~= hum then
			ok, track = pcall(function() return hum:LoadAnimation(anim) end)
		end
		anim:Destroy()
		if ok and track then
			track.Priority = Enum.AnimationPriority.Action4
			track.Looped = true
			track:Play(0.20)
			customTrack = track
		end
	end

	for _, em in ipairs(EMOTE_LIST) do
		local b = Instance.new("TextButton")
		b.BackgroundColor3 = UI.SubCardBg; b.Text = em.Label; b.TextColor3 = UI.Text
		b.AutoButtonColor = false; b.BorderSizePixel = 0; regFont(b, 9, true); b.Parent = emHolder
		addCorner(b, 8); local st = addStroke(b, 0.88); addBounce(b)
		b.MouseButton1Click:Connect(function()
			if em.Key == "none" then
				stopAllEmotes()
			elseif OFFICIAL_EMOTES[em.Key] then
				playEmote(OFFICIAL_EMOTES[em.Key])
				if customTrack then activeEmote = em.Key end
			end
			refreshEmoteBtns()
		end)
		emoteBtns[em.Key] = { Btn = b, Stroke = st }
	end

	local idBox = Instance.new("TextBox")
	idBox.Size = UDim2.new(0.68, -14, 0, 30); idBox.Position = UDim2.fromOffset(12, 172)
	idBox.BackgroundColor3 = UI.SubCardBg; idBox.TextColor3 = UI.Text
	idBox.PlaceholderText = "rbxassetid://... (MM2 / Catalog)"; idBox.PlaceholderColor3 = UI.Dim
	idBox.Text = ""; idBox.ClearTextOnFocus = false; idBox.Font = Enum.Font.Code; idBox.TextSize = 10
	idBox.BorderSizePixel = 0; idBox.Parent = emoteCard; addCorner(idBox, 9); addStroke(idBox, 0.88)

	local playIdBtn = Instance.new("TextButton")
	playIdBtn.Size = UDim2.new(0.32, -14, 0, 30); playIdBtn.Position = UDim2.new(0.68, 2, 0, 172)
	playIdBtn.BackgroundColor3 = BRAND_PURPLE_DARK; playIdBtn.TextColor3 = BRAND_PURPLE; playIdBtn.Text = "Play ID"
	playIdBtn.AutoButtonColor = false; playIdBtn.BorderSizePixel = 0; regFont(playIdBtn, 10, true)
	playIdBtn.Parent = emoteCard; addCorner(playIdBtn, 9); addStroke(playIdBtn, 0.4, BRAND_PURPLE, 1); addBounce(playIdBtn)

	playIdBtn.MouseButton1Click:Connect(function()
		local raw = idBox.Text:gsub("%s+", "")
		if raw == "" then return end
		if tonumber(raw) then raw = "rbxassetid://" .. raw end
		playEmote(raw)
		if customTrack then activeEmote = "custom_id" end
		refreshEmoteBtns()
	end)

	nvExtra.UpdateEmotes = function(_dt, rig)
		if activeEmote == "none" then return end
		local hum = rig.Hum
		if not rig.Char or not hum or hum.Health <= 0 or hum.MoveDirection.Magnitude > 0.1 then
			stopAllEmotes()
			refreshEmoteBtns()
		end
	end

	RunService.Stepped:Connect(function()
		if activeEmote ~= "none" then return end
		local kp = nvExtra.KnifeArmPose
		if kp and localRig.Motors then
			if localRig.IsR6 then
				local rs = localRig.Motors["Right Shoulder"]
				if rs and rs.Parent and kp.RS then rs.Transform = kp.RS end
			else
				local rs = localRig.Motors["RightShoulder"]
				local re = localRig.Motors["RightElbow"]
				local rw = localRig.Motors["RightWrist"]
				if rs and rs.Parent and kp.RS then rs.Transform = kp.RS end
				if re and re.Parent and kp.RE then re.Transform = kp.RE end
				if rw and rw.Parent and kp.RW then rw.Transform = kp.RW end
			end
		end
	end)

	refreshEmoteBtns()
end

-- ==========================================
-- 6. ДОПОЛНИТЕЛЬНЫЕ ВИЗУАЛЫ (HUD, МИР, КОМПАНЬОН, PVP, ПАРТИКЛЫ)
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
	local resolveCosmColor = C.resolveColor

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
			nm.Text = p.DisplayName .. " (@" .. p.Name .. ")"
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

	-- 3. Screen Vignette
	local vignetteFrame = Instance.new("Frame")
	vignetteFrame.Name = "NullVisuals_Vignette"
	vignetteFrame.Size = UDim2.fromScale(1, 1)
	vignetteFrame.BackgroundTransparency = 1
	vignetteFrame.Visible = false
	vignetteFrame.ZIndex = 2
	vignetteFrame.Parent = screenGui
	local vigStroke = Instance.new("UIStroke")
	vigStroke.Thickness = 26
	vigStroke.Color = NV_PINK
	vigStroke.Transparency = 0.45
	vigStroke.Parent = vignetteFrame
	local vigGrad = Instance.new("UIGradient")
	vigGrad.Color = ColorSequence.new(NV_PURPLE, NV_PINK)
	vigGrad.Parent = vigStroke

	-- 4. Mini Character (0.5x body, 0.75x head)
	local origScales = {}
	nvExtra.applyMiniChar = function(enable)
		local hum = localRig.Hum
		if not hum then return end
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
	end

	-- 5. Ribbon Trail
	local pTrail, pTrailA0, pTrailA1
	nvExtra.updateRibbonTrail = function(enable)
		local root = localRig.Root
		if pTrail then pTrail:Destroy(); pTrail = nil end
		if pTrailA0 then pTrailA0:Destroy(); pTrailA0 = nil end
		if pTrailA1 then pTrailA1:Destroy(); pTrailA1 = nil end
		if not enable or not root or not root.Parent then return end
		pTrailA0 = Instance.new("Attachment"); pTrailA0.Position = Vector3.new(0, 1.1, 0); pTrailA0.Parent = root
		pTrailA1 = Instance.new("Attachment"); pTrailA1.Position = Vector3.new(0, -1.4, 0); pTrailA1.Parent = root
		pTrail = Instance.new("Trail")
		pTrail.Attachment0 = pTrailA0; pTrail.Attachment1 = pTrailA1
		pTrail.FaceCamera = true; pTrail.LightEmission = 0.9; pTrail.Lifetime = 0.5; pTrail.MinLength = 0.05
		pTrail.Color = ColorSequence.new(NV_PURPLE, NV_PINK)
		pTrail.WidthScale = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0) })
		pTrail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.15), NumberSequenceKeypoint.new(1, 1) })
		pTrail.Parent = root
	end

	-- 6. World Shaders (Relief & Gloss)
	nvExtra.applyWorldShaders = function(enable)
		if enable then
			Lighting.EnvironmentSpecularScale = math.clamp(state.shaderGloss / 100, 0, 1)
			Lighting.EnvironmentDiffuseScale = math.clamp(state.shaderRelief / 100, 0, 1)
		else
			Lighting.EnvironmentSpecularScale = state.ultraMode and 1.0 or ORIG_LIGHTING.EnvironmentSpecularScale
			Lighting.EnvironmentDiffuseScale = state.ultraMode and 1.0 or ORIG_LIGHTING.EnvironmentDiffuseScale
		end
	end

	-- 7. Purple Sky & Fog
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

	-- 8. Companion Dog (UGC AssetLoader)
	local dogModel = nil
	local dogPos = Vector3.new(0, 0, 0)
	local dogYaw = 0
	local dogObstacleBoost = 0
	local dogBuildGen = 0
	local dogRayParams = RaycastParams.new()
	dogRayParams.FilterType = Enum.RaycastFilterType.Exclude
	nvExtra.rebuildPetDog = function(enable)
		dogBuildGen += 1
		local gen = dogBuildGen
		if dogModel then dogModel:Destroy(); dogModel = nil end
		if not enable then return end

		task.spawn(function()
			local cfg = CosmeticAssets.Pets.dog
			local raw = AssetLoader.Load(cfg.Id)
			if gen ~= dogBuildGen then
				if raw then raw:Destroy() end
				return
			end
			local m = AssetLoader.ExtractModel(raw, cfg.Scale or 1.1)
			if not m or not m.PrimaryPart then return end
			if gen ~= dogBuildGen then m:Destroy(); return end
			m.Name = "NullVisuals_PetDog"
			local pri = m.PrimaryPart
			for _, p in ipairs(m:GetChildren()) do
				if p:IsA("BasePart") then
					p.Anchored = (p == pri)
					if p ~= pri then
						local wc = Instance.new("WeldConstraint")
						wc.Part0 = pri; wc.Part1 = p; wc.Parent = pri
					end
				end
			end
			AssetLoader.StyleOutline(m, resolveCosmColor(os.clock()))
			m.Parent = extraFolder
			dogModel = m
			if localRig.Root then
				dogPos = localRig.Root.Position + Vector3.new(2.8, -1.6, 1.8)
			end
		end)
	end

	-- 9. Jump Phantoms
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

	-- 10. Jump Ring
	local function spawnJumpCircle(pos)
		local ring = Instance.new("Part")
		ring.Size = Vector3.new(1.2, 0.05, 1.2)
		ring.CFrame = CFrame.new(pos - Vector3.new(0, 2.78, 0))
		ring.Anchored = true; ring.CanCollide = false; ring.CanQuery = false; ring.CanTouch = false; ring.CastShadow = false
		ring.Transparency = 1
		ring.Parent = extraFolder

		local sGui = Instance.new("SurfaceGui")
		sGui.Face = Enum.NormalId.Top
		sGui.LightInfluence = 0
		sGui.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
		sGui.CanvasSize = Vector2.new(256, 256)
		sGui.Parent = ring

		local frm = Instance.new("Frame")
		frm.Size = UDim2.new(1, -16, 1, -16)
		frm.Position = UDim2.fromOffset(8, 8)
		frm.BackgroundTransparency = 1
		frm.Parent = sGui
		local cr = Instance.new("UICorner"); cr.CornerRadius = UDim.new(1, 0); cr.Parent = frm
		local st = Instance.new("UIStroke"); st.Thickness = 4; st.Color = NV_PURPLE; st.Transparency = 0.1; st.Parent = frm

		local twInfo = TweenInfo.new(0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		local twPart = TweenService:Create(ring, twInfo, { Size = Vector3.new(8.0, 0.05, 8.0) })
		TweenService:Create(st, twInfo, { Transparency = 1 }):Play()
		twPart:Play()
		twPart.Completed:Connect(function() if ring then ring:Destroy() end end)
	end

	-- 11. DamageNumbers + HitParticles + KillBurst + HitSound + HitFlash
	local activeHitParticles = {}
	local activeDmgLabels = {}

	local function playExtraSound(id, vol)
		if not state.hitSound then return end
		pcall(function()
			local s = Instance.new("Sound")
			s.SoundId = id
			s.Volume = vol or 0.7
			s.Parent = game:GetService("SoundService")
			s:Play()
			s.Ended:Connect(function() s:Destroy() end)
			task.delay(2.5, function() if s and s.Parent then s:Destroy() end end)
		end)
	end

	local function spawnDamageNumber(pos, dmg)
		local p = makeVolumePart("NullVisuals_Dmg", Vector3.new(0.2, 0.2, 0.2), extraFolder)
		p.CFrame = CFrame.new(pos + Vector3.new((math.random() - 0.5) * 1.4, 2.2, (math.random() - 0.5) * 1.4))
		local bb = Instance.new("BillboardGui")
		bb.Size = UDim2.fromOffset(90, 32); bb.AlwaysOnTop = true; bb.Parent = p
		local lbl = Instance.new("TextLabel")
		lbl.Size = UDim2.fromScale(1, 1); lbl.BackgroundTransparency = 1
		lbl.Font = Enum.Font.GothamBlack; lbl.TextSize = 16
		lbl.TextColor3 = NV_PINK; lbl.TextStrokeTransparency = 0.2; lbl.TextStrokeColor3 = Color3.new(0, 0, 0)
		lbl.Text = string.format("-%d ♥", math.max(1, math.floor(dmg + 0.5)))
		lbl.Parent = bb
		table.insert(activeDmgLabels, {
			Part = p, Label = lbl, StartPos = p.Position,
			Vel = Vector3.new((math.random() - 0.5) * 2.2, 4.2, (math.random() - 0.5) * 2.2),
			Age = 0, Life = 0.8,
		})
	end

	local function spawnHitParticles(pos, count)
		local glyph = (state.hitParticleStyle == "hearts" and "♥") or (state.hitParticleStyle == "cross" and "✦") or "★"
		for _ = 1, (count or 10) do
			local p = makeVolumePart("NullVisuals_HitP", Vector3.new(0.2, 0.2, 0.2), extraFolder)
			p.CFrame = CFrame.new(pos)
			local bb = Instance.new("BillboardGui")
			bb.Size = UDim2.fromOffset(24, 24); bb.AlwaysOnTop = true; bb.Parent = p
			local lbl = Instance.new("TextLabel")
			lbl.Size = UDim2.fromScale(1, 1); lbl.BackgroundTransparency = 1
			lbl.Font = Enum.Font.GothamBold; lbl.TextSize = 18
			lbl.TextColor3 = (math.random() > 0.5) and NV_PURPLE or NV_PINK
			lbl.Text = glyph; lbl.Parent = bb
			table.insert(activeHitParticles, {
				Part = p, Label = lbl, Pos = pos,
				Vel = Vector3.new((math.random() - 0.5) * 14, math.random(5, 13), (math.random() - 0.5) * 14),
				Age = 0, Life = 0.6,
			})
		end
	end

	local function flashHitColor(char)
		local hl = Instance.new("Highlight")
		hl.FillColor = NV_MAGENTA; hl.OutlineColor = NV_PINK
		hl.FillTransparency = 0.15; hl.OutlineTransparency = 0
		hl.Adornee = char; hl.Parent = extraFolder
		local tw = TweenService:Create(hl, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			FillTransparency = 1, OutlineTransparency = 1,
		})
		tw:Play()
		tw.Completed:Connect(function() if hl then hl:Destroy() end end)
	end

	local hookedHums = setmetatable({}, { __mode = "k" })
	local function hookPlayerEffects(other)
		if other == player then return end
		local function bindChar(char)
			local hum = char:WaitForChild("Humanoid", 5)
			if not hum or hookedHums[hum] then return end
			hookedHums[hum] = true
			local lastHp = hum.Health
			hum.HealthChanged:Connect(function(newHp)
				local diff = lastHp - newHp
				lastHp = newHp
				if diff <= 0.5 then return end
				local root = char:FindFirstChild("HumanoidRootPart")
				if not root then return end
				local myRoot = localRig.Root
				if myRoot and myRoot.Parent and (myRoot.Position - root.Position).Magnitude > 140 then return end
				if state.hitFlash then flashHitColor(char) end
				if state.dmgNumbers then spawnDamageNumber(root.Position, diff) end
				if state.hitParticles then spawnHitParticles(root.Position, 8) end
				playExtraSound("rbxassetid://160432334", 0.55)
			end)
			hum.Died:Connect(function()
				local root = char:FindFirstChild("HumanoidRootPart")
				if not root then return end
				local myRoot = localRig.Root
				if myRoot and myRoot.Parent and (myRoot.Position - root.Position).Magnitude > 160 then return end
				if state.killFx then spawnHitParticles(root.Position, 20) end
				playExtraSound("rbxassetid://4590657391", 0.75)
			end)
		end
		if other.Character then task.spawn(bindChar, other.Character) end
		other.CharacterAdded:Connect(bindChar)
	end
	for _, p in ipairs(Players:GetPlayers()) do hookPlayerEffects(p) end
	Players.PlayerAdded:Connect(hookPlayerEffects)

	-- Local player hooks
	local function bindLocalExtra(char)
		local hum = char:WaitForChild("Humanoid", 5)
		if not hum then return end
		local lastLocalHp = hum.Health
		hum.Jumping:Connect(function(active)
			if not active then return end
			local root = localRig.Root or char:FindFirstChild("HumanoidRootPart")
			if state.jumpGhosts then spawnJumpGhost(char) end
			if state.jumpCircle and root then spawnJumpCircle(root.Position) end
		end)
		hum.HealthChanged:Connect(function(newHp)
			if newHp < lastLocalHp and state.screenVignette then
				vigStroke.Transparency = 0.15
			end
			lastLocalHp = newHp
		end)
		if state.miniChar then task.defer(function() nvExtra.applyMiniChar(true); rebuildCosmetics() end) end
		if state.ribbonTrail then task.defer(function() nvExtra.updateRibbonTrail(true) end) end
	end
	if player.Character then task.spawn(bindLocalExtra, player.Character) end
	nvExtra.onCharAdded = bindLocalExtra

	-- 12. Target Ring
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

	-- 13. Projectile Trails
	Workspace.DescendantAdded:Connect(function(obj)
		if not state.projTrails then return end
		if not obj:IsA("BasePart") or obj:IsDescendantOf(visualFolder) then return end
		task.defer(function()
			if not obj or not obj.Parent or obj.Anchored then return end
			if obj.AssemblyLinearVelocity.Magnitude < 25 then return end
			local mdl = obj:FindFirstAncestorOfClass("Model")
			if mdl and Players:GetPlayerFromCharacter(mdl) then return end
			local a0 = Instance.new("Attachment"); a0.Position = Vector3.new(0, 0.15, 0); a0.Parent = obj
			local a1 = Instance.new("Attachment"); a1.Position = Vector3.new(0, -0.15, 0); a1.Parent = obj
			local tr = Instance.new("Trail")
			tr.Attachment0 = a0; tr.Attachment1 = a1; tr.LightEmission = 0.9; tr.Lifetime = 0.4
			tr.Color = ColorSequence.new(NV_PURPLE, NV_PINK)
			tr.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(1, 1) })
			tr.Parent = obj
		end)
	end)

	-- 14. World Text
	local textTimer, textIdx = 0, 0
	local function spawnWorldText(pos, text)
		local p = makeVolumePart("NullVisuals_Text", Vector3.new(0.2, 0.2, 0.2), extraFolder)
		p.CFrame = CFrame.new(pos)
		local bb = Instance.new("BillboardGui")
		bb.Size = UDim2.fromOffset(260, 40); bb.AlwaysOnTop = false; bb.Parent = p
		local lbl = Instance.new("TextLabel")
		lbl.Size = UDim2.fromScale(1, 1); lbl.BackgroundTransparency = 1
		lbl.Font = Enum.Font.GothamBlack; lbl.TextSize = 18
		lbl.TextColor3 = Color3.fromRGB(244, 220, 255)
		lbl.TextStrokeColor3 = NV_PURPLE; lbl.TextStrokeTransparency = 0.25; lbl.TextTransparency = 1
		lbl.Text = text; lbl.Parent = bb
		TweenService:Create(lbl, TweenInfo.new(0.2), { TextTransparency = 0 }):Play()
		TweenService:Create(p, TweenInfo.new(2.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), { CFrame = CFrame.new(pos + Vector3.new(0, 1.4, 0)) }):Play()
		task.delay(1.9, function()
			if lbl and lbl.Parent then
				local tw = TweenService:Create(lbl, TweenInfo.new(0.25), { TextTransparency = 1, TextStrokeTransparency = 1 })
				tw:Play()
				tw.Completed:Connect(function() if p then p:Destroy() end end)
			end
		end)
	end

	-- 15. Input hooks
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
		vignetteFrame.Visible = false
		nvExtra.applyMiniChar(false)
		nvExtra.updateRibbonTrail(false)
		nvExtra.applyWorldShaders(false)
		nvExtra.applyPurpleAmbience(false)
		nvExtra.rebuildPetDog(false)
		if nvExtra.stopEmotes then nvExtra.stopEmotes(true) end
	end

	-- 16. Шаг обновления (вызывается из единого RenderStepped)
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

		vignetteFrame.Visible = state.screenVignette
		if state.screenVignette then
			vigStroke.Transparency = 0.35 + 0.15 * math.sin(tNow * 4.5)
		end

		local myRoot = (rig.Root and rig.Root.Parent) and rig.Root or nil
		if state.petDog and dogModel and dogModel.PrimaryPart and myRoot then
			local targetPos = (myRoot.CFrame * CFrame.new(2.8, -1.5, 1.8)).Position
			local delta = targetPos - dogPos
			local flatDelta = Vector3.new(delta.X, 0, delta.Z)
			local moving = delta.Magnitude > 0.25
			local obstacleLift = 0
			if moving and flatDelta.Magnitude > 0.05 then
				local excl = { dogModel, visualFolder }
				if rig.Char then table.insert(excl, rig.Char) end
				dogRayParams.FilterDescendantsInstances = excl
				local hit = Workspace:Raycast(dogPos + Vector3.new(0, 0.35, 0), flatDelta.Unit * math.min(flatDelta.Magnitude, 3.2), dogRayParams)
				if hit then
					obstacleLift = 1.6
				end
			end
			dogObstacleBoost += (obstacleLift - dogObstacleBoost) * math.clamp(safeDt * 10, 0, 1)
			dogPos = dogPos:Lerp(targetPos, math.clamp(safeDt * 4.8, 0, 1))
			local hop = moving and math.abs(math.sin(tNow * 10)) * 0.4 or math.sin(tNow * 2.5) * 0.08
			if moving then
				dogYaw = math.atan2(-delta.X, -delta.Z)
			end
			dogModel.PrimaryPart.CFrame = CFrame.new(dogPos + Vector3.new(0, hop + dogObstacleBoost, 0)) * CFrame.Angles(0, dogYaw, 0)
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
						local r = p.Character:FindFirstChild("HumanoidRootPart")
						if h and h.Health > 0 and r then
							local d = (r.Position - myRoot.Position).Magnitude
							if d < bestDist then bestDist = d; cachedTargetRoot = r end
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

		if state.worldText and myRoot then
			textTimer += safeDt
			if textTimer >= 2.2 then
				textTimer = 0
				local parts = {}
				for seg in string.gmatch(state.worldTextLines, "[^•]+") do
					local trimmed = seg:gsub("^%s+", ""):gsub("%s+$", "")
					if trimmed ~= "" then table.insert(parts, trimmed) end
				end
				if #parts > 0 then
					textIdx = (textIdx % #parts) + 1
					local look = cam and cam.CFrame.LookVector or myRoot.CFrame.LookVector
					local spawnPos = myRoot.Position + look * 7 + Vector3.new((math.random() - 0.5) * 4, 2.2 + (math.random() - 0.5), (math.random() - 0.5) * 4)
					spawnWorldText(spawnPos, parts[textIdx])
				end
			end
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
				d.Label.TextStrokeTransparency = 0.2 + alpha * 0.8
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

	local DELTA_PURPLE = Color3.fromRGB(168, 85, 247)
	local DELTA_PINK = Color3.fromRGB(236, 72, 153)
	local isRU = (state.lang ~= "EN")

	local DEFAULTS_EXT = {
		hudHotkeys = true,
		toastEnabled = true,
		bindInspectKey = Enum.KeyCode.F,
		bindFpKey = Enum.KeyCode.G,
		bindPointersKey = Enum.KeyCode.R,
		bindAspectKey = Enum.KeyCode.Z,
		bindFullBrightKey = Enum.KeyCode.B,
		fpViewmodel = false,
		csGloves = "pandora",
		espPointers = false,
		shaderHands = false,
		vmOffsetX = 0.0,
		vmOffsetY = 0.0,
		vmOffsetZ = 0.0,
		vmScale = 1.0,
		aspectRatio = "16:9",
		fullBright = false,
		seeInvisibles = false,
		removals = false,
		predictions = false,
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
	hkPanel.Size = UDim2.fromOffset(172, 0)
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
		local activeList = {
			{ Name = "Menu", Key = "M" },
		}
		if state.fpViewmodel then
			table.insert(activeList, { Name = "1st Person", Key = state.bindFpKey.Name })
		end
		if state.cosmHand ~= "none" then
			table.insert(activeList, { Name = "Inspect", Key = state.bindInspectKey.Name })
		end
		if state.espPointers then
			table.insert(activeList, { Name = "Pointers", Key = state.bindPointersKey.Name })
		end
		if state.aspectRatio ~= "16:9" then
			table.insert(activeList, { Name = "Aspect " .. state.aspectRatio, Key = state.bindAspectKey.Name })
		end
		if state.fullBright then
			table.insert(activeList, { Name = "Full Bright", Key = state.bindFullBrightKey.Name })
		end
		if state.macroEnabled then
			table.insert(activeList, { Name = "Macro", Key = state.macroTriggerKey.Name })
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
				nLbl.Size = UDim2.new(1, -46, 1, 0)
				nLbl.Position = UDim2.fromOffset(7, 0)
				nLbl.BackgroundTransparency = 1
				nLbl.TextXAlignment = Enum.TextXAlignment.Left
				nLbl.Font = Enum.Font.GothamMedium
				nLbl.TextSize = 10
				nLbl.TextColor3 = UI.Text
				nLbl.Parent = f

				local kLbl = Instance.new("TextLabel")
				kLbl.Size = UDim2.fromOffset(36, 14)
				kLbl.Position = UDim2.new(1, -40, 0.5, -7)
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

	-- D. Shader Hands + Full Bright + See Invisibles
	local handShaderHl = Instance.new("Highlight")
	handShaderHl.Name = "NullVisuals_ShaderHands"
	handShaderHl.DepthMode = Enum.HighlightDepthMode.Occluded
	handShaderHl.FillColor = DELTA_PURPLE
	handShaderHl.OutlineColor = DELTA_PINK
	handShaderHl.FillTransparency = 0.45
	handShaderHl.OutlineTransparency = 0.15
	handShaderHl.Enabled = false
	handShaderHl.Parent = deltaFolder

	local armShaderHl = Instance.new("Highlight")
	armShaderHl.Name = "NullVisuals_ShaderArm"
	armShaderHl.DepthMode = Enum.HighlightDepthMode.Occluded
	armShaderHl.FillColor = DELTA_PURPLE
	armShaderHl.OutlineColor = DELTA_PINK
	armShaderHl.FillTransparency = 0.45
	armShaderHl.OutlineTransparency = 0.15
	armShaderHl.Enabled = false
	armShaderHl.Parent = deltaFolder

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

	local invisHighlights = {}
	local function clearInvisibles()
		for p, rec in pairs(invisHighlights) do
			if rec.Hl then rec.Hl:Destroy() end
			for _, part in ipairs(rec.Parts) do
				if part and part.Parent then part.LocalTransparencyModifier = 0 end
			end
			invisHighlights[p] = nil
		end
	end

	-- E. Predictions (3D-траектория полёта снарядов)
	local activePredictions = {}
	local function trackProjectilePrediction(obj)
		local pFolder = Instance.new("Folder"); pFolder.Name = "ProjPred"; pFolder.Parent = deltaFolder
		local segs = 12
		local nodes = {}
		local colSeq = ColorSequence.new(DELTA_PURPLE, DELTA_PINK)
		for i = 0, segs do
			local pt = makeVolumePart("PredPt_" .. i, Vector3.new(0.15, 0.15, 0.15), pFolder)
			local att = Instance.new("Attachment"); att.Parent = pt
			nodes[i + 1] = { Part = pt, Att = att }
			if i > 0 then
				local bm = Instance.new("Beam")
				bm.Attachment0 = nodes[i].Att; bm.Attachment1 = att
				bm.Width0 = 0.22; bm.Width1 = 0.14
				bm.LightEmission = 1; bm.LightInfluence = 0; bm.FaceCamera = true
				bm.Color = colSeq; bm.Transparency = NumberSequence.new(0.15)
				bm.Parent = pt
			end
		end

		local landPart = Instance.new("Part")
		landPart.Size = Vector3.new(3.2, 0.05, 3.2)
		landPart.Anchored = true; landPart.CanCollide = false; landPart.CanQuery = false; landPart.CanTouch = false; landPart.CastShadow = false
		landPart.Transparency = 1; landPart.Parent = pFolder
		local sGui = Instance.new("SurfaceGui"); sGui.Face = Enum.NormalId.Top; sGui.LightInfluence = 0; sGui.Parent = landPart
		local ring = Instance.new("Frame"); ring.Size = UDim2.fromScale(1, 1); ring.BackgroundTransparency = 1; ring.Parent = sGui
		local rCr = Instance.new("UICorner"); rCr.CornerRadius = UDim.new(1, 0); rCr.Parent = ring
		addStroke(ring, 0.1, DELTA_PINK, 3)

		local rayParams = RaycastParams.new()
		rayParams.FilterType = Enum.RaycastFilterType.Exclude
		rayParams.FilterDescendantsInstances = { deltaFolder, visualFolder }

		table.insert(activePredictions, {
			Obj = obj, Folder = pFolder, Nodes = nodes, LandPart = landPart, RayParams = rayParams,
		})
	end

	Workspace.DescendantAdded:Connect(function(obj)
		if not state.predictions then return end
		if not obj:IsA("BasePart") or obj:IsDescendantOf(visualFolder) then return end
		task.delay(0.03, function()
			if not obj or not obj.Parent or obj.Anchored then return end
			if obj.AssemblyLinearVelocity.Magnitude < 25 then return end
			local mdl = obj:FindFirstAncestorOfClass("Model")
			if mdl and Players:GetPlayerFromCharacter(mdl) then return end
			trackProjectilePrediction(obj)
		end)
	end)

	-- F. Пункты меню во вкладках Визуал, ESP, Косметика и Misc
	local function addSimpleToggle(parent, order, titleTxt, subTxt, getVal, onToggle)
		local c = U.makeCard(parent, 52, order)
		local t = Instance.new("TextLabel"); t.Size = UDim2.new(1, -74, 0, 18); t.Position = UDim2.fromOffset(12, 8); t.BackgroundTransparency = 1; t.TextXAlignment = Enum.TextXAlignment.Left; t.TextColor3 = UI.Text; t.Text = titleTxt; U.regFont(t, 12, true); t.Parent = c
		local s = Instance.new("TextLabel"); s.Size = UDim2.new(1, -74, 0, 14); s.Position = UDim2.fromOffset(12, 28); s.BackgroundTransparency = 1; s.TextXAlignment = Enum.TextXAlignment.Left; s.TextColor3 = UI.Muted; s.Text = subTxt; U.regFont(s, 10, false); s.Parent = c
		U.makeSwitch(c, UDim2.new(1, -54, 0.5, -11), getVal, function(nv)
			onToggle(nv)
			notifyToast(titleTxt, nv)
		end)
	end

	local refreshAr
	do
		local arCard = U.makeCard(U.ColVisual, 68, 20)
		local arTitle = Instance.new("TextLabel"); arTitle.Size = UDim2.new(1, -24, 0, 16); arTitle.Position = UDim2.fromOffset(12, 8); arTitle.BackgroundTransparency = 1; arTitle.TextXAlignment = Enum.TextXAlignment.Left; arTitle.TextColor3 = UI.Text; arTitle.Text = isRU and "Aspect Ratio (Растяг экрана)" or "Aspect Ratio"; U.regFont(arTitle, 11, true); arTitle.Parent = arCard
		local arHolder = Instance.new("Frame"); arHolder.Size = UDim2.new(1, -24, 0, 30); arHolder.Position = UDim2.fromOffset(12, 28); arHolder.BackgroundTransparency = 1; arHolder.Parent = arCard
		local arGrid = Instance.new("UIGridLayout"); arGrid.CellSize = UDim2.new(0.25, -5, 1, 0); arGrid.CellPadding = UDim2.fromOffset(6, 6); arGrid.Parent = arHolder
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
		for _, k in ipairs({ "16:9", "16:10", "5:4", "4:3" }) do
			local b = Instance.new("TextButton"); b.BackgroundColor3 = UI.SubCardBg; b.Text = k; b.TextColor3 = UI.Text; b.AutoButtonColor = false; b.BorderSizePixel = 0; U.regFont(b, 10, true); b.Parent = arHolder
			addCorner(b, 10); local st = addStroke(b, 0.88); addBounce(b)
			b.MouseButton1Click:Connect(function()
				state.aspectRatio = k
				refreshAr()
				notifyToast("Aspect Ratio (" .. k .. ")", k ~= "16:9")
			end)
			arBtns[k] = { Btn = b, St = st }
		end
		refreshAr()

		addSimpleToggle(U.ColVisual, 21, isRU and "Full Bright (Без темноты)" or "Full Bright", isRU and "Полная освещённость мира без теней" or "Full world illumination", function() return state.fullBright end, function(v) state.fullBright = v; applyFullBright(v) end)
		addSimpleToggle(U.ColVisual, 22, isRU and "See Invisibles (Видеть невидимок)" or "See Invisibles", isRU and "Подсвечивает прозрачных и скрытых игроков" or "Highlights hidden/transparent players", function() return state.seeInvisibles end, function(v) state.seeInvisibles = v; if not v then clearInvisibles() end end)
		addSimpleToggle(U.ColVisual, 23, isRU and "Removals (Без тряски и тумана)" or "Removals", isRU and "Убирает тряску камеры, туман и чужие вспышки" or "Removes shake, fog & flashes", function() return state.removals end, function(v) state.removals = v end)
		addSimpleToggle(U.ColVisual, 24, isRU and "Predictions (Траектория броска)" or "Predictions", isRU and "3D-дуга полёта снарядов с точкой падения" or "Ballistic arc & landing ring", function() return state.predictions end, function(v) state.predictions = v end)
	end

	-- Вкладка ESP: Pointers
	addSimpleToggle(U.ColEsp, 25, isRU and "Pointers (Стрелки-радар)" or "Pointers", isRU and "Неоновые стрелки вокруг прицела к игрокам" or "Radar arrows around crosshair", function() return state.espPointers end, function(v) state.espPointers = v end)

	-- Вкладка Косметика: Кнопка 1-го лица CS + Выбор CS2 Перчаток + Shader Hands + ViewModel X/Y/Z/Scale
	local refreshGloves
	do
		addSimpleToggle(
			U.ColCosm,
			6,
			isRU and "1-е лицо • CS Ножи [G]" or "1st Person • CS Knives [G]",
			isRU and "Две руки в перчатках CS2 + нож, осмотр [F], ЛКМ/ПКМ удары" or "Dual CS2 gloved arms + knife, inspect [F], LMB/RMB strikes",
			function() return state.fpViewmodel end,
			function(v)
				if C.setFirstPerson then C.setFirstPerson(v) end
				if U.refreshUI then U.refreshUI() end
			end
		)

		local glCard = U.makeCard(U.ColCosm, 96, 7)
		local glTitle = Instance.new("TextLabel"); glTitle.Size = UDim2.new(1, -24, 0, 16); glTitle.Position = UDim2.fromOffset(12, 8); glTitle.BackgroundTransparency = 1; glTitle.TextXAlignment = Enum.TextXAlignment.Left; glTitle.TextColor3 = UI.Text; glTitle.Text = isRU and "CS2 Перчатки (1-е лицо)" or "CS2 Gloves (1st Person)"; U.regFont(glTitle, 11, true); glTitle.Parent = glCard
		local glHolder = Instance.new("Frame"); glHolder.Size = UDim2.new(1, -24, 0, 62); glHolder.Position = UDim2.fromOffset(12, 26); glHolder.BackgroundTransparency = 1; glHolder.Parent = glCard
		local glGrid = Instance.new("UIGridLayout"); glGrid.CellSize = UDim2.new(0.333, -5, 0, 28); glGrid.CellPadding = UDim2.fromOffset(6, 6); glGrid.Parent = glHolder

		local glBtns = {}
		refreshGloves = function()
			for k, inf in pairs(glBtns) do
				local act = (k == state.csGloves)
				inf.Btn.BackgroundColor3 = act and Color3.fromRGB(48, 26, 76) or UI.SubCardBg
				inf.Btn.TextColor3 = act and DELTA_PURPLE or UI.Text
				inf.St.Color = act and DELTA_PURPLE or UI.Border
				inf.St.Transparency = act and 0.15 or 0.88
			end
		end

		for _, g in ipairs({
			{ Key = "pandora",        Name = "Pandora", Col = Color3.fromRGB(168, 85, 247) },
			{ Key = "vice",           Name = "Vice",    Col = Color3.fromRGB(244, 72, 168) },
			{ Key = "crimson",        Name = "Kimono",  Col = Color3.fromRGB(220, 38, 38) },
			{ Key = "superconductor", Name = "Superc.", Col = Color3.fromRGB(56, 189, 248) },
			{ Key = "fade",           Name = "Fade",    Col = Color3.fromRGB(251, 191, 36) },
			{ Key = "nocts",          Name = "Nocts",   Col = Color3.fromRGB(148, 163, 184) },
		}) do
			local b = Instance.new("TextButton"); b.BackgroundColor3 = UI.SubCardBg; b.Text = "   " .. g.Name; b.TextColor3 = UI.Text; b.AutoButtonColor = false; b.BorderSizePixel = 0; U.regFont(b, 10, true); b.Parent = glHolder
			addCorner(b, 8); local st = addStroke(b, 0.88); addBounce(b)
			local dot = Instance.new("Frame"); dot.Size = UDim2.fromOffset(8, 8); dot.Position = UDim2.fromOffset(8, 10); dot.BackgroundColor3 = g.Col; dot.BorderSizePixel = 0; dot.Parent = b; addCorner(dot, 99)
			b.MouseButton1Click:Connect(function()
				state.csGloves = g.Key
				refreshGloves()
				notifyToast((isRU and "Перчатки: " or "Gloves: ") .. g.Name, true)
			end)
			glBtns[g.Key] = { Btn = b, St = st }
		end
		refreshGloves()

		addSimpleToggle(U.ColCosm, 20, isRU and "Shader Hands (Шейдер рук)" or "Shader Hands", isRU and "Переливающийся неоновый шейдер на оружии/руках" or "Neon glass shader on weapon & arms", function() return state.shaderHands end, function(v)
			state.shaderHands = v
			handShaderHl.Enabled = v
			if not v then
				armShaderHl.Enabled = false
				local hSlot = C.Slots and C.Slots.Hand
				if hSlot and hSlot.Highlight then hSlot.Highlight.Enabled = true end
			end
		end)

		local vmCard = U.makeCard(U.ColCosm, 196, 21)
		local vmHdr = Instance.new("TextLabel"); vmHdr.Size = UDim2.new(1, -24, 0, 16); vmHdr.Position = UDim2.fromOffset(12, 8); vmHdr.BackgroundTransparency = 1; vmHdr.TextXAlignment = Enum.TextXAlignment.Left; vmHdr.TextColor3 = UI.Muted; vmHdr.Text = isRU and "VIEWMODEL • ПОЗИЦИЯ ОТ 1-ГО ЛИЦА" or "VIEWMODEL • FIRST-PERSON OFFSET"; U.regFont(vmHdr, 9, true); vmHdr.Parent = vmCard

		local function addVmRow(yOff, txt, minV, maxV, getFn, fmtFn, setFn)
			local t = Instance.new("TextLabel"); t.Size = UDim2.new(0.65, 0, 0, 16); t.Position = UDim2.fromOffset(12, yOff); t.BackgroundTransparency = 1; t.TextXAlignment = Enum.TextXAlignment.Left; t.TextColor3 = UI.Text; t.Text = txt; U.regFont(t, 10, true); t.Parent = vmCard
			local vl = Instance.new("TextLabel"); vl.Size = UDim2.fromOffset(52, 16); vl.Position = UDim2.new(1, -64, 0, yOff); vl.BackgroundColor3 = UI.SubCardBg; vl.TextColor3 = DELTA_PURPLE; vl.Font = Enum.Font.Code; vl.TextSize = 10; vl.BorderSizePixel = 0; vl.Parent = vmCard; addCorner(vl, 7)
			U.attachSlider(vmCard, yOff + 22, minV, maxV, getFn, fmtFn, setFn, vl)
		end

		addVmRow(28,  isRU and "Смещение X (Право/Лево)" or "Offset X", -0.6, 0.6, function() return state.vmOffsetX end, function(v) return string.format("%+.2f", v) end, function(v) state.vmOffsetX = v end)
		addVmRow(70,  isRU and "Смещение Y (Вверх/Вниз)" or "Offset Y", -0.6, 0.6, function() return state.vmOffsetY end, function(v) return string.format("%+.2f", v) end, function(v) state.vmOffsetY = v end)
		addVmRow(112, isRU and "Смещение Z (Дальность)"  or "Offset Z", -0.6, 0.6, function() return state.vmOffsetZ end, function(v) return string.format("%+.2f", v) end, function(v) state.vmOffsetZ = v end)
		addVmRow(154, isRU and "Масштаб ViewModel"       or "VM Scale",  0.6, 1.6, function() return state.vmScale end,   function(v) return string.format("%.2fx", v) end, function(v) state.vmScale = v end)
	end

	-- Вкладка Misc: Hot-keys HUD + Тост-уведомления + Перебинд клавиш
	local refreshBindLabels
	do
		addSimpleToggle(U.ColMisc, 20, isRU and "Виджет активных биндов" or "Active Keybinds HUD", isRU and "Панель включённых функций с клавишами слева" or "Left HUD with active keybinds", function() return state.hudHotkeys end, function(v) state.hudHotkeys = v end)
		addSimpleToggle(U.ColMisc, 21, isRU and "Тост-уведомления" or "Toast Notifications", isRU and "Всплывающие плашки при переключении функций" or "Slide-in status popups", function() return state.toastEnabled end, function(v) state.toastEnabled = v end)

		local kbCard = U.makeCard(U.ColMisc, 104, 22)
		local kbHdr = Instance.new("TextLabel"); kbHdr.Size = UDim2.new(1, -24, 0, 16); kbHdr.Position = UDim2.fromOffset(12, 8); kbHdr.BackgroundTransparency = 1; kbHdr.TextXAlignment = Enum.TextXAlignment.Left; kbHdr.TextColor3 = UI.Muted; kbHdr.Text = isRU and "БИНДЫ ФУНКЦИЙ (КЛИК -> КЛАВИША)" or "MODULE KEYBINDS"; U.regFont(kbHdr, 9, true); kbHdr.Parent = kbCard
		local kbHolder = Instance.new("Frame"); kbHolder.Size = UDim2.new(1, -24, 0, 62); kbHolder.Position = UDim2.fromOffset(12, 28); kbHolder.BackgroundTransparency = 1; kbHolder.Parent = kbCard
		local kbGrid = Instance.new("UIGridLayout"); kbGrid.CellSize = UDim2.new(0.333, -5, 0, 28); kbGrid.CellPadding = UDim2.fromOffset(6, 6); kbGrid.Parent = kbHolder

		local bindTarget = nil
		local bindBtns = {}
		refreshBindLabels = function()
			for id, info in pairs(bindBtns) do
				info.Btn.Text = (bindTarget == id) and "..." or (info.Prefix .. ": " .. state[info.StateKey].Name)
			end
		end

		for _, item in ipairs({
			{ Id = "inspect",  Prefix = "Inspect",  StateKey = "bindInspectKey" },
			{ Id = "fp",       Prefix = "1stP",     StateKey = "bindFpKey" },
			{ Id = "pointers", Prefix = "Pointers", StateKey = "bindPointersKey" },
			{ Id = "aspect",   Prefix = "Aspect",   StateKey = "bindAspectKey" },
			{ Id = "fb",       Prefix = "Bright",   StateKey = "bindFullBrightKey" },
		}) do
			local b = Instance.new("TextButton"); b.BackgroundColor3 = UI.SubCardBg; b.TextColor3 = UI.Text; b.AutoButtonColor = false; b.BorderSizePixel = 0; U.regFont(b, 9, true); b.Parent = kbHolder
			addCorner(b, 8); addStroke(b, 0.88); addBounce(b)
			b.MouseButton1Click:Connect(function()
				bindTarget = item.Id
				refreshBindLabels()
			end)
			bindBtns[item.Id] = { Btn = b, Prefix = item.Prefix, StateKey = item.StateKey }
		end
		refreshBindLabels()

		UserInputService.InputBegan:Connect(function(input, gp)
			if bindTarget and input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode ~= Enum.KeyCode.Unknown then
				local info = bindBtns[bindTarget]
				if info then state[info.StateKey] = input.KeyCode end
				bindTarget = nil
				refreshBindLabels()
				return
			end
			if gp then return end
			if input.KeyCode == state.bindFpKey then
				if C.setFirstPerson then C.setFirstPerson(not state.fpViewmodel) end
				if U.refreshUI then U.refreshUI() end
				notifyToast(isRU and "1-е лицо CS" or "1st Person CS", state.fpViewmodel)
			elseif input.KeyCode == state.bindPointersKey then
				state.espPointers = not state.espPointers
				if U.refreshUI then U.refreshUI() end
				notifyToast("Pointers", state.espPointers)
			elseif input.KeyCode == state.bindAspectKey then
				state.aspectRatio = (state.aspectRatio == "16:9") and "4:3" or "16:9"
				refreshAr()
				notifyToast("Aspect Ratio (" .. state.aspectRatio .. ")", state.aspectRatio ~= "16:9")
			elseif input.KeyCode == state.bindFullBrightKey then
				state.fullBright = not state.fullBright
				applyFullBright(state.fullBright)
				if U.refreshUI then U.refreshUI() end
				notifyToast("Full Bright", state.fullBright)
			end
		end)
	end

	-- G. Aspect Ratio + Шаг обновлений (вызывается из единого RenderStepped)
	local ASPECT_SCALE = {
		["16:9"]  = 1.0,
		["16:10"] = 0.88,
		["5:4"]   = 0.78,
		["4:3"]   = 0.68,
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
		clearInvisibles()
		handShaderHl.Enabled = false
		armShaderHl.Enabled = false
		local hSlot = C.Slots and C.Slots.Hand
		if hSlot and hSlot.Highlight then hSlot.Highlight.Enabled = true end
		if C.setFirstPerson then C.setFirstPerson(false) end
		applyFullBright(false)
		for _, pr in ipairs(activePredictions) do
			if pr.Folder then pr.Folder:Destroy() end
		end
		table.clear(activePredictions)
		if refreshAr then refreshAr() end
		if refreshGloves then refreshGloves() end
		if refreshBindLabels then refreshBindLabels() end
		syncHotkeysHud()
	end

	local slowDeltaTimer = 0
	nvExtra.StepDelta = function(safeDt, _elapsed, cam, _rig)
		local now = os.clock()

		-- Масштаб ViewModel от 1-го лица для UGC оружия (CS2 ножи масштабируются в updateCSViewmodel)
		local hSlot = C.Slots and C.Slots.Hand
		if hSlot and hSlot.InFirstPerson and not C.ActiveCSKnife and hSlot.Primary and hSlot.Primary.Parent then
			local targetVmScale = state.vmScale or 1.0
			if (hSlot.AppliedVmScale or 1.0) ~= targetVmScale then
				local ratio = targetVmScale / (hSlot.AppliedVmScale or 1.0)
				hSlot.AppliedVmScale = targetVmScale
				local originCF = hSlot.Primary.CFrame
				for _, p in ipairs(hSlot.Model:GetChildren()) do
					if p:IsA("BasePart") then
						local rel = originCF:ToObjectSpace(p.CFrame)
						p.Size *= ratio
						p.CFrame = originCF * CFrame.new(rel.Position * ratio) * (rel - rel.Position)
						for _, sm in ipairs(p:GetChildren()) do
							if sm:IsA("SpecialMesh") then sm.Scale *= ratio end
						end
					end
				end
			end
		elseif hSlot and not hSlot.InFirstPerson and (hSlot.AppliedVmScale or 1.0) ~= 1.0 and hSlot.Primary and hSlot.Primary.Parent then
			local ratio = 1.0 / hSlot.AppliedVmScale
			hSlot.AppliedVmScale = 1.0
			local originCF = hSlot.Primary.CFrame
			for _, p in ipairs(hSlot.Model:GetChildren()) do
				if p:IsA("BasePart") then
					local rel = originCF:ToObjectSpace(p.CFrame)
					p.Size *= ratio
					p.CFrame = originCF * CFrame.new(rel.Position * ratio) * (rel - rel.Position)
					for _, sm in ipairs(p:GetChildren()) do
						if sm:IsA("SpecialMesh") then sm.Scale *= ratio end
					end
				end
			end
		end

		-- Shader Hands
		if state.shaderHands then
			handShaderHl.Enabled = true
			local hue = (now * 0.28) % 1
			local c1 = Color3.fromHSV(hue, 0.85, 1)
			local c2 = Color3.fromHSV((hue + 0.15) % 1, 0.9, 1)
			handShaderHl.FillColor = c1
			handShaderHl.OutlineColor = c2
			if hSlot and hSlot.Highlight and hSlot.Highlight.Enabled then
				hSlot.Highlight.Enabled = false
			end
			if hSlot and hSlot.InFirstPerson and C.ActiveCSKnife and C.CSKnifeModel then
				handShaderHl.Adornee = C.CSKnifeModel
			elseif hSlot and hSlot.Model and hSlot.Model.Parent then
				handShaderHl.Adornee = hSlot.Model
			elseif localRig.RHand and localRig.RHand.Parent then
				handShaderHl.Adornee = localRig.RHand
			end
			if hSlot and hSlot.InFirstPerson and C.VmArm and C.VmArm.Model then
				armShaderHl.FillColor = c1
				armShaderHl.OutlineColor = c2
				armShaderHl.Adornee = C.VmArm.Model
				armShaderHl.Enabled = true
			else
				armShaderHl.Enabled = false
			end
		else
			if handShaderHl.Enabled then handShaderHl.Enabled = false end
			if armShaderHl.Enabled then armShaderHl.Enabled = false end
			if hSlot and hSlot.Highlight and not hSlot.Highlight.Enabled then
				hSlot.Highlight.Enabled = true
			end
		end

		-- Removals
		if state.removals then
			if localRig.Hum and localRig.Hum.Parent then
				localRig.Hum.CameraOffset = Vector3.zero
			end
			Lighting.FogEnd = 100000
			for _, eff in ipairs(Lighting:GetChildren()) do
				if eff.Name ~= "NullVisuals_ColorCorrection" and eff.Name ~= "NullVisuals_MotionBlur" then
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

		-- Predictions
		local grav = Workspace.Gravity
		for i = #activePredictions, 1, -1 do
			local pr = activePredictions[i]
			local obj = pr.Obj
			if not state.predictions or not obj or not obj.Parent or obj.Anchored or obj.AssemblyLinearVelocity.Magnitude < 8 then
				pr.Folder:Destroy()
				table.remove(activePredictions, i)
			else
				local p0 = obj.Position
				local v0 = obj.AssemblyLinearVelocity
				local landed = false
				local landPos = p0
				local prevP = p0
				for s = 1, #pr.Nodes do
					local tStep = (s - 1) * 0.08
					local pt = p0 + v0 * tStep + Vector3.new(0, -0.5 * grav * tStep * tStep, 0)
					if s > 1 and not landed then
						local hit = Workspace:Raycast(prevP, pt - prevP, pr.RayParams)
						if hit then
							landed = true
							landPos = hit.Position
							pt = landPos
						else
							landPos = pt
						end
					end
					pr.Nodes[s].Part.CFrame = CFrame.new(pt)
					prevP = pt
				end
				pr.LandPart.CFrame = CFrame.new(landPos + Vector3.new(0, 0.05, 0))
			end
		end

		-- Синхронизация Hotkeys HUD, Zoom 1-го лица, FullBright и SeeInvisibles
		slowDeltaTimer += safeDt
		if slowDeltaTimer >= 0.25 then
			slowDeltaTimer = 0
			syncHotkeysHud()
			if state.fpViewmodel and player.CameraMaxZoomDistance ~= 0.5 then
				pcall(function()
					player.CameraMinZoomDistance = 0.5
					player.CameraMaxZoomDistance = 0.5
				end)
			end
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
			if state.seeInvisibles then
				local seen = {}
				for _, other in ipairs(Players:GetPlayers()) do
					if other ~= player and other.Character then
						local hiddenParts = {}
						for _, part in ipairs(other.Character:GetDescendants()) do
							if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" and part.Transparency >= 0.5 then
								part.LocalTransparencyModifier = -(part.Transparency - 0.25)
								table.insert(hiddenParts, part)
							end
						end
						if #hiddenParts > 0 then
							seen[other] = true
							local rec = invisHighlights[other]
							if not rec or not rec.Hl or not rec.Hl.Parent then
								local hl = Instance.new("Highlight")
								hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
								hl.FillColor = DELTA_PURPLE
								hl.OutlineColor = DELTA_PINK
								hl.FillTransparency = 0.45
								hl.OutlineTransparency = 0
								hl.Parent = deltaFolder
								rec = { Hl = hl, Parts = hiddenParts }
								invisHighlights[other] = rec
							else
								rec.Parts = hiddenParts
							end
							rec.Hl.Adornee = other.Character
						end
					end
				end
				for other, rec in pairs(invisHighlights) do
					if not seen[other] then
						if rec.Hl then rec.Hl:Destroy() end
						for _, part in ipairs(rec.Parts) do
							if part and part.Parent then part.LocalTransparencyModifier = 0 end
						end
						invisHighlights[other] = nil
					end
				end
			end
		end
	end

	syncHotkeysHud()
end
