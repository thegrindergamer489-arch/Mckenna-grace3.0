local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local StatsService = game:GetService("Stats")
local UserInputService = game:GetService("UserInputService")

local lp = Players.LocalPlayer
local pg = lp:WaitForChild("PlayerGui")
if pg:FindFirstChild("BigFrootUI") then pg.BigFrootUI:Destroy() end

local UI = {
	Watermark = true, TopTicker = true, MobileBtn = true, CollapseSidebar = false,
	UiScale = 1.00, FontName = "Roboto", MacroName = "", PlayBy = "Money",
	MacroMap = "None", UseSummerHunt = false, PathPosition = 50, Spacing = 1,
	FarmUnitsFirst = true, AutoUpgrade = true, GriffinForm = "Off",
	MapPath = "None", AutoJoin = false, JoinMode = "Legend Stage",
	JoinWorld = "Planet Greenie", JoinAct = "1", JoinDiff = "Normal",
	Matchmaking = false, AutoJoinChallenge = false, AutoJoinDaily = false,
	SkipModifier = "None", AutoPortal = false, PortalName = "Any",
	PortalTier = "Any", AutoDungeon = false, OpenChests = "Only All Room 20",
	AutoBuff = false, TakeShrines = false, BuyShopItems = false,
	AutoSwordsmith = false, SwordStage = "Best Available", AutoMistyTower = false,
	PrioChallenge = 7, PrioDaily = 6, PrioContracts = 5, PrioPortals = 3,
	PrioDungeon = 3, PrioRaid = 2, PrioStoryInf = 1, AutoVoteStart = false,
	AutoSkipWave = false, AutoNext = false, AutoRetry = false, AutoLeave = false,
	BuffUptime = false, BuffUnit = "Commander", FullBuff100 = false,
	AutoAbility = false, AbilityUnit = "All", CastWhen = "Whenever",
	SnowReaperBlizzard = "Bar Full", MeguminAim = "Enemy Base",
	SellFarmUnits = false, LobbyOnInfWave = false, AutoMahoraga = false,
	MahoragaMode = "Auto", AutoClaimQuests = false, AutoClaimMilestones = false,
	SellSkyPortals = "keep all", AutoBuyMerchant = false, AutoSummon = false,
	SummonCount = "10x", SummonStopAt = "Mythic", AutoReroll = false,
	RerollStopAt = "Mythic", SendOnMatchEnd = false, WebhookUrl = "",
	PingTarget = "@everyone", PingOnDrop = false, Paused = false,
	AutoExecute = false, AutoReconnect = true, AntiAfk = true,
	AutoRedeemCodes = false, UltraFpsBoost = false, BlackScreen = false,
	DeleteMap = false, ConfigName = "", AutoloadMode = "All accounts",
	ToggleKey = "RightShift", WeatherMode = "Off", WeatherArea = "Inside UI",
	ThemePreset = "BigFroot", WallpaperUrl = "image or rbxassetid://...",
	PatternName = "None"
}

local Pal = {
	Bg = Color3.fromRGB(22, 22, 22), Side = Color3.fromRGB(27, 27, 27),
	Card = Color3.fromRGB(32, 32, 32), Row = Color3.fromRGB(38, 38, 38),
	MenuBg = Color3.fromRGB(43, 43, 43), Stroke = Color3.fromRGB(54, 54, 54),
	Accent = Color3.fromRGB(235, 110, 45), Off = Color3.fromRGB(68, 68, 68),
	Knob = Color3.fromRGB(238, 238, 238), Text = Color3.fromRGB(242, 242, 242),
	Sub = Color3.fromRGB(162, 162, 162), Green = Color3.fromRGB(92, 214, 132)
}

local function R2(n) return math.floor((tonumber(n) or 0) * 100 + 0.5) / 100 end
local function C(o, r) Instance.new("UICorner", o).CornerRadius = UDim.new(0, r or 6) end
local function S(o, c) local s = Instance.new("UIStroke", o); s.Color = c or Pal.Stroke; s.Thickness = 1 end

local gui = Instance.new("ScreenGui", pg)
gui.Name = "BigFrootUI"; gui.ResetOnSpawn = false; gui.IgnoreGuiInset = true; gui.DisplayOrder = 999

local blackScreen = Instance.new("Frame", gui)
blackScreen.Size = UDim2.fromScale(1, 1); blackScreen.BackgroundColor3 = Color3.fromRGB(6, 6, 6)
blackScreen.Visible = false; blackScreen.ZIndex = 750

local menuBtn = Instance.new("TextButton", gui)
menuBtn.Size = UDim2.fromOffset(44, 44); menuBtn.Position = UDim2.new(0, 12, 0.58, 0)
menuBtn.BackgroundColor3 = Pal.Side; menuBtn.TextColor3 = Pal.Text
menuBtn.Font = Enum.Font.GothamBold; menuBtn.TextSize = 9.5; menuBtn.Text = "MENU"; menuBtn.ZIndex = 920
C(menuBtn, 22); S(menuBtn, Pal.Accent)

