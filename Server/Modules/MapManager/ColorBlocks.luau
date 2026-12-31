const ReplicatedStorage = game:GetService("ReplicatedStorage")


const TagEnums = require(ReplicatedStorage.Shared.Enums.TagEnums)
const createBlock = require(script.Parent.createBlock)


const BlockFolder = workspace.Map.Blocks


local function createColorBlock(): BasePart
     const colorBlock = createBlock()
     colorBlock.CanCollide = false
     colorBlock:AddTag(TagEnums.COLOR_BLOCK)

    colorBlock.BrickColor = BrickColor.Random()
    
    return colorBlock
end

local function GenerateColorBlocks()
    const collisionBlocks =  BlockFolder:GetChildren() :: BasePart

    for _, collisionBlock: BasePart in collisionBlocks do
        const colorBlock = createColorBlock()
        colorBlock.CFrame = collisionBlock.CFrame
        colorBlock.Parent = collisionBlock
    end
end

return {
    Generate = GenerateColorBlocks,
}
