-- Configuración básica
local Settings = {
    Aimbot = true,
    AimPart = "Head", -- Puede ser "Head", "UpperTorso", etc.
    Smoothing = 0.5, -- Cuanto más bajo, más rápido apunta
    FOV = 150
}

local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()
local Camera = game:GetService("Workspace").CurrentCamera

-- Función para obtener el enemigo más cercano al mouse
local function GetClosestPlayer()
    local Target = nil
    local ShortestDistance = Settings.FOV

    for _, v in pairs(Players:GetPlayers()) do
        if v ~= LocalPlayer and v.Team ~= LocalPlayer.Team and v.Character and v.Character:FindFirstChild(Settings.AimPart) then
            local Pos, OnScreen = Camera:WorldToViewportPoint(v.Character[Settings.AimPart].Position)
            if OnScreen then
                local Distance = (Vector2.new(Pos.X, Pos.Y) - Vector2.new(Mouse.X, Mouse.Y)).Magnitude
                if Distance < ShortestDistance then
                    Target = v
                    ShortestDistance = Distance
                end
            end
        end
    end
    return Target
end

-- Bucle principal
RunService.RenderStepped:Connect(function()
    if Settings.Aimbot then
        local Target = GetClosestPlayer()
        if Target and Target.Character then
            -- Suavizado de la cámara hacia el objetivo
            Camera.CFrame = CFrame.new(Camera.CFrame.Position, Target.Character[Settings.AimPart].Position)
        end
    end
end)

print("Aimbot de Arsenal Cargado")