local wm = Instance.new("Frame", gui)
wm.Size = UDim2.fromOffset(214, 22); wm.Position = UDim2.new(0.5, -107, 0, 8)
wm.BackgroundColor3 = Pal.Side; wm.ZIndex = 850; C(wm, 11); S(wm)
local wmLbl = Instance.new("TextLabel", wm)
wmLbl.Size = UDim2.new(1, -12, 1, 0); wmLbl.Position = UDim2.fromOffset(8, 0)
wmLbl.BackgroundTransparency = 1; wmLbl.TextColor3 = Pal.Text
wmLbl.Font = Enum.Font.GothamMedium; wmLbl.TextSize = 9.5; wmLbl.TextXAlignment = Enum.TextXAlignment.Left
wmLbl.Text = "BigFroot  •  38 fps  •  116 ms"; wmLbl.ZIndex = 860

local win = Instance.new("Frame", gui)
win.Size = UDim2.new(0.84, 0, 0.80, 0); win.Position = UDim2.new(0.53, 0, 0.54, 0)
win.AnchorPoint = Vector2.new(0.5, 0.5); win.BackgroundColor3 = Pal.Bg
win.ClipsDescendants = true; win.ZIndex = 600; C(win, 10); S(win)
Instance.new("UISizeConstraint", win).MinSize = Vector2.new(340, 220); win.UISizeConstraint.MaxSize = Vector2.new(840, 460)
local winScale = Instance.new("UIScale", win); winScale.Scale = UI.UiScale
menuBtn.MouseButton1Click:Connect(function() win.Visible = not win.Visible end)

local top = Instance.new("Frame", win)
top.Size = UDim2.new(1, 0, 0, 34); top.BackgroundColor3 = Pal.Side; top.BorderSizePixel = 0; top.ZIndex = 610
local title = Instance.new("TextLabel", top)
title.Size = UDim2.new(0, 72, 1, 0); title.Position = UDim2.fromOffset(10, 0)
title.BackgroundTransparency = 1; title.TextColor3 = Pal.Text; title.Font = Enum.Font.GothamBold
title.TextSize = 13; title.TextXAlignment = Enum.TextXAlignment.Left; title.Text = "BigFroot"; title.ZIndex = 615
local ver = Instance.new("TextLabel", top)
ver.Size = UDim2.fromOffset(38, 18); ver.Position = UDim2.fromOffset(78, 8)
ver.BackgroundColor3 = Pal.Row; ver.TextColor3 = Pal.Sub; ver.Font = Enum.Font.GothamMedium; ver.TextSize = 9
ver.Text = "v1.3.5"; ver.ZIndex = 615; C(ver, 5)
local activeLbl = Instance.new("TextLabel", top)
activeLbl.Size = UDim2.new(1, -254, 1, 0); activeLbl.Position = UDim2.fromOffset(124, 0)
activeLbl.BackgroundTransparency = 1; activeLbl.TextColor3 = Pal.Text; activeLbl.Font = Enum.Font.GothamBold
activeLbl.TextSize = 11; activeLbl.TextXAlignment = Enum.TextXAlignment.Left; activeLbl.TextTruncate = Enum.TextTruncate.AtEnd
activeLbl.Text = "Home"; activeLbl.ZIndex = 615
local searchBox = Instance.new("TextBox", top)
searchBox.Size = UDim2.new(0, 116, 0, 22); searchBox.Position = UDim2.new(1, -126, 0, 6)
searchBox.BackgroundColor3 = Pal.Row; searchBox.TextColor3 = Pal.Text; searchBox.PlaceholderText = "Search..."
searchBox.PlaceholderColor3 = Pal.Sub; searchBox.Font = Enum.Font.Gotham; searchBox.TextSize = 9.5
searchBox.Text = ""; searchBox.ClearTextOnFocus = false; searchBox.ZIndex = 615; C(searchBox, 6); S(searchBox)

do
	local drag, ds, ws
	top.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then drag, ds, ws = true, i.Position, win.Position end
	end)
	UserInputService.InputChanged:Connect(function(i)
		if drag and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
			local d = i.Position - ds; win.Position = UDim2.new(ws.X.Scale, ws.X.Offset + d.X, ws.Y.Scale, ws.Y.Offset + d.Y)
		end
	end)
	UserInputService.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then drag = false end
	end)
end

local sidebarWidth = 132
local sidebar = Instance.new("ScrollingFrame", win)
sidebar.Size = UDim2.new(0, sidebarWidth, 1, -72); sidebar.Position = UDim2.fromOffset(0, 34)
sidebar.BackgroundColor3 = Pal.Side; sidebar.BorderSizePixel = 0; sidebar.ScrollBarThickness = 2
sidebar.ScrollingDirection = Enum.ScrollingDirection.Y; sidebar.ScrollingEnabled = true; sidebar.Active = true
sidebar.CanvasSize = UDim2.new(0, 0, 0, 0); sidebar.ZIndex = 610
local sideLayout = Instance.new("UIListLayout", sidebar); sideLayout.SortOrder = Enum.SortOrder.LayoutOrder; sideLayout.Padding = UDim.new(0, 2)
sideLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() sidebar.CanvasSize = UDim2.new(0, 0, 0, sideLayout.AbsoluteContentSize.Y + 14) end)
local sp = Instance.new("UIPadding", sidebar); sp.PaddingTop = UDim.new(0, 6); sp.PaddingLeft = UDim.new(0, 6); sp.PaddingRight = UDim.new(0, 6)

