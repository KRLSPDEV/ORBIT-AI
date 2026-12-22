-- ORBIT AI | Roblox Studio Plugin
-- Polished UI-only milestone. Backend integration comes later.

local toolbar = plugin:CreateToolbar("ORBIT AI")
local openButton = toolbar:CreateButton("OpenOrbitAI", "Open ORBIT AI assistant", "")
openButton.ClickableWhenViewportHidden = true

local widgetInfo = DockWidgetPluginGuiInfo.new(Enum.InitialDockState.Right, true, false, 480, 700, 360, 460)
local widget = plugin:CreateDockWidgetPluginGui("ORBIT_AI_Main", widgetInfo)
widget.Title = "ORBIT AI"

local C = {
	bg = Color3.fromRGB(24, 24, 27),
	side = Color3.fromRGB(29, 29, 33),
	panel = Color3.fromRGB(38, 38, 43),
	panelHover = Color3.fromRGB(48, 48, 54),
	line = Color3.fromRGB(57, 57, 64),
	text = Color3.fromRGB(241, 240, 245),
	muted = Color3.fromRGB(153, 153, 164),
	subtle = Color3.fromRGB(112, 112, 123),
	accent = Color3.fromRGB(184, 163, 255),
	accentDark = Color3.fromRGB(111, 87, 177),
	user = Color3.fromRGB(52, 46, 67),
	green = Color3.fromRGB(104, 190, 139),
}

local function make(className, props, parent)
	local obj = Instance.new(className)
	for key, value in pairs(props) do
		obj[key] = value
	end
	obj.Parent = parent
	return obj
end

local function round(parent, radius)
	make("UICorner", {CornerRadius = UDim.new(0, radius or 9)}, parent)
end

local function outline(parent, color, transparency)
	make("UIStroke", {
		Color = color or C.line,
		Thickness = 1,
		Transparency = transparency or 0,
	}, parent)
end

local function textLabel(parent, text, size, color, font)
	return make("TextLabel", {
		BackgroundTransparency = 1,
		Text = text,
		TextColor3 = color or C.text,
		TextSize = size or 13,
		Font = font or Enum.Font.Gotham,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center,
		TextWrapped = true,
	}, parent)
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
	Size = UDim2.new(0, 154, 1, 0),
	BackgroundColor3 = C.side,
	BorderSizePixel = 0,
}, root)

make("Frame", {
	Position = UDim2.new(1, -1, 0, 0),
	Size = UDim2.new(0, 1, 1, 0),
	BackgroundColor3 = C.line,
	BorderSizePixel = 0,
}, sidebar)

local brandIcon = make("Frame", {
	Position = UDim2.fromOffset(14, 15),
	Size = UDim2.fromOffset(31, 31),
	BackgroundColor3 = C.accentDark,
	BorderSizePixel = 0,
}, sidebar)
round(brandIcon, 10)

local orbitMark = textLabel(brandIcon, "O", 19, C.text, Enum.Font.GothamBold)
orbitMark.Size = UDim2.fromScale(1, 1)
orbitMark.TextXAlignment = Enum.TextXAlignment.Center

local brandName = textLabel(sidebar, "ORBIT AI", 14, C.text, Enum.Font.GothamBold)
brandName.Position = UDim2.fromOffset(53, 14)
brandName.Size = UDim2.new(1, -62, 0, 20)

local brandSub = textLabel(sidebar, "STUDIO ASSISTANT", 8, C.subtle, Enum.Font.GothamBold)
brandSub.Position = UDim2.fromOffset(54, 31)
brandSub.Size = UDim2.new(1, -62, 0, 15)

local newChat = make("TextButton", {
	Name = "NewChat",
	Position = UDim2.fromOffset(11, 65),
	Size = UDim2.new(1, -22, 0, 37),
	BackgroundColor3 = C.panel,
	Text = "+    New chat",
	TextColor3 = C.text,
	TextSize = 12,
	Font = Enum.Font.GothamMedium,
	BorderSizePixel = 0,
	AutoButtonColor = true,
}, sidebar)
round(newChat, 8)
outline(newChat)

local recentLabel = textLabel(sidebar, "YOUR CHATS", 9, C.subtle, Enum.Font.GothamBold)
recentLabel.Position = UDim2.fromOffset(15, 119)
recentLabel.Size = UDim2.new(1, -30, 0, 19)

local history = make("Frame", {
	Name = "History",
	BackgroundTransparency = 1,
	Position = UDim2.fromOffset(9, 143),
	Size = UDim2.new(1, -18, 1, -202),
}, sidebar)

make("UIListLayout", {
	Padding = UDim.new(0, 4),
	SortOrder = Enum.SortOrder.LayoutOrder,
}, history)

local sideBottom = make("Frame", {
	Position = UDim2.new(0, 10, 1, -48),
	Size = UDim2.new(1, -20, 0, 35),
	BackgroundColor3 = C.panel,
	BorderSizePixel = 0,
}, sidebar)
round(sideBottom, 8)

local sideStatusDot = make("Frame", {
	Position = UDim2.fromOffset(10, 13),
	Size = UDim2.fromOffset(8, 8),
	BackgroundColor3 = C.green,
	BorderSizePixel = 0,
}, sideBottom)
round(sideStatusDot, 8)

