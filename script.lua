local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local VirtualUser = game:GetService("VirtualUser")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local ProximityPromptService = game:GetService("ProximityPromptService")

local lp = Players.LocalPlayer
local playerGui = lp:WaitForChild("PlayerGui")
local uiParent = (gethui and gethui()) or playerGui

if uiParent:FindFirstChild("ShineGlass") then
	uiParent.ShineGlass:Destroy()
end
if uiParent:FindFirstChild("ShineSplash") then
	uiParent.ShineSplash:Destroy()
end

local DISCORD_URL = "https://discord.gg"

local C_BG = Color3.fromRGB(10, 8, 10)
local C_SD = Color3.fromRGB(6, 4, 6)
local C_CD = Color3.fromRGB(20, 12, 14)
local C_CD_ON = Color3.fromRGB(32, 14, 18)
local C_BR = Color3.fromRGB(150, 24, 24)
local C_RD = Color3.fromRGB(225, 30, 30)
local C_TX = Color3.fromRGB(248, 238, 238)
local C_SB = Color3.fromRGB(185, 135, 135)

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

-- Векторная отрисовка логотипа Discord (не зависит от rbxassetid и всегда видна!)
local function createDiscordLogo(parent, scale, mainColor, eyeColor)
	local wrap = Instance.new("Frame")
	wrap.Size = UDim2.new(0, math.floor(24 * scale), 0, math.floor(18 * scale))
	wrap.Position = UDim2.new(0.5, -math.floor(12 * scale), 0.5, -math.floor(9 * scale))
	wrap.BackgroundColor3 = mainColor
	wrap.BorderSizePixel = 0
	wrap.Parent = parent
	Instance.new("UICorner", wrap).CornerRadius = UDim.new(0, math.max(4, math.floor(6 * scale)))

	-- Верхние "ушки" логотипа Discord
	local earL = Instance.new("Frame")
	earL.Size = UDim2.new(0.24, 0, 0.35, 0)
	earL.Position = UDim2.new(0.12, 0, -0.14, 0)
	earL.Rotation = -12
	earL.BackgroundColor3 = mainColor
	earL.BorderSizePixel = 0
	earL.Parent = wrap
	Instance.new("UICorner", earL).CornerRadius = UDim.new(1, 0)

	local earR = Instance.new("Frame")
	earR.Size = UDim2.new(0.24, 0, 0.35, 0)
	earR.Position = UDim2.new(0.64, 0, -0.14, 0)
	earR.Rotation = 12
	earR.BackgroundColor3 = mainColor
	earR.BorderSizePixel = 0
	earR.Parent = wrap
	Instance.new("UICorner", earR).CornerRadius = UDim.new(1, 0)

	-- Нижние выступы контроллера Discord
	local legL = Instance.new("Frame")
	legL.Size = UDim2.new(0.26, 0, 0.36, 0)
	legL.Position = UDim2.new(0.08, 0, 0.78, 0)
	legL.Rotation = 14
	legL.BackgroundColor3 = mainColor
	legL.BorderSizePixel = 0
	legL.Parent = wrap
	Instance.new("UICorner", legL).CornerRadius = UDim.new(1, 0)

	local legR = Instance.new("Frame")
	legR.Size = UDim2.new(0.26, 0, 0.36, 0)
	legR.Position = UDim2.new(0.66, 0, 0.78, 0)
	legR.Rotation = -14
	legR.BackgroundColor3 = mainColor
	legR.BorderSizePixel = 0
	legR.Parent = wrap
	Instance.new("UICorner", legR).CornerRadius = UDim.new(1, 0)

	-- Два глаза Discord
	local eyeL = Instance.new("Frame")
	eyeL.Size = UDim2.new(0.22, 0, 0.32, 0)
	eyeL.Position = UDim2.new(0.22, 0, 0.36, 0)
	eyeL.BackgroundColor3 = eyeColor
	eyeL.BorderSizePixel = 0
	eyeL.ZIndex = wrap.ZIndex + 2
	eyeL.Parent = wrap
	Instance.new("UICorner", eyeL).CornerRadius = UDim.new(1, 0)

	local eyeR = Instance.new("Frame")
	eyeR.Size = UDim2.new(0.22, 0, 0.32, 0)
	eyeR.Position = UDim2.new(0.56, 0, 0.36, 0)
	eyeR.BackgroundColor3 = eyeColor
	eyeR.BorderSizePixel = 0
	eyeR.ZIndex = wrap.ZIndex + 2
	eyeR.Parent = wrap
	Instance.new("UICorner", eyeR).CornerRadius = UDim.new(1, 0)

	return wrap, {wrap, earL, earR, legL, legR}
