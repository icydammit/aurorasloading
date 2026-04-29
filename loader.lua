--// AURORA NOTIFIER FINAL COMPLETE

local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
ScreenGui.Name = "Aurora_Final_Complete"

local UIS = game:GetService("UserInputService")

--========================
-- DRAG
--========================
local function dragify(Frame)
    local dragging, startPos, startInput

    Frame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            startInput = input.Position
            startPos = Frame.Position
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local delta = input.Position - startInput
            Frame.Position = UDim2.new(
                startPos.X.Scale,
                startPos.X.Offset + delta.X,
                startPos.Y.Scale,
                startPos.Y.Offset + delta.Y
            )
        end
    end)

    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
end

--========================
-- MAIN
--========================
local Main = Instance.new("Frame", ScreenGui)
Main.Size = UDim2.new(0, 820, 0, 420)
Main.Position = UDim2.new(0.2,0,0.2,0)
Main.BackgroundColor3 = Color3.fromRGB(10,10,22)
Instance.new("UICorner", Main)
dragify(Main)

--========================
-- SIDEBAR
--========================
local Left = Instance.new("Frame", Main)
Left.Size = UDim2.new(0, 230, 1, 0)
Left.BackgroundColor3 = Color3.fromRGB(15,15,30)
Instance.new("UICorner", Left)

