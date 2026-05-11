local ui = game:GetService("CoreGui"):FindFirstChild("ИмяТвоегоGUI") -- Замени на название своей переменной окна
if syn and syn.protect_gui then
    syn.protect_gui(ui) -- Защита для Synapse X
    ui.Parent = game:GetService("CoreGui")
elseif gethui then
    ui.Parent = gethui() -- Для новых эксплойтов (Electron, Hydrogen)
else
    ui.Parent = game:GetService("CoreGui")
end

Section:NewButton("Анти-Кик (Bypass)", "Блокирует попытки выкинуть с сервера", function()
    local mt = getrawmetatable(game)
    local old = mt.__namecall
    setreadonly(mt, false)
    
    mt.__namecall = newcclosure(function(self, ...)
        local method = getnamecallmethod()
        if method == "Kick" or method == "kick" then
            return nil -- Блокирует вызов функции Kick
        end
        return old(self, ...)
    end)
    setreadonly(mt, true)
end)

Section:NewButton("Скрыть изменения (Anti-Admins)", "Админы не увидят чит-параметры", function()
    local g = getrawmetatable(game)
    local index = g.__index
    setreadonly(g, false)

    g.__index = newcclosure(function(self, key)
        if not checkcaller() then -- Если проверяет скрипт игры
            if key == "WalkSpeed" then return 16 end
            if key == "JumpPower" then return 50 end
            if key == "Health" then return 100 end
        end
        return index(self, key)
    end)
    setreadonly(g, true)
end)

Section:NewButton("Очистить логи", "Удаляет записи о выполнении скриптов", function()
    game:GetService("LogService"):ClearOutput()
    -- Дополнительно можно скрыть сообщения в консоли разработчика (F9)
end)





local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/Robojini/Tuturial_UI_Library/main/UI_Template_1"))()
--[[ 
В данный момент стоит тема "RJTheme3" ,
вы можете использовать другую тему приведённую ниже -
"RJTheme1"
"RJTheme2"
"RJTheme3"
"RJTheme4"
"RJTheme5"
"RJTheme6"
"RJTheme7"
"RJTheme8"
//////////////////////////////////////////////////////////////////

Что бы сделать свою тему , уберите часть скрипта из "комминтариев" ,
который находится чуть ниже , и вместо "RJTheme3" в переменной "Windows" - 
напишите переменную которая используется в скрипте чуть ниже .
]]
--[[
local colors = {
    -- Цвет фона у Секций
    SchemeColor = Color3.fromRGB(150, 72, 148),
    -- Цвет фона в правой части UI
    Background = Color3.fromRGB(15,15,15),
    -- Цвет фона в левой части UI
    Header = Color3.fromRGB(15,15,15),
    -- Цвет текста
    TextColor = Color3.fromRGB(255,255,255),
    -- Цвет фона у кнопок
    ElementColor = Color3.fromRGB(20, 20, 20)
}
]]
-- Создать окно UI
local Window = Library.CreateLib("Универсал 1.0v", "RJTheme1")

-- Секция
local Tab = Window:NewTab("Main")

-- Подсекция
local Section = Tab:NewSection("ЕСТЬ РИСК БАНА")

-- Заголовок
Section:NewLabel("Очень крутой скрипт")

-- Кнопка
Section:NewButton("Убрать темноту", "Делает всё ярким", function()
    local lighting = game:GetService("Lighting")
    lighting.Brightness = 2
    lighting.ClockTime = 14
    lighting.FogEnd = 100000
    lighting.GlobalShadows = false
    
    for i, v in pairs(lighting:GetDescendants()) do
        if v:IsA("Sky") or v:IsA("Atmosphere") then
            v:Destroy()
        end
    end
end)

local runService = game:GetService("RunService")
local userInputService = game:GetService("UserInputService")
local camera = workspace.CurrentCamera
local player = game.Players.LocalPlayer

local freecamActive = false
local freecamSpeed = 1
local cameraConn = nil
local tempPart = nil

Section:NewToggle("Свободная камера (почти)", "Летай камерой отдельно от тела.", function(state)
    freecamActive = state
    
    if freecamActive then
        -- Создаем временную деталь, за которой будет следить камера, чтобы не дергаться
        tempPart = Instance.new("Part")
        tempPart.Anchored = true
        tempPart.CanCollide = false
        tempPart.Transparency = 1
        tempPart.Position = camera.CFrame.Position
        tempPart.Parent = workspace
        
        camera.CameraSubject = tempPart
        camera.CameraType = Enum.CameraType.FreeLook
        
        -- Цикл движения камеры
        cameraConn = runService.RenderStepped:Connect(function(dt)
            local moveVector = Vector3.new(0, 0, 0)
            
            -- Управление W,A,S,D, Q(вниз), E(вверх)
            if userInputService:IsKeyDown(Enum.KeyCode.W) then
                moveVector = moveVector + camera.CFrame.LookVector
            end
            if userInputService:IsKeyDown(Enum.KeyCode.S) then
                moveVector = moveVector - camera.CFrame.LookVector
            end
            if userInputService:IsKeyDown(Enum.KeyCode.A) then
                moveVector = moveVector - camera.CFrame.RightVector
            end
            if userInputService:IsKeyDown(Enum.KeyCode.D) then
                moveVector = moveVector + camera.CFrame.RightVector
            end
            if userInputService:IsKeyDown(Enum.KeyCode.E) then
                moveVector = moveVector + Vector3.new(0, 1, 0)
            end
            if userInputService:IsKeyDown(Enum.KeyCode.Q) then
                moveVector = moveVector - Vector3.new(0, 1, 0)
            end
            
            if moveVector.Magnitude > 0 then
                tempPart.CFrame = tempPart.CFrame + (moveVector.Unit * freecamSpeed)
            end
        end)
    else
        -- Возвращаем всё как было
        if cameraConn then cameraConn:Disconnect() end
        if tempPart then tempPart:Destroy() end
        
        camera.CameraSubject = player.Character:FindFirstChild("Humanoid")
        camera.CameraType = Enum.CameraType.Custom
    end
end)


