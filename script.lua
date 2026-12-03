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

local DISCORD_URL = "https:" .. "//discord.gg/Y8vExTwwQ"
local REPO_RAW = "https:" .. "//://githubusercontent.com"

local THEMES = {
	crimson = {
		name = "Crimson Ascension",
		bg = Color3.fromRGB(14, 9, 12),
		sd = Color3.fromRGB(9, 5, 8),
		cd = Color3.fromRGB(26, 14, 18),
		cdHv = Color3.fromRGB(36, 18, 24),
		cdOn = Color3.fromRGB(46, 16, 22),
		br = Color3.fromRGB(165, 28, 35),
		rd = Color3.fromRGB(235, 34, 44),
		glow = Color3.fromRGB(255, 75, 85),
		tx = Color3.fromRGB(255, 245, 247),
		sb = Color3.fromRGB(210, 160, 168),
		g1 = Color3.fromRGB(48, 12, 18),
		g2 = Color3.fromRGB(36, 10, 15),
		snow = false,
		trackTitle = "Miura (Crimson Theme)",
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
	"Volume in drive C is SHINE_OS [8A4F]",
	"Directory of C:\\Windows\\System32\\shine",
	"04.12.2026 02:25 <DIR> . [0x7FF8A1]",
	"04.12.2026 02:25 <DIR> .. [0x7FF8A2]",
	"04.12.2026 02:25 148,992 shine_core.sys",
	"04.12.2026 02:25 64,512 mog_hook_x64.dll",
	"Directory of C:\\Shine\\MogAscension\\Core",
	"04.12.2026 02:25 32,768 orb_tracker.bin",
	"04.12.2026 02:25 19,456 qte_resolver.dat",
	"04.12.2026 02:25 512,000 glass_render.pak",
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
local musicSound = Instance.new("Sound")
musicSound.Name = "ShineMusic"
musicSound.Looped = true
musicSound.Volume = 0.55
musicSound.Parent = SoundService
local function playThemeMusic(th, autoPlay)
local getAsset = getcustomasset or getsynasset
if getAsset then
if isfile and th.localFile and isfile(th.localFile) then
local ok, asset = pcall(getAsset, th.localFile)
if ok and asset then
musicSound.SoundId = asset
if autoPlay then
musicSound:Play()
end
return true
end
end
if th.remoteUrl and writefile then
local ok, data = pcall(function()
return game:HttpGet(th.remoteUrl)
end)
if ok and data and #data > 2000 and not data:find("404: Not Found") then
writefile(th.localFile, data)
local ok2, asset = pcall(getAsset, th.localFile)
if ok2 and asset then
musicSound.SoundId = asset
if autoPlay then
musicSound:Play()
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
return false
end
local function loadAudioSource(inputStr)
local clean = tostring(inputStr or ""):gsub("^%s*(.-)%s*$", "%1")
if clean == "" then
return false
end
if clean:match("^https?://") then
local getAsset = getcustomasset or getsynasset
local req = (syn and syn.request) or (http and http.request) or http_request or request
if getAsset and req and writefile then
local ok, res = pcall(function()
return req({Url = clean, Method = "GET"})
end)
if ok and res and res.Body and #res.Body > 1000 then
writefile("shine_custom.mp3", res.Body)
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
local s = Instance.new("ScreenGui")
s.Name = "ShineGlass"
s.ResetOnSpawn = false
s.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
s.Parent = uiParent
local fullSz = UDim2.new(0.86, 0, 0.82, 0)
local fullPos = UDim2.new(0.07, 0, 0.09, 0)
local miniSz = UDim2.new(0, 425, 0, 345)
local miniPos = UDim2.new(0.04, 0, 0.18, 0)
local mode = "mini"
local prevMode = "mini"
local activeTab = "farm"
local f = Instance.new("Frame")
f.Size = miniSz
f.Position = miniPos
f.BackgroundColor3 = T.bg
f.BackgroundTransparency = 0.10
f.Active = true
f.Draggable = true
f.ClipsDescendants = true
f.Visible = false
f.ZIndex = 1
f.Parent = s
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
fSt.Thickness = 1.6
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
if f.Visible and mode ~= "collapsed" then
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
ember.BackgroundTransparency = 0.35
ember.BorderSizePixel = 0
ember.ZIndex = 2
ember.Parent = particleLayer
Instance.new("UICorner", ember).CornerRadius = UDim.new(1, 0)
local dur = math.random(26, 42) / 10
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
task.wait(T.snow and 0.16 or 0.28)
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
mInput.PlaceholderText = "Audio ID или прямая ссылка .mp3..."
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
local volMinus = Instance.new("TextButton")
volMinus.Size = UDim2.new(0, 28, 0, 20)
volMinus.Position = UDim2.new(1, -68, 0, 65)
volMinus.BackgroundColor3 = T.sd
volMinus.Text = "-"
volMinus.Font = Enum.Font.GothamBold
volMinus.TextSize = 14
volMinus.TextColor3 = T.tx
volMinus.ZIndex = 9
volMinus.Parent = musicCard
Instance.new("UICorner", volMinus).CornerRadius = UDim.new(0, 5)
local volPlus = Instance.new("TextButton")
volPlus.Size = UDim2.new(0, 28, 0, 20)
volPlus.Position = UDim2.new(1, -36, 0, 65)
volPlus.BackgroundColor3 = T.sd
volPlus.Text = "+"
volPlus.Font = Enum.Font.GothamBold
volPlus.TextSize = 14
volPlus.TextColor3 = T.tx
volPlus.ZIndex = 9
volPlus.Parent = musicCard
Instance.new("UICorner", volPlus).CornerRadius = UDim.new(0, 5)
local stL = Instance.new("TextLabel")
stL.Size = UDim2.new(1, -180, 0, 26)
stL.Position = UDim2.new(0, 70, 1, -28)
stL.BackgroundTransparency = 1
stL.Text = "status: ready [Alt]"
stL.TextSize = 18
stL.TextColor3 = T.sb
stL.TextXAlignment = Enum.TextXAlignment.Left
stL.ZIndex = 6
stL.Parent = f
applyHandwrittenFont(stL, false)
local userTag = Instance.new("TextLabel")
userTag.Size = UDim2.new(0, 105, 0, 26)
userTag.Position = UDim2.new(1, -115, 1, -28)
userTag.BackgroundTransparency = 1
userTag.Text = "@" .. lp.Name
userTag.TextSize = 16
userTag.TextColor3 = T.glow
userTag.TextXAlignment = Enum.TextXAlignment.Right
userTag.TextTruncate = Enum.TextTruncate.AtEnd
userTag.ZIndex = 6
userTag.Parent = f
applyHandwrittenFont(userTag, true)
mPlayBtn.MouseButton1Click:Connect(function()
if musicSound.IsPlaying then
musicSound:Pause()
mPlayBtn.Text = "Play"
stL.Text = "status: music paused"
else
musicSound:Resume()
if not musicSound.IsPlaying then
musicSound:Play()
end
mPlayBtn.Text = "Pause"
stL.Text = "status: playing " .. T.trackTitle
end
end)
mLoadBtn.MouseButton1Click:Connect(function()
if loadAudioSource(mInput.Text) then
mPlayBtn.Text = "Pause"
stL.Text = "status: track loaded!"
else
stL.Text = "status: invalid audio ID/URL"
end
end)
volMinus.MouseButton1Click:Connect(function()
musicSound.Volume = math.max(0, math.floor((musicSound.Volume - 0.1) * 10 + 0.5) / 10)
volLabel.Text = "Громкость: " .. math.floor(musicSound.Volume * 100) .. "%"
end)
volPlus.MouseButton1Click:Connect(function()
musicSound.Volume = math.min(1, math.floor((musicSound.Volume + 0.1) * 10 + 0.5) / 10)
volLabel.Text = "Громкость: " .. math.floor(musicSound.Volume * 100) .. "%"
end)
local toggleCards = {}
local themeBtns = {}
local function applyTheme(themeKey, autoPlayTrack)
curThemeKey = themeKey
T = THEMES[themeKey]
f.BackgroundColor3 = T.bg
fGrad.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, T.g1),
ColorSequenceKeypoint.new(0.5, T.bg),
ColorSequenceKeypoint.new(1, T.g2)
})
borderGrad.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, T.glow),
ColorSequenceKeypoint.new(0.35, T.rd),
ColorSequenceKeypoint.new(0.7, T.bg),
ColorSequenceKeypoint.new(1, T.glow)
})
snowDecor.Visible = T.snow
topLine.BackgroundColor3 = T.rd
sd.BackgroundColor3 = T.sd
sdLine.BackgroundColor3 = T.rd
lgBox.BackgroundColor3 = T.cdOn
lgSt.Color = T.rd
lg.TextColor3 = T.glow
tabIndicator.BackgroundColor3 = T.glow
dot.BackgroundColor3 = T.glow
tl.TextColor3 = T.tx
badgeFrame.BackgroundColor3 = T.cdOn
badgeSt.Color = T.rd
badgeTxt.TextColor3 = T.glow
box.ScrollBarImageColor3 = T.rd
setPage.ScrollBarImageColor3 = T.rd
for _, item in ipairs(topBtns) do
item.btn.BackgroundColor3 = T.cd
item.st.Color = T.br
end
colBtn.TextColor3 = T.tx
szBtn.TextColor3 = T.tx
xb.TextColor3 = T.rd
dcPage.BackgroundColor3 = T.cd
dcPageSt.Color = T.rd
for _, p in ipairs(dcBigParts) do
p.BackgroundColor3 = T.rd
end
for _, e in ipairs(dcBigEyes) do
e.BackgroundColor3 = T.cd
end
dcTitle.TextColor3 = T.tx
dcSub.TextColor3 = T.sb
dcUrlLabel.TextColor3 = T.glow
dcCopyBtn.BackgroundColor3 = T.rd
musicCard.BackgroundColor3 = T.cd
musicSt.Color = T.br
mTitle.Text = T.trackTitle
mTitle.TextColor3 = T.tx
mPlayBtn.BackgroundColor3 = T.rd
mInput.Text = T.localFile
mInput.BackgroundColor3 = T.sd
mInput.TextColor3 = T.tx
mLoadBtn.BackgroundColor3 = T.cdOn
mLoadBtn.TextColor3 = T.tx
volLabel.TextColor3 = T.sb
volMinus.BackgroundColor3 = T.sd
volMinus.TextColor3 = T.tx
volPlus.BackgroundColor3 = T.sd
volPlus.TextColor3 = T.tx
stL.TextColor3 = T.sb
userTag.TextColor3 = T.glow
for _, tc in ipairs(toggleCards) do
local active = tc.getState()
tc.r.BackgroundColor3 = active and T.cdOn or T.cd
tc.rs.Color = active and T.glow or T.br
tc.l1.TextColor3 = T.tx
tc.l2.TextColor3 = T.sb
tc.pl.BackgroundColor3 = active and T.rd or T.sd
end
for key, tb in pairs(themeBtns) do
local sel = (key == themeKey)
tb.btn.BackgroundColor3 = sel and T.cdOn or T.cd
tb.st.Color = sel and T.glow or T.br
tb.lbl.TextColor3 = sel and T.glow or T.tx
tb.badge.Text = sel and "ACTIVE" or "SELECT"
tb.badge.TextColor3 = sel and T.glow or T.sb
end
task.spawn(function()
playThemeMusic(T, autoPlayTrack)
mPlayBtn.Text = autoPlayTrack and "Pause" or "Play"
end)
end
local themeOrder = {"crimson", "newyear", "violet", "emerald"}
for i, tKey in ipairs(themeOrder) do
local th = THEMES[tKey]
local tb = Instance.new("TextButton")
tb.Size = UDim2.new(1, 0, 0, 44)
tb.BackgroundColor3 = T.cd
tb.BackgroundTransparency = 0.08
tb.Text = ""
tb.AutoButtonColor = false
tb.LayoutOrder = i + 1
tb.ZIndex = 7
tb.Parent = setPage
Instance.new("UICorner", tb).CornerRadius = UDim.new(0, 9)
local tSt = Instance.new("UIStroke")
tSt.Color = T.br
tSt.Transparency = 0.35
tSt.Parent = tb
local previewDot = Instance.new("Frame")
previewDot.Size = UDim2.new(0, 16, 0, 16)
previewDot.Position = UDim2.new(0, 12, 0.5, -8)
previewDot.BackgroundColor3 = th.rd
previewDot.ZIndex = 8
previewDot.Parent = tb
Instance.new("UICorner", previewDot).CornerRadius = UDim.new(1, 0)
local tLbl = Instance.new("TextLabel")
tLbl.Size = UDim2.new(1, -110, 1, 0)
tLbl.Position = UDim2.new(0, 36, 0, 0)
tLbl.BackgroundTransparency = 1
tLbl.Text = th.name
tLbl.TextSize = 20
tLbl.TextColor3 = T.tx
tLbl.TextXAlignment = Enum.TextXAlignment.Left
tLbl.ZIndex = 8
tLbl.Parent = tb
applyHandwrittenFont(tLbl, true)
local tBadge = Instance.new("TextLabel")
tBadge.Size = UDim2.new(0, 65, 1, 0)
tBadge.Position = UDim2.new(1, -75, 0, 0)
tBadge.BackgroundTransparency = 1
tBadge.Text = "SELECT"
tBadge.Font = Enum.Font.GothamBold
tBadge.TextSize = 11
tBadge.TextColor3 = T.sb
tBadge.TextXAlignment = Enum.TextXAlignment.Right
tBadge.ZIndex = 8
tBadge.Parent = tb
themeBtns[tKey] = {btn = tb, st = tSt, lbl = tLbl, badge = tBadge}
tb.MouseButton1Click:Connect(function()
applyTheme(tKey, true)
stL.Text = "status: theme -> " .. th.name
end)
end
local function copyDiscordLink()
if setclipboard then
pcall(setclipboard, DISCORD_URL)
elseif toclipboard then
pcall(toclipboard, DISCORD_URL)
end
stL.Text = "status: ссылка скопирована! (Ctrl+V)"
dcCopyBtn.Text = "Ссылка скопирована!"
task.delay(1.5, function()
if dcCopyBtn and dcCopyBtn.Parent then
dcCopyBtn.Text = "Скопировать ссылку на Discord"
end
end)
end
local function switchTab(tabName)
activeTab = tabName
local isFarm = (tabName == "farm")
local isDc = (tabName == "discord")
local isSet = (tabName == "settings")
box.Visible = isFarm and (mode ~= "collapsed")
dcPage.Visible = isDc and (mode ~= "collapsed")
setPage.Visible = isSet and (mode ~= "collapsed")
local indY = isFarm and 61 or (isDc and 107 or 153)
TweenService:Create(tabIndicator, TweenInfo.new(0.24, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
Position = UDim2.new(0, 2, 0, indY)
}):Play()
tabFarmBtn.BackgroundColor3 = isFarm and T.cdOn or T.cd
tabFarmSt.Color = isFarm and T.rd or T.br
for _, p in ipairs(farmParts) do
p.BackgroundColor3 = isFarm and T.glow or T.tx
end
tabDcBtn.BackgroundColor3 = isDc and T.cdOn or T.cd
tabDcSt.Color = isDc and T.rd or T.br
for _, p in ipairs(dcSmallParts) do
p.BackgroundColor3 = isDc and T.glow or T.tx
end
for _, e in ipairs(dcSmallEyes) do
e.BackgroundColor3 = T.sd
end
tabSetBtn.BackgroundColor3 = isSet and T.cdOn or T.cd
tabSetSt.Color = isSet and T.rd or T.br
for _, p in ipairs(setParts) do
p.BackgroundColor3 = isSet and T.glow or T.tx
end
setHole.BackgroundColor3 = T.sd
end
tabFarmBtn.MouseButton1Click:Connect(function()
switchTab("farm")
end)
tabDcBtn.MouseButton1Click:Connect(function()
switchTab("discord")
end)
tabSetBtn.MouseButton1Click:Connect(function()
switchTab("settings")
end)
dcCopyBtn.MouseButton1Click:Connect(function()
copyDiscordLink()
end)
playSplash("Вас приветствует shine!", function()
if s and s.Parent then
f.Visible = true
switchTab("farm")
end
end)
local on = {
ham = false,
qte = false,
spd = false,
afk = true
}
local tr = false
local hd = false
local function setH(v)
if hd == v then
return
end
hd = v
local c = workspace.CurrentCamera
local cx = c and c.ViewportSize.X / 2 or 500
local cy = c and c.ViewportSize.Y / 2 or 500
pcall(function()
VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, v, game, 1)
VirtualInputManager:SendKeyEvent(v, Enum.KeyCode.Space, false, game)
end)
if v then
if mouse1press then
pcall(mouse1press)
end
else
if mouse1release then
pcall(mouse1release)
end
end
end
local function punch()
local c = workspace.CurrentCamera
local cx = c and c.ViewportSize.X / 2 or 500
local cy = c and c.ViewportSize.Y / 2 or 500
pcall(function()
VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, true, game, 1)
end)
if mouse1press then
pcall(mouse1press)
end
local ch = lp.Character
local tool = ch and ch:FindFirstChildOfClass("Tool")
if tool then
pcall(function()
tool:Activate()
end)
end
task.wait(0.08)
pcall(function()
VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, false, game, 1)
end)
if mouse1release then
pcall(mouse1release)
end
end
local function applyWin(m)
mode = m
local visW = (m ~= "collapsed")
box.Visible = visW and (activeTab == "farm")
dcPage.Visible = visW and (activeTab == "discord")
setPage.Visible = visW and (activeTab == "settings")
stL.Visible = visW
userTag.Visible = visW
dot.Visible = visW
tabFarmBtn.Visible = visW
tabDcBtn.Visible = visW
tabSetBtn.Visible = visW
tabIndicator.Visible = visW
topLine.Visible = visW
colBtn.Text = visW and "-" or "+"
if m == "collapsed" then
TweenService:Create(f, TweenInfo.new(0.22), {
Size = UDim2.new(f.Size.X.Scale, f.Size.X.Offset, 0, 40)
}):Play()
elseif m == "full" then
prevMode = "full"
TweenService:Create(f, TweenInfo.new(0.25), {
Size = fullSz,
Position = fullPos
}):Play()
else
prevMode = "mini"
TweenService:Create(f, TweenInfo.new(0.25), {
Size = miniSz,
Position = miniPos
}):Play()
end
end
colBtn.MouseButton1Click:Connect(function()
if mode == "collapsed" then
applyWin(prevMode)
else
applyWin("collapsed")
end
end)
szBtn.MouseButton1Click:Connect(function()
if mode == "full" then
applyWin("mini")
else
applyWin("full")
end
end)
xb.MouseButton1Click:Connect(function()
for k in pairs(on) do
on[k] = false
end
tr = false
setH(false)
if musicSound then
musicSound:Stop()
musicSound:Destroy()
end
local hum = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
if hum then
hum.WalkSpeed = 16
end
f.Visible = false
playSplash("Был рад встрече)", function()
if s then
s:Destroy()
end
end)
end)
UserInputService.InputBegan:Connect(function(i, gp)
if not gp and (i.KeyCode == Enum.KeyCode.LeftAlt or i.KeyCode == Enum.KeyCode.RightAlt) and s.Parent then
f.Visible = not f.Visible
end
end)
local toggleTweenInfo = TweenInfo.new(0.24, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
local function addT(nm, ds, k)
local r = Instance.new("TextButton")
r.Size = UDim2.new(1, 0, 0, 54)
r.BackgroundColor3 = on[k] and T.cdOn or T.cd
r.BackgroundTransparency = 0.08
r.Text = ""
r.AutoButtonColor = false
r.ZIndex = 7
r.Parent = box
Instance.new("UICorner", r).CornerRadius = UDim.new(0, 10)
local rs = Instance.new("UIStroke")
rs.Color = on[k] and T.glow or T.br
rs.Transparency = on[k] and 0.12 or 0.4
rs.Thickness = 1.1
rs.Parent = r
local l1 = Instance.new("TextLabel")
l1.Size = UDim2.new(1, -58, 0, 22)
l1.Position = UDim2.new(0, 12, 0, 5)
l1.BackgroundTransparency = 1
l1.Text = nm
l1.TextSize = 20
l1.TextColor3 = T.tx
l1.TextXAlignment = Enum.TextXAlignment.Left
l1.ZIndex = 8
l1.Parent = r
applyHandwrittenFont(l1, true)
local l2 = Instance.new("TextLabel")
l2.Size = UDim2.new(1, -58, 0, 18)
l2.Position = UDim2.new(0, 12, 0, 28)
l2.BackgroundTransparency = 1
l2.Text = ds
l2.TextSize = 15
l2.TextColor3 = T.sb
l2.TextXAlignment = Enum.TextXAlignment.Left
l2.ZIndex = 8
l2.Parent = r
applyHandwrittenFont(l2, false)
local pl = Instance.new("Frame")
pl.Size = UDim2.new(0, 40, 0, 20)
pl.Position = UDim2.new(1, -50, 0.5, -10)
pl.BackgroundColor3 = on[k] and T.rd or T.sd
pl.ZIndex = 8
pl.Parent = r
Instance.new("UICorner", pl).CornerRadius = UDim.new(1, 0)
local dt = Instance.new("Frame")
dt.Size = UDim2.new(0, 15, 0, 15)
dt.Position = on[k] and UDim2.new(1, -17.5, 0.5, -7.5) or UDim2.new(0, 2.5, 0.5, -7.5)
dt.BackgroundColor3 = Color3.new(1, 1, 1)
dt.ZIndex = 9
dt.Parent = pl
Instance.new("UICorner", dt).CornerRadius = UDim.new(1, 0)
table.insert(toggleCards, {
r = r,
rs = rs,
l1 = l1,
l2 = l2,
pl = pl,
getState = function()
return on[k]
end
})
r.MouseEnter:Connect(function()
if not on[k] then
TweenService:Create(r, TweenInfo.new(0.15), {BackgroundColor3 = T.cdHv}):Play()
end
end)
r.MouseLeave:Connect(function()
if not on[k] then
TweenService:Create(r, TweenInfo.new(0.15), {BackgroundColor3 = T.cd}):Play()
end
end)
r.MouseButton1Click:Connect(function()
on[k] = not on[k]
local v = on[k]
if not v and k == "ham" then
tr = false
setH(false)
stL.Text = "status: stopped"
elseif not v and k == "spd" then
local hum = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
if hum then
hum.WalkSpeed = 16
end
elseif v and k == "qte" and not on.ham then
stL.Text = "status: qte active"
end
TweenService:Create(dt, toggleTweenInfo, {
Position = v and UDim2.new(1, -17.5, 0.5, -7.5) or UDim2.new(0, 2.5, 0.5, -7.5)
}):Play()
TweenService:Create(pl, toggleTweenInfo, {
BackgroundColor3 = v and T.rd or T.sd
}):Play()
TweenService:Create(r, toggleTweenInfo, {
BackgroundColor3 = v and T.cdOn or T.cd
}):Play()
TweenService:Create(rs, toggleTweenInfo, {
Color = v and T.glow or T.br,
Transparency = v and 0.12 or 0.4
}):Play()
end)
end
addT("Auto Hammer Cycle", "5 ударов -> удержание шара -> КД 5с", "ham")
addT("Auto Yellow QTE", "Попадание в жёлтую зону тренажёров", "qte")
addT("Speed Boost", "Быстрый бег между тренажёрами (38)", "spd")
addT("Anti-AFK", "Защита от кика за бездействие", "afk")
applyTheme("crimson", true)
switchTab("farm")
lp.Idled:Connect(function()
if on.afk then
VirtualUser:CaptureController()
VirtualUser:ClickButton2(Vector2.new())
end
end)
local function vis(o)
local c = o
while c and c ~= playerGui do
if c:IsA("GuiObject") and not c.Visible then
return false
end
if c:IsA("ScreenGui") and not c.Enabled then
return false
end
c = c.Parent
end
return true
end
local function getEx()
local cam = workspace.CurrentCamera
local mY = (cam and cam.ViewportSize.Y or 800) * 0.5
local ex, bX, pL, pW = false, nil, nil, nil
local bw, pw = 0, 9999
for _, u in ipairs(playerGui:GetChildren()) do
if u:IsA("ScreenGui") and u.Enabled and u.Name ~= "ShineGlass" and u.Name ~= "ShineSplash" then
for _, o in ipairs(u:GetDescendants()) do
if o:IsA("TextLabel") and o.TextTransparency < 0.9 and o.AbsoluteSize.Y > 0 and vis(o) then
local tx = o.Text:lower()
if tx:find("exhaust") or tx:find("истощени") or tx:find("преодолеть") then
ex = true
break
end
end
end
if ex then
for _, o in ipairs(u:GetDescendants()) do
if o:IsA("GuiObject") and o.AbsoluteSize.X > 0 and o.AbsoluteSize.Y > 0 and vis(o) then
local w, h = o.AbsoluteSize.X, o.AbsoluteSize.Y
local cy = o.AbsolutePosition.Y + h / 2
if math.abs(cy - mY) < 120 then
if math.abs(w - h) <= 10 and w >= 18 and w <= 55 then
local isVis = (o.BackgroundTransparency < 0.95) or ((o:IsA("ImageLabel") or o:IsA("ImageButton")) and o.ImageTransparency < 0.95)
if isVis and w > bw then
bw = w
bX = o.AbsolutePosition.X + w / 2
end
elseif w >= 45 and w <= 260 and h >= 22 and h <= 58 and o.BackgroundTransparency < 0.85 then
if w < pw then
pw = w
pL = o.AbsolutePosition.X
pW = w
end
end
end
end
end
return true, bX, pL, pW
end
end
end
return false, nil, nil, nil
end
local lC = nil
local cn
cn = RunService.RenderStepped:Connect(function(dt)
if not s or not s.Parent then
cn:Disconnect()
return
end
borderGrad.Rotation = (borderGrad.Rotation + dt * 45) % 360
dot.BackgroundTransparency = 0.2 + math.abs(math.sin(tick() * 2.5)) * 0.55
local char = lp.Character
local hum = char and char:FindFirstChildOfClass("Humanoid")
if on.spd and hum and hum.Health > 0 then
if hum.WalkSpeed < 38 then
hum.WalkSpeed = 38
end
end
if on.ham and tr then
local ex, bX, pL, pW = getEx()
if ex and bX and pL and pW then
local pR = pL + pW
local pC = pL + pW * 0.5
local q = pW * 0.25
local vel = (lC and dt > 0) and (pC - lC) / dt or 0
lC = pC
setH(bX > pR - q or (bX >= pL + q and pC + vel * 0.06 < bX))
else
lC = nil
setH(ex)
end
return
end
lC = nil
if not on.qte then
return
end
for _, u in ipairs(playerGui:GetChildren()) do
if u:IsA("ScreenGui") and u.Enabled and u.Name ~= "ShineGlass" and u.Name ~= "ShineSplash" then
local yz, sl = {}, {}
for _, o in ipairs(u:GetDescendants()) do
if o:IsA("GuiObject") and o.AbsoluteSize.X > 0 and o.AbsoluteSize.Y > 0 and vis(o) then
local c = o.BackgroundColor3
if (o:IsA("ImageLabel") or o:IsA("ImageButton")) and o.BackgroundTransparency > 0.9 then
c = o.ImageColor3
end
local r, gr, b = c.R * 255, c.G * 255, c.B * 255
if r > 190 and gr > 120 and gr < 225 and b < 90 and o.AbsoluteSize.Y >= 20 and o.AbsoluteSize.X >= 10 then
table.insert(yz, o)
elseif r > 235 and gr > 235 and b > 235 and o.AbsoluteSize.X <= 18 and o.AbsoluteSize.Y >= 25 then
table.insert(sl, o)
end
end
end
for _, l in ipairs(sl) do
local cx = l.AbsolutePosition.X + l.AbsoluteSize.X / 2
local cy = l.AbsolutePosition.Y + l.AbsoluteSize.Y / 2
for _, z in ipairs(yz) do
if math.abs(cy - (z.AbsolutePosition.Y + z.AbsoluteSize.Y / 2)) < 35 and cx >= z.AbsolutePosition.X and cx <= z.AbsolutePosition.X + z.AbsoluteSize.X then
punch()
return
end
end
end
end
end
end)
task.spawn(function()
while s and s.Parent do
if on.ham then
tr = false
setH(false)
task.wait(0.25)
for i = 1, 5 do
if not on.ham or not s.Parent then
break
end
stL.Text = "status: hit " .. i .. "/5"
punch()
if i < 5 then
task.wait(0.62)
end
end
task.wait(0.18)
if on.ham and s.Parent then
stL.Text = "status: start test..."
punch()
end
tr = true
local t0 = tick()
local sn = false
while on.ham and s.Parent and tick() - t0 < 8 do
stL.Text = "status: tracking orb..."
if getEx() then
sn = true
elseif sn and tick() - t0 > 0.8 then
break
end
task.wait(0.03)
end
tr = false
setH(false)
local t1 = tick()
while on.ham and s.Parent and tick() - t1 < 5 do
local rem = math.ceil(5 - (tick() - t1))
stL.Text = "status: cd " .. rem .. "s"
task.wait(0.1)
end
else
tr = false
setH(false)
task.wait(0.2)
end
end
end)
