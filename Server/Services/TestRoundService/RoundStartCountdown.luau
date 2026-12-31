const ReplicatedStorage = game:GetService("ReplicatedStorage")


const SyncUI = require(ReplicatedStorage.Shared.Modules.SyncUI)
const TimerUtil = require(ReplicatedStorage.Shared.Utils.TimerUtil)


const ScreenGui = ReplicatedStorage.Assets.ScreenGui.StartTimer

const DURATION = 3
const SPEED = 2


local function RoundStartCountdown()
    const screenGui = SyncUI.Fire(ScreenGui)
    const textLabel = screenGui:FindFirstChildWhichIsA('TextLabel', true) :: TextLabel
    TimerUtil.CountDown(DURATION, textLabel, SPEED)
    screenGui:Destroy()
end


return {
    Fire = RoundStartCountdown,
}