-- Script Avancé pour Escape Tsunami
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:wait()
local Humanoid = Character:FindFirstChild("Humanoid")

-- Anti-Die (God Mode simple)
Humanoid.MaxHealth = math.huge
Humanoid.Health = math.huge

-- Infinite Jump
local function onCharacterAdded(char)
    char:FindFirstChild("Humanoid").JumpPower = 500
end
LocalPlayer.CharacterAdded:connect(onCharacterAdded)
Humanoid.JumpPower = 500

-- Déverrouillage murs VIP (souvent lié au contournement, peut nécessiter des ajustements spécifiques au jeu)
-- Cette partie dépend fortement de la structure du jeu et peut ne pas fonctionner directement.
-- C'est un exemple de script "Wall Pass" :
for i, v in pairs(game.Workspace:GetDescendants()) do
    if v:IsA("BasePart") and (v.Name:lower():find("vip") or v.Name:lower():find("wall")) then
        v.CanCollide = false
    end
end

print("Script Avancé Tsunami chargé avec God Mode, Infinite Jump et Wall Pass !")

