const ReplicatedStorage = game:GetService("ReplicatedStorage")


const BlockConfig = ReplicatedStorage.Configs.Block


const blockTemplate = Instance.new('Part')
blockTemplate.Name = 'Block'

blockTemplate.Anchored = true
blockTemplate.CanTouch = false
blockTemplate.CastShadow = false
blockTemplate.Material = Enum.Material.Plastic

blockTemplate.Size = BlockConfig.Size.Value


return function(): BasePart
    const block = blockTemplate:Clone()
    block.Parent = workspace.Map.Blocks

    return block
end