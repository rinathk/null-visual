-- Null visual | Full Build (Visuals, ESP, Cosmetics, Emotes, Combat, Movement + Bypass, FPS, Misc)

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

-- Очистка старых копий
for _, name in ipairs({ "NullVisualsUI", "AtmosphereAndMusicUI" }) do
	local oldUi = playerGui:FindFirstChild(name)
	if oldUi then oldUi:Destroy() end
end
for _, name in ipairs({ "NullVisualsEffects", "ClientVisualEffects" }) do
	local oldEffects = Workspace:FindFirstChild(name)
	if oldEffects then oldEffects:Destroy() end
end

local ORIG_LIGHTING = {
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

local ORIG_WATER = {
	WaterWaveSize = terrain.WaterWaveSize,
	WaterWaveSpeed = terrain.WaterWaveSpeed,
	WaterReflectance = terrain.WaterReflectance,
	WaterTransparency = terrain.WaterTransparency,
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
	cosmBack = "none",        -- "none", "scythe", "katana", "greatsword", "rifle"
	cosmHand = "none",        -- "none", "karambit", "butterfly", "m9", "scythe", "katana", "rifle"
	cosmShoulder = "none",    -- "none", "demon"
	cosmColor = "purple",     -- "purple", "cyan", "rose", "gold", "emerald", "white", "rainbow"
	cosmAutoSpin = false,
	cosmSpinSpeed = 1.0,      -- 0.4 .. 3.0
	cosmScale = 1.0,          -- 0.6 .. 1.6
	-- HappyVisual v2.1.0
	hvKeyStrokes = false,
	hvTabList = false,
	hvBabyLol = false,
	hvBlink = false,
	hvTrails = false,
	hvBlocks = false,
	hvBlockRelief = 50,       -- 0 .. 100
	hvBlockGloss = 60,        -- 0 .. 100
	hvTaksa = false,
	hvAmbience = false,
	hvWorldLyrics = false,
	hvLyricsText = "Null visual • Neon Dreams • Night Drive • No Limits",
	hvHitColor = false,
	hvTargetEsp = false,
	hvDmgNumbers = false,
	hvHitParticles = false,
	hvParticleStyle = "stars", -- "stars", "hearts", "cross"
	hvJumpCircle = false,
	hvProjTrails = false,
	hvKillEffects = false,
	hvHitSound = false,
	hvVignette = false,
}

local state = {}
for k, v in pairs(DEFAULT_CONFIG) do state[k] = v end

local BRAND_PURPLE = Color3.fromRGB(168, 85, 247)
local BRAND_PURPLE_DARK = Color3.fromRGB(48, 26, 76)

local FONT_STYLES = {
	modern = { Name = "Modern", Bold = Enum.Font.GothamBold, Regular = Enum.Font.GothamMedium },
	cosmic = { Name = "Cosmic", Bold = Enum.Font.SciFi, Regular = Enum.Font.SciFi },
	cyber = { Name = "Cyber", Bold = Enum.Font.Jura, Regular = Enum.Font.Jura },
	mono = { Name = "Mono", Bold = Enum.Font.Code, Regular = Enum.Font.Code },
	soft = { Name = "Soft", Bold = Enum.Font.Nunito, Regular = Enum.Font.Nunito },
}

local ESP_COLOR_PRESETS = {
	purple = { Key = "ecPurple", Dot = Color3.fromRGB(168, 85, 247), Color = Color3.fromRGB(168, 85, 247) },
	cyan = { Key = "ecCyan", Dot = Color3.fromRGB(56, 189, 248), Color = Color3.fromRGB(56, 189, 248) },
	rose = { Key = "ecRose", Dot = Color3.fromRGB(244, 63, 94), Color = Color3.fromRGB(244, 63, 94) },
	emerald = { Key = "ecEmerald", Dot = Color3.fromRGB(52, 211, 153), Color = Color3.fromRGB(52, 211, 153) },
	gold = { Key = "ecGold", Dot = Color3.fromRGB(251, 191, 36), Color = Color3.fromRGB(251, 191, 36) },
	rainbow = { Key = "ecRainbow", Dot = Color3.fromRGB(236, 72, 153), Color = nil },
	team = { Key = "ecTeam", Dot = Color3.fromRGB(226, 232, 240), Color = nil },
}

local COSM_COLOR_PRESETS = {
	purple = { Key = "ecPurple", Dot = Color3.fromRGB(168, 85, 247), Color = Color3.fromRGB(168, 85, 247) },
	cyan = { Key = "ecCyan", Dot = Color3.fromRGB(56, 189, 248), Color = Color3.fromRGB(56, 189, 248) },
	rose = { Key = "ecRose", Dot = Color3.fromRGB(244, 63, 94), Color = Color3.fromRGB(244, 63, 94) },
	gold = { Key = "ecGold", Dot = Color3.fromRGB(251, 191, 36), Color = Color3.fromRGB(251, 191, 36) },
	emerald = { Key = "ecEmerald", Dot = Color3.fromRGB(52, 211, 153), Color = Color3.fromRGB(52, 211, 153) },
	white = { Key = "ccWhite", Dot = Color3.fromRGB(245, 248, 255), Color = Color3.fromRGB(245, 248, 255) },
	rainbow = { Key = "ecRainbow", Dot = Color3.fromRGB(236, 72, 153), Color = nil },
}

local FPS_FFLAGS = {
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

local NET_FFLAGS = {
	{ "DFIntConnectionMTUSize", "1392" },
	{ "DFIntMaxProcessPacketsJobScaling", "10000" },
	{ "DFIntMaxProcessPacketsStepsAccumulated", "0" },
	{ "DFIntS2PhysicsSenderRate", "30" },
}

local LOC = {
	RU = {
		sub = "Погода, космос, аура, ESP, аим, мувмент и FPS",
		reset = "Сброс", close = "Закрыть",
		sections = "РАЗДЕЛЫ",
		navAll = "Все", navAllSub = "Полная панель",
		navWeather = "Погода", navWeatherSub = "Снег, небо, ветер",
		navVisual = "Визуал", navVisualSub = "Аура, космос, blur",
		navEsp = "ESP", navEspSub = "Чамсы, контур, ауры",
		navCosm = "Косметика", navCosmSub = "Крылья, шляпы, эмоции",
		navCombat = "Аим", navCombatSub = "Silent Aim + Aimbot",
		navMove = "Мувмент", navMoveSub = "BHop, Speed, Fly",
		navFps = "FPS", navFpsSub = "Буст, FastFlags, cap",
		navMisc = "Misc", navMiscSub = "Язык, макросы, AFK",
		ultraSubOff = "Сочность + Отражения", ultraSubOn = "ВКЛ • Максимум RTX",
		hint = "Скрыть / открыть",
		colWeather = "Погода и небо", colVisual = "Визуал, Космос и Аура", colEsp = "ESP • Чамсы, Контур и Эффекты", colCosm = "Косметика • Крылья, Шляпы, Ножи и Эмоции", colCombat = "Combat • Aimbot и Silent Aim", colMove = "Movement • Скорость (Обход), Прыжок, BHop", colFps = "FPS • Оптимизация и FastFlags", colMisc = "Misc, Макросы и Anti-AFK",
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
		langTitle = "Язык интерфейса", uiScaleTitle = "Размер UI (Масштаб)", fontTitle = "Размер шрифта",
		fontStyleTitle = "Стиль шрифта",
		fSmall = "Мелкий", fMed = "Средний", fLarge = "Крупный",
		wClear = "Ясно", wSnow = "Снег", wLeaves = "Листва", wFog = "Туман",
		sClear = "Ясно", sClouds = "Тучи", sOvercast = "Пасмурно", sStorm = "Гроза",
		tKeep = "Карта", tDay = "День", tSunset = "Закат", tNight = "Ночь",
		pAuto = "Авто", pWarm = "Тёплая", pCold = "Холод", pCinema = "Кино", pVibrant = "Сочная",
		afkTitle = "Анти-АФК (Anti-AFK)", afkSub = "Сброс таймера бездействия • Сбросов: %d",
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
		cWingsTitle = "Крылья (с анимацией взмахов)", cHatTitle = "Шляпы и головные уборы",
		cBackTitle = "Оружие за спиной", cHandTitle = "В руках (кручение как в CS — клавиша F)",
		cColorTitle = "ЦВЕТ КОСМЕТИКИ (7 РЕЖИМОВ)", cScaleTitle = "Размер косметики", cSpinSpeedTitle = "Скорость кручения",
		cAutoSpinTitle = "Постоянное кручение в руке", cAutoSpinSub = "Непрерывный спин ножа / оружия со шлейфом",
		cInspectBtn = "Крутануть / Осмотр [F]", cClearBtn = "Снять всю косметику",
		cNone = "Нет", cAngel = "Ангел", cDemon = "Демон", cCyber = "Кибер",
		cHalo = "Нимб", cCrown = "Корона", cHorns = "Рога", cTophat = "Цилиндр",
		cScythe = "Коса", cKatana = "Катана", cGreatsword = "Меч", cRifle = "Ружьё",
		cKarambit = "Керамбит", cButterfly = "Бабочка", cM9 = "M9 Штык",
		aimMasterTitle = "Обычный Аим (Camera Aim)", aimMasterSub = "Плавная наводка камеры на цель в FOV",
		aimModeTitle = "Режим активации аима", aimRmb = "ПКМ (Удерж.)", aimAlways = "Всегда",
		aimPartTitle = "Кость для обычного аима", pHead = "Голова", pTorso = "Торс", pRoot = "Тело",
		aimSmoothTitle = "Плавность аима (1.0 = мгновенно)", aimFovTitle = "Радиус FOV (общий)", aimPredTitle = "Предикшен (упреждение)",
		aimShowFovTitle = "Показывать круг FOV", aimShowFovSub = "Тонкий неоновый круг в центре экрана",
		aimTeamTitle = "Проверка команды (TeamCheck)", aimTeamSub = "Не наводиться на союзников",
		aimWallTitle = "Проверка стен (WallCheck)", aimWallSub = "Игнорировать цели за препятствиями",
		silentMasterTitle = "Silent Aim (Сайлент Аим)", silentMasterSub = "Перенаправление выстрелов и Raycast в цель без доводки камеры",
		silentHookOk = "hookmetamethod активен", silentHookNo = "hookmetamethod недоступен в экзекуторе",
		silentPartTitle = "Кость для Silent Aim", silentChanceTitle = "Шанс попадания (Hit Chance)",
		mvSpeedTitle = "Скорость игрока (Bypass)", mvSpeedSub = "CFrame/Velocity не трогает WalkSpeed (в мм2 ставь 22-30)",
		mvModeTitle = "Метод обхода скорости", mvModeCframe = "CFrame (Обход)", mvModeVel = "Velocity", mvModeClassic = "Classic",
		mvSpeedVal = "Скорость (22-30 для MM2)",
		mvJumpTitle = "Сила прыжка (JumpPower)", mvJumpSub = "Увеличенная высота прыжка", mvJumpVal = "Значение JumpPower",
		mvBhopTitle = "BHop (Авто-распрыжка)", mvBhopSub = "Автопрыжок при зажатом Пробеле + ускорение", mvBhopVal = "Буст скорости в BHop",
		mvInfJumpTitle = "Бесконечный прыжок (Inf Jump)", mvInfJumpSub = "Прыжок в воздухе по нажатию Пробела",
		mvFlyTitle = "Полёт (Fly) • клавиша X", mvFlySub = "Свободный полёт по направлению камеры", mvFlyVal = "Скорость полёта",
		mvNoclipTitle = "Noclip (Сквозь стены)", mvNoclipSub = "Отключает коллизию персонажа с объектами",
		mvGravTitle = "Своя гравитация (Gravity)", mvGravSub = "Уменьшение гравитации для длинных прыжков", mvGravVal = "Гравитация мира",
		mvSpinTitle = "SpinBot (Вращение персонажа)", mvSpinSub = "Быстрое вращение хитбокса вокруг оси", mvSpinVal = "Скорость вращения",
		navHv = "HappyVisual", navHvSub = "HUD, Такса, PvP, Lyrics",
		colHv = "HappyVisual v2.1.0 • Эффекты",
		cEclipse = "Затмение", cAstralis = "Астралис", cSpider = "Паук", cBhHalo = "Ч.Дыра",
		cShoulderTitle = "Питомец на плече (левитация)", cShoulderDemon = "Демон",
		hvHudHdr = "HUD И ИНТЕРФЕЙС",
		hvKeyTitle = "HUDKeyStrokes (WASD + ЛКМ/ПКМ)", hvKeySub = "Плавающий виджет нажатий со вспышкой 80мс",
		hvTabTitle = "SmoothTabList (Список игроков)", hvTabSub = "Плавный выезд списка игроков (клавиша Tab)",
		hvWorldHdr = "МИРОВЫЕ ЭФФЕКТЫ И ШЕЙДЕРЫ",
		hvBabyTitle = "BabyLol (Мини-модель 0.5x)", hvBabySub = "Уменьшение тела 0.5x и головы 0.75x + косметика",
		hvBlinkTitle = "Blink (Фантомы прыжка)", hvBlinkSub = "Силуэты в точке прыжка с затуханием 700мс",
		hvTrailsTitle = "Trails (3D-лента за игроком)", hvTrailsSub = "Неоновый пурпурно-розовый шлейф 500мс",
		hvBlocksTitle = "Blocks (Рельеф и блики)", hvBlocksSub = "Усиление спекуляра и отражений мира",
		hvReliefTitle = "Сила рельефа", hvGlossTitle = "Блеск блоков",
		hvTaksaTitle = "Taksa (Компаньон-такса)", hvTaksaSub = "3D такса с вращающимся пропеллером (300мс)",
		hvAmbTitle = "Ambience (Фиолетовое небо и туман)", hvAmbSub = "Пурпурный вихревой скайбокс и CustomFog",
		hvLyricsTitle = "WorldLyrics (3D-текст в мире)", hvLyricsSub = "Всплывающие неоновые строки вдоль пути",
		hvLyricsPh = "Строки через • (например: Track 1 • Line 2)",
		hvPvpHdr = "PVP ЭФФЕКТЫ, ПАРТИКЛЫ И ЗВУК",
		hvHitColTitle = "HitColor (#FF00FF при ударе)", hvHitColSub = "Розово-фиолетовая вспышка по модели цели",
		hvTargTitle = "TargetESP (Орбитальное кольцо)", hvTargSub = "Вращающиеся маркеры вокруг ближайшей цели",
		hvDmgTitle = "DamageNumbers (Цифры урона)", hvDmgSub = "Всплывающий урон с EaseOutQuad затуханием",
		hvPartTitle = "HitParticles (Партиклы удара)", hvPartSub = "Разлёт звёздочек/сердечек с гравитацией",
		hvPartStyle = "Стиль партиклов удара", hvPartStars = "Звёзды", hvPartHearts = "Сердца", hvPartCross = "Кресты",
		hvJumpTitle = "JumpCircle (Круг при прыжке)", hvJumpSub = "Расширяющееся неоновое кольцо под ногами",
		hvProjTitle = "Projectile Trails (След снарядов)", hvProjSub = "Фиолетовый шлейф за летящими объектами",
		hvKillTitle = "KillEffects (Взрыв при убийстве)", hvKillSub = "Вспышка частиц в позиции поверженного игрока",
		hvSfxTitle = "HitSounds (Звуки удара и убийства)", hvSfxSub = "Чистый звуковой отклик при попадании/фраге",
		hvVigTitle = "Screen Vignette (Рамка урона/льда)", hvVigSub = "Пульсирующая неоновая виньетка по краям экрана",
	},
	EN = {
		sub = "Weather, cosmos, aura, ESP, aim, movement & FPS",
		reset = "Reset", close = "Close",
		sections = "SECTIONS",
		navAll = "All", navAllSub = "Full dashboard",
		navWeather = "Weather", navWeatherSub = "Snow, sky, wind",
		navVisual = "Visuals", navVisualSub = "Aura, cosmos, blur",
		navEsp = "ESP", navEspSub = "Chams, outline, auras",
		navCosm = "Cosmetics", navCosmSub = "Wings, hats, emotes",
		navCombat = "Combat", navCombatSub = "Silent Aim + Aimbot",
		navMove = "Movement", navMoveSub = "BHop, Speed, Fly",
		navFps = "FPS", navFpsSub = "Boost, FastFlags, cap",
		navMisc = "Misc", navMiscSub = "Language, macros, AFK",
		ultraSubOff = "Vivid + Reflections", ultraSubOn = "ON • Max Reflections",
		hint = "Toggle menu",
		colWeather = "Weather & Sky", colVisual = "Visuals, Cosmos & Aura", colEsp = "ESP • Chams, Outline & FX", colCosm = "Cosmetics • Wings, Hats, Knives & Emotes", colCombat = "Combat • Aimbot & Silent Aim", colMove = "Movement • Speed (Bypass), Jump, BHop", colFps = "FPS • Optimization & FastFlags", colMisc = "Misc, Macros & Anti-AFK",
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
		langTitle = "Interface Language", uiScaleTitle = "UI Scale", fontTitle = "Font Size",
		fontStyleTitle = "Font Style",
		fSmall = "Small", fMed = "Medium", fLarge = "Large",
		wClear = "Clear", wSnow = "Snow", wLeaves = "Leaves", wFog = "Fog",
		sClear = "Clear", sClouds = "Clouds", sOvercast = "Overcast", sStorm = "Storm",
		tKeep = "Map", tDay = "Day", tSunset = "Sunset", tNight = "Night",
		pAuto = "Auto", pWarm = "Warm", pCold = "Cold", pCinema = "Cinema", pVibrant = "Vibrant",
		afkTitle = "Anti-AFK", afkSub = "Prevents idle kick • Resets: %d",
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
		cWingsTitle = "Wings (animated flap)", cHatTitle = "Hats & Headwear",
		cBackTitle = "Back Weapons", cHandTitle = "Hand Weapons / CS Knives (Inspect: F)",
		cColorTitle = "COSMETIC COLOR (7 MODES)", cScaleTitle = "Cosmetic Scale", cSpinSpeedTitle = "Spin Speed",
		cAutoSpinTitle = "Auto-Spin in Hand", cAutoSpinSub = "Continuous CS-style spin with glowing trail",
		cInspectBtn = "Spin / Inspect [F]", cClearBtn = "Unequip All Cosmetics",
		cNone = "None", cAngel = "Angel", cDemon = "Demon", cCyber = "Cyber",
		cHalo = "Halo", cCrown = "Crown", cHorns = "Horns", cTophat = "Top Hat",
		cScythe = "Scythe", cKatana = "Katana", cGreatsword = "Sword", cRifle = "Rifle",
		cKarambit = "Karambit", cButterfly = "Butterfly", cM9 = "M9 Bayonet",
		aimMasterTitle = "Camera Aimbot", aimMasterSub = "Smoothly locks camera onto target inside FOV",
		aimModeTitle = "Aim Activation Mode", aimRmb = "RMB (Hold)", aimAlways = "Always",
		aimPartTitle = "Aimbot Target Bone", pHead = "Head", pTorso = "Torso", pRoot = "Root",
		aimSmoothTitle = "Aim Smoothness (1.0 = snap)", aimFovTitle = "FOV Radius (Shared)", aimPredTitle = "Velocity Prediction",
		aimShowFovTitle = "Draw FOV Circle", aimShowFovSub = "Thin neon circle centered on screen",
		aimTeamTitle = "Team Check", aimTeamSub = "Ignore players on your team",
		aimWallTitle = "Wall Check", aimWallSub = "Skip targets behind solid walls",
		silentMasterTitle = "Silent Aim", silentMasterSub = "Redirects Raycast & Mouse.Hit to target without moving camera",
		silentHookOk = "hookmetamethod active", silentHookNo = "hookmetamethod unavailable",
		silentPartTitle = "Silent Aim Target Bone", silentChanceTitle = "Hit Chance",
		mvSpeedTitle = "Player Speed (Bypass)", mvSpeedSub = "CFrame/Velocity keeps WalkSpeed at 16 (use 22-30 in MM2)",
		mvModeTitle = "Speed Bypass Method", mvModeCframe = "CFrame (Bypass)", mvModeVel = "Velocity", mvModeClassic = "Classic",
		mvSpeedVal = "Speed (22-30 for MM2)",
		mvJumpTitle = "Jump Power", mvJumpSub = "Override character jump height", mvJumpVal = "JumpPower Value",
		mvBhopTitle = "BHop (Auto Bunny Hop)", mvBhopSub = "Auto-jump while holding Space + air boost", mvBhopVal = "BHop Speed Boost",
		mvInfJumpTitle = "Infinite Jump", mvInfJumpSub = "Jump again mid-air on Space press",
		mvFlyTitle = "Fly • Key X", mvFlySub = "Free flight in camera direction", mvFlyVal = "Fly Speed",
		mvNoclipTitle = "Noclip", mvNoclipSub = "Disable character collision with walls",
		mvGravTitle = "Custom Gravity", mvGravSub = "Lower world gravity for floaty jumps", mvGravVal = "World Gravity",
		mvSpinTitle = "SpinBot", mvSpinSub = "Fast continuous yaw rotation", mvSpinVal = "Spin Speed",
		navHv = "HappyVisual", navHvSub = "HUD, Taksa, PvP, Lyrics",
		colHv = "HappyVisual v2.1.0 • Effects",
		cEclipse = "Eclipse", cAstralis = "Astralis", cSpider = "Spider", cBhHalo = "BlackHole",
		cShoulderTitle = "Shoulder Pet (levitation)", cShoulderDemon = "Demon",
		hvHudHdr = "HUD & INTERFACE",
		hvKeyTitle = "HUDKeyStrokes (WASD + LMB/RMB)", hvKeySub = "Draggable keystroke widget with 80ms flash",
		hvTabTitle = "SmoothTabList (Player List)", hvTabSub = "Smooth slide-down player list (Tab key)",
		hvWorldHdr = "WORLD EFFECTS & SHADERS",
		hvBabyTitle = "BabyLol (Mini Model 0.5x)", hvBabySub = "0.5x body & 0.75x head scale + cosmetics",
		hvBlinkTitle = "Blink (Jump Phantoms)", hvBlinkSub = "Translucent silhouette ghosts fading in 700ms",
		hvTrailsTitle = "Trails (3D Ribbon Trail)", hvTrailsSub = "Neon purple-pink ribbon behind player (500ms)",
		hvBlocksTitle = "Blocks (Relief & Gloss)", hvBlocksSub = "Enhanced specular & world reflectance",
		hvReliefTitle = "Relief Strength", hvGlossTitle = "Block Gloss",
		hvTaksaTitle = "Taksa (Dachshund Pet)", hvTaksaSub = "3D dachshund with spinning head propeller",
		hvAmbTitle = "Ambience (Purple Sky & Fog)", hvAmbSub = "Purple nebula skybox & CustomFog tint",
		hvLyricsTitle = "WorldLyrics (3D World Text)", hvLyricsSub = "Floating glowing lyric billboards along path",
		hvLyricsPh = "Lines separated by • (e.g. Line 1 • Line 2)",
		hvPvpHdr = "PVP EFFECTS, PARTICLES & AUDIO",
		hvHitColTitle = "HitColor (#FF00FF Flash)", hvHitColSub = "Instant neon magenta flash on damaged players",
		hvTargTitle = "TargetESP (Orbital Ring)", hvTargSub = "Rotating markers oscillating around nearest target",
		hvDmgTitle = "DamageNumbers (Floating HP)", hvDmgSub = "Pop-up damage text with EaseOutQuad fade",
		hvPartTitle = "HitParticles (Impact Burst)", hvPartSub = "Radial stars/hearts/crosses with gravity",
		hvPartStyle = "Hit Particle Style", hvPartStars = "Stars", hvPartHearts = "Hearts", hvPartCross = "Cross",
		hvJumpTitle = "JumpCircle (Jump Ring)", hvJumpSub = "Expanding neon ring under feet on jump",
		hvProjTitle = "Projectile Trails", hvProjSub = "Purple ribbon trail on flying projectiles",
		hvKillTitle = "KillEffects (Kill Burst)", hvKillSub = "Neon particle burst on nearby player death",
		hvSfxTitle = "HitSounds (Impact & Kill SFX)", hvSfxSub = "Crisp audio feedback on hit/kill",
		hvVigTitle = "Screen Vignette (Edge Frame)", hvVigSub = "Pulsing neon vignette around screen edges",
	},
}

local function L(key) return LOC[state.lang][key] or key end

-- ==========================================
-- 1. ОСВЕЩЕНИЕ, ОБЛАКА, ЗВЁЗДЫ
-- ==========================================
local function getOrCreateEffect(className, name, parent)
	parent = parent or Lighting
	local existing = parent:FindFirstChild(name)
	if existing and existing:IsA(className) then return existing end
	local obj = Instance.new(className)
	obj.Name = name
	obj.Parent = parent
	return obj
end

local atmosphere = getOrCreateEffect("Atmosphere", "NullVisuals_Atmosphere", Lighting)
local bloom = getOrCreateEffect("BloomEffect", "NullVisuals_Bloom", Lighting)
local colorCorrection = getOrCreateEffect("ColorCorrectionEffect", "NullVisuals_ColorCorrection", Lighting)
local sunRays = getOrCreateEffect("SunRaysEffect", "NullVisuals_SunRays", Lighting)
local depthOfField = getOrCreateEffect("DepthOfFieldEffect", "NullVisuals_DOF", Lighting)
local motionBlur = getOrCreateEffect("BlurEffect", "NullVisuals_MotionBlur", Lighting)
local clouds = getOrCreateEffect("Clouds", "NullVisuals_Clouds", terrain)
local starSky = nil

motionBlur.Size = 0
depthOfField.Enabled = false
depthOfField.NearIntensity = 0
depthOfField.FocusDistance = 65
depthOfField.InFocusRadius = 55
depthOfField.FarIntensity = 0.16

local WEATHER_META = {
	Clear = { Key = "wClear", Accent = BRAND_PURPLE, AccentBg = BRAND_PURPLE_DARK, AmbientColor = ColorSequence.new(Color3.fromRGB(190, 130, 255), Color3.fromRGB(120, 200, 255)) },
	Snow = { Key = "wSnow", Accent = Color3.fromRGB(103, 232, 249), AccentBg = Color3.fromRGB(18, 52, 62), AmbientColor = ColorSequence.new(Color3.fromRGB(215, 248, 255), Color3.fromRGB(125, 205, 255)) },
	Leaves = { Key = "wLeaves", Accent = Color3.fromRGB(251, 146, 60), AccentBg = Color3.fromRGB(62, 34, 16), AmbientColor = ColorSequence.new(Color3.fromRGB(255, 200, 110), Color3.fromRGB(255, 140, 75)) },
	Fog = { Key = "wFog", Accent = Color3.fromRGB(165, 180, 215), AccentBg = Color3.fromRGB(36, 44, 62), AmbientColor = ColorSequence.new(Color3.fromRGB(200, 215, 235), Color3.fromRGB(150, 170, 200)) },
}

local SKY_PRESETS = {
	clear = { Key = "sClear", Cover = 0.22, Density = 0.35, Color = Color3.fromRGB(245, 248, 255), AtmoDens = 0.18, AtmoHaze = 0.8 },
	clouds = { Key = "sClouds", Cover = 0.76, Density = 0.72, Color = Color3.fromRGB(195, 205, 220), AtmoDens = 0.3, AtmoHaze = 1.6 },
	overcast = { Key = "sOvercast", Cover = 0.94, Density = 0.9, Color = Color3.fromRGB(130, 140, 160), AtmoDens = 0.42, AtmoHaze = 2.8 },
	storm = { Key = "sStorm", Cover = 1.0, Density = 1.0, Color = Color3.fromRGB(72, 78, 98), AtmoDens = 0.5, AtmoHaze = 3.8 },
}

local TIME_PRESETS = {
	keep = { Key = "tKeep", ClockTime = nil },
	day = { Key = "tDay", ClockTime = 13.5, Brightness = 2.6, Ambient = Color3.fromRGB(120, 128, 145), Outdoor = Color3.fromRGB(145, 152, 168) },
	sunset = { Key = "tSunset", ClockTime = 17.7, Brightness = 2.1, Ambient = Color3.fromRGB(125, 92, 85), Outdoor = Color3.fromRGB(155, 115, 98) },
	night = { Key = "tNight", ClockTime = 23.0, Brightness = 0.9, Ambient = Color3.fromRGB(48, 56, 82), Outdoor = Color3.fromRGB(62, 72, 102) },
}

local PALETTE_PRESETS = {
	auto = { Key = "pAuto", Dot = Color3.fromRGB(168, 85, 247), Tint = Color3.fromRGB(255, 255, 255), Sat = 0.04, Con = 0.04 },
	warm = { Key = "pWarm", Dot = Color3.fromRGB(251, 191, 36), Tint = Color3.fromRGB(255, 232, 205), Sat = 0.2, Con = 0.12 },
	cold = { Key = "pCold", Dot = Color3.fromRGB(56, 189, 248), Tint = Color3.fromRGB(208, 230, 255), Sat = -0.08, Con = 0.14 },
	cinema = { Key = "pCinema", Dot = Color3.fromRGB(100, 116, 139), Tint = Color3.fromRGB(235, 240, 232), Sat = -0.15, Con = 0.25 },
	vibrant = { Key = "pVibrant", Dot = Color3.fromRGB(217, 70, 239), Tint = Color3.fromRGB(255, 248, 252), Sat = 0.38, Con = 0.18 },
}

-- ==========================================
-- 2. ЭФФЕКТЫ: ПОГОДА, АУРА, КОСМЕТИКА, ESP, FPS
-- ==========================================
local visualFolder = Instance.new("Folder")
visualFolder.Name = "NullVisualsEffects"
visualFolder.Parent = Workspace

local function makeVolumePart(name, size, parent)
	local p = Instance.new("Part")
	p.Name = name; p.Size = size; p.Anchored = true; p.CanCollide = false; p.CanQuery = false; p.CanTouch = false; p.CastShadow = false; p.Transparency = 1
	p.Parent = parent or visualFolder
	return p
end

local nearVol = makeVolumePart("WeatherNearVol", Vector3.new(70, 34, 70))
local farVol = makeVolumePart("WeatherFarVol", Vector3.new(190, 48, 190))

local snowEmitters, leafEmitters, fogEmitters = {}, {}, {}

local function createSnow(parent, baseRate, sizeSeq, speedMin, speedMax)
	local e = Instance.new("ParticleEmitter")
	e.Enabled = false; e.Rate = baseRate; e.Lifetime = NumberRange.new(4.5, 7.5); e.Speed = NumberRange.new(speedMin, speedMax)
	e.EmissionDirection = Enum.NormalId.Bottom; e.SpreadAngle = Vector2.new(28, 28); e.Drag = 0.25; e.RotSpeed = NumberRange.new(-80, 80); e.Rotation = NumberRange.new(0, 360)
	e.LightEmission = 0.45; e.Size = sizeSeq
	e.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.12, 0.08), NumberSequenceKeypoint.new(0.85, 0.15), NumberSequenceKeypoint.new(1, 1) })
	e.Color = ColorSequence.new(Color3.fromRGB(245, 252, 255), Color3.fromRGB(210, 236, 255))
	e.Parent = parent
	table.insert(snowEmitters, { Emitter = e, BaseRate = baseRate, BaseMin = speedMin, BaseMax = speedMax })
