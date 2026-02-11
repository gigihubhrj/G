-- Script corregido y funcional - discord.gg/25ms

local genv = getgenv()
local fenv = getfenv()
local TweenService = game:GetService('TweenService')
local UserInputService = game:GetService('UserInputService')
local RunService = game:GetService('RunService')
local CoreGui = game:GetService('CoreGui')
local PlayerGui = game:GetService('Players').LocalPlayer:WaitForChild('PlayerGui')

-- Colores definidos
local ColorDarkBg = Color3.fromRGB(25, 25, 30)
local ColorLightText = Color3.fromRGB(240, 240, 240)
local ColorGray = Color3.fromRGB(100, 100, 100)
local ColorRed = Color3.fromRGB(235, 77, 75)
local ColorGreen = Color3.fromRGB(75, 235, 100)
local ColorDarkGray = Color3.fromRGB(60, 60, 65)
local ColorWhite = Color3.fromRGB(255, 255, 255)

-- Crear ScreenGui principal
local ScreenGui = Instance.new('ScreenGui')
ScreenGui.Name = 'CompactDashboardUI'
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = gethui()
ScreenGui.DisplayOrder = 999
ScreenGui.ResetOnSpawn = false

genv.DiessonUI = ScreenGui

-- Frame principal
local MainFrame = Instance.new('Frame')
MainFrame.Visible = false
MainFrame.ClipsDescendants = true
MainFrame.Parent = ScreenGui
MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
MainFrame.Name = 'MainFrame'
MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
MainFrame.Size = UDim2.new(0, 500, 0, 300)
MainFrame.BorderSizePixel = 0
MainFrame.BackgroundColor3 = ColorDarkBg

-- Widget minimizado
local MinimizedWidget = Instance.new('TextButton')
MinimizedWidget.Visible = false
MinimizedWidget.AutoButtonColor = false
MinimizedWidget.Name = 'MinimizedWidget'
MinimizedWidget.Position = UDim2.new(0.1, 0, 0.1, 0)
MinimizedWidget.Parent = ScreenGui
MinimizedWidget.Size = UDim2.new(0, 50, 0, 50)
MinimizedWidget.BorderSizePixel = 0
MinimizedWidget.BackgroundColor3 = ColorDarkBg

local WidgetCorner = Instance.new('UICorner')
WidgetCorner.CornerRadius = UDim.new(0, 10)
WidgetCorner.Parent = MinimizedWidget

local WidgetStroke = Instance.new('UIStroke')
WidgetStroke.Color = ColorDarkGray
WidgetStroke.Thickness = 2
WidgetStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
WidgetStroke.Parent = MinimizedWidget

local WidgetContainer = Instance.new('Frame')
WidgetContainer.Parent = MinimizedWidget
WidgetContainer.BackgroundTransparency = 1
WidgetContainer.Size = UDim2.new(1, 0, 1, 0)

local WidgetLayout = Instance.new('UIListLayout')
WidgetLayout.VerticalAlignment = Enum.VerticalAlignment.Center
WidgetLayout.FillDirection = Enum.FillDirection.Horizontal
WidgetLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
WidgetLayout.Parent = WidgetContainer
WidgetLayout.Padding = UDim.new(0, 0)

local TextLabelD = Instance.new('TextLabel')
TextLabelD.Font = Enum.Font.GothamBlack
TextLabelD.BackgroundTransparency = 1
TextLabelD.TextColor3 = ColorLightText
TextLabelD.Parent = WidgetContainer
TextLabelD.Text = 'D'
TextLabelD.TextSize = 24
TextLabelD.Size = UDim2.new(0, 16, 0, 30)

local TextLabelL = Instance.new('TextLabel')
TextLabelL.Font = Enum.Font.GothamBlack
TextLabelL.BackgroundTransparency = 1
TextLabelL.TextColor3 = Color3.fromRGB(88, 101, 242)
TextLabelL.Parent = WidgetContainer
TextLabelL.Text = 'L'
TextLabelL.TextSize = 24
TextLabelL.Size = UDim2.new(0, 16, 0, 30)

-- Frame de introducción
local IntroFrame = Instance.new('Frame')
IntroFrame.AnchorPoint = Vector2.new(0.5, 0.5)
IntroFrame.BackgroundColor3 = ColorDarkBg
IntroFrame.Name = 'IntroFrame'
IntroFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
IntroFrame.Parent = ScreenGui
IntroFrame.ZIndex = 2000
IntroFrame.BorderSizePixel = 0
IntroFrame.Size = UDim2.new(0, 500, 0, 300)

