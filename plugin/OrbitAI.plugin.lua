-- ORBIT AI | Roblox Studio Plugin
-- Connected to the deployed Syntra AI Backend.

local TweenService = game:GetService("TweenService")
local Selection = game:GetService("Selection")
local HttpService = game:GetService("HttpService")

-- Syntra AI Backend deployment.
local ORBIT_BACKEND_URL = "https://syntra-ai-backend.onrender.com"

local toolbar = plugin:CreateToolbar("ORBIT AI")
local openButton = toolbar:CreateButton("OpenOrbitAI", "Open ORBIT AI", "")
openButton.ClickableWhenViewportHidden = true

-- Compact default dimensions are intended for Rustudio on Android.
local widgetInfo = DockWidgetPluginGuiInfo.new(
	Enum.InitialDockState.Float, true, false, 390, 700, 320, 420
)
local widget = plugin:CreateDockWidgetPluginGui("ORBIT_AI_Main", widgetInfo)
widget.Title = "ORBIT AI"

local C = {
	bg = Color3.fromRGB(15, 16, 21),
	side = Color3.fromRGB(19, 20, 27),
	panel = Color3.fromRGB(25, 27, 36),
	panel2 = Color3.fromRGB(31, 33, 44),
	hover = Color3.fromRGB(39, 41, 54),
	line = Color3.fromRGB(48, 50, 64),
	text = Color3.fromRGB(241, 242, 250),
	muted = Color3.fromRGB(157, 160, 178),
	subtle = Color3.fromRGB(105, 109, 130),
	purple = Color3.fromRGB(160, 130, 255),
	purple2 = Color3.fromRGB(112, 83, 205),
	blue = Color3.fromRGB(104, 156, 255),
	green = Color3.fromRGB(93, 202, 150),
	user = Color3.fromRGB(48, 42, 69),
}

local function make(className, props, parent)
	local obj = Instance.new(className)
	for key, value in pairs(props) do
		obj[key] = value
	end
	obj.Parent = parent
	return obj
end

local function corner(parent, radius)
	make("UICorner", {CornerRadius = UDim.new(0, radius or 10)}, parent)
end

local function stroke(parent, color, transparency)
	make("UIStroke", {
		Color = color or C.line,
		Thickness = 1,
		Transparency = transparency or 0,
	}, parent)
end

local function label(parent, value, size, color, font)
	return make("TextLabel", {
		BackgroundTransparency = 1,
		Text = value,
		TextColor3 = color or C.text,
		TextSize = size or 12,
		Font = font or Enum.Font.Gotham,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center,
		TextWrapped = true,
	}, parent)
end