end

local function createLeaves(parent, baseRate)
	local e = Instance.new("ParticleEmitter")
	e.Enabled = false; e.Rate = baseRate; e.Lifetime = NumberRange.new(4.5, 7.5); e.Speed = NumberRange.new(4, 8)
	e.EmissionDirection = Enum.NormalId.Bottom; e.SpreadAngle = Vector2.new(35, 35); e.Drag = 0.35; e.Rotation = NumberRange.new(0, 360); e.Squash = NumberSequence.new(0.6)
	e.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.28), NumberSequenceKeypoint.new(0.5, 0.52), NumberSequenceKeypoint.new(1, 0.22) })
	e.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.12, 0.05), NumberSequenceKeypoint.new(0.85, 0.1), NumberSequenceKeypoint.new(1, 1) })
	e.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(240, 145, 45)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(215, 75, 40)), ColorSequenceKeypoint.new(1, Color3.fromRGB(250, 195, 65)) })
	e.Parent = parent
	table.insert(leafEmitters, { Emitter = e, BaseRate = baseRate })
end

local function createFogMist(parent, baseRate)
	local e = Instance.new("ParticleEmitter")
	e.Enabled = false; e.Rate = baseRate; e.Lifetime = NumberRange.new(5.0, 8.0); e.Speed = NumberRange.new(1.5, 3.5)
	e.SpreadAngle = Vector2.new(180, 20); e.Drag = 0.4; e.RotSpeed = NumberRange.new(-15, 15); e.Rotation = NumberRange.new(0, 360)
	e.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 6), NumberSequenceKeypoint.new(0.5, 14), NumberSequenceKeypoint.new(1, 10) })
	e.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.35, 0.84), NumberSequenceKeypoint.new(0.7, 0.86), NumberSequenceKeypoint.new(1, 1) })
	e.Color = ColorSequence.new(Color3.fromRGB(205, 218, 235))
	e.Parent = parent
	table.insert(fogEmitters, { Emitter = e, BaseRate = baseRate })
end

local snowSeq = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.18, 0.32), NumberSequenceKeypoint.new(0.82, 0.24), NumberSequenceKeypoint.new(1, 0) })
createSnow(nearVol, 170, snowSeq, 4.5, 8.5)
createSnow(nearVol, 150, NumberSequence.new(0.14), 7.5, 12.0)
createSnow(farVol, 320, snowSeq, 5.0, 9.0)
createLeaves(nearVol, 50)
createLeaves(farVol, 90)
createFogMist(nearVol, 22)

local ambientPart = makeVolumePart("PlayerAuraEmitter", Vector3.new(6.5, 6.5, 6.5))
local ambientEmitter = Instance.new("ParticleEmitter")
ambientEmitter.Enabled = state.particles; ambientEmitter.Rate = 24; ambientEmitter.Lifetime = NumberRange.new(1.6, 3.0); ambientEmitter.Speed = NumberRange.new(0.4, 1.4)
ambientEmitter.SpreadAngle = Vector2.new(180, 180); ambientEmitter.LightEmission = 1; ambientEmitter.Drag = 2.0
ambientEmitter.RotSpeed = NumberRange.new(-90, 90); ambientEmitter.Rotation = NumberRange.new(0, 360)
ambientEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.25, 0.24), NumberSequenceKeypoint.new(0.75, 0.18), NumberSequenceKeypoint.new(1, 0) })
ambientEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.2, 0.05), NumberSequenceKeypoint.new(0.8, 0.1), NumberSequenceKeypoint.new(1, 1) })
ambientEmitter.Parent = ambientPart

local playerHighlight = Instance.new("Highlight")
playerHighlight.DepthMode = Enum.HighlightDepthMode.Occluded
playerHighlight.FillColor = BRAND_PURPLE; playerHighlight.FillTransparency = 0.88
playerHighlight.OutlineColor = Color3.fromRGB(220, 185, 255); playerHighlight.OutlineTransparency = 0
playerHighlight.Enabled = state.playerGlow; playerHighlight.Parent = visualFolder

local playerLightPart = makeVolumePart("PlayerGlowLight", Vector3.new(1, 1, 1))
local playerLight = Instance.new("PointLight")
playerLight.Color = Color3.fromRGB(185, 135, 255); playerLight.Brightness = 1.6; playerLight.Range = 14
playerLight.Enabled = state.playerGlow; playerLight.Parent = playerLightPart

local function bindCharacterGlow(char) if char then playerHighlight.Adornee = char end end
bindCharacterGlow(player.Character)
player.CharacterAdded:Connect(bindCharacterGlow)

local orbitNodes = {}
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
	table.insert(orbitNodes, { Part = node, Trail = trail, Cfg = cfg })
end

-- === 3D КОСМЕТИКА ===
local cosmFolder = Instance.new("Folder")
cosmFolder.Name = "NullVisuals_Cosmetics"
cosmFolder.Parent = visualFolder

local cosmData = {
	WingsL = {},
	WingsR = {},
	Hat = {},
	Back = {},
	Hand = {},
	Shoulder = {},
	AccentParts = {},
	HandTrail = nil,
}
local cosmInspectTimer = 0
local cosmSwingTimer = 0
local cosmSpinAngle = 0
local cosmLastAccent = nil

local function resolveCosmColor(t)
	if state.cosmColor == "rainbow" then
		return Color3.fromHSV((t * 0.25) % 1, 0.85, 1)
	end
	local pr = COSM_COLOR_PRESETS[state.cosmColor]
	return (pr and pr.Color) or BRAND_PURPLE
end

local function makeCosmPart(group, size, localCF, color, mat, tr, shape, isAccent)
	local s = state.cosmScale * (state.hvBabyLol and 0.58 or 1.0)
	local p = Instance.new("Part")
	p.Size = size * s
	p.Anchored = true; p.CanCollide = false; p.CanQuery = false; p.CanTouch = false; p.CastShadow = false
	p.Material = mat or Enum.Material.SmoothPlastic
	p.Color = color
	p.Transparency = tr or 0
	if shape then p.Shape = shape end
	p.Parent = cosmFolder
	local scaledCF = CFrame.new(localCF.Position * s) * (localCF - localCF.Position)
	table.insert(group, { Part = p, LocalCF = scaledCF })
	if isAccent then table.insert(cosmData.AccentParts, p) end
	return p
end

local function buildWeaponInto(group, kind, accent, addTrail)
	local dark = Color3.fromRGB(22, 24, 34)
	local metal = Color3.fromRGB(58, 64, 80)
	local gripCol = Color3.fromRGB(16, 18, 25)
	local tipPart = nil

	if kind == "scythe" then
		makeCosmPart(group, Vector3.new(0.14, 4.4, 0.14), CFrame.new(0, 0.6, 0), dark, Enum.Material.Metal, 0, Enum.PartType.Cylinder)
		makeCosmPart(group, Vector3.new(0.22, 0.35, 0.22), CFrame.new(0, -1.55, 0), accent, Enum.Material.Neon, 0, Enum.PartType.Ball, true)
		makeCosmPart(group, Vector3.new(0.28, 0.32, 0.28), CFrame.new(0, 2.75, 0), metal, Enum.Material.Metal)
		makeCosmPart(group, Vector3.new(0.1, 0.42, 1.55), CFrame.new(0, 2.65, -0.78) * CFrame.Angles(math.rad(-14), 0, 0), dark, Enum.Material.Metal)
		tipPart = makeCosmPart(group, Vector3.new(0.06, 0.22, 1.75), CFrame.new(0, 2.52, -0.92) * CFrame.Angles(math.rad(-22), 0, 0), accent, Enum.Material.Neon, 0, nil, true)
		makeCosmPart(group, Vector3.new(0.07, 0.18, 1.0), CFrame.new(0, 2.02, -1.72) * CFrame.Angles(math.rad(-54), 0, 0), accent, Enum.Material.Neon, 0, nil, true)
	elseif kind == "katana" then
		makeCosmPart(group, Vector3.new(0.13, 0.95, 0.16), CFrame.new(0, -0.45, 0), gripCol, Enum.Material.Fabric)
		makeCosmPart(group, Vector3.new(0.38, 0.08, 0.38), CFrame.new(0, 0.05, 0), accent, Enum.Material.Neon, 0, Enum.PartType.Cylinder, true)
		makeCosmPart(group, Vector3.new(0.08, 2.75, 0.18), CFrame.new(0, 1.48, 0), metal, Enum.Material.Metal)
		tipPart = makeCosmPart(group, Vector3.new(0.05, 2.82, 0.06), CFrame.new(0, 1.5, -0.1), accent, Enum.Material.Neon, 0, nil, true)
	elseif kind == "greatsword" then
		makeCosmPart(group, Vector3.new(0.18, 1.1, 0.18), CFrame.new(0, -0.6, 0), gripCol, Enum.Material.Metal)
		makeCosmPart(group, Vector3.new(0.28, 0.28, 0.28), CFrame.new(0, -1.2, 0), accent, Enum.Material.Neon, 0, Enum.PartType.Ball, true)
		makeCosmPart(group, Vector3.new(1.15, 0.18, 0.26), CFrame.new(0, 0.02, 0), dark, Enum.Material.Metal)
		makeCosmPart(group, Vector3.new(0.46, 3.1, 0.14), CFrame.new(0, 1.65, 0), dark, Enum.Material.Metal)
		tipPart = makeCosmPart(group, Vector3.new(0.14, 3.25, 0.17), CFrame.new(0, 1.72, 0), accent, Enum.Material.Neon, 0, nil, true)
	elseif kind == "rifle" then
		makeCosmPart(group, Vector3.new(0.22, 0.34, 1.45), CFrame.new(0, 0.12, -0.35), dark, Enum.Material.Metal)
		makeCosmPart(group, Vector3.new(0.16, 0.26, 0.85), CFrame.new(0, 0.06, 0.72), gripCol, Enum.Material.SmoothPlastic)
		tipPart = makeCosmPart(group, Vector3.new(0.1, 0.1, 1.35), CFrame.new(0, 0.18, -1.55), metal, Enum.Material.Metal)
		makeCosmPart(group, Vector3.new(0.24, 0.06, 1.3), CFrame.new(0, 0.24, -0.55), accent, Enum.Material.Neon, 0, nil, true)
		makeCosmPart(group, Vector3.new(0.14, 0.48, 0.22), CFrame.new(0, -0.22, -0.45) * CFrame.Angles(math.rad(12), 0, 0), gripCol, Enum.Material.Metal)
		makeCosmPart(group, Vector3.new(0.16, 0.16, 0.65), CFrame.new(0, 0.4, -0.25), dark, Enum.Material.Metal)
		makeCosmPart(group, Vector3.new(0.12, 0.12, 0.08), CFrame.new(0, 0.4, -0.58), accent, Enum.Material.Neon, 0, nil, true)
	elseif kind == "karambit" then
		makeCosmPart(group, Vector3.new(0.12, 0.28, 0.28), CFrame.new(0, 0, 0.42), accent, Enum.Material.Neon, 0, Enum.PartType.Cylinder, true)
		makeCosmPart(group, Vector3.new(0.11, 0.16, 0.62), CFrame.new(0, 0.02, 0.05) * CFrame.Angles(math.rad(-10), 0, 0), gripCol, Enum.Material.SmoothPlastic)
		makeCosmPart(group, Vector3.new(0.06, 0.16, 0.52), CFrame.new(0, -0.06, -0.42) * CFrame.Angles(math.rad(-28), 0, 0), dark, Enum.Material.Metal)
		tipPart = makeCosmPart(group, Vector3.new(0.05, 0.12, 0.56), CFrame.new(0, -0.32, -0.74) * CFrame.Angles(math.rad(-62), 0, 0), accent, Enum.Material.Neon, 0, nil, true)
	elseif kind == "butterfly" then
		makeCosmPart(group, Vector3.new(0.07, 0.1, 0.72), CFrame.new(0.07, 0, 0.34) * CFrame.Angles(0, math.rad(8), 0), gripCol, Enum.Material.Metal)
		makeCosmPart(group, Vector3.new(0.07, 0.1, 0.72), CFrame.new(-0.07, 0, 0.34) * CFrame.Angles(0, math.rad(-8), 0), gripCol, Enum.Material.Metal)
		makeCosmPart(group, Vector3.new(0.04, 0.12, 0.72), CFrame.new(0.08, 0, 0.34) * CFrame.Angles(0, math.rad(8), 0), accent, Enum.Material.Neon, 0, nil, true)
		makeCosmPart(group, Vector3.new(0.05, 0.14, 0.88), CFrame.new(0, 0, -0.42), metal, Enum.Material.Metal)
		tipPart = makeCosmPart(group, Vector3.new(0.03, 0.07, 0.92), CFrame.new(0, -0.05, -0.45), accent, Enum.Material.Neon, 0, nil, true)
	elseif kind == "m9" then
		makeCosmPart(group, Vector3.new(0.13, 0.15, 0.65), CFrame.new(0, 0, 0.32), gripCol, Enum.Material.SmoothPlastic)
		makeCosmPart(group, Vector3.new(0.16, 0.36, 0.09), CFrame.new(0, 0.02, -0.02), metal, Enum.Material.Metal)
		makeCosmPart(group, Vector3.new(0.06, 0.22, 1.05), CFrame.new(0, 0.02, -0.58), dark, Enum.Material.Metal)
		tipPart = makeCosmPart(group, Vector3.new(0.04, 0.07, 1.08), CFrame.new(0, -0.08, -0.6), accent, Enum.Material.Neon, 0, nil, true)
	end

	if addTrail and tipPart then
		local a0 = Instance.new("Attachment"); a0.Position = Vector3.new(0, 0.14, 0); a0.Parent = tipPart
		local a1 = Instance.new("Attachment"); a1.Position = Vector3.new(0, -0.14, 0); a1.Parent = tipPart
		local tr = Instance.new("Trail")
		tr.Attachment0 = a0; tr.Attachment1 = a1; tr.FaceCamera = true; tr.LightEmission = 1; tr.Lifetime = 0.28; tr.MinLength = 0.04
		tr.Color = ColorSequence.new(Color3.new(1, 1, 1), accent)
		tr.WidthScale = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0) })
		tr.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(1, 1) })
		tr.Enabled = false
		tr.Parent = tipPart
		cosmData.HandTrail = tr
	end
