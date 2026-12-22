-- ORBIT AI - Roblox Studio plugin UI
-- UI-only first build. AI/backend connection will be added later.

local toolbar = plugin:CreateToolbar("ORBIT AI")
local openButton = toolbar:CreateButton("OpenOrbitAI", "Open ORBIT AI", "")
openButton.ClickableWhenViewportHidden = true

local widgetInfo = DockWidgetPluginGuiInfo.new(
	Enum.InitialDockState.Right,
	true,
	false,
	460,
	680,
	340,
	440
)

local widget = plugin:CreateDockWidgetPluginGui("ORBIT_AI_Main", widgetInfo)
widget.Title = "ORBIT AI"

local C = {
	bg = Color3.fromRGB(25, 25, 27),
	side = Color3.fromRGB(31, 31, 34),
	panel = Color3.fromRGB(39, 39, 43),
	panel2 = Color3.fromRGB(47, 47, 52),
	line = Color3.fromRGB(61, 61, 67),
	text = Color3.fromRGB(239, 239, 236),
	muted = Color3.fromRGB(157, 157, 164),
	accent = Color3.fromRGB(177, 151, 255),
	accentDark = Color3.fromRGB(105, 83, 166),
	user = Color3.fromRGB(55, 49, 70),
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
	make("UICorner", {CornerRadius = UDim.new(0, radius or 9)}, parent)
end

local function stroke(parent, color)
	make("UIStroke", {Color = color or C.line, Thickness = 1}, parent)
end

local function label(parent, text, size, color, font)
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

local sidebar = make("Frame", {
	Name = "Sidebar",
	Size = UDim2.new(0, 142, 1, 0),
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
	Position = UDim2.fromOffset(13, 15),
	Size = UDim2.fromOffset(29, 29),
	BackgroundColor3 = C.accentDark,
	BorderSizePixel = 0,
}, sidebar)
corner(brandIcon, 9)

local orbitLetter = label(brandIcon, "O", 18, C.text, Enum.Font.GothamBold)
orbitLetter.Size = UDim2.fromScale(1, 1)
orbitLetter.TextXAlignment = Enum.TextXAlignment.Center

local brand = label(sidebar, "ORBIT AI", 15, C.text, Enum.Font.GothamBold)
brand.Position = UDim2.fromOffset(50, 15)
brand.Size = UDim2.new(1, -58, 0, 29)

local newChat = make("TextButton", {
	Name = "NewChat",
	Position = UDim2.fromOffset(10, 62),
	Size = UDim2.new(1, -20, 0, 36),
	BackgroundColor3 = C.panel,
	Text = "+   New chat",
	TextColor3 = C.text,
	TextSize = 12,
	Font = Enum.Font.GothamMedium,
	BorderSizePixel = 0,
	AutoButtonColor = true,
}, sidebar)
corner(newChat, 8)
stroke(newChat)

local recent = label(sidebar, "RECENT", 10, C.muted, Enum.Font.GothamBold)
recent.Position = UDim2.fromOffset(14, 116)
recent.Size = UDim2.new(1, -28, 0, 20)

local history = make("Frame", {
	Name = "History",
	BackgroundTransparency = 1,
	Position = UDim2.fromOffset(8, 142),
	Size = UDim2.new(1, -16, 1, -194),
}, sidebar)

make("UIListLayout", {
	Padding = UDim.new(0, 5),
	SortOrder = Enum.SortOrder.LayoutOrder,
}, history)

local sideFooter = label(sidebar, "ROBLOX STUDIO", 9, C.muted, Enum.Font.GothamBold)
sideFooter.Position = UDim2.new(0, 13, 1, -35)
sideFooter.Size = UDim2.new(1, -26, 0, 20)

local main = make("Frame", {
	Name = "Main",
	Position = UDim2.new(0, 142, 0, 0),
	Size = UDim2.new(1, -142, 1, 0),
	BackgroundColor3 = C.bg,
	BorderSizePixel = 0,
}, root)

local topbar = make("Frame", {
	Size = UDim2.new(1, 0, 0, 48),
	BackgroundColor3 = C.bg,
	BorderSizePixel = 0,
}, main)

local title = label(topbar, "New conversation", 13, C.text, Enum.Font.GothamMedium)
title.Position = UDim2.fromOffset(17, 0)
title.Size = UDim2.new(1, -34, 1, 0)

make("Frame", {
	Position = UDim2.new(0, 0, 1, -1),
	Size = UDim2.new(1, 0, 0, 1),
	BackgroundColor3 = C.line,
	BorderSizePixel = 0,
}, topbar)

local messages = make("ScrollingFrame", {
	Name = "Messages",
	Position = UDim2.fromOffset(0, 49),
	Size = UDim2.new(1, 0, 1, -148),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ScrollBarThickness = 4,
	ScrollBarImageColor3 = C.line,
	CanvasSize = UDim2.fromOffset(0, 0),
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
}, main)

make("UIPadding", {
	PaddingLeft = UDim.new(0, 17),
	PaddingRight = UDim.new(0, 17),
	PaddingTop = UDim.new(0, 18),
	PaddingBottom = UDim.new(0, 18),
}, messages)

make("UIListLayout", {
	Padding = UDim.new(0, 13),
	SortOrder = Enum.SortOrder.LayoutOrder,
}, messages)

local welcome = make("Frame", {
	Name = "Welcome",
	BackgroundTransparency = 1,
	Size = UDim2.new(1, 0, 0, 205),
	LayoutOrder = 0,
}, messages)

local welcomeTitle = label(welcome, "What are we building?", 21, C.text, Enum.Font.GothamMedium)
welcomeTitle.Position = UDim2.fromOffset(0, 29)
welcomeTitle.Size = UDim2.new(1, 0, 0, 34)
welcomeTitle.TextXAlignment = Enum.TextXAlignment.Center

local welcomeSub = label(welcome, "Your AI workspace for Roblox Studio.", 11, C.muted)
welcomeSub.Position = UDim2.fromOffset(0, 65)
welcomeSub.Size = UDim2.new(1, 0, 0, 25)
welcomeSub.TextXAlignment = Enum.TextXAlignment.Center

local suggestionArea = make("Frame", {
	BackgroundTransparency = 1,
	Position = UDim2.fromOffset(0, 111),
	Size = UDim2.new(1, 0, 0, 70),
}, welcome)

make("UIGridLayout", {
	CellPadding = UDim2.fromOffset(7, 7),
	CellSize = UDim2.new(0.5, -4, 0, 29),
	SortOrder = Enum.SortOrder.LayoutOrder,
}, suggestionArea)

local prompt = make("Frame", {
	Name = "Prompt",
	AnchorPoint = Vector2.new(0, 1),
	Position = UDim2.new(0, 13, 1, -13),
	Size = UDim2.new(1, -26, 0, 84),
	BackgroundColor3 = C.panel,
	BorderSizePixel = 0,
}, main)
corner(prompt, 12)
stroke(prompt)

local input = make("TextBox", {
	Name = "MessageInput",
	Position = UDim2.fromOffset(12, 9),
	Size = UDim2.new(1, -24, 0, 37),
	BackgroundTransparency = 1,
	Text = "",
	PlaceholderText = "Message ORBIT AI...",
	PlaceholderColor3 = C.muted,
	TextColor3 = C.text,
	TextSize = 13,
	Font = Enum.Font.Gotham,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextYAlignment = Enum.TextYAlignment.Top,
	TextWrapped = true,
	ClearTextOnFocus = false,
	MultiLine = true,
}, prompt)

local hint = label(prompt, "AI responses will be connected in the next build.", 9, C.muted)
hint.Position = UDim2.fromOffset(12, 57)
hint.Size = UDim2.new(1, -90, 0, 16)

local send = make("TextButton", {
	Name = "Send",
	AnchorPoint = Vector2.new(1, 1),
	Position = UDim2.new(1, -9, 1, -8),
	Size = UDim2.fromOffset(55, 29),
	BackgroundColor3 = C.accentDark,
	Text = "Send",
	TextColor3 = C.text,
	TextSize = 11,
	Font = Enum.Font.GothamBold,
	BorderSizePixel = 0,
	AutoButtonColor = true,
}, prompt)
corner(send, 8)

local messageCount = 0
local historyCount = 0

local function scrollToBottom()
	task.defer(function()
		local bottom = math.max(0, messages.AbsoluteCanvasSize.Y - messages.AbsoluteWindowSize.Y)
		messages.CanvasPosition = Vector2.new(0, bottom)
	end)
end

local function addMessage(text, fromUser)
	messageCount = messageCount + 1

	local wrapper = make("Frame", {
		Name = fromUser and "UserMessage" or "OrbitMessage",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = messageCount,
	}, messages)

	local bubble = make("Frame", {
		BackgroundColor3 = fromUser and C.user or C.panel,
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
	}, wrapper)
	corner(bubble, 10)

	make("UIPadding", {
		PaddingLeft = UDim.new(0, 12),
		PaddingRight = UDim.new(0, 12),
		PaddingTop = UDim.new(0, 10),
		PaddingBottom = UDim.new(0, 10),
	}, bubble)

	local body = label(bubble, text, 12, C.text)
	body.Size = UDim2.new(1, 0, 0, 0)
	body.AutomaticSize = Enum.AutomaticSize.Y
	body.TextYAlignment = Enum.TextYAlignment.Top
	body.TextWrapped = true

	scrollToBottom()
end

local function addHistory(text)
	historyCount = historyCount + 1
	local item = make("TextButton", {
		BackgroundColor3 = C.panel,
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 30),
		Text = text,
		TextColor3 = C.muted,
		TextSize = 10,
		Font = Enum.Font.Gotham,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		BorderSizePixel = 0,
		AutoButtonColor = true,
		LayoutOrder = historyCount,
	}, history)
	corner(item, 6)
	make("UIPadding", {
		PaddingLeft = UDim.new(0, 7),
		PaddingRight = UDim.new(0, 5),
	}, item)