local Title = Instance.new("TextLabel", Left)
Title.Size = UDim2.new(1,0,0,80)
Title.Text = "AURORA\nNOTIFIER"
Title.TextColor3 = Color3.fromRGB(170,120,255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 20
Title.BackgroundTransparency = 1

local function Tab(text,color,y)
    local b = Instance.new("TextButton", Left)
    b.Size = UDim2.new(1,-30,0,55)
    b.Position = UDim2.new(0,15,0,y)
    b.Text = text
    b.BackgroundColor3 = color
    b.TextColor3 = Color3.new(1,1,1)
    b.Font = Enum.Font.GothamBold
    Instance.new("UICorner", b)
end

Tab("KINGRANGE", Color3.fromRGB(255,180,0), 100)
Tab("HIGHRANGE", Color3.fromRGB(60,220,140), 165)
Tab("MIDRANGE", Color3.fromRGB(40,90,160), 230)

local Discord = Instance.new("Frame", Left)
Discord.Size = UDim2.new(1,-30,0,60)
Discord.Position = UDim2.new(0,15,1,-80)
Discord.BackgroundColor3 = Color3.fromRGB(20,20,40)
Instance.new("UICorner", Discord)

local dText = Instance.new("TextLabel", Discord)
dText.Size = UDim2.new(1,0,1,0)
dText.Text = "Join Discord\n discord.gg/AuroraNotifier"
dText.BackgroundTransparency = 1
dText.TextColor3 = Color3.fromRGB(130,130,255)

--========================
-- RIGHT PANEL
--========================
local Right = Instance.new("Frame", Main)
Right.Size = UDim2.new(1,-240,1,0)
Right.Position = UDim2.new(0,240,0,0)
Right.BackgroundTransparency = 1

--========================
-- TOPBAR
--========================
local TopBar = Instance.new("Frame", Right)
TopBar.Size = UDim2.new(1,0,0,50)
TopBar.BackgroundColor3 = Color3.fromRGB(15,15,30)
Instance.new("UICorner", TopBar)

-- SETTINGS
local SettingsBtn = Instance.new("TextButton", TopBar)
SettingsBtn.Size = UDim2.new(0,110,0,32)
SettingsBtn.Position = UDim2.new(0,10,0.5,-16)
SettingsBtn.Text = "⚙ SETTINGS"
SettingsBtn.BackgroundColor3 = Color3.fromRGB(40,40,60)
SettingsBtn.TextColor3 = Color3.fromRGB(180,120,255)
SettingsBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", SettingsBtn)

-- CLEAR
local Clear = Instance.new("TextButton", TopBar)
Clear.Size = UDim2.new(0,80,0,32)
Clear.Position = UDim2.new(0,130,0.5,-16)
Clear.Text = "CLEAR"
Clear.BackgroundColor3 = Color3.fromRGB(30,30,50)
Clear.TextColor3 = Color3.fromRGB(220,220,220)
Clear.Font = Enum.Font.GothamBold
Instance.new("UICorner", Clear)

-- AUTO
local Auto = Instance.new("TextButton", TopBar)
Auto.Size = UDim2.new(0,120,0,32)
Auto.Position = UDim2.new(0,220,0.5,-16)
Auto.Text = "AUTO: ON"
Auto.BackgroundColor3 = Color3.fromRGB(60,200,120)
Auto.Font = Enum.Font.GothamBold
Instance.new("UICorner", Auto)

local autoState = true
Auto.MouseButton1Click:Connect(function()
    autoState = not autoState
    Auto.Text = autoState and "AUTO: ON" or "AUTO: OFF"
end)

-- MINIMIZE
local Min = Instance.new("TextButton", TopBar)
Min.Size = UDim2.new(0,35,0,32)
Min.Position = UDim2.new(1,-80,0.5,-16)
Min.Text = "-"
Min.BackgroundColor3 = Color3.fromRGB(40,40,60)
Instance.new("UICorner", Min)

-- CLOSE
local Close = Instance.new("TextButton", TopBar)
Close.Size = UDim2.new(0,35,0,32)
Close.Position = UDim2.new(1,-40,0.5,-16)
Close.Text = "X"
Close.BackgroundColor3 = Color3.fromRGB(180,60,60)
Instance.new("UICorner", Close)

--========================
-- SETTINGS PANEL (REAL)
--========================
local Settings = Instance.new("Frame", Main)
Settings.Size = UDim2.new(0,400,0,250)
Settings.Position = UDim2.new(0.5,-200,0.5,-125)
Settings.BackgroundColor3 = Color3.fromRGB(20,20,40)
Settings.Visible = false
Instance.new("UICorner", Settings)
dragify(Settings)

local layout = Instance.new("UIListLayout", Settings)
layout.Padding = UDim.new(0,12)

local padding = Instance.new("UIPadding", Settings)
padding.PaddingTop = UDim.new(0,10)
padding.PaddingLeft = UDim.new(0,15)

local function Toggle(text, default)
    local frame = Instance.new("Frame", Settings)
    frame.Size = UDim2.new(1,-20,0,40)
    frame.BackgroundColor3 = Color3.fromRGB(25,25,45)
    Instance.new("UICorner", frame)

    local label = Instance.new("TextLabel", frame)
    label.Size = UDim2.new(0.6,0,1,0)
    label.Text = text
    label.BackgroundTransparency = 1
    label.TextColor3 = Color3.new(1,1,1)

    local btn = Instance.new("TextButton", frame)
    btn.Size = UDim2.new(0,70,0,28)
    btn.Position = UDim2.new(1,-80,0.5,-14)
    btn.BackgroundColor3 = default and Color3.fromRGB(60,200,120) or Color3.fromRGB(60,60,70)
    btn.Text = default and "ON" or "OFF"
    Instance.new("UICorner", btn)

    local state = default
    btn.MouseButton1Click:Connect(function()
        state = not state
        btn.Text = state and "ON" or "OFF"
    end)
end

Toggle("Notifications", true)
Toggle("Auto Join", true)
Toggle("Sound", false)

local interval = Instance.new("TextLabel", Settings)
interval.Size = UDim2.new(1,-20,0,40)
interval.BackgroundColor3 = Color3.fromRGB(25,25,45)
interval.Text = "Refresh Interval: 15s"
interval.TextColor3 = Color3.new(1,1,1)
Instance.new("UICorner", interval)

SettingsBtn.MouseButton1Click:Connect(function()
    Settings.Visible = not Settings.Visible
end)

--========================
-- MINIMIZE SYSTEM (A BUTTON)
--========================
local OpenBtn = Instance.new("TextButton", ScreenGui)
OpenBtn.Size = UDim2.new(0,50,0,50)
OpenBtn.Position = UDim2.new(0,20,1,-70)
OpenBtn.Text = "A"
OpenBtn.BackgroundColor3 = Color3.fromRGB(170,120,255)
OpenBtn.TextColor3 = Color3.new(1,1,1)
OpenBtn.Font = Enum.Font.GothamBold
OpenBtn.TextSize = 20
OpenBtn.Visible = false
Instance.new("UICorner", OpenBtn)

local function hideUI()
    Main.Visible = false
    OpenBtn.Visible = true
end

local function showUI()
    Main.Visible = true
    OpenBtn.Visible = false
end

Min.MouseButton1Click:Connect(hideUI)
Close.MouseButton1Click:Connect(hideUI)
OpenBtn.MouseButton1Click:Connect(showUI)

--========================
-- LIST
--========================
local Scroll = Instance.new("ScrollingFrame", Right)
Scroll.Position = UDim2.new(0,0,0,60)
Scroll.Size = UDim2.new(1,0,1,-60)
Scroll.BackgroundTransparency = 1

local Layout = Instance.new("UIListLayout", Scroll)
Layout.Padding = UDim.new(0,12)

local function Card(title,value)
    local card = Instance.new("Frame", Scroll)
    card.Size = UDim2.new(1,-10,0,80)
    card.BackgroundColor3 = Color3.fromRGB(18,18,35)
    Instance.new("UICorner", card)

    local txt = Instance.new("TextLabel", card)
    txt.Position = UDim2.new(0,20,0,0)
    txt.Size = UDim2.new(0.5,0,1,0)
    txt.Text = title.."\n"..value
    txt.BackgroundTransparency = 1
    txt.TextColor3 = Color3.new(1,1,1)

    local status = Instance.new("TextLabel", card)
    status.Size = UDim2.new(0,100,0,32)
    status.Position = UDim2.new(1,-220,0.5,-16)
    status.Text = "ONLINE"
    status.BackgroundColor3 = Color3.fromRGB(30,140,70)
    Instance.new("UICorner", status)

    local join = Instance.new("TextButton", card)
    join.Size = UDim2.new(0,100,0,36)
    join.Position = UDim2.new(1,-110,0.5,-18)
    join.Text = "JOIN"
    join.BackgroundColor3 = Color3.fromRGB(255,180,0)
    Instance.new("UICorner", join)
end
