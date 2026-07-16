local CorrectKey = "Nghiepiulenh" -- Đã đổi Key thành Nghiepiulenh theo yêu cầu của bạn

-- 1. GIAO DIỆN NHẬP KEY
local ScreenGui = Instance.new("ScreenGui", game:GetService("CoreGui"))
local KeyFrame = Instance.new("Frame", ScreenGui)
local TextBox = Instance.new("TextBox", KeyFrame)
local SubmitBtn = Instance.new("TextButton", KeyFrame)
local Title = Instance.new("TextLabel", KeyFrame)
local UICorner = Instance.new("UICorner", KeyFrame)
local UICorner2 = Instance.new("UICorner", TextBox)
local UICorner3 = Instance.new("UICorner", SubmitBtn)

KeyFrame.Size = UDim2.new(0, 300, 0, 160)
KeyFrame.Position = UDim2.new(0.5, -150, 0.5, -80)
KeyFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
KeyFrame.Active = true
KeyFrame.Draggable = true
UICorner.CornerRadius = UDim.new(0, 10)

Title.Text = "Nghiepiulenh Hub - Nhập Key"
Title.Size = UDim2.new(1, 0, 0, 45)
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.SourceSansBold
Title.TextSize = 18

TextBox.PlaceholderText = "Nhập Key tại đây..."
TextBox.Size = UDim2.new(0.85, 0, 0, 35)
TextBox.Position = UDim2.new(0.075, 0, 0.35, 0)
TextBox.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
TextBox.TextSize = 15
TextBox.Font = Enum.Font.SourceSans
UICorner2.CornerRadius = UDim.new(0, 6)

SubmitBtn.Text = "XÁC NHẬN"
SubmitBtn.Size = UDim2.new(0.85, 0, 0, 35)
SubmitBtn.Position = UDim2.new(0.075, 0, 0.65, 0)
SubmitBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
SubmitBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
SubmitBtn.Font = Enum.Font.SourceSansBold
SubmitBtn.TextSize = 16
UICorner3.CornerRadius = UDim.new(0, 6)