-- Эти переменные должны быть в самом верху скрипта (вне Toggle)
local player = game.Players.LocalPlayer
local runService = game:GetService("RunService")
local userInputService = game:GetService("UserInputService")
local flySpeed = 50
local flyConn = nil
local bv = nil
local bg = nil

Section:NewToggle("Полёт", "Управление: W,A,S,D + Камера", function(state)
    if state then
        local character = player.Character
        if not character then return end
        local hrp = character:WaitForChild("HumanoidRootPart")
        local hum = character:WaitForChild("Humanoid")
        local camera = workspace.CurrentCamera
        
        hum.PlatformStand = true
        
        bv = Instance.new("BodyVelocity")
        bv.MaxForce = Vector3.new(1, 1, 1) * 10^6
        bv.Velocity = Vector3.new(0, 0, 0)
        bv.Parent = hrp
        
        bg = Instance.new("BodyGyro")
        bg.MaxTorque = Vector3.new(1, 1, 1) * 10^6
        bg.P = 9000
        bg.Parent = hrp
        
        flyConn = runService.RenderStepped:Connect(function()
            local direction = Vector3.new(0, 0, 0)
            
            -- Проверяем нажатые клавиши для управления направлением
            if userInputService:IsKeyDown(Enum.KeyCode.W) then
                direction = direction + camera.CFrame.LookVector
            end
            if userInputService:IsKeyDown(Enum.KeyCode.S) then
                direction = direction - camera.CFrame.LookVector
            end
            if userInputService:IsKeyDown(Enum.KeyCode.A) then
                direction = direction - camera.CFrame.RightVector
            end
            if userInputService:IsKeyDown(Enum.KeyCode.D) then
                direction = direction + camera.CFrame.RightVector
            end
            if userInputService:IsKeyDown(Enum.KeyCode.Space) then
                direction = direction + Vector3.new(0, 1, 0)
            end
            if userInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
                direction = direction - Vector3.new(0, 1, 0)
            end

            -- Если нажаты кнопки — летим, если нет — плавно тормозим
            if direction.Magnitude > 0 then
                bv.Velocity = direction.Unit * flySpeed
            else
                bv.Velocity = Vector3.new(0, 0, 0)
            end
            
            bg.CFrame = camera.CFrame
        end)
    else
        -- Выключение
        if flyConn then flyConn:Disconnect() flyConn = nil end
        if bv then bv:Destroy() bv = nil end
        if bg then bg:Destroy() bg = nil end
        if player.Character and player.Character:FindFirstChild("Humanoid") then
            player.Character.Humanoid.PlatformStand = false
        end
    end
end)






-- Слайдер
Section:NewSlider("Скорость", "Увеличь свою скорость", 500, 0, function(s) -- 500 (Макс. значение) | 0 (Мин. значение)
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = s
end)

Section:NewSlider("Сила прыжка", "Увеличь свою силу прыжка", 500, 0, function(d) -- 500 (Макс. значение) | 0 (Мин. значение)
    game.Players.LocalPlayer.Character.Humanoid.JumpPower = d
end)
-- Текст Бокс
Section:NewTextBox("ТП к игроку", "Введите ник (можно часть)", function(txt)
    local target = nil
    for _, v in pairs(game.Players:GetPlayers()) do
        if v.Name:lower():find(txt:lower()) or v.DisplayName:lower():find(txt:lower()) then
            target = v
            break
        end
    end
    
    if target and target.Character then
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = target.Character.HumanoidRootPart.CFrame
    end
end)
 


-- Бинд на клавиши
Section:NewButton("Запустить Infinite Yield", "Консоль админ-команд", function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
end)

-- Дропдаун
Section:NewDropdown("Смена неба", "Измени вид мира", {"Стандарт", "Космос", "Розовый закат"}, function(option)
    local lighting = game:GetService("Lighting")
    if option == "Стандарт" then
        lighting.ClockTime = 14
    elseif option == "Космос" then
        -- Пример: меняет время на глубокую ночь
        lighting.ClockTime = 0
    elseif option == "Розовый закат" then
        lighting.ClockTime = 18
    end
end)

Section:NewDropdown("Оптимизация (FPS) БЕТА", "Убирает лишние детали", {"Макс. Графика", "Средняя", "Картошка (FPS Boost)"}, function(option)
    if option == "Картошка (FPS Boost)" then
        for _, v in pairs(game:GetDescendants()) do
            if v:IsA("Part") or v:IsA("MeshPart") then
                v.Material = Enum.Material.Plastic
                v.Reflectance = 0
            end
        end
    end
    -- И так далее для других режимов
end)