local function button(parent, value, size, position, color)
	local b = make("TextButton", {
		Size = size,
		Position = position,
		BackgroundColor3 = color or C.panel2,
		Text = value,
		TextColor3 = C.text,
		TextSize = 12,
		Font = Enum.Font.GothamMedium,
		BorderSizePixel = 0,
		AutoButtonColor = false,
	}, parent)
	corner(b, 9)
	local scale = make("UIScale", {Scale = 1}, b)
	local hoverTween = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	local pressTween = TweenInfo.new(0.09, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	local bounceTween = TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

	b.MouseEnter:Connect(function()
		TweenService:Create(b, hoverTween, {BackgroundColor3 = C.hover}):Play()
		TweenService:Create(scale, hoverTween, {Scale = 1.035}):Play()
	end)
	b.MouseLeave:Connect(function()
		TweenService:Create(b, hoverTween, {BackgroundColor3 = color or C.panel2}):Play()
		TweenService:Create(scale, bounceTween, {Scale = 1}):Play()
	end)
	b.MouseButton1Down:Connect(function()
		TweenService:Create(scale, pressTween, {Scale = 0.94}):Play()
	end)
	b.MouseButton1Up:Connect(function()
		TweenService:Create(scale, bounceTween, {Scale = 1.045}):Play()
	end)
	return b
end

local root = make("Frame", {
	Name = "Root",
	Size = UDim2.fromScale(1, 1),
	BackgroundColor3 = C.bg,
	BorderSizePixel = 0,
}, widget)

-- Sidebar
local sidebar = make("Frame", {
	Name = "Sidebar",
	Size = UDim2.new(0, 174, 1, 0),
	BackgroundColor3 = C.side,
	BorderSizePixel = 0,
}, root)

make("Frame", {
	Position = UDim2.new(1, -1, 0, 0),
	Size = UDim2.new(0, 1, 1, 0),
	BackgroundColor3 = C.line,
	BorderSizePixel = 0,
}, sidebar)

local brand = make("Frame", {
	Position = UDim2.fromOffset(15, 17),
	Size = UDim2.fromOffset(34, 34),
	BackgroundColor3 = C.purple2,
	BorderSizePixel = 0,
}, sidebar)
corner(brand, 11)
local brandGradient = make("UIGradient", {
	Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, C.purple),
		ColorSequenceKeypoint.new(1, C.purple2),
	}),
	Rotation = 35,
}, brand)
local brandLetter = label(brand, "O", 21, Color3.new(1, 1, 1), Enum.Font.GothamBold)
brandLetter.Size = UDim2.fromScale(1, 1)
brandLetter.TextXAlignment = Enum.TextXAlignment.Center

local brandTitle = label(sidebar, "ORBIT AI", 14, C.text, Enum.Font.GothamBold)
brandTitle.Position = UDim2.fromOffset(58, 16)
brandTitle.Size = UDim2.new(1, -68, 0, 19)
local brandCaption = label(sidebar, "ROBLOX STUDIO COPILOT", 8, C.subtle, Enum.Font.GothamBold)
brandCaption.Position = UDim2.fromOffset(59, 34)
brandCaption.Size = UDim2.new(1, -68, 0, 14)

local newChat = button(sidebar, "+     New conversation", UDim2.new(1, -24, 0, 38), UDim2.fromOffset(12, 72), C.panel2)
newChat.Name = "NewChat"
newChat.TextXAlignment = Enum.TextXAlignment.Left
make("UIPadding", {PaddingLeft = UDim.new(0, 12)}, newChat)

local historyTitle = label(sidebar, "WORKSPACE", 9, C.subtle, Enum.Font.GothamBold)
historyTitle.Position = UDim2.fromOffset(16, 126)
historyTitle.Size = UDim2.new(1, -32, 0, 20)

local history = make("ScrollingFrame", {
	Name = "History",
	Position = UDim2.fromOffset(10, 151),
	Size = UDim2.new(1, -20, 1, -222),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ScrollBarThickness = 3,
	ScrollBarImageColor3 = C.line,
	CanvasSize = UDim2.fromOffset(0, 0),
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
}, sidebar)
make("UIListLayout", {Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder}, history)

local sidebarFooter = make("Frame", {
	Position = UDim2.new(0, 11, 1, -58),
	Size = UDim2.new(1, -22, 0, 46),
	BackgroundColor3 = C.panel,
	BorderSizePixel = 0,
}, sidebar)
corner(sidebarFooter, 10)
stroke(sidebarFooter, C.line)
local avatar = make("Frame", {
	Position = UDim2.fromOffset(9, 8),
	Size = UDim2.fromOffset(29, 29),
	BackgroundColor3 = C.user,
	BorderSizePixel = 0,
}, sidebarFooter)
corner(avatar, 9)
local avatarText = label(avatar, "O", 14, C.purple, Enum.Font.GothamBold)
avatarText.Size = UDim2.fromScale(1, 1)
avatarText.TextXAlignment = Enum.TextXAlignment.Center
local profileName = label(sidebarFooter, "ORBIT workspace", 10, C.text, Enum.Font.GothamMedium)
profileName.Position = UDim2.fromOffset(46, 7)
profileName.Size = UDim2.new(1, -54, 0, 16)
local profileStatus = label(sidebarFooter, "Syntra AI • chat connection", 8, C.subtle)
profileStatus.Position = UDim2.fromOffset(46, 23)
profileStatus.Size = UDim2.new(1, -54, 0, 13)

