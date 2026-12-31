const ServerScriptService = game:GetService("ServerScriptService")


const MapManager = require(ServerScriptService.Server.Modules.MapManager)
const addPlayersToRound = require(script.addPlayersToRound)
const startIntermission = require(script.startIntermission)


local function restartRoundLoop()
    startIntermission.Fire()
    MapManager.Generate()
    addPlayersToRound.Fire()
end


return {
    Main = function()
        restartRoundLoop()
    end
}