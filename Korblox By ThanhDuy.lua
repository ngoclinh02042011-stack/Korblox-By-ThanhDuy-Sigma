getgenv().Mscuaz_Korblox = true
getgenv().MscuazTheBest = "Blah"

repeat task.wait() until game:IsLoaded()

pcall(function()
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "🔥 ThanhDuy HUB 🔥",
        Text = "Following TikTok ThanhDuy đẳng cấp",
        Duration = 5
    })
end)

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- Check credit
local function kickIfNoCredit()
    local credit = getgenv().MscuazTheBest
    if type(credit) ~= "string" or credit ~= "Blah" then
        LocalPlayer:Kick("Pls Don't Remove The Credit")
        return false
    end
    return true
end

if not kickIfNoCredit() then return end

-- Apply Korblox
local function applyKorblox(character)
    if not getgenv().Mscuaz_Korblox then return end

    local humanoid = character:WaitForChild("Humanoid")

    if humanoid.RigType == Enum.HumanoidRigType.R15 then
        local rightLower = character:FindFirstChild("RightLowerLeg")
        local rightUpper = character:FindFirstChild("RightUpperLeg")
        local rightFoot  = character:FindFirstChild("RightFoot")

        if rightLower then
            rightLower.MeshId = "http://www.roblox.com/asset/?id=902942093"
            rightLower.Transparency = 1
        end

        if rightUpper then
            rightUpper.MeshId = "http://www.roblox.com/asset/?id=902942096"
            rightUpper.TextureID = "http://roblox.com/asset/?id=902843398"
        end

        if rightFoot then
            rightFoot.MeshId = "http://www.roblox.com/asset/?id=902942089"
            rightFoot.Transparency = 1
        end
    else
        -- R6
        local leg = character:FindFirstChild("Right Leg")
        if leg then
            leg.Transparency = 1

            if character:FindFirstChild("Mscuaz_1") then
                character.Mscuaz_1:Destroy()
            end

            local part = Instance.new("Part")
            part.Name = "Mscuaz_1"
            part.Size = Vector3.new(1, 2, 1)
            part.Anchored = false
            part.CanCollide = false
            part.Position = leg.Position + Vector3.new(0, 0.75, 0)
            part.Parent = character

            local weld = Instance.new("WeldConstraint")
            weld.Part0 = part
            weld.Part1 = leg
            weld.Parent = part

            local mesh = Instance.new("SpecialMesh")
            mesh.MeshType = Enum.MeshType.FileMesh
            mesh.MeshId = "http://www.roblox.com/asset/?id=902942093"
            mesh.TextureId = "http://roblox.com/asset/?id=902843398"
            mesh.Scale = Vector3.new(0.85, 1.25, 0.85)
            mesh.Parent = part
        end
    end
end

local function onCharacterAdded(character)
    character:WaitForChild("Humanoid")
    applyKorblox(character)
end

if LocalPlayer.Character then
    onCharacterAdded(LocalPlayer.Character)
end

LocalPlayer.CharacterAdded:Connect(onCharacterAdded)