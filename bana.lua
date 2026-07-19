-- ============================================================
-- DU MEMAY HUB - BANANA CAT STYLE V2
-- Chỉ di chuyển được tiêu đề, tab cột 1 giống Banana Cat
-- ============================================================

if getgenv().EclipseHub then 
    if game.CoreGui:FindFirstChild("dumemay GUI") then
        for i, v in ipairs(game.CoreGui:GetChildren()) do
            if string.find(v.Name, "dumemay") then
                v:Destroy()
            end
        end
    end
end
getgenv().EclipseHub = true

local executor = getexecutorname and getexecutorname() or identifyexecutor and identifyexecutor() or nil
if executor then
    if string.find(executor, "Delta") or string.find(executor, "Volcano") or string.find(executor, "CodeX") or string.find(executor, "Velocity") or string.find(executor, "Hydrogen") then
        print("✅ Executor hợp lệ:", executor)
    else
        game.Players.LocalPlayer:Kick("Please use Delta Exploit or PC use Volcano or a paid exploit!")
    end
end

local DisableAnimation = game.Players.LocalPlayer.PlayerGui:FindFirstChild('TouchGui')

-- ============================================================
-- MÀU SẮC - GIỐNG BANANA CAT
-- ============================================================
local COLORS = {
    Background    = Color3.fromRGB(18, 18, 18),
    Background2   = Color3.fromRGB(25, 25, 25),
    Text          = Color3.fromRGB(255, 255, 255),
    TextGray      = Color3.fromRGB(200, 200, 200),
    Accent        = Color3.fromRGB(255, 215, 0),
    ButtonGrad1   = Color3.fromRGB(218, 165, 32),
    ButtonGrad2   = Color3.fromRGB(184, 134, 11),
    ButtonText    = Color3.fromRGB(0, 0, 0),
}

local GlassColors = {
    ["Border Color"] = Color3.fromRGB(255, 255, 255),
    ["Click Effect Color"] = Color3.fromRGB(255, 215, 0),
    ["Setting Icon Color"] = Color3.fromRGB(200, 200, 200),
    ["Logo Image"] = "rbxassetid://123613996022560",
    ["Notification Image"] = "rbxassetid://115125408886765",
    ["Search Icon Color"] = Color3.fromRGB(255, 215, 0),
    ["Search Icon Highlight Color"] = Color3.fromRGB(255, 225, 50),
    ["GUI Text Color"] = Color3.fromRGB(255, 255, 255),
    ["Text Color"] = Color3.fromRGB(255, 255, 255),
    ["Placeholder Text Color"] = Color3.fromRGB(150, 150, 150),
    ["Title Text Color"] = Color3.fromRGB(255, 215, 0),
    ["Background Main Color"] = Color3.fromRGB(18, 18, 18),
    ["Background 1 Color"] = Color3.fromRGB(22, 22, 22),
    ["Background 1 Transparency"] = 0.1,
    ["Background 2 Color"] = Color3.fromRGB(25, 25, 25),
    ["Background 3 Color"] = Color3.fromRGB(28, 28, 28),
    ["Background Image"] = "",
    ["Page Selected Color"] = Color3.fromRGB(255, 215, 0),
    ["Section Text Color"] = Color3.fromRGB(255, 215, 0),
    ["Section Underline Color"] = Color3.fromRGB(255, 215, 0),
    ["Toggle Border Color"] = Color3.fromRGB(100, 100, 120),
    ["Toggle Checked Color"] = Color3.fromRGB(255, 215, 0),
    ["Toggle Desc Color"] = Color3.fromRGB(180, 180, 200),
    ["Button Color"] = Color3.fromRGB(255, 215, 0),
    ["Label Color"] = Color3.fromRGB(255, 215, 0),
    ["Dropdown Icon Color"] = Color3.fromRGB(255, 215, 0),
    ["Dropdown Selected Color"] = Color3.fromRGB(255, 215, 0),
    ["Dropdown Selected Check Color"] = Color3.fromRGB(255, 215, 0),
    ["Textbox Highlight Color"] = Color3.fromRGB(255, 215, 0),
    ["Box Highlight Color"] = Color3.fromRGB(255, 215, 0),
    ["Slider Line Color"] = Color3.fromRGB(60, 60, 80),
    ["Slider Highlight Color"] = Color3.fromRGB(255, 215, 0),
    ["Tween Animation 1 Speed"] = DisableAnimation and 0 or 0.12,
    ["Tween Animation 2 Speed"] = DisableAnimation and 0 or 0.2,
    ["Tween Animation 3 Speed"] = DisableAnimation and 0 or 0.08,
    ["Text Stroke Transparency"] = 0.8,
    ["Glass Transparency"] = 0.1,
    ["Glass Background"] = Color3.fromRGB(18, 18, 18),
}

getgenv().UIColor = GlassColors
getgenv().AllControls = {}
getgenv().UIToggled = true
getgenv().Settings = getgenv().Settings or {
    Main = {},
    Farm = {},
    Stats = {},
    Raid = {},
    Race = {},
    Esp = {},
    LocalPlayer = {},
    Fruit = {},
    Shop = {},
    DragonDojo = {},
    SeaEvent = {},
    Setting = {
        ["Fast Attack"] = false,
        ["Bring Mob"] = false,
        ["Player Tween Speed"] = 350,
    }
}

