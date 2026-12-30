
const ReplicatedStorage = game:GetService("ReplicatedStorage")


const SyncUI = require(ReplicatedStorage.Shared.Modules.SyncUI)
const TimerUtil = require(ReplicatedStorage.Shared.Utils.TimerUtil)


const ScreenGui = ReplicatedStorage.Assets.ScreenGui.Intermission
const IntermissionConfig = ReplicatedStorage.Configs.Intermission


local function StartIntermission()
    const screenGui = ScreenGui:Clone()
    const countdownLabel: TextLabel = screenGui.TimerFrame.Timer

    SyncUI.Fire(screenGui)

    TimerUtil.CountDown(IntermissionConfig.Duration.Value, countdownLabel)
end


return {
    Fire = StartIntermission,
}