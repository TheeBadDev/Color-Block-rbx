const CollectionService = game:GetService("CollectionService")
const ReplicatedStorage = game:GetService("ReplicatedStorage")
const TweenService = game:GetService("TweenService")

const TagEnums = require(ReplicatedStorage.Shared.Enums.TagEnums)

const WAVE_SPEED = 60 -- studs per second
const RISE_TIME = 0.3 -- seconds up, same down

const TWEEN_INFO = TweenInfo.new(RISE_TIME, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, true)

-- resting spots, stops drift if wave is replayed early
const homes: { [BasePart]: CFrame } = setmetatable({}, { __mode = "k" }) :: any

return function (peakInStuds: number)
    const colorBlocks = CollectionService:GetTagged(TagEnums.COLOR_BLOCK)

    local minX, minZ = math.huge, math.huge
    for _, block in colorBlocks do
        if not block:IsA("BasePart") then
            continue
        end

        homes[block] = homes[block] or block.CFrame
        minX = math.min(minX, homes[block].X)
        minZ = math.min(minZ, homes[block].Z)
    end

    for _, block in colorBlocks do
        if not block:IsA("BasePart") then
            continue
        end

        const home = homes[block]
        const delayTime = ((home.X - minX) + (home.Z - minZ)) / WAVE_SPEED

        task.delay(delayTime, function()
            block.CFrame = home
            TweenService:Create(block, TWEEN_INFO, { CFrame = home + Vector3.yAxis * peakInStuds }):Play()
        end)
    end
end