-- Main area
local main = make("Frame", {
	Name = "Main",
	Position = UDim2.new(0, 174, 0, 0),
	Size = UDim2.new(1, -174, 1, 0),
	BackgroundColor3 = C.bg,
	BorderSizePixel = 0,
}, root)

local topbar = make("Frame", {
	Size = UDim2.new(1, 0, 0, 58),
	BackgroundColor3 = C.bg,
	BorderSizePixel = 0,
}, main)

local title = label(topbar, "New conversation", 13, C.text, Enum.Font.GothamSemibold)
title.Position = UDim2.fromOffset(16, 0)
title.Size = UDim2.new(1, -155, 1, 0)

local contextPill = make("Frame", {
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -130, 0.5, 0),
	Size = UDim2.fromOffset(112, 25),
	BackgroundColor3 = C.panel,
	BorderSizePixel = 0,
}, topbar)
corner(contextPill, 13)
stroke(contextPill, C.line)
local contextDot = make("Frame", {
	Position = UDim2.fromOffset(9, 9),
	Size = UDim2.fromOffset(7, 7),
	BackgroundColor3 = C.blue,
	BorderSizePixel = 0,
}, contextPill)
corner(contextDot, 5)
local contextText = label(contextPill, "0 SELECTED", 8, C.muted, Enum.Font.GothamBold)
contextText.Position = UDim2.fromOffset(21, 0)
contextText.Size = UDim2.new(1, -24, 1, 0)

local function updateSelectionCount()
	local selected = Selection:Get()
	local count = #selected
	contextText.Text = tostring(count) .. (count == 1 and " SELECTED" or " SELECTED")
end
Selection.SelectionChanged:Connect(updateSelectionCount)
updateSelectionCount()

local statusPill = make("Frame", {
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -16, 0.5, 0),
	Size = UDim2.fromOffset(104, 25),
	BackgroundColor3 = C.panel,
	BorderSizePixel = 0,
}, topbar)
corner(statusPill, 13)
stroke(statusPill, C.line)
local statusDot = make("Frame", {
	Position = UDim2.fromOffset(10, 9),
	Size = UDim2.fromOffset(7, 7),
	BackgroundColor3 = C.green,
	BorderSizePixel = 0,
}, statusPill)
corner(statusDot, 5)
local statusText = label(statusPill, "SYNTRA LINK", 8, C.muted, Enum.Font.GothamBold)
statusText.Position = UDim2.fromOffset(23, 0)
statusText.Size = UDim2.new(1, -27, 1, 0)


local compactConnect = button(topbar, "LINK", UDim2.fromOffset(66, 34), UDim2.new(1, -164, 0.5, -17), C.purple2)
compactConnect.Name = "OrbitLink"
compactConnect.TextSize = 10
compactConnect.Font = Enum.Font.GothamBold

local linkOverlay = make("Frame", {
	Name = "OrbitLinkPanel",
	Visible = false,
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.new(1, -28, 0, 350),
	BackgroundColor3 = C.panel,
	BorderSizePixel = 0,
	ZIndex = 20,
}, root)
corner(linkOverlay, 16)
stroke(linkOverlay, C.line)
local linkTitle = label(linkOverlay, "ORBIT LINK", 17, C.text, Enum.Font.GothamBold)
linkTitle.Position = UDim2.fromOffset(18, 14)
linkTitle.Size = UDim2.new(1, -75, 0, 28)
linkTitle.ZIndex = 21
local linkClose = button(linkOverlay, "×", UDim2.fromOffset(32, 30), UDim2.new(1, -45, 0, 12), C.panel2)
linkClose.ZIndex = 21
linkClose.TextSize = 18
local linkSubtitle = label(linkOverlay, "Connect your ORBIT Android app to this Rustudio session.", 10, C.muted)
linkSubtitle.Position = UDim2.fromOffset(18, 45)
linkSubtitle.Size = UDim2.new(1, -36, 0, 32)
linkSubtitle.ZIndex = 21

