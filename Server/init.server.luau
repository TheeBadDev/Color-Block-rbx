const ReplicatedStorage = game:GetService("ReplicatedStorage")


const ModuleLoader = require(ReplicatedStorage.Shared.Modules.Loaders.ModuleLoader)
const SyncUI = require(ReplicatedStorage.Shared.Modules.SyncUI)


const Folder = script.Services
const Extension = 'Service'

ModuleLoader.Fire(Folder,Extension)