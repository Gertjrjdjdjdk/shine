local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local VirtualUser = game:GetService("VirtualUser")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local SoundService = game:GetService("SoundService")

local lp = Players.LocalPlayer
local playerGui = lp:WaitForChild("PlayerGui")
local uiParent = (gethui and gethui()) or playerGui

if uiParent:FindFirstChild("ShineGlass") then
	uiParent.ShineGlass:Destroy()
end
if uiParent:FindFirstChild("ShineSplash") then
	uiParent.ShineSplash:Destroy()
end
if SoundService:FindFirstChild("ShineMusic") then
	SoundService.ShineMusic:Destroy()
end

local DISCORD_URL = "https://discord.gg"
local REPO_RAW = "https://githubusercontent.com"

local THEMES = {
	crimson = {
		name = "Shadow Fiend (Crimson)",
		bg = Color3.fromRGB(11, 5, 7),
		sd = Color3.fromRGB(7, 3, 5),
		cd = Color3.fromRGB(22, 10, 14),
		cdHv = Color3.fromRGB(34, 14, 19),
		cdOn = Color3.fromRGB(46, 13, 19),
		br = Color3.fromRGB(165, 24, 30),
		rd = Color3.fromRGB(235, 32, 42),
		glow = Color3.fromRGB(255, 85, 55),
		tx = Color3.fromRGB(255, 244, 245),
		sb = Color3.fromRGB(215, 155, 162),
		g1 = Color3.fromRGB(48, 10, 15),
		g2 = Color3.fromRGB(28, 6, 10),
		snow = false,
		sf = true,
		trackTitle = "Miura (Nevermore)",
		localFile = "miura.mp3",
		remoteUrl = REPO_RAW .. "miura.mp3",
		fallbackId = "rbxassetid://1848354536"
	},
	newyear = {
		name = "New Year Snow",
		bg = Color3.fromRGB(14, 22, 34),
		sd = Color3.fromRGB(10, 16, 26),
		cd = Color3.fromRGB(22, 34, 52),
		cdHv = Color3.fromRGB(30, 46, 70),
		cdOn = Color3.fromRGB(34, 62, 92),
		br = Color3.fromRGB(120, 185, 235),
		rd = Color3.fromRGB(95, 195, 255),
		glow = Color3.fromRGB(215, 245, 255),
		tx = Color3.fromRGB(248, 252, 255),
		sb = Color3.fromRGB(175, 215, 242),
		g1 = Color3.fromRGB(28, 52, 82),
		g2 = Color3.fromRGB(20, 38, 62),
		snow = true,
		sf = false,
		trackTitle = "Route 03 Studio - This Feeling",
		localFile = "this_feeling.mp3",
		remoteUrl = REPO_RAW .. "this_feeling.mp3",
		fallbackId = "rbxassetid://1848354536"
	},
	violet = {
		name = "Midnight Violet",
		bg = Color3.fromRGB(14, 10, 22),
		sd = Color3.fromRGB(10, 7, 16),
		cd = Color3.fromRGB(25, 18, 38),
		cdHv = Color3.fromRGB(35, 25, 52),
		cdOn = Color3.fromRGB(48, 28, 72),
		br = Color3.fromRGB(135, 75, 215),
		rd = Color3.fromRGB(165, 95, 255),
		glow = Color3.fromRGB(205, 150, 255),
		tx = Color3.fromRGB(248, 242, 255),
		sb = Color3.fromRGB(190, 165, 225),
		g1 = Color3.fromRGB(42, 20, 68),
		g2 = Color3.fromRGB(30, 15, 50),
		snow = false,
		sf = false,
		trackTitle = "Violet Night (Custom)",
		localFile = "violet.mp3",
		remoteUrl = REPO_RAW .. "violet.mp3",
		fallbackId = "rbxassetid://1848354536"
	},
	emerald = {
		name = "Emerald Matrix",
		bg = Color3.fromRGB(9, 16, 13),
		sd = Color3.fromRGB(6, 11, 9),
		cd = Color3.fromRGB(15, 28, 22),
		cdHv = Color3.fromRGB(22, 40, 32),
		cdOn = Color3.fromRGB(22, 52, 38),
		br = Color3.fromRGB(32, 150, 95),
		rd = Color3.fromRGB(42, 210, 130),
		glow = Color3.fromRGB(115, 255, 185),
		tx = Color3.fromRGB(240, 255, 248),
		sb = Color3.fromRGB(155, 210, 185),
		g1 = Color3.fromRGB(16, 48, 34),
		g2 = Color3.fromRGB(12, 36, 26),
		snow = false,
		sf = false,
		trackTitle = "Emerald Matrix (Custom)",
		localFile = "emerald.mp3",
		remoteUrl = REPO_RAW .. "emerald.mp3",
		fallbackId = "rbxassetid://1848354536"
	}
}

local curThemeKey = "crimson"
local T = THEMES[curThemeKey]

local function applyHandwrittenFont(label, isBold)
	label.Font = Enum.Font.GothamMedium
	pcall(function()
		label.FontFace = Font.new(
			"rbxasset://fonts/families/Caveat.json",
			isBold and Enum.FontWeight.Bold or Enum.FontWeight.SemiBold,
			Enum.FontStyle.Normal
		)
	end)
end