local IntroCorner = Instance.new('UICorner')
IntroCorner.CornerRadius = UDim.new(0, 10)
IntroCorner.Parent = IntroFrame

local IntroStroke = Instance.new('UIStroke')
IntroStroke.Color = ColorDarkGray
IntroStroke.Thickness = 2
IntroStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
IntroStroke.Parent = IntroFrame

local TitleLabel = Instance.new('TextLabel')
TitleLabel.TextColor3 = ColorWhite
TitleLabel.Parent = IntroFrame
TitleLabel.Text = "Diesson's OP LAGGER"
TitleLabel.AnchorPoint = Vector2.new(0.5, 0.5)
TitleLabel.Font = Enum.Font.GothamBlack
TitleLabel.BackgroundTransparency = 1
TitleLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
TitleLabel.TextSize = 26
TitleLabel.Size = UDim2.new(1, 0, 0, 40)

local ProgressBarBg = Instance.new('Frame')
ProgressBarBg.AnchorPoint = Vector2.new(0.5, 0.5)
ProgressBarBg.BackgroundTransparency = 1
ProgressBarBg.Position = UDim2.new(0.5, 0, 0.5, 25)
ProgressBarBg.Parent = IntroFrame
ProgressBarBg.Size = UDim2.new(0, 250, 0, 4)
ProgressBarBg.BackgroundColor3 = Color3.fromRGB(20, 20, 25)

local ProgressBgCorner = Instance.new('UICorner')
ProgressBgCorner.CornerRadius = UDim.new(0, 2)
ProgressBgCorner.Parent = ProgressBarBg

local ProgressBar = Instance.new('Frame')
ProgressBar.BackgroundTransparency = 1
ProgressBar.Parent = ProgressBarBg
ProgressBar.Size = UDim2.new(0, 0, 1, 0)
ProgressBar.BorderSizePixel = 0
ProgressBar.BackgroundColor3 = Color3.fromRGB(88, 101, 242)

local ProgressCorner = Instance.new('UICorner')
ProgressCorner.CornerRadius = UDim.new(0, 2)
ProgressCorner.Parent = ProgressBar

local ProgressText = Instance.new('TextLabel')
ProgressText.TextColor3 = ColorWhite
ProgressText.TextTransparency = 1
ProgressText.Text = '0%'
ProgressText.AnchorPoint = Vector2.new(0.5, 0.5)
ProgressText.Font = Enum.Font.GothamBold
ProgressText.BackgroundTransparency = 1
ProgressText.Position = UDim2.new(0.5, 0, 1, 10)
ProgressText.Parent = ProgressBarBg
ProgressText.TextSize = 11
ProgressText.Size = UDim2.new(1, 0, 0, 15)

-- Animación de introducción
task.spawn(function()
    task.wait(1.3)

    local titleTween = TweenService:Create(TitleLabel, TweenInfo.new(0.8, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
        TextSize = 20,
        Position = UDim2.new(0.5, 0, 0.42, 0),
    })
    titleTween:Play()

    local bgTween = TweenService:Create(ProgressBarBg, TweenInfo.new(0.5), {BackgroundTransparency = 0})
    bgTween:Play()

    local barTween = TweenService:Create(ProgressBar, TweenInfo.new(0.5), {BackgroundTransparency = 0})
    barTween:Play()

    local textTween = TweenService:Create(ProgressText, TweenInfo.new(0.5), {TextTransparency = 0})
    textTween:Play()
    
    task.wait(0.6)

    local progressTween = TweenService:Create(ProgressBar, TweenInfo.new(2, Enum.EasingStyle.Linear), {
        Size = UDim2.new(1, 0, 1, 0),
    })
    progressTween:Play()

    -- Actualizar porcentaje de progreso correctamente
    for i = 0, 100, 2 do
        ProgressText.Text = i .. '%'
        task.wait(0.04)
    end
    
    ProgressText.Text = '100%'
    task.wait(0.5)
    
    -- Ocultar intro y mostrar MainFrame
    IntroFrame.Visible = false
    MainFrame.Visible = true
end)