local sideStatus = textLabel(sideBottom, "UI preview mode", 9, C.muted)
sideStatus.Position = UDim2.fromOffset(25, 0)
sideStatus.Size = UDim2.new(1, -31, 1, 0)

-- Main workspace
local main = make("Frame", {
	Name = "Main",
	Position = UDim2.new(0, 154, 0, 0),
	Size = UDim2.new(1, -154, 1, 0),
	BackgroundColor3 = C.bg,
	BorderSizePixel = 0,
}, root)

local topbar = make("Frame", {
	Size = UDim2.new(1, 0, 0, 52),
	BackgroundColor3 = C.bg,
	BorderSizePixel = 0,
}, main)

local conversationTitle = textLabel(topbar, "New conversation", 13, C.text, Enum.Font.GothamMedium)
conversationTitle.Position = UDim2.fromOffset(18, 0)
conversationTitle.Size = UDim2.new(1, -130, 1, 0)

local modePill = make("Frame", {
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -14, 0.5, 0),
	Size = UDim2.fromOffset(88, 24),
	BackgroundColor3 = C.panel,
	BorderSizePixel = 0,
}, topbar)
round(modePill, 12)
outline(modePill, C.line)

local modeText = textLabel(modePill, "PREVIEW", 8, C.accent, Enum.Font.GothamBold)
modeText.Size = UDim2.fromScale(1, 1)
modeText.TextXAlignment = Enum.TextXAlignment.Center

make("Frame", {
	Position = UDim2.new(0, 0, 1, -1),
	Size = UDim2.new(1, 0, 0, 1),
	BackgroundColor3 = C.line,
	BorderSizePixel = 0,
}, topbar)

local messages = make("ScrollingFrame", {
	Name = "Messages",
	Position = UDim2.fromOffset(0, 53),
	Size = UDim2.new(1, 0, 1, -158),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ScrollBarThickness = 4,
	ScrollBarImageColor3 = C.line,
	CanvasSize = UDim2.fromOffset(0, 0),
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
}, main)

make("UIPadding", {
	PaddingLeft = UDim.new(0, 18),
	PaddingRight = UDim.new(0, 18),
	PaddingTop = UDim.new(0, 18),
	PaddingBottom = UDim.new(0, 18),
}, messages)

make("UIListLayout", {
	Padding = UDim.new(0, 14),
	SortOrder = Enum.SortOrder.LayoutOrder,
}, messages)

-- Welcome screen
local welcome = make("Frame", {
	Name = "Welcome",
	BackgroundTransparency = 1,
	Size = UDim2.new(1, 0, 0, 250),
	LayoutOrder = 0,
}, messages)

local welcomeIcon = make("Frame", {
	Position = UDim2.new(0.5, -23, 0, 23),
	Size = UDim2.fromOffset(46, 46),
	BackgroundColor3 = C.panel,
	BorderSizePixel = 0,
}, welcome)
round(welcomeIcon, 15)
outline(welcomeIcon, C.line)

local welcomeO = textLabel(welcomeIcon, "O", 25, C.accent, Enum.Font.GothamBold)
welcomeO.Size = UDim2.fromScale(1, 1)
welcomeO.TextXAlignment = Enum.TextXAlignment.Center

local welcomeTitle = textLabel(welcome, "What are we building?", 21, C.text, Enum.Font.GothamMedium)
welcomeTitle.Position = UDim2.fromOffset(0, 81)
welcomeTitle.Size = UDim2.new(1, 0, 0, 35)
welcomeTitle.TextXAlignment = Enum.TextXAlignment.Center

local welcomeDescription = textLabel(welcome, "Your creative workspace for Roblox Studio.", 11, C.muted)
welcomeDescription.Position = UDim2.fromOffset(0, 116)
welcomeDescription.Size = UDim2.new(1, 0, 0, 24)
welcomeDescription.TextXAlignment = Enum.TextXAlignment.Center

local suggestionArea = make("Frame", {
	BackgroundTransparency = 1,
	Position = UDim2.fromOffset(0, 157),
	Size = UDim2.new(1, 0, 0, 76),
}, welcome)

make("UIGridLayout", {
	CellPadding = UDim2.fromOffset(8, 8),
	CellSize = UDim2.new(0.5, -4, 0, 32),
	SortOrder = Enum.SortOrder.LayoutOrder,
}, suggestionArea)

-- Composer
local composer = make("Frame", {
	Name = "Composer",
	AnchorPoint = Vector2.new(0, 1),
	Position = UDim2.new(0, 14, 1, -14),
	Size = UDim2.new(1, -28, 0, 91),
	BackgroundColor3 = C.panel,
	BorderSizePixel = 0,
}, main)
round(composer, 12)
outline(composer, C.line)