-- === СБОРКА SHADOW FIEND (ГОЛОВА СВЕРХУ + КРЫЛЬЯ ПО БОКАМ) ===
local function createShadowFiendRig(hostFrame)
	local sfRoot = Instance.new("Frame")
	sfRoot.Name = "ShadowFiendRig"
	sfRoot.Size = UDim2.new(1, 0, 1, 0)
	sfRoot.BackgroundTransparency = 1
	sfRoot.ZIndex = 0
	sfRoot.Parent = hostFrame

	local darkShadow = Color3.fromRGB(10, 4, 6)
	local midCrimson = Color3.fromRGB(135, 16, 22)
	local fireEdge = Color3.fromRGB(255, 78, 38)
	local soulCore = Color3.fromRGB(255, 185, 80)

	local function styleFeather(frame, rotSign)
		local g = Instance.new("UIGradient")
		g.Rotation = rotSign > 0 and 15 or 165
		g.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, darkShadow),
			ColorSequenceKeypoint.new(0.65, midCrimson),
			ColorSequenceKeypoint.new(1, fireEdge)
		})
		g.Parent = frame
		local st = Instance.new("UIStroke")
		st.Color = fireEdge
		st.Thickness = 1
		st.Transparency = 0.45
		st.Parent = frame
	end

	-- ЛЕВОЕ И ПРАВОЕ КРЫЛЬЯ
	local leftWing = Instance.new("Frame")
	leftWing.Name = "LeftWing"
	leftWing.Size = UDim2.new(0, 115, 0, 240)
	leftWing.Position = UDim2.new(0, -92, 0, 26)
	leftWing.BackgroundTransparency = 1
	leftWing.ZIndex = 0
	leftWing.Parent = sfRoot

	local rightWing = Instance.new("Frame")
	rightWing.Name = "RightWing"
	rightWing.Size = UDim2.new(0, 115, 0, 240)
	rightWing.Position = UDim2.new(1, -23, 0, 26)
	rightWing.BackgroundTransparency = 1
	rightWing.ZIndex = 0
	rightWing.Parent = sfRoot

	local featherSpecs = {
		{w = 108, h = 24, y = 10, ang = -24, xOff = 8},
		{w = 102, h = 22, y = 44, ang = -15, xOff = 12},
		{w = 92,  h = 20, y = 78, ang = -6,  xOff = 18},
		{w = 78,  h = 18, y = 112, ang = 4,  xOff = 26},
		{w = 62,  h = 16, y = 144, ang = 14, xOff = 36}
	}

	for _, sp in ipairs(featherSpecs) do
		-- Левое перо
		local lf = Instance.new("Frame")
		lf.Size = UDim2.new(0, sp.w, 0, sp.h)
		lf.Position = UDim2.new(0, sp.xOff, 0, sp.y)
		lf.Rotation = sp.ang
		lf.BackgroundColor3 = Color3.new(1, 1, 1)
		lf.BorderSizePixel = 0
		lf.ZIndex = 0
		lf.Parent = leftWing
		Instance.new("UICorner", lf).CornerRadius = UDim.new(1, 0)
		styleFeather(lf, -1)

		-- Правое перо
		local rf = Instance.new("Frame")
		rf.Size = UDim2.new(0, sp.w, 0, sp.h)
		rf.Position = UDim2.new(1, -sp.w - sp.xOff, 0, sp.y)
		rf.Rotation = -sp.ang
		rf.BackgroundColor3 = Color3.new(1, 1, 1)
		rf.BorderSizePixel = 0
		rf.ZIndex = 0
		rf.Parent = rightWing
		Instance.new("UICorner", rf).CornerRadius = UDim.new(1, 0)
		styleFeather(rf, 1)
	end

	-- ГОЛОВА SHADOW FIEND СВЕРХУ ОКНА
	local headWrap = Instance.new("Frame")
	headWrap.Name = "SFHead"
	headWrap.Size = UDim2.new(0, 140, 0, 86)
	headWrap.Position = UDim2.new(0.5, -70, 0, -72)
	headWrap.BackgroundTransparency = 1
	headWrap.ZIndex = 3
	headWrap.Parent = sfRoot

	-- Пылающая корона душ позади головы
	local crownSpecs = {
		{w = 12, h = 34, x = 52, y = 6, rot = -14},
		{w = 14, h = 44, x = 63, y = 0, rot = 0},
		{w = 12, h = 34, x = 76, y = 6, rot = 14}
	}
	for _, cs in ipairs(crownSpecs) do
		local fl = Instance.new("Frame")
		fl.Size = UDim2.new(0, cs.w, 0, cs.h)
		fl.Position = UDim2.new(0, cs.x, 0, cs.y)
		fl.Rotation = cs.rot
		fl.BackgroundColor3 = fireEdge
		fl.BackgroundTransparency = 0.15
		fl.BorderSizePixel = 0
		fl.ZIndex = 2
		fl.Parent = headWrap
		Instance.new("UICorner", fl).CornerRadius = UDim.new(1, 0)
		local fg = Instance.new("UIGradient")
		fg.Rotation = 90
		fg.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, soulCore),
			ColorSequenceKeypoint.new(0.5, fireEdge),
			ColorSequenceKeypoint.new(1, darkShadow)
		})
		fg.Parent = fl
	end

	-- 4 Демонических рога СФа (2 больших внешних + 2 верхних)
	local horns = {
		{w = 14, h = 48, x = 22, y = 10, rot = -34},
		{w = 14, h = 48, x = 104, y = 10, rot = 34},
		{w = 10, h = 36, x = 40, y = 4, rot = -18},
		{w = 10, h = 36, x = 90, y = 4, rot = 18}
	}
	for _, hr in ipairs(horns) do
		local horn = Instance.new("Frame")
		horn.Size = UDim2.new(0, hr.w, 0, hr.h)
		horn.Position = UDim2.new(0, hr.x, 0, hr.y)
		horn.Rotation = hr.rot
		horn.BackgroundColor3 = Color3.new(1, 1, 1)
		horn.BorderSizePixel = 0
		horn.ZIndex = 3
		horn.Parent = headWrap
		Instance.new("UICorner", horn).CornerRadius = UDim.new(0, 5)
		local hg = Instance.new("UIGradient")
		hg.Rotation = 90
		hg.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, fireEdge),
			ColorSequenceKeypoint.new(0.45, midCrimson),
			ColorSequenceKeypoint.new(1, darkShadow)
		})
		hg.Parent = horn
	end

	-- Череп / маска Невермора
	local skull = Instance.new("Frame")
	skull.Size = UDim2.new(0, 56, 0, 54)
	skull.Position = UDim2.new(0.5, -28, 0, 24)
	skull.BackgroundColor3 = darkShadow
	skull.BorderSizePixel = 0
	skull.ZIndex = 4
	skull.Parent = headWrap
	Instance.new("UICorner", skull).CornerRadius = UDim.new(0, 14)

	local skullSt = Instance.new("UIStroke")
	skullSt.Color = fireEdge
	skullSt.Thickness = 1.5
	skullSt.Transparency = 0.2
	skullSt.Parent = skull

	local skullGrad = Instance.new("UIGradient")
	skullGrad.Rotation = 90
	skullGrad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(32, 8, 12)),
		ColorSequenceKeypoint.new(0.6, darkShadow),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(85, 12, 18))
	})
	skullGrad.Parent = skull

	-- Нижняя челюсть / скулы
	local jaw = Instance.new("Frame")
	jaw.Size = UDim2.new(0, 34, 0, 22)
	jaw.Position = UDim2.new(0.5, -17, 0, 62)
	jaw.BackgroundColor3 = darkShadow
	jaw.BorderSizePixel = 0
	jaw.ZIndex = 4
	jaw.Parent = headWrap
	Instance.new("UICorner", jaw).CornerRadius = UDim.new(0, 7)
	local jawSt = Instance.new("UIStroke")
	jawSt.Color = midCrimson
	jawSt.Thickness = 1.2
	jawSt.Parent = jaw

	-- Пылающая пасть (разлом душ)
	local mouthGlow = Instance.new("Frame")
	mouthGlow.Size = UDim2.new(0, 22, 0, 5)
	mouthGlow.Position = UDim2.new(0.5, -11, 0, 8)
	mouthGlow.BackgroundColor3 = soulCore
	mouthGlow.BorderSizePixel = 0
	mouthGlow.ZIndex = 5
	mouthGlow.Parent = jaw
	Instance.new("UICorner", mouthGlow).CornerRadius = UDim.new(1, 0)

	-- 3 Пылающих глаза Shadow Fiend
	local eyeL = Instance.new("Frame")
