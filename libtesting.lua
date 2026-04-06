--// Services 
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local StarterGui = game:GetService("StarterGui")

-- vars
local plr = Players.LocalPlayer
local tweenInfo = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)

local Library = {}

-- Helper functions
function Library:validate(defaults, options)
    options = options or {}
    for i, v in pairs(defaults) do
        if options[i] == nil then
            options[i] = v
        end
    end
    return options
end

function Library:SendNotification(title, text, duration)
    StarterGui:SetCore("SendNotification", {
        Title = title,
        Text = text,
        Duration = duration or 5
    })
end

function Library:tween(object, goal, callback)
    local tween = TweenService:Create(object, tweenInfo, goal)
    if callback then
        tween.Completed:Connect(callback)
    end
    tween:Play()
end

function Library:Init(options)
    options = Library:validate({
        title = "UI Library!",
        keybind = Enum.KeyCode.RightControl,
        visible = false,
        color = Color3.fromRGB(50, 50, 50)
    }, options)

    local GUI = { CurrentTab = nil }

    -- Main GUI
    GUI.MainGUI = Instance.new("ScreenGui", RunService:IsStudio() and plr:WaitForChild("PlayerGui") or CoreGui)
    GUI.MainGUI.Name = "MyLibrary"
    GUI.MainGUI.IgnoreGuiInset = true

    GUI.Main = Instance.new("Frame", GUI.MainGUI)
    GUI.Main.Name = "Main"
    GUI.Main.BackgroundColor3 = options.color
    GUI.Main.BorderSizePixel = 0
    GUI.Main.Size = UDim2.new(0, 526, 0, 337)
    GUI.Main.Position = UDim2.new(0.341, 0, 0.287, 0)
    GUI.Main.Visible = options.visible
    Instance.new("UICorner", GUI.Main).CornerRadius = UDim.new(0, 12)

    -- TopBar
    GUI.TopBar = Instance.new("Frame", GUI.Main)
    GUI.TopBar.Name = "TopBar"
    GUI.TopBar.BackgroundColor3 = options.color
    GUI.TopBar.BorderSizePixel = 0
    GUI.TopBar.Size = UDim2.new(1, 0, 0, 50)
    Instance.new("UICorner", GUI.TopBar)

    -- TopBar Line
    GUI.Line = Instance.new("Frame", GUI.TopBar)
    GUI.Line.BackgroundColor3 = Color3.fromRGB(68, 68, 68)
    GUI.Line.BorderSizePixel = 0
    GUI.Line.Size = UDim2.new(1, 0, 0, 5)
    GUI.Line.Position = UDim2.new(0, 0, 0.887, 0)

    -- Buttons Container
    GUI.Buttons = Instance.new("Frame", GUI.TopBar)
    GUI.Buttons.BackgroundColor3 = options.color
    GUI.Buttons.BorderSizePixel = 0
    GUI.Buttons.Size = UDim2.new(0, 80, 0, 30)
    GUI.Buttons.Position = UDim2.new(0.813, 0, 0.167, 0)
    Instance.new("UICorner", GUI.Buttons)
    local stroke = Instance.new("UIStroke", GUI.Buttons)
    stroke.Thickness = 2.5
    stroke.Color = Color3.fromRGB(68, 68, 68)

    -- Minimize & Close Buttons
    GUI.MinBtn = Instance.new("TextButton", GUI.Buttons)
    GUI.MinBtn.Text = "-"
    GUI.MinBtn.TextColor3 = Color3.fromRGB(201, 201, 201)
    GUI.MinBtn.BackgroundTransparency = 1
    GUI.MinBtn.Size = UDim2.new(0.5, 0, 1, 0)
    GUI.MinBtn.Font = Enum.Font.FredokaOne
    Instance.new("UICorner", GUI.MinBtn).CornerRadius = UDim.new(0, 4)

    GUI.CloseBtn = Instance.new("TextButton", GUI.Buttons)
    GUI.CloseBtn.Text = "X"
    GUI.CloseBtn.TextColor3 = Color3.fromRGB(201, 201, 201)
    GUI.CloseBtn.BackgroundTransparency = 1
    GUI.CloseBtn.Size = UDim2.new(0.5, 0, 1, 0)
    GUI.CloseBtn.Position = UDim2.new(0.5, 0, 0, 0)
    GUI.CloseBtn.Font = Enum.Font.FredokaOne
    Instance.new("UICorner", GUI.CloseBtn).CornerRadius = UDim.new(0, 4)

    -- Title
    GUI.Title = Instance.new("TextLabel", GUI.TopBar)
    GUI.Title.Text = options.title
    GUI.Title.TextColor3 = Color3.fromRGB(255, 255, 255)
    GUI.Title.BackgroundTransparency = 1
    GUI.Title.Size = UDim2.new(0, 154, 0, 27)
    GUI.Title.Position = UDim2.new(0.036, 0, 0.186, 0)
    GUI.Title.TextXAlignment = Enum.TextXAlignment.Left
    GUI.Title.Font = Enum.Font.Ubuntu
    GUI.Title.TextScaled = true
    GUI.Title.TextWrapped = true

    -- Close / Minimize Logic
    GUI.CloseBtn.MouseButton1Click:Connect(function()
        GUI.Main.Visible = false
    end)
    GUI.MinBtn.MouseButton1Click:Connect(function()
        GUI.Main.Visible = not GUI.Main.Visible
        Library:SendNotification("The UI has been toggled", "Press " .. options.keybind.Name .. " to toggle it again.")
    end)

    -- Keybind toggle
    if options.keybind then
        UserInputService.InputBegan:Connect(function(input, gpe)
            if gpe then return end
            if input.KeyCode == options.keybind then
                GUI.Main.Visible = not GUI.Main.Visible
                Library:SendNotification("The UI has been toggled", "Press " .. options.keybind.Name .. " to toggle it again.")
            end
        end)
    end

    -- Navigation frame
    GUI.Navigation = Instance.new("Frame", GUI.Main)
    GUI.Navigation.BackgroundTransparency = 1
    GUI.Navigation.BorderSizePixel = 0
    GUI.Navigation.Size = UDim2.new(1, 0, 0, 285)
    GUI.Navigation.Position = UDim2.new(0, 0, 0.154, 0)

    GUI.SideButtons = Instance.new("Frame", GUI.Navigation)
    GUI.SideButtons.BackgroundTransparency = 1
    GUI.SideButtons.BorderSizePixel = 0
    GUI.SideButtons.Size = UDim2.new(0, 121, 0, 266)
    GUI.SideButtons.Position = UDim2.new(0.022, 0, 0.042, 0)
    Instance.new("UIListLayout", GUI.SideButtons).Padding = UDim.new(0, 4)

    -- Tab creator
    function GUI:CreateTab(tabOptions)
        tabOptions = Library:validate({ title = "Tab", icon = "rbxassetid://126315809462831" }, tabOptions)
        local Tab = { Elements = {} }

        -- Side Button
        local Btn = Instance.new("TextButton", GUI.SideButtons)
        Btn.Text = tabOptions.title
        Btn.Size = UDim2.new(1, 0, 0, 30)
        Btn.Font = Enum.Font.Gotham
        Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        Btn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        Instance.new("UICorner", Btn)
        local stroke = Instance.new("UIStroke", Btn)
        stroke.Color = Color3.fromRGB(68, 68, 68)
        stroke.Thickness = 1.5

        Btn.MouseButton1Click:Connect(function()
            if GUI.CurrentTab and GUI.CurrentTab.Frame then
                GUI.CurrentTab.Frame.Visible = false
            end
            GUI.CurrentTab = Tab
            Tab.Frame.Visible = true
        end)

        -- Tab Frame
        Tab.Frame = Instance.new("Frame", GUI.Navigation)
        Tab.Frame.BackgroundTransparency = 1
        Tab.Frame.BorderSizePixel = 0
        Tab.Frame.Size = UDim2.new(0, 390, 0, 266)
        Tab.Frame.Position = UDim2.new(0.212, 0, 0.042, 0)
        Tab.Frame.Visible = false

        -- UIList for elements
        Tab.ListLayout = Instance.new("UIListLayout", Tab.Frame)
        Tab.ListLayout.Padding = UDim.new(0, 6)

        -- Element creators
        function Tab:Button(options)
            options = Library:validate({ title = "Button", callback = function() end }, options)
            local BtnFrame = Instance.new("TextButton", Tab.Frame)
            BtnFrame.Text = options.title
            BtnFrame.Size = UDim2.new(1, 0, 0, 30)
            BtnFrame.Font = Enum.Font.Gotham
            BtnFrame.TextColor3 = Color3.fromRGB(255, 255, 255)
            BtnFrame.BackgroundColor3 = Color3.fromRGB(68, 68, 68)
            Instance.new("UICorner", BtnFrame)

            BtnFrame.MouseButton1Click:Connect(function()
                options.callback()
            end)
            table.insert(Tab.Elements, BtnFrame)
            return BtnFrame
        end

        function Tab:Toggle(options)
            options = Library:validate({ title = "Toggle", default = false, callback = function() end }, options)
            local ToggleFrame = Instance.new("TextButton", Tab.Frame)
            ToggleFrame.Text = options.title .. ": " .. tostring(options.default)
            ToggleFrame.Size = UDim2.new(1, 0, 0, 30)
            ToggleFrame.Font = Enum.Font.Gotham
            ToggleFrame.TextColor3 = Color3.fromRGB(255, 255, 255)
            ToggleFrame.BackgroundColor3 = Color3.fromRGB(68, 68, 68)
            Instance.new("UICorner", ToggleFrame)

            local state = options.default
            ToggleFrame.MouseButton1Click:Connect(function()
                state = not state
                ToggleFrame.Text = options.title .. ": " .. tostring(state)
                options.callback(state)
            end)
            table.insert(Tab.Elements, ToggleFrame)
            return ToggleFrame
        end

        function Tab:Slider(options)
            options = Library:validate({
                title = "Slider",
                min = 0,
                max = 100,
                default = 50,
                callback = function(value) end
            }, options)
            local SliderFrame = Instance.new("Frame", Tab.Frame)
            SliderFrame.Size = UDim2.new(1, 0, 0, 30)
            SliderFrame.BackgroundColor3 = Color3.fromRGB(68, 68, 68)
            Instance.new("UICorner", SliderFrame)

            local SliderLabel = Instance.new("TextLabel", SliderFrame)
            SliderLabel.Text = options.title .. ": " .. tostring(options.default)
            SliderLabel.BackgroundTransparency = 1
            SliderLabel.Size = UDim2.new(1, 0, 1, 0)
            SliderLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
            SliderLabel.Font = Enum.Font.Gotham
            SliderLabel.TextXAlignment = Enum.TextXAlignment.Left

            -- Input logic
            local dragging = false
            SliderFrame.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 then
                    dragging = true
                end
            end)
            UserInputService.InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 then
                    dragging = false
                end
            end)
            UserInputService.InputChanged:Connect(function(input)
                if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
                    local relative = math.clamp((input.Position.X - SliderFrame.AbsolutePosition.X) / SliderFrame.AbsoluteSize.X, 0, 1)
                    local value = math.floor(relative * (options.max - options.min) + options.min)
                    SliderLabel.Text = options.title .. ": " .. tostring(value)
                    options.callback(value)
                end
            end)
            table.insert(Tab.Elements, SliderFrame)
            return SliderFrame
        end

        function Tab:TextBox(options)
            options = Library:validate({
                title = "TextBox",
                placeholder = "",
                callback = function(txt) end
            }, options)
            local BoxFrame = Instance.new("Frame", Tab.Frame)
            BoxFrame.Size = UDim2.new(1, 0, 0, 30)
            BoxFrame.BackgroundColor3 = Color3.fromRGB(68, 68, 68)
            Instance.new("UICorner", BoxFrame)

            local Box = Instance.new("TextBox", BoxFrame)
            Box.PlaceholderText = options.placeholder
            Box.BackgroundTransparency = 1
            Box.Size = UDim2.new(1, 0, 1, 0)
            Box.TextColor3 = Color3.fromRGB(255, 255, 255)
            Box.Font = Enum.Font.Gotham
            Box.ClearTextOnFocus = false

            Box.FocusLost:Connect(function()
                options.callback(Box.Text)
            end)
            table.insert(Tab.Elements, BoxFrame)
            return BoxFrame
        end

        function Tab:Label(options)
            options = Library:validate({ Text = "Label" }, options)
            local lbl = Instance.new("TextLabel", Tab.Frame)
            lbl.Text = options.Text
            lbl.BackgroundTransparency = 1
            lbl.Size = UDim2.new(1, 0, 0, 20)
            lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
            lbl.Font = Enum.Font.Gotham
            lbl.TextXAlignment = Enum.TextXAlignment.Left
            table.insert(Tab.Elements, lbl)
            return lbl
        end

        return Tab
    end

    return GUI
end

return Library
