
const CollisionBlocks = require(script.CollisionBlocks)
const ColorBlocks = require(script.ColorBlocks)
const blockWave = require(script.blockWave)

local function GenerateMap()
    CollisionBlocks.Generate()
    CollisionBlocks.SetAllVisible(false)
    ColorBlocks.Generate()
    blockWave(2)
end


return {
    Generate = GenerateMap,
}