end

local function rebuildCosmetics()
	cosmFolder:ClearAllChildren()
	cosmData.WingsL = {}
	cosmData.WingsR = {}
	cosmData.Hat = {}
	cosmData.Back = {}
	cosmData.Hand = {}
	cosmData.Shoulder = {}
	cosmData.AccentParts = {}
	cosmData.HandTrail = nil
	cosmLastAccent = nil

	local accent = resolveCosmColor(0)
	local dark = Color3.fromRGB(20, 22, 32)
	local white = Color3.fromRGB(245, 248, 255)

	if state.cosmWings == "angel" then
		for side = -1, 1, 2 do
			local grp = (side == -1) and cosmData.WingsL or cosmData.WingsR
			makeCosmPart(grp, Vector3.new(1.5, 0.24, 0.18), CFrame.new(side * 0.85, 0.55, 0.12) * CFrame.Angles(0, 0, math.rad(side * 24)), white, Enum.Material.Neon)
			makeCosmPart(grp, Vector3.new(2.2, 0.34, 0.14), CFrame.new(side * 1.45, 0.72, 0.18) * CFrame.Angles(0, 0, math.rad(side * 16)), accent, Enum.Material.Neon, 0.08, nil, true)
			makeCosmPart(grp, Vector3.new(1.9, 0.3, 0.12), CFrame.new(side * 1.35, 0.25, 0.22) * CFrame.Angles(0, 0, math.rad(side * -4)), white, Enum.Material.Neon, 0.12)
			makeCosmPart(grp, Vector3.new(1.4, 0.26, 0.12), CFrame.new(side * 1.05, -0.22, 0.24) * CFrame.Angles(0, 0, math.rad(side * -22)), accent, Enum.Material.Neon, 0.18, nil, true)
		end
	elseif state.cosmWings == "demon" then
		for side = -1, 1, 2 do
			local grp = (side == -1) and cosmData.WingsL or cosmData.WingsR
			makeCosmPart(grp, Vector3.new(2.3, 0.16, 0.16), CFrame.new(side * 1.15, 0.75, 0.14) * CFrame.Angles(0, 0, math.rad(side * 26)), dark, Enum.Material.Metal)
			makeCosmPart(grp, Vector3.new(2.1, 1.35, 0.06), CFrame.new(side * 1.28, 0.15, 0.2) * CFrame.Angles(0, 0, math.rad(side * 10)), accent, Enum.Material.Neon, 0.32, nil, true)
			makeCosmPart(grp, Vector3.new(1.5, 0.12, 0.12), CFrame.new(side * 1.85, 0.1, 0.18) * CFrame.Angles(0, 0, math.rad(side * -38)), dark, Enum.Material.Metal)
		end
	elseif state.cosmWings == "cyber" then
		for side = -1, 1, 2 do
			local grp = (side == -1) and cosmData.WingsL or cosmData.WingsR
			for k = 1, 3 do
				local y = 0.85 - (k - 1) * 0.52
				local len = 2.35 - (k - 1) * 0.38
				makeCosmPart(grp, Vector3.new(len, 0.18, 0.08), CFrame.new(side * (0.75 + len * 0.45), y, 0.25 + k * 0.05) * CFrame.Angles(0, 0, math.rad(side * (20 - k * 12))), accent, Enum.Material.Neon, 0.05, nil, true)
				makeCosmPart(grp, Vector3.new(0.42, 0.24, 0.12), CFrame.new(side * 0.7, y, 0.2), dark, Enum.Material.Metal)
			end
		end
	elseif state.cosmWings == "eclipse" then
		-- Крылья Затмения: тёмный каркас + острые неоновые перья
		for side = -1, 1, 2 do
			local grp = (side == -1) and cosmData.WingsL or cosmData.WingsR
			makeCosmPart(grp, Vector3.new(2.5, 0.18, 0.14), CFrame.new(side * 1.25, 0.8, 0.14) * CFrame.Angles(0, 0, math.rad(side * 24)), dark, Enum.Material.Metal)
			for k = 1, 4 do
				local y = 0.72 - (k - 1) * 0.42
				local len = 2.45 - (k - 1) * 0.32
				makeCosmPart(grp, Vector3.new(len, 0.22, 0.07), CFrame.new(side * (0.7 + len * 0.42), y, 0.2 + k * 0.04) * CFrame.Angles(0, 0, math.rad(side * (16 - k * 11))), dark, Enum.Material.SmoothPlastic)
				makeCosmPart(grp, Vector3.new(len * 0.96, 0.08, 0.09), CFrame.new(side * (0.72 + len * 0.42), y + 0.11, 0.2 + k * 0.04) * CFrame.Angles(0, 0, math.rad(side * (16 - k * 11))), accent, Enum.Material.Neon, 0.05, nil, true)
			end
		end
	elseif state.cosmWings == "astralis" then
		-- Астралис: парящие звёздно-неоновые сегменты
		for side = -1, 1, 2 do
			local grp = (side == -1) and cosmData.WingsL or cosmData.WingsR
			for k = 1, 5 do
				local ang = math.rad(side * (28 - k * 11))
				local dist = 0.85 + k * 0.35
				makeCosmPart(grp, Vector3.new(1.5 - k * 0.14, 0.16, 0.08), CFrame.new(side * dist, 0.95 - k * 0.34, 0.24) * CFrame.Angles(0, 0, ang), accent, Enum.Material.Neon, 0.08, nil, true)
				makeCosmPart(grp, Vector3.new(0.18, 0.18, 0.18), CFrame.new(side * (dist + 0.65), 1.05 - k * 0.34, 0.24), white, Enum.Material.Neon, 0, Enum.PartType.Ball)
			end
		end
	elseif state.cosmWings == "spider" then
		-- Крылья Паука: 4 хитиновые суставчатые лапы с каждой стороны
		for side = -1, 1, 2 do
			local grp = (side == -1) and cosmData.WingsL or cosmData.WingsR
			for k = 1, 4 do
				local y = 0.65 - (k - 1) * 0.38
				local seg1 = CFrame.new(side * 0.95, y + 0.25, 0.25) * CFrame.Angles(0, 0, math.rad(side * (32 - k * 12)))
				makeCosmPart(grp, Vector3.new(1.45, 0.12, 0.12), seg1, dark, Enum.Material.Metal)
				local seg2 = CFrame.new(side * 1.95, y - 0.15, 0.35) * CFrame.Angles(0, 0, math.rad(side * (-38 - k * 6)))
				makeCosmPart(grp, Vector3.new(1.35, 0.09, 0.09), seg2, dark, Enum.Material.Metal)
				makeCosmPart(grp, Vector3.new(0.28, 0.11, 0.11), CFrame.new(side * 2.38, y - 0.62, 0.38) * CFrame.Angles(0, 0, math.rad(side * -52)), accent, Enum.Material.Neon, 0, nil, true)
			end
		end
	end

	if state.cosmHat == "halo" then
		for i = 0, 11 do
			local ang = math.rad(i * 30)
			makeCosmPart(cosmData.Hat, Vector3.new(0.14, 0.12, 0.42), CFrame.new(math.cos(ang) * 0.82, 1.15, math.sin(ang) * 0.82) * CFrame.Angles(0, -ang, 0), accent, Enum.Material.Neon, 0, nil, true)
		end
	elseif state.cosmHat == "blackhole_halo" then
		makeCosmPart(cosmData.Hat, Vector3.new(0.55, 0.55, 0.55), CFrame.new(0, 1.35, 0), Color3.new(0, 0, 0), Enum.Material.SmoothPlastic, 0, Enum.PartType.Ball)
		for i = 0, 15 do
			local ang = math.rad(i * 22.5)
			makeCosmPart(cosmData.Hat, Vector3.new(0.12, 0.07, 0.34), CFrame.new(math.cos(ang) * 0.72, 1.35, math.sin(ang) * 0.72) * CFrame.Angles(0, -ang, math.rad(14)), accent, Enum.Material.Neon, 0.08, nil, true)
		end
	elseif state.cosmHat == "crown" then
		local gold = Color3.fromRGB(251, 191, 36)
		makeCosmPart(cosmData.Hat, Vector3.new(1.32, 0.26, 1.32), CFrame.new(0, 0.65, 0), gold, Enum.Material.Metal)
		for i = 0, 4 do
			local ang = math.rad(i * 72)
			local x, z = math.cos(ang) * 0.56, math.sin(ang) * 0.56
			makeCosmPart(cosmData.Hat, Vector3.new(0.18, 0.45, 0.18), CFrame.new(x, 0.92, z), gold, Enum.Material.Metal)
			makeCosmPart(cosmData.Hat, Vector3.new(0.16, 0.16, 0.16), CFrame.new(x, 1.18, z), accent, Enum.Material.Neon, 0, Enum.PartType.Ball, true)
		end
	elseif state.cosmHat == "horns" then
		for side = -1, 1, 2 do
			makeCosmPart(cosmData.Hat, Vector3.new(0.22, 0.62, 0.22), CFrame.new(side * 0.46, 0.72, -0.25) * CFrame.Angles(math.rad(-22), 0, math.rad(side * -24)), dark, Enum.Material.Metal)
			makeCosmPart(cosmData.Hat, Vector3.new(0.16, 0.56, 0.16), CFrame.new(side * 0.66, 1.16, -0.35) * CFrame.Angles(math.rad(-8), 0, math.rad(side * -10)), accent, Enum.Material.Neon, 0, nil, true)
		end
	elseif state.cosmHat == "tophat" then
		makeCosmPart(cosmData.Hat, Vector3.new(0.14, 1.85, 1.85), CFrame.new(0, 0.62, 0) * CFrame.Angles(0, 0, math.rad(90)), dark, Enum.Material.SmoothPlastic, 0, Enum.PartType.Cylinder)
		makeCosmPart(cosmData.Hat, Vector3.new(1.05, 1.18, 1.18), CFrame.new(0, 1.15, 0) * CFrame.Angles(0, 0, math.rad(90)), dark, Enum.Material.SmoothPlastic, 0, Enum.PartType.Cylinder)
		makeCosmPart(cosmData.Hat, Vector3.new(0.18, 1.23, 1.23), CFrame.new(0, 0.78, 0) * CFrame.Angles(0, 0, math.rad(90)), accent, Enum.Material.Neon, 0, Enum.PartType.Cylinder, true)
	end

	if state.cosmBack ~= "none" then
		buildWeaponInto(cosmData.Back, state.cosmBack, accent, false)
	end
	if state.cosmHand ~= "none" then
		buildWeaponInto(cosmData.Hand, state.cosmHand, accent, true)
	end
	if state.cosmShoulder == "demon" then
		-- Питомец Демон над левым плечом
		makeCosmPart(cosmData.Shoulder, Vector3.new(0.45, 0.5, 0.45), CFrame.new(0, 0, 0), dark, Enum.Material.SmoothPlastic, 0, Enum.PartType.Ball)
		makeCosmPart(cosmData.Shoulder, Vector3.new(0.1, 0.25, 0.1), CFrame.new(-0.14, 0.28, -0.05) * CFrame.Angles(0, 0, math.rad(18)), accent, Enum.Material.Neon, 0, nil, true)
		makeCosmPart(cosmData.Shoulder, Vector3.new(0.1, 0.25, 0.1), CFrame.new(0.14, 0.28, -0.05) * CFrame.Angles(0, 0, math.rad(-18)), accent, Enum.Material.Neon, 0, nil, true)
		makeCosmPart(cosmData.Shoulder, Vector3.new(0.08, 0.08, 0.08), CFrame.new(-0.1, 0.05, -0.22), accent, Enum.Material.Neon, 0, Enum.PartType.Ball, true)
		makeCosmPart(cosmData.Shoulder, Vector3.new(0.08, 0.08, 0.08), CFrame.new(0.1, 0.05, -0.22), accent, Enum.Material.Neon, 0, Enum.PartType.Ball, true)
		makeCosmPart(cosmData.Shoulder, Vector3.new(0.42, 0.26, 0.05), CFrame.new(-0.34, 0.08, 0.14) * CFrame.Angles(0, math.rad(25), math.rad(-14)), accent, Enum.Material.Neon, 0.25, nil, true)
		makeCosmPart(cosmData.Shoulder, Vector3.new(0.42, 0.26, 0.05), CFrame.new(0.34, 0.08, 0.14) * CFrame.Angles(0, math.rad(-25), math.rad(14)), accent, Enum.Material.Neon, 0.25, nil, true)
	end
end

-- === ОПТИМИЗАЦИЯ МИРА И FASTFLAGS ===
local savedMaterials = setmetatable({}, { __mode = "k" })
local savedTextures = setmetatable({}, { __mode = "k" })
local savedWorldFx = setmetatable({}, { __mode = "k" })
local origQualityLevel = nil
local appliedFFlagCount = 0

local function hasSetFFlag()
	return type(setfflag) == "function"
end

local function applyFFlag(name, val)
	if not hasSetFFlag() then return false end
	local ok = pcall(setfflag, name, tostring(val))
	if ok then appliedFFlagCount += 1 end
	return ok
end

local function applyFFlagList(list)
	if not hasSetFFlag() then return 0 end
	local okCount = 0
	for _, pair in ipairs(list) do
		if pcall(setfflag, pair[1], tostring(pair[2])) then
			okCount += 1
		end
	end
	appliedFFlagCount += okCount
	return okCount
end

local function applyFpsCap(cap)
	if type(setfpscap) == "function" then
		pcall(setfpscap, cap)
	end
	if hasSetFFlag() and cap > 0 then
		pcall(setfflag, "DFIntTaskSchedulerTargetFps", tostring(cap))
	end
end

local function applyLowTextures(enable)
	if enable then
		for _, inst in ipairs(Workspace:GetDescendants()) do
			if not inst:IsDescendantOf(visualFolder) then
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
		for inst, mat in pairs(savedMaterials) do
			if inst and inst.Parent then inst.Material = mat end
		end
		table.clear(savedMaterials)
		for inst, tr in pairs(savedTextures) do
			if inst and inst.Parent then inst.Transparency = tr end
		end
		table.clear(savedTextures)
	end
end

local function applyNoWorldFx(enable)
	if enable then
		for _, inst in ipairs(Workspace:GetDescendants()) do
			if not inst:IsDescendantOf(visualFolder) then
				if inst:IsA("ParticleEmitter") or inst:IsA("Trail") or inst:IsA("Beam") or inst:IsA("Fire") or inst:IsA("Smoke") or inst:IsA("Sparkles") then
					if savedWorldFx[inst] == nil then savedWorldFx[inst] = inst.Enabled end
					inst.Enabled = false
				end
			end
		end
	else
		for inst, en in pairs(savedWorldFx) do
			if inst and inst.Parent then inst.Enabled = en end
		end
		table.clear(savedWorldFx)
	end
end

local function applyFpsOptimizations()
	Lighting.GlobalShadows = state.fpsNoShadows and false or ORIG_LIGHTING.GlobalShadows

	if state.fpsLowWater then
		terrain.WaterWaveSize = 0
		terrain.WaterWaveSpeed = 0
		terrain.WaterReflectance = 0
		terrain.WaterTransparency = 1
	else
		terrain.WaterWaveSize = ORIG_WATER.WaterWaveSize
		terrain.WaterWaveSpeed = ORIG_WATER.WaterWaveSpeed
		terrain.WaterReflectance = ORIG_WATER.WaterReflectance
		terrain.WaterTransparency = ORIG_WATER.WaterTransparency
	end

	pcall(function()
		local rSettings = settings().Rendering
		if state.fpsMinQuality then
			if origQualityLevel == nil then origQualityLevel = rSettings.QualityLevel end
			rSettings.QualityLevel = Enum.QualityLevel.Level01
		elseif origQualityLevel ~= nil then
			rSettings.QualityLevel = origQualityLevel
			origQualityLevel = nil
		end
	end)

	pcall(function()
		RunService:Set3dRenderingEnabled(not state.fpsDisable3D)
	end)

	if state.fpsCap > 0 then applyFpsCap(state.fpsCap) end
end

-- === ESP КОНТЕЙНЕР И СИСТЕМА ИГРОКОВ ===
local espFolder = Instance.new("Folder")
espFolder.Name = "NullVisuals_ESP"
espFolder.Parent = visualFolder

local espEntries = {}
local espWasEnabled = false
local ESP_ORBIT_CFG = {
	{ fx = 2.2, fy = 1.7, fz = 2.3, rx = 2.7, ry = 2.0, rz = 2.7, phase = 0.0 },
	{ fx = -2.4, fy = -1.6, fz = 2.1, rx = 2.5, ry = 1.8, rz = 2.9, phase = 3.14 },
}

local function destroyEspEntry(other)
	local e = espEntries[other]
	if not e then return end
	if e.Folder then e.Folder:Destroy() end
	espEntries[other] = nil
end

local function hideEspEntry(entry)
	if not entry.Active then return end
	entry.Active = false
	entry.Highlight.Enabled = false
	entry.Billboard.Enabled = false
	entry.SparkEmit.Enabled = false
	entry.PointLight.Enabled = false
	for _, orb in ipairs(entry.Orbits) do
		orb.Trail.Enabled = false
	end
end

local function createEspEntry(other)
	if other == player or espEntries[other] then return end
	local f = Instance.new("Folder")
	f.Name = "ESP_" .. other.Name
	f.Parent = espFolder

	local hl = Instance.new("Highlight")
	hl.Enabled = false
	hl.Parent = f

	local bb = Instance.new("BillboardGui")
	bb.Name = "InfoTag"
	bb.Size = UDim2.fromOffset(170, 38)
	bb.StudsOffset = Vector3.new(0, 3.1, 0)
	bb.AlwaysOnTop = true
	bb.Enabled = false
	bb.Parent = f

	local bg = Instance.new("Frame")
	bg.Size = UDim2.fromScale(1, 1)
	bg.BackgroundColor3 = Color3.fromRGB(11, 13, 22)
	bg.BackgroundTransparency = 0.22
	bg.BorderSizePixel = 0
	bg.Parent = bb
	local bgCorner = Instance.new("UICorner"); bgCorner.CornerRadius = UDim.new(0, 8); bgCorner.Parent = bg
	local bgStroke = Instance.new("UIStroke"); bgStroke.Thickness = 1.2; bgStroke.Transparency = 0.25; bgStroke.Color = BRAND_PURPLE; bgStroke.Parent = bg

	local nameLbl = Instance.new("TextLabel")
	nameLbl.Size = UDim2.new(1, -10, 0, 17)
	nameLbl.Position = UDim2.fromOffset(5, 2)
	nameLbl.BackgroundTransparency = 1
	nameLbl.Font = Enum.Font.GothamBold
	nameLbl.TextSize = 12
	nameLbl.TextColor3 = Color3.fromRGB(244, 246, 252)
	nameLbl.TextStrokeTransparency = 0.6
	nameLbl.Text = other.DisplayName
	nameLbl.Parent = bg

	local metaLbl = Instance.new("TextLabel")
	metaLbl.Size = UDim2.new(1, -10, 0, 14)
	metaLbl.Position = UDim2.fromOffset(5, 20)
	metaLbl.BackgroundTransparency = 1
	metaLbl.Font = Enum.Font.Code
	metaLbl.TextSize = 10
	metaLbl.TextColor3 = Color3.fromRGB(168, 180, 205)
	metaLbl.Text = "100 HP • 0m"
	metaLbl.Parent = bg

	local sparkPart = makeVolumePart("ESPSpark_" .. other.Name, Vector3.new(5.5, 5.5, 5.5), f)
	local sparkEmit = Instance.new("ParticleEmitter")
	sparkEmit.Enabled = false; sparkEmit.Rate = 18; sparkEmit.Lifetime = NumberRange.new(1.3, 2.4); sparkEmit.Speed = NumberRange.new(0.4, 1.3)
	sparkEmit.SpreadAngle = Vector2.new(180, 180); sparkEmit.LightEmission = 1; sparkEmit.Drag = 2.0
	sparkEmit.RotSpeed = NumberRange.new(-90, 90); sparkEmit.Rotation = NumberRange.new(0, 360)
	sparkEmit.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.25, 0.22), NumberSequenceKeypoint.new(0.75, 0.16), NumberSequenceKeypoint.new(1, 0) })
	sparkEmit.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.2, 0.08), NumberSequenceKeypoint.new(0.8, 0.15), NumberSequenceKeypoint.new(1, 1) })
	sparkEmit.Parent = sparkPart

	local lightPart = makeVolumePart("ESPLight_" .. other.Name, Vector3.new(1, 1, 1), f)
	local pLight = Instance.new("PointLight")
	pLight.Brightness = 1.4; pLight.Range = 12; pLight.Enabled = false; pLight.Parent = lightPart

	local orbits = {}
	for i, cfg in ipairs(ESP_ORBIT_CFG) do
		local node = makeVolumePart("ESPOrbit_" .. i, Vector3.new(0.2, 0.2, 0.2), f)
		local a0 = Instance.new("Attachment"); a0.Position = Vector3.new(0, 0.15, 0); a0.Parent = node
		local a1 = Instance.new("Attachment"); a1.Position = Vector3.new(0, -0.15, 0); a1.Parent = node
		local tr = Instance.new("Trail")
		tr.Attachment0 = a0; tr.Attachment1 = a1; tr.FaceCamera = true; tr.LightEmission = 1; tr.Lifetime = 0.45; tr.MinLength = 0.05
		tr.WidthScale = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.15), NumberSequenceKeypoint.new(0.25, 1.0), NumberSequenceKeypoint.new(1, 0) })
		tr.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.08), NumberSequenceKeypoint.new(0.6, 0.35), NumberSequenceKeypoint.new(1, 1) })
		tr.Enabled = false; tr.Parent = node
		table.insert(orbits, { Part = node, Trail = tr, Cfg = cfg })
	end

	espEntries[other] = {
		Folder = f,
		Highlight = hl,
		Billboard = bb,
		Stroke = bgStroke,
		NameLbl = nameLbl,
		MetaLbl = metaLbl,
		SparkPart = sparkPart,
		SparkEmit = sparkEmit,
		LightPart = lightPart,
		PointLight = pLight,
		Orbits = orbits,
		Active = false,
		LastColor = nil,
		LastMeta = "",
	}
