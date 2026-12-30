

const Intermission = require(script.Intermission)


local function restartRoundLoop()
    Intermission.Fire()
end


return {
    Main = function()
        restartRoundLoop()
    end
}