local input = make("TextBox", {
	Name = "MessageInput",
	Position = UDim2.fromOffset(13, 11),
	Size = UDim2.new(1, -26, 0, 39),
	BackgroundTransparency = 1,
	Text = "",
	PlaceholderText = "Ask ORBIT anything about your game...",
	PlaceholderColor3 = C.subtle,
	TextColor3 = C.text,
	TextSize = 12,
	Font = Enum.Font.Gotham,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextYAlignment = Enum.TextYAlignment.Top,
	TextWrapped = true,
	ClearTextOnFocus = false,
	MultiLine = true,
}, composer)

local composerHint = textLabel(composer, "Enter a message to preview the chat layout", 9, C.subtle)
composerHint.Position = UDim2.fromOffset(13, 61)
composerHint.Size = UDim2.new(1, -110, 0, 17)

local sendButton = make("TextButton", {
	Name = "Send",
	AnchorPoint = Vector2.new(1, 1),
	Position = UDim2.new(1, -9, 1, -8),
	Size = UDim2.fromOffset(67, 30),
	BackgroundColor3 = C.accentDark,
	Text = "Send  >",
	TextColor3 = C.text,
	TextSize = 11,
	Font = Enum.Font.GothamBold,
	BorderSizePixel = 0,
	AutoButtonColor = true,
}, composer)
round(sendButton, 8)

local messageIndex = 0
local historyIndex = 0

local function scrollToBottom()
	task.defer(function()
		local maxY = math.max(0, messages.AbsoluteCanvasSize.Y - messages.AbsoluteWindowSize.Y)
		messages.CanvasPosition = Vector2.new(0, maxY)
	end)
end

local function addMessage(bodyText, fromUser)
	messageIndex = messageIndex + 1

	local group = make("Frame", {
		Name = fromUser and "UserMessage" or "AssistantMessage",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = messageIndex,
	}, messages)

	local role = textLabel(group, fromUser and "YOU" or "ORBIT", 8, fromUser and C.accent or C.muted, Enum.Font.GothamBold)
	role.Size = UDim2.new(1, 0, 0, 15)

	local bubble = make("Frame", {
		Position = UDim2.fromOffset(0, 19),
		BackgroundColor3 = fromUser and C.user or C.panel,
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
	}, group)
	round(bubble, 9)

	make("UIPadding", {
		PaddingLeft = UDim.new(0, 12),
		PaddingRight = UDim.new(0, 12),
		PaddingTop = UDim.new(0, 10),
		PaddingBottom = UDim.new(0, 10),
	}, bubble)

	local body = textLabel(bubble, bodyText, 12, C.text)
	body.Size = UDim2.new(1, 0, 0, 0)
	body.AutomaticSize = Enum.AutomaticSize.Y
	body.TextYAlignment = Enum.TextYAlignment.Top

	scrollToBottom()
end

local function addHistory(titleText)
	historyIndex = historyIndex + 1

	local item = make("TextButton", {
		BackgroundColor3 = C.panel,
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 30),
		Text = titleText,
		TextColor3 = C.muted,
		TextSize = 10,
		Font = Enum.Font.Gotham,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		BorderSizePixel = 0,
		AutoButtonColor = true,
		LayoutOrder = historyIndex,
	}, history)
	round(item, 6)
	make("UIPadding", {
		PaddingLeft = UDim.new(0, 8),
		PaddingRight = UDim.new(0, 5),
	}, item)
end

local function sendMessage()
	local message = input.Text
	if string.match(message, "^%s*$") then
		return
	end

	if welcome.Visible then
		welcome.Visible = false
		addHistory(string.sub(message, 1, 25))
		conversationTitle.Text = string.sub(message, 1, 36)
	end

	addMessage(message, true)
	input.Text = ""
	addMessage("This is the ORBIT AI interface preview. The chat layout is working; AI responses will be connected in a later milestone.", false)
end

local function startNewChat()
	for _, child in ipairs(messages:GetChildren()) do
		if child.Name ~= "UIPadding" and child.Name ~= "UIListLayout" then
			child:Destroy()
		end
	end
	messageIndex = 0
	welcome.Visible = true
	conversationTitle.Text = "New conversation"
	input.Text = ""
end

local function addSuggestion(caption, promptText)
	local button = make("TextButton", {
		BackgroundColor3 = C.panel,
		Text = caption,
		TextColor3 = C.muted,
		TextSize = 10,
		Font = Enum.Font.GothamMedium,
		TextWrapped = true,
		BorderSizePixel = 0,
		AutoButtonColor = true,
	}, suggestionArea)
	round(button, 8)
	outline(button, C.line)
	button.MouseButton1Click:Connect(function()
		input.Text = promptText
		input:CaptureFocus()
	end)
end

addSuggestion("Write a Luau script", "Help me write a Luau script for my Roblox game.")
addSuggestion("Fix a script error", "Help me debug this Roblox Studio script error.")
addSuggestion("Design a game UI", "Help me design a polished Roblox game UI.")
addSuggestion("Explain my code", "Explain this Luau script step by step.")

sendButton.MouseButton1Click:Connect(sendMessage)
input.FocusLost:Connect(function(enterPressed)
	if enterPressed then
		sendMessage()
	end
end)
newChat.MouseButton1Click:Connect(startNewChat)

openButton.Click:Connect(function()
	widget.Enabled = not widget.Enabled
end)

widget.Enabled = true