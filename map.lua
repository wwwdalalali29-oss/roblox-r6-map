-- Roblox Adventure Map with R6 Character Rig
-- Main Map Script

local Map = {}
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

-- Map Configuration
local MAP_SPAWN_POSITION = Vector3.new(0, 5, 0)
local MAP_SIZE = 500

-- Create base terrain
local function CreateTerrain()
    local terrain = workspace.Terrain
    
    -- Clear existing terrain
    terrain:Clear()
    
    -- Create grass ground (100x100 studs)
    terrain:FillBall(Vector3.new(0, 0, 0), 50, Enum.Material.Grass)
    
    -- Create hills
    for i = 1, 3 do
        local hillX = i * 80 - 80
        terrain:FillBall(Vector3.new(hillX, 15, 0), 30, Enum.Material.Rock)
    end
    
    -- Create water
    terrain:FillBall(Vector3.new(0, -10, 100), 40, Enum.Material.Water)
 end

-- Create map structures
local function CreateStructures()
    -- Spawn platform
    local spawn = Instance.new("Part")
    spawn.Name = "SpawnPlatform"
    spawn.Size = Vector3.new(30, 2, 30)
    spawn.Position = MAP_SPAWN_POSITION
    spawn.Material = Enum.Material.Concrete
    spawn.CanCollide = true
    spawn.TopSurface = Enum.SurfaceType.Studs
    spawn.Parent = workspace
    
    -- Obstacle platforms
    local obstaclePositions = {
        Vector3.new(50, 10, 50),
        Vector3.new(-50, 12, 60),
        Vector3.new(80, 8, -40),
        Vector3.new(-80, 15, 80)
    }
    
    for i, pos in ipairs(obstaclePositions) do
        local platform = Instance.new("Part")
        platform.Name = "Platform" .. i
        platform.Size = Vector3.new(20, 2, 20)
        platform.Position = pos
        platform.Material = Enum.Material.Brick
        platform.CanCollide = true
        platform.TopSurface = Enum.SurfaceType.Studs
        platform.Parent = workspace
    end
    
    -- Collectibles (coins)
    for i = 1, 10 do
        local coin = Instance.new("Part")
        coin.Name = "Coin" .. i
        coin.Shape = Enum.PartType.Ball
        coin.Size = Vector3.new(1, 1, 1)
        coin.Position = Vector3.new(math.random(-100, 100), math.random(15, 30), math.random(-100, 100))
        coin.Material = Enum.Material.Neon
        coin.Color = Color3.fromRGB(255, 215, 0)
        coin.CanCollide = false
        coin.Parent = workspace
        
        -- Rotation effect
        local bodyGyro = Instance.new("BodyGyro")
        bodyGyro.Parent = coin
        bodyGyro.D = 500
        bodyGyro.P = 3000
    end
end

-- Load R6 character for new players
local function OnPlayerAdded(player)
    player.CharacterAdded:Connect(function(character)
        print("Player " .. player.Name .. " spawned at " .. tostring(MAP_SPAWN_POSITION))
        character:MoveTo(MAP_SPAWN_POSITION)
    end)
end

-- Initialize map
local function Initialize()
    print("Initializing R6 Adventure Map...")
    CreateTerrain()
    CreateStructures()
    
    -- Connect to existing players
    for _, player in pairs(Players:GetPlayers()) do
        OnPlayerAdded(player)
    end
    
    -- Connect to new players
    Players.PlayerAdded:Connect(OnPlayerAdded)
    
    print("Map initialized successfully!")
end

if RunService:IsStudio() then
    Initialize()
end

return Map