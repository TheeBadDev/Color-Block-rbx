const ReplicatedStorage = game:GetService("ReplicatedStorage")


const createBlock = require(script.createBlock)


const centerPosition: Vector3 = workspace.Map.Spawn.Position

const blockConfig = ReplicatedStorage.Configs.Block
const blockCount: NumberValue = blockConfig.Count
const columnCount: NumberValue = blockConfig.Columns
const blockSize: Vector3Value = blockConfig.Size


const WHITE = Color3.fromRGB(255, 255, 255)
const GRAY = Color3.fromRGB(128, 128, 128)


const size = blockSize.Value
const columns = columnCount.Value
const rows = math.ceil(blockCount.Value / columns)


for index = 1, blockCount.Value do
    const column = (index - 1) % columns
    const row = (index - 1) // columns

    const offset = Vector3.new(
        (column - (columns - 1) / 2) * size.X,
        0,
        (row - (rows - 1) / 2) * size.Z
    )

    const newBlock = createBlock()
    newBlock.Position = centerPosition + offset
    newBlock.Color = if (row + column) % 2 == 0 then WHITE else GRAY
    newBlock.Anchored = true
end

return {}