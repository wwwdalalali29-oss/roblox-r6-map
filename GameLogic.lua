-- Game Logic and Player Controller
-- Handles player movement, coin collection, and game rules

local GameLogic = {}
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local playerStats = {}

-- Initialize player stats
local function InitializePlayer(player)
    playerStats[player.UserId] = {
        coins = 0,
        score = 0,
        level = 1,
        lastCheckpoint = Vector3.new(0, 5, 0)
    }
    print("Player " .. player.Name .. " initialized")
end

-- Coin collection
local function SetupCoinCollection(character)
    if character:FindFirstChild("HumanoidRootPart") then
        local rootPart = character:FindFirstChild("HumanoidRootPart")
        local touchConnection
        
        touchConnection = rootPart.Touched:Connect(function(hit)
            if hit.Name:match("Coin") then
                local player = Players:FindFirstChild(character.Name)
                if player then
                    playerStats[player.UserId].coins = playerStats[player.UserId].coins + 1
                    playerStats[player.UserId].score = playerStats[player.UserId].score + 10
                    hit:Destroy()
                    print(player.Name .. " collected a coin! Total: " .. playerStats[player.UserId].coins)
                end
            end
        end)
        
        -- Cleanup on death
        character:WaitForChild("Humanoid").Died:Connect(function()
            touchConnection:Disconnect()
        end)
    end
end

-- Rotate coins
local function RotateCoins()
    for _, coin in pairs(workspace:FindFirstChild("Coin", true) and workspace:GetChildren() or {}) do
        if coin.Name:match("Coin") then
            coin.CFrame = coin.CFrame * CFrame.Angles(0, math.rad(5), 0)
        end
    end
end

-- Setup player character
local function OnCharacterAdded(character, player)
    SetupCoinCollection(character)
end

-- Setup player
local function OnPlayerAdded(player)
    InitializePlayer(player)
    
    player.CharacterAdded:Connect(function(character)
        OnCharacterAdded(character, player)
    end)
end

-- Initialize game
local function Initialize()
    print("Initializing Game Logic...")
    
    for _, player in pairs(Players:GetPlayers()) do
        OnPlayerAdded(player)
    end
    
    Players.PlayerAdded:Connect(OnPlayerAdded)
    
    -- Rotate coins every frame
    if RunService:IsRunning() then
        RunService.RenderStepped:Connect(RotateCoins)
    end
end

-- Get player stats
function GameLogic.GetPlayerStats(player)
    return playerStats[player.UserId] or {coins = 0, score = 0, level = 1}
end

if RunService:IsStudio() then
    Initialize()
end

return GameLogic