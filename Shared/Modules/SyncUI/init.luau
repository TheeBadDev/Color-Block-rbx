
const Players = game:GetService("Players")
const RunService = game:GetService("RunService")

const SyncFolder = require(script.SyncFolder)

const RunningOnServer = RunService:IsServer()


local Folder = SyncFolder()


local function moveInstanceToPlayerGui(child: Instance)
    const localPlayer = Players.LocalPlayer :: Player
    child.Parent = localPlayer.PlayerGui
end


if not RunningOnServer then
    Folder.ChildAdded:Connect(moveInstanceToPlayerGui)

    for _, child in Folder:GetChildren() do
        moveInstanceToPlayerGui(child)
    end
end


local function CreateSyncedUI(screenGui: ScreenGui)
    const screenGuiClone = screenGui:Clone()
    screenGuiClone.Parent = Folder
    return screenGuiClone
end

return {
    Fire = CreateSyncedUI,
}