local previewCode = label(linkOverlay, "------", 31, C.purple, Enum.Font.GothamBold)
previewCode.Position = UDim2.fromOffset(18, 93)
previewCode.Size = UDim2.new(1, -36, 0, 48)
previewCode.TextXAlignment = Enum.TextXAlignment.Center
previewCode.ZIndex = 21
local codeCaption = label(linkOverlay, "DEMO PAIRING CODE", 9, C.subtle, Enum.Font.GothamBold)
codeCaption.Position = UDim2.fromOffset(18, 139)
codeCaption.Size = UDim2.new(1, -36, 0, 18)
codeCaption.TextXAlignment = Enum.TextXAlignment.Center
codeCaption.ZIndex = 21

local qrPlaceholder = make("Frame", {
	Position = UDim2.new(0.5, -38, 0, 166),
	Size = UDim2.fromOffset(76, 76),
	BackgroundColor3 = C.panel2,
	BorderSizePixel = 0,
	ZIndex = 21,
}, linkOverlay)
corner(qrPlaceholder, 9)
local qrText = label(qrPlaceholder, "QR\nPENDING", 10, C.muted, Enum.Font.GothamBold)
qrText.Size = UDim2.fromScale(1, 1)
qrText.TextXAlignment = Enum.TextXAlignment.Center
qrText.ZIndex = 22

local linkStatus = label(linkOverlay, "Preview only • secure pairing service not connected yet.", 9, C.muted)
linkStatus.Position = UDim2.fromOffset(15, 250)
linkStatus.Size = UDim2.new(1, -30, 0, 28)
linkStatus.TextXAlignment = Enum.TextXAlignment.Center
linkStatus.ZIndex = 21
local refreshCode = button(linkOverlay, "Generate demo code", UDim2.new(1, -36, 0, 38), UDim2.fromOffset(18, 292), C.purple2)
refreshCode.ZIndex = 21
local function generatePreviewCode()
	previewCode.Text = string.format("%06d", math.random(100000, 999999))
end
generatePreviewCode()
linkClose.MouseButton1Click:Connect(function()
	linkOverlay.Visible = false
end)
refreshCode.MouseButton1Click:Connect(generatePreviewCode)
compactConnect.MouseButton1Click:Connect(function()
	linkOverlay.Visible = not linkOverlay.Visible
	if linkOverlay.Visible then
		generatePreviewCode()
	end
end)

local compactNewChat = button(topbar, "+ New", UDim2.fromOffset(76, 38), UDim2.new(1, -90, 0.5, -19), C.panel2)
compactNewChat.Name = "CompactNewChat"
compactNewChat.Visible = false
compactNewChat.TextSize = 11
stroke(compactNewChat, C.line)

make("Frame", {
	Position = UDim2.new(0, 0, 1, -1),
	Size = UDim2.new(1, 0, 0, 1),
	BackgroundColor3 = C.line,
	BorderSizePixel = 0,
}, topbar)

local messages = make("ScrollingFrame", {
	Name = "Messages",
	Position = UDim2.fromOffset(0, 59),
	Size = UDim2.new(1, 0, 1, -171),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ScrollBarThickness = 4,
	ScrollBarImageColor3 = C.line,
	CanvasSize = UDim2.fromOffset(0, 0),
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
}, main)
local messagesPadding = make("UIPadding", {
	PaddingLeft = UDim.new(0, 22),
	PaddingRight = UDim.new(0, 22),
	PaddingTop = UDim.new(0, 22),
	PaddingBottom = UDim.new(0, 20),
}, messages)
make("UIListLayout", {Padding = UDim.new(0, 16), SortOrder = Enum.SortOrder.LayoutOrder}, messages)