local footer = Instance.new("Frame", win)
footer.Size = UDim2.new(0, sidebarWidth, 0, 38); footer.Position = UDim2.new(0, 0, 1, -38)
footer.BackgroundColor3 = Pal.Side; footer.BorderSizePixel = 0; footer.ZIndex = 615; S(footer)
local footName = Instance.new("TextLabel", footer)
footName.Size = UDim2.new(1, -10, 0, 16); footName.Position = UDim2.fromOffset(6, 3); footName.BackgroundTransparency = 1
footName.TextColor3 = Pal.Text; footName.Font = Enum.Font.GothamBold; footName.TextSize = 9; footName.TextXAlignment = Enum.TextXAlignment.Left
footName.TextTruncate = Enum.TextTruncate.AtEnd; footName.Text = lp.Name; footName.ZIndex = 620
local footExp = Instance.new("TextLabel", footer)
footExp.Size = UDim2.new(1, -10, 0, 14); footExp.Position = UDim2.fromOffset(6, 19); footExp.BackgroundTransparency = 1
footExp.TextColor3 = Pal.Green; footExp.Font = Enum.Font.GothamMedium; footExp.TextSize = 8.5; footExp.TextXAlignment = Enum.TextXAlignment.Left
footExp.TextTruncate = Enum.TextTruncate.AtEnd; footExp.Text = "Expires: lifetime"; footExp.ZIndex = 620

local content = Instance.new("Frame", win)
content.Size = UDim2.new(1, -sidebarWidth, 1, -34); content.Position = UDim2.fromOffset(sidebarWidth, 34)
content.BackgroundTransparency = 1; content.ZIndex = 605

local allPages, allSideItems, allSearchRows = {}, {}, {}

local function MakePage()
	local scroll = Instance.new("ScrollingFrame", content)
	scroll.Size = UDim2.new(1, -10, 1, -8); scroll.Position = UDim2.fromOffset(5, 4)
	scroll.BackgroundTransparency = 1; scroll.ScrollBarThickness = 3
	scroll.ScrollingDirection = Enum.ScrollingDirection.Y; scroll.ScrollingEnabled = true; scroll.Active = true
	scroll.CanvasSize = UDim2.new(0, 0, 0, 0); scroll.Visible = false; scroll.ZIndex = 610

	local leftCol = Instance.new("Frame", scroll)
	leftCol.Size = UDim2.new(0.5, -4, 0, 0); leftCol.BackgroundTransparency = 1; leftCol.ZIndex = 612
	local rightCol = Instance.new("Frame", scroll)
	rightCol.Size = UDim2.new(0.5, -4, 0, 0); rightCol.Position = UDim2.new(0.5, 4, 0, 0); rightCol.BackgroundTransparency = 1; rightCol.ZIndex = 612

	local leftList = Instance.new("UIListLayout", leftCol); leftList.SortOrder = Enum.SortOrder.LayoutOrder; leftList.Padding = UDim.new(0, 8)
	local rightList = Instance.new("UIListLayout", rightCol); rightList.SortOrder = Enum.SortOrder.LayoutOrder; rightList.Padding = UDim.new(0, 8)

	local function refresh()
		local lh, rh = leftList.AbsoluteContentSize.Y, rightList.AbsoluteContentSize.Y
		leftCol.Size = UDim2.new(0.5, -4, 0, lh); rightCol.Size = UDim2.new(0.5, -4, 0, rh)
		scroll.CanvasSize = UDim2.new(0, 0, 0, math.max(lh, rh) + 18)
	end
	leftList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(refresh)
	rightList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(refresh)
	table.insert(allPages, scroll)
	return { Scroll = scroll, Left = leftCol, Right = rightCol, Refresh = refresh }
end

