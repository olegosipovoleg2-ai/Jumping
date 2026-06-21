local Players = game:GetService("Players")
local player = Players.LocalPlayer

local JUMP = 80

local function applyJump(character)
    local humanoid = character:WaitForChild("Humanoid")

    humanoid.UseJumpPower = true
    humanoid.JumpPower = JUMP
end

if player.Character then
    applyJump(player.Character)
end

player.CharacterAdded:Connect(applyJump)