-- Welcome panel
local welcome = make("Frame", {
	Name = "Welcome",
	BackgroundTransparency = 1,
	Size = UDim2.new(1, 0, 0, 300),
	LayoutOrder = 0,
}, messages)

local glow = make("Frame", {
	AnchorPoint = Vector2.new(0.5, 0),
	Position = UDim2.new(0.5, 0, 0, 19),
	Size = UDim2.fromOffset(64, 64),
	BackgroundColor3 = C.purple2,
	BackgroundTransparency = 0.2,
	BorderSizePixel = 0,
}, welcome)
corner(glow, 20)
make("UIGradient", {
	Color = ColorSequence.new(C.purple, C.blue),
	Rotation = 45,
}, glow)
local glowStroke = stroke(glow, C.purple, 0.45)
glowStroke.Thickness = 1.4
local glowScale = make("UIScale", {Scale = 1}, glow)
local glowPulse = TweenService:Create(
	glowScale,
	TweenInfo.new(1.35, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
	{Scale = 1.09}
)
glowPulse:Play()
local glowLetter = label(glow, "O", 32, Color3.new(1, 1, 1), Enum.Font.GothamBold)
glowLetter.Size = UDim2.fromScale(1, 1)
glowLetter.TextXAlignment = Enum.TextXAlignment.Center

local welcomeTitle = label(welcome, "Build something brilliant.", 20, C.text, Enum.Font.GothamSemibold)
welcomeTitle.Position = UDim2.fromOffset(0, 99)
welcomeTitle.Size = UDim2.new(1, 0, 0, 34)
welcomeTitle.TextXAlignment = Enum.TextXAlignment.Center

local welcomeDesc = label(welcome, "Your Roblox Studio workspace, powered by ideas.", 10, C.muted)
welcomeDesc.Position = UDim2.fromOffset(0, 132)
welcomeDesc.Size = UDim2.new(1, 0, 0, 23)
welcomeDesc.TextXAlignment = Enum.TextXAlignment.Center

local suggestionGrid = make("Frame", {
	BackgroundTransparency = 1,
	Position = UDim2.fromOffset(0, 180),
	Size = UDim2.new(1, 0, 0, 104),
}, welcome)
make("UIGridLayout", {
	CellPadding = UDim2.fromOffset(9, 9),
	CellSize = UDim2.new(0.5, -5, 0, 46),
	SortOrder = Enum.SortOrder.LayoutOrder,
}, suggestionGrid)

-- Composer
local composerShell = make("Frame", {
	Name = "ComposerShell",
	AnchorPoint = Vector2.new(0, 1),
	Position = UDim2.new(0, 16, 1, -15),
	Size = UDim2.new(1, -32, 0, 96),
	BackgroundColor3 = C.panel,
	BorderSizePixel = 0,
}, main)
corner(composerShell, 14)
stroke(composerShell, C.line)

local composerAccent = make("Frame", {
	Position = UDim2.fromOffset(15, 0),
	Size = UDim2.new(1, -30, 0, 2),
	BackgroundColor3 = C.purple,
	BorderSizePixel = 0,
}, composerShell)
corner(composerAccent, 2)

local input = make("TextBox", {
	Name = "MessageInput",
	Position = UDim2.fromOffset(15, 12),
	Size = UDim2.new(1, -30, 0, 43),
	BackgroundTransparency = 1,
	Text = "",
	PlaceholderText = "Message ORBIT...  Ask about Luau, UI, debugging",
	PlaceholderColor3 = C.subtle,
	TextColor3 = C.text,
	TextSize = 12,
	Font = Enum.Font.Gotham,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextYAlignment = Enum.TextYAlignment.Top,
	TextWrapped = true,
	ClearTextOnFocus = false,
	MultiLine = true,
}, composerShell)

local attachSelection = button(composerShell, "+  Add selection", UDim2.fromOffset(108, 25), UDim2.fromOffset(13, 63), C.panel2)
attachSelection.Name = "AttachSelection"
attachSelection.TextSize = 9
stroke(attachSelection, C.line)

local composerNote = label(composerShell, "Review generated code before using it.", 8, C.subtle)
composerNote.Position = UDim2.fromOffset(130, 68)
composerNote.Size = UDim2.new(1, -185, 0, 15)

local send = button(composerShell, "↑", UDim2.fromOffset(34, 30), UDim2.new(1, -45, 1, -9), C.purple2)
send.Name = "Send"
send.AnchorPoint = Vector2.new(0, 0)
send.TextSize = 18
send.Font = Enum.Font.GothamBold

-- Reflow the entire plugin for narrow Android screens.
local function applyResponsiveLayout()
	local width = root.AbsoluteSize.X
	local compact = width < 560

	sidebar.Visible = not compact
	main.Position = UDim2.new(0, compact and 0 or 174, 0, 0)
	main.Size = UDim2.new(1, compact and 0 or -174, 1, 0)

	title.Position = UDim2.fromOffset(compact and 14 or 20, 0)
	title.Size = UDim2.new(1, compact and -190 or -155, 1, 0)
	contextPill.Visible = not compact
	statusPill.Visible = not compact
	compactNewChat.Visible = compact
	compactConnect.Visible = true
	compactConnect.Position = UDim2.new(1, compact and -164 or -130, 0.5, -17)
	contextPill.Position = UDim2.new(1, compact and -130 or -250, 0.5, 0)
	linkOverlay.Size = UDim2.new(1, -28, 0, 350)

	messagesPadding.PaddingLeft = UDim.new(0, compact and 12 or 22)
	messagesPadding.PaddingRight = UDim.new(0, compact and 12 or 22)
	messagesPadding.PaddingTop = UDim.new(0, compact and 14 or 22)
	messagesPadding.PaddingBottom = UDim.new(0, 16)
	messages.Size = UDim2.new(1, 0, 1, compact and -187 or -171)

	composerShell.Position = UDim2.new(0, compact and 10 or 16, 1, -12)
	composerShell.Size = UDim2.new(1, compact and -20 or -32, 0, compact and 112 or 96)
	input.Position = UDim2.fromOffset(14, 10)
	input.Size = UDim2.new(1, -28, 0, 46)
	input.TextSize = compact and 14 or 12

	attachSelection.Position = UDim2.fromOffset(12, compact and 66 or 63)
	attachSelection.Size = UDim2.fromOffset(compact and 116 or 108, compact and 34 or 25)
	attachSelection.TextSize = compact and 10 or 9
	composerNote.Visible = not compact
	composerNote.Position = UDim2.fromOffset(130, 68)

	if compact then
		send.Size = UDim2.fromOffset(44, 36)
		send.Position = UDim2.new(1, -56, 1, -8)
		send.TextSize = 20
	else
		send.Size = UDim2.fromOffset(34, 30)
		send.Position = UDim2.new(1, -45, 1, -9)
		send.TextSize = 18
	end
end

root:GetPropertyChangedSignal("AbsoluteSize"):Connect(applyResponsiveLayout)
applyResponsiveLayout()

local messageCount = 0
local historyCount = 0
local conversation = {}
local requestBusy = false

local function scrollBottom()
	task.defer(function()
		local y = math.max(0, messages.AbsoluteCanvasSize.Y - messages.AbsoluteWindowSize.Y)
		messages.CanvasPosition = Vector2.new(0, y)
	end)
end

local function addHistory(textValue)
	historyCount = historyCount + 1
	local item = button(history, "◦   " .. textValue, UDim2.new(1, 0, 0, 31), UDim2.new(), C.side)
	item.Name = "HistoryItem"
	item.LayoutOrder = historyCount
	item.TextColor3 = C.muted
	item.TextSize = 10
	item.TextXAlignment = Enum.TextXAlignment.Left
	make("UIPadding", {PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 6)}, item)
