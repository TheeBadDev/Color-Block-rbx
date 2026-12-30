

const addPlayersToRound = require(script.addPlayersToRound)
const startIntermission = require(script.startIntermission)


local function restartRoundLoop()
    startIntermission.Fire()
    addPlayersToRound.Fire()
end


return {
    Main = function()
        restartRoundLoop()
    end
}