-- 2. GIAO DIỆN CHÍNH (Sau khi nhập đúng Key)
local function TargetLoaded()
    local MainGui = Instance.new("ScreenGui", game:GetService("CoreGui"))
    MainGui.Name = "NghiepiulenhMain"

    -- Khung Menu To
    local MenuFrame = Instance.new("Frame", MainGui)
    MenuFrame.Size = UDim2.new(0, 350, 0, 250)
    MenuFrame.Position = UDim2.new(0.5, -175, 0.5, -125)
    MenuFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    MenuFrame.Active = true
    MenuFrame.Draggable = true
    local MenuCorner = Instance.new("UICorner", MenuFrame)
    MenuCorner.CornerRadius = UDim.new(0, 12)

    -- Thanh tiêu đề
    local Header = Instance.new("TextLabel", MenuFrame)
    Header.Text = "  Nghiepiulenh Hub"
    Header.Size = UDim2.new(1, -40, 0, 40)
    Header.TextColor3 = Color3.fromRGB(255, 255, 255)
    Header.Font = Enum.Font.SourceSansBold
    Header.TextSize = 18
    Header.TextXAlignment = Enum.TextXAlignment.Left
    Header.BackgroundTransparency = 1

    -- Nút Đóng [X] (Sẽ thu nhỏ thành nút "Nghiep")
    local CloseBtn = Instance.new("TextButton", MenuFrame)
    CloseBtn.Text = "X"
    CloseBtn.Size = UDim2.new(0, 30, 0, 30)
    CloseBtn.Position = UDim2.new(1, -35, 0, 5)
    CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
    CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    CloseBtn.Font = Enum.Font.SourceSansBold
    CloseBtn.TextSize = 16
    local CloseCorner = Instance.new("UICorner", CloseBtn)
    CloseCorner.CornerRadius = UDim.new(0, 6)

    -- Nút tròn thu nhỏ "Nghiep"
    local MiniButton = Instance.new("TextButton", MainGui)
    MiniButton.Name = "NghiepMini"
    MiniButton.Size = UDim2.new(0, 60, 0, 60)
    MiniButton.Position = UDim2.new(0.05, 0, 0.2, 0)
    MiniButton.BackgroundColor3 = Color3.fromRGB(0, 255, 120)
    MiniButton.Text = "Nghiep"
    MiniButton.TextColor3 = Color3.fromRGB(0, 0, 0)
    MiniButton.Font = Enum.Font.SourceSansBold
    MiniButton.TextSize = 14
    MiniButton.Visible = false
    MiniButton.Active = true
    MiniButton.Draggable = true
    local MiniCorner = Instance.new("UICorner", MiniButton)
    MiniCorner.CornerRadius = UDim.new(1, 0)

    -- Sự kiện thu nhỏ / phóng to menu
    CloseBtn.MouseButton1Click:Connect(function()
        MenuFrame.Visible = false
        MiniButton.Visible = true
    end)

    MiniButton.MouseButton1Click:Connect(function()
        MenuFrame.Visible = true
        MiniButton.Visible = false
    end)

    -- KHU VỰC CÁC NÚT TÍNH NĂNG CHÍNH
    local ContentFrame = Instance.new("Frame", MenuFrame)
    ContentFrame.Size = UDim2.new(1, -20, 1, -50)
    ContentFrame.Position = UDim2.new(0, 10, 0, 45)
    ContentFrame.BackgroundTransparency = 1

    -- Nút Bật/Tắt Auto Aimlock
    local AimToggle = Instance.new("TextButton", ContentFrame)
    AimToggle.Size = UDim2.new(1, 0, 0, 35)
    AimToggle.Position = UDim2.new(0, 0, 0, 0)
    AimToggle.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    AimToggle.Text = "Bật Auto Aimlock: TẮT"
    AimToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
    AimToggle.Font = Enum.Font.SourceSansBold
    AimToggle.TextSize = 15
    local C1 = Instance.new("UICorner", AimToggle)

    -- Nút Bật/Tắt Box ESP
    local ESPToggle = Instance.new("TextButton", ContentFrame)
    ESPToggle.Size = UDim2.new(1, 0, 0, 35)
    ESPToggle.Position = UDim2.new(0, 0, 0, 45)
    ESPToggle.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    ESPToggle.Text = "Bật Box ESP (Khung Đỏ): TẮT"
    ESPToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
    ESPToggle.Font = Enum.Font.SourceSansBold
    ESPToggle.TextSize = 15
    local C2 = Instance.new("UICorner", ESPToggle)

    -- Nút Bật/Tắt Vòng tròn POV (FOV Circle)
    local FOVToggle = Instance.new("TextButton", ContentFrame)
    FOVToggle.Size = UDim2.new(1, 0, 0, 35)
    FOVToggle.Position = UDim2.new(0, 0, 0, 90)
    FOVToggle.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    FOVToggle.Text = "Hiện Vòng Tròn POV: TẮT"
    FOVToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
    FOVToggle.Font = Enum.Font.SourceSansBold
    FOVToggle.TextSize = 15
    local C3 = Instance.new("UICorner", FOVToggle)

    -- Nút tăng giảm kích thước Vòng POV
    local FOVSizeBtn = Instance.new("TextButton", ContentFrame)
    FOVSizeBtn.Size = UDim2.new(1, 0, 0, 35)
    FOVSizeBtn.Position = UDim2.new(0, 0, 0, 135)
    FOVSizeBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    FOVSizeBtn.Text = "Kích thước POV: 100"
    FOVSizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    FOVSizeBtn.Font = Enum.Font.SourceSansBold
    FOVSizeBtn.TextSize = 15
    local C4 = Instance.new("UICorner", FOVSizeBtn)

    ----------------------------------------------------
    -- LOGIC HOẠT ĐỘNG CỦA CÁC TÍNH NĂNG --
    ----------------------------------------------------
    local AimActive = false
    local ESPEnabled = false
    local FOVVisible = false
    local FOVRadius = 100
    local Camera = workspace.CurrentCamera
    local LocalPlayer = game.Players.LocalPlayer

    -- Vẽ vòng tròn POV bằng Drawing API
    local FOVCircle = Drawing.new("Circle")
    FOVCircle.Thickness = 2
    FOVCircle.Color = Color3.fromRGB(255, 255, 255)
    FOVCircle.Filled = false
    FOVCircle.Transparency = 1
    FOVCircle.Visible = false

    -- Hàm quét đối thủ gần nhất trong vòng POV
    local function GetClosestPlayer()
        local ClosestPlayer = nil
        local ShortestDistance = math.huge
        for _, v in pairs(game.Players:GetPlayers()) do
            if v ~= LocalPlayer and v.Character and v.Character:FindFirstChild("Head") and v.Character:FindFirstChildOfClass("Humanoid") and v.Character:FindFirstChildOfClass("Humanoid").Health > 0 then
                local ViewportPosition, OnScreen = Camera:WorldToViewportPoint(v.Character.Head.Position)
                if OnScreen then
                    local MouseLocation = game:GetService("UserInputService"):GetMouseLocation()
                    local Distance = (Vector2.new(ViewportPosition.X, ViewportPosition.Y) - MouseLocation).Magnitude
                    
                    if Distance < FOVRadius and Distance < ShortestDistance then
                        ClosestPlayer = v
                        ShortestDistance = Distance
                    end
                end
            end
        end
        return ClosestPlayer
    end

    -- Toggle Auto Aimlock
    AimToggle.MouseButton1Click:Connect(function()
        AimActive = not AimActive
        if AimActive then
            AimToggle.Text = "Bật Auto Aimlock: BẬT"
            AimToggle.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
        else
            AimToggle.Text = "Bật Auto Aimlock: TẮT"
            AimToggle.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        end
    end)

    -- Toggle Box ESP
    ESPToggle.MouseButton1Click:Connect(function()
        ESPEnabled = not ESPEnabled
        if ESPEnabled then
            ESPToggle.Text = "Bật Box ESP (Khung Đỏ): BẬT"
            ESPToggle.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
        else
            ESPToggle.Text = "Bật Box ESP (Khung Đỏ): TẮT"
            ESPToggle.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
            -- Xóa các khung khi tắt
            for _, v in pairs(game.Players:GetPlayers()) do
                if v.Character and v.Character:FindFirstChild("BoxESP") then
                    v.Character.BoxESP:Destroy()
                end
            end
        end
    end)

    -- Toggle FOV Circle
    FOVToggle.MouseButton1Click:Connect(function()
        FOVVisible = not FOVVisible
        FOVCircle.Visible = FOVVisible
        if FOVVisible then
            FOVToggle.Text = "Hiện Vòng Tròn POV: BẬT"
            FOVToggle.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
        else
            FOVToggle.Text = "Hiện Vòng Tròn POV: TẮT"
            FOVToggle.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        end
    end)

    -- Click để đổi nhanh kích thước vòng POV
    FOVSizeBtn.MouseButton1Click:Connect(function()
        if FOVRadius == 100 then
            FOVRadius = 150
        elseif FOVRadius == 150 then
            FOVRadius = 200
        elseif FOVRadius == 200 then
            FOVRadius = 50
        else
            FOVRadius = 100
        end
        FOVSizeBtn.Text = "Kích thước POV: " .. tostring(FOVRadius)
        FOVCircle.Radius = FOVRadius
    end)

    -- VÒNG LẶP RENDER CHẠY LIÊN TỤC
    game:GetService("RunService").RenderStepped:Connect(function()
        -- Cập nhật vị trí vòng POV theo tâm màn hình
        local MouseLocation = game:GetService("UserInputService"):GetMouseLocation()
        FOVCircle.Position = MouseLocation

        -- Xử lý Aimlock
        if AimActive then
            local Target = GetClosestPlayer()
            if Target and Target.Character and Target.Character:FindFirstChild("Head") then
                Camera.CFrame = CFrame.new(Camera.CFrame.Position, Target.Character.Head.Position)
            end
        end

        -- Xử lý Box ESP vẽ khung
        if ESPEnabled then
            for _, player in pairs(game:GetService("Players"):GetPlayers()) do
                if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                    local char = player.Character
                    local box = char:FindFirstChild("BoxESP")
                    if not box then
                        box = Instance.new("BoxHandleAdornment")
                        box.Name = "BoxESP"
                        box.Size = Vector3.new(4, 6, 4)
                        box.Color3 = Color3.fromRGB(255, 0, 0)
                        box.AlwaysOnTop = true
                        box.ZIndex = 10
                        box.Transparency = 0.6
                        box.Adornee = char.HumanoidRootPart
                        box.Parent = char
                    end
                end
            end
        end
    end)
end

-- 3. XỬ LÝ NHẬP KEY
SubmitBtn.MouseButton1Click:Connect(function()
    local enteredKey = string.lower(TextBox.Text)
    local targetKey = string.lower(CorrectKey)
    
    if enteredKey == targetKey then
        ScreenGui:Destroy()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "Nghiepiulenh",
            Text = "Đã mở khóa thành công!",
            Duration = 5
        })
        TargetLoaded()
    else
        TextBox.Text = ""
        TextBox.PlaceholderText = "SAI KEY! Vui lòng thử lại..."
        task.wait(1.5)
        TextBox.PlaceholderText = "Nhập Key tại đây..."
    end
end)
