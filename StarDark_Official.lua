local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "StarDark_Official_Final"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local isDragging, isResizing = false, false
local dragStart, startPos, startSize

local icon = Instance.new("ImageButton", gui)
icon.Size = UDim2.fromOffset(70, 70)
icon.Position = UDim2.new(0, 30, 0.5, -35)
icon.Image = "rbxassetid://98367843359301"
icon.BackgroundTransparency = 1
icon.ZIndex = 10

local main = Instance.new("Frame", gui)
main.Size = UDim2.fromOffset(550, 380)
main.Position = UDim2.new(0.5, 0, 0.5, 0)
main.AnchorPoint = Vector2.new(0.5, 0.5)
main.BackgroundColor3 = Color3.fromRGB(5, 5, 10)
main.Visible = false
main.BorderSizePixel = 0
main.ClipsDescendants = true

local corner = Instance.new("UICorner", main)
corner.CornerRadius = UDim.new(0, 15)

local stroke = Instance.new("UIStroke", main)
stroke.Thickness = 3
stroke.Color = Color3.fromRGB(0, 255, 255)

local titleBar = Instance.new("Frame", main)
titleBar.Size = UDim2.new(1, 0, 0, 45)
titleBar.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
titleBar.BorderSizePixel = 0

local titleText = Instance.new("TextLabel", titleBar)
titleText.Size = UDim2.new(1, -20, 1, 0)
titleText.Position = UDim2.fromOffset(15, 0)
titleText.Text = "STAR DARK <font color='#00FFFF'>OFFICIAL</font>"
titleText.RichText = true
titleText.TextColor3 = Color3.new(1, 1, 1)
titleText.Font = Enum.Font.GothamBold
titleText.TextSize = 18
titleText.TextXAlignment = Enum.TextXAlignment.Left
titleText.BackgroundTransparency = 1

local creatorText = Instance.new("TextLabel", titleBar)
creatorText.Size = UDim2.new(1, -20, 1, 0)
creatorText.Position = UDim2.fromOffset(-15, 0)
creatorText.Text = "Created by serversidet-ux"
creatorText.TextColor3 = Color3.fromRGB(150, 150, 150)
creatorText.Font = Enum.Font.Gotham
creatorText.TextSize = 12
creatorText.TextXAlignment = Enum.TextXAlignment.Right
creatorText.BackgroundTransparency = 1

local editor = Instance.new("TextBox", main)
editor.Size = UDim2.new(1, -30, 1, -130)
editor.Position = UDim2.fromOffset(15, 60)
editor.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
editor.TextColor3 = Color3.fromRGB(0, 255, 180)
editor.TextSize = 15
editor.Font = Enum.Font.Code
editor.MultiLine = true
editor.ClearTextOnFocus = false
editor.TextXAlignment = Enum.TextXAlignment.Left
editor.TextYAlignment = Enum.TextYAlignment.Top
editor.Text = "-- StarDark Official\nprint('System Ready')"
Instance.new("UICorner", editor).CornerRadius = UDim.new(0, 10)

local resizer = Instance.new("ImageButton", main)
resizer.Size = UDim2.fromOffset(25, 25)
resizer.Position = UDim2.new(1, -25, 1, -25)
resizer.Image = "rbxassetid://131333941"
resizer.BackgroundTransparency = 1
resizer.ImageColor3 = Color3.fromRGB(0, 255, 255)

titleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        isDragging = true
        dragStart = input.Position
        startPos = main.Position
    end
end)

resizer.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        isResizing = true
        dragStart = input.Position
        startSize = main.Size
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if isDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    elseif isResizing and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        main.Size = UDim2.fromOffset(math.clamp(startSize.X.Offset + delta.X, 350, 1000), math.clamp(startSize.Y.Offset + delta.Y, 250, 800))
    end
end)

UserInputService.InputEnded:Connect(function() isDragging, isResizing = false, false end)

local function createBtn(text, xPos, color)
    local b = Instance.new("TextButton", main)
    b.Size = UDim2.new(0.46, 0, 0, 45)
    b.Position = UDim2.new(xPos, 0, 1, -60)
    b.BackgroundColor3 = color
    b.Text = text
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 18
    Instance.new("UICorner", b)
    
    b.MouseButton1Down:Connect(function()
        b:TweenSize(UDim2.new(0.44, 0, 0, 40), "Out", "Quad", 0.1, true)
    end)
    b.MouseButton1Up:Connect(function()
        b:TweenSize(UDim2.new(0.46, 0, 0, 45), "Out", "Quad", 0.1, true)
    end)
    return b
end

local exec = createBtn("EXECUTE", 0.03, Color3.fromRGB(0, 120, 255))
local clr = createBtn("CLEAR", 0.51, Color3.fromRGB(30, 30, 35))

icon.MouseButton1Click:Connect(function()
    if not main.Visible then
        main.Visible = true
        main.Size = UDim2.fromOffset(0, 0)
        main:TweenSize(UDim2.fromOffset(550, 380), "Out", "Back", 0.5, true)
    else
        main:TweenSize(UDim2.fromOffset(0, 0), "In", "Back", 0.4, true, function() main.Visible = false end)
    end
end)

exec.MouseButton1Click:Connect(function() loadstring(editor.Text)() end)
clr.MouseButton1Click:Connect(function() editor.Text = "" end)
