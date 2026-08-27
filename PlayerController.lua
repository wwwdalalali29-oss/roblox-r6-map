-- Player Controller Script
-- Handles player input and movement

local PlayerController = {}
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local MOVE_SPEED = 25
local JUMP_HEIGHT = 50

-- Setup player controls
local function SetupControls(character)
    local humanoid = character:WaitForChild("Humanoid")
    local rootPart = character:WaitForChild("HumanoidRootPart")
    
    local moveDirection = Vector3.new(0, 0, 0)
    local isJumping = false
    
    -- Input handling
    local function OnInputBegan(input, gameProcessed)
        if gameProcessed then return end
        
        if input.KeyCode == Enum.KeyCode.W then
            moveDirection = moveDirection + Vector3.new(0, 0, -1)
        elseif input.KeyCode == Enum.KeyCode.A then
            moveDirection = moveDirection + Vector3.new(-1, 0, 0)
        elseif input.KeyCode == Enum.KeyCode.S then
            moveDirection = moveDirection + Vector3.new(0, 0, 1)
        elseif input.KeyCode == Enum.KeyCode.D then
            moveDirection = moveDirection + Vector3.new(1, 0, 0)
        elseif input.KeyCode == Enum.KeyCode.Space then
            if not isJumping then
                humanoid:Jump()
                isJumping = true
            end
        end
    end
    
    local function OnInputEnded(input, gameProcessed)
        if input.KeyCode == Enum.KeyCode.W then
            moveDirection = moveDirection - Vector3.new(0, 0, -1)
        elseif input.KeyCode == Enum.KeyCode.A then
            moveDirection = moveDirection - Vector3.new(-1, 0, 0)
        elseif input.KeyCode == Enum.KeyCode.S then
            moveDirection = moveDirection - Vector3.new(0, 0, 1)
        elseif input.KeyCode == Enum.KeyCode.D then
            moveDirection = moveDirection - Vector3.new(1, 0, 0)
        end
    end
    
    UserInputService.InputBegan:Connect(OnInputBegan)
    UserInputService.InputEnded:Connect(OnInputEnded)
    
    -- Apply movement
    local heartbeat = RunService.Heartbeat:Connect(function()
        if moveDirection.Magnitude > 0 then
            local moveDir = moveDirection.Unit
            humanoid:Move(moveDir, false)
        else
            humanoid:Move(Vector3.new(0, 0, 0), false)
        end
        
        if humanoid.State ~= Enum.HumanoidStateType.Jumping then
            isJumping = false
        end
    end)
    
    -- Cleanup on death
    humanoid.Died:Connect(function()
        heartbeat:Disconnect()
    end)
end

return PlayerController