-- Esquinas redondeadas para MainFrame
local MainCorner = Instance.new('UICorner')
MainCorner.CornerRadius = UDim.new(0, 10)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new('UIStroke')
MainStroke.Color = ColorDarkGray
MainStroke.Thickness = 2
MainStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
MainStroke.Parent = MainFrame

-- Popup de cierre
local ClosePopup = Instance.new('Frame')
ClosePopup.AnchorPoint = Vector2.new(0.5, 0.5)
ClosePopup.Visible = false
ClosePopup.Name = 'ClosePopup'
ClosePopup.Position = UDim2.new(0.5, 0, 0.5, 0)
ClosePopup.Parent = ScreenGui
ClosePopup.ZIndex = 3000
ClosePopup.Size = UDim2.new(0, 280, 0, 130)
ClosePopup.BackgroundColor3 = ColorDarkBg

local PopupCorner = Instance.new('UICorner')
PopupCorner.CornerRadius = UDim.new(0, 10)
PopupCorner.Parent = ClosePopup

local PopupStroke = Instance.new('UIStroke')
PopupStroke.Color = ColorDarkGray
PopupStroke.Thickness = 2
PopupStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
PopupStroke.Parent = ClosePopup

local PopupText = Instance.new('TextLabel')
PopupText.TextWrapped = true
PopupText.TextColor3 = ColorLightText
PopupText.Parent = ClosePopup
PopupText.Text = 'Are you sure you want to close the ui?'
PopupText.Font = Enum.Font.GothamBold
PopupText.BackgroundTransparency = 1
PopupText.Position = UDim2.new(0, 15, 0, 15)
PopupText.TextSize = 14
PopupText.Size = UDim2.new(1, -30, 0, 50)

local YesButton = Instance.new('TextButton')
YesButton.TextColor3 = ColorLightText
YesButton.Parent = ClosePopup
YesButton.Text = 'Yes'
YesButton.AutoButtonColor = true
YesButton.Font = Enum.Font.GothamBold
YesButton.Position = UDim2.new(0, 20, 1, -45)
YesButton.Size = UDim2.new(0, 110, 0, 32)
YesButton.TextSize = 12
YesButton.BackgroundColor3 = ColorRed

local YesCorner = Instance.new('UICorner')
YesCorner.CornerRadius = UDim.new(0, 6)
YesCorner.Parent = YesButton

local NoButton = Instance.new('TextButton')
NoButton.TextColor3 = ColorLightText
NoButton.Parent = ClosePopup
NoButton.Text = 'No'
NoButton.AutoButtonColor = true
NoButton.Font = Enum.Font.GothamBold
NoButton.Position = UDim2.new(1, -130, 1, -45)
NoButton.Size = UDim2.new(0, 110, 0, 32)
NoButton.TextSize = 12
NoButton.BackgroundColor3 = Color3.fromRGB(40, 40, 45)

local NoCorner = Instance.new('UICorner')
NoCorner.CornerRadius = UDim.new(0, 6)
NoCorner.Parent = NoButton

-- Eventos del popup
YesButton.MouseButton1Click:Connect(function()
    -- Cerrar la UI completamente
    ScreenGui:Destroy()
end)

NoButton.MouseButton1Click:Connect(function()
    -- Ocultar el popup
    ClosePopup.Visible = false
end)

-- Barra de arrastre
local DragBar = Instance.new('Frame')
DragBar.Name = 'DragBar'
DragBar.Position = UDim2.new(0, 0, 0, 0)
DragBar.Parent = MainFrame
DragBar.Size = UDim2.new(1, 0, 0, 30)
DragBar.BorderSizePixel = 0
DragBar.BackgroundColor3 = Color3.fromRGB(20, 20, 25)

local DragBarCorner = Instance.new('UICorner')
DragBarCorner.CornerRadius = UDim.new(0, 10)
DragBarCorner.Parent = DragBar

local DragBarPadding = Instance.new('UIPadding')
DragBarPadding.PaddingTop = UDim.new(0, 0)
DragBarPadding.PaddingBottom = UDim.new(0, 0)
DragBarPadding.Parent = DragBar
DragBarPadding.PaddingLeft = UDim.new(0, 14)
DragBarPadding.PaddingRight = UDim.new(0, 0)