end

-- Векторная иконка молотка/фарма для первой вкладки
local function createFarmLogo(parent, mainColor)
	local wrap = Instance.new("Frame")
	wrap.Size = UDim2.new(0, 20, 0, 20)
	wrap.Position = UDim2.new(0.5, -10, 0.5, -10)
	wrap.BackgroundTransparency = 1
	wrap.Parent = parent

	local head = Instance.new("Frame")
	head.Size = UDim2.new(0, 14, 0, 7)
	head.Position = UDim2.new(0.5, -7, 0, 2)
	head.Rotation = -35
	head.BackgroundColor3 = mainColor
	head.BorderSizePixel = 0
	head.Parent = wrap
	Instance.new("UICorner", head).CornerRadius = UDim.new(0, 2)

	local handle = Instance.new("Frame")
	handle.Size = UDim2.new(0, 4, 0, 14)
	handle.Position = UDim2.new(0.5, -1, 0, 5)
	handle.Rotation = -35
	handle.BackgroundColor3 = mainColor
	handle.BorderSizePixel = 0
	handle.Parent = wrap
	Instance.new("UICorner", handle).CornerRadius = UDim.new(0, 2)

	return {head, handle}
end

local dirChunks = {
	"Volume in drive C is SHINE_OS [8A4F]",
	"Directory of C:\\Windows\\System32\\shine",
	"04.12.2026 01:02 <DIR> . [0x7FF8A1]",
	"04.12.2026 01:02 <DIR> .. [0x7FF8A2]",
	"04.12.2026 01:02 148,992 shine_core.sys",
	"04.12.2026 01:02 64,512 mog_hook_x64.dll",
	"Directory of C:\\Shine\\MogAscension\\Core",
	"04.12.2026 01:02 32,768 orb_tracker.bin",
	"04.12.2026 01:02 19,456 qte_resolver.dat",
	"04.12.2026 01:02 512,000 glass_render.pak",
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

-- === ОСНОВНОЙ ИНТЕРФЕЙС ===
local s = Instance.new("ScreenGui")
s.Name = "ShineGlass"
s.ResetOnSpawn = false
s.Parent = uiParent

local fullSz = UDim2.new(0.86, 0, 0.82, 0)
local fullPos = UDim2.new(0.07, 0, 0.09, 0)
local miniSz = UDim2.new(0, 405, 0, 345)
local miniPos = UDim2.new(0.04, 0, 0.18, 0)
local mode = "mini"
local prevMode = "mini"
local activeTab = "farm"
local f = Instance.new("Frame")
f.Size = miniSz
f.Position = miniPos
f.BackgroundColor3 = C_BG
f.BackgroundTransparency = 0.24
f.Active = true
f.Draggable = true
f.ClipsDescendants = true
f.Visible = false
f.Parent = s
Instance.new("UICorner", f).CornerRadius = UDim.new(0, 12)
local fGrad = Instance.new("UIGradient")
fGrad.Rotation = 135
fGrad.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, Color3.fromRGB(30, 10, 12)),
ColorSequenceKeypoint.new(0.5, Color3.fromRGB(10, 8, 10)),
ColorSequenceKeypoint.new(1, Color3.fromRGB(24, 8, 10))
})
fGrad.Parent = f
local fSt = Instance.new("UIStroke")
fSt.Color = C_RD
fSt.Transparency = 0.3
fSt.Thickness = 1.4
fSt.Parent = f
-- Левый сайдбар с векторными иконками вкладок
local sd = Instance.new("Frame")
sd.Size = UDim2.new(0, 56, 1, 0)
sd.BackgroundColor3 = C_SD
sd.BackgroundTransparency = 0.18
sd.BorderSizePixel = 0
sd.Parent = f
local lg = Instance.new("TextLabel")
lg.Size = UDim2.new(1, 0, 0, 44)
lg.BackgroundTransparency = 1
lg.Text = "S"
lg.TextSize = 32
lg.TextColor3 = C_RD
lg.Parent = sd
applyHandwrittenFont(lg, true)
local function makeSideTab(yPos)
local btn = Instance.new("TextButton")
btn.Size = UDim2.new(0, 38, 0, 38)
btn.Position = UDim2.new(0.5, -19, 0, yPos)
btn.BackgroundColor3 = C_CD
btn.BackgroundTransparency = 0.25
btn.Text = ""
btn.AutoButtonColor = false
btn.Parent = sd
Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 9)
local st = Instance.new("UIStroke")
st.Color = C_BR
st.Transparency = 0.4
st.Parent = btn
return btn, st
end
local tabFarmBtn, tabFarmSt = makeSideTab(54)
local farmParts = createFarmLogo(tabFarmBtn, C_TX)
local tabDcBtn, tabDcSt = makeSideTab(100)
local _, dcSmallParts = createDiscordLogo(tabDcBtn, 0.9, C_TX, C_SD)
local dot = Instance.new("Frame")
dot.Size = UDim2.new(0, 9, 0, 9)
dot.Position = UDim2.new(0.5, -4.5, 1, -18)
dot.BackgroundColor3 = C_RD
dot.Parent = sd
Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
local tl = Instance.new("TextLabel")
tl.Size = UDim2.new(1, -170, 0, 40)
tl.Position = UDim2.new(0, 70, 0, 0)
tl.BackgroundTransparency = 1
tl.Text = "shine • mog: ascension"
tl.TextSize = 21
tl.TextColor3 = C_TX
tl.TextXAlignment = Enum.TextXAlignment.Left
tl.Parent = f
applyHandwrittenFont(tl, true)
local function mkTop(txt, xOff, col)
local b = Instance.new("TextButton")
b.Size = UDim2.new(0, 24, 0, 24)
b.Position = UDim2.new(1, xOff, 0, 8)
b.BackgroundColor3 = C_CD
b.BackgroundTransparency = 0.25
b.Text = txt
b.Font = Enum.Font.GothamBold
b.TextSize = 12
b.TextColor3 = col
b.Parent = f
Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
return b
end
local colBtn = mkTop("-", -88, C_TX)
local szBtn = mkTop("[]", -60, C_TX)
local xb = mkTop("X", -32, C_RD)
-- Вкладка 1: Фарм-модули
local box = Instance.new("ScrollingFrame")
box.Size = UDim2.new(1, -76, 1, -80)
box.Position = UDim2.new(0, 66, 0, 44)
box.BackgroundTransparency = 1
box.BorderSizePixel = 0
box.ScrollBarThickness = 3
box.ScrollBarImageColor3 = C_RD
box.CanvasSize = UDim2.new(0, 0, 0, 0)
box.AutomaticCanvasSize = Enum.AutomaticSize.Y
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
-- Вкладка 2: Страница Discord-сервера (без упоминания конфигов, с кнопкой копирования)
local dcPage = Instance.new("Frame")
dcPage.Size = UDim2.new(1, -78, 1, -80)
dcPage.Position = UDim2.new(0, 66, 0, 44)
dcPage.BackgroundColor3 = C_CD
dcPage.BackgroundTransparency = 0.25
dcPage.Visible = false
dcPage.Parent = f
Instance.new("UICorner", dcPage).CornerRadius = UDim.new(0, 10)
local dcPageSt = Instance.new("UIStroke")
dcPageSt.Color = C_RD
dcPageSt.Transparency = 0.3
dcPageSt.Parent = dcPage
local dcLogoHolder = Instance.new("Frame")
dcLogoHolder.Size = UDim2.new(0, 64, 0, 50)
dcLogoHolder.Position = UDim2.new(0.5, -32, 0, 22)
dcLogoHolder.BackgroundTransparency = 1
dcLogoHolder.Parent = dcPage
createDiscordLogo(dcLogoHolder, 2.3, C_RD, C_CD)
local dcTitle = Instance.new("TextLabel")
dcTitle.Size = UDim2.new(1, -20, 0, 28)
dcTitle.Position = UDim2.new(0, 10, 0, 82)
dcTitle.BackgroundTransparency = 1
dcTitle.Text = "Shine Community • Discord"
dcTitle.TextSize = 24
dcTitle.TextColor3 = C_TX
dcTitle.Parent = dcPage
applyHandwrittenFont(dcTitle, true)
local dcSub = Instance.new("TextLabel")
dcSub.Size = UDim2.new(1, -24, 0, 44)
dcSub.Position = UDim2.new(0, 12, 0, 112)
dcSub.BackgroundTransparency = 1
dcSub.Text = "Обновления скрипта и поддержка\n" .. DISCORD_URL
dcSub.TextSize = 16
dcSub.TextColor3 = C_SB
dcSub.Parent = dcPage
applyHandwrittenFont(dcSub, false)
local dcCopyBtn = Instance.new("TextButton")
dcCopyBtn.Size = UDim2.new(0.82, 0, 0, 42)
dcCopyBtn.Position = UDim2.new(0.09, 0, 1, -56)
dcCopyBtn.BackgroundColor3 = C_RD
dcCopyBtn.Text = "Скопировать ссылку на Discord"
dcCopyBtn.TextSize = 20
dcCopyBtn.TextColor3 = Color3.new(1, 1, 1)
dcCopyBtn.Parent = dcPage
applyHandwrittenFont(dcCopyBtn, true)
Instance.new("UICorner", dcCopyBtn).CornerRadius = UDim.new(0, 9)
local stL = Instance.new("TextLabel")
stL.Size = UDim2.new(1, -74, 0, 26)
stL.Position = UDim2.new(0, 70, 1, -28)
stL.BackgroundTransparency = 1
stL.Text = "status: ready [RShift]"
stL.TextSize = 18
stL.TextColor3 = C_SB
stL.TextXAlignment = Enum.TextXAlignment.Left
stL.Parent = f
applyHandwrittenFont(stL, false)
local function copyDiscordLink()
if setclipboard then
pcall(setclipboard, DISCORD_URL)
elseif toclipboard then
pcall(toclipboard, DISCORD_URL)
end
stL.Text = "status: ссылка скопирована! (Ctrl+V)"
dcCopyBtn.Text = "Ссылка скопирована!"
TweenService:Create(dcCopyBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(165, 22, 22)}):Play()
task.delay(1.5, function()
if dcCopyBtn and dcCopyBtn.Parent then
dcCopyBtn.Text = "Скопировать ссылку на Discord"
TweenService:Create(dcCopyBtn, TweenInfo.new(0.2), {BackgroundColor3 = C_RD}):Play()
end
end)
end
local function switchTab(tabName)
activeTab = tabName
local isFarm = (tabName == "farm")
box.Visible = isFarm and (mode ~= "collapsed")
dcPage.Visible = (not isFarm) and (mode ~= "collapsed")
TweenService:Create(tabFarmBtn, TweenInfo.new(0.2), {
BackgroundColor3 = isFarm and C_CD_ON or C_CD
}):Play()
TweenService:Create(tabFarmSt, TweenInfo.new(0.2), {
Color = isFarm and C_RD or C_BR,
Transparency = isFarm and 0.1 or 0.45
}):Play()
for _, p in ipairs(farmParts) do
p.BackgroundColor3 = isFarm and C_RD or C_TX
end
TweenService:Create(tabDcBtn, TweenInfo.new(0.2), {
BackgroundColor3 = (not isFarm) and C_CD_ON or C_CD
}):Play()
TweenService:Create(tabDcSt, TweenInfo.new(0.2), {
Color = (not isFarm) and C_RD or C_BR,
Transparency = (not isFarm) and 0.1 or 0.45
}):Play()
for _, p in ipairs(dcSmallParts) do
p.BackgroundColor3 = (not isFarm) and C_RD or C_TX
end
end
tabFarmBtn.MouseButton1Click:Connect(function()
switchTab("farm")
end)
tabDcBtn.MouseButton1Click:Connect(function()
switchTab("discord")
end)
dcCopyBtn.MouseButton1Click:Connect(function()
copyDiscordLink()
end)
switchTab("farm")
playSplash("Вас приветствует shine!", function()
if s and s.Parent then
f.Visible = true
end
end)
-- === СОСТОЯНИЯ МОДУЛЕЙ ===
local on = {
ham = false,
qte = false,
mash = false,
equip = true,
boost = false,
spd = false,
inst = false,
afk = true
}
local tr = false
local hd = false
local function setH(v)
if hd == v then return end
hd = v
local c = workspace.CurrentCamera
local cx = c and c.ViewportSize.X / 2 or 500
local cy = c and c.ViewportSize.Y / 2 or 500
pcall(function()
VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, v, game, 1)
VirtualInputManager:SendKeyEvent(v, Enum.KeyCode.Space, false, game)
end)
if v then
if mouse1press then pcall(mouse1press) end
else
if mouse1release then pcall(mouse1release) end
end
end
local function punch()
local c = workspace.CurrentCamera
local cx = c and c.ViewportSize.X / 2 or 500
local cy = c and c.ViewportSize.Y / 2 or 500
pcall(function()
VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, true, game, 1)
end)
if mouse1press then pcall(mouse1press) end
local ch = lp.Character
local tool = ch and ch:FindFirstChildOfClass("Tool")
if tool then
pcall(function() tool:Activate() end)
end
task.wait(0.08)
pcall(function()
VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, false, game, 1)
end)
if mouse1release then pcall(mouse1release) end
end
local function equipHammer()
local ch = lp.Character
local hum = ch and ch:FindFirstChildOfClass("Humanoid")
local bp = lp:FindFirstChild("Backpack")
if not ch or not hum or not bp then return end
local curTool = ch:FindFirstChildOfClass("Tool")
if curTool and (curTool.Name:lower():find("hammer") or curTool.Name:lower():find("молот") or curTool.Name:lower():find("mallet")) then
return
end
for _, t in ipairs(bp:GetChildren()) do
if t:IsA("Tool") then
local n = t.Name:lower()
if n:find("hammer") or n:find("молот") or n:find("mallet") then
hum:EquipTool(t)
return
end
end
end
end
local function applyWin(m)
mode = m
local visW = (m ~= "collapsed")
box.Visible = visW and (activeTab == "farm")
dcPage.Visible = visW and (activeTab == "discord")
stL.Visible = visW
dot.Visible = visW
tabFarmBtn.Visible = visW
tabDcBtn.Visible = visW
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
if not gp and i.KeyCode == Enum.KeyCode.RightShift and s.Parent then
f.Visible = not f.Visible
end
end)
local toggleTweenInfo = TweenInfo.new(0.24, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
local function addT(nm, ds, k)
local r = Instance.new("TextButton")
r.Size = UDim2.new(1, 0, 0, 52)
r.BackgroundColor3 = on[k] and C_CD_ON or C_CD
r.BackgroundTransparency = 0.25
r.Text = ""
r.AutoButtonColor = false
r.Parent = box
Instance.new("UICorner", r).CornerRadius = UDim.new(0, 9)
local rs = Instance.new("UIStroke")
rs.Color = on[k] and C_RD or C_BR
rs.Transparency = on[k] and 0.15 or 0.45
rs.Parent = r
local l1 = Instance.new("TextLabel")
l1.Size = UDim2.new(1, -58, 0, 22)
l1.Position = UDim2.new(0, 12, 0, 4)
l1.BackgroundTransparency = 1
l1.Text = nm
l1.TextSize = 20
l1.TextColor3 = C_TX
l1.TextXAlignment = Enum.TextXAlignment.Left
l1.Parent = r
applyHandwrittenFont(l1, true)
local l2 = Instance.new("TextLabel")
l2.Size = UDim2.new(1, -58, 0, 18)
l2.Position = UDim2.new(0, 12, 0, 27)
l2.BackgroundTransparency = 1
l2.Text = ds
l2.TextSize = 15
l2.TextColor3 = C_SB
l2.TextXAlignment = Enum.TextXAlignment.Left
l2.Parent = r
applyHandwrittenFont(l2, false)
local pl = Instance.new("Frame")
pl.Size = UDim2.new(0, 38, 0, 20)
pl.Position = UDim2.new(1, -48, 0.5, -10)
pl.BackgroundColor3 = on[k] and C_RD or Color3.fromRGB(40, 22, 25)
pl.Parent = r
Instance.new("UICorner", pl).CornerRadius = UDim.new(1, 0)
local dt = Instance.new("Frame")
dt.Size = UDim2.new(0, 15, 0, 15)
dt.Position = on[k] and UDim2.new(1, -17.5, 0.5, -7.5) or UDim2.new(0, 2.5, 0.5, -7.5)
dt.BackgroundColor3 = Color3.new(1, 1, 1)
dt.Parent = pl
Instance.new("UICorner", dt).CornerRadius = UDim.new(1, 0)
r.MouseButton1Click:Connect(function()
on[k] = not on[k]
local v = on[k]
if not v and k == "ham" then
tr = false
setH(false)
stL.Text = "status: stopped"
elseif not v and k == "spd" then
local hum = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
if hum then hum.WalkSpeed = 16 end
elseif v and k == "qte" and not on.ham then
stL.Text = "status: qte active"
end
TweenService:Create(dt, toggleTweenInfo, {
Position = v and UDim2.new(1, -17.5, 0.5, -7.5) or UDim2.new(0, 2.5, 0.5, -7.5)
}):Play()
TweenService:Create(pl, toggleTweenInfo, {
BackgroundColor3 = v and C_RD or Color3.fromRGB(40, 22, 25)
}):Play()
TweenService:Create(r, toggleTweenInfo, {
BackgroundColor3 = v and C_CD_ON or C_CD
}):Play()
TweenService:Create(rs, toggleTweenInfo, {
Color = v and C_RD or C_BR,
Transparency = v and 0.15 or 0.45
}):Play()
end)
end
addT("Auto Hammer Cycle", "5 ударов -> удержание шара -> КД 5с", "ham")
addT("Auto Yellow QTE", "Попадание в жёлтую зону тренажёров", "qte")
addT("Auto Space Mash", "Авто-прожим Space в кардио и тяге", "mash")
addT("Auto Equip Hammer", "Автоматически брать молоток в руки", "equip")
addT("Auto Consume Boosts", "Авто-использование шейков/еды из сумки", "boost")
addT("Speed Boost", "Быстрый бег между тренажёрами (38)", "spd")
addT("Instant Interact (E)", "Мгновенное взаимодействие без задержки", "inst")
addT("Anti-AFK", "Защита от кика за бездействие", "afk")
-- === ANTI-AFK ===
lp.Idled:Connect(function()
if on.afk then
VirtualUser:CaptureController()
VirtualUser:ClickButton2(Vector2.new())
end
end)
-- === INSTANT PROXIMITY PROMPT ===
ProximityPromptService.PromptButtonHoldBegan:Connect(function(prompt)
if on.inst and s and s.Parent then
pcall(function()
fireproximityprompt(prompt)
end)
end
end)
-- === AUTO CONSUME BOOSTS / SHAKES ===
task.spawn(function()
while s and s.Parent do
if on.boost and not tr then
local ch = lp.Character
local hum = ch and ch:FindFirstChildOfClass("Humanoid")
local bp = lp:FindFirstChild("Backpack")
if ch and hum and bp then
for _, item in ipairs(bp:GetChildren()) do
if item:IsA("Tool") then
local n = item.Name:lower()
local isHammer = n:find("hammer") or n:find("молот") or n:find("mallet") or n:find("fist") or n:find("combat")
if not isHammer and (n:find("shake") or n:find("drink") or n:find("water") or n:find("boost") or n:find("protein") or n:find("bar") or n:find("pill") or n:find("energy") or n:find("food") or n:find("soda")) then
hum:EquipTool(item)
task.wait(0.15)
pcall(function() item:Activate() end)
task.wait(0.35)
if on.equip then
equipHammer()
end
break
end
end
end
end
end
task.wait(12)
end
end)
-- === ПОИСК ЭЛЕМЕНТОВ ИГРЫ ===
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
-- === ПО-КАДРОВЫЙ ЦИКЛ ===
local lC = nil
local lastMash = 0
local cn
cn = RunService.RenderStepped:Connect(function(dt)
if not s or not s.Parent then
cn:Disconnect()
return
end
local char = lp.Character
local hum = char and char:FindFirstChildOfClass("Humanoid")
if on.spd and hum and hum.Health > 0 then
if hum.WalkSpeed < 38 then
hum.WalkSpeed = 38
end
end
if on.mash and not tr and tick() - lastMash > 0.06 then
for _, u in ipairs(playerGui:GetChildren()) do
if u:IsA("ScreenGui") and u.Enabled and u.Name ~= "ShineGlass" and u.Name ~= "ShineSplash" then
for _, o in ipairs(u:GetDescendants()) do
if o:IsA("TextLabel") and o.TextTransparency < 0.85 and o.AbsoluteSize.Y > 0 and vis(o) then
local tx = o.Text:lower()
if (tx:find("space") or tx:find("mash") or tx:find("tap") or tx:find("пробел") or tx:find("жмите")) and not tx:find("exhaust") then
lastMash = tick()
pcall(function()
VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
task.delay(0.02, function()
VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
end)
end)
break
end
end
end
end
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
-- === ОСНОВНОЙ ЦИКЛ МОЛОТКА ===
task.spawn(function()
while s and s.Parent do
if on.ham then
tr = false
setH(false)
if on.equip then
equipHammer()
end
task.wait(0.25)
for i = 1, 5 do
if not on.ham or not s.Parent then break end
if on.equip then
equipHammer()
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
