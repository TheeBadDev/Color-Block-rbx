const ServerScriptService = game:GetService("ServerScriptService")




const createCollisionBlocks = require(script.Blocks.createCollisionBlocks)
const addPlayersToRound = require(script.addPlayersToRound)
const startIntermission = require(script.startIntermission)



local function startRoundLoop()

end


local function restartRound()
    startIntermission.Fire()
    createCollisionBlocks()
    addPlayersToRound.Fire()

    startRoundLoop()
end


return {
    Main = function()
        restartRound()
    end
}