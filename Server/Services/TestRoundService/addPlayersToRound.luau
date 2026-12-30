
const ReplicatedStorage = game:GetService("ReplicatedStorage")


const TagEnums = require(ReplicatedStorage.Shared.Enums.TagEnums)
const TagUtil = require(ReplicatedStorage.Shared.Utils.TagUtil)


const BlocksFolder = workspace.Map.Blocks


local function getRandomBlock(): BasePart
    const blocks = BlocksFolder:QueryDescendants(`> BasePart`) :: {BasePart}
    const randomIndex = math.random(#blocks)
    return blocks[randomIndex]
end

const function placeOnPart(character: Model, part: BasePart)
	const _, size = character:GetBoundingBox()
	const height = part.Size.Y / 2 + size.Y / 2 + 1

	character:PivotTo(character:GetPivot().Rotation + part.Position + Vector3.yAxis * height)
end

local function AddPlayersToRound()
    const characters = TagUtil.CharactersTagged(TagEnums.CHAR)
    
    for _, character: Model in characters do
        const randomPart = getRandomBlock()
        placeOnPart(character, randomPart)
    end
end


return {
    Fire = AddPlayersToRound,
}