end

local function addMessage(bodyText, isUser)
	messageCount = messageCount + 1
	local group = make("Frame", {
		Name = isUser and "UserMessage" or "OrbitMessage",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = messageCount,
	}, messages)
	local messageScale = make("UIScale", {Scale = 0.96}, group)
	TweenService:Create(
		messageScale,
		TweenInfo.new(0.32, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
		{Scale = 1}
	):Play()

	local identity = make("Frame", {
		Size = UDim2.fromOffset(25, 25),
		BackgroundColor3 = isUser and C.user or C.panel2,
		BorderSizePixel = 0,
	}, group)
	corner(identity, 8)
	local identityText = label(identity, isUser and "Y" or "O", 11, isUser and C.purple or C.blue, Enum.Font.GothamBold)
	identityText.Size = UDim2.fromScale(1, 1)
	identityText.TextXAlignment = Enum.TextXAlignment.Center

	local role = label(group, isUser and "YOU" or "ORBIT", 9, isUser and C.purple or C.muted, Enum.Font.GothamBold)
	role.Position = UDim2.fromOffset(34, 0)
	role.Size = UDim2.new(1, -105, 0, 25)

	local bubble = make("Frame", {
		Position = UDim2.fromOffset(34, 31),
		Size = UDim2.new(1, -34, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = isUser and C.user or C.panel,
		BorderSizePixel = 0,
	}, group)
	corner(bubble, 10)
	make("UIPadding", {
		PaddingLeft = UDim.new(0, 13),
		PaddingRight = UDim.new(0, 13),
		PaddingTop = UDim.new(0, 11),
		PaddingBottom = UDim.new(0, 11),
	}, bubble)

	make("UIListLayout", {
	Padding = UDim.new(0, 7),
	SortOrder = Enum.SortOrder.LayoutOrder,
}, bubble)

	local body = label(bubble, bodyText, 11, C.text)
	body.Size = UDim2.new(1, 0, 0, 0)
	body.AutomaticSize = Enum.AutomaticSize.Y
	body.LayoutOrder = 1
	body.TextYAlignment = Enum.TextYAlignment.Top

	local copyField = make("TextBox", {
		Name = "CopyText",
		Visible = false,
		Size = UDim2.new(1, 0, 0, 66),
		BackgroundColor3 = C.bg,
		Text = bodyText,
		TextColor3 = C.muted,
		PlaceholderText = "",
		TextSize = 10,
		Font = Enum.Font.Code,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top,
		TextWrapped = true,
		TextEditable = false,
		ClearTextOnFocus = false,
		MultiLine = true,
	}, bubble)
	copyField.LayoutOrder = 2
	corner(copyField, 7)
	stroke(copyField, C.line)
	make("UIPadding", {
		PaddingLeft = UDim.new(0, 8),
		PaddingRight = UDim.new(0, 8),
		PaddingTop = UDim.new(0, 7),
		PaddingBottom = UDim.new(0, 7),
	}, copyField)

	local copyButton = button(group, "Copy", UDim2.fromOffset(64, 30), UDim2.new(1, -66, 0, 0), C.panel2)
	copyButton.Name = "CopyMessage"
	copyButton.TextSize = 10
	stroke(copyButton, C.line)
	copyButton.MouseButton1Click:Connect(function()
		copyField.Visible = true
		copyButton.Text = "Select"
		copyField:CaptureFocus()
		copyField.SelectionStart = 1
		copyField.CursorPosition = #copyField.Text + 1
	end)

	copyField.FocusLost:Connect(function()
		copyButton.Text = "Copy"
	end)

	scrollBottom()
end

local function clearConversation()
	for _, child in ipairs(messages:GetChildren()) do
		if child.Name ~= "UIPadding" and child.Name ~= "UIListLayout" then
			child:Destroy()
		end
	end
	messageCount = 0
	conversation = {}
	welcome.Visible = true
	title.Text = "New conversation"
	input.Text = ""
end

local function sendMessage()
	local value = input.Text
	if requestBusy or string.match(value, "^%s*$") then
		return
	end
	if not ORBIT_BACKEND_URL or ORBIT_BACKEND_URL == "" then
		addMessage("ORBIT backend URL is not configured.", false)
		return
	end
	if welcome.Visible then
		welcome.Visible = false
		title.Text = string.sub(value, 1, 34)
		addHistory(string.sub(value, 1, 23))
	end
	addMessage(value, true)
	input.Text = ""
	requestBusy = true
	send.Text = "…"
	local selectionNames = {}
	for index, instance in ipairs(Selection:Get()) do
		if index > 8 then break end
		table.insert(selectionNames, instance:GetFullName())
	end
	local payload = {
		message = value,
		history = conversation,
		selection = table.concat(selectionNames, "\n"),
	}
	local ok, result = pcall(function()
		return HttpService:RequestAsync({
			Url = ORBIT_BACKEND_URL .. "/chat",
			Method = "POST",
			Headers = {
				["Content-Type"] = "application/json",
			},
			Body = HttpService:JSONEncode(payload),
		})
	end)
	requestBusy = false
	send.Text = "↑"
	if not ok then
		addMessage("Could not reach Syntra AI. Check that HTTP requests are enabled and that the Syntra backend is online.", false)
		return
	end
	local decodedOk, data = pcall(function()
		return HttpService:JSONDecode(result.Body)
	end)
	local reply = decodedOk and type(data) == "table" and (data.reply or data.response or data.output or data.text)
	if not result.Success or type(reply) ~= "string" then
		local message = decodedOk and type(data) == "table" and data.error or "Syntra returned an unexpected response. Its /chat API must return a JSON reply field."
		addMessage(tostring(message), false)
		return
	end
	table.insert(conversation, {role = "user", content = value})
	table.insert(conversation, {role = "assistant", content = reply})
	while #conversation > 8 do
		table.remove(conversation, 1)
	end
	addMessage(reply, false)
end

local function addSuggestion(caption, prompt)
	local b = button(suggestionGrid, caption .. "   ›", UDim2.new(1, 0, 1, 0), UDim2.new(), C.panel)
	b.TextSize = 10
	b.TextXAlignment = Enum.TextXAlignment.Left
	make("UIPadding", {PaddingLeft = UDim.new(0, 11), PaddingRight = UDim.new(0, 7)}, b)
	stroke(b, C.line)
	b.MouseButton1Click:Connect(function()
		input.Text = prompt
		input:CaptureFocus()
	end)
end

addSuggestion("Create a Luau script", "Help me create a Luau script for my Roblox game.")
addSuggestion("Debug an error", "Help me debug this Roblox Studio error.")
addSuggestion("Design a game interface", "Help me design an immersive Roblox game interface.")
addSuggestion("Explain my code", "Explain this Luau code clearly, step by step.")

attachSelection.MouseButton1Click:Connect(function()
	local selected = Selection:Get()
	if #selected == 0 then
		input.Text = input.Text .. (input.Text == "" and "" or "\n") .. "No instances are currently selected."
		input:CaptureFocus()
		return
	end
	local names = {}
	for index, instance in ipairs(selected) do
		if index > 8 then
			break
		end
		table.insert(names, instance:GetFullName())
	end
	local context = "[Studio selection]\n" .. table.concat(names, "\n")
	input.Text = input.Text .. (input.Text == "" and "" or "\n\n") .. context
	input:CaptureFocus()
end)

send.MouseButton1Click:Connect(sendMessage)
input.FocusLost:Connect(function(enterPressed)
	if enterPressed then
		sendMessage()
	end
end)
newChat.MouseButton1Click:Connect(clearConversation)
compactNewChat.MouseButton1Click:Connect(clearConversation)
openButton.Click:Connect(function()
	widget.Enabled = not widget.Enabled
end)

widget.Enabled = true