eyeL.Size = UDim2.new(0, 14, 0, 6)
eyeL.Position = UDim2.new(0, 8, 0, 24)
eyeL.Rotation = 18
eyeL.BackgroundColor3 = soulCore
eyeL.BorderSizePixel = 0
eyeL.ZIndex = 6
eyeL.Parent = skull
Instance.new("UICorner", eyeL).CornerRadius = UDim.new(1, 0)
local eyeR = Instance.new("Frame")
eyeR.Size = UDim2.new(0, 14, 0, 6)
eyeR.Position = UDim2.new(1, -22, 0, 24)
eyeR.Rotation = -18
eyeR.BackgroundColor3 = soulCore
eyeR.BorderSizePixel = 0
eyeR.ZIndex = 6
eyeR.Parent = skull
Instance.new("UICorner", eyeR).CornerRadius = UDim.new(1, 0)
local eyeThird = Instance.new("Frame")
eyeThird.Size = UDim2.new(0, 6, 0, 10)
eyeThird.Position = UDim2.new(0.5, -3, 0, 11)
eyeThird.BackgroundColor3 = fireEdge
eyeThird.BorderSizePixel = 0
eyeThird.ZIndex = 6
eyeThird.Parent = skull
Instance.new("UICorner", eyeThird).CornerRadius = UDim.new(1, 0)
return {
root = sfRoot,
leftWing = leftWing,
rightWing = rightWing,
head = headWrap,
eyes = {eyeL, eyeR, eyeThird, mouthGlow}
}
end
-- === ВЕКТОРНЫЕ ИКОНКИ ВКЛАДОК ===
local function createDiscordLogo(parent, scale, mainColor, eyeColor, baseZ)
local z = baseZ or 6
local wrap = Instance.new("Frame")
wrap.Size = UDim2.new(0, math.floor(24 * scale), 0, math.floor(18 * scale))
wrap.Position = UDim2.new(0.5, -math.floor(12 * scale), 0.5, -math.floor(9 * scale))
wrap.BackgroundColor3 = mainColor
wrap.BorderSizePixel = 0
wrap.ZIndex = z
wrap.Parent = parent
Instance.new("UICorner", wrap).CornerRadius = UDim.new(0, math.max(4, math.floor(6 * scale)))
local earL = Instance.new("Frame")
earL.Size = UDim2.new(0.24, 0, 0.35, 0)
earL.Position = UDim2.new(0.12, 0, -0.14, 0)
earL.Rotation = -12
earL.BackgroundColor3 = mainColor
earL.BorderSizePixel = 0
earL.ZIndex = z
earL.Parent = wrap
Instance.new("UICorner", earL).CornerRadius = UDim.new(1, 0)
local earR = Instance.new("Frame")
earR.Size = UDim2.new(0.24, 0, 0.35, 0)
earR.Position = UDim2.new(0.64, 0, -0.14, 0)
earR.Rotation = 12
earR.BackgroundColor3 = mainColor
earR.BorderSizePixel = 0
earR.ZIndex = z
earR.Parent = wrap
Instance.new("UICorner", earR).CornerRadius = UDim.new(1, 0)
local legL = Instance.new("Frame")
legL.Size = UDim2.new(0.26, 0, 0.36, 0)
legL.Position = UDim2.new(0.08, 0, 0.78, 0)
legL.Rotation = 14
legL.BackgroundColor3 = mainColor
legL.BorderSizePixel = 0
legL.ZIndex = z
legL.Parent = wrap
Instance.new("UICorner", legL).CornerRadius = UDim.new(1, 0)
local legR = Instance.new("Frame")
legR.Size = UDim2.new(0.26, 0, 0.36, 0)
legR.Position = UDim2.new(0.66, 0, 0.78, 0)
legR.Rotation = -14
legR.BackgroundColor3 = mainColor
legR.BorderSizePixel = 0
legR.ZIndex = z
legR.Parent = wrap
Instance.new("UICorner", legR).CornerRadius = UDim.new(1, 0)
local eyeL = Instance.new("Frame")
eyeL.Size = UDim2.new(0.22, 0, 0.32, 0)
eyeL.Position = UDim2.new(0.22, 0, 0.36, 0)
eyeL.BackgroundColor3 = eyeColor
eyeL.BorderSizePixel = 0
eyeL.ZIndex = z + 2
eyeL.Parent = wrap
Instance.new("UICorner", eyeL).CornerRadius = UDim.new(1, 0)
local eyeR = Instance.new("Frame")
eyeR.Size = UDim2.new(0.22, 0, 0.32, 0)
eyeR.Position = UDim2.new(0.56, 0, 0.36, 0)
eyeR.BackgroundColor3 = eyeColor
eyeR.BorderSizePixel = 0
eyeR.ZIndex = z + 2
eyeR.Parent = wrap
Instance.new("UICorner", eyeR).CornerRadius = UDim.new(1, 0)
return wrap, {wrap, earL, earR, legL, legR}, {eyeL, eyeR}
end
local function createFarmLogo(parent, mainColor, baseZ)
local z = baseZ or 6
local wrap = Instance.new("Frame")
wrap.Size = UDim2.new(0, 20, 0, 20)
wrap.Position = UDim2.new(0.5, -10, 0.5, -10)
wrap.BackgroundTransparency = 1
wrap.ZIndex = z
wrap.Parent = parent
local head = Instance.new("Frame")
head.Size = UDim2.new(0, 14, 0, 7)
head.Position = UDim2.new(0.5, -7, 0, 2)
head.Rotation = -35
head.BackgroundColor3 = mainColor
head.BorderSizePixel = 0
head.ZIndex = z
head.Parent = wrap
Instance.new("UICorner", head).CornerRadius = UDim.new(0, 2)
local handle = Instance.new("Frame")
handle.Size = UDim2.new(0, 4, 0, 14)
handle.Position = UDim2.new(0.5, -1, 0, 5)
handle.Rotation = -35
handle.BackgroundColor3 = mainColor
handle.BorderSizePixel = 0
handle.ZIndex = z
handle.Parent = wrap
Instance.new("UICorner", handle).CornerRadius = UDim.new(0, 2)
return {head, handle}
end
local function createSettingsLogo(parent, mainColor, eyeColor, baseZ)
local z = baseZ or 6
local wrap = Instance.new("Frame")
wrap.Size = UDim2.new(0, 16, 0, 16)
wrap.Position = UDim2.new(0.5, -8, 0.5, -8)
wrap.BackgroundColor3 = mainColor
wrap.BorderSizePixel = 0
wrap.ZIndex = z
wrap.Parent = parent
Instance.new("UICorner", wrap).CornerRadius = UDim.new(1, 0)
local hole = Instance.new("Frame")
hole.Size = UDim2.new(0, 7, 0, 7)
hole.Position = UDim2.new(0.5, -3.5, 0.5, -3.5)
hole.BackgroundColor3 = eyeColor
hole.BorderSizePixel = 0
hole.ZIndex = z + 1
hole.Parent = wrap
Instance.new("UICorner", hole).CornerRadius = UDim.new(1, 0)
return {wrap}, hole
end
local dirChunks = {
"Volume in drive C is NEVERMORE_OS [8A4F]",
"Directory of C:\Windows\System32\shine",
"04.12.2026 02:44  . [0x7FF8A1]",
"04.12.2026 02:44  .. [0x7FF8A2]",
"04.12.2026 02:44 148,992 requiem_souls.sys",
"04.12.2026 02:44 64,512 mog_hook_x64.dll",
"Directory of C:\Shine\MogAscension\Core",
"04.12.2026 02:44 32,768 orb_tracker.bin",
"04.12.2026 02:44 19,456 qte_resolver.dat",
"04.12.2026 02:44 512,000 shadow_raze.pak",
"14 File(s) 1,842,920 bytes | 0 Error(s)"
}
local function buildSectorText(seed)
local rows = {}
for r = 1, 18 do
local lineParts = {}
for c = 1, 5 do
local idx = ((r + c + seed) % #dirChunks) + 1
table.insert(lineParts, dirChunks[idx] .. string.format(" [0x%04X]", (r * 37 + c * 91 + seed * 13) % 65535))
end
table.insert(rows, table.concat(lineParts, " | "))
end
return table.concat(rows, "\n")
end
local function playSplash(mainText, onDone)
local spGui = Instance.new("ScreenGui")
spGui.Name = "ShineSplash"
spGui.IgnoreGuiInset = true
spGui.DisplayOrder = 999
spGui.Parent = uiParent
local overlay = Instance.new("Frame")
overlay.Size = UDim2.new(1, 0, 1, 0)
overlay.Position = UDim2.new(0, 0, 0, 0)
overlay.BackgroundColor3 = Color3.fromRGB(5, 1, 2)
overlay.BackgroundTransparency = 1
overlay.ClipsDescendants = true
overlay.Parent = spGui
local sectors = {}
for sec = 1, 4 do
local wall = Instance.new("TextLabel")
wall.Size = UDim2.new(1, 30, 0.25, 0)
wall.Position = UDim2.new(0, -10, (sec - 1) * 0.25, 0)
wall.BackgroundTransparency = 1
wall.Font = Enum.Font.Code
wall.TextSize = 17
wall.LineHeight = 1.15
wall.TextWrapped = false
wall.ClipsDescendants = true
wall.TextXAlignment = Enum.TextXAlignment.Left
wall.TextYAlignment = Enum.TextYAlignment.Top
wall.TextColor3 = Color3.fromRGB(205, 26, 28)
wall.TextTransparency = 1
wall.Text = buildSectorText(sec)
wall.ZIndex = 2
wall.Parent = overlay
local wallGrad = Instance.new("UIGradient")
wallGrad.Rotation = 35
wallGrad.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, Color3.fromRGB(130, 16, 18)),
ColorSequenceKeypoint.new(0.5, Color3.fromRGB(240, 35, 35)),
ColorSequenceKeypoint.new(1, Color3.fromRGB(120, 14, 16))
})
wallGrad.Parent = wall
table.insert(sectors, wall)
end
local textPlate = Instance.new("Frame")
textPlate.Size = UDim2.new(0.82, 0, 0, 125)
textPlate.Position = UDim2.new(0.09, 0, 0.5, -62)
textPlate.BackgroundColor3 = Color3.fromRGB(6, 2, 3)
textPlate.BackgroundTransparency = 1
textPlate.BorderSizePixel = 0
textPlate.ZIndex = 6
textPlate.Parent = overlay
Instance.new("UICorner", textPlate).CornerRadius = UDim.new(0, 18)
local mainLabel = Instance.new("TextLabel")
mainLabel.Size = UDim2.new(0.96, 0, 0, 115)
mainLabel.Position = UDim2.new(0.02, 0, 0.5, -57)
mainLabel.BackgroundTransparency = 1
mainLabel.Text = mainText
mainLabel.TextSize = 78
mainLabel.TextColor3 = Color3.new(1, 1, 1)
mainLabel.MaxVisibleGraphemes = 0
mainLabel.ZIndex = 10
mainLabel.Parent = overlay
applyHandwrittenFont(mainLabel, true)
local grad = Instance.new("UIGradient")
grad.Rotation = 90
grad.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 4, 4)),
ColorSequenceKeypoint.new(0.45, Color3.fromRGB(210, 22, 22)),
ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 70, 70))
})
grad.Parent = mainLabel
local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(240, 35, 35)
stroke.Thickness = 2.2
stroke.Transparency = 1
stroke.Parent = mainLabel
local runningDir = true
task.spawn(function()
local step = 5
while runningDir and spGui.Parent do
for idx, wall in ipairs(sectors) do
wall.Text = buildSectorText(step + idx)
end
step = step + 1
task.wait(0.05)
end
end)
task.spawn(function()
pcall(function()
TweenService:Create(overlay, TweenInfo.new(0.3), {BackgroundTransparency = 0.08}):Play()
for _, wall in ipairs(sectors) do
TweenService:Create(wall, TweenInfo.new(0.3), {TextTransparency = 0.12}):Play()
end
TweenService:Create(textPlate, TweenInfo.new(0.3), {BackgroundTransparency = 0.25}):Play()
TweenService:Create(stroke, TweenInfo.new(0.3), {Transparency = 0.1}):Play()
end)
local totalChars = utf8.len(mainText) or #mainText
for i = 1, totalChars do
mainLabel.MaxVisibleGraphemes = i
task.wait(0.04)
end
mainLabel.MaxVisibleGraphemes = -1
task.wait(0.95)
runningDir = false
pcall(function()
TweenService:Create(overlay, TweenInfo.new(0.35), {BackgroundTransparency = 1}):Play()
for _, wall in ipairs(sectors) do
TweenService:Create(wall, TweenInfo.new(0.35), {TextTransparency = 1}):Play()
end
TweenService:Create(textPlate, TweenInfo.new(0.35), {BackgroundTransparency = 1}):Play()
TweenService:Create(mainLabel, TweenInfo.new(0.3), {TextTransparency = 1}):Play()
TweenService:Create(stroke, TweenInfo.new(0.3), {Transparency = 1}):Play()
end)
task.wait(0.38)
if spGui then spGui:Destroy() end
if onDone then onDone() end
end)
end
-- === МУЗЫКАЛЬНЫЙ ПЛЕЕР ===
local musicSound = Instance.new("Sound")
musicSound.Name = "ShineMusic"
musicSound.Looped = true
musicSound.Volume = 0.55
musicSound.Parent = SoundService
local function fetchUrlBytes(url)
local ok, data = pcall(function()
return game:HttpGet(url)
end)
if ok and type(data) == "string" and #data > 2000 and not data:find("404: Not Found") then
return data
end
local req = (syn and syn.request) or (http and http.request) or http_request or request
if req then
local ok2, res = pcall(function()
return req({Url = url, Method = "GET"})
end)
if ok2 and res and type(res.Body) == "string" and #res.Body > 2000 and not res.Body:find("404: Not Found") then
return res.Body
end
end
return nil
end
local function playThemeMusic(th, autoPlay, statusCallback)
local getAsset = getcustomasset or getsynasset
if getAsset then
-- 1. Локальный файл в папке workspace инжектора
if isfile and th.localFile then
local variants = {th.localFile, th.localFile:sub(1, 1):upper() .. th.localFile:sub(2)}
for _, fn in ipairs(variants) do
if isfile(fn) then
local ok, asset = pcall(getAsset, fn)
if ok and asset then
musicSound.SoundId = asset
if autoPlay then
musicSound:Play()
end
if statusCallback then
statusCallback("status: playing " .. fn)
end
return true
end
end
end
end
-- 2. Скачивание с GitHub
if th.remoteUrl and writefile then
local data = fetchUrlBytes(th.remoteUrl)
if data then
writefile(th.localFile, data)
local ok2, asset = pcall(getAsset, th.localFile)
if ok2 and asset then
musicSound.SoundId = asset
if autoPlay then
musicSound:Play()
end
if statusCallback then
statusCallback("status: downloaded " .. th.localFile)
end
return true
end
end
end
end
musicSound.SoundId = th.fallbackId
if autoPlay then
musicSound:Play()
end
if statusCallback then
statusCallback("status: fallback audio (put " .. th.localFile .. " in workspace)")
end
return false
end
local function loadAudioSource(inputStr)
local clean = tostring(inputStr or ""):gsub("^%s*(.-)%s*$", "%1")
if clean == "" then
return false
end
local getAsset = getcustomasset or getsynasset
if getAsset and isfile and isfile(clean) then
local ok, asset = pcall(getAsset, clean)
if ok and asset then
musicSound.SoundId = asset
musicSound:Play()
return true
end
end
if clean:match("^https?://") then
if getAsset and writefile then
local body = fetchUrlBytes(clean)
if body then
writefile("shine_custom.mp3", body)
musicSound.SoundId = getAsset("shine_custom.mp3")
musicSound:Play()
return true
end
end
elseif clean:match("^%d+$") then
musicSound.SoundId = "rbxassetid://" .. clean
musicSound:Play()
return true
elseif clean:match("^rbxassetid://%d+") then
musicSound.SoundId = clean
musicSound:Play()
return true
end
return false
end
-- === ОСНОВНОЙ ИНТЕРФЕЙС ===
local s = Instance.new("ScreenGui")
s.Name = "ShineGlass"
s.ResetOnSpawn = false
s.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
s.Parent = uiParent
local fullSz = UDim2.new(0.84, 0, 0.80, 0)
local fullPos = UDim2.new(0.08, 0, 0.11, 0)
local miniSz = UDim2.new(0, 425, 0, 345)
local miniPos = UDim2.new(0.06, 0, 0.22, 0)
local mode = "mini"
local prevMode = "mini"
local activeTab = "farm"
-- Внешний невидимый контейнер-якорь (чтобы голова СФа сверху и крылья по бокам не обрезались!)
local host = Instance.new("Frame")
host.Size = miniSz
host.Position = miniPos
host.BackgroundTransparency = 1
host.Active = true
host.Draggable = true
host.ClipsDescendants = false
host.Visible = false
host.ZIndex = 1
host.Parent = s
local sfRig = createShadowFiendRig(host)
local f = Instance.new("Frame")
f.Size = UDim2.new(1, 0, 1, 0)
f.Position = UDim2.new(0, 0, 0, 0)
f.BackgroundColor3 = T.bg
f.BackgroundTransparency = 0.08
f.ClipsDescendants = true
f.ZIndex = 2
f.Parent = host
Instance.new("UICorner", f).CornerRadius = UDim.new(0, 14)
local fGrad = Instance.new("UIGradient")
fGrad.Rotation = 135
fGrad.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, T.g1),
ColorSequenceKeypoint.new(0.5, T.bg),
ColorSequenceKeypoint.new(1, T.g2)
})
fGrad.Parent = f
local fSt = Instance.new("UIStroke")
fSt.Color = Color3.new(1, 1, 1)
fSt.Transparency = 0.10
fSt.Thickness = 1.7
fSt.Parent = f
local borderGrad = Instance.new("UIGradient")
borderGrad.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, T.glow),
ColorSequenceKeypoint.new(0.35, T.rd),
ColorSequenceKeypoint.new(0.7, T.bg),
ColorSequenceKeypoint.new(1, T.glow)
})
borderGrad.Parent = fSt
local snowDecor = Instance.new("Frame")
snowDecor.Size = UDim2.new(1, 0, 1, 0)
snowDecor.BackgroundTransparency = 1
snowDecor.Visible = false
snowDecor.ZIndex = 4
snowDecor.Parent = f
local topSnowCap = Instance.new("Frame")
topSnowCap.Size = UDim2.new(1, 0, 0, 5)
topSnowCap.Position = UDim2.new(0, 0, 0, 0)
topSnowCap.BackgroundColor3 = Color3.fromRGB(235, 248, 255)
topSnowCap.BackgroundTransparency = 0.15
topSnowCap.BorderSizePixel = 0
topSnowCap.ZIndex = 4
topSnowCap.Parent = snowDecor
local botSnowDrift = Instance.new("Frame")
botSnowDrift.Size = UDim2.new(1, 0, 0, 10)
botSnowDrift.Position = UDim2.new(0, 0, 1, -8)
botSnowDrift.BackgroundColor3 = Color3.fromRGB(230, 246, 255)
botSnowDrift.BackgroundTransparency = 0.25
botSnowDrift.BorderSizePixel = 0
botSnowDrift.ZIndex = 4
botSnowDrift.Parent = snowDecor
Instance.new("UICorner", botSnowDrift).CornerRadius = UDim.new(1, 0)
local particleLayer = Instance.new("Frame")
particleLayer.Size = UDim2.new(1, 0, 1, 0)
particleLayer.BackgroundTransparency = 1
particleLayer.ClipsDescendants = true
particleLayer.ZIndex = 2
particleLayer.Parent = f
task.spawn(function()
while s and s.Parent do
if host.Visible and mode ~= "collapsed" then
if T.snow then
local flake = Instance.new("TextLabel")
flake.Size = UDim2.new(0, 14, 0, 14)
flake.Position = UDim2.new(math.random(14, 96) / 100, 0, -0.05, 0)
flake.BackgroundTransparency = 1
flake.Text = (math.random(1, 2) == 1) and "*" or "•"
flake.Font = Enum.Font.GothamBold
flake.TextSize = math.random(12, 18)
flake.TextColor3 = Color3.fromRGB(235, 248, 255)
flake.TextTransparency = 0.2
flake.ZIndex = 2
flake.Parent = particleLayer
local dur = math.random(28, 45) / 10
local drift = math.random(-8, 8) / 100
TweenService:Create(flake, TweenInfo.new(dur, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
Position = UDim2.new(flake.Position.X.Scale + drift, 0, 1.05, 0),
Rotation = math.random(-180, 180),
TextTransparency = 0.95
}):Play()
task.delay(dur, function()
if flake then
flake:Destroy()
end
end)
else
local ember = Instance.new("Frame")
local sz = math.random(3, 6)
ember.Size = UDim2.new(0, sz, 0, sz)
ember.Position = UDim2.new(math.random(14, 96) / 100, 0, 1.02, 0)
ember.BackgroundColor3 = (math.random(1, 2) == 1) and T.rd or T.glow
ember.BackgroundTransparency = 0.3
ember.BorderSizePixel = 0
ember.ZIndex = 2
ember.Parent = particleLayer
Instance.new("UICorner", ember).CornerRadius = UDim.new(1, 0)
local dur = math.random(24, 40) / 10
TweenService:Create(ember, TweenInfo.new(dur, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
Position = UDim2.new(ember.Position.X.Scale + math.random(-5, 5) / 100, 0, -0.05, 0),
BackgroundTransparency = 1
}):Play()
task.delay(dur, function()
if ember then
ember:Destroy()
end
end)
end
end
task.wait(T.snow and 0.16 or 0.24)
end
end)
local topLine = Instance.new("Frame")
topLine.Size = UDim2.new(1, -58, 0, 1)
topLine.Position = UDim2.new(0, 58, 0, 40)
topLine.BackgroundColor3 = T.rd
topLine.BackgroundTransparency = 0.45
topLine.BorderSizePixel = 0
topLine.ZIndex = 5
topLine.Parent = f
local sd = Instance.new("Frame")
sd.Size = UDim2.new(0, 58, 1, 0)
sd.BackgroundColor3 = T.sd
sd.BackgroundTransparency = 0.06
sd.BorderSizePixel = 0
sd.ZIndex = 5
sd.Parent = f
local sdLine = Instance.new("Frame")
sdLine.Size = UDim2.new(0, 1, 1, 0)
sdLine.Position = UDim2.new(1, -1, 0, 0)
sdLine.BackgroundColor3 = T.rd
sdLine.BackgroundTransparency = 0.55
sdLine.BorderSizePixel = 0
sdLine.ZIndex = 6
sdLine.Parent = sd
local lgBox = Instance.new("Frame")
lgBox.Size = UDim2.new(0, 38, 0, 34)
lgBox.Position = UDim2.new(0.5, -19, 0, 6)
lgBox.BackgroundColor3 = T.cdOn
lgBox.BackgroundTransparency = 0.1
lgBox.ZIndex = 6
lgBox.Parent = sd
Instance.new("UICorner", lgBox).CornerRadius = UDim.new(0, 9)
local lgSt = Instance.new("UIStroke")
lgSt.Color = T.rd
lgSt.Transparency = 0.25
lgSt.Parent = lgBox
local lg = Instance.new("TextLabel")
lg.Size = UDim2.new(1, 0, 1, 0)
lg.BackgroundTransparency = 1
lg.Text = "S"
lg.TextSize = 28
lg.TextColor3 = T.glow
lg.ZIndex = 7
lg.Parent = lgBox
applyHandwrittenFont(lg, true)
local tabIndicator = Instance.new("Frame")
tabIndicator.Size = UDim2.new(0, 3, 0, 24)
tabIndicator.Position = UDim2.new(0, 2, 0, 61)
tabIndicator.BackgroundColor3 = T.glow
tabIndicator.BorderSizePixel = 0
tabIndicator.ZIndex = 7
tabIndicator.Parent = sd
Instance.new("UICorner", tabIndicator).CornerRadius = UDim.new(1, 0)
local function makeSideTab(yPos)
local btn = Instance.new("TextButton")
btn.Size = UDim2.new(0, 38, 0, 38)
btn.Position = UDim2.new(0.5, -19, 0, yPos)
btn.BackgroundColor3 = T.cd
btn.BackgroundTransparency = 0.1
btn.Text = ""
btn.AutoButtonColor = false
btn.ZIndex = 6
btn.Parent = sd
Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 9)
local st = Instance.new("UIStroke")
st.Color = T.br
st.Transparency = 0.35
st.Parent = btn
return btn, st
end
local tabFarmBtn, tabFarmSt = makeSideTab(54)
local farmParts = createFarmLogo(tabFarmBtn, T.tx, 7)
local tabDcBtn, tabDcSt = makeSideTab(100)
local _, dcSmallParts, dcSmallEyes = createDiscordLogo(tabDcBtn, 0.9, T.tx, T.sd, 7)
local tabSetBtn, tabSetSt = makeSideTab(146)
local setParts, setHole = createSettingsLogo(tabSetBtn, T.tx, T.sd, 7)
local dot = Instance.new("Frame")
dot.Size = UDim2.new(0, 10, 0, 10)
dot.Position = UDim2.new(0.5, -5, 1, -18)
dot.BackgroundColor3 = T.glow
dot.ZIndex = 7
dot.Parent = sd
Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
local tl = Instance.new("TextLabel")
tl.Size = UDim2.new(0, 150, 0, 40)
tl.Position = UDim2.new(0, 70, 0, 0)
tl.BackgroundTransparency = 1
tl.Text = "shine"
tl.TextSize = 23
tl.TextColor3 = T.tx
tl.TextXAlignment = Enum.TextXAlignment.Left
tl.ZIndex = 6
tl.Parent = f
applyHandwrittenFont(tl, true)
local badgeFrame = Instance.new("Frame")
badgeFrame.Size = UDim2.new(0, 128, 0, 20)
badgeFrame.Position = UDim2.new(0, 124, 0, 10)
badgeFrame.BackgroundColor3 = T.cdOn
badgeFrame.BackgroundTransparency = 0.1
badgeFrame.ZIndex = 6
badgeFrame.Parent = f
Instance.new("UICorner", badgeFrame).CornerRadius = UDim.new(0, 6)
local badgeSt = Instance.new("UIStroke")
badgeSt.Color = T.rd
badgeSt.Transparency = 0.25
badgeSt.Parent = badgeFrame
local badgeTxt = Instance.new("TextLabel")
badgeTxt.Size = UDim2.new(1, 0, 1, 0)
badgeTxt.BackgroundTransparency = 1
badgeTxt.Text = "MOG : ASCENSION"
badgeTxt.Font = Enum.Font.GothamBold
badgeTxt.TextSize = 10
badgeTxt.TextColor3 = T.glow
badgeTxt.ZIndex = 7
badgeTxt.Parent = badgeFrame
local topBtns = {}
local function mkTop(txt, xOff, col)
local b = Instance.new("TextButton")
b.Size = UDim2.new(0, 24, 0, 24)
b.Position = UDim2.new(1, xOff, 0, 8)
b.BackgroundColor3 = T.cd
b.BackgroundTransparency = 0.1
b.Text = txt
b.Font = Enum.Font.GothamBold
b.TextSize = 12
b.TextColor3 = col
b.ZIndex = 7
b.Parent = f
Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
local bst = Instance.new("UIStroke")
bst.Color = T.br
bst.Transparency = 0.4
bst.Parent = b
table.insert(topBtns, {btn = b, st = bst})
return b
end
local colBtn = mkTop("-", -88, T.tx)
local szBtn = mkTop("[]", -60, T.tx)
local xb = mkTop("X", -32, T.rd)
local box = Instance.new("ScrollingFrame")
box.Size = UDim2.new(1, -76, 1, -84)
box.Position = UDim2.new(0, 68, 0, 46)
box.BackgroundTransparency = 1
box.BorderSizePixel = 0
box.ScrollBarThickness = 3
box.ScrollBarImageColor3 = T.rd
box.CanvasSize = UDim2.new(0, 0, 0, 260)
box.Visible = true
box.ZIndex = 6
box.Parent = f
local boxPad = Instance.new("UIPadding")
boxPad.PaddingRight = UDim.new(0, 6)
boxPad.PaddingTop = UDim.new(0, 2)
boxPad.PaddingBottom = UDim.new(0, 4)
boxPad.Parent = box
local list = Instance.new("UIListLayout")
list.Padding = UDim.new(0, 8)
list.SortOrder = Enum.SortOrder.LayoutOrder
list.Parent = box
list:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
box.CanvasSize = UDim2.new(0, 0, 0, list.AbsoluteContentSize.Y + 12)
end)
local dcPage = Instance.new("Frame")
dcPage.Size = UDim2.new(1, -80, 1, -84)
dcPage.Position = UDim2.new(0, 68, 0, 46)
dcPage.BackgroundColor3 = T.cd
dcPage.BackgroundTransparency = 0.08
dcPage.Visible = false
dcPage.ZIndex = 6
dcPage.Parent = f
Instance.new("UICorner", dcPage).CornerRadius = UDim.new(0, 11)
local dcPageSt = Instance.new("UIStroke")
dcPageSt.Color = T.rd
dcPageSt.Transparency = 0.2
dcPageSt.Thickness = 1.2
dcPageSt.Parent = dcPage
local dcLogoHolder = Instance.new("Frame")
dcLogoHolder.Size = UDim2.new(0, 64, 0, 50)
dcLogoHolder.Position = UDim2.new(0.5, -32, 0, 16)
dcLogoHolder.BackgroundTransparency = 1
dcLogoHolder.ZIndex = 7
dcLogoHolder.Parent = dcPage
local _, dcBigParts, dcBigEyes = createDiscordLogo(dcLogoHolder, 2.3, T.rd, T.cd, 8)
local dcTitle = Instance.new("TextLabel")
dcTitle.Size = UDim2.new(1, -20, 0, 28)
dcTitle.Position = UDim2.new(0, 10, 0, 74)
dcTitle.BackgroundTransparency = 1
dcTitle.Text = "Shine Community • Discord"
dcTitle.TextSize = 25
dcTitle.TextColor3 = T.tx
dcTitle.ZIndex = 8
dcTitle.Parent = dcPage
applyHandwrittenFont(dcTitle, true)
local dcSub = Instance.new("TextLabel")
dcSub.Size = UDim2.new(1, -24, 0, 22)
dcSub.Position = UDim2.new(0, 12, 0, 102)
dcSub.BackgroundTransparency = 1
dcSub.Text = "Обновления скрипта и поддержка"
dcSub.TextSize = 17
dcSub.TextColor3 = T.sb
dcSub.ZIndex = 8
dcSub.Parent = dcPage
applyHandwrittenFont(dcSub, false)
local dcUrlLabel = Instance.new("TextLabel")
dcUrlLabel.Size = UDim2.new(1, -20, 0, 24)
dcUrlLabel.Position = UDim2.new(0, 10, 0, 124)
dcUrlLabel.BackgroundTransparency = 1
dcUrlLabel.Text = DISCORD_URL
dcUrlLabel.TextSize = 19
dcUrlLabel.TextColor3 = T.glow
dcUrlLabel.ZIndex = 8
dcUrlLabel.Parent = dcPage
applyHandwrittenFont(dcUrlLabel, true)
local dcCopyBtn = Instance.new("TextButton")
dcCopyBtn.Size = UDim2.new(0.82, 0, 0, 42)
dcCopyBtn.Position = UDim2.new(0.09, 0, 1, -54)
dcCopyBtn.BackgroundColor3 = T.rd
dcCopyBtn.Text = "Скопировать ссылку на Discord"
dcCopyBtn.TextSize = 21
dcCopyBtn.TextColor3 = Color3.new(1, 1, 1)
dcCopyBtn.ZIndex = 9
dcCopyBtn.Parent = dcPage
applyHandwrittenFont(dcCopyBtn, true)
Instance.new("UICorner", dcCopyBtn).CornerRadius = UDim.new(0, 9)
local setPage = Instance.new("ScrollingFrame")
setPage.Size = UDim2.new(1, -76, 1, -84)
setPage.Position = UDim2.new(0, 68, 0, 46)
setPage.BackgroundTransparency = 1
setPage.BorderSizePixel = 0
setPage.ScrollBarThickness = 3
setPage.ScrollBarImageColor3 = T.rd
setPage.CanvasSize = UDim2.new(0, 0, 0, 320)
setPage.Visible = false
setPage.ZIndex = 6
setPage.Parent = f
local setPad = Instance.new("UIPadding")
setPad.PaddingRight = UDim.new(0, 6)
setPad.PaddingTop = UDim.new(0, 2)
setPad.PaddingBottom = UDim.new(0, 6)
setPad.Parent = setPage
local setList = Instance.new("UIListLayout")
setList.Padding = UDim.new(0, 8)
setList.SortOrder = Enum.SortOrder.LayoutOrder
setList.Parent = setPage
setList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
setPage.CanvasSize = UDim2.new(0, 0, 0, setList.AbsoluteContentSize.Y + 12)
end)
local musicCard = Instance.new("Frame")
musicCard.Size = UDim2.new(1, 0, 0, 94)
musicCard.BackgroundColor3 = T.cd
musicCard.BackgroundTransparency = 0.08
musicCard.LayoutOrder = 1
musicCard.ZIndex = 7
musicCard.Parent = setPage
Instance.new("UICorner", musicCard).CornerRadius = UDim.new(0, 10)
local musicSt = Instance.new("UIStroke")
musicSt.Color = T.br
musicSt.Transparency = 0.35
musicSt.Parent = musicCard
local mTitle = Instance.new("TextLabel")
mTitle.Size = UDim2.new(1, -110, 0, 22)
mTitle.Position = UDim2.new(0, 12, 0, 6)
mTitle.BackgroundTransparency = 1
mTitle.Text = T.trackTitle
mTitle.TextSize = 19
mTitle.TextColor3 = T.tx
mTitle.TextXAlignment = Enum.TextXAlignment.Left
mTitle.ZIndex = 8
mTitle.Parent = musicCard
applyHandwrittenFont(mTitle, true)
local mPlayBtn = Instance.new("TextButton")
mPlayBtn.Size = UDim2.new(0, 84, 0, 24)
mPlayBtn.Position = UDim2.new(1, -94, 0, 6)
mPlayBtn.BackgroundColor3 = T.rd
mPlayBtn.Text = "Pause"
mPlayBtn.TextSize = 16
mPlayBtn.TextColor3 = Color3.new(1, 1, 1)
mPlayBtn.ZIndex = 9
mPlayBtn.Parent = musicCard
applyHandwrittenFont(mPlayBtn, true)
Instance.new("UICorner", mPlayBtn).CornerRadius = UDim.new(0, 6)
local mInput = Instance.new("TextBox")
mInput.Size = UDim2.new(1, -110, 0, 24)
mInput.Position = UDim2.new(0, 12, 0, 34)
mInput.BackgroundColor3 = T.sd
mInput.BackgroundTransparency = 0.1
mInput.PlaceholderText = "Audio ID, файл .mp3 или ссылка..."
mInput.Text = T.localFile
mInput.Font = Enum.Font.Code
mInput.TextSize = 12
mInput.TextColor3 = T.tx
mInput.PlaceholderColor3 = T.sb
mInput.ClearTextOnFocus = false
mInput.ZIndex = 8
mInput.Parent = musicCard
Instance.new("UICorner", mInput).CornerRadius = UDim.new(0, 6)
local mLoadBtn = Instance.new("TextButton")
mLoadBtn.Size = UDim2.new(0, 84, 0, 24)
mLoadBtn.Position = UDim2.new(1, -94, 0, 34)
mLoadBtn.BackgroundColor3 = T.cdOn
mLoadBtn.Text = "Загрузить"
mLoadBtn.TextSize = 15
mLoadBtn.TextColor3 = T.tx
mLoadBtn.ZIndex = 9
mLoadBtn.Parent = musicCard
applyHandwrittenFont(mLoadBtn, true)
Instance.new("UICorner", mLoadBtn).CornerRadius = UDim.new(0, 6)
local volLabel = Instance.new("TextLabel")
volLabel.Size = UDim2.new(0, 140, 0, 20)
volLabel.Position = UDim2.new(0, 12, 0, 65)
volLabel.BackgroundTransparency = 1
volLabel.Text = "Громкость: 55%"
volLabel.TextSize = 16
volLabel.TextColor3 = T.sb
volLabel.TextXAlignment = Enum.TextXAlignment.Left
volLabel.ZIndex = 8
volLabel.Parent = musicCard
applyHandwrittenFont(volLabel, false)
