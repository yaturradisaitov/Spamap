local ScreenGui = Instance.new("ScreenGui")
local Main = Instance.new("Frame")
local Header = Instance.new("Frame")
local SpamAllBtn = Instance.new("TextButton")
local SearchBox = Instance.new("TextBox")
local PlayerScroll = Instance.new("ScrollingFrame")
local UIListLayout = Instance.new("UIListLayout")

-- [РЎРРЎРўР•РњРђ РџР•Р Р•РўРђРЎРљРР’РђРќРРЇ Р”Р›РЇ РўР•Р›Р•Р¤РћРќРђ]
local UserInputService = game:GetService("UserInputService")
local dragging, dragInput, dragStart, startPos

local function update(input)
    local delta = input.Position - dragStart
    Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

Main.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
        
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

Main.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        update(input)
    end
end)

-- [ANTI-AFK]
local VirtualUser = game:GetService("VirtualUser")
game:GetService("Players").LocalPlayer.Idled:Connect(function()
    VirtualUser:CaptureController()
    VirtualUser:ClickButton2(Vector2.new())
end)

-- [РћРЎРќРћР’РќРћР™ Р“Р РђР¤РР§Р•РЎРљРР™ РРќРўР•Р Р¤Р•Р™РЎ]
ScreenGui.Parent = game.CoreGui
Main.Name = "AP_Ultra_Spammer_Mobile"
Main.Parent = ScreenGui
Main.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Main.Position = UDim2.new(0.5, -160, 0.5, -200)
Main.Size = UDim2.new(0, 320, 0, 440)
Main.ClipsDescendants = true

Header.Parent = Main
Header.Size = UDim2.new(1, 0, 0, 80)
Header.BackgroundColor3 = Color3.fromRGB(35, 35, 35)

SpamAllBtn.Parent = Header
SpamAllBtn.Size = UDim2.new(1, -20, 0, 30)
SpamAllBtn.Position = UDim2.new(0, 10, 0, 8)
SpamAllBtn.Text = "SPAM ALL SERVER"
SpamAllBtn.BackgroundColor3 = Color3.fromRGB(255, 85, 0)
SpamAllBtn.TextColor3 = Color3.new(1, 1, 1)
local BtnCornerAll = Instance.new("UICorner")
BtnCornerAll.CornerRadius = UDim.new(0, 6)
BtnCornerAll.Parent = SpamAllBtn

SearchBox.Parent = Header
SearchBox.Size = UDim2.new(1, -20, 0, 25)
SearchBox.Position = UDim2.new(0, 10, 0, 45)
SearchBox.PlaceholderText = "РџРѕРёСЃРє РїРѕ РЅРёРєСѓ..."
SearchBox.Text = ""
SearchBox.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
SearchBox.TextColor3 = Color3.new(1, 1, 1)
local SearchCorner = Instance.new("UICorner")
SearchCorner.CornerRadius = UDim.new(0, 4)
SearchCorner.Parent = SearchBox

PlayerScroll.Parent = Main
PlayerScroll.Size = UDim2.new(1, -10, 1, -90)
PlayerScroll.Position = UDim2.new(0, 5, 0, 85)
PlayerScroll.BackgroundTransparency = 1
PlayerScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
PlayerScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y

UIListLayout.Parent = PlayerScroll
UIListLayout.Padding = UDim.new(0, 5)

local apCommands = {"ragdoll", "tiny", "rocket", "jail", "morph", "jumpscare", "inverse", "balloon"}
local loopingPlayers = {}

local function sendCmd(cmd, target)
    game:GetService("ReplicatedStorage").DefaultChatSystemChatEvents.SayMessageRequest:FireServer(";"..cmd.." "..target, "All")
end

