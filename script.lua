local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local VirtualUser = game:GetService("VirtualUser")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local lp = Players.LocalPlayer
local playerGui = lp:WaitForChild("PlayerGui")
local uiParent = (gethui and gethui()) or playerGui

for _, name in ipairs({"ShineGlass", "ShineSplash"}) do
	if uiParent:FindFirstChild(name) then
		uiParent[name]:Destroy()
	end
end

local DISCORD_URL = "https://discord.gg"

local THEMES = {
	crimson = {
		name = "Shadow Fiend (Crimson)",
		bg = Color3.fromRGB(11, 5, 7),
		sd = Color3.fromRGB(7, 3, 5),
		cd = Color3.fromRGB(22, 10, 14),
		cdHv = Color3.fromRGB(32, 14, 19),
		cdOn = Color3.fromRGB(46, 14, 20),
		br = Color3.fromRGB(165, 22, 30),
		rd = Color3.fromRGB(235, 28, 38),
		glow = Color3.fromRGB(255, 75, 85),
		tx = Color3.fromRGB(255, 244, 246),
		sb = Color3.fromRGB(205, 150, 160),
		g1 = Color3.fromRGB(48, 8, 14),
		g2 = Color3.fromRGB(26, 5, 9),
		snow = false,
		sf = true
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
		sf = false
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
		sf = false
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
		sf = false
	}
}

local curThemeKey = "crimson"
local T = THEMES[curThemeKey]

local function mk(cls, props, parent)
	local inst = Instance.new(cls)
	for k, v in pairs(props) do
		inst[k] = v
	end
	if parent then
		inst.Parent = parent
	end
	return inst
end

local function applyFont(label, isBold)
	label.Font = Enum.Font.GothamMedium
	pcall(function()
		label.FontFace = Font.new(
			"rbxasset://fonts/families/Caveat.json",
			isBold and Enum.FontWeight.Bold or Enum.FontWeight.SemiBold,
			Enum.FontStyle.Normal
		)
	end)
end