local function CardBuilder(pageObj)
	local cCount = 0
	return function(_, cardTitle, sideHint)
		cCount += 1
		local targetCol = (sideHint == "right") and pageObj.Right or (sideHint == "left") and pageObj.Left or ((cCount % 2 == 1) and pageObj.Left or pageObj.Right)
		local card = Instance.new("Frame", targetCol)
		card.LayoutOrder = cCount; card.Size = UDim2.new(1, 0, 0, 60); card.BackgroundColor3 = Pal.Card; card.ZIndex = 615
		C(card, 8); S(card)

		local hdr = Instance.new("TextLabel", card)
		hdr.Size = UDim2.new(1, -12, 0, 22); hdr.Position = UDim2.fromOffset(8, 2); hdr.BackgroundTransparency = 1
		hdr.TextColor3 = Pal.Text; hdr.Font = Enum.Font.GothamBold; hdr.TextSize = 10.5
		hdr.TextXAlignment = Enum.TextXAlignment.Left; hdr.TextTruncate = Enum.TextTruncate.AtEnd; hdr.Text = cardTitle; hdr.ZIndex = 620

		local body = Instance.new("Frame", card)
		body.Size = UDim2.new(1, -12, 0, 0); body.Position = UDim2.fromOffset(6, 24); body.BackgroundTransparency = 1; body.ZIndex = 620
		local bl = Instance.new("UIListLayout", body); bl.SortOrder = Enum.SortOrder.LayoutOrder; bl.Padding = UDim.new(0, 5)
		bl:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
			local bh = bl.AbsoluteContentSize.Y
			body.Size = UDim2.new(1, -12, 0, bh); card.Size = UDim2.new(1, 0, 0, bh + 32); pageObj.Refresh()
		end)

		local ord = 0
		local function nextOrd() ord += 1; return ord end
		local function reg(inst, txt) table.insert(allSearchRows, { inst = inst, label = string.lower(txt or "") }) end

		return {
			Label = function(__, t, col)
				local l = Instance.new("TextLabel", body)
				l.LayoutOrder = nextOrd(); l.Size = UDim2.new(1, 0, 0, 16); l.BackgroundTransparency = 1
				l.TextColor3 = col or Pal.Sub; l.Font = Enum.Font.Gotham; l.TextSize = 9
				l.TextXAlignment = Enum.TextXAlignment.Left; l.TextTruncate = Enum.TextTruncate.AtEnd; l.Text = "  " .. t; l.ZIndex = 625
				reg(l, t); return l
			end,
			Toggle = function(__, t, k, fn)
				local row = Instance.new("TextButton", body)
				row.LayoutOrder = nextOrd(); row.Size = UDim2.new(1, 0, 0, 22); row.BackgroundTransparency = 1; row.Text = ""; row.ZIndex = 625
				local lbl = Instance.new("TextLabel", row)
				lbl.Size = UDim2.new(1, -44, 1, 0); lbl.Position = UDim2.fromOffset(2, 0); lbl.BackgroundTransparency = 1
				lbl.TextColor3 = Pal.Text; lbl.Font = Enum.Font.Gotham; lbl.TextSize = 9.5
				lbl.TextXAlignment = Enum.TextXAlignment.Left; lbl.TextTruncate = Enum.TextTruncate.AtEnd; lbl.Text = t; lbl.ZIndex = 626
				local track = Instance.new("Frame", row)
				track.Size = UDim2.fromOffset(32, 16); track.Position = UDim2.new(1, -34, 0.5, -8); track.BackgroundColor3 = Pal.Off; track.ZIndex = 626; C(track, 8)
				local knob = Instance.new("Frame", track)
				knob.Size = UDim2.fromOffset(12, 12); knob.Position = UDim2.fromOffset(2, 2); knob.BackgroundColor3 = Pal.Knob; knob.ZIndex = 627; C(knob, 6)
				local function paint()
					local on = UI[k] == true
					track.BackgroundColor3 = on and Pal.Accent or Pal.Off
					knob.Position = on and UDim2.fromOffset(18, 2) or UDim2.fromOffset(2, 2)
				end
				paint()
				row.MouseButton1Click:Connect(function() UI[k] = not (UI[k] == true); paint(); if fn then fn(UI[k]) end end)
				reg(row, t)
			end,
			Button = function(__, t, fn)
				local b = Instance.new("TextButton", body)
				b.LayoutOrder = nextOrd(); b.Size = UDim2.new(1, 0, 0, 22); b.BackgroundColor3 = Pal.Row; b.TextColor3 = Pal.Text
				b.Font = Enum.Font.GothamMedium; b.TextSize = 9.5; b.TextTruncate = Enum.TextTruncate.AtEnd; b.Text = t; b.ZIndex = 625
				C(b, 5); S(b)
				b.MouseButton1Click:Connect(function() if fn then fn() end end); reg(b, t)
			end,
			Input = function(__, ph, k, fn)
				local box = Instance.new("TextBox", body)
				box.LayoutOrder = nextOrd(); box.Size = UDim2.new(1, 0, 0, 22); box.BackgroundColor3 = Pal.Row; box.TextColor3 = Pal.Text
				box.PlaceholderText = ph; box.PlaceholderColor3 = Pal.Sub; box.Font = Enum.Font.Gotham; box.TextSize = 9.5
				box.Text = tostring(UI[k] or ""); box.ClearTextOnFocus = false; box.ZIndex = 625; C(box, 5); S(box)
				box.FocusLost:Connect(function() UI[k] = box.Text; if fn then fn(box.Text) end end); reg(box, ph .. " " .. tostring(k))
			end,
			Dropdown = function(__, lblText, k, opts, fn)
				local wrapper = Instance.new("Frame", body)
				wrapper.LayoutOrder = nextOrd(); wrapper.Size = UDim2.new(1, 0, 0, 22); wrapper.BackgroundTransparency = 1; wrapper.ZIndex = 625
				local btn = Instance.new("TextButton", wrapper)
				btn.Size = UDim2.new(1, 0, 0, 22); btn.BackgroundColor3 = Pal.Row; btn.Text = ""; btn.ZIndex = 626; C(btn, 5); S(btn)
				local nameLbl = Instance.new("TextLabel", btn)
				nameLbl.Size = UDim2.new(0.45, -6, 1, 0); nameLbl.Position = UDim2.fromOffset(7, 0); nameLbl.BackgroundTransparency = 1
				nameLbl.TextColor3 = Pal.Sub; nameLbl.Font = Enum.Font.Gotham; nameLbl.TextSize = 9
				nameLbl.TextXAlignment = Enum.TextXAlignment.Left; nameLbl.TextTruncate = Enum.TextTruncate.AtEnd; nameLbl.Text = lblText; nameLbl.ZIndex = 627
				local valLbl = Instance.new("TextLabel", btn)
				valLbl.Size = UDim2.new(0.55, -20, 1, 0); valLbl.Position = UDim2.new(0.45, 0, 0, 0); valLbl.BackgroundTransparency = 1
				valLbl.TextColor3 = Pal.Text; valLbl.Font = Enum.Font.GothamMedium; valLbl.TextSize = 9
				valLbl.TextXAlignment = Enum.TextXAlignment.Right; valLbl.TextTruncate = Enum.TextTruncate.AtEnd; valLbl.ZIndex = 627
				local arrow = Instance.new("TextLabel", btn)
				arrow.Size = UDim2.fromOffset(14, 22); arrow.Position = UDim2.new(1, -15, 0, 0); arrow.BackgroundTransparency = 1
				arrow.TextColor3 = Pal.Sub; arrow.Font = Enum.Font.GothamBold; arrow.TextSize = 9; arrow.Text = "v"; arrow.ZIndex = 627

				local menu = Instance.new("Frame", wrapper)
				menu.Size = UDim2.new(1, 0, 0, #opts * 20 + 4); menu.Position = UDim2.fromOffset(0, 24)
				menu.BackgroundColor3 = Pal.MenuBg; menu.Visible = false; menu.ZIndex = 640; C(menu, 5); S(menu, Pal.Accent)
				local mList = Instance.new("UIListLayout", menu); mList.SortOrder = Enum.SortOrder.LayoutOrder; mList.Padding = UDim.new(0, 1)
				local mp = Instance.new("UIPadding", menu); mp.PaddingTop = UDim.new(0, 2); mp.PaddingBottom = UDim.new(0, 2); mp.PaddingLeft = UDim.new(0, 2); mp.PaddingRight = UDim.new(0, 2)

				local open = false
				local function sync()
					valLbl.Text = tostring(UI[k] or opts[1]); menu.Visible = open
					arrow.Text = open and "^" or "v"; wrapper.Size = UDim2.new(1, 0, 0, open and (26 + #opts * 20) or 22)
				end
				if UI[k] == nil then UI[k] = opts[1] end
				sync()

				for idx, opt in ipairs(opts) do
					local item = Instance.new("TextButton", menu)
					item.LayoutOrder = idx; item.Size = UDim2.new(1, 0, 0, 19); item.BackgroundColor3 = Pal.Row
					item.TextColor3 = (UI[k] == opt) and Pal.Accent or Pal.Text
					item.Font = (UI[k] == opt) and Enum.Font.GothamBold or Enum.Font.Gotham
					item.TextSize = 9; item.TextXAlignment = Enum.TextXAlignment.Left; item.TextTruncate = Enum.TextTruncate.AtEnd
					item.Text = "  " .. tostring(opt); item.ZIndex = 645; C(item, 4)
					item.MouseButton1Click:Connect(function()
						UI[k] = opt; open = false
						for _, ch in ipairs(menu:GetChildren()) do if ch:IsA("TextButton") then ch.TextColor3 = Pal.Text; ch.Font = Enum.Font.Gotham end end
						item.TextColor3 = Pal.Accent; item.Font = Enum.Font.GothamBold; sync(); if fn then fn(opt) end
					end)
				end
				btn.MouseButton1Click:Connect(function() open = not open; sync() end)
				reg(wrapper, lblText)
			end,
			Slider = function(__, lblText, k, step, suf, maxVal, fn)
				local cur = R2(UI[k] or 0); UI[k] = cur
				local cap = maxVal or math.max(cur * 2, (step or 1) * 10, 100)
				local frame = Instance.new("Frame", body)
				frame.LayoutOrder = nextOrd(); frame.Size = UDim2.new(1, 0, 0, 24); frame.BackgroundTransparency = 1; frame.ZIndex = 625
				local topRow = Instance.new("Frame", frame); topRow.Size = UDim2.new(1, 0, 0, 14); topRow.BackgroundTransparency = 1; topRow.ZIndex = 626
				local sLbl = Instance.new("TextLabel", topRow); sLbl.Size = UDim2.new(0.65, 0, 1, 0); sLbl.BackgroundTransparency = 1; sLbl.TextColor3 = Pal.Text; sLbl.Font = Enum.Font.Gotham; sLbl.TextSize = 9; sLbl.TextXAlignment = Enum.TextXAlignment.Left; sLbl.TextTruncate = Enum.TextTruncate.AtEnd; sLbl.Text = lblText; sLbl.ZIndex = 627
				local valTxt = Instance.new("TextLabel", topRow); valTxt.Size = UDim2.new(0.35, 0, 1, 0); valTxt.Position = UDim2.new(0.65, 0, 0, 0); valTxt.BackgroundTransparency = 1; valTxt.TextColor3 = Pal.Sub; valTxt.Font = Enum.Font.GothamMedium; valTxt.TextSize = 9; valTxt.TextXAlignment = Enum.TextXAlignment.Right; valTxt.ZIndex = 627
				local track = Instance.new("Frame", frame); track.Size = UDim2.new(1, 0, 0, 5); track.Position = UDim2.fromOffset(0, 17); track.BackgroundColor3 = Pal.Off; track.ZIndex = 626; C(track, 3)
			    local fill = Instance.new("Frame", track); fill.Size = UDim2.new(0.5, 0, 1, 0); fill.BackgroundColor3 = Pal.Accent
				
				local function renderSlider()
					local v = R2(UI[k] or 0); valTxt.Text = tostring(v) .. (suf or "")
					fill.Size = UDim2.new(math.clamp(v / math.max(cap, 0.01), 0, 1), 0, 1, 0)
				end
				renderSlider()
				local dragging = false
				local function applyX(px)
					local rel = math.clamp((px - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
					local snapped = R2(math.floor(((rel * cap) / (step or 1)) + 0.5) * (step or 1))
					if snapped > cap then cap = R2(snapped * 1.5) end
					UI[k] = snapped; renderSlider(); if fn then fn(UI[k]) end
				end
				track.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dragging = true; applyX(i.Position.X) end end)
				UserInputService.InputChanged:Connect(function(i) if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then applyX(i.Position.X) end end)
				UserInputService.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dragging = false end end)
				reg(frame, lblText)
			end
		}
	end
end

searchBox:GetPropertyChangedSignal("Text"):Connect(function()
	local q = string.lower(searchBox.Text)
	for _, e in ipairs(allSearchRows) do e.inst.Visible = (q == "") or (string.find(e.label, q, 1, true) ~= nil) end
end)

local function SelectPage(pObj, nav, hdr)
	for _, x in ipairs(allPages) do x.Visible = false end
	for _, b in ipairs(allSideItems) do b.BackgroundTransparency = 1; b.TextColor3 = Pal.Sub end
	pObj.Scroll.Visible = true; nav.BackgroundTransparency = 0; nav.TextColor3 = Pal.Text; activeLbl.Text = hdr
end

local function AddSection(txt, ord)
	local l = Instance.new("TextLabel", sidebar); l.LayoutOrder = ord; l.Size = UDim2.new(1, 0, 0, 16); l.BackgroundTransparency = 1; l.TextColor3 = Pal.Sub; l.Font = Enum.Font.GothamMedium; l.TextSize = 8.5; l.TextXAlignment = Enum.TextXAlignment.Left; l.TextTruncate = Enum.TextTruncate.AtEnd; l.Text = "  " .. txt; l.ZIndex = 615
end

local function AddTab(name, ord)
	local nav = Instance.new("TextButton", sidebar); nav.LayoutOrder = ord; nav.Size = UDim2.new(1, 0, 0, 25); nav.BackgroundColor3 = Pal.Card; nav.BackgroundTransparency = 1; nav.TextColor3 = Pal.Sub; nav.Font = Enum.Font.GothamMedium; nav.TextSize = 10.5; nav.TextXAlignment = Enum.TextXAlignment.Left; nav.TextTruncate = Enum.TextTruncate.AtEnd; nav.Text = "  " .. name; nav.ZIndex = 615; C(nav, 6)
	local pObj = MakePage(); table.insert(allSideItems, nav); nav.MouseButton1Click:Connect(function() SelectPage(pObj, nav, name) end)
	return { Card = CardBuilder(pObj), Page = pObj, Nav = nav }
end

local function AddExpand(parentName, subNames, ord)
	local pBtn = Instance.new("TextButton", sidebar); pBtn.LayoutOrder = ord; pBtn.Size = UDim2.new(1, 0, 0, 25); pBtn.BackgroundColor3 = Pal.Card; pBtn.BackgroundTransparency = 1; pBtn.TextColor3 = Pal.Sub; pBtn.Font = Enum.Font.GothamMedium; pBtn.TextSize = 10.5; pBtn.TextXAlignment = Enum.TextXAlignment.Left; pBtn.TextTruncate = Enum.TextTruncate.AtEnd; pBtn.Text = "> " .. parentName; pBtn.ZIndex = 615; C(pBtn, 6)
	local holder = Instance.new("Frame", sidebar); holder.LayoutOrder = ord + 1; holder.Size = UDim2.new(1, 0, 0, #subNames * 24); holder.BackgroundTransparency = 1; holder.Visible = false; holder.ZIndex = 615
	local sl = Instance.new("UIListLayout", holder); sl.SortOrder = Enum.SortOrder.LayoutOrder; sl.Padding = UDim.new(0, 2)
	local subs, open = {}, false
	local function setOpen(v) open = v; holder.Visible = open; pBtn.Text = (open and "v " or "> ") .. parentName end
	for i, sName in ipairs(subNames) do
		local sb = Instance.new("TextButton", holder); sb.LayoutOrder = i; sb.Size = UDim2.new(1, -8, 0, 22); sb.Position = UDim2.fromOffset(8, 0); sb.BackgroundColor3 = Pal.Row; sb.BackgroundTransparency = 1; sb.TextColor3 = Pal.Sub; sb.Font = Enum.Font.Gotham; sb.TextSize = 9.5; sb.TextXAlignment = Enum.TextXAlignment.Left; sb.TextTruncate = Enum.TextTruncate.AtEnd; sb.Text = "    " .. sName; sb.ZIndex = 620; C(sb, 5)
		local pObj = MakePage(); table.insert(allSideItems, sb); sb.MouseButton1Click:Connect(function() SelectPage(pObj, sb, parentName .. "  >  " .. sName) end)
		subs[i] = { Card = CardBuilder(pObj), Page = pObj, Nav = sb }
	end
	pBtn.MouseButton1Click:Connect(function() setOpen(not open); if open and subs[1] then SelectPage(subs[1].Page, subs[1].Nav, parentName .. "  >  " .. subNames[1]) end end)
	return { Sub = subs, SetOpen = setOpen }
end

AddSection("Main", 5)

local tHome = AddTab("Home", 10)
local hAnn = tHome.Card(nil, "Announcements", "left")
hAnn:Label("v1.3.5 - Sky Portals, Dungeon Chest Loot", Pal.Text); hAnn:Label("Auto Ability: Snow Reaper Blizzard"); hAnn:Label("Fixed Units on Misty Tower")
local hStat = tHome.Card(nil, "Status & Stats", "right")
local pingLbl = hStat:Label("Ping: -- ms"); local fpsLbl = hStat:Label("FPS: --")
hStat:Label("Runs: 0  |  Wins: 0  |  Skips: 0"); hStat:Label("Key status: Free"); hStat:Button("Replace key")

local tMacro = AddExpand("Macro", { "Record / Play", "Macro Maps" }, 20)
local m1 = tMacro.Sub[1].Card(nil, "Macro", "left")
m1:Input("new macro name", "MacroName"); m1:Button("Create"); m1:Dropdown("Play By", "PlayBy", { "Money", "Wave" })
local m2 = tMacro.Sub[2].Card(nil, "Macro Maps", "left"); m2:Dropdown("Map", "MacroMap", { "None", "Planet Greenie", "Sand Village" })

local tAuto = AddExpand("Auto Play", { "All Modes", "Event" }, 30)
local a1 = tAuto.Sub[1].Card(nil, "Auto Play", "left")
a1:Slider("Path Position", "PathPosition", 5, "%", 100); a1:Slider("Spacing", "Spacing", 1, " studs", 20)
a1:Toggle("Farm Units First", "FarmUnitsFirst"); a1:Toggle("Auto Upgrade", "AutoUpgrade")
a1:Dropdown("Griffin Form", "GriffinForm", { "Off", "Buff (Resurrection)", "Damage (Darkness)" })
local a2 = tAuto.Sub[2].Card(nil, "Event Auto Play", "left")
a2:Toggle("Use This Page in Summer Hunt", "UseSummerHunt"); a2:Slider("Path Position", "PathPosition", 5, "%", 100)
a2:Dropdown("Map", "MapPath", { "None", "Assassin Park", "Misty Village", "Shibuya District", "Planet Greenie" })

local tJoin = AddExpand("Join", { "Story / Challenges", "Castle / Events", "Dungeon", "Swordsmith" }, 40)
local j1 = tJoin.Sub[1].Card(nil, "Auto Join", "left")
j1:Toggle("Auto Join", "AutoJoin"); j1:Dropdown("Mode", "JoinMode", { "Legend Stage", "Story", "Infinite", "Dungeon Throne" })
j1:Dropdown("World", "JoinWorld", { "Planet Greenie", "Walled City", "Snowy Town", "Sand Village", "Shibuya District" })
j1:Dropdown("Act / Stage", "JoinAct", { "1", "2", "3", "4", "5", "6" }); j1:Dropdown("Difficulty", "JoinDiff", { "Normal", "Hard" }); j1:Toggle("Matchmaking", "Matchmaking")
local j2 = tJoin.Sub[1].Card(nil, "Challenges", "right")
j2:Toggle("Auto Join Challenge", "AutoJoinChallenge"); j2:Toggle("Auto Join Daily Challenge", "AutoJoinDaily")
j2:Dropdown("Skip Modifiers", "SkipModifier", { "None", "Armored Enemies", "Burst Enemies", "Flying Enemies", "High Cost" })
local j3 = tJoin.Sub[2].Card(nil, "Portals & Raids", "left")
j3:Toggle("Auto Portal", "AutoPortal"); j3:Dropdown("Portals", "PortalName", { "Any", "Alien King's Portal", "Shibuya Portal", "Summer Portal" }); j3:Dropdown("Tiers", "PortalTier", { "Any", "1", "2", "3", "4", "5", "6" })
local j4 = tJoin.Sub[3].Card(nil, "Dungeon Run", "left")
j4:Toggle("Auto Dungeon", "AutoDungeon"); j4:Dropdown("Open Chests", "OpenChests", { "Only All Room 20", "All Rooms", "None" }); j4:Toggle("Auto Buff", "AutoBuff"); j4:Toggle("Take Shrines", "TakeShrines"); j4:Toggle("Buy Shop Items", "BuyShopItems")
local j5 = tJoin.Sub[4].Card(nil, "Swordsmith & Tower", "left")
j5:Toggle("Auto Swordsmith Village", "AutoSwordsmith"); j5:Dropdown("Stage", "SwordStage", { "Best Available", "Day", "Night" }); j5:Toggle("Auto Misty Tower", "AutoMistyTower")

local tPrio = AddTab("Priority", 50)
local pr1 = tPrio.Card(nil, "Join Priority", "left")
pr1:Slider("Challenge", "PrioChallenge", 1, "", 12); pr1:Slider("Daily Challenge", "PrioDaily", 1, "", 12); pr1:Slider("Contracts", "PrioContracts", 1, "", 12); pr1:Slider("Portals", "PrioPortals", 1, "", 12); pr1:Slider("Dungeon", "PrioDungeon", 1, "", 12); pr1:Slider("Raid", "PrioRaid", 1, "", 12); pr1:Slider("Story / Infinite", "PrioStoryInf", 1, "", 12)

local tGame = AddTab("Game", 60)
local g1 = tGame.Card(nil, "Match", "left")
g1:Toggle("Auto Vote Start", "AutoVoteStart"); g1:Toggle("Auto Skip Wave", "AutoSkipWave"); g1:Toggle("Auto Next", "AutoNext"); g1:Toggle("Auto Retry", "AutoRetry"); g1:Toggle("Auto Leave", "AutoLeave")
local g2 = tGame.Card(nil, "Abilities & Rules", "right")
g2:Toggle("Buff Uptime", "BuffUptime"); g2:Dropdown("Units", "BuffUnit", { "Commander", "Elfy", "Idol", "Priest", "Trickster" })
g2:Toggle("100% Buff", "FullBuff100"); g2:Toggle("Auto Ability", "AutoAbility")
g2:Dropdown("Units", "AbilityUnit", { "All", "Arfars", "Emperor Whitehair", "Explosion Mage", "Sky God", "Snow Reaper" })
g2:Dropdown("Cast When", "CastWhen", { "Whenever", "Boss In Range", "On Wave" })
g2:Dropdown("Snow Reaper Blizzard", "SnowReaperBlizzard", { "Bar Full", "Enemy In Range" })
g2:Dropdown("Megumin Auto Aims", "MeguminAim", { "Enemy Base", "Boss", "Set Position" })
g2:Toggle("Sell Farm Units", "SellFarmUnits"); g2:Toggle("Lobby On Infinite Wave", "LobbyOnInfWave")
g2:Toggle("Auto Mahoraga", "AutoMahoraga"); g2:Dropdown("Mode", "MahoragaMode", { "Auto", "Manual" })

local tLobby = AddTab("Lobby", 70)
local l1 = tLobby.Card(nil, "Claims & Summon", "left")
l1:Toggle("Auto Claim Quests", "AutoClaimQuests"); l1:Toggle("Auto Claim Milestones", "AutoClaimMilestones")
l1:Dropdown("Sell Sky Portals Up To Tier", "SellSkyPortals", { "keep all", "Tier 1", "Tier 2", "Tier 3" })
l1:Toggle("Auto Buy Merchant", "AutoBuyMerchant"); l1:Toggle("Auto Summon", "AutoSummon")
l1:Dropdown("Summon", "SummonCount", { "10x", "1x" }); l1:Dropdown("Stop At", "SummonStopAt", { "Mythic", "Secret", "Legendary" })
l1:Toggle("Auto Reroll", "AutoReroll")

local tHook = AddTab("Webhook", 80)
local w1 = tHook.Card(nil, "Webhook", "left")
w1:Toggle("Send On Match End", "SendOnMatchEnd"); w1:Input("https://discord.com/api/webhooks/...", "WebhookUrl"); w1:Button("Send Test"); w1:Dropdown("Ping", "PingTarget", { "@everyone", "@here", "None" }); w1:Toggle("Ping On Drop", "PingOnDrop")

local tMisc = AddTab("Misc", 90)
local mi1 = tMisc.Card(nil, "Session", "left")
mi1:Toggle("Auto Execute", "AutoExecute"); mi1:Toggle("Auto Reconnect", "AutoReconnect"); mi1:Toggle("Anti AFK", "AntiAfk"); mi1:Toggle("Auto Redeem Codes", "AutoRedeemCodes")
local mi2 = tMisc.Card(nil, "Performance", "right")
mi2:Toggle("Ultra FPS Boost", "UltraFpsBoost"); mi2:Toggle("Black Screen", "BlackScreen", function(v) blackScreen.Visible = v end); mi2:Toggle("Delete Map", "DeleteMap")

AddSection("Other", 95)

local tSet = AddTab("Settings", 100)
local s1 = tSet.Card(nil, "Config", "left")
s1:Input("config name", "ConfigName"); s1:Button("Save"); s1:Button("Load"); s1:Dropdown("Autoload mode", "AutoloadMode", { "All accounts", "Current account" })
local s2 = tSet.Card(nil, "Menu", "left")
s2:Dropdown("Toggle menu", "ToggleKey", { "RightShift", "Insert", "LeftAlt" }); s2:Toggle("Watermark", "Watermark", function(v) wm.Visible = v end); s2:Toggle("Top bar ticker", "TopTicker", function(v) title.Visible = v; ver.Visible = v end); s2:Toggle("Mobile toggle button", "MobileBtn", function(v) menuBtn.Visible = v end); s2:Dropdown("Weather", "WeatherMode", { "Off", "Snow", "Rain" }); s2:Dropdown("Weather area", "WeatherArea", { "Inside UI", "Full Screen" })
s2:Toggle("Collapse sidebar", "CollapseSidebar", function(v)
	sidebarWidth = v and 46 or 132
	sidebar.Size = UDim2.new(0, sidebarWidth, 1, -72); footer.Size = UDim2.new(0, sidebarWidth, 0, 38)
	content.Size = UDim2.new(1, -sidebarWidth, 1, -34); content.Position = UDim2.fromOffset(sidebarWidth, 34)
end)
s2:Slider("UI scale", "UiScale", 0.05, "x", 1.50, function(v) winScale.Scale = v end); s2:Dropdown("Font", "FontName", { "Roboto", "Gotham", "Code" }); s2:Button("Unload", function() gui:Destroy() end)
local s3 = tSet.Card(nil, "Theme", "right")
s3:Dropdown("Preset", "ThemePreset", { "BigFroot", "Obsidian", "Amber Dusk" }); s3:Input("image or rbxassetid://...", "WallpaperUrl"); s3:Dropdown("Pattern", "PatternName", { "None", "Dots", "Grid" }); s3:Button("Save theme"); s3:Button("Reset")

local lastTick, frames = os.clock(), 0
RunService.RenderStepped:Connect(function()
	frames += 1
	local now = os.clock()
	if now - lastTick >= 1 then
		local fps = math.floor(frames / (now - lastTick)); frames = 0; lastTick = now
		local pingMs = 0
		pcall(function() pingMs = math.floor(StatsService.Network.ServerStatsItem["Data Ping"]:GetValue()) end)
		fpsLbl.Text = "  FPS: " .. tostring(fps); pingLbl.Text = "  Ping: " .. tostring(pingMs) .. " ms"
		if not UI.Paused then wmLbl.Text = "BigFroot  •  " .. tostring(fps) .. " fps  •  " .. tostring(pingMs) .. " ms" end
	end
end)

SelectPage(tHome.Page, tHome.Nav, "Home")