end

for _, p in ipairs(Players:GetPlayers()) do createEspEntry(p) end
Players.PlayerAdded:Connect(createEspEntry)
Players.PlayerRemoving:Connect(destroyEspEntry)

local auroraFolder = Instance.new("Folder"); auroraFolder.Name = "AuroraBorealis"; auroraFolder.Parent = visualFolder
local auroraBands = {}
local AURORA_DEFS = {
	{ Offset = Vector3.new(-90, 125, -160), Span = 260, Width = 46, Phase = 0.0, C1 = Color3.fromRGB(45, 255, 175), C2 = Color3.fromRGB(130, 85, 255) },
	{ Offset = Vector3.new(40, 145, -210), Span = 300, Width = 55, Phase = 2.1, C1 = Color3.fromRGB(56, 220, 255), C2 = Color3.fromRGB(190, 75, 255) },
	{ Offset = Vector3.new(-30, 135, 175), Span = 250, Width = 44, Phase = 4.2, C1 = Color3.fromRGB(80, 255, 160), C2 = Color3.fromRGB(99, 102, 241) },
}
for i, def in ipairs(AURORA_DEFS) do
	local p0 = makeVolumePart("AuroraA_" .. i, Vector3.new(1, 1, 1), auroraFolder)
	local p1 = makeVolumePart("AuroraB_" .. i, Vector3.new(1, 1, 1), auroraFolder)
	local a0 = Instance.new("Attachment"); a0.Orientation = Vector3.new(0, 0, 90); a0.Parent = p0
	local a1 = Instance.new("Attachment"); a1.Orientation = Vector3.new(0, 0, 90); a1.Parent = p1
	local beam = Instance.new("Beam")
	beam.Attachment0 = a0; beam.Attachment1 = a1; beam.Width0 = def.Width; beam.Width1 = def.Width * 1.15
	beam.LightEmission = 1; beam.Segments = 28; beam.FaceCamera = false
	beam.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, def.C1), ColorSequenceKeypoint.new(0.5, def.C2), ColorSequenceKeypoint.new(1, def.C1) })
	beam.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.25, 0.45), NumberSequenceKeypoint.new(0.5, 0.3), NumberSequenceKeypoint.new(0.75, 0.45), NumberSequenceKeypoint.new(1, 1) })
	beam.Enabled = state.aurora; beam.Parent = p0
	table.insert(auroraBands, { P0 = p0, P1 = p1, Beam = beam, Def = def })
end

local bhModel = Instance.new("Model"); bhModel.Name = "SkyBlackHole"; bhModel.Parent = visualFolder
local bhCore = Instance.new("Part"); bhCore.Shape = Enum.PartType.Ball; bhCore.Size = Vector3.new(26, 26, 26); bhCore.Anchored = true; bhCore.CanCollide = false; bhCore.CanQuery = false; bhCore.CanTouch = false; bhCore.CastShadow = false; bhCore.Material = Enum.Material.SmoothPlastic; bhCore.Color = Color3.new(0, 0, 0); bhCore.Transparency = 1; bhCore.Parent = bhModel
local bhHalo = Instance.new("Part"); bhHalo.Shape = Enum.PartType.Ball; bhHalo.Size = Vector3.new(28.2, 28.2, 28.2); bhHalo.Anchored = true; bhHalo.CanCollide = false; bhHalo.CanQuery = false; bhHalo.CanTouch = false; bhHalo.CastShadow = false; bhHalo.Material = Enum.Material.Neon; bhHalo.Color = BRAND_PURPLE; bhHalo.Transparency = 1; bhHalo.Parent = bhModel
local bhDisk1 = Instance.new("Part"); bhDisk1.Size = Vector3.new(1, 1, 1); bhDisk1.Anchored = true; bhDisk1.CanCollide = false; bhDisk1.CanQuery = false; bhDisk1.CanTouch = false; bhDisk1.CastShadow = false; bhDisk1.Material = Enum.Material.Neon; bhDisk1.Color = Color3.fromRGB(195, 130, 255); bhDisk1.Transparency = 1
local dMesh1 = Instance.new("SpecialMesh"); dMesh1.MeshType = Enum.MeshType.Sphere; dMesh1.Scale = Vector3.new(64, 0.8, 64); dMesh1.Parent = bhDisk1; bhDisk1.Parent = bhModel
local bhDisk2 = Instance.new("Part"); bhDisk2.Size = Vector3.new(1, 1, 1); bhDisk2.Anchored = true; bhDisk2.CanCollide = false; bhDisk2.CanQuery = false; bhDisk2.CanTouch = false; bhDisk2.CastShadow = false; bhDisk2.Material = Enum.Material.Neon; bhDisk2.Color = Color3.fromRGB(95, 195, 255); bhDisk2.Transparency = 1
local dMesh2 = Instance.new("SpecialMesh"); dMesh2.MeshType = Enum.MeshType.Sphere; dMesh2.Scale = Vector3.new(84, 0.35, 84); dMesh2.Parent = bhDisk2; bhDisk2.Parent = bhModel
local bhSparks = Instance.new("ParticleEmitter"); bhSparks.Enabled = false; bhSparks.Rate = 45; bhSparks.Lifetime = NumberRange.new(1.5, 3.0); bhSparks.Speed = NumberRange.new(8, 18); bhSparks.SpreadAngle = Vector2.new(180, 25); bhSparks.LightEmission = 1; bhSparks.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1.4), NumberSequenceKeypoint.new(1, 0) }); bhSparks.Color = ColorSequence.new(Color3.fromRGB(230, 180, 255), Color3.fromRGB(90, 170, 255)); bhSparks.Parent = bhDisk1

local function applyAllVisuals()
	local meta = WEATHER_META[state.weather]
	local sky = SKY_PRESETS[state.skyMode]
	local tPreset = TIME_PRESETS[state.timeMode]
	local pal = PALETTE_PRESETS[state.palette]
	local ti = TweenInfo.new(0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)

	if state.timeMode == "keep" then
		TweenService:Create(Lighting, ti, { ClockTime = ORIG_LIGHTING.ClockTime, Brightness = ORIG_LIGHTING.Brightness * (state.ultraMode and 1.15 or 1.0), Ambient = ORIG_LIGHTING.Ambient, OutdoorAmbient = ORIG_LIGHTING.OutdoorAmbient }):Play()
	else
		TweenService:Create(Lighting, ti, { ClockTime = tPreset.ClockTime, Brightness = tPreset.Brightness * (state.ultraMode and 1.15 or 1.0), Ambient = tPreset.Ambient, OutdoorAmbient = tPreset.Outdoor }):Play()
	end

	clouds.Enabled = true
	TweenService:Create(clouds, ti, { Cover = sky.Cover, Density = sky.Density, Color = sky.Color }):Play()

	local isFog = (state.weather == "Fog")
	TweenService:Create(atmosphere, ti, { Density = isFog and 0.68 or sky.AtmoDens, Haze = isFog and 6.5 or sky.AtmoHaze, Offset = isFog and 0.15 or 0.25, Color = isFog and Color3.fromRGB(195, 210, 230) or sky.Color, Glare = state.ultraMode and 0.45 or 0.08 }):Play()
	Lighting.FogStart = isFog and 12 or ORIG_LIGHTING.FogStart
	Lighting.FogEnd = isFog and 145 or ORIG_LIGHTING.FogEnd

	Lighting.EnvironmentSpecularScale = state.ultraMode and 1.0 or ORIG_LIGHTING.EnvironmentSpecularScale
	Lighting.EnvironmentDiffuseScale = state.ultraMode and 1.0 or ORIG_LIGHTING.EnvironmentDiffuseScale
	Lighting.ShadowSoftness = state.ultraMode and 0.15 or ORIG_LIGHTING.ShadowSoftness
	Lighting.ExposureCompensation = state.ultraMode and 0.16 or ORIG_LIGHTING.ExposureCompensation

	TweenService:Create(colorCorrection, ti, { TintColor = pal.Tint, Saturation = pal.Sat + (state.ultraMode and 0.28 or 0), Contrast = pal.Con + (state.ultraMode and 0.14 or 0) }):Play()
	colorCorrection.Brightness = state.gamma

	bloom.Enabled = state.softBloom or state.ultraMode or state.playerGlow or state.orbitTrails or state.espEnabled or state.cosmWings ~= "none" or state.cosmHat ~= "none" or state.cosmBack ~= "none" or state.cosmHand ~= "none"
	bloom.Intensity = state.ultraMode and 0.72 or (state.softBloom and 0.52 or 0.25)
	bloom.Size = state.ultraMode and 30 or 24
	bloom.Threshold = state.ultraMode and 0.92 or 1.05
	sunRays.Intensity = state.ultraMode and 0.24 or 0.08
	depthOfField.Enabled = state.ultraMode

	if state.starrySky then
		if not starSky or not starSky.Parent then
			starSky = Instance.new("Sky"); starSky.Name = "NullVisuals_StarSky"; starSky.StarCount = 5000; starSky.CelestialBodiesShown = true; starSky.Parent = Lighting
		end
	elseif starSky then starSky:Destroy(); starSky = nil end

	for _, item in ipairs(snowEmitters) do item.Emitter.Enabled = (state.weather == "Snow"); item.Emitter.Rate = item.BaseRate * state.density end
	for _, item in ipairs(leafEmitters) do item.Emitter.Enabled = (state.weather == "Leaves"); item.Emitter.Rate = item.BaseRate * state.density end
	for _, item in ipairs(fogEmitters) do item.Emitter.Enabled = isFog; item.Emitter.Rate = item.BaseRate * state.density end

	ambientEmitter.Enabled = state.particles; ambientEmitter.Color = meta.AmbientColor
	playerHighlight.Enabled = state.playerGlow; playerHighlight.OutlineColor = meta.Accent
	playerLight.Enabled = state.playerGlow; playerLight.Color = meta.Accent
	for _, o in ipairs(orbitNodes) do o.Trail.Enabled = state.orbitTrails end
	for _, b in ipairs(auroraBands) do b.Beam.Enabled = state.aurora end

	bhCore.Transparency = state.blackHole and 0 or 1
	bhHalo.Transparency = state.blackHole and 0.35 or 1
	bhDisk1.Transparency = state.blackHole and 0.22 or 1
	bhDisk2.Transparency = state.blackHole and 0.55 or 1
	bhSparks.Enabled = state.blackHole

	applyFpsOptimizations()
end

-- ==========================================
-- 3. ЧИСТЫЙ БЕЗРАМОЧНЫЙ UI
-- ==========================================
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

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "NullVisualsUI"
screenGui.DisplayOrder = 999
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = playerGui

local function addCorner(inst, r) local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, r); c.Parent = inst; return c end
local function addStroke(inst, tr, col, thick)
	local s = Instance.new("UIStroke")
	s.Color = col or UI.Border; s.Transparency = tr or 0.88; s.Thickness = thick or 1; s.Parent = inst
	return s
end

local function addBounce(btn)
	local sc = Instance.new("UIScale"); sc.Scale = 1; sc.Parent = btn
	btn.MouseEnter:Connect(function() TweenService:Create(sc, TweenInfo.new(0.16, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.03 }):Play() end)
	btn.MouseLeave:Connect(function() TweenService:Create(sc, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1.0 }):Play() end)
	btn.MouseButton1Down:Connect(function() TweenService:Create(sc, TweenInfo.new(0.08), { Scale = 0.94 }):Play() end)
	btn.MouseButton1Up:Connect(function() TweenService:Create(sc, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.02 }):Play() end)
end

local fontItems, locItems = {}, {}
local function regFont(inst, baseSize, isBold)
	inst.TextSize = baseSize + state.fontSize
	table.insert(fontItems, { Obj = inst, Base = baseSize, Bold = (isBold ~= false) })
end
local function regLoc(inst, locKey) inst.Text = L(locKey); table.insert(locItems, { Obj = inst, Key = locKey }) end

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

local topHudPad = Instance.new("UIPadding"); topHudPad.PaddingLeft = UDim.new(0, 10); topHudPad.PaddingRight = UDim.new(0, 10); topHudPad.Parent = topHud
local topHudStroke = addStroke(topHud, 0.25, BRAND_PURPLE, 1.3)
local islandStrokeGrad = Instance.new("UIGradient")
islandStrokeGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, BRAND_PURPLE),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(99, 102, 241)),
	ColorSequenceKeypoint.new(1, BRAND_PURPLE),
})
islandStrokeGrad.Parent = topHudStroke

local topHudScale = Instance.new("UIScale"); topHudScale.Scale = 1; topHudScale.Parent = topHud
local topHudText = Instance.new("TextLabel")
topHudText.AutomaticSize = Enum.AutomaticSize.X
topHudText.Size = UDim2.fromOffset(0, 28)
topHudText.BackgroundTransparency = 1
topHudText.RichText = true
topHudText.TextColor3 = UI.Text
regFont(topHudText, 12, true)
topHudText.Parent = topHud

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

local mainScale = Instance.new("UIScale"); mainScale.Scale = state.uiScale; mainScale.Parent = mainContainer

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

local mainWin = Instance.new("Frame")
mainWin.Size = UDim2.fromScale(1, 1)
mainWin.BackgroundColor3 = UI.ShellBg
mainWin.BackgroundTransparency = 0.06
mainWin.BorderSizePixel = 0
mainWin.ClipsDescendants = true
mainWin.ZIndex = 5
mainWin.Parent = mainContainer
addCorner(mainWin, 20)

-- Шапка
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 60)
header.BackgroundColor3 = UI.HeaderBg
header.BackgroundTransparency = 0.25
header.BorderSizePixel = 0
header.Parent = mainWin
addCorner(header, 20)
makeDraggable(mainContainer, header)

local logoWrap = Instance.new("Frame")
logoWrap.Size = UDim2.fromOffset(38, 38)
logoWrap.Position = UDim2.fromOffset(16, 11)
logoWrap.BackgroundTransparency = 1
logoWrap.Parent = header

local logoGlowOuter = Instance.new("Frame")
logoGlowOuter.AnchorPoint = Vector2.new(0.5, 0.5)
logoGlowOuter.Position = UDim2.fromScale(0.5, 0.5)
logoGlowOuter.Size = UDim2.fromOffset(52, 52)
logoGlowOuter.BackgroundColor3 = BRAND_PURPLE
logoGlowOuter.BackgroundTransparency = 0.84
logoGlowOuter.BorderSizePixel = 0
logoGlowOuter.Parent = logoWrap
addCorner(logoGlowOuter, 16)

local logoGlowInner = Instance.new("Frame")
logoGlowInner.AnchorPoint = Vector2.new(0.5, 0.5)
logoGlowInner.Position = UDim2.fromScale(0.5, 0.5)
logoGlowInner.Size = UDim2.fromOffset(44, 44)
logoGlowInner.BackgroundColor3 = Color3.fromRGB(192, 132, 252)
logoGlowInner.BackgroundTransparency = 0.72
logoGlowInner.BorderSizePixel = 0
logoGlowInner.Parent = logoWrap
addCorner(logoGlowInner, 14)

local badgeIcon = Instance.new("Frame")
badgeIcon.Size = UDim2.fromScale(1, 1)
badgeIcon.BackgroundColor3 = Color3.fromRGB(130, 60, 225)
badgeIcon.BorderSizePixel = 0
badgeIcon.ZIndex = 2
badgeIcon.Parent = logoWrap
addCorner(badgeIcon, 11)

local badgeGrad = Instance.new("UIGradient")
badgeGrad.Color = ColorSequence.new(Color3.fromRGB(192, 110, 255), Color3.fromRGB(98, 48, 210))
badgeGrad.Rotation = 135
badgeGrad.Parent = badgeIcon

local nGlowText = Instance.new("TextLabel")
nGlowText.Size = UDim2.fromScale(1, 1); nGlowText.BackgroundTransparency = 1; nGlowText.Text = "N"; nGlowText.TextColor3 = Color3.fromRGB(230, 195, 255); nGlowText.TextTransparency = 0.5; nGlowText.Font = Enum.Font.GothamBlack; nGlowText.TextSize = 23; nGlowText.ZIndex = 3; nGlowText.Parent = badgeIcon

local badgeGlyph = Instance.new("TextLabel")
badgeGlyph.Size = UDim2.fromScale(1, 1); badgeGlyph.BackgroundTransparency = 1; badgeGlyph.Text = "N"; badgeGlyph.TextColor3 = Color3.fromRGB(255, 255, 255); badgeGlyph.Font = Enum.Font.GothamBlack; badgeGlyph.TextSize = 19; badgeGlyph.ZIndex = 4; badgeGlyph.Parent = badgeIcon

local headerTitle = Instance.new("TextLabel"); headerTitle.Size = UDim2.fromOffset(220, 20); headerTitle.Position = UDim2.fromOffset(66, 12); headerTitle.BackgroundTransparency = 1; headerTitle.Text = "Null visual"; headerTitle.TextXAlignment = Enum.TextXAlignment.Left; headerTitle.TextColor3 = BRAND_PURPLE; regFont(headerTitle, 16, true); headerTitle.Parent = header
local headerSub = Instance.new("TextLabel"); headerSub.Size = UDim2.fromOffset(440, 16); headerSub.Position = UDim2.fromOffset(66, 33); headerSub.BackgroundTransparency = 1; headerSub.TextXAlignment = Enum.TextXAlignment.Left; headerSub.TextColor3 = UI.Muted; regFont(headerSub, 11, false); regLoc(headerSub, "sub"); headerSub.Parent = header

local resetBtn = Instance.new("TextButton"); resetBtn.Size = UDim2.fromOffset(80, 30); resetBtn.Position = UDim2.new(1, -176, 0.5, -15); resetBtn.BackgroundColor3 = UI.CardBg; resetBtn.BackgroundTransparency = 0.25; resetBtn.TextColor3 = UI.Text; resetBtn.AutoButtonColor = false; resetBtn.BorderSizePixel = 0; regFont(resetBtn, 11, true); regLoc(resetBtn, "reset"); resetBtn.Parent = header; addCorner(resetBtn, 10); addBounce(resetBtn)
local closeBtn = Instance.new("TextButton"); closeBtn.Size = UDim2.fromOffset(78, 30); closeBtn.Position = UDim2.new(1, -90, 0.5, -15); closeBtn.BackgroundColor3 = Color3.fromRGB(72, 22, 36); closeBtn.BackgroundTransparency = 0.15; closeBtn.TextColor3 = Color3.fromRGB(254, 205, 211); closeBtn.AutoButtonColor = false; closeBtn.BorderSizePixel = 0; regFont(closeBtn, 11, true); regLoc(closeBtn, "close"); closeBtn.Parent = header; addCorner(closeBtn, 10); addBounce(closeBtn)

-- Сайдбар (9 разделов + ULTRA RTX + подсказка)
local sidebar = Instance.new("Frame"); sidebar.Size = UDim2.new(0, 192, 1, -72); sidebar.Position = UDim2.fromOffset(8, 64); sidebar.BackgroundColor3 = UI.SidebarBg; sidebar.BackgroundTransparency = 0.25; sidebar.BorderSizePixel = 0; sidebar.Parent = mainWin
addCorner(sidebar, 16)

local navHeader = Instance.new("TextLabel"); navHeader.Size = UDim2.new(1, -24, 0, 14); navHeader.Position = UDim2.fromOffset(14, 8); navHeader.BackgroundTransparency = 1; navHeader.TextXAlignment = Enum.TextXAlignment.Left; navHeader.TextColor3 = UI.Dim; regFont(navHeader, 10, true); regLoc(navHeader, "sections"); navHeader.Parent = sidebar

local navSlider = Instance.new("Frame"); navSlider.Size = UDim2.fromOffset(3, 20); navSlider.Position = UDim2.fromOffset(4, 36); navSlider.BackgroundColor3 = BRAND_PURPLE; navSlider.BorderSizePixel = 0; navSlider.ZIndex = 12; navSlider.Parent = sidebar; addCorner(navSlider, 99)

local navButtons = {}
local function makeNavCard(yPos, key, titleKey, subKey, iconColor)
	local b = Instance.new("TextButton"); b.Size = UDim2.new(1, -18, 0, 32); b.Position = UDim2.fromOffset(9, yPos); b.BackgroundColor3 = UI.CardBg; b.BackgroundTransparency = 1; b.Text = ""; b.AutoButtonColor = false; b.BorderSizePixel = 0; b.Parent = sidebar
	addCorner(b, 9); local st = addStroke(b, 1, UI.Border, 1); addBounce(b)

	local ic = Instance.new("Frame"); ic.Size = UDim2.fromOffset(20, 20); ic.Position = UDim2.fromOffset(7, 6); ic.BackgroundColor3 = iconColor; ic.BackgroundTransparency = 0.82; ic.BorderSizePixel = 0; ic.Parent = b; addCorner(ic, 6)
	local icDot = Instance.new("Frame"); icDot.Size = UDim2.fromOffset(7, 7); icDot.AnchorPoint = Vector2.new(0.5, 0.5); icDot.Position = UDim2.fromScale(0.5, 0.5); icDot.BackgroundColor3 = iconColor; icDot.BorderSizePixel = 0; icDot.Parent = ic; addCorner(icDot, 99)

	local t = Instance.new("TextLabel"); t.Size = UDim2.new(1, -36, 0, 13); t.Position = UDim2.fromOffset(33, 3); t.BackgroundTransparency = 1; t.TextXAlignment = Enum.TextXAlignment.Left; t.TextColor3 = UI.Text; regFont(t, 11, true); regLoc(t, titleKey); t.Parent = b
	local s = Instance.new("TextLabel"); s.Size = UDim2.new(1, -36, 0, 11); s.Position = UDim2.fromOffset(33, 17); s.BackgroundTransparency = 1; s.TextXAlignment = Enum.TextXAlignment.Left; s.TextColor3 = UI.Muted; regFont(s, 9, false); regLoc(s, subKey); s.Parent = b
	navButtons[key] = { Btn = b, Stroke = st, Title = t, Y = yPos }
	return b
end

