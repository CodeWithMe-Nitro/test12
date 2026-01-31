-- KEY
local VALID_KEY = "821UDJD"

-- GUI
local ScreenGui = Instance.new("ScreenGui")
local Frame = Instance.new("Frame")
local TextBox = Instance.new("TextBox")
local TextButton = Instance.new("TextButton")

ScreenGui.Parent = game:GetService("CoreGui")

Frame.Parent = ScreenGui
Frame.Size = UDim2.new(0, 300, 0, 150)
Frame.Position = UDim2.new(0.5, -150, 0.5, -75)
Frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)

TextBox.Parent = Frame
TextBox.Size = UDim2.new(0, 260, 0, 40)
TextBox.Position = UDim2.new(0, 20, 0, 25)
TextBox.PlaceholderText = "Enter Key"
TextBox.Text = ""
TextBox.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
TextBox.TextColor3 = Color3.new(1,1,1)

TextButton.Parent = Frame
TextButton.Size = UDim2.new(0, 260, 0, 40)
TextButton.Position = UDim2.new(0, 20, 0, 80)
TextButton.Text = "Submit"
TextButton.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
TextButton.TextColor3 = Color3.new(1,1,1)

-- BUTTON LOGIC
TextButton.MouseButton1Click:Connect(function()
    if TextBox.Text == VALID_KEY then
        ScreenGui:Destroy()
        loadstring(game:HttpGet("https://api.luarmor.net/files/v4/loaders/1705bd97bd987f2a45c19a337b139991.lua"))()
    else
        TextBox.Text = ""
        TextBox.PlaceholderText = "Wrong Key"
    end
end)