local function playSplash(mainText, onDone)
	local spGui = mk("ScreenGui", {Name = "ShineSplash", IgnoreGuiInset = true, DisplayOrder = 999}, uiParent)
	local overlay = mk("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.fromRGB(5, 1, 2), BackgroundTransparency = 1}, spGui)
	local mainLabel = mk("TextLabel", {
		Size = UDim2.new(0.94, 0, 0, 110),
		Position = UDim2.new(0.03, 0, 0.5, -55),
		BackgroundTransparency = 1,
		Text = mainText,
		TextSize = 72,
		TextColor3 = Color3.fromRGB(245, 45, 55),
		MaxVisibleGraphemes = 0,
		ZIndex = 10
	}, overlay)
	applyFont(mainLabel, true)
	mk("UIStroke", {Color = Color3.fromRGB(140, 15, 20), Thickness = 2}, mainLabel)

	task.spawn(function()
		TweenService:Create(overlay, TweenInfo.new(0.28), {BackgroundTransparency = 0.12}):Play()
		local total = utf8.len(mainText) or #mainText
		for i = 1, total do
			mainLabel.MaxVisibleGraphemes = i
			task.wait(0.038)
		end
		mainLabel.MaxVisibleGraphemes = -1
		task.wait(0.85)
		TweenService:Create(overlay, TweenInfo.new(0.32), {BackgroundTransparency = 1}):Play()
		TweenService:Create(mainLabel, TweenInfo.new(0.28), {TextTransparency = 1}):Play()
		task.wait(0.35)
		if spGui then spGui:Destroy() end
		if onDone then onDone() end
	end)
end

local s = mk("ScreenGui", {Name = "ShineGlass", ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling}, uiParent)

local fullSz, fullPos = UDim2.new(0.84, 0, 0.80, 0), UDim2.new(0.08, 0, 0.10, 0)
local miniSz, miniPos = UDim2.new(0, 425, 0, 345), UDim2.new(0.06, 0, 0.22, 0)
local mode, prevMode, activeTab = "mini", "mini", "farm"

-- Корневой контейнер с отступом под голову и крылья Shadow Fiend
local root = mk("Frame", {
	Size = miniSz,
	Position = miniPos,
	BackgroundTransparency = 1,
	Active = true,
	Draggable = true,
	Visible = false,
	ZIndex = 1
}, s)

-- === ДЕКОР SHADOW FIEND (ГОЛОВА СВЕРХУ + КРЫЛЬЯ ПО КРАЯМ) ===
local sfLayer = mk("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, ZIndex = 2}, root)
local sfWings = {}

-- Голова СФа сверху по центру
local sfHead = mk("Frame", {
	Size = UDim2.new(0, 68, 0, 56),
	Position = UDim2.new(0.5, -34, 0, -44),
	BackgroundColor3 = Color3.fromRGB(12, 5, 7),
	BorderSizePixel = 0,
	ZIndex = 3
}, sfLayer)
mk("UICorner", {CornerRadius = UDim.new(0, 18)}, sfHead)
mk("UIStroke", {Color = Color3.fromRGB(220, 28, 38), Thickness = 1.6}, sfHead)

-- Демонические рога СФа (левый и правый, ярусами)
for side = -1, 1, 2 do
	local hornBase = mk("Frame", {
		Size = UDim2.new(0, 14, 0, 34),
		Position = UDim2.new(0.5, side == -1 and -34 or 20, 0, -18),
		Rotation = side * -26,
		BackgroundColor3 = Color3.fromRGB(16, 6, 9),
		BorderSizePixel = 0,
		ZIndex = 2
	}, sfHead)
	mk("UICorner", {CornerRadius = UDim.new(1, 0)}, hornBase)
	mk("UIStroke", {Color = Color3.fromRGB(235, 34, 44), Thickness = 1.3}, hornBase)

	local hornTip = mk("Frame", {
		Size = UDim2.new(0, 9, 0, 28),
		Position = UDim2.new(0.5, side == -1 and -42 or 33, 0, -34),
		Rotation = side * 14,
		BackgroundColor3 = Color3.fromRGB(210, 24, 34),
		BorderSizePixel = 0,
		ZIndex = 2
	}, sfHead)
	mk("UICorner", {CornerRadius = UDim.new(1, 0)}, hornTip)

	-- Горящие узкие глаза СФа
	local eye = mk("Frame", {
		Size = UDim2.new(0, 16, 0, 5),
		Position = UDim2.new(0.5, side == -1 and -22 or 6, 0, 22),
		Rotation = side * 18,
		BackgroundColor3 = Color3.fromRGB(255, 65, 75),
		BorderSizePixel = 0,
		ZIndex = 5
	}, sfHead)
	mk("UICorner", {CornerRadius = UDim.new(1, 0)}, eye)

	-- Крылья по бокам / углам окна (3 пера с каждой стороны)
	local wingHolder = mk("Frame", {
		Size = UDim2.new(0, 75, 0, 220),
		Position = UDim2.new(side == -1 and 0 or 1, side == -1 and -56 or -19, 0.14, 0),
		BackgroundTransparency = 1,
		ZIndex = 2
	}, sfLayer)
	table.insert(sfWings, {holder = wingHolder, side = side})

	for w = 1, 3 do
		local feather = mk("Frame", {
			Size = UDim2.new(0, 66 - w * 8, 0, 20),
			Position = UDim2.new(side == -1 and 0.15 or 0.05, 0, 0, (w - 1) * 44 + 10),
			Rotation = side * (-24 + w * 11),
			BackgroundColor3 = Color3.fromRGB(15, 6, 9),
			BorderSizePixel = 0,
			ZIndex = 2
		}, wingHolder)
		mk("UICorner", {CornerRadius = UDim.new(0, 8)}, feather)
		mk("UIStroke", {Color = Color3.fromRGB(225, 28, 38), Thickness = 1.4}, feather)

		local vein = mk("Frame", {
			Size = UDim2.new(0.75, 0, 0, 3),
			Position = UDim2.new(0.12, 0, 0.5, -1.5),
			BackgroundColor3 = Color3.fromRGB(255, 60, 70),
			BorderSizePixel = 0,
			ZIndex = 3
		}, feather)
		mk("UICorner", {CornerRadius = UDim.new(1, 0)}, vein)
	end
end

-- Пылающая пасть СФа
local sfMouth = mk("Frame", {
	Size = UDim2.new(0, 24, 0, 7),
	Position = UDim2.new(0.5, -12, 0, 36),
	BackgroundColor3 = Color3.fromRGB(245, 45, 55),
	BorderSizePixel = 0,
	ZIndex = 5
}, sfHead)
mk("UICorner", {CornerRadius = UDim.new(1, 0)}, sfMouth)

-- === ОСНОВНОЕ ОКНО ===
local f = mk("Frame", {
	Size = UDim2.new(1, 0, 1, 0),
	BackgroundColor3 = T.bg,
	BackgroundTransparency = 0.08,
	ClipsDescendants = true,
	ZIndex = 4
}, root)
mk("UICorner", {CornerRadius = UDim.new(0, 14)}, f)

local fGrad = mk("UIGradient", {
	Rotation = 135,
	Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, T.g1),
		ColorSequenceKeypoint.new(0.5, T.bg),
		ColorSequenceKeypoint.new(1, T.g2)
	})
}, f)