local TitleText = Instance.new('TextLabel')
TitleText.TextColor3 = Color3.fromRGB(220, 220, 225)
TitleText.Parent = DragBar
TitleText.Text = 'Controller'
TitleText.Font = Enum.Font.GothamBold
TitleText.BackgroundTransparency = 1
TitleText.TextXAlignment = Enum.TextXAlignment.Left
TitleText.TextYAlignment = Enum.TextYAlignment.Center
TitleText.TextSize = 13
TitleText.Size = UDim2.new(0.6, 0, 1, 0)

local ButtonsContainer = Instance.new('Frame')
ButtonsContainer.AnchorPoint = Vector2.new(1, 0)
ButtonsContainer.BackgroundTransparency = 1
ButtonsContainer.Position = UDim2.new(1, 0, 0, 0)
ButtonsContainer.Parent = DragBar
ButtonsContainer.Size = UDim2.new(0, 90, 1, 0)

local CloseButton = Instance.new('TextButton')
CloseButton.Position = UDim2.new(1, -45, 0, 0)
CloseButton.Font = Enum.Font.GothamBold
CloseButton.BackgroundTransparency = 1
CloseButton.TextColor3 = ColorRed
CloseButton.Parent = ButtonsContainer
CloseButton.Text = 'X'
CloseButton.TextSize = 16
CloseButton.Size = UDim2.new(0, 45, 1, 0)

local MinimizeButton = Instance.new('TextButton')
MinimizeButton.Position = UDim2.new(1, -90, 0, 0)
MinimizeButton.Font = Enum.Font.GothamBold
MinimizeButton.BackgroundTransparency = 1
MinimizeButton.TextColor3 = Color3.fromRGB(150, 150, 150)
MinimizeButton.Parent = ButtonsContainer
MinimizeButton.Text = '-'
MinimizeButton.TextSize = 24
MinimizeButton.Size = UDim2.new(0, 45, 1, 0)

-- Eventos de los botones
CloseButton.MouseEnter:Connect(function()
    CloseButton.TextColor3 = Color3.fromRGB(255, 100, 100)
end)

CloseButton.MouseLeave:Connect(function()
    CloseButton.TextColor3 = ColorRed
end)

CloseButton.MouseButton1Click:Connect(function()
    ClosePopup.Visible = true
end)

MinimizeButton.MouseEnter:Connect(function()
    MinimizeButton.TextColor3 = Color3.fromRGB(200, 200, 200)
end)

MinimizeButton.MouseLeave:Connect(function()
    MinimizeButton.TextColor3 = Color3.fromRGB(150, 150, 150)
end)

MinimizeButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
    MinimizedWidget.Visible = true
end)

-- Evento para restaurar desde el widget minimizado
MinimizedWidget.MouseButton1Click:Connect(function()
    MinimizedWidget.Visible = false
    MainFrame.Visible = true
end)

-- Sidebar
local Sidebar = Instance.new('Frame')
Sidebar.Name = 'Sidebar'
Sidebar.Position = UDim2.new(0, 0, 0, 30)
Sidebar.Parent = MainFrame
Sidebar.Size = UDim2.new(0, 130, 1, -30)
Sidebar.BackgroundColor3 = Color3.fromRGB(32, 32, 38)

local SidebarCorner = Instance.new('UICorner')
SidebarCorner.CornerRadius = UDim.new(0, 10)
SidebarCorner.Parent = Sidebar

-- Funcionalidad de arrastre
local dragging = false
local dragInput
local dragStart
local startPos

local function update(input)
    local delta = input.Position - dragStart
    MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

DragBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
        
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

DragBar.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        update(input)
    end
end)

-- Widget minimizado también arrastrable
local draggingWidget = false
local dragInputWidget
local dragStartWidget
local startPosWidget

local function updateWidget(input)
    local delta = input.Position - dragStartWidget
    MinimizedWidget.Position = UDim2.new(startPosWidget.X.Scale, startPosWidget.X.Offset + delta.X, startPosWidget.Y.Scale, startPosWidget.Y.Offset + delta.Y)
end

MinimizedWidget.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        draggingWidget = true
        dragStartWidget = input.Position
        startPosWidget = MinimizedWidget.Position
        
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                draggingWidget = false
            end
        end)
    end
end)

MinimizedWidget.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInputWidget = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInputWidget and draggingWidget then
        updateWidget(input)
    end
end)

print("Diesson's OP LAGGER - UI Loaded Successfully!")
