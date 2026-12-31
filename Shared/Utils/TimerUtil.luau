

const function formatTime(totalSeconds: number): string
	const hours = totalSeconds // 3600
	const minutes = (totalSeconds % 3600) // 60
	const seconds = totalSeconds % 60

	if hours > 0 then
		return string.format("%d:%02d:%02d", hours, minutes, seconds)
	elseif minutes > 0 then
		return string.format("%d:%02d", minutes, seconds)
	end

	return tostring(seconds)
end


--[[ 
	returns hh : min: ss format 
	30 - 30
	60 - 1:00
	3600 - 1:00:00
]]
const function StartCountDown(durationInSeconds: number, textLabel: TextLabel, tickSpeed: number?)
	const speed = tickSpeed or 1
	assert(speed > 0, "tickSpeed must be above 0")
	const endTime = os.clock() + durationInSeconds / speed

	while true do
		const timeLeft = math.max(endTime - os.clock(), 0) * speed
		const shown = math.ceil(timeLeft)
		textLabel.Text = formatTime(shown)

		if shown == 0 then
			break
		end

		task.wait((timeLeft - (shown - 1)) / speed)
	end
end

return {
	CountDown = StartCountDown,
}