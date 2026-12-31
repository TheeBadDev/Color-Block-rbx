
const ReplicatedStorage = game:GetService("ReplicatedStorage")


const SyncUI = require(ReplicatedStorage.Shared.Modules.SyncUI)
const TimerUtil = require(ReplicatedStorage.Shared.Utils.TimerUtil)


const IntermissionScreenGui = ReplicatedStorage.Assets.ScreenGui.Intermission
const IntermissionConfig = ReplicatedStorage.Configs.Intermission


local function StartIntermission()
    const screenGui = SyncUI.Fire(IntermissionScreenGui)
    const countdownLabel: TextLabel = screenGui.TimerFrame.Timer

    TimerUtil.CountDown(IntermissionConfig.Duration.Value, countdownLabel)

    screenGui:Destroy()
end


return {
    Fire = StartIntermission,
}