local navAll = makeNavCard(28, "all", "navAll", "navAllSub", BRAND_PURPLE)
local navWeather = makeNavCard(62, "weather", "navWeather", "navWeatherSub", Color3.fromRGB(56, 189, 248))
local navVisual = makeNavCard(96, "visual", "navVisual", "navVisualSub", Color3.fromRGB(192, 132, 252))
local navEsp = makeNavCard(130, "esp", "navEsp", "navEspSub", Color3.fromRGB(244, 63, 94))
local navCosm = makeNavCard(164, "cosm", "navCosm", "navCosmSub", Color3.fromRGB(236, 72, 153))
local navHv = makeNavCard(198, "hv", "navHv", "navHvSub", Color3.fromRGB(199, 21, 133))
local navFps = makeNavCard(232, "fps", "navFps", "navFpsSub", Color3.fromRGB(34, 197, 94))
local navMisc = makeNavCard(266, "misc", "navMisc", "navMiscSub", Color3.fromRGB(52, 211, 153))

local ultraBtn = Instance.new("TextButton"); ultraBtn.Size = UDim2.new(1, -18, 0, 40); ultraBtn.Position = UDim2.fromOffset(9, 306); ultraBtn.BackgroundColor3 = UI.CardBg; ultraBtn.BackgroundTransparency = 0.4; ultraBtn.Text = ""; ultraBtn.AutoButtonColor = false; ultraBtn.BorderSizePixel = 0; ultraBtn.Parent = sidebar; addCorner(ultraBtn, 11)
local ultraStroke = addStroke(ultraBtn, 0.85, Color3.fromRGB(251, 191, 36), 1.2); addBounce(ultraBtn)
local ultraTitle = Instance.new("TextLabel"); ultraTitle.Size = UDim2.new(1, -18, 0, 14); ultraTitle.Position = UDim2.fromOffset(12, 5); ultraTitle.BackgroundTransparency = 1; ultraTitle.Text = "ULTRA RTX"; ultraTitle.TextXAlignment = Enum.TextXAlignment.Left; ultraTitle.TextColor3 = UI.Text; regFont(ultraTitle, 11, true); ultraTitle.Parent = ultraBtn
local ultraSub = Instance.new("TextLabel"); ultraSub.Size = UDim2.new(1, -18, 0, 12); ultraSub.Position = UDim2.fromOffset(12, 21); ultraSub.BackgroundTransparency = 1; ultraSub.TextXAlignment = Enum.TextXAlignment.Left; ultraSub.TextColor3 = UI.Muted; regFont(ultraSub, 9, false); ultraSub.Parent = ultraBtn

local hintBar = Instance.new("Frame"); hintBar.Size = UDim2.new(1, -18, 0, 30); hintBar.Position = UDim2.new(0, 9, 1, -38); hintBar.BackgroundColor3 = UI.CardBg; hintBar.BackgroundTransparency = 0.65; hintBar.BorderSizePixel = 0; hintBar.Parent = sidebar; addCorner(hintBar, 10)
local hintLbl = Instance.new("TextLabel"); hintLbl.Size = UDim2.new(1, -40, 1, 0); hintLbl.Position = UDim2.fromOffset(10, 0); hintLbl.BackgroundTransparency = 1; hintLbl.TextXAlignment = Enum.TextXAlignment.Left; hintLbl.TextColor3 = UI.Muted; regFont(hintLbl, 10, false); regLoc(hintLbl, "hint"); hintLbl.Parent = hintBar
local hintKey = Instance.new("TextLabel"); hintKey.Size = UDim2.fromOffset(22, 18); hintKey.Position = UDim2.new(1, -30, 0.5, -9); hintKey.BackgroundColor3 = UI.Track; hintKey.Text = "M"; hintKey.TextColor3 = UI.Text; hintKey.Font = Enum.Font.Code; hintKey.TextSize = 10; hintKey.BorderSizePixel = 0; hintKey.Parent = hintBar; addCorner(hintKey, 6)

-- Правая прокручиваемая область
local contentScroll = Instance.new("ScrollingFrame")
contentScroll.Size = UDim2.new(1, -214, 1, -72); contentScroll.Position = UDim2.fromOffset(208, 64)
contentScroll.BackgroundTransparency = 1; contentScroll.BorderSizePixel = 0; contentScroll.ScrollBarThickness = 4; contentScroll.ScrollBarImageColor3 = BRAND_PURPLE
contentScroll.CanvasSize = UDim2.new(0, 0, 0, 0); contentScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y; contentScroll.Parent = mainWin

local colsHolder = Instance.new("Frame"); colsHolder.Size = UDim2.new(1, -10, 0, 0); colsHolder.AutomaticSize = Enum.AutomaticSize.Y; colsHolder.BackgroundTransparency = 1; colsHolder.Parent = contentScroll
local padBot = Instance.new("UIPadding"); padBot.PaddingBottom = UDim.new(0, 18); padBot.Parent = colsHolder

local colWeather = Instance.new("Frame"); colWeather.Size = UDim2.new(0.5, -6, 0, 0); colWeather.AutomaticSize = Enum.AutomaticSize.Y; colWeather.BackgroundTransparency = 1; colWeather.Parent = colsHolder
local cwLayout = Instance.new("UIListLayout"); cwLayout.Padding = UDim.new(0, 10); cwLayout.SortOrder = Enum.SortOrder.LayoutOrder; cwLayout.Parent = colWeather

local colVisual = Instance.new("Frame"); colVisual.Size = UDim2.new(0.5, -6, 0, 0); colVisual.Position = UDim2.new(0.5, 6, 0, 0); colVisual.AutomaticSize = Enum.AutomaticSize.Y; colVisual.BackgroundTransparency = 1; colVisual.Parent = colsHolder
local cvLayout = Instance.new("UIListLayout"); cvLayout.Padding = UDim.new(0, 10); cvLayout.SortOrder = Enum.SortOrder.LayoutOrder; cvLayout.Parent = colVisual

local colEsp = Instance.new("Frame"); colEsp.Size = UDim2.new(1, 0, 0, 0); colEsp.AutomaticSize = Enum.AutomaticSize.Y; colEsp.BackgroundTransparency = 1; colEsp.Visible = false; colEsp.Parent = colsHolder
local ceLayout = Instance.new("UIListLayout"); ceLayout.Padding = UDim.new(0, 10); ceLayout.SortOrder = Enum.SortOrder.LayoutOrder; ceLayout.Parent = colEsp

local colCosm = Instance.new("Frame"); colCosm.Size = UDim2.new(1, 0, 0, 0); colCosm.AutomaticSize = Enum.AutomaticSize.Y; colCosm.BackgroundTransparency = 1; colCosm.Visible = false; colCosm.Parent = colsHolder
local ccLayout = Instance.new("UIListLayout"); ccLayout.Padding = UDim.new(0, 10); ccLayout.SortOrder = Enum.SortOrder.LayoutOrder; ccLayout.Parent = colCosm

local colFps = Instance.new("Frame"); colFps.Size = UDim2.new(1, 0, 0, 0); colFps.AutomaticSize = Enum.AutomaticSize.Y; colFps.BackgroundTransparency = 1; colFps.Visible = false; colFps.Parent = colsHolder
local cfLayout = Instance.new("UIListLayout"); cfLayout.Padding = UDim.new(0, 10); cfLayout.SortOrder = Enum.SortOrder.LayoutOrder; cfLayout.Parent = colFps

local colMisc = Instance.new("Frame"); colMisc.Size = UDim2.new(1, 0, 0, 0); colMisc.AutomaticSize = Enum.AutomaticSize.Y; colMisc.BackgroundTransparency = 1; colMisc.Visible = false; colMisc.Parent = colsHolder
local cmLayout = Instance.new("UIListLayout"); cmLayout.Padding = UDim.new(0, 10); cmLayout.SortOrder = Enum.SortOrder.LayoutOrder; cmLayout.Parent = colMisc

local colHv = Instance.new("Frame"); colHv.Size = UDim2.new(1, 0, 0, 0); colHv.AutomaticSize = Enum.AutomaticSize.Y; colHv.BackgroundTransparency = 1; colHv.Visible = false; colHv.Parent = colsHolder
local chvLayout = Instance.new("UIListLayout"); chvLayout.Padding = UDim.new(0, 10); chvLayout.SortOrder = Enum.SortOrder.LayoutOrder; chvLayout.Parent = colHv

local accentElements, sliderUpdaters, toggleUpdaters = {}, {}, {}

local function makeColHeader(parent, locKey, tag, order)
	local h = Instance.new("Frame"); h.Size = UDim2.new(1, 0, 0, 26); h.BackgroundTransparency = 1; h.LayoutOrder = order; h.Parent = parent
	local t = Instance.new("TextLabel"); t.Size = UDim2.new(1, -76, 1, 0); t.BackgroundTransparency = 1; t.TextXAlignment = Enum.TextXAlignment.Left; t.TextColor3 = UI.Text; regFont(t, 14, true); regLoc(t, locKey); t.Parent = h
	local tg = Instance.new("TextLabel"); tg.Size = UDim2.fromOffset(66, 20); tg.Position = UDim2.new(1, -66, 0.5, -10); tg.BackgroundColor3 = UI.CardBg; tg.BackgroundTransparency = 0.45; tg.Text = tag; tg.TextColor3 = UI.Muted; tg.Font = Enum.Font.Code; tg.TextSize = 9; tg.BorderSizePixel = 0; tg.Parent = h; addCorner(tg, 8)
end

local function makeCard(parent, height, order)
	local f = Instance.new("Frame"); f.Size = UDim2.new(1, 0, 0, height); f.BackgroundColor3 = UI.CardBg; f.BackgroundTransparency = 0.52; f.BorderSizePixel = 0; f.LayoutOrder = order; f.Parent = parent
	addCorner(f, 14)
	local st = addStroke(f, 0.9)
	f.MouseEnter:Connect(function()
		TweenService:Create(f, TweenInfo.new(0.16), { BackgroundTransparency = 0.36 }):Play()
		TweenService:Create(st, TweenInfo.new(0.16), { Transparency = 0.65, Color = WEATHER_META[state.weather].Accent }):Play()
	end)
	f.MouseLeave:Connect(function()
		TweenService:Create(f, TweenInfo.new(0.2), { BackgroundTransparency = 0.52 }):Play()
		TweenService:Create(st, TweenInfo.new(0.2), { Transparency = 0.9, Color = UI.Border }):Play()
	end)
	return f
end

local function makeSwitch(parent, pos, getVal, onToggle)
	local sw = Instance.new("TextButton"); sw.Size = UDim2.fromOffset(42, 22); sw.Position = pos; sw.Text = ""; sw.AutoButtonColor = false; sw.BorderSizePixel = 0; sw.Parent = parent; addCorner(sw, 99)
	local dot = Instance.new("Frame"); dot.Size = UDim2.fromOffset(16, 16); dot.BackgroundColor3 = Color3.fromRGB(255, 255, 255); dot.BorderSizePixel = 0; dot.Parent = sw; addCorner(dot, 99)
	local function refresh()
		local on = getVal()
		TweenService:Create(sw, TweenInfo.new(0.22), { BackgroundColor3 = on and WEATHER_META[state.weather].Accent or UI.Track }):Play()
		TweenService:Create(dot, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = on and UDim2.fromOffset(23, 3) or UDim2.fromOffset(3, 3) }):Play()
	end
	table.insert(toggleUpdaters, refresh)
	sw.MouseButton1Click:Connect(function() onToggle(not getVal()); refresh() end)
	refresh()
end

local function makeToggleRowCard(parent, order, titleKey, subKey, getVal, onToggle)
	local c = makeCard(parent, 52, order)
	local t = Instance.new("TextLabel"); t.Size = UDim2.new(1, -74, 0, 18); t.Position = UDim2.fromOffset(12, 8); t.BackgroundTransparency = 1; t.TextXAlignment = Enum.TextXAlignment.Left; t.TextColor3 = UI.Text; regFont(t, 12, true); regLoc(t, titleKey); t.Parent = c
	local s = Instance.new("TextLabel"); s.Size = UDim2.new(1, -74, 0, 14); s.Position = UDim2.fromOffset(12, 28); s.BackgroundTransparency = 1; s.TextXAlignment = Enum.TextXAlignment.Left; s.TextColor3 = UI.Muted; regFont(s, 10, false); regLoc(s, subKey); s.Parent = c
	makeSwitch(c, UDim2.new(1, -54, 0.5, -11), getVal, onToggle)
end

local function attachSlider(container, yPos, minVal, maxVal, getVal, formatFn, setVal, valLabel)
	local track = Instance.new("Frame"); track.Size = UDim2.new(1, -24, 0, 6); track.Position = UDim2.fromOffset(12, yPos); track.BackgroundColor3 = UI.Track; track.BorderSizePixel = 0; track.Parent = container; addCorner(track, 99)
	local fill = Instance.new("Frame"); fill.Size = UDim2.new(0, 0, 1, 0); fill.BackgroundColor3 = WEATHER_META[state.weather].Accent; fill.BorderSizePixel = 0; fill.Parent = track; addCorner(fill, 99); table.insert(accentElements, { Obj = fill, Prop = "BackgroundColor3" })
	local knob = Instance.new("Frame"); knob.Size = UDim2.fromOffset(14, 14); knob.AnchorPoint = Vector2.new(0.5, 0.5); knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255); knob.BorderSizePixel = 0; knob.Parent = track; addCorner(knob, 99)
	local kst = addStroke(knob, 0, WEATHER_META[state.weather].Accent, 2.2); table.insert(accentElements, { Obj = kst, Prop = "Color" })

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

local function makeSliderCard(parent, order, titleKey, minVal, maxVal, getVal, formatFn, setVal)
	local c = makeCard(parent, 62, order)
	local t = Instance.new("TextLabel"); t.Size = UDim2.new(0.68, 0, 0, 18); t.Position = UDim2.fromOffset(12, 10); t.BackgroundTransparency = 1; t.TextXAlignment = Enum.TextXAlignment.Left; t.TextColor3 = UI.Text; regFont(t, 12, true); regLoc(t, titleKey); t.Parent = c
	local valLbl = Instance.new("TextLabel"); valLbl.Size = UDim2.fromOffset(60, 20); valLbl.Position = UDim2.new(1, -72, 0, 9); valLbl.BackgroundColor3 = UI.SubCardBg; valLbl.TextColor3 = WEATHER_META[state.weather].Accent; valLbl.Font = Enum.Font.Code; valLbl.TextSize = 11; valLbl.BorderSizePixel = 0; valLbl.Parent = c; addCorner(valLbl, 8); table.insert(accentElements, { Obj = valLbl, Prop = "TextColor3" })
	attachSlider(c, 40, minVal, maxVal, getVal, formatFn, setVal, valLbl)
	return c
end

local refreshUI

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
			refreshUI()
		end)
		grp[opt.Key] = { Btn = b, Stroke = st }
	end
	return grp
end

-- === КОЛОНКА 1: ПОГОДА И КОСМОС ===
local uiRefs = {}
local macroRunning, macroTimer, bindingTarget = false, 0, nil
do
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
end

-- === КОЛОНКА 2: ВИЗУАЛ, АУРА И ПОСТ-ОБРАБОТКА ===
do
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
end

-- === КОЛОНКА 3: ESP ===
do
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
end

-- === КОЛОНКА 4: КОСМЕТИКА + ЭМОЦИИ ===
do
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
	{ Key = "katana", Loc = "cKatana" },
	{ Key = "greatsword", Loc = "cGreatsword" },
	{ Key = "rifle", Loc = "cRifle" },
}, 5, function(v) state.cosmBack = v end)

uiRefs.cosmHandButtons = makeCosmSelectorCard(5, "cHandTitle", {
	{ Key = "none", Loc = "cNone" },
	{ Key = "karambit", Loc = "cKarambit" },
	{ Key = "butterfly", Loc = "cButterfly" },
	{ Key = "m9", Loc = "cM9" },
	{ Key = "scythe", Loc = "cScythe" },
	{ Key = "katana", Loc = "cKatana" },
	{ Key = "rifle", Loc = "cRifle" },
}, 4, function(v) state.cosmHand = v end)

local cosmActCard = makeCard(colCosm, 48, 6)
local caHolder = Instance.new("Frame"); caHolder.Size = UDim2.new(1, -24, 0, 30); caHolder.Position = UDim2.fromOffset(12, 9); caHolder.BackgroundTransparency = 1; caHolder.Parent = cosmActCard
local caGrid = Instance.new("UIGridLayout"); caGrid.CellSize = UDim2.new(0.5, -4, 1, 0); caGrid.CellPadding = UDim2.fromOffset(8, 0); caGrid.Parent = caHolder

local cInspectBtn = Instance.new("TextButton"); cInspectBtn.BackgroundColor3 = BRAND_PURPLE_DARK; cInspectBtn.TextColor3 = BRAND_PURPLE; cInspectBtn.AutoButtonColor = false; cInspectBtn.BorderSizePixel = 0; regFont(cInspectBtn, 10, true); regLoc(cInspectBtn, "cInspectBtn"); cInspectBtn.Parent = caHolder; addCorner(cInspectBtn, 9); addStroke(cInspectBtn, 0.4, BRAND_PURPLE, 1); addBounce(cInspectBtn)
cInspectBtn.MouseButton1Click:Connect(function()
	if state.cosmHand ~= "none" then cosmInspectTimer = 1.35 end
end)

local cClearBtn = Instance.new("TextButton"); cClearBtn.BackgroundColor3 = UI.SubCardBg; cClearBtn.TextColor3 = UI.Text; cClearBtn.AutoButtonColor = false; cClearBtn.BorderSizePixel = 0; regFont(cClearBtn, 10, true); regLoc(cClearBtn, "cClearBtn"); cClearBtn.Parent = caHolder; addCorner(cClearBtn, 9); addStroke(cClearBtn, 0.88); addBounce(cClearBtn)
cClearBtn.MouseButton1Click:Connect(function()
	state.cosmWings = "none"; state.cosmHat = "none"; state.cosmBack = "none"; state.cosmHand = "none"; state.cosmShoulder = "none"; state.cosmAutoSpin = false
	cosmInspectTimer = 0; cosmSwingTimer = 0
	rebuildCosmetics(); applyAllVisuals(); refreshUI()
end)

makeToggleRowCard(colCosm, 7, "cAutoSpinTitle", "cAutoSpinSub", function() return state.cosmAutoSpin end, function(v) state.cosmAutoSpin = v end)

local cosmStyleCard = makeCard(colCosm, 174, 8)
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
	b.MouseButton1Click:Connect(function() state.cosmColor = key; cosmLastAccent = nil; refreshUI() end)
	uiRefs.cosmColorButtons[key] = { Btn = b, Stroke = st, Label = pt }
end

local csTitle = Instance.new("TextLabel"); csTitle.Size = UDim2.new(0.65, 0, 0, 18); csTitle.Position = UDim2.fromOffset(12, 82); csTitle.BackgroundTransparency = 1; csTitle.TextXAlignment = Enum.TextXAlignment.Left; csTitle.TextColor3 = UI.Text; regFont(csTitle, 11, true); regLoc(csTitle, "cScaleTitle"); csTitle.Parent = cosmStyleCard
local csVal = Instance.new("TextLabel"); csVal.Size = UDim2.fromOffset(52, 18); csVal.Position = UDim2.new(1, -64, 0, 82); csVal.BackgroundColor3 = UI.SubCardBg; csVal.TextColor3 = WEATHER_META[state.weather].Accent; csVal.Font = Enum.Font.Code; csVal.TextSize = 10; csVal.BorderSizePixel = 0; csVal.Parent = cosmStyleCard; addCorner(csVal, 8); table.insert(accentElements, { Obj = csVal, Prop = "TextColor3" })
attachSlider(cosmStyleCard, 108, 0.6, 1.6, function() return state.cosmScale end, function(v) return string.format("%d%%", math.floor(v * 100 + 0.5)) end, function(v) state.cosmScale = v; rebuildCosmetics() end, csVal)

local cspTitle = Instance.new("TextLabel"); cspTitle.Size = UDim2.new(0.65, 0, 0, 18); cspTitle.Position = UDim2.fromOffset(12, 126); cspTitle.BackgroundTransparency = 1; cspTitle.TextXAlignment = Enum.TextXAlignment.Left; cspTitle.TextColor3 = UI.Text; regFont(cspTitle, 11, true); regLoc(cspTitle, "cSpinSpeedTitle"); cspTitle.Parent = cosmStyleCard
local cspVal = Instance.new("TextLabel"); cspVal.Size = UDim2.fromOffset(52, 18); cspVal.Position = UDim2.new(1, -64, 0, 126); cspVal.BackgroundColor3 = UI.SubCardBg; cspVal.TextColor3 = WEATHER_META[state.weather].Accent; cspVal.Font = Enum.Font.Code; cspVal.TextSize = 10; cspVal.BorderSizePixel = 0; cspVal.Parent = cosmStyleCard; addCorner(cspVal, 8); table.insert(accentElements, { Obj = cspVal, Prop = "TextColor3" })
attachSlider(cosmStyleCard, 152, 0.4, 3.0, function() return state.cosmSpinSpeed end, function(v) return string.format("%.1fx", v) end, function(v) state.cosmSpinSpeed = v end, cspVal)
end

-- === КОЛОНКА 7: FPS, ОПТИМИЗАЦИЯ И FASTFLAGS ===
do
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
		ffStatusLbl.Text = string.format(L("ffStatusOk"), appliedFFlagCount)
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
	local active = state.macroEnabled and macroRunning
	mStatus.Text = active and L("macroOn") or L("macroOff")
	mStatus.TextColor3 = active and Color3.fromRGB(110, 231, 183) or UI.Muted
end
uiRefs.updateMacroStatus = updateMacroStatus