-- ============================================================
-- HÀM NOTIFY - GÓC PHẢI DƯỚI
-- ============================================================
local function CreateNotify(Setting)
    Setting = Setting or {}
    local title = Setting.Title or "Notification"
    local content = Setting.Content or Setting.Desc or ""
    local duration = Setting.Duration or 5
    
    print("🔔 [" .. title .. "] " .. content)
    
    pcall(function()
        local notifGui = Instance.new("ScreenGui")
        notifGui.Name = "TempNotification"
        notifGui.Parent = game.CoreGui
        notifGui.ResetOnSpawn = false
        
        local frame = Instance.new("Frame")
        frame.BackgroundColor3 = COLORS.Background
        frame.BackgroundTransparency = 0.12
        frame.BorderSizePixel = 0
        frame.AnchorPoint = Vector2.new(1, 1)
        frame.Position = UDim2.new(1, -10, 1, -10)
        frame.Size = UDim2.new(0, 320, 0, 45)
        frame.Parent = notifGui
        frame.ClipsDescendants = true
        
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 12)
        corner.Parent = frame
        
        local stroke = Instance.new("UIStroke")
        stroke.Color = COLORS.Accent
        stroke.Thickness = 1.5
        stroke.Transparency = 0.5
        stroke.Parent = frame
        
        local titleLabel = Instance.new("TextLabel")
        titleLabel.Size = UDim2.new(1, 0, 0.5, 0)
        titleLabel.Position = UDim2.new(0, 10, 0, 2)
        titleLabel.BackgroundTransparency = 1
        titleLabel.Font = Enum.Font.GothamBold
        titleLabel.Text = title
        titleLabel.TextColor3 = COLORS.Accent
        titleLabel.TextSize = 13
        titleLabel.TextXAlignment = Enum.TextXAlignment.Left
        titleLabel.Parent = frame
        
        local contentLabel = Instance.new("TextLabel")
        contentLabel.Size = UDim2.new(1, -20, 0.5, 0)
        contentLabel.Position = UDim2.new(0, 10, 0.5, 0)
        contentLabel.BackgroundTransparency = 1
        contentLabel.Font = Enum.Font.GothamMedium
        contentLabel.Text = content
        contentLabel.TextColor3 = COLORS.Text
        contentLabel.TextSize = 12
        contentLabel.TextXAlignment = Enum.TextXAlignment.Left
        contentLabel.TextWrapped = true
        contentLabel.Parent = frame
        
        frame.Position = UDim2.new(1, 10, 1, -10)
        game:GetService("TweenService"):Create(frame, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
            Position = UDim2.new(1, -10, 1, -10)
        }):Play()
        
        task.delay(duration, function()
            game:GetService("TweenService"):Create(frame, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
                Position = UDim2.new(1, 10, 1, -10)
            }):Play()
            task.delay(0.3, function()
                notifGui:Destroy()
            end)
        end)
    end)
end

-- ============================================================
-- LIBRARY - BANANA CAT STYLE
-- ============================================================
local Library = {}
local Library_Function = {}
local TweenService = game:GetService('TweenService')
local uis = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

-- Tạo GUI
Library_Function.Gui = Instance.new('ScreenGui')
Library_Function.Gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
Library_Function.Gui.Name = 'dumemay GUI'
Library_Function.Gui.Enabled = false
Library_Function.Gui.Parent = game:GetService('CoreGui')
Library_Function.Gui.DisplayOrder = 999

Library_Function.NotiGui = Instance.new('ScreenGui')
Library_Function.NotiGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
Library_Function.NotiGui.Name = 'dumemay Notification'
Library_Function.NotiGui.Parent = game:GetService('CoreGui')

Library_Function.HideGui = Instance.new('ScreenGui')
Library_Function.HideGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
Library_Function.HideGui.Name = 'dumemay Btn'
Library_Function.HideGui.Parent = game:GetService('CoreGui')

-- ============================================================
-- NÚT BẬT TẮT - GIỐNG BANANA CAT
-- ============================================================
local toggleBtn = Instance.new('ImageButton', Library_Function.HideGui)
toggleBtn.Name = "ToggleButton"
toggleBtn.AnchorPoint = Vector2.new(0, 0.5)
toggleBtn.Size = UDim2.new(0, 44, 0, 44)
toggleBtn.Position = UDim2.new(0, 6, 0.5, 0)
toggleBtn.Image = "rbxassetid://123613996022560"
toggleBtn.ScaleType = Enum.ScaleType.Fit
toggleBtn.BackgroundTransparency = 1
toggleBtn.ZIndex = 999

local btnCorner = Instance.new("UICorner")
btnCorner.Parent = toggleBtn
btnCorner.CornerRadius = UDim.new(1, 0)

local stroke = Instance.new("UIStroke")
stroke.Parent = toggleBtn
stroke.Color = COLORS.Accent
stroke.Thickness = 2.5
stroke.Transparency = 0.1

toggleBtn.MouseEnter:Connect(function()
    TweenService:Create(toggleBtn, TweenInfo.new(0.2), { Size = UDim2.new(0, 48, 0, 48) }):Play()
end)
toggleBtn.MouseLeave:Connect(function()
    TweenService:Create(toggleBtn, TweenInfo.new(0.2), { Size = UDim2.new(0, 44, 0, 44) }):Play()
end)

toggleBtn.MouseButton1Click:Connect(function()
    Library.ToggleUI()
end)

-- Hàm Library
function Library:Notify(Setting)
    Setting = Setting or {}
    CreateNotify({
        Title = Setting.Title or "Notification",
        Content = Setting.Content or Setting.Desc or "",
        Duration = Setting.Duration or 5
    })
end

function Library.ToggleUI()
    getgenv().UIToggled = not getgenv().UIToggled
    if Library_Function.Gui then
        Library_Function.Gui.Enabled = getgenv().UIToggled
    end
end

function Library.DestroyUI()
    if Library_Function.Gui then
        Library_Function.Gui:Destroy()
    end
    if Library_Function.NotiGui then
        Library_Function.NotiGui:Destroy()
    end
    if Library_Function.HideGui then
        Library_Function.HideGui:Destroy()
    end
end

function Library_Function.Getcolor(color)
    if not color then return {0, 0, 0} end
    return {
        math.floor(color.r * 255),
        math.floor(color.g * 255),
        math.floor(color.b * 255)
    }
end

