-- R6 Character Rig Script
-- This creates a custom R6 humanoid character

local R6Character = {}

-- R6 body parts
local PART_SIZE = {
    Head = Vector3.new(2, 1, 1),
    Torso = Vector3.new(2, 2, 1),
    LeftArm = Vector3.new(1, 2, 1),
    RightArm = Vector3.new(1, 2, 1),
    LeftLeg = Vector3.new(1, 2, 1),
    RightLeg = Vector3.new(1, 2, 1)
}

local PART_COLORS = {
    Head = Color3.fromRGB(255, 200, 170),
    Torso = Color3.fromRGB(100, 149, 237),
    LeftArm = Color3.fromRGB(255, 200, 170),
    RightArm = Color3.fromRGB(255, 200, 170),
    LeftLeg = Color3.fromRGB(50, 50, 50),
    RightLeg = Color3.fromRGB(50, 50, 50)
}

-- Create R6 body part
local function CreatePart(name, size, color, position, parent)
    local part = Instance.new("Part")
    part.Name = name
    part.Size = size
    part.Color = color
    part.Position = position
    part.TopSurface = Enum.SurfaceType.Smooth
    part.BottomSurface = Enum.SurfaceType.Smooth
    part.CanCollide = true
    part.Parent = parent
    return part
end

-- Create R6 character model
function R6Character.CreateRig(position, parent)
    local character = Instance.new("Model")
    character.Name = "R6Character"
    character.PrimaryPart = nil
    character.Parent = parent or workspace
    
    -- Humanoid
    local humanoid = Instance.new("Humanoid")
    humanoid.Parent = character
    humanoid.MaxHealth = 100
    humanoid.Health = 100
    
    -- Create body parts
    local head = CreatePart("Head", PART_SIZE.Head, PART_COLORS.Head, position + Vector3.new(0, 2.5, 0), character)
    local torso = CreatePart("Torso", PART_SIZE.Torso, PART_COLORS.Torso, position + Vector3.new(0, 1, 0), character)
    local leftArm = CreatePart("Left Arm", PART_SIZE.LeftArm, PART_COLORS.LeftArm, position + Vector3.new(-1.5, 1, 0), character)
    local rightArm = CreatePart("Right Arm", PART_SIZE.RightArm, PART_COLORS.RightArm, position + Vector3.new(1.5, 1, 0), character)
    local leftLeg = CreatePart("Left Leg", PART_SIZE.LeftLeg, PART_COLORS.LeftLeg, position + Vector3.new(-0.5, -1, 0), character)
    local rightLeg = CreatePart("Right Leg", PART_SIZE.RightLeg, PART_COLORS.RightLeg, position + Vector3.new(0.5, -1, 0), character)
    
    -- Add face to head
    local face = Instance.new("Decal")
    face.Texture = "rbxasset://textures/face.png"
    face.Face = Enum.NormalId.Front
    face.Parent = head
    
    -- Create joints (Motor6D for animation support)
    local function CreateJoint(name, part0, part1, c0, c1)
        local motor = Instance.new("Motor6D")
        motor.Name = name
        motor.Part0 = part0
        motor.Part1 = part1
        motor.C0 = c0
        motor.C1 = c1
        motor.Parent = part0
        return motor
    end
    
    -- Neck
    CreateJoint("Neck", torso, head, CFrame.new(0, 1, 0), CFrame.new(0, -0.5, 0))
    
    -- Shoulders
    CreateJoint("Left Shoulder", torso, leftArm, CFrame.new(-1, 0.5, 0), CFrame.new(0.5, 0.5, 0))
    CreateJoint("Right Shoulder", torso, rightArm, CFrame.new(1, 0.5, 0), CFrame.new(-0.5, 0.5, 0))
    
    -- Hips
    CreateJoint("Left Hip", torso, leftLeg, CFrame.new(-0.5, -1, 0), CFrame.new(0, 1, 0))
    CreateJoint("Right Hip", torso, rightLeg, CFrame.new(0.5, -1, 0), CFrame.new(0, 1, 0))
    
    -- Root part for movement
    local rootPart = CreatePart("HumanoidRootPart", Vector3.new(2, 2, 1), Color3.fromRGB(0, 0, 0), position, character)
    rootPart.CanCollide = false
    rootPart.Transparency = 1
    
    CreateJoint("RootJoint", rootPart, torso, CFrame.new(0, 0, 0), CFrame.new(0, 0, 0))
    
    character:SetPrimaryPartCFrame(CFrame.new(position))
    
    return character
end

return R6Character