makeSwitch(macroCard, UDim2.new(1, -54, 0, 9), function() return state.macroEnabled end, function(v)
	state.macroEnabled = v
	if not v then macroRunning = false end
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
		macroRunning = false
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
trigBindBtn.MouseButton1Click:Connect(function() bindingTarget = "trigger"; refreshUI() end)

local keyBindBtn = Instance.new("TextButton")
uiRefs.keyBindBtn = keyBindBtn
keyBindBtn.BackgroundColor3 = UI.SubCardBg; keyBindBtn.TextColor3 = UI.Text; keyBindBtn.AutoButtonColor = false; keyBindBtn.BorderSizePixel = 0
regFont(keyBindBtn, 10, true); keyBindBtn.Parent = mBindHolder; addCorner(keyBindBtn, 9); addStroke(keyBindBtn, 0.88); addBounce(keyBindBtn)
keyBindBtn.MouseButton1Click:Connect(function() bindingTarget = "target"; refreshUI() end)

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

end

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

refreshUI = function()
	local meta = WEATHER_META[state.weather]
	local fStyle = FONT_STYLES[state.fontStyle] or FONT_STYLES.modern

	for _, item in ipairs(locItems) do item.Obj.Text = L(item.Key) end
	for _, item in ipairs(fontItems) do
		item.Obj.TextSize = math.max(8, item.Base + state.fontSize)
		item.Obj.Font = item.Bold and fStyle.Bold or fStyle.Regular
	end
	for _, item in ipairs(accentElements) do TweenService:Create(item.Obj, TweenInfo.new(0.22), { [item.Prop] = meta.Accent }):Play() end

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
	if uiRefs.hvPartStyleButtons then styleGroup(uiRefs.hvPartStyleButtons, state.hvParticleStyle) end
	styleGroup(uiRefs.fpsCapButtons, state.fpsCap)
	styleGroup(uiRefs.langButtons, state.lang)
	styleGroup(uiRefs.fontButtons, state.fontSize)
	styleGroup(uiRefs.fontStyleButtons, state.fontStyle)
	styleGroup(uiRefs.macroModeButtons, state.macroMode)
	styleGroup(uiRefs.macroActionButtons, state.macroAction)

	uiRefs.trigBindBtn.Text = (bindingTarget == "trigger") and L("macroPressKey") or string.format(L("macroBindTrig"), state.macroTriggerKey.Name)
	uiRefs.keyBindBtn.Text = (bindingTarget == "target") and L("macroPressKey") or string.format(L("macroBindKey"), state.macroTargetKey.Name)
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

	for _, fn in ipairs(sliderUpdaters) do fn() end
	for _, fn in ipairs(toggleUpdaters) do fn() end
end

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
	colHv.Visible = (tab == "hv")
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

navAll.MouseButton1Click:Connect(function() setTab("all") end)
navWeather.MouseButton1Click:Connect(function() setTab("weather") end)
navVisual.MouseButton1Click:Connect(function() setTab("visual") end)
navEsp.MouseButton1Click:Connect(function() setTab("esp") end)
navCosm.MouseButton1Click:Connect(function() setTab("cosm") end)
navHv.MouseButton1Click:Connect(function() setTab("hv") end)
navFps.MouseButton1Click:Connect(function() setTab("fps") end)
navMisc.MouseButton1Click:Connect(function() setTab("misc") end)

ultraBtn.MouseButton1Click:Connect(function() state.ultraMode = not state.ultraMode; applyAllVisuals(); refreshUI() end)
resetBtn.MouseButton1Click:Connect(function()
	for k, v in pairs(DEFAULT_CONFIG) do state[k] = v end
	macroRunning = false
	bindingTarget = nil
	cosmInspectTimer = 0
	applyLowTextures(false)
	applyNoWorldFx(false)
	rebuildCosmetics()
	mainScale.Scale = state.uiScale
	applyAllVisuals(); refreshUI()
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
makeDraggable(topHud, topHud, function() setMenuOpen(true) end)

UserInputService.InputBegan:Connect(function(input, gp)
	if bindingTarget and input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode ~= Enum.KeyCode.Unknown then
		if bindingTarget == "trigger" then
			state.macroTriggerKey = input.KeyCode
		elseif bindingTarget == "target" then
			state.macroTargetKey = input.KeyCode
		end
		bindingTarget = nil
		refreshUI()
		return
	end
	if gp then return end
	if input.UserInputType == Enum.UserInputType.MouseButton1 and state.cosmHand ~= "none" then
		cosmSwingTimer = 0.30
	end
	if input.KeyCode == Enum.KeyCode.M then
		setMenuOpen(not menuOpen)
		return
	end
	if input.KeyCode == Enum.KeyCode.F and state.cosmHand ~= "none" then
		cosmInspectTimer = 1.35
	end
	if state.macroEnabled and input.KeyCode == state.macroTriggerKey then
		if state.macroMode == "toggle" then
			macroRunning = not macroRunning
		else
			macroRunning = true
		end
		macroTimer = state.macroInterval
		uiRefs.updateMacroStatus()
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if state.macroMode == "hold" and input.KeyCode == state.macroTriggerKey and macroRunning then
		macroRunning = false
		uiRefs.updateMacroStatus()
	end
end)

setTab("all")
rebuildCosmetics()
applyAllVisuals()
refreshUI()

-- ==========================================
-- 4. ОПТИМИЗИРОВАННЫЙ ГЛАВНЫЙ ЦИКЛ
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

local function resolveEspColor(other, t)
	if state.espColorPreset == "rainbow" then
		return Color3.fromHSV((t * 0.22) % 1, 0.85, 1)
	elseif state.espColorPreset == "team" then
		return (other.Team and other.TeamColor and other.TeamColor.Color) or BRAND_PURPLE
	end
	local pr = ESP_COLOR_PRESETS[state.espColorPreset]
	return (pr and pr.Color) or BRAND_PURPLE
end

local lastLook = camera and camera.CFrame.LookVector or Vector3.zAxis
local curBlur, lightningTimer, elapsed = 0, 0, 0
local nextLightning = math.random(5, 11)
local fpsFrames, fpsTimer, windTimer, espTextTimer = 0, 0, 0, 0

RunService.RenderStepped:Connect(function(dt)
	camera = Workspace.CurrentCamera
	if not camera then return end
	local safeDt = math.max(dt, 1 / 240)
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

	if state.skyMode == "storm" then
		lightningTimer += safeDt
		if lightningTimer >= nextLightning then
			lightningTimer = 0; nextLightning = math.random(5, 12)
			colorCorrection.Brightness = math.min(colorCorrection.Brightness + 0.65, 0.9)
			TweenService:Create(colorCorrection, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Brightness = state.gamma }):Play()
		end
	end

	local char = player.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	local root = char and char:FindFirstChild("HumanoidRootPart")
	local anchorPos = root and root.Position or camera.CFrame.Position

	if state.weather ~= "Clear" then
		nearVol.CFrame = CFrame.new(anchorPos + Vector3.new(0, 15, 0))
		farVol.CFrame = CFrame.new(anchorPos + Vector3.new(0, 22, 0))
	end
	if state.particles then
		ambientPart.CFrame = CFrame.new(anchorPos + Vector3.new(0, 0.5, 0))
	end
	if state.playerGlow then
		playerLightPart.CFrame = CFrame.new(anchorPos)
	end

	if state.orbitTrails then
		for _, o in ipairs(orbitNodes) do
			local c = o.Cfg; local t = elapsed + c.phase
			local ox = math.cos(t * c.fx) * c.rx + math.sin(t * 0.9 + c.phase) * 0.7
			local oy = math.sin(t * c.fy) * c.ry + 0.4
			local oz = math.sin(t * c.fz) * c.rz + math.cos(t * 1.1 + c.phase) * 0.7
			o.Part.CFrame = CFrame.new(anchorPos + Vector3.new(ox, oy, oz))
		end
	end

	if char and (state.cosmWings ~= "none" or state.cosmHat ~= "none" or state.cosmBack ~= "none" or state.cosmHand ~= "none" or state.cosmShoulder ~= "none") then
		local cCol = resolveCosmColor(elapsed)
		if cosmLastAccent ~= cCol then
			cosmLastAccent = cCol
			for _, p in ipairs(cosmData.AccentParts) do p.Color = cCol end
			if cosmData.HandTrail then
				cosmData.HandTrail.Color = ColorSequence.new(Color3.new(1, 1, 1), cCol)
			end
		end

		local torso = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso") or root
		if torso then
			if state.cosmWings ~= "none" then
				local inAir = hum and (hum.FloorMaterial == Enum.Material.Air)
				local freq = inAir and 6.4 or 3.14
				local flap = math.sin(elapsed * freq) * math.rad(inAir and 22 or 15)
				local tiltZ = math.sin(elapsed * freq) * math.rad(5)
				local wingBase = torso.CFrame * CFrame.new(0, 0.2, 0.58)
				local cfL = wingBase * CFrame.Angles(0, math.rad(-18) - flap, tiltZ)
				local cfR = wingBase * CFrame.Angles(0, math.rad(18) + flap, -tiltZ)
				for _, it in ipairs(cosmData.WingsL) do it.Part.CFrame = cfL * it.LocalCF end
				for _, it in ipairs(cosmData.WingsR) do it.Part.CFrame = cfR * it.LocalCF end
			end
			if state.cosmShoulder == "demon" then
				local bob = math.sin(elapsed * 4.2) * 0.12
				local shCF = torso.CFrame * CFrame.new(-1.35, 1.15 + bob, -0.1) * CFrame.Angles(0, math.sin(elapsed * 1.6) * 0.15, 0)
				for _, it in ipairs(cosmData.Shoulder) do it.Part.CFrame = shCF * it.LocalCF end
			end
			if state.cosmBack ~= "none" then
				local backCF = torso.CFrame * CFrame.new(0.15, 0.1, 0.68) * CFrame.Angles(0, 0, math.rad(-32))
				if state.cosmBack == "rifle" then
					backCF = torso.CFrame * CFrame.new(0, 0.1, 0.72) * CFrame.Angles(math.rad(-25), math.rad(90), 0)
				end
				for _, it in ipairs(cosmData.Back) do it.Part.CFrame = backCF * it.LocalCF end
			end
		end

		if state.cosmHat ~= "none" then
			local head = char:FindFirstChild("Head")
			if head then
				local hatCF = head.CFrame
				if state.cosmHat == "halo" or state.cosmHat == "blackhole_halo" then
					hatCF = head.CFrame * CFrame.new(0, math.sin(elapsed * 2.5) * 0.08, 0) * CFrame.Angles(0, elapsed * (state.cosmHat == "blackhole_halo" and 2.2 or 1.1), 0)
				end
				for _, it in ipairs(cosmData.Hat) do it.Part.CFrame = hatCF * it.LocalCF end
			end
		end

		if state.cosmHand ~= "none" then
			local rHand = char:FindFirstChild("RightHand") or char:FindFirstChild("Right Arm") or torso
			if rHand then
				local spinning = state.cosmAutoSpin or (cosmInspectTimer > 0)
				if cosmInspectTimer > 0 then
					cosmInspectTimer = math.max(0, cosmInspectTimer - safeDt)
				end
				if cosmSwingTimer > 0 then
					cosmSwingTimer = math.max(0, cosmSwingTimer - safeDt)
				end
				if spinning then
					cosmSpinAngle = (cosmSpinAngle + safeDt * 12 * state.cosmSpinSpeed) % (math.pi * 2)
				else
					cosmSpinAngle *= math.max(0, 1 - safeDt * 12)
				end

				local swingRot = CFrame.new()
				if cosmSwingTimer > 0 then
					local p = 1 - (cosmSwingTimer / 0.3)
					local arc = (p < 0.33) and (p / 0.33) or (1 - ((p - 0.33) / 0.67)^3)
					swingRot = CFrame.Angles(math.rad(-68 * arc), 0, math.rad(-32 * arc))
				end

				local offsetY = (rHand.Name == "Right Arm") and -0.95 or -0.15
				local spinCF
				if state.cosmHand == "karambit" then
					spinCF = CFrame.new(0, 0, -0.35) * CFrame.Angles(cosmSpinAngle, 0, 0) * CFrame.new(0, 0, 0.35)
				elseif state.cosmHand == "butterfly" then
					spinCF = CFrame.Angles(cosmSpinAngle, math.sin(cosmSpinAngle * 2) * 0.75, math.cos(cosmSpinAngle) * 0.45)
				elseif state.cosmHand == "rifle" then
					spinCF = CFrame.Angles(math.sin(cosmSpinAngle) * 0.35, math.sin(cosmSpinAngle * 0.5) * 0.65, math.cos(cosmSpinAngle) * 0.25)
				else
					spinCF = CFrame.Angles(cosmSpinAngle, 0, math.sin(cosmSpinAngle) * 0.3)
				end

				local baseHand = rHand.CFrame * CFrame.new(0, offsetY, -0.35)
				if state.cosmHand == "scythe" or state.cosmHand == "katana" then
					baseHand = rHand.CFrame * CFrame.new(0, offsetY, -0.2) * CFrame.Angles(math.rad(-80), 0, 0)
				end
				local finalHand = baseHand * swingRot * spinCF
				for _, it in ipairs(cosmData.Hand) do it.Part.CFrame = finalHand * it.LocalCF end
				if cosmData.HandTrail then cosmData.HandTrail.Enabled = spinning or (cosmSwingTimer > 0) end
			end
		end
	end

	if state.aurora then
		for _, b in ipairs(auroraBands) do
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
		bhCore.CFrame = CFrame.new(bhPos)
		bhHalo.CFrame = CFrame.new(bhPos)
		bhDisk1.CFrame = CFrame.new(bhPos) * CFrame.Angles(math.rad(22), elapsed * 1.1, math.rad(-14))
		bhDisk2.CFrame = CFrame.new(bhPos) * CFrame.Angles(math.rad(22), -elapsed * 0.75, math.rad(-14))
	end

	windTimer += safeDt
	if windTimer >= 0.066 then
		windTimer = 0
		local gust = state.liveGusts and (1 + math.sin(elapsed * 0.75) * 0.3 + math.cos(elapsed * 1.45) * 0.18) or 1
		local w = state.wind * gust

		if state.weather == "Snow" then
			for _, item in ipairs(snowEmitters) do
				item.Emitter.Acceleration = Vector3.new(4.5 * w, -3.2, 2.0 * w)
				item.Emitter.Speed = NumberRange.new(item.BaseMin + 1.5 * w, item.BaseMax + 2.5 * w)
			end
		elseif state.weather == "Leaves" then
			for _, item in ipairs(leafEmitters) do
				item.Emitter.Acceleration = Vector3.new(6 * w, -3.0, 3 * w)
				item.Emitter.Speed = NumberRange.new(4 + 2 * w, 8 + 4 * w)
				item.Emitter.RotSpeed = NumberRange.new(-150 * (0.6 + w * 0.5), 150 * (0.6 + w * 0.5))
			end
		elseif state.weather == "Fog" then
			for _, item in ipairs(fogEmitters) do
				item.Emitter.Acceleration = Vector3.new(2.0 * w, 0, 1.0 * w)
			end
		end
		if state.particles then
			ambientEmitter.Acceleration = Vector3.new(1.2 * w, 0.5, 0.6 * w)
		end
	end

	if state.espEnabled then
		espWasEnabled = true
		espTextTimer += safeDt
		local updateSlow = (espTextTimer >= 0.1)
		if updateSlow then espTextTimer = 0 end

		for other, entry in pairs(espEntries) do
			local oChar = other.Character
			local oRoot = oChar and oChar:FindFirstChild("HumanoidRootPart")
			local oHum = oChar and oChar:FindFirstChildOfClass("Humanoid")
			local alive = oChar and oRoot and oHum and oHum.Health > 0
			local skipTeam = state.espTeamCheck and player.Team ~= nil and other.Team == player.Team
			local dist = alive and (oRoot.Position - anchorPos).Magnitude or math.huge
			local show = alive and (not skipTeam) and (dist <= state.espMaxDist)

			if show then
				entry.Active = true
				local col = resolveEspColor(other, elapsed)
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
				hideEspEntry(entry)
			end
		end
	elseif espWasEnabled then
		espWasEnabled = false
		for _, entry in pairs(espEntries) do hideEspEntry(entry) end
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
		motionBlur.Size = curBlur
	else
		lastLook = camera.CFrame.LookVector
	end

	if state.macroEnabled and macroRunning then
		macroTimer += safeDt
		if macroTimer >= state.macroInterval then
			macroTimer = 0
			runMacroAction()
		end
	else
		macroTimer = 0
	end
end)

-- ==========================================
-- 5. ЭМОЦИИ (FORTNITE.GG TOP 15 + CUSTOM ID)
-- ==========================================
do
	local activeEmote = "none"
	local emoteTime = 0
	local customTrack = nil
	local origC0 = setmetatable({}, { __mode = "k" })

	local emoteCard = makeCard(colCosm, 210, 9)
	local emTitle = Instance.new("TextLabel")
	emTitle.Size = UDim2.new(1, -24, 0, 16)
	emTitle.Position = UDim2.fromOffset(12, 8)
	emTitle.BackgroundTransparency = 1
	emTitle.TextXAlignment = Enum.TextXAlignment.Left
	emTitle.TextColor3 = UI.Text
	emTitle.Text = (state.lang == "RU") and "Эмоции (Fortnite.GG Top 15 + свой ID)" or "Emotes (Fortnite.GG Top 15 + Custom ID)"
	regFont(emTitle, 11, true)
	emTitle.Parent = emoteCard

	local emHolder = Instance.new("Frame")
	emHolder.Size = UDim2.new(1, -24, 0, 130)
	emHolder.Position = UDim2.fromOffset(12, 28)
	emHolder.BackgroundTransparency = 1
	emHolder.Parent = emoteCard

	local emGrid = Instance.new("UIGridLayout")
	emGrid.CellSize = UDim2.new(0.25, -5, 0, 28)
	emGrid.CellPadding = UDim2.fromOffset(6, 6)
	emGrid.Parent = emHolder

	local EMOTE_LIST = {
		{ Key = "none", Label = "Stop" },
		{ Key = "orange", Label = "1. Orange Justice" },
		{ Key = "takethel", Label = "2. Take The L" },
		{ Key = "scenario", Label = "3. Scenario" },
		{ Key = "fresh", Label = "4. Fresh" },
		{ Key = "floss", Label = "5. Floss" },
		{ Key = "mystery", Label = "6. I'm a Mystery" },
		{ Key = "billy", Label = "7. Billy Bounce" },
		{ Key = "byebye", Label = "8. Bye Bye Bye" },
		{ Key = "getlucky", Label = "9. Get Lucky" },
		{ Key = "rage", Label = "10. Rage" },
		{ Key = "lucy", Label = "11. Lucy's Float" },
		{ Key = "around", Label = "12. Around World" },
		{ Key = "point", Label = "13. Point It Out" },
		{ Key = "mufasa", Label = "14. Go Mufasa" },
		{ Key = "freestylin", Label = "15. Freestylin'" },
	}

	local emoteBtns = {}
	local function stopAllEmotes()
		activeEmote = "none"
		for m, c0 in pairs(origC0) do
			if m and m.Parent then
				m.C0 = c0
			end
		end
		table.clear(origC0)
		if customTrack then
			pcall(function() customTrack:Stop(0.15) end)
			customTrack = nil
		end
	end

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

	for _, em in ipairs(EMOTE_LIST) do
		local b = Instance.new("TextButton")
		b.BackgroundColor3 = UI.SubCardBg
		b.Text = em.Label
		b.TextColor3 = UI.Text
		b.AutoButtonColor = false
		b.BorderSizePixel = 0
		regFont(b, 9, true)
		b.Parent = emHolder
		addCorner(b, 8)
		local st = addStroke(b, 0.88)
		addBounce(b)
		b.MouseButton1Click:Connect(function()
			if em.Key == "none" then
				stopAllEmotes()
			else
				stopAllEmotes()
				activeEmote = em.Key
				emoteTime = 0
			end
			refreshEmoteBtns()
		end)
		emoteBtns[em.Key] = { Btn = b, Stroke = st }
	end

	local idBox = Instance.new("TextBox")
	idBox.Size = UDim2.new(0.68, -14, 0, 30)
	idBox.Position = UDim2.fromOffset(12, 168)
	idBox.BackgroundColor3 = UI.SubCardBg
	idBox.TextColor3 = UI.Text
	idBox.PlaceholderText = "rbxassetid://... (MM2 / Catalog)"
	idBox.PlaceholderColor3 = UI.Dim
	idBox.Text = ""
	idBox.ClearTextOnFocus = false
	idBox.Font = Enum.Font.Code
	idBox.TextSize = 10
	idBox.BorderSizePixel = 0
	idBox.Parent = emoteCard
	addCorner(idBox, 9)
	addStroke(idBox, 0.88)

	local playIdBtn = Instance.new("TextButton")
	playIdBtn.Size = UDim2.new(0.32, -14, 0, 30)
	playIdBtn.Position = UDim2.new(0.68, 2, 0, 168)
	playIdBtn.BackgroundColor3 = BRAND_PURPLE_DARK
	playIdBtn.TextColor3 = BRAND_PURPLE
	playIdBtn.Text = "Play ID"
	playIdBtn.AutoButtonColor = false
	playIdBtn.BorderSizePixel = 0
	regFont(playIdBtn, 10, true)
	playIdBtn.Parent = emoteCard
	addCorner(playIdBtn, 9)
	addStroke(playIdBtn, 0.4, BRAND_PURPLE, 1)
	addBounce(playIdBtn)

	playIdBtn.MouseButton1Click:Connect(function()
		local raw = idBox.Text:gsub("%s+", "")
		if raw == "" then return end
		if tonumber(raw) then raw = "rbxassetid://" .. raw end
		local char = player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if not hum then return end
		stopAllEmotes()
		refreshEmoteBtns()
		local anim = Instance.new("Animation")
		anim.AnimationId = raw
		local ok, track = pcall(function() return hum:LoadAnimation(anim) end)
		if ok and track then
			track.Priority = Enum.AnimationPriority.Action4
			track.Looped = true
			track:Play(0.15)
			customTrack = track
		end
	end)

	local function getMotors(char)
		local m = {}
		for _, d in ipairs(char:GetDescendants()) do
			if d:IsA("Motor6D") then
				m[d.Name] = d
			end
		end
		return m
	end

	local function setPose(motors, isR6, t, kind)
		local rs = isR6 and motors["Right Shoulder"] or motors["RightShoulder"]
		local ls = isR6 and motors["Left Shoulder"] or motors["LeftShoulder"]
		local rh = isR6 and motors["Right Hip"] or motors["RightHip"]
		local lh = isR6 and motors["Left Hip"] or motors["LeftHip"]
		local waist = isR6 and motors["RootJoint"] or motors["Waist"]
		local neck = motors["Neck"]
		local re = motors["RightElbow"]
		local le = motors["LeftElbow"]
		local rk = motors["RightKnee"]
		local lk = motors["LeftKnee"]

		local function apply(m, cf)
			if not m then return end
			if origC0[m] == nil then origC0[m] = m.C0 end
			local orig = origC0[m]
			m.C0 = CFrame.new(orig.Position + cf.Position) * (cf - cf.Position) * (orig - orig.Position)
			m.Transform = CFrame.new()
		end

		if kind == "orange" then
			local beat, clap = math.sin(t * 8.2), math.cos(t * 8.2)
			apply(waist, CFrame.new(0, math.abs(beat) * -0.18, 0) * CFrame.Angles(math.rad(12), beat * 0.2, clap * 0.18))
			apply(rs, CFrame.Angles(math.rad(45 + beat * 75), 0, math.rad(35 + clap * 40)))
			apply(ls, CFrame.Angles(math.rad(45 - beat * 75), 0, math.rad(-35 - clap * 40)))
			apply(re, CFrame.Angles(math.rad(40 + math.abs(beat) * 35), 0, 0))
			apply(le, CFrame.Angles(math.rad(40 + math.abs(beat) * 35), 0, 0))
			apply(rh, CFrame.Angles(math.rad(15 + beat * 20), 0, math.rad(8)))
			apply(lh, CFrame.Angles(math.rad(15 - beat * 20), 0, math.rad(-8)))
		elseif kind == "takethel" then
			local s = math.sin(t * 7.5)
			local kickR, kickL = math.max(0, s), math.max(0, -s)
			apply(waist, CFrame.new(0, math.abs(s) * 0.2, 0) * CFrame.Angles(0, s * 0.15, s * 0.08))
			apply(neck, CFrame.Angles(math.rad(-8), s * 0.12, 0))
			apply(rs, CFrame.Angles(math.rad(135), math.rad(-25), math.rad(-20)))
			apply(re, CFrame.Angles(math.rad(85), 0, 0))
			apply(ls, CFrame.Angles(math.rad(-15), 0, math.rad(-25 + s * 10)))
			apply(rh, CFrame.Angles(kickR * 0.95, 0, math.rad(12)))
			apply(lh, CFrame.Angles(kickL * 0.95, 0, math.rad(-12)))
			apply(rk, CFrame.Angles(-kickR * 0.4, 0, 0))
			apply(lk, CFrame.Angles(-kickL * 0.4, 0, 0))
		elseif kind == "scenario" then
			local sw, step = math.sin(t * 6.0), math.cos(t * 6.0)
			apply(waist, CFrame.new(sw * 0.2, math.abs(step) * -0.1, 0) * CFrame.Angles(0, sw * 0.25, -sw * 0.12))
			apply(neck, CFrame.Angles(math.rad(6), -sw * 0.15, 0))
			apply(rs, CFrame.Angles(math.rad(55 + sw * 28), math.rad(-18), math.rad(25 + step * 18)))
			apply(ls, CFrame.Angles(math.rad(35 - sw * 25), math.rad(18), math.rad(-20)))
			apply(re, CFrame.Angles(math.rad(70 + step * 15), 0, 0))
			apply(rh, CFrame.Angles(math.max(0, sw) * 0.45, 0, math.rad(8)))
			apply(lh, CFrame.Angles(math.max(0, -sw) * 0.45, 0, math.rad(-8)))
		elseif kind == "fresh" then
			local sw = math.sin(t * 6.4)
			local bounce = math.abs(math.cos(t * 6.4))
			apply(waist, CFrame.new(sw * 0.28, bounce * -0.18, 0) * CFrame.Angles(math.rad(6), sw * 0.35, -sw * 0.22))
			apply(neck, CFrame.Angles(math.rad(-4), -sw * 0.18, sw * 0.12))
			apply(rs, CFrame.Angles(math.rad(35 + sw * 45), math.rad(sw * 40), math.rad(45 + sw * 65)))
			apply(ls, CFrame.Angles(math.rad(35 - sw * 45), math.rad(sw * 40), math.rad(-45 + sw * 65)))
			apply(re, CFrame.Angles(math.rad(65), 0, 0))
			apply(le, CFrame.Angles(math.rad(65), 0, 0))
			apply(rh, CFrame.Angles(math.rad(15 + bounce * 18), 0, math.rad(12 + sw * 10)))
			apply(lh, CFrame.Angles(math.rad(15 + bounce * 18), 0, math.rad(-12 + sw * 10)))
		elseif kind == "floss" then
			local sw = math.sin(t * 8.0)
			local front = (math.sin(t * 4.0) > 0) and 1 or -1
			apply(waist, CFrame.Angles(0, -sw * 0.25, sw * 0.22))
			apply(rs, CFrame.Angles(math.rad(front * 28), 0, math.rad(sw * 68)))
			apply(ls, CFrame.Angles(math.rad(-front * 28), 0, math.rad(sw * 68)))
			apply(rh, CFrame.Angles(0, 0, math.rad(-sw * 14)))
			apply(lh, CFrame.Angles(0, 0, math.rad(-sw * 14)))
		elseif kind == "mystery" then
			local g, lean = math.sin(t * 5.2), math.cos(t * 5.2)
			apply(waist, CFrame.new(0, math.abs(g) * -0.12, 0) * CFrame.Angles(math.rad(lean * 12), g * 0.35, 0))
			apply(rs, CFrame.Angles(math.rad(75 + g * 20), math.rad(-35), math.rad(18)))
			apply(ls, CFrame.Angles(math.rad(25 - g * 20), math.rad(25), math.rad(-28)))
			apply(re, CFrame.Angles(math.rad(85), 0, 0))
			apply(rh, CFrame.Angles(math.rad(g * 22), 0, math.rad(6)))
			apply(lh, CFrame.Angles(math.rad(-g * 22), 0, math.rad(-6)))
		elseif kind == "billy" then
			local b = math.sin(t * 6.8)
			local dip = 0.5 + 0.5 * math.sin(t * 13.6)
			apply(waist, CFrame.new(0, -dip * 0.35, 0) * CFrame.Angles(math.rad(-12), b * 0.32, b * 0.16))
			apply(neck, CFrame.Angles(math.rad(10), -b * 0.2, 0))
			apply(rs, CFrame.Angles(math.rad(50 + b * 25), math.rad(-35), math.rad(-30 + b * 25)))
			apply(ls, CFrame.Angles(math.rad(50 - b * 25), math.rad(35), math.rad(30 + b * 25)))
			apply(re, CFrame.Angles(math.rad(70), 0, 0))
			apply(le, CFrame.Angles(math.rad(70), 0, 0))
			apply(rh, CFrame.Angles(math.rad(35 + dip * 25), 0, math.rad(10)))
			apply(lh, CFrame.Angles(math.rad(35 + dip * 25), 0, math.rad(-10)))
			apply(rk, CFrame.Angles(math.rad(-45 - dip * 30), 0, 0))
			apply(lk, CFrame.Angles(math.rad(-45 - dip * 30), 0, 0))
		elseif kind == "byebye" then
			local p = math.sin(t * 7.2)
			local wave = math.sin(t * 14.4)
			apply(waist, CFrame.new(p * 0.14, 0, 0) * CFrame.Angles(0, p * 0.25, p * 0.12))
			apply(rs, CFrame.Angles(math.rad(125), 0, math.rad(25 + wave * 28)))
			apply(ls, CFrame.Angles(math.rad(85 + p * 25), 0, math.rad(-22)))
			apply(re, CFrame.Angles(math.rad(35 + wave * 15), 0, 0))
			apply(rh, CFrame.Angles(math.max(0, p) * 0.3, 0, math.rad(8)))
			apply(lh, CFrame.Angles(math.max(0, -p) * 0.3, 0, math.rad(-8)))
		elseif kind == "getlucky" then
			local d = math.sin(t * 6.2)
			apply(waist, CFrame.new(0, math.abs(d) * -0.15, 0) * CFrame.Angles(math.rad(-5), d * 0.3, d * 0.1))
			apply(rs, CFrame.Angles(math.rad(130 + d * 18), 0, math.rad(22)))
			apply(ls, CFrame.Angles(math.rad(25), 0, math.rad(-25)))
			apply(re, CFrame.Angles(math.rad(20), 0, 0))
			apply(rh, CFrame.Angles(math.rad(10 + d * 15), 0, math.rad(6)))
			apply(lh, CFrame.Angles(math.rad(10 - d * 15), 0, math.rad(-6)))
		elseif kind == "rage" then
			local h = math.sin(t * 9.5)
			apply(waist, CFrame.new(0, math.abs(h) * -0.2, 0) * CFrame.Angles(math.rad(18 + h * 18), 0, 0))
			apply(neck, CFrame.Angles(math.rad(h * 35), 0, 0))
			apply(rs, CFrame.Angles(math.rad(140 + h * 25), 0, math.rad(18)))
			apply(ls, CFrame.Angles(math.rad(140 - h * 25), 0, math.rad(-18)))
			apply(rh, CFrame.Angles(math.rad(22 + h * 15), 0, math.rad(10)))
			apply(lh, CFrame.Angles(math.rad(22 - h * 15), 0, math.rad(-10)))
		elseif kind == "lucy" then
			local f, s = math.sin(t * 2.4), math.cos(t * 1.9)
			apply(waist, CFrame.new(0, 1.3 + f * 0.45, 0) * CFrame.Angles(math.rad(-14 + f * 10), s * 0.25, f * 0.12))
			apply(rs, CFrame.Angles(math.rad(30 + f * 20), 0, math.rad(55 + s * 18)))
			apply(ls, CFrame.Angles(math.rad(30 - f * 20), 0, math.rad(-55 - s * 18)))
			apply(rh, CFrame.Angles(math.rad(-20 + f * 15), 0, math.rad(12)))
			apply(lh, CFrame.Angles(math.rad(-25 - f * 15), 0, math.rad(-12)))
		elseif kind == "around" then
			local step = math.floor(t * 4) % 4
			local ang = (step * 0.35) - 0.5
			apply(waist, CFrame.Angles(0, ang, 0))
			apply(neck, CFrame.Angles(0, -ang * 0.6, 0))
			apply(rs, CFrame.Angles(math.rad(85), 0, math.rad((step % 2 == 0) and 40 or 10)))
			apply(ls, CFrame.Angles(math.rad(85), 0, math.rad((step % 2 == 1) and -40 or -10)))
			apply(re, CFrame.Angles(math.rad(90), 0, 0))
			apply(le, CFrame.Angles(math.rad(90), 0, 0))
		elseif kind == "point" then
			local p = math.sin(t * 5.5)
			apply(waist, CFrame.Angles(math.rad(-8), math.rad(25 + p * 18), 0))
			apply(rs, CFrame.Angles(math.rad(95), math.rad(10), math.rad(12 + p * 8)))
			apply(ls, CFrame.Angles(math.rad(25), 0, math.rad(-35)))
			apply(rh, CFrame.Angles(math.rad(12), 0, math.rad(10)))
			apply(lh, CFrame.Angles(math.rad(-12), 0, math.rad(-10)))
		elseif kind == "mufasa" then
			local m = math.sin(t * 8.8)
			apply(waist, CFrame.new(0, math.abs(m) * 0.18, 0) * CFrame.Angles(math.rad(10), m * 0.22, 0))
			apply(rs, CFrame.Angles(math.rad(85 + m * 55), 0, math.rad(25)))
			apply(ls, CFrame.Angles(math.rad(85 - m * 55), 0, math.rad(-25)))
			apply(rh, CFrame.Angles(math.max(0, m) * 0.8, 0, math.rad(8)))
			apply(lh, CFrame.Angles(math.max(0, -m) * 0.8, 0, math.rad(-8)))
		elseif kind == "freestylin" then
			local f, c = math.sin(t * 7.6), math.cos(t * 7.6)
			apply(waist, CFrame.new(c * 0.16, math.abs(f) * -0.15, 0) * CFrame.Angles(math.rad(10), f * 0.35, c * 0.15))
			apply(rs, CFrame.Angles(math.rad(65 + f * 40), math.rad(-30), math.rad(c * 45)))
			apply(ls, CFrame.Angles(math.rad(65 - f * 40), math.rad(30), math.rad(-c * 45)))
			apply(re, CFrame.Angles(math.rad(75), 0, 0))
			apply(le, CFrame.Angles(math.rad(75), 0, 0))
			apply(rh, CFrame.Angles(math.max(0, c) * 0.55, 0, math.rad(10)))
			apply(lh, CFrame.Angles(math.max(0, -c) * 0.55, 0, math.rad(-10)))
		end
	end

	RunService.Stepped:Connect(function()
		if activeEmote == "none" then return end
		for m in pairs(origC0) do
			if m and m.Parent then m.Transform = CFrame.new() end
		end
	end)

	RunService.RenderStepped:Connect(function(dt)
		if activeEmote == "none" then return end
		local char = player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if not char or not hum or hum.Health <= 0 then return end
		if hum.MoveDirection.Magnitude > 0.2 then
			stopAllEmotes()
			refreshEmoteBtns()
			return
		end
		emoteTime += dt
		local isR6 = (hum.RigType == Enum.HumanoidRigType.R6)
		setPose(getMotors(char), isR6, emoteTime, activeEmote)
	end)

	refreshEmoteBtns()
end

-- ==========================================
-- 6. HAPPYVISUAL v2.1.0 (HUD, МИР, ТАКСА, PVP, ПАРТИКЛЫ)
-- ==========================================
do
	local HV_PURPLE = Color3.fromRGB(138, 43, 226) -- #8A2BE2
	local HV_PINK = Color3.fromRGB(199, 21, 133)    -- #C71585
	local HV_MAGENTA = Color3.fromRGB(255, 0, 255)  -- #FF00FF

	local hvFolder = Instance.new("Folder")
	hvFolder.Name = "NullVisuals_HappyVisual"
	hvFolder.Parent = visualFolder

	-- 1. UI КОЛОНКА HAPPYVISUAL
	makeColHeader(colHv, "colHv", "HV 2.1", 1)

	local function makeSecLabel(order, locKey)
		local lbl = Instance.new("TextLabel")
		lbl.Size = UDim2.new(1, 0, 0, 18)
		lbl.BackgroundTransparency = 1
		lbl.TextXAlignment = Enum.TextXAlignment.Left
		lbl.TextColor3 = UI.Muted
		lbl.LayoutOrder = order
		regFont(lbl, 10, true)
		regLoc(lbl, locKey)
		lbl.Parent = colHv
	end

	-- HUD & Interface
	makeSecLabel(2, "hvHudHdr")
	local keyStrokesGui
	makeToggleRowCard(colHv, 3, "hvKeyTitle", "hvKeySub", function() return state.hvKeyStrokes end, function(v)
		state.hvKeyStrokes = v
		if keyStrokesGui then keyStrokesGui.Visible = v end
	end)
	local tabListPanel
	makeToggleRowCard(colHv, 4, "hvTabTitle", "hvTabSub", function() return state.hvTabList end, function(v)
		state.hvTabList = v
	end)

	-- World Effects
	makeSecLabel(5, "hvWorldHdr")
	local applyBabyLol
	makeToggleRowCard(colHv, 6, "hvBabyTitle", "hvBabySub", function() return state.hvBabyLol end, function(v)
		state.hvBabyLol = v
		if applyBabyLol then applyBabyLol(v) end
		rebuildCosmetics()
	end)
	makeToggleRowCard(colHv, 7, "hvBlinkTitle", "hvBlinkSub", function() return state.hvBlink end, function(v)
		state.hvBlink = v
	end)
	local updatePlayerTrail
	makeToggleRowCard(colHv, 8, "hvTrailsTitle", "hvTrailsSub", function() return state.hvTrails end, function(v)
		state.hvTrails = v
		if updatePlayerTrail then updatePlayerTrail(v) end
	end)
	local applyBlockShaders
	makeToggleRowCard(colHv, 9, "hvBlocksTitle", "hvBlocksSub", function() return state.hvBlocks end, function(v)
		state.hvBlocks = v
		if applyBlockShaders then applyBlockShaders(v) end
	end)
	makeSliderCard(colHv, 10, "hvReliefTitle", 0, 100, function() return state.hvBlockRelief end, function(v) return string.format("%d%%", math.floor(v)) end, function(v)
		state.hvBlockRelief = v
		if state.hvBlocks and applyBlockShaders then applyBlockShaders(true) end
	end)
	makeSliderCard(colHv, 11, "hvGlossTitle", 0, 100, function() return state.hvBlockGloss end, function(v) return string.format("%d%%", math.floor(v)) end, function(v)
		state.hvBlockGloss = v
		if state.hvBlocks and applyBlockShaders then applyBlockShaders(true) end
	end)
	local rebuildTaksa
	makeToggleRowCard(colHv, 12, "hvTaksaTitle", "hvTaksaSub", function() return state.hvTaksa end, function(v)
		state.hvTaksa = v
		if rebuildTaksa then rebuildTaksa(v) end
	end)
	local applyHvAmbience
	makeToggleRowCard(colHv, 13, "hvAmbTitle", "hvAmbSub", function() return state.hvAmbience end, function(v)
		state.hvAmbience = v
		if applyHvAmbience then applyHvAmbience(v) end
	end)
	makeToggleRowCard(colHv, 14, "hvLyricsTitle", "hvLyricsSub", function() return state.hvWorldLyrics end, function(v)
		state.hvWorldLyrics = v
	end)

	local lyricsCard = makeCard(colHv, 46, 15)
	local lyricsBox = Instance.new("TextBox")
	lyricsBox.Size = UDim2.new(1, -24, 0, 28)
	lyricsBox.Position = UDim2.fromOffset(12, 9)
	lyricsBox.BackgroundColor3 = UI.SubCardBg
	lyricsBox.TextColor3 = UI.Text
	lyricsBox.PlaceholderText = L("hvLyricsPh")
	lyricsBox.PlaceholderColor3 = UI.Dim
	lyricsBox.Text = state.hvLyricsText
	lyricsBox.ClearTextOnFocus = false
	lyricsBox.Font = Enum.Font.GothamMedium
	lyricsBox.TextSize = 11
	lyricsBox.BorderSizePixel = 0
	lyricsBox.Parent = lyricsCard
	addCorner(lyricsBox, 8)
	addStroke(lyricsBox, 0.88)
	lyricsBox.FocusLost:Connect(function()
		local txt = lyricsBox.Text:gsub("^%s+", ""):gsub("%s+$", "")
		if txt ~= "" then state.hvLyricsText = txt end
	end)

	-- PvP & Particles
	makeSecLabel(16, "hvPvpHdr")
	makeToggleRowCard(colHv, 17, "hvHitColTitle", "hvHitColSub", function() return state.hvHitColor end, function(v) state.hvHitColor = v end)
	makeToggleRowCard(colHv, 18, "hvTargTitle", "hvTargSub", function() return state.hvTargetEsp end, function(v) state.hvTargetEsp = v end)
	makeToggleRowCard(colHv, 19, "hvDmgTitle", "hvDmgSub", function() return state.hvDmgNumbers end, function(v) state.hvDmgNumbers = v end)
	makeToggleRowCard(colHv, 20, "hvPartTitle", "hvPartSub", function() return state.hvHitParticles end, function(v) state.hvHitParticles = v end)
	uiRefs.hvPartStyleButtons = makeSelectorCard(colHv, 21, "hvPartStyle", {
		{ Key = "stars", Loc = "hvPartStars" },
		{ Key = "hearts", Loc = "hvPartHearts" },
		{ Key = "cross", Loc = "hvPartCross" },
	}, 3, function(v) state.hvParticleStyle = v end)
	makeToggleRowCard(colHv, 22, "hvJumpTitle", "hvJumpSub", function() return state.hvJumpCircle end, function(v) state.hvJumpCircle = v end)
	makeToggleRowCard(colHv, 23, "hvProjTitle", "hvProjSub", function() return state.hvProjTrails end, function(v) state.hvProjTrails = v end)
	makeToggleRowCard(colHv, 24, "hvKillTitle", "hvKillSub", function() return state.hvKillEffects end, function(v) state.hvKillEffects = v end)
	makeToggleRowCard(colHv, 25, "hvSfxTitle", "hvSfxSub", function() return state.hvHitSound end, function(v) state.hvHitSound = v end)
	makeToggleRowCard(colHv, 26, "hvVigTitle", "hvVigSub", function() return state.hvVignette end, function(v) state.hvVignette = v end)

	-- 2. HUDKeyStrokes (W/A/S/D + SPACE + LMB/RMB)
	keyStrokesGui = Instance.new("Frame")
	keyStrokesGui.Name = "HUDKeyStrokes"
	keyStrokesGui.Size = UDim2.fromOffset(146, 134)
	keyStrokesGui.Position = UDim2.new(0, 16, 1, -152)
	keyStrokesGui.BackgroundTransparency = 1
	keyStrokesGui.Visible = state.hvKeyStrokes
	keyStrokesGui.ZIndex = 20
	keyStrokesGui.Parent = screenGui
	makeDraggable(keyStrokesGui, keyStrokesGui)

	local keyCaps = {}
	local function makeKeyCap(id, text, x, y, w, h)
		local f = Instance.new("Frame")
		f.Size = UDim2.fromOffset(w, h)
		f.Position = UDim2.fromOffset(x, y)
		f.BackgroundColor3 = UI.ShellBg
		f.BackgroundTransparency = 0.25
		f.BorderSizePixel = 0
		f.Parent = keyStrokesGui
		addCorner(f, 8)
		local st = addStroke(f, 0.55, HV_PURPLE, 1.1)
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
			BackgroundColor3 = down and HV_PURPLE or UI.ShellBg,
			BackgroundTransparency = down and 0.08 or 0.25,
		}):Play()
		TweenService:Create(cap.Label, TweenInfo.new(0.08), {
			TextColor3 = down and Color3.fromRGB(12, 10, 20) or UI.Text,
		}):Play()
		cap.Stroke.Color = down and HV_PINK or HV_PURPLE
		cap.Stroke.Transparency = down and 0.1 or 0.55
	end

	-- 3. SmoothTabList (Tab key or toggle)
	tabListPanel = Instance.new("Frame")
	tabListPanel.Name = "SmoothTabList"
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
	addStroke(tabListPanel, 0.25, HV_PURPLE, 1.2)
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
			dot.BackgroundColor3 = (p == player) and HV_PINK or HV_PURPLE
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

	-- 4. Screen Vignette
	local vignetteFrame = Instance.new("Frame")
	vignetteFrame.Name = "HV_Vignette"
	vignetteFrame.Size = UDim2.fromScale(1, 1)
	vignetteFrame.BackgroundTransparency = 1
	vignetteFrame.Visible = false
	vignetteFrame.ZIndex = 2
	vignetteFrame.Parent = screenGui
	local vigStroke = Instance.new("UIStroke")
	vigStroke.Thickness = 26
	vigStroke.Color = HV_PINK
	vigStroke.Transparency = 0.45
	vigStroke.Parent = vignetteFrame
	local vigGrad = Instance.new("UIGradient")
	vigGrad.Color = ColorSequence.new(HV_PURPLE, HV_PINK)
	vigGrad.Parent = vigStroke

	-- 5. BabyLol (0.5x body, 0.75x head)
	local origScales = {}
	applyBabyLol = function(enable)
		local char = player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if not hum then return end
		local keys = { "BodyDepthScale", "BodyHeightScale", "BodyWidthScale", "HeadScale" }
		for _, k in ipairs(keys) do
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

	-- 6. Trails (3D Neon Ribbon)
	local pTrail, pTrailA0, pTrailA1
	updatePlayerTrail = function(enable)
		local char = player.Character
		local root = char and char:FindFirstChild("HumanoidRootPart")
		if pTrail then pTrail:Destroy(); pTrail = nil end
		if pTrailA0 then pTrailA0:Destroy(); pTrailA0 = nil end
		if pTrailA1 then pTrailA1:Destroy(); pTrailA1 = nil end
		if not enable or not root then return end
		pTrailA0 = Instance.new("Attachment"); pTrailA0.Position = Vector3.new(0, 1.1, 0); pTrailA0.Parent = root
		pTrailA1 = Instance.new("Attachment"); pTrailA1.Position = Vector3.new(0, -1.4, 0); pTrailA1.Parent = root
		pTrail = Instance.new("Trail")
		pTrail.Attachment0 = pTrailA0
		pTrail.Attachment1 = pTrailA1
		pTrail.FaceCamera = true
		pTrail.LightEmission = 1
		pTrail.Lifetime = 0.5
		pTrail.MinLength = 0.05
		pTrail.Color = ColorSequence.new(HV_PURPLE, HV_PINK)
		pTrail.WidthScale = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0) })
		pTrail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.15), NumberSequenceKeypoint.new(1, 1) })
		pTrail.Parent = root
	end

	-- 7. Blocks (Relief & Gloss)
	applyBlockShaders = function(enable)
		if enable then
			Lighting.EnvironmentSpecularScale = math.clamp(state.hvBlockGloss / 100, 0, 1)
			Lighting.EnvironmentDiffuseScale = math.clamp(state.hvBlockRelief / 100, 0, 1)
		else
			Lighting.EnvironmentSpecularScale = state.ultraMode and 1.0 or ORIG_LIGHTING.EnvironmentSpecularScale
			Lighting.EnvironmentDiffuseScale = state.ultraMode and 1.0 or ORIG_LIGHTING.EnvironmentDiffuseScale
		end
	end

	-- 8. Ambience (Purple Sky & Fog)
	local hvSky
	applyHvAmbience = function(enable)
		if enable then
			if not hvSky or not hvSky.Parent then
				hvSky = Instance.new("Sky")
				hvSky.Name = "NullVisuals_HvAmbienceSky"
				hvSky.StarCount = 3500
				hvSky.Parent = Lighting
			end
			Lighting.FogColor = Color3.fromRGB(92, 34, 138)
			Lighting.FogEnd = math.min(Lighting.FogEnd, 280)
			atmosphere.Color = Color3.fromRGB(165, 85, 235)
			atmosphere.Decay = Color3.fromRGB(110, 35, 145)
			atmosphere.Haze = math.max(atmosphere.Haze, 2.2)
		else
			if hvSky then hvSky:Destroy(); hvSky = nil end
			applyAllVisuals()
		end
	end

	-- 9. Taksa (3D Companion Dachshund + Spinning Propeller)
	local taksaModel, taksaProp, taksaHead, taksaLegs = nil, nil, nil, {}
	local taksaPos = Vector3.new(0, 0, 0)
	local taksaYaw = 0
	rebuildTaksa = function(enable)
		if taksaModel then taksaModel:Destroy(); taksaModel = nil end
		taksaProp, taksaHead = nil, nil
		table.clear(taksaLegs)
		if not enable then return end

		local m = Instance.new("Model"); m.Name = "HV_Taksa"; m.Parent = hvFolder
		local fur = Color3.fromRGB(132, 68, 34)
		local darkFur = Color3.fromRGB(78, 38, 18)

		local function mk(sz, col, mat, shape)
			local p = Instance.new("Part")
			p.Size = sz; p.Color = col; p.Material = mat or Enum.Material.SmoothPlastic
			p.Anchored = true; p.CanCollide = false; p.CanQuery = false; p.CanTouch = false; p.CastShadow = false
			if shape then p.Shape = shape end
			p.Parent = m
			return p
		end

		local body = mk(Vector3.new(0.85, 0.72, 2.2), fur)
		local collar = mk(Vector3.new(0.9, 0.22, 0.28), HV_PURPLE, Enum.Material.Neon)
		local tail = mk(Vector3.new(0.16, 0.16, 0.65), darkFur)
		local head = mk(Vector3.new(0.75, 0.68, 0.85), fur)
		local snout = mk(Vector3.new(0.45, 0.34, 0.55), darkFur)
		local earL = mk(Vector3.new(0.14, 0.52, 0.34), darkFur)
		local earR = mk(Vector3.new(0.14, 0.52, 0.34), darkFur)
		local eyeL = mk(Vector3.new(0.12, 0.12, 0.12), HV_PINK, Enum.Material.Neon, Enum.PartType.Ball)
		local eyeR = mk(Vector3.new(0.12, 0.12, 0.12), HV_PINK, Enum.Material.Neon, Enum.PartType.Ball)
		local propStem = mk(Vector3.new(0.1, 0.32, 0.1), Color3.fromRGB(220, 225, 240), Enum.Material.Metal)
		local propBlade = mk(Vector3.new(1.15, 0.06, 0.16), HV_PURPLE, Enum.Material.Neon)

		for i = 1, 4 do
			table.insert(taksaLegs, mk(Vector3.new(0.24, 0.48, 0.24), darkFur))
		end

		taksaModel = {
			Model = m, Body = body, Collar = collar, Tail = tail, Head = head,
			Snout = snout, EarL = earL, EarR = earR, EyeL = eyeL, EyeR = eyeR,
			PropStem = propStem, PropBlade = propBlade,
		}
		local char = player.Character
		local root = char and char:FindFirstChild("HumanoidRootPart")
		if root then taksaPos = root.Position + Vector3.new(3, 0, 2) end
	end

	-- 10. Blink (Jump Ghost Silhouette)
	local function spawnBlinkGhost(char)
		for _, p in ipairs(char:GetChildren()) do
			if p:IsA("BasePart") and p.Transparency < 1 then
				local g = Instance.new("Part")
				g.Size = p.Size
				g.CFrame = p.CFrame
				g.Anchored = true; g.CanCollide = false; g.CanQuery = false; g.CanTouch = false; g.CastShadow = false
				g.Material = Enum.Material.Neon
				g.Color = HV_PURPLE
				g.Transparency = 0.35
				g.Parent = hvFolder
				local tw = TweenService:Create(g, TweenInfo.new(0.7, Enum.EasingStyle.Linear), { Transparency = 1 })
				tw:Play()
				tw.Completed:Connect(function() if g then g:Destroy() end end)
			end
		end
	end

	-- 11. JumpCircle (Expanding Neon Ring under feet)
	local function spawnJumpCircle(pos)
		local ring = Instance.new("Part")
		ring.Shape = Enum.PartType.Cylinder
		ring.Size = Vector3.new(0.06, 0.8, 0.8)
		ring.CFrame = CFrame.new(pos - Vector3.new(0, 2.75, 0)) * CFrame.Angles(0, 0, math.rad(90))
		ring.Anchored = true; ring.CanCollide = false; ring.CanQuery = false; ring.CanTouch = false; ring.CastShadow = false
		ring.Material = Enum.Material.Neon
		ring.Color = HV_PURPLE
		ring.Transparency = 0.15
		ring.Parent = hvFolder
		local tw = TweenService:Create(ring, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			Size = Vector3.new(0.04, 7.2, 7.2),
			Transparency = 1,
		})
		tw:Play()
		tw.Completed:Connect(function() if ring then ring:Destroy() end end)
	end

	-- 12. DamageNumbers + HitParticles + KillEffects + HitSound + HitColor
	local activeHitParticles = {}
	local activeDmgLabels = {}

	local function playHvSound(id, vol)
		if not state.hvHitSound then return end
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
		local p = makeVolumePart("HV_Dmg", Vector3.new(0.2, 0.2, 0.2), hvFolder)
		p.CFrame = CFrame.new(pos + Vector3.new((math.random() - 0.5) * 1.4, 2.2, (math.random() - 0.5) * 1.4))
		local bb = Instance.new("BillboardGui")
		bb.Size = UDim2.fromOffset(90, 32)
		bb.AlwaysOnTop = true
		bb.Parent = p
		local lbl = Instance.new("TextLabel")
		lbl.Size = UDim2.fromScale(1, 1)
		lbl.BackgroundTransparency = 1
		lbl.Font = Enum.Font.GothamBlack
		lbl.TextSize = 16
		lbl.TextColor3 = HV_PINK
		lbl.TextStrokeTransparency = 0.2
		lbl.TextStrokeColor3 = Color3.new(0, 0, 0)
		lbl.Text = string.format("-%d ♥", math.max(1, math.floor(dmg + 0.5)))
		lbl.Parent = bb
		table.insert(activeDmgLabels, {
			Part = p, Label = lbl, StartPos = p.Position,
			Vel = Vector3.new((math.random() - 0.5) * 2.2, 4.2, (math.random() - 0.5) * 2.2),
			Age = 0, Life = 0.8,
		})
	end

	local function spawnHitParticles(pos, count)
		local glyph = (state.hvParticleStyle == "hearts" and "♥") or (state.hvParticleStyle == "cross" and "✦") or "★"
		for _ = 1, (count or 10) do
			local p = makeVolumePart("HV_HitP", Vector3.new(0.2, 0.2, 0.2), hvFolder)
			p.CFrame = CFrame.new(pos)
			local bb = Instance.new("BillboardGui")
			bb.Size = UDim2.fromOffset(24, 24)
			bb.AlwaysOnTop = true
			bb.Parent = p
			local lbl = Instance.new("TextLabel")
			lbl.Size = UDim2.fromScale(1, 1)
			lbl.BackgroundTransparency = 1
			lbl.Font = Enum.Font.GothamBold
			lbl.TextSize = 18
			lbl.TextColor3 = (math.random() > 0.5) and HV_PURPLE or HV_PINK
			lbl.Text = glyph
			lbl.Parent = bb
			table.insert(activeHitParticles, {
				Part = p, Label = lbl, Pos = pos,
				Vel = Vector3.new((math.random() - 0.5) * 14, math.random(5, 13), (math.random() - 0.5) * 14),
				Age = 0, Life = 0.6,
			})
		end
	end

	local function flashHitColor(char)
		local hl = Instance.new("Highlight")
		hl.FillColor = HV_MAGENTA
		hl.OutlineColor = HV_PINK
		hl.FillTransparency = 0.15
		hl.OutlineTransparency = 0
		hl.Adornee = char
		hl.Parent = hvFolder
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
				local myRoot = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
				if myRoot and (myRoot.Position - root.Position).Magnitude > 140 then return end
				if state.hvHitColor then flashHitColor(char) end
				if state.hvDmgNumbers then spawnDamageNumber(root.Position, diff) end
				if state.hvHitParticles then spawnHitParticles(root.Position, 8) end
				playHvSound("rbxassetid://160432334", 0.55)
			end)
			hum.Died:Connect(function()
				local root = char:FindFirstChild("HumanoidRootPart")
				if not root then return end
				local myRoot = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
				if myRoot and (myRoot.Position - root.Position).Magnitude > 160 then return end
				if state.hvKillEffects then spawnHitParticles(root.Position, 20) end
				playHvSound("rbxassetid://4590657391", 0.75)
			end)
		end
		if other.Character then task.spawn(bindChar, other.Character) end
		other.CharacterAdded:Connect(bindChar)
	end
	for _, p in ipairs(Players:GetPlayers()) do hookPlayerEffects(p) end
	Players.PlayerAdded:Connect(hookPlayerEffects)

	-- Local player jump & damage hooks
	local function bindLocalHv(char)
		local hum = char:WaitForChild("Humanoid", 5)
		if not hum then return end
		local lastLocalHp = hum.Health
		hum.Jumping:Connect(function(active)
			if not active then return end
			local root = char:FindFirstChild("HumanoidRootPart")
			if state.hvBlink then spawnBlinkGhost(char) end
			if state.hvJumpCircle and root then spawnJumpCircle(root.Position) end
		end)
		hum.HealthChanged:Connect(function(newHp)
			if newHp < lastLocalHp and state.hvVignette then
				vigStroke.Transparency = 0.15
			end
			lastLocalHp = newHp
		end)
		if state.hvBabyLol then task.defer(function() applyBabyLol(true); rebuildCosmetics() end) end
		if state.hvTrails then task.defer(function() updatePlayerTrail(true) end) end
	end
	if player.Character then task.spawn(bindLocalHv, player.Character) end
	player.CharacterAdded:Connect(bindLocalHv)

	-- 13. TargetESP Orbital Ring
	local targetMarkers = {}
	for i = 1, 4 do
		local mp = makeVolumePart("HV_TargM_" .. i, Vector3.new(0.28, 0.28, 0.28), hvFolder)
		mp.Material = Enum.Material.Neon
		mp.Color = (i % 2 == 0) and HV_PINK or HV_PURPLE
		mp.Shape = Enum.PartType.Ball
		mp.Transparency = 1
		table.insert(targetMarkers, mp)
	end

	-- 14. Projectile Trails
	Workspace.DescendantAdded:Connect(function(obj)
		if not state.hvProjTrails then return end
		if not obj:IsA("BasePart") or obj:IsDescendantOf(visualFolder) then return end
		task.defer(function()
			if not obj or not obj.Parent or obj.Anchored then return end
			if obj.AssemblyLinearVelocity.Magnitude < 25 then return end
			if obj:FindFirstAncestorOfClass("Model") and Players:GetPlayerFromCharacter(obj:FindFirstAncestorOfClass("Model")) then return end
			local a0 = Instance.new("Attachment"); a0.Position = Vector3.new(0, 0.15, 0); a0.Parent = obj
			local a1 = Instance.new("Attachment"); a1.Position = Vector3.new(0, -0.15, 0); a1.Parent = obj
			local tr = Instance.new("Trail")
			tr.Attachment0 = a0; tr.Attachment1 = a1; tr.LightEmission = 1; tr.Lifetime = 0.4
			tr.Color = ColorSequence.new(HV_PURPLE, HV_PINK)
			tr.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(1, 1) })
			tr.Parent = obj
		end)
	end)

	-- 15. WorldLyrics
	local lyricsTimer, lyricsIdx = 0, 0
	local function spawnWorldLyric(pos, text)
		local p = makeVolumePart("HV_Lyric", Vector3.new(0.2, 0.2, 0.2), hvFolder)
		p.CFrame = CFrame.new(pos)
		local bb = Instance.new("BillboardGui")
		bb.Size = UDim2.fromOffset(260, 40)
		bb.AlwaysOnTop = false
		bb.Parent = p
		local lbl = Instance.new("TextLabel")
		lbl.Size = UDim2.fromScale(1, 1)
		lbl.BackgroundTransparency = 1
		lbl.Font = Enum.Font.GothamBlack
		lbl.TextSize = 18
		lbl.TextColor3 = Color3.fromRGB(244, 220, 255)
		lbl.TextStrokeColor3 = HV_PURPLE
		lbl.TextStrokeTransparency = 0.25
		lbl.TextTransparency = 1
		lbl.Text = text
		lbl.Parent = bb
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

	-- 16. Input hooks for HUDKeyStrokes & SmoothTabList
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
			if not state.hvTabList then setTabListVisible(false) end
		end
		if input.KeyCode == Enum.KeyCode.W then setKeyCapState("W", false)
		elseif input.KeyCode == Enum.KeyCode.A then setKeyCapState("A", false)
		elseif input.KeyCode == Enum.KeyCode.S then setKeyCapState("S", false)
		elseif input.KeyCode == Enum.KeyCode.D then setKeyCapState("D", false)
		elseif input.KeyCode == Enum.KeyCode.Space then setKeyCapState("SPACE", false)
		elseif input.UserInputType == Enum.UserInputType.MouseButton1 then setKeyCapState("LMB", false)
		elseif input.UserInputType == Enum.UserInputType.MouseButton2 then setKeyCapState("RMB", false) end
	end)

	-- 17. RenderStepped loop for HV effects
	RunService.RenderStepped:Connect(function(dt)
		local safeDt = math.min(dt, 0.05)

		-- SmoothTabList toggle sync
		local wantTab = state.hvTabList or tabKeyHeld
		if wantTab ~= tabShown then
			if wantTab then refreshTabListRows() end
			setTabListVisible(wantTab)
		end
		if tabShown then
			tabRefreshTimer += safeDt
			if tabRefreshTimer >= 0.75 then
				tabRefreshTimer = 0
				refreshTabListRows()
			end
		end

		-- Vignette pulse
		vignetteFrame.Visible = state.hvVignette
		if state.hvVignette then
			vigStroke.Transparency = 0.35 + 0.15 * math.sin(elapsed * 4.5)
		end

		-- Taksa companion animation
		local myChar = player.Character
		local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
		if state.hvTaksa and taksaModel and myRoot then
			local targetPos = (myRoot.CFrame * CFrame.new(2.8, -1.9, 1.8)).Position
			local delta = targetPos - taksaPos
			local dist = delta.Magnitude
			local moving = dist > 0.25
			taksaPos = taksaPos:Lerp(targetPos, math.clamp(safeDt * 4.5, 0, 1))
			local hop = moving and math.abs(math.sin(elapsed * 10)) * 0.45 or 0
			if moving then
				taksaYaw = math.atan2(-delta.X, -delta.Z)
			end
			local baseCF = CFrame.new(taksaPos + Vector3.new(0, hop, 0)) * CFrame.Angles(0, taksaYaw, 0)
			taksaModel.Body.CFrame = baseCF
			taksaModel.Collar.CFrame = baseCF * CFrame.new(0, 0.05, -0.95)
			taksaModel.Tail.CFrame = baseCF * CFrame.new(0, 0.15, 1.25) * CFrame.Angles(math.rad(25), math.sin(elapsed * 12) * 0.4, 0)

			local lookAtOwner = CFrame.lookAt((baseCF * CFrame.new(0, 0.45, -1.25)).Position, myRoot.Position + Vector3.new(0, 1.5, 0))
			local headCF = lookAtOwner
			taksaModel.Head.CFrame = headCF
			taksaModel.Snout.CFrame = headCF * CFrame.new(0, -0.1, -0.58)
			taksaModel.EarL.CFrame = headCF * CFrame.new(-0.42, -0.05, 0.08) * CFrame.Angles(0, 0, math.rad(-14))
			taksaModel.EarR.CFrame = headCF * CFrame.new(0.42, -0.05, 0.08) * CFrame.Angles(0, 0, math.rad(14))
			taksaModel.EyeL.CFrame = headCF * CFrame.new(-0.18, 0.1, -0.43)
			taksaModel.EyeR.CFrame = headCF * CFrame.new(0.18, 0.1, -0.43)
			taksaModel.PropStem.CFrame = headCF * CFrame.new(0, 0.48, 0)
			taksaModel.PropBlade.CFrame = headCF * CFrame.new(0, 0.65, 0) * CFrame.Angles(0, elapsed * ((math.pi * 2) / 0.3), 0)

			local swing = moving and (math.sin(elapsed * 14) * 0.6) or 0
			local legOffsets = {
				{ Vector3.new(-0.32, -0.5, -0.75), swing },
				{ Vector3.new(0.32, -0.5, -0.75), -swing },
				{ Vector3.new(-0.32, -0.5, 0.75), -swing },
				{ Vector3.new(0.32, -0.5, 0.75), swing },
			}
			for idx, leg in ipairs(taksaLegs) do
				leg.CFrame = baseCF * CFrame.new(legOffsets[idx][1]) * CFrame.Angles(legOffsets[idx][2], 0, 0)
			end
		end

		-- TargetESP orbital markers
		if state.hvTargetEsp and myRoot then
			local bestRoot, bestDist = nil, 80
			for _, p in ipairs(Players:GetPlayers()) do
				if p ~= player and p.Character then
					local h = p.Character:FindFirstChildOfClass("Humanoid")
					local r = p.Character:FindFirstChild("HumanoidRootPart")
					if h and h.Health > 0 and r then
						local d = (r.Position - myRoot.Position).Magnitude
						if d < bestDist then bestDist = d; bestRoot = r end
					end
				end
			end
			if bestRoot then
				local yOsc = math.sin(elapsed * (math.pi * 2 / 1.2)) * 2.2
				for i, mp in ipairs(targetMarkers) do
					local ang = elapsed * 4.2 + (i * math.pi / 2)
					mp.Transparency = 0.1
					mp.CFrame = CFrame.new(bestRoot.Position + Vector3.new(math.cos(ang) * 2.2, yOsc, math.sin(ang) * 2.2))
				end
			else
				for _, mp in ipairs(targetMarkers) do mp.Transparency = 1 end
			end
		else
			for _, mp in ipairs(targetMarkers) do mp.Transparency = 1 end
		end

		-- WorldLyrics spawn
		if state.hvWorldLyrics and myRoot then
			lyricsTimer += safeDt
			if lyricsTimer >= 2.2 then
				lyricsTimer = 0
				local parts = {}
				for seg in string.gmatch(state.hvLyricsText, "[^•]+") do
					local trimmed = seg:gsub("^%s+", ""):gsub("%s+$", "")
					if trimmed ~= "" then table.insert(parts, trimmed) end
				end
				if #parts > 0 then
					lyricsIdx = (lyricsIdx % #parts) + 1
					local look = camera and camera.CFrame.LookVector or myRoot.CFrame.LookVector
					local spawnPos = myRoot.Position + look * 7 + Vector3.new((math.random() - 0.5) * 4, 2.2 + (math.random() - 0.5), (math.random() - 0.5) * 4)
					spawnWorldLyric(spawnPos, parts[lyricsIdx])
				end
			end
		end

		-- Active DamageNumbers update (EaseOutQuad)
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

		-- Active HitParticles update (gravity + fade)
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
	end)
end