-- РљРЅРѕРїРєР° Р·Р°РєСЂС‹С‚РёСЏ РґР»СЏ С‚РµР»РµС„РѕРЅР° (РЅРµРІРёРґРёРјР°СЏ РєРЅРѕРїРєР° РІ СѓРіР»Сѓ)
local CloseBtn = Instance.new("TextButton")
CloseBtn.Parent = Main
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Position = UDim2.new(1, -35, 0, 5)
CloseBtn.Text = "X"
CloseBtn.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
CloseBtn.TextColor3 = Color3.new(1, 1, 1)
local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(1, 0)
CloseCorner.Parent = CloseBtn

CloseBtn.MouseButton1Click:Connect(function()
    Main.Visible = false
end)

-- [Р¤РЈРќРљР¦РР РљРћРњРђРќР”]
local function startLoop(targetName, button)
    loopingPlayers[targetName] = true
    button.Text = "STOP"
    button.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
    task.spawn(function()
        while loopingPlayers[targetName] do
            for _, cmd in pairs(apCommands) do
                if not loopingPlayers[targetName] then break end
                sendCmd(cmd, targetName)
                task.wait(0.4)
            end
        end
    end)
end

local function stopLoop(targetName, button)
    loopingPlayers[targetName] = nil
    button.Text = "LOOP SPAM"
    button.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
end

SpamAllBtn.MouseButton1Click:Connect(function()
    for _, p in pairs(game.Players:GetPlayers()) do
        if p ~= game.Players.LocalPlayer then
            task.spawn(function()
                for _, cmd in pairs(apCommands) do
                    sendCmd(cmd, p.Name)
                    task.wait(0.2)
                end
            end)
        end
    end
end)

local function createRow(player)
    local Row = Instance.new("Frame")
    local Avatar = Instance.new("ImageLabel")
    local NameLabel = Instance.new("TextLabel")
    local ActionBtn = Instance.new("TextButton")
    
    Row.Parent = PlayerScroll
    Row.Size = UDim2.new(1, -10, 0, 60)
    Row.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    local RowCorner = Instance.new("UICorner")
    RowCorner.Parent = Row

    Avatar.Parent = Row
    Avatar.Size = UDim2.new(0, 50, 0, 50)
    Avatar.Position = UDim2.new(0, 5, 0, 5)
    Avatar.Image = "rbxthumb://type=AvatarHeadShot&id="..player.UserId.."&w=150&h=150"
    local AvCorner = Instance.new("UICorner")
    AvCorner.CornerRadius = UDim.new(1, 0)
    AvCorner.Parent = Avatar

    NameLabel.Parent = Row
    NameLabel.Size = UDim2.new(0, 130, 1, 0)
    NameLabel.Position = UDim2.new(0, 65, 0, 0)
    NameLabel.Text = player.Name
    NameLabel.TextColor3 = Color3.new(1, 1, 1)
    NameLabel.TextXAlignment = Enum.TextXAlignment.Left
    NameLabel.BackgroundTransparency = 1

    ActionBtn.Parent = Row
    ActionBtn.Size = UDim2.new(0, 90, 0, 35)
    ActionBtn.Position = UDim2.new(1, -100, 0, 12)
    ActionBtn.Text = "LOOP SPAM"
    ActionBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
    ActionBtn.TextColor3 = Color3.new(1, 1, 1)
    local BtnCorner = Instance.new("UICorner")
    BtnCorner.Parent = ActionBtn

    ActionBtn.MouseButton1Click:Connect(function()
        if loopingPlayers[player.Name] then stopLoop(player.Name, ActionBtn) else startLoop(player.Name, ActionBtn) end
    end)
end

local function refresh()
    local search = SearchBox.Text:lower()
    for _, v in pairs(PlayerScroll:GetChildren()) do if v:IsA("Frame") then v:Destroy() end end
    for _, p in pairs(game.Players:GetPlayers()) do
        if p ~= game.Players.LocalPlayer and (p.Name:lower():find(search) or p.DisplayName:lower():find(search)) then
            createRow(p)
        end
    end
end

SearchBox:GetPropertyChangedSignal("Text"):Connect(refresh)
refresh()
game.Players.PlayerAdded:Connect(refresh)
game.Players.PlayerRemoving:Connect(refresh)

