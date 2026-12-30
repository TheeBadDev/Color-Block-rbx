
const ReplicatedStorage = game:GetService("ReplicatedStorage")


const TagEnums = require(ReplicatedStorage.Shared.Enums.TagEnums)
const Observers = require(ReplicatedStorage.Shared.Libraries.Observers)


local function OnCharacterAdded(_, character: Model)
    character:AddTag(TagEnums.CHAR)
end


Observers.observeCharacter(OnCharacterAdded)


return {}