local Library = {}

function Library:CreateWindow(Bronx Hub)
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "UILibrary"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.Parent = game:GetService("CoreGui")

    local Main = Instance.new("Frame")
    Main.Size = UDim2.new(0, 450, 0, 300)
    Main.Position = UDim2.new(0.5, -225, 0.5, -150)
    Main.BackgroundColor3 = Color3.fromRGB(35,35,35)
    Main.Parent = ScreenGui

    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(1,0,0,35)
    Title.Text = title
    Title.BackgroundTransparency = 1
    Title.TextColor3 = Color3.new(1,1,1)
    Title.Font = Enum.Font.GothamBold
    Title.TextSize = 20
    Title.Parent = Main

    local Container = Instance.new("Frame")
    Container.Size = UDim2.new(1,-10,1,-45)
    Container.Position = UDim2.new(0,5,0,40)
    Container.BackgroundTransparency = 1
    Container.Parent = Main

    local Layout = Instance.new("UIListLayout")
    Layout.Padding = UDim.new(0,5)
    Layout.Parent = Container

    local Window = {}

    function Window:Button(text, callback)
        local Btn = Instance.new("TextButton")
        Btn.Size = UDim2.new(1,0,0,35)
        Btn.Text = text
        Btn.BackgroundColor3 = Color3.fromRGB(55,55,55)
        Btn.TextColor3 = Color3.new(1,1,1)
        Btn.Parent = Container

        Btn.MouseButton1Click:Connect(function()
            if callback then
                callback()
            end
        end)
    end

    function Window:Toggle(text, default, callback)
        local State = default or false

        local Btn = Instance.new("TextButton")
        Btn.Size = UDim2.new(1,0,0,35)
        Btn.Text = text .. ": " .. tostring(State)
        Btn.BackgroundColor3 = Color3.fromRGB(55,55,55)
        Btn.TextColor3 = Color3.new(1,1,1)
        Btn.Parent = Container

        Btn.MouseButton1Click:Connect(function()
            State = not State
            Btn.Text = text .. ": " .. tostring(State)

            if callback then
                callback(State)
            end
        end)
    end

    function Window:Label(text)
        local Label = Instance.new("TextLabel")
        Label.Size = UDim2.new(1,0,0,30)
        Label.Text = text
        Label.BackgroundTransparency = 1
        Label.TextColor3 = Color3.new(1,1,1)
        Label.Parent = Container
    end

    return Window
end

return Library