local fSt = mk("UIStroke", {Color = Color3.new(1, 1, 1), Transparency = 0.1, Thickness = 1.6}, f)
local borderGrad = mk("UIGradient", {
	Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, T.glow),
		ColorSequenceKeypoint.new(0.35, T.rd),
		ColorSequenceKeypoint.new(0.7, T.bg),
		ColorSequenceKeypoint.new(1, T.glow)
	})
}, fSt)

local snowDecor = mk("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Visible = false, ZIndex = 5}, f)
mk("Frame", {Size = UDim2.new(1, 0, 0, 5), BackgroundColor3 = Color3.fromRGB(235, 248, 255), BackgroundTransparency = 0.15, BorderSizePixel = 0, ZIndex = 5}, snowDecor)

local particleLayer = mk("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, ClipsDescendants = true, ZIndex = 5}, f)
task.spawn(function()
	while s and s.Parent do
		if root.Visible and mode ~= "collapsed" then
			local pt = mk("TextLabel", {
				Size = UDim2.new(0, 14, 0, 14),
				Position = UDim2.new(math.random(14, 96) / 100, 0, T.snow and -0.05 or 1.02, 0),
				BackgroundTransparency = 1,
				Text = T.snow and "*" or "•",
				Font = Enum.Font.GothamBold,
				TextSize = T.snow and 16 or 12,
				TextColor3 = T.snow and Color3.fromRGB(235, 248, 255) or T.glow,
				TextTransparency = 0.25,
				ZIndex = 5
			}, particleLayer)
			local dur = math.random(25, 40) / 10
			TweenService:Create(pt, TweenInfo.new(dur), {
				Position = UDim2.new(pt.Position.X.Scale + math.random(-6, 6) / 100, 0, T.snow and 1.05 or -0.05, 0),
				TextTransparency = 1
			}):Play()
task.delay(dur, function() if pt then pt:Destroy() end end)
end
task.wait(0.22)
end
end)
local topLine = mk("Frame", {Size = UDim2.new(1, -58, 0, 1), Position = UDim2.new(0, 58, 0, 40), BackgroundColor3 = T.rd, BackgroundTransparency = 0.45, BorderSizePixel = 0, ZIndex = 6}, f)
local sd = mk("Frame", {Size = UDim2.new(0, 58, 1, 0), BackgroundColor3 = T.sd, BackgroundTransparency = 0.05, BorderSizePixel = 0, ZIndex = 6}, f)
local sdLine = mk("Frame", {Size = UDim2.new(0, 1, 1, 0), Position = UDim2.new(1, -1, 0, 0), BackgroundColor3 = T.rd, BackgroundTransparency = 0.55, BorderSizePixel = 0, ZIndex = 7}, sd)
local lgBox = mk("Frame", {Size = UDim2.new(0, 38, 0, 34), Position = UDim2.new(0.5, -19, 0, 6), BackgroundColor3 = T.cdOn, ZIndex = 7}, sd)
mk("UICorner", {CornerRadius = UDim.new(0, 9)}, lgBox)
local lgSt = mk("UIStroke", {Color = T.rd, Transparency = 0.25}, lgBox)
local lg = mk("TextLabel", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = "S", TextSize = 28, TextColor3 = T.glow, ZIndex = 8}, lgBox)
applyFont(lg, true)
local tabIndicator = mk("Frame", {Size = UDim2.new(0, 3, 0, 24), Position = UDim2.new(0, 2, 0, 61), BackgroundColor3 = T.glow, BorderSizePixel = 0, ZIndex = 8}, sd)
mk("UICorner", {CornerRadius = UDim.new(1, 0)}, tabIndicator)
local tabBtns = {}
local function makeSideTab(labelTxt, yPos, id)
local btn = mk("TextButton", {
Size = UDim2.new(0, 38, 0, 38),
Position = UDim2.new(0.5, -19, 0, yPos),
BackgroundColor3 = T.cd,
Text = labelTxt,
Font = Enum.Font.GothamBold,
TextSize = 12,
TextColor3 = T.tx,
AutoButtonColor = false,
ZIndex = 7
}, sd)
mk("UICorner", {CornerRadius = UDim.new(0, 9)}, btn)
local st = mk("UIStroke", {Color = T.br, Transparency = 0.35}, btn)
tabBtns[id] = {btn = btn, st = st}
return btn
end
local tabFarmBtn = makeSideTab("FM", 54, "farm")
local tabDcBtn = makeSideTab("DC", 100, "discord")
local tabSetBtn = makeSideTab("ST", 146, "settings")
local dot = mk("Frame", {Size = UDim2.new(0, 10, 0, 10), Position = UDim2.new(0.5, -5, 1, -18), BackgroundColor3 = T.glow, ZIndex = 8}, sd)
mk("UICorner", {CornerRadius = UDim.new(1, 0)}, dot)
local tl = mk("TextLabel", {Size = UDim2.new(0, 110, 0, 40), Position = UDim2.new(0, 70, 0, 0), BackgroundTransparency = 1, Text = "shine", TextSize = 23, TextColor3 = T.tx, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 7}, f)
applyFont(tl, true)
local badgeFrame = mk("Frame", {Size = UDim2.new(0, 128, 0, 20), Position = UDim2.new(0, 124, 0, 10), BackgroundColor3 = T.cdOn, ZIndex = 7}, f)
mk("UICorner", {CornerRadius = UDim.new(0, 6)}, badgeFrame)
local badgeSt = mk("UIStroke", {Color = T.rd, Transparency = 0.25}, badgeFrame)
local badgeTxt = mk("TextLabel", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = "MOG : ASCENSION", Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = T.glow, ZIndex = 8}, badgeFrame)
local topBtns = {}
local function mkTop(txt, xOff, col)
local b = mk("TextButton", {
Size = UDim2.new(0, 24, 0, 24),
Position = UDim2.new(1, xOff, 0, 8),
BackgroundColor3 = T.cd,
Text = txt,
Font = Enum.Font.GothamBold,
TextSize = 12,
TextColor3 = col,
ZIndex = 8
}, f)
mk("UICorner", {CornerRadius = UDim.new(0, 6)}, b)
local bst = mk("UIStroke", {Color = T.br, Transparency = 0.4}, b)
table.insert(topBtns, {btn = b, st = bst})
return b
end
local colBtn = mkTop("-", -88, T.tx)
local szBtn = mkTop("[]", -60, T.tx)
local xb = mkTop("X", -32, T.rd)
-- === ВКЛАДКА 1: ФАРМ ===
local box = mk("ScrollingFrame", {Size = UDim2.new(1, -76, 1, -84), Position = UDim2.new(0, 68, 0, 46), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = T.rd, CanvasSize = UDim2.new(0, 0, 0, 260), ZIndex = 7}, f)
mk("UIPadding", {PaddingRight = UDim.new(0, 6), PaddingTop = UDim.new(0, 2)}, box)
local list = mk("UIListLayout", {Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}, box)
list:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
box.CanvasSize = UDim2.new(0, 0, 0, list.AbsoluteContentSize.Y + 12)
end)
-- === ВКЛАДКА 2: DISCORD ===
local dcPage = mk("Frame", {Size = UDim2.new(1, -80, 1, -84), Position = UDim2.new(0, 68, 0, 46), BackgroundColor3 = T.cd, Visible = false, ZIndex = 7}, f)
mk("UICorner", {CornerRadius = UDim.new(0, 11)}, dcPage)
local dcPageSt = mk("UIStroke", {Color = T.rd, Transparency = 0.2, Thickness = 1.2}, dcPage)
local dcTitle = mk("TextLabel", {Size = UDim2.new(1, -20, 0, 30), Position = UDim2.new(0, 10, 0, 36), BackgroundTransparency = 1, Text = "Shine Community • Discord", TextSize = 25, TextColor3 = T.tx, ZIndex = 8}, dcPage)
applyFont(dcTitle, true)
local dcUrlLabel = mk("TextLabel", {Size = UDim2.new(1, -20, 0, 24), Position = UDim2.new(0, 10, 0, 76), BackgroundTransparency = 1, Text = DISCORD_URL, TextSize = 19, TextColor3 = T.glow, ZIndex = 8}, dcPage)
applyFont(dcUrlLabel, true)
local dcCopyBtn = mk("TextButton", {Size = UDim2.new(0.82, 0, 0, 42), Position = UDim2.new(0.09, 0, 1, -56), BackgroundColor3 = T.rd, Text = "Скопировать ссылку на Discord", TextSize = 21, TextColor3 = Color3.new(1, 1, 1), ZIndex = 9}, dcPage)
applyFont(dcCopyBtn, true)
mk("UICorner", {CornerRadius = UDim.new(0, 9)}, dcCopyBtn)
-- === ВКЛАДКА 3: ТЕМЫ ===
local setPage = mk("ScrollingFrame", {Size = UDim2.new(1, -76, 1, -84), Position = UDim2.new(0, 68, 0, 46), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = T.rd, CanvasSize = UDim2.new(0, 0, 0, 240), Visible = false, ZIndex = 7}, f)
mk("UIPadding", {PaddingRight = UDim.new(0, 6), PaddingTop = UDim.new(0, 2)}, setPage)
local setList = mk("UIListLayout", {Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}, setPage)
setList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
setPage.CanvasSize = UDim2.new(0, 0, 0, setList.AbsoluteContentSize.Y + 12)
end)
local stL = mk("TextLabel", {Size = UDim2.new(1, -180, 0, 26), Position = UDim2.new(0, 70, 1, -28), BackgroundTransparency = 1, Text = "status: ready [Alt]", TextSize = 18, TextColor3 = T.sb, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 7}, f)
applyFont(stL, false)
local userTag = mk("TextLabel", {Size = UDim2.new(0, 105, 0, 26), Position = UDim2.new(1, -115, 1, -28), BackgroundTransparency = 1, Text = "@" .. lp.Name, TextSize = 16, TextColor3 = T.glow, TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 7}, f)
applyFont(userTag, true)
local toggleCards, themeBtns = {}, {}
local function applyTheme(themeKey)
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
sfLayer.Visible = T.sf and (mode ~= "collapsed")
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
dcTitle.TextColor3 = T.tx
dcUrlLabel.TextColor3 = T.glow
dcCopyBtn.BackgroundColor3 = T.rd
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
end
for i, tKey in ipairs({"crimson", "newyear", "violet", "emerald"}) do
local th = THEMES[tKey]
local tb = mk("TextButton", {Size = UDim2.new(1, 0, 0, 48), BackgroundColor3 = T.cd, Text = "", AutoButtonColor = false, LayoutOrder = i, ZIndex = 8}, setPage)
mk("UICorner", {CornerRadius = UDim.new(0, 9)}, tb)
local tSt = mk("UIStroke", {Color = T.br, Transparency = 0.35}, tb)
local pDot = mk("Frame", {Size = UDim2.new(0, 16, 0, 16), Position = UDim2.new(0, 12, 0.5, -8), BackgroundColor3 = th.rd, ZIndex = 9}, tb)
mk("UICorner", {CornerRadius = UDim.new(1, 0)}, pDot)
local tLbl = mk("TextLabel", {Size = UDim2.new(1, -110, 1, 0), Position = UDim2.new(0, 36, 0, 0), BackgroundTransparency = 1, Text = th.name, TextSize = 20, TextColor3 = T.tx, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 9}, tb)
applyFont(tLbl, true)
local tBadge = mk("TextLabel", {Size = UDim2.new(0, 65, 1, 0), Position = UDim2.new(1, -75, 0, 0), BackgroundTransparency = 1, Text = "SELECT", Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = T.sb, TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 9}, tb)
themeBtns[tKey] = {btn = tb, st = tSt, lbl = tLbl, badge = tBadge}
tb.MouseButton1Click:Connect(function()
applyTheme(tKey)
stL.Text = "status: theme -> " .. th.name
end)
end
local function switchTab(tabName)
activeTab = tabName
local isFarm, isDc, isSet = (tabName == "farm"), (tabName == "discord"), (tabName == "settings")
box.Visible = isFarm and (mode ~= "collapsed")
dcPage.Visible = isDc and (mode ~= "collapsed")
setPage.Visible = isSet and (mode ~= "collapsed")
local indY = isFarm and 61 or (isDc and 107 or 153)
TweenService:Create(tabIndicator, TweenInfo.new(0.22), {Position = UDim2.new(0, 2, 0, indY)}):Play()
for id, v in pairs(tabBtns) do
local act = (id == tabName)
v.btn.BackgroundColor3 = act and T.cdOn or T.cd
v.st.Color = act and T.rd or T.br
v.btn.TextColor3 = act and T.glow or T.tx
end
end
tabFarmBtn.MouseButton1Click:Connect(function() switchTab("farm") end)
tabDcBtn.MouseButton1Click:Connect(function() switchTab("discord") end)
tabSetBtn.MouseButton1Click:Connect(function() switchTab("settings") end)
dcCopyBtn.MouseButton1Click:Connect(function()
pcall(setclipboard or toclipboard, DISCORD_URL)
stL.Text = "status: ссылка скопирована!"
dcCopyBtn.Text = "Ссылка скопирована!"
task.delay(1.5, function()
if dcCopyBtn and dcCopyBtn.Parent then
dcCopyBtn.Text = "Скопировать ссылку на Discord"
end
end)
end)
local on = {ham = false, qte = false, spd = false, afk = true}
local tr, hd = false, false
local function setH(v)
if hd == v then return end
hd = v
local c = workspace.CurrentCamera
local cx, cy = c and c.ViewportSize.X / 2 or 500, c and c.ViewportSize.Y / 2 or 500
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
local cx, cy = c and c.ViewportSize.X / 2 or 500, c and c.ViewportSize.Y / 2 or 500
pcall(function() VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, true, game, 1) end)
if mouse1press then pcall(mouse1press) end
local ch = lp.Character
local tool = ch and ch:FindFirstChildOfClass("Tool")
if tool then pcall(function() tool:Activate() end) end
task.wait(0.08)
pcall(function() VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, false, game, 1) end)
if mouse1release then pcall(mouse1release) end
end
local function applyWin(m)
mode = m
local visW = (m ~= "collapsed")
sfLayer.Visible = visW and T.sf
box.Visible = visW and (activeTab == "farm")
dcPage.Visible = visW and (activeTab == "discord")
setPage.Visible = visW and (activeTab == "settings")
stL.Visible, userTag.Visible, dot.Visible = visW, visW, visW
tabFarmBtn.Visible, tabDcBtn.Visible, tabSetBtn.Visible, tabIndicator.Visible, topLine.Visible = visW, visW, visW, visW, visW
colBtn.Text = visW and "-" or "+"
if m == "collapsed" then
TweenService:Create(root, TweenInfo.new(0.22), {Size = UDim2.new(root.Size.X.Scale, root.Size.X.Offset, 0, 40)}):Play()
elseif m == "full" then
prevMode = "full"
TweenService:Create(root, TweenInfo.new(0.25), {Size = fullSz, Position = fullPos}):Play()
else
prevMode = "mini"
TweenService:Create(root, TweenInfo.new(0.25), {Size = miniSz, Position = miniPos}):Play()
end
end
colBtn.MouseButton1Click:Connect(function() applyWin(mode == "collapsed" and prevMode or "collapsed") end)
szBtn.MouseButton1Click:Connect(function() applyWin(mode == "full" and "mini" or "full") end)
xb.MouseButton1Click:Connect(function()
for k in pairs(on) do on[k] = false end
tr = false
setH(false)
local hum = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
if hum then hum.WalkSpeed = 16 end
root.Visible = false
playSplash("Был рад встрече)", function() if s then s:Destroy() end end)
end)
UserInputService.InputBegan:Connect(function(i, gp)
if not gp and (i.KeyCode == Enum.KeyCode.LeftAlt or i.KeyCode == Enum.KeyCode.RightAlt) and s.Parent then
root.Visible = not root.Visible
end
end)
local function addT(nm, ds, k)
local r = mk("TextButton", {Size = UDim2.new(1, 0, 0, 54), BackgroundColor3 = on[k] and T.cdOn or T.cd, Text = "", AutoButtonColor = false, ZIndex = 8}, box)
mk("UICorner", {CornerRadius = UDim.new(0, 10)}, r)
local rs = mk("UIStroke", {Color = on[k] and T.glow or T.br, Transparency = on[k] and 0.12 or 0.4, Thickness = 1.1}, r)
local l1 = mk("TextLabel", {Size = UDim2.new(1, -58, 0, 22), Position = UDim2.new(0, 12, 0, 5), BackgroundTransparency = 1, Text = nm, TextSize = 20, TextColor3 = T.tx, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 9}, r)
applyFont(l1, true)
local l2 = mk("TextLabel", {Size = UDim2.new(1, -58, 0, 18), Position = UDim2.new(0, 12, 0, 28), BackgroundTransparency = 1, Text = ds, TextSize = 15, TextColor3 = T.sb, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 9}, r)
applyFont(l2, false)
local pl = mk("Frame", {Size = UDim2.new(0, 40, 0, 20), Position = UDim2.new(1, -50, 0.5, -10), BackgroundColor3 = on[k] and T.rd or T.sd, ZIndex = 9}, r)
mk("UICorner", {CornerRadius = UDim.new(1, 0)}, pl)
local dt = mk("Frame", {Size = UDim2.new(0, 15, 0, 15), Position = on[k] and UDim2.new(1, -17.5, 0.5, -7.5) or UDim2.new(0, 2.5, 0.5, -7.5), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 10}, pl)
mk("UICorner", {CornerRadius = UDim.new(1, 0)}, dt)
table.insert(toggleCards, {r = r, rs = rs, l1 = l1, l2 = l2, pl = pl, getState = function() return on[k] end})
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
TweenService:Create(dt, TweenInfo.new(0.22), {Position = v and UDim2.new(1, -17.5, 0.5, -7.5) or UDim2.new(0, 2.5, 0.5, -7.5)}):Play()
pl.BackgroundColor3 = v and T.rd or T.sd
r.BackgroundColor3 = v and T.cdOn or T.cd
rs.Color = v and T.glow or T.br
end)
end
addT("Auto Hammer Cycle", "5 ударов -> удержание шара -> КД 5с", "ham")
addT("Auto Yellow QTE", "Попадание в жёлтую зону тренажёров", "qte")
addT("Speed Boost", "Быстрый бег между тренажёрами (38)", "spd")
addT("Anti-AFK", "Защита от кика за бездействие", "afk")
applyTheme("crimson")
switchTab("farm")
playSplash("Вас приветствует shine!", function()
if s and s.Parent then
root.Visible = true
end
end)
lp.Idled:Connect(function()
if on.afk then
VirtualUser:CaptureController()
VirtualUser:ClickButton2(Vector2.new())
end
end)
local function vis(o)
while o and o ~= playerGui do
if (o:IsA("GuiObject") and not o.Visible) or (o:IsA("ScreenGui") and not o.Enabled) then
return false
end
o = o.Parent
end
return true
end
local function getEx()
local mY = (workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize.Y or 800) * 0.5
local ex, bX, pL, pW, bw, pw = false, nil, nil, nil, 0, 9999
for _, u in ipairs(playerGui:GetChildren()) do
if u:IsA("ScreenGui") and u.Enabled and u.Name ~= "ShineGlass" and u.Name ~= "ShineSplash" then
for _, o in ipairs(u:GetDescendants()) do
if o:IsA("TextLabel") and o.TextTransparency < 0.9 and vis(o) then
local tx = o.Text:lower()
if tx:find("exhaust") or tx:find("истощени") or tx:find("преодолеть") then
ex = true
break
end
end
end
if ex then
for _, o in ipairs(u:GetDescendants()) do
if o:IsA("GuiObject") and o.AbsoluteSize.X > 0 and vis(o) and math.abs(o.AbsolutePosition.Y + o.AbsoluteSize.Y / 2 - mY) < 120 then
local w, h = o.AbsoluteSize.X, o.AbsoluteSize.Y
if math.abs(w - h) <= 10 and w >= 18 and w <= 55 and w > bw then
bw, bX = w, o.AbsolutePosition.X + w / 2
elseif w >= 45 and w <= 260 and h >= 22 and h <= 58 and o.BackgroundTransparency < 0.85 and w < pw then
pw, pL, pW = w, o.AbsolutePosition.X, w
end
end
end
return true, bX, pL, pW
end
end
end
return false
end
local lC, cn = nil, nil
cn = RunService.RenderStepped:Connect(function(dt)
if not s or not s.Parent then
cn:Disconnect()
return
end
borderGrad.Rotation = (borderGrad.Rotation + dt * 45) % 360
dot.BackgroundTransparency = 0.2 + math.abs(math.sin(tick() * 2.5)) * 0.55
if T.sf and sfLayer.Visible then
local flap = math.sin(tick() * 3.2) * 5
for _, wObj in ipairs(sfWings) do
wObj.holder.Rotation = wObj.side * flap
end
end
local hum = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
if on.spd and hum and hum.Health > 0 and hum.WalkSpeed < 38 then
hum.WalkSpeed = 38
end
if on.ham and tr then
local ex, bX, pL, pW = getEx()
if ex and bX and pL and pW then
local pC = pL + pW * 0.5
local vel = (lC and dt > 0) and (pC - lC) / dt or 0
lC = pC
setH(bX > pL + pW * 0.75 or (bX >= pL + pW * 0.25 and pC + vel * 0.06 < bX))
else
lC = nil
setH(ex)
end
return
end
lC = nil
if not on.qte then return end
for _, u in ipairs(playerGui:GetChildren()) do
if u:IsA("ScreenGui") and u.Enabled and u.Name ~= "ShineGlass" and u.Name ~= "ShineSplash" then
local yz, sl = {}, {}
for _, o in ipairs(u:GetDescendants()) do
if o:IsA("GuiObject") and o.AbsoluteSize.X > 0 and vis(o) then
local c = ((o:IsA("ImageLabel") or o:IsA("ImageButton")) and o.BackgroundTransparency > 0.9) and o.ImageColor3 or o.BackgroundColor3
local r, g, b = c.R * 255, c.G * 255, c.B * 255
if r > 190 and g > 120 and g < 225 and b < 90 and o.AbsoluteSize.Y >= 20 then
table.insert(yz, o)
elseif r > 235 and g > 235 and b > 235 and o.AbsoluteSize.X <= 18 and o.AbsoluteSize.Y >= 25 then
table.insert(sl, o)
end
end
end
for _, l in ipairs(sl) do
local cx, cy = l.AbsolutePosition.X + l.AbsoluteSize.X / 2, l.AbsolutePosition.Y + l.AbsoluteSize.Y / 2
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
if not on.ham or not s.Parent then break end
stL.Text = "status: hit " .. i .. "/5"
punch()
if i < 5 then task.wait(0.62) end
end
task.wait(0.18)
if on.ham and s.Parent then
stL.Text = "status: start test..."
punch()
end
tr = true
local t0, sn = tick(), false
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
stL.Text = "status: cd " .. math.ceil(5 - (tick() - t1)) .. "s"
task.wait(0.1)
end
else
tr = false
setH(false)
task.wait(0.2)
end
end
end)