-- ============================================================
-- CREATE WINDOW - BANANA CAT STYLE
-- ============================================================
function Library:CreateWindow(Setting)
    Setting = Setting or {}
    local TitleNameMain = Setting.Title or "dumemay"
    
    if Setting.Image then
        getgenv().UIColor["Logo Image"] = Setting.Image
    end
    
    -- Lấy kích thước màn hình
    local ViewportSize = game:GetService("Workspace").CurrentCamera.ViewportSize
    local ScreenWidth = ViewportSize.X
    local ScreenHeight = ViewportSize.Y
    
    -- Kích thước giống Banana Cat - TO và CAO
    local GuiWidth = math.min(ScreenWidth * 0.85, 520)
    local GuiHeight = math.min(ScreenHeight * 0.8, 560)
    local Col1Width = math.min(140, GuiWidth * 0.28)
    local Col2Width = GuiWidth - Col1Width - 14
    
    -- MAIN FRAME - Khung vuông, kính trong suốt 100%
    local mainFrame = Instance.new("Frame")
    mainFrame.Name = "MainFrame"
    mainFrame.Parent = Library_Function.Gui
    mainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
    mainFrame.Size = UDim2.new(0, GuiWidth, 0, GuiHeight)
    mainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
    mainFrame.BackgroundColor3 = GlassColors["Glass Background"]
    mainFrame.BackgroundTransparency = GlassColors["Glass Transparency"]
    mainFrame.ClipsDescendants = true
    mainFrame.ZIndex = 1
    mainFrame.BorderSizePixel = 0
    
    -- Viền ngoài - kính trong suốt 100%
    local border = Instance.new("UIStroke")
    border.Parent = mainFrame
    border.Color = Color3.fromRGB(255, 255, 255)
    border.Thickness = 2
    border.Transparency = 0.9
    
    -- Shadow
    local Shadow = Instance.new("ImageLabel")
    Shadow.Name = "Shadow"
    Shadow.Parent = mainFrame
    Shadow.AnchorPoint = Vector2.new(0.5, 0.5)
    Shadow.BackgroundColor3 = Color3.fromRGB(163, 162, 165)
    Shadow.BackgroundTransparency = 1
    Shadow.Position = UDim2.new(0.5, 0, 0.5, 0)
    Shadow.Size = UDim2.new(1, 40, 1, 40)
    Shadow.ZIndex = 0
    Shadow.Image = "rbxassetid://5028857084"
    Shadow.ImageTransparency = 0.6
    Shadow.ScaleType = Enum.ScaleType.Slice
    Shadow.SliceCenter = Rect.new(24, 24, 276, 276)
    
    -- ============================================================
    -- HEADER - CHỈ TIÊU ĐỀ NÀY DI CHUYỂN ĐƯỢC
    -- ============================================================
    local header = Instance.new("Frame")
    header.Name = "Header"
    header.Parent = mainFrame
    header.Size = UDim2.new(1, 0, 0, 40)
    header.BackgroundTransparency = 1
    header.BorderSizePixel = 0
    header.ZIndex = 2
    
    -- === DRAGGABLE CHỈ CHO HEADER ===
    local function makeDraggable(obj)
        local dragging = false
        local dragInput = nil
        local dragStart = nil
        local startPosition = nil
        
        obj.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                dragging = true
                dragStart = input.Position
                startPosition = mainFrame.Position
                input.Changed:Connect(function()
                    if input.UserInputState == Enum.UserInputState.End then
                        dragging = false
                    end
                end)
            end
        end)
        
        obj.InputChanged:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
                dragInput = input
            end
        end)
        
        uis.InputChanged:Connect(function(input)
            if input == dragInput and dragging then
                local delta = input.Position - dragStart
                mainFrame.Position = UDim2.new(
                    startPosition.X.Scale, startPosition.X.Offset + delta.X,
                    startPosition.Y.Scale, startPosition.Y.Offset + delta.Y
                )
            end
        end)
    end
    makeDraggable(header)
    -- === KẾT THÚC DRAGGABLE ===
    
    -- Logo
    local headerIcon = Instance.new("ImageLabel")
    headerIcon.Parent = header
    headerIcon.Size = UDim2.new(0, 24, 0, 24)
    headerIcon.Position = UDim2.new(0, 10, 0.5, -12)
    headerIcon.Image = "rbxassetid://123613996022560"
    headerIcon.BackgroundTransparency = 1
    headerIcon.ZIndex = 2
    
    -- Title - màu vàng giữa
    local title = Instance.new("TextLabel")
    title.Parent = header
    title.Size = UDim2.new(1, 0, 1, 0)
    title.BackgroundTransparency = 1
    title.RichText = true
    title.Text = '<font color="rgb(255,215,0)">dumemay</font> <font color="rgb(255,255,255)">- Blox Fruit</font>'
    title.TextColor3 = COLORS.Accent
    title.Font = Enum.Font.GothamBold
    title.TextSize = 17
    title.TextXAlignment = Enum.TextXAlignment.Center
    title.TextYAlignment = Enum.TextYAlignment.Center
    title.ZIndex = 2
    
    -- Nút đóng
    local closeBtn = Instance.new("ImageButton")
    closeBtn.Parent = header
    closeBtn.AnchorPoint = Vector2.new(1, 0.5)
    closeBtn.Position = UDim2.new(1, -10, 0.5, 0)
    closeBtn.Size = UDim2.new(0, 20, 0, 20)
    closeBtn.BackgroundTransparency = 1
    closeBtn.Image = "rbxassetid://3926305904"
    closeBtn.ImageColor3 = Color3.fromRGB(200, 200, 200)
    closeBtn.ImageRectOffset = Vector2.new(284, 4)
    closeBtn.ImageRectSize = Vector2.new(24, 24)
    closeBtn.ScaleType = Enum.ScaleType.Fit
    closeBtn.ZIndex = 2
    
    closeBtn.MouseButton1Click:Connect(function()
        Library.ToggleUI()
    end)
    
    -- ============================================================
    -- BODY - 2 CỘT
    -- ============================================================
    local body = Instance.new("Frame")
    body.Parent = mainFrame
    body.Size = UDim2.new(1, 0, 1, -40)
    body.Position = UDim2.new(0, 0, 0, 40)
    body.BackgroundTransparency = 1
    
    -- ============================================================
    -- CỘT TRÁI - GIỐNG BANANA CAT (KHÔNG ICON)
    -- ============================================================
    local leftCol = Instance.new("Frame")
    leftCol.Name = "LeftCol"
    leftCol.Parent = body
    leftCol.Size = UDim2.new(0, Col1Width, 1, 0)
    leftCol.Position = UDim2.new(0.02, 0, 0, 0)
    leftCol.BackgroundColor3 = GlassColors["Glass Background"]
    leftCol.BackgroundTransparency = GlassColors["Glass Transparency"] + 0.2
    leftCol.ZIndex = 1
    leftCol.BorderSizePixel = 0
    
    local leftBorder = Instance.new("UIStroke")
    leftBorder.Parent = leftCol
    leftBorder.Color = COLORS.Accent
    leftBorder.Thickness = 1
    leftBorder.Transparency = 0.7
    
    -- SEARCH BOX - cột trái
    local searchBox = Instance.new("TextBox")
    searchBox.Parent = leftCol
    searchBox.Size = UDim2.new(1, -10, 0, 28)
    searchBox.Position = UDim2.new(0, 5, 0, 5)
    searchBox.BackgroundColor3 = GlassColors["Glass Background"]
    searchBox.BackgroundTransparency = GlassColors["Glass Transparency"] + 0.3
    searchBox.Text = ""
    searchBox.PlaceholderText = "Search section or Func"
    searchBox.PlaceholderColor3 = Color3.fromRGB(180, 180, 180)
    searchBox.TextColor3 = COLORS.Text
    searchBox.Font = Enum.Font.Gotham
    searchBox.TextSize = 11
    searchBox.TextXAlignment = Enum.TextXAlignment.Left
    searchBox.BorderSizePixel = 0
    searchBox.ZIndex = 2
    
    local searchStroke = Instance.new("UIStroke")
    searchStroke.Parent = searchBox
    searchStroke.Color = COLORS.Accent
    searchStroke.Thickness = 0.5
    searchStroke.Transparency = 0.7
    
    local searchIcon = Instance.new("ImageLabel")
    searchIcon.Parent = searchBox
    searchIcon.Size = UDim2.new(0, 14, 0, 14)
    searchIcon.Position = UDim2.new(1, -20, 0.5, -7)
    searchIcon.BackgroundTransparency = 1
    searchIcon.Image = "rbxassetid://8154282545"
    searchIcon.ImageColor3 = Color3.fromRGB(180, 180, 180)
    
    -- TAB LIST (cột trái) - GIỐNG BANANA CAT, KHÔNG ICON
    local tabScroll = Instance.new("ScrollingFrame")
    tabScroll.Name = "TabScroll"
    tabScroll.Parent = leftCol
    tabScroll.BackgroundTransparency = 1
    tabScroll.Size = UDim2.new(1, 0, 1, -42)
    tabScroll.Position = UDim2.new(0, 0, 0, 38)
    tabScroll.ScrollBarThickness = 3
    tabScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
    tabScroll.BorderSizePixel = 0
    
    local tabList = Instance.new("UIListLayout")
    tabList.Parent = tabScroll
    tabList.SortOrder = Enum.SortOrder.LayoutOrder
    tabList.Padding = UDim.new(0, 3)
    
    tabList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        tabScroll.CanvasSize = UDim2.new(0, 0, 0, tabList.AbsoluteContentSize.Y + 10)
    end)
    
    -- ============================================================
    -- CỘT PHẢI - GIỐNG BANANA CAT
    -- ============================================================
    local rightCol = Instance.new("Frame")
    rightCol.Name = "RightCol"
    rightCol.Parent = body
    rightCol.Size = UDim2.new(0, Col2Width, 1, 0)
    rightCol.Position = UDim2.new(0, Col1Width + 8, 0, 0)
    rightCol.BackgroundColor3 = GlassColors["Glass Background"]
    rightCol.BackgroundTransparency = GlassColors["Glass Transparency"] + 0.15
    rightCol.ZIndex = 1
    rightCol.BorderSizePixel = 0
    
    local rightBorder = Instance.new("UIStroke")
    rightBorder.Parent = rightCol
    rightBorder.Color = COLORS.Accent
    rightBorder.Thickness = 1
    rightBorder.Transparency = 0.7
    
    -- CONTENT SCROLL (cột phải)
    local contentScroll = Instance.new("ScrollingFrame")
    contentScroll.Parent = rightCol
    contentScroll.Size = UDim2.new(1, -12, 1, -12)
    contentScroll.Position = UDim2.new(0, 6, 0, 6)
    contentScroll.BackgroundTransparency = 1
    contentScroll.ScrollBarThickness = 4
    contentScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
    contentScroll.BorderSizePixel = 0
    contentScroll.ZIndex = 1
    
    local contentLayout = Instance.new("UIListLayout")
    contentLayout.Parent = contentScroll
    contentLayout.SortOrder = Enum.SortOrder.LayoutOrder
    contentLayout.Padding = UDim.new(0, 6)
    
    contentLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        contentScroll.CanvasSize = UDim2.new(0, 0, 0, contentLayout.AbsoluteContentSize.Y + 10)
    end)
    
    -- ============================================================
    -- BIẾN LƯU TRỮ
    -- ============================================================
    local tabButtons = {}
    local pageObjects = {}
    local currentTab = nil
    
    -- ============================================================
    -- HÀM TẠO TAB - GIỐNG BANANA CAT (CHỮ, KHÔNG ICON)
    -- ============================================================
    local function CreateTab(tabName, order)
        -- TAB BUTTON - giống Banana Cat, không icon
        local tabBtn = Instance.new("TextButton")
        tabBtn.Name = tabName .. "_Btn"
        tabBtn.Parent = tabScroll
        tabBtn.BackgroundColor3 = GlassColors["Glass Background"]
        tabBtn.BackgroundTransparency = GlassColors["Glass Transparency"] + 0.4
        tabBtn.Size = UDim2.new(1, -10, 0, 30)
        tabBtn.Position = UDim2.new(0, 5, 0, 0)
        tabBtn.Font = Enum.Font.GothamSemibold
        tabBtn.Text = tabName
        tabBtn.TextColor3 = Color3.fromRGB(200, 200, 210)
        tabBtn.TextSize = 12
        tabBtn.AutoButtonColor = false
        tabBtn.LayoutOrder = order or 1
        tabBtn.TextXAlignment = Enum.TextXAlignment.Left
        tabBtn.BorderSizePixel = 0
        tabBtn.ZIndex = 2
        
        local btnCorner = Instance.new("UICorner")
        btnCorner.CornerRadius = UDim.new(0, 6)
        btnCorner.Parent = tabBtn
        
        local btnStroke = Instance.new("UIStroke")
        btnStroke.Parent = tabBtn
        btnStroke.Color = COLORS.Accent
        btnStroke.Thickness = 0.5
        btnStroke.Transparency = 0.8
        
        -- PAGE CONTENT
        local page = Instance.new("ScrollingFrame")
        page.Name = tabName .. "_Page"
        page.Parent = contentScroll
        page.BackgroundTransparency = 1
        page.Size = UDim2.new(1, 0, 1, 0)
        page.ScrollBarThickness = 3
        page.CanvasSize = UDim2.new(0, 0, 0, 0)
        page.Visible = false
        page.BorderSizePixel = 0
        
        local pageList = Instance.new("UIListLayout")
        pageList.Parent = page
        pageList.SortOrder = Enum.SortOrder.LayoutOrder
        pageList.Padding = UDim.new(0, 4)
        
        pageList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
            page.CanvasSize = UDim2.new(0, 0, 0, pageList.AbsoluteContentSize.Y + 8)
        end)
        
        -- CLICK TAB
        tabBtn.MouseButton1Click:Connect(function()
            for _, btn in pairs(tabButtons) do
                btn.BackgroundTransparency = GlassColors["Glass Transparency"] + 0.4
                btn.TextColor3 = Color3.fromRGB(200, 200, 210)
                btnStroke.Transparency = 0.8
            end
            for _, p in pairs(pageObjects) do
                p.Visible = false
            end
            
            tabBtn.BackgroundTransparency = 0.1
            tabBtn.TextColor3 = COLORS.Accent
            btnStroke.Transparency = 0
            page.Visible = true
            currentTab = tabName
        end)
        
        table.insert(tabButtons, tabBtn)
        table.insert(pageObjects, page)
        
        -- Chọn tab đầu tiên
        if #tabButtons == 1 then
            tabBtn.BackgroundTransparency = 0.1
            tabBtn.TextColor3 = COLORS.Accent
            btnStroke.Transparency = 0
            page.Visible = true
            currentTab = tabName
        end
        
        return {
            tabBtn = tabBtn,
            page = page,
            pageList = pageList,
            name = tabName
        }
    end
    
    -- ============================================================
    -- HÀM TẠO SECTION - GIỐNG BANANA CAT
    -- ============================================================
    local function CreateSection(parent, sectionName, isSub)
        local frame = Instance.new("Frame")
        frame.Parent = parent
        frame.Size = UDim2.new(1, -6, 0, isSub and 24 or 32)
        frame.BackgroundTransparency = 1
        frame.ZIndex = 1

        local label = Instance.new("TextLabel")
        label.Parent = frame
        label.Size = UDim2.new(1, 0, 1, 0)
        label.BackgroundTransparency = 1
        label.Text = sectionName or ""
        label.TextColor3 = isSub and COLORS.Text or COLORS.Text
        label.Font = isSub and Enum.Font.GothamSemibold or Enum.Font.GothamBold
        label.TextSize = isSub and 13 or 16
        label.TextXAlignment = Enum.TextXAlignment.Center
        label.TextYAlignment = Enum.TextYAlignment.Center
        label.ZIndex = 2

        if isSub and sectionName and sectionName ~= "" then
            local line = Instance.new("Frame")
            line.Parent = frame
            line.Size = UDim2.new(0.8, 0, 0, 2)
            line.Position = UDim2.new(0.1, 0, 1, -2)
            line.BackgroundColor3 = COLORS.Accent
            line.BorderSizePixel = 0
            line.ZIndex = 2
        end

        return frame
    end
    
    -- ============================================================
    -- HÀM TẠO FUNCTION ROW - GIỐNG BANANA CAT
    -- ============================================================
    local function CreateFunctionRow(parent, labelText, callback)
        local row = Instance.new("Frame")
        row.Parent = parent
        row.Size = UDim2.new(1, -6, 0, 30)
        row.BackgroundColor3 = GlassColors["Glass Background"]
        row.BackgroundTransparency = GlassColors["Glass Transparency"] + 0.2
        row.ZIndex = 1
        row.BorderSizePixel = 0

        local rowStroke = Instance.new("UIStroke")
        rowStroke.Parent = row
        rowStroke.Color = COLORS.Accent
        rowStroke.Thickness = 0.5
        rowStroke.Transparency = 0.7

        local label = Instance.new("TextLabel")
        label.Parent = row
        label.Size = UDim2.new(0.55, -10, 1, 0)
        label.Position = UDim2.new(0, 8, 0, 0)
        label.BackgroundTransparency = 1
        label.Text = labelText
        label.TextColor3 = Color3.fromRGB(240, 240, 240)
        label.Font = Enum.Font.Gotham
        label.TextSize = 12
        label.TextXAlignment = Enum.TextXAlignment.Left
        label.TextYAlignment = Enum.TextYAlignment.Center
        label.ZIndex = 2

        local btn = Instance.new("TextButton")
        btn.Parent = row
        btn.AnchorPoint = Vector2.new(1, 0.5)
        btn.Size = UDim2.new(0, 65, 0, 22)
        btn.Position = UDim2.new(1, -6, 0.5, 0)
        btn.BackgroundColor3 = COLORS.ButtonGrad1
        btn.Text = "Click"
        btn.TextColor3 = COLORS.ButtonText
        btn.Font = Enum.Font.GothamBold
        btn.TextSize = 10
        btn.AutoButtonColor = true
        btn.BorderSizePixel = 0
        btn.ZIndex = 2

        local btnCorner = Instance.new("UICorner")
        btnCorner.Parent = btn
        btnCorner.CornerRadius = UDim.new(0, 4)

        local btnBorder = Instance.new("UIStroke")
        btnBorder.Parent = btn
        btnBorder.Color = COLORS.Accent
        btnBorder.Thickness = 2
        btnBorder.Transparency = 0.15

        local grad = Instance.new("UIGradient")
        grad.Parent = btn
        grad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, COLORS.ButtonGrad1),
            ColorSequenceKeypoint.new(1, COLORS.ButtonGrad2),
        })
        grad.Rotation = 90

        btn.MouseEnter:Connect(function()
            TweenService:Create(btn, TweenInfo.new(0.1), { BackgroundColor3 = COLORS.Accent }):Play()
        end)
        btn.MouseLeave:Connect(function()
            TweenService:Create(btn, TweenInfo.new(0.1), { BackgroundColor3 = COLORS.ButtonGrad1 }):Play()
        end)

        btn.MouseButton1Down:Connect(function()
            TweenService:Create(btn, TweenInfo.new(0.05), { Size = UDim2.new(0, 63, 0, 20) }):Play()
        end)
        btn.MouseButton1Up:Connect(function()
            TweenService:Create(btn, TweenInfo.new(0.05), { Size = UDim2.new(0, 65, 0, 22) }):Play()
        end)

        btn.MouseButton1Click:Connect(function()
            if callback then callback() end
        end)

        return row
    end
    
    -- ============================================================
    -- TOGGLE ROW - GIỐNG BANANA CAT
    -- ============================================================
    local function CreateToggleRow(parent, labelText, defaultValue, callback)
        local row = Instance.new("Frame")
        row.Parent = parent
        row.Size = UDim2.new(1, -6, 0, 30)
        row.BackgroundColor3 = GlassColors["Glass Background"]
        row.BackgroundTransparency = GlassColors["Glass Transparency"] + 0.2
        row.ZIndex = 1
        row.BorderSizePixel = 0

        local rowStroke = Instance.new("UIStroke")
        rowStroke.Parent = row
        rowStroke.Color = COLORS.Accent
        rowStroke.Thickness = 0.5
        rowStroke.Transparency = 0.7

        local label = Instance.new("TextLabel")
        label.Parent = row
        label.Size = UDim2.new(0.65, -10, 1, 0)
        label.Position = UDim2.new(0, 8, 0, 0)
        label.BackgroundTransparency = 1
        label.Text = labelText
        label.TextColor3 = Color3.fromRGB(240, 240, 240)
        label.Font = Enum.Font.Gotham
        label.TextSize = 12
        label.TextXAlignment = Enum.TextXAlignment.Left
        label.TextYAlignment = Enum.TextYAlignment.Center
        label.ZIndex = 2

        local toggleFrame = Instance.new("Frame")
        toggleFrame.Parent = row
        toggleFrame.AnchorPoint = Vector2.new(1, 0.5)
        toggleFrame.Position = UDim2.new(1, -6, 0.5, 0)
        toggleFrame.Size = UDim2.new(0, 40, 0, 20)
        toggleFrame.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
        toggleFrame.BorderSizePixel = 0
        toggleFrame.ZIndex = 2

        local toggleCorner = Instance.new("UICorner")
        toggleCorner.Parent = toggleFrame
        toggleCorner.CornerRadius = UDim.new(1, 0)

        local toggleBall = Instance.new("Frame")
        toggleBall.Parent = toggleFrame
        toggleBall.Size = UDim2.new(0, 16, 0, 16)
        toggleBall.Position = UDim2.new(0, 2, 0.5, -8)
        toggleBall.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        toggleBall.BorderSizePixel = 0
        toggleBall.ZIndex = 3

        local ballCorner = Instance.new("UICorner")
        ballCorner.Parent = toggleBall
        ballCorner.CornerRadius = UDim.new(1, 0)

        local state = defaultValue or false
        
        local function updateToggle()
            if state then
                toggleFrame.BackgroundColor3 = COLORS.Accent
                toggleBall.Position = UDim2.new(0, 22, 0.5, -8)
            else
                toggleFrame.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
                toggleBall.Position = UDim2.new(0, 2, 0.5, -8)
            end
        end
        updateToggle()

        local btn = Instance.new("TextButton")
        btn.Parent = toggleFrame
        btn.Size = UDim2.new(1, 0, 1, 0)
        btn.BackgroundTransparency = 1
        btn.Text = ""
        btn.ZIndex = 4

        btn.MouseButton1Click:Connect(function()
            state = not state
            updateToggle()
            if callback then callback(state) end
        end)

        return {
            SetValue = function(self, val)
                state = val
                updateToggle()
            end,
            GetValue = function(self)
                return state
            end
        }
    end
    
    -- ============================================================
    -- DROPDOWN ROW - GIỐNG BANANA CAT
    -- ============================================================
    local function CreateDropdownRow(parent, labelText, options, defaultOption, callback)
        local row = Instance.new("Frame")
        row.Parent = parent
        row.Size = UDim2.new(1, -6, 0, 30)
        row.BackgroundColor3 = GlassColors["Glass Background"]
        row.BackgroundTransparency = GlassColors["Glass Transparency"] + 0.2
        row.ZIndex = 1
        row.BorderSizePixel = 0

        local rowStroke = Instance.new("UIStroke")
        rowStroke.Parent = row
        rowStroke.Color = COLORS.Accent
        rowStroke.Thickness = 0.5
        rowStroke.Transparency = 0.7

        local label = Instance.new("TextLabel")
        label.Parent = row
        label.Size = UDim2.new(0.5, -10, 1, 0)
        label.Position = UDim2.new(0, 8, 0, 0)
        label.BackgroundTransparency = 1
        label.Text = labelText
        label.TextColor3 = Color3.fromRGB(240, 240, 240)
        label.Font = Enum.Font.Gotham
        label.TextSize = 11
        label.TextXAlignment = Enum.TextXAlignment.Left
        label.TextYAlignment = Enum.TextYAlignment.Center
        label.ZIndex = 2

        local selected = defaultOption or options[1] or ""
        
        local dropBtn = Instance.new("TextButton")
        dropBtn.Parent = row
        dropBtn.AnchorPoint = Vector2.new(1, 0.5)
        dropBtn.Size = UDim2.new(0, 100, 0, 22)
        dropBtn.Position = UDim2.new(1, -6, 0.5, 0)
        dropBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        dropBtn.Text = selected
        dropBtn.TextColor3 = COLORS.Text
        dropBtn.Font = Enum.Font.Gotham
        dropBtn.TextSize = 10
        dropBtn.AutoButtonColor = false
        dropBtn.BorderSizePixel = 0
        dropBtn.ZIndex = 2

        local dropCorner = Instance.new("UICorner")
        dropCorner.Parent = dropBtn
        dropCorner.CornerRadius = UDim.new(0, 4)

        local dropStroke = Instance.new("UIStroke")
        dropStroke.Parent = dropBtn
        dropStroke.Color = COLORS.Accent
        dropStroke.Thickness = 1
        dropStroke.Transparency = 0.5

        local dropdownOpen = false
        local dropdownList = Instance.new("Frame")
        dropdownList.Parent = row
        dropdownList.BackgroundColor3 = GlassColors["Glass Background"]
        dropdownList.BackgroundTransparency = GlassColors["Glass Transparency"] + 0.2
        dropdownList.Size = UDim2.new(0, 100, 0, 0)
        dropdownList.Position = UDim2.new(1, -106, 0, 28)
        dropdownList.ClipsDescendants = true
        dropdownList.ZIndex = 3
        dropdownList.BorderSizePixel = 0

        local listCorner = Instance.new("UICorner")
        listCorner.Parent = dropdownList
        listCorner.CornerRadius = UDim.new(0, 4)

        local listStroke = Instance.new("UIStroke")
        listStroke.Parent = dropdownList
        listStroke.Color = COLORS.Accent
        listStroke.Thickness = 0.5
        listStroke.Transparency = 0.5

        local listLayout = Instance.new("UIListLayout")
        listLayout.Parent = dropdownList
        listLayout.SortOrder = Enum.SortOrder.LayoutOrder
        listLayout.Padding = UDim.new(0, 2)

        local function updateDropdown()
            for _, child in pairs(dropdownList:GetChildren()) do
                if child:IsA("TextButton") then
                    child:Destroy()
                end
            end

            for _, opt in pairs(options) do
                local optBtn = Instance.new("TextButton")
                optBtn.Parent = dropdownList
                optBtn.BackgroundColor3 = GlassColors["Glass Background"]
                optBtn.BackgroundTransparency = GlassColors["Glass Transparency"] + 0.3
                optBtn.Size = UDim2.new(1, 0, 0, 24)
                optBtn.Font = Enum.Font.Gotham
                optBtn.Text = opt
                optBtn.TextColor3 = Color3.fromRGB(220, 220, 230)
                optBtn.TextSize = 10
                optBtn.AutoButtonColor = false
                optBtn.BorderSizePixel = 0

                if opt == selected then
                    optBtn.BackgroundColor3 = COLORS.Accent
                    optBtn.BackgroundTransparency = 0.2
                    optBtn.TextColor3 = COLORS.Text
                end

                optBtn.MouseButton1Click:Connect(function()
                    selected = opt
                    dropBtn.Text = opt
                    if callback then callback(opt) end
                    dropdownOpen = false
                    dropdownList.Size = UDim2.new(0, 100, 0, 0)
                end)
            end

            local contentHeight = #options * 26 + 5
            dropdownList.Size = UDim2.new(0, 100, 0, contentHeight)
        end

        dropBtn.MouseButton1Click:Connect(function()
            dropdownOpen = not dropdownOpen
            if dropdownOpen then
                updateDropdown()
            else
                dropdownList.Size = UDim2.new(0, 100, 0, 0)
            end
        end)

        return {
            SetValue = function(self, val)
                selected = val
                dropBtn.Text = val
            end,
            GetValue = function(self)
                return selected
            end
        }
    end

    -- ============================================================
    -- WINDOW FUNCTIONS
    -- ============================================================
    local windowFunctions = {}
    
    function windowFunctions:AddTab(name)
        local tabData = CreateTab(name, #tabButtons + 1)
        local tabFunctions = {}
        
        function tabFunctions:AddSection(name, isSub)
            local sec = CreateSection(tabData.page, name or "Section", isSub or false)
            return sec
        end
        
        function tabFunctions:AddFunction(label, callback)
            local row = CreateFunctionRow(tabData.page, label, callback)
            return row
        end
        
        function tabFunctions:AddToggle(label, defaultValue, callback)
            local row = CreateToggleRow(tabData.page, label, defaultValue, callback)
            return row
        end
        
        function tabFunctions:AddDropdown(label, options, defaultOption, callback)
            local row = CreateDropdownRow(tabData.page, label, options, defaultOption, callback)
            return row
        end
        
        function tabFunctions:AddButton(setting)
            local row = CreateFunctionRow(tabData.page, setting.Title or "Button", setting.Callback or function() end)
            return row
        end
        
        function tabFunctions:AddToggle(setting)
            local row = CreateToggleRow(tabData.page, setting.Title or "Toggle", setting.Value or false, setting.Callback)
            return row
        end
        
        function tabFunctions:AddDropdown(setting)
            local row = CreateDropdownRow(tabData.page, setting.Title or "Dropdown", setting.Values or {}, setting.Default or "", setting.Callback)
            return row
        end
        
        return tabFunctions
    end
    
    -- Bật GUI
    Library_Function.Gui.Enabled = true
    getgenv().ReadyForGuiLoaded = true
    
    return windowFunctions
end

-- ============================================================
-- HÀM CƠ BẢN
-- ============================================================
function EquipWeapon(weaponName)
    pcall(function()
        local plr = game.Players.LocalPlayer
        local char = plr.Character
        if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hum then return end
        
        if char:FindFirstChild(weaponName) then return true end
        
        local tool = plr.Backpack:FindFirstChild(weaponName)
        if tool then
            hum:EquipTool(tool)
            task.wait(0.1)
            return true
        end
        return false
    end)
end

function AutoHaki()
    pcall(function()
        local plr = game.Players.LocalPlayer
        local char = plr.Character
        if not char then return end
        if char:FindFirstChild("Buso") or char:FindFirstChild("Haki") then
            local haki = char:FindFirstChild("Buso") or char:FindFirstChild("Haki")
            if haki:IsA("Tool") and not haki.Parent == char then
                local hum = char:FindFirstChildOfClass("Humanoid")
                if hum then hum:EquipTool(haki) end
            end
        end
    end)
end

getgenv().ReadyForGuiLoaded = true

-- ============================================================
-- THÔNG BÁO GIỚI THIỆU - GÓC PHẢI DƯỚI
-- ============================================================
task.delay(1.5, function()
    pcall(function()
        Library:Notify({
            Title = "dumemay",
            Content = "✅ Đã tải thành công! Chào " .. game.Players.LocalPlayer.Name,
            Duration = 5
        })
    end)
end)

-- ============================================================
-- TẠO UI CHÍNH
-- ============================================================
local Window = Library:CreateWindow({
    Title = "dumemay",
    SubTitle = "- Blox Fruit",
    SaveFolder = "EclipseHub.json",
    Image = "rbxassetid://123613996022560"
})

-- ============================================================
-- TAB 1: FARM CHÍNH
-- ============================================================
local MainTab = Window:AddTab("⚔ Farm")

MainTab:AddSection("Main", true)

MainTab:AddToggle({
    Title = "Auto Farm Level",
    Value = false,
    Callback = function(state)
        _G.EclipseStartFarm = state
        _G.EclipseLevel = state
    end
})

MainTab:AddToggle({
    Title = "Auto Farm Nearest",
    Value = false,
    Callback = function(state)
        _G.EclipseFarm_Nearest = state
    end
})

MainTab:AddToggle({
    Title = "Accept Quests",
    Value = true,
    Callback = function(state)
        _G.EclipseAcceptQuest = state
    end
})

MainTab:AddDropdown({
    Title = "Farm Mode",
    Values = {"Level", "Nearest", "Bone", "Cake Prince"},
    Default = "Level",
    Callback = function(value)
        _G.EclipseFarmMode = value
    end
})

MainTab:AddFunction("Bring Range: 235", function()
    print("Adjust Bring Range")
end)

-- ============================================================
-- TAB 2: STATS
-- ============================================================
local StatsTab = Window:AddTab("📊 Stats")

StatsTab:AddSection("Auto Stats", true)

StatsTab:AddToggle({
    Title = "Auto Add Melee",
    Value = false,
    Callback = function(state)
        _G.Settings.Stats["Auto Add Melee Stats"] = state
    end
})

StatsTab:AddToggle({
    Title = "Auto Add Defense",
    Value = false,
    Callback = function(state)
        _G.Settings.Stats["Auto Add Defense Stats"] = state
    end
})

StatsTab:AddToggle({
    Title = "Auto Add Sword",
    Value = false,
    Callback = function(state)
        _G.Settings.Stats["Auto Add Sword Stats"] = state
    end
})

StatsTab:AddToggle({
    Title = "Auto Add Fruit",
    Value = false,
    Callback = function(state)
        _G.Settings.Stats["Auto Add Devil Fruit Stats"] = state
    end
})

-- ============================================================
-- TAB 3: TELEPORT
-- ============================================================
local TeleportTab = Window:AddTab("🚀 TP")

TeleportTab:AddSection("Teleport", true)

TeleportTab:AddFunction("TP to First Sea", function()
    pcall(function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TravelMain")
        Library:Notify({Title = "Teleport", Content = "Đã đến First Sea!", Duration = 2})
    end)
end)

TeleportTab:AddFunction("TP to Second Sea", function()
    pcall(function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TravelDressrosa")
        Library:Notify({Title = "Teleport", Content = "Đã đến Second Sea!", Duration = 2})
    end)
end)

TeleportTab:AddFunction("TP to Third Sea", function()
    pcall(function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TravelZou")
        Library:Notify({Title = "Teleport", Content = "Đã đến Third Sea!", Duration = 2})
    end)
end)

-- ============================================================
-- TAB 4: MISC
-- ============================================================
local MiscTab = Window:AddTab("⚙ Misc")

MiscTab:AddSection("Utilities", true)

MiscTab:AddFunction("Join Pirates", function()
    pcall(function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("SetTeam", "Pirates")
        Library:Notify({Title = "Team", Content = "Joined Pirates!", Duration = 2})
    end)
end)

MiscTab:AddFunction("Join Marines", function()
    pcall(function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("SetTeam", "Marines")
        Library:Notify({Title = "Team", Content = "Joined Marines!", Duration = 2})
    end)
end)

MiscTab:AddFunction("Rejoin Server", function()
    pcall(function()
        game:GetService("TeleportService"):Teleport(game.PlaceId)
    end)
end)

MiscTab:AddFunction("Server Hop", function()
    pcall(function()
        local module = loadstring(game:HttpGet("https://raw.githubusercontent.com/raw-scriptpastebin/FE/main/Server_Hop_Settings"))()
        if module then module:Teleport(game.PlaceId) end
    end)
end)

-- ============================================================
-- TAB 5: SETTINGS
-- ============================================================
local SettingsTab = Window:AddTab("🔧 Settings")

SettingsTab:AddSection("Settings", true)

SettingsTab:AddToggle({
    Title = "Fast Attack",
    Value = false,
    Callback = function(state)
        _G.Settings.Setting["Fast Attack"] = state
    end
})

SettingsTab:AddToggle({
    Title = "Bring Mob",
    Value = false,
    Callback = function(state)
        _G.Settings.Setting["Bring Mob"] = state
    end
})

SettingsTab:AddToggle({
    Title = "Fix Lag",
    Value = false,
    Callback = function(state)
        getgenv().FixLagEnabled = state
    end
})

print("========================================")
print("✅ DU MEMAY HUB - BANANA CAT STYLE V2 LOADED!")
print("📦 Chỉ di chuyển được tiêu đề 'dumemay - Blox Fruit'")
print("📋 Tab cột 1 dạng chữ, không icon")
print("========================================")