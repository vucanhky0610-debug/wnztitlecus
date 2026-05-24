-- ==========================================
-- CẤU HÌNH BAN ĐẦU (Giữ nguyên cấu trúc của bạn)
-- ==========================================
local MY_TITLE = "Familia Fudzox" 
local TITLE_COLOR = "#FF0000" 

local TextChatService = game:GetService("TextChatService")

-- Xử lý hiển thị danh hiệu trong khung Chat (Giữ nguyên 100% không thay đổi logic)
TextChatService.OnIncomingMessage = function(message)
    local properties = Instance.new("TextChatMessageProperties")
    
    if message.TextSource and message.TextSource.UserId == game.Players.LocalPlayer.UserId then
        properties.PrefixText = "<b><font color='"..TITLE_COLOR.."'>["..MY_TITLE.."]</font></b> " .. message.PrefixText
    end
    
    return properties
end

print("--- Title: " .. MY_TITLE .. " đã được kích hoạt thành công! ---") 

-- ==========================================
-- PHẦN TẠO GIAO DIỆN (WYNOZ TITLE HUB) 
-- ==========================================
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local LocalPlayer = Players.LocalPlayer

-- Xóa Hub cũ nếu có để tránh trùng lặp khi chạy lại script
if CoreGui:FindFirstChild("WynozTitleHub") then
    CoreGui.WynozTitleHub:Destroy()
end

-- Tạo ScreenGui (Đặt trong CoreGui để tránh mất khi reset nhân vật)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "WynozTitleHub"
ScreenGui.Parent = CoreGui
ScreenGui.ResetOnSpawn = false

-- Khung chính của Hub (Main Frame)
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 250, 0, 180)
MainFrame.Position = UDim2.new(0.05, 0, 0.4, 0) -- Vị trí bên cạnh trái màn hình
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true -- Có thể giữ chuột di chuyển tự do trên màn hình
MainFrame.Parent = ScreenGui

-- Bo góc cho khung chính
local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 8)
MainCorner.Parent = MainFrame

-- Tiêu đề Hub (Đổi tên thành WYNOZ TITLE)
local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, 0, 0, 35)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "WYNOZ TITLE"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.TextSize = 16
TitleLabel.Font = Enum.Font.SourceSansBold
TitleLabel.Parent = MainFrame

-- Ô nhập Tên Title (TextBox)
local TitleInput = Instance.new("TextBox")
TitleInput.Size = UDim2.new(0, 210, 0, 30)
TitleInput.Position = UDim2.new(0, 20, 0, 42)
TitleInput.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
TitleInput.BorderSizePixel = 0
TitleInput.Text = MY_TITLE
TitleInput.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleInput.PlaceholderText = "Nhập tên danh hiệu..."
TitleInput.TextSize = 14
TitleInput.Font = Enum.Font.SourceSans
TitleInput.Parent = MainFrame

local InputCorner1 = Instance.new("UICorner")
InputCorner1.CornerRadius = UDim.new(0, 5)
InputCorner1.Parent = TitleInput

-- Ô nhập Mã Màu Hex (TextBox)
local ColorInput = Instance.new("TextBox")
ColorInput.Size = UDim2.new(0, 210, 0, 30)
ColorInput.Position = UDim2.new(0, 20, 0, 82)
ColorInput.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
ColorInput.BorderSizePixel = 0
ColorInput.Text = TITLE_COLOR
ColorInput.TextColor3 = Color3.fromRGB(255, 255, 255)
ColorInput.PlaceholderText = "Mã màu Hex (Ví dụ: #FF0000)..."
ColorInput.TextSize = 14
ColorInput.Font = Enum.Font.SourceSans
ColorInput.Parent = MainFrame

local InputCorner2 = Instance.new("UICorner")
InputCorner2.CornerRadius = UDim.new(0, 5)
InputCorner2.Parent = ColorInput

-- Nút Cập nhật (Button)
local UpdateBtn = Instance.new("TextButton")
UpdateBtn.Size = UDim2.new(0, 210, 0, 35)
UpdateBtn.Position = UDim2.new(0, 20, 0, 127)
UpdateBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
UpdateBtn.BorderSizePixel = 0
UpdateBtn.Text = "UPDATE TITLE"
UpdateBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
UpdateBtn.TextSize = 14
UpdateBtn.Font = Enum.Font.SourceSansBold
UpdateBtn.Parent = MainFrame

local BtnCorner = Instance.new("UICorner")
BtnCorner.CornerRadius = UDim.new(0, 5)
BtnCorner.Parent = UpdateBtn

-- Nút Ẩn/Hiện nhanh (Toggle Button) nằm cố định góc màn hình
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Name = "ToggleBtn"
ToggleBtn.Size = UDim2.new(0, 75, 0, 30)
ToggleBtn.Position = UDim2.new(0, 10, 0, 10) -- Góc trên cùng bên trái
ToggleBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
ToggleBtn.Text = "Ẩn Wynoz"
ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.TextSize = 12
ToggleBtn.Font = Enum.Font.SourceSansBold
ToggleBtn.Parent = ScreenGui

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(0, 5)
ToggleCorner.Parent = ToggleBtn

-- ==========================================
-- XỬ LÝ SỰ KIỆN TƯƠNG TÁC (LOGIC)
-- ==========================================

-- Thực hiện thay đổi giá trị biến khi nhấn nút Update
UpdateBtn.MouseButton1Click:Connect(function()
    MY_TITLE = TitleInput.Text
    
    -- Kiểm tra nếu quên nhập dấu '#' ở mã màu thì tự động bù vào
    local colorText = ColorInput.Text
    if string.sub(colorText, 1, 1) ~= "#" then
        colorText = "#" .. colorText
        ColorInput.Text = colorText
    end
    TITLE_COLOR = colorText
    
    -- Hiệu ứng đổi màu nút báo hiệu cập nhật thành công
    UpdateBtn.BackgroundColor3 = Color3.fromRGB(46, 204, 113)
    UpdateBtn.Text = "ĐÃ CẬP NHẬT!"
    task.wait(1)
    UpdateBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
    UpdateBtn.Text = "UPDATE TITLE"
end)

-- Xử lý ẩn/hiện giao diện chính
ToggleBtn.MouseButton1Click:Connect(function()
    if MainFrame.Visible then
        MainFrame.Visible = false
        ToggleBtn.Text = "Hiện Wynoz"
        ToggleBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
    else
        MainFrame.Visible = true
        ToggleBtn.Text = "Ẩn Wynoz"
        ToggleBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    end
end)