end

local function sendMessage()
	local text = input.Text
	if string.match(text, "^%s*$") then
		return
	end

	if welcome.Visible then
		welcome.Visible = false
		addHistory(string.sub(text, 1, 22))
		title.Text = string.sub(text, 1, 34)
	end

	addMessage(text, true)
	input.Text = ""
	addMessage("The chat interface is ready. AI replies are not connected yet; this first version is focused on the GUI.", false)
end

local function newConversation()
	for _, child in ipairs(messages:GetChildren()) do
		if child.Name ~= "UIPadding" and child.Name ~= "UIListLayout" then
			child:Destroy()
		end
	end
	messageCount = 0
	welcome.Visible = true
	title.Text = "New conversation"
	input.Text = ""
end

local function makeSuggestion(caption, value)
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
	corner(button, 7)
	stroke(button)
	button.MouseButton1Click:Connect(function()
		input.Text = value
		input:CaptureFocus()
	end)
end

makeSuggestion("Write a Luau script", "Help me write a Luau script for my Roblox game.")
makeSuggestion("Debug an error", "Help me debug this Roblox Studio error.")
makeSuggestion("Build a UI", "Help me create a Roblox UI.")
makeSuggestion("Explain my code", "Explain this Luau script to me.")

send.MouseButton1Click:Connect(sendMessage)
input.FocusLost:Connect(function(enterPressed)
	if enterPressed then
		sendMessage()
	end
end)
newChat.MouseButton1Click:Connect(newConversation)
openButton.Click:Connect(function()
	widget.Enabled = not widget.Enabled
end)

widget.Enabled = true