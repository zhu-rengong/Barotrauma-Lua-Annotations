---@meta

--- Auto-generated from Barotrauma
--- Namespace: Barotrauma.Plugins

---@enum CS.Barotrauma.Plugins.AssemblyVerificationResult
CS.Barotrauma.Plugins.AssemblyVerificationResult = {
    MissingSignature = 0,
    InvalidSignature = 1,
    Success = 2,
}

---@enum CS.Barotrauma.Plugins.CommandFlags
CS.Barotrauma.Plugins.CommandFlags = {
    None = 0,
    IsCheat = 1,
    DoNotRelayToServer = 2,
}

---@alias CS.Barotrauma.Plugins.EntityEventClientReadDelegate<TNetSerializable> fun(entity: TNetSerializable, msg: CS.Barotrauma.Networking.IReadMessage, sendingTime: number)

---@alias CS.Barotrauma.Plugins.EntityEventClientWriteDelegate<TNetSerializable> fun(entity: TNetSerializable, msg: CS.Barotrauma.Networking.IWriteMessage, extraData: CS.Barotrauma.Networking.NetEntityEvent.IData)

---@alias CS.Barotrauma.Plugins.EntityEventServerReadDelegate<TNetSerializable> fun(entity: TNetSerializable, msg: CS.Barotrauma.Networking.IReadMessage, client: CS.Barotrauma.Networking.Client)

---@alias CS.Barotrauma.Plugins.EntityEventServerWriteDelegate<TNetSerializable> fun(entity: TNetSerializable, msg: CS.Barotrauma.Networking.IWriteMessage, client: CS.Barotrauma.Networking.Client, extraData: CS.Barotrauma.Networking.NetEntityEvent.IData)

--- A class that allows you to store extra arbitrary fields on an object. Mainly used for plugins to easily store extra fields on objects.
---@class CS.Barotrauma.Plugins.ExtraFields
---@field private fields table<string, any>
---@overload fun(): CS.Barotrauma.Plugins.ExtraFields
CS.Barotrauma.Plugins.ExtraFields = {}

---@generic T
---@param generic0 userdata
---@param key string
---@return T
function CS.Barotrauma.Plugins.ExtraFields.Get(generic0, key) end

---@generic T
---@param generic0 userdata
---@param key string
---@param value T
function CS.Barotrauma.Plugins.ExtraFields.Set(generic0, key, value) end

---@generic T
---@param generic0 userdata
---@param key string
---@return boolean
---@return T
function CS.Barotrauma.Plugins.ExtraFields.TryGet(generic0, key) end

--- Provides an interface to DebugConsole for plugins. Allows registering commands and writing messages to F3 debug console.
---@class CS.Barotrauma.Plugins.IDebugConsole: CS.Barotrauma.Plugins.IPluginService
CS.Barotrauma.Plugins.IDebugConsole = {}

--- Writes a warning message to the debug console. The message will always be displayed in yellow.
---@param message string
function CS.Barotrauma.Plugins.IDebugConsole.AddWarning(message) end

--- Deregisters a command from the debug console.
---@param command string
function CS.Barotrauma.Plugins.IDebugConsole.DeregisterCommand(command) end

---@param message string
---@param color CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.Plugins.IDebugConsole.NewMessage(message, color) end

---@param command string
---@param helpMessage string
---@param flags CS.Barotrauma.Plugins.CommandFlags
---@param onCommandExecuted fun(args: string[])
---@param getValidArgs fun(): string[][]
function CS.Barotrauma.Plugins.IDebugConsole.RegisterCommand(command, helpMessage, flags, onCommandExecuted, getValidArgs) end

---@param fixedSeed string
---@param amount integer | nil
---@param onMapGenerated fun(arg1: string, arg2: CS.Barotrauma.Map, arg3: CS.Barotrauma.CampaignMode)
---@param onBatchFinished fun()
function CS.Barotrauma.Plugins.IDebugConsole.StartTestMaps(fixedSeed, amount, onMapGenerated, onBatchFinished) end

--- Writes an error message to the debug console. The message will always be displayed in red.
---@param message string
---@param exception CS.System.Exception
function CS.Barotrauma.Plugins.IDebugConsole.ThrowError(message, exception) end

---@alias CS.Barotrauma.Plugins.IDebugConsole.OnCommandExecutedDelegate fun(args: string[])

--- Provides methods for registering custom event actions to be loaded in ScriptedEvent.
---@class CS.Barotrauma.Plugins.IEventActionRegistrar: CS.Barotrauma.Plugins.IPluginService
CS.Barotrauma.Plugins.IEventActionRegistrar = {}

--- Registers all types in the calling plugin that inherit EventAction.
function CS.Barotrauma.Plugins.IEventActionRegistrar.RegisterAllEventActions() end

--- Registers multiple custom event actions to be recognized by ScriptedEvent.
---@param ... CS.System.Type
function CS.Barotrauma.Plugins.IEventActionRegistrar.RegisterEventActions(...) end

--- Registers a custom event action to be recognized by ScriptedEvent.
---@generic T
---@param generic0 userdata
function CS.Barotrauma.Plugins.IEventActionRegistrar.RegisterEventAction(generic0) end

--- Provides a service to add events that trigger on resolution change.
---@class CS.Barotrauma.Plugins.IGameScreen: CS.Barotrauma.Plugins.IPluginService
CS.Barotrauma.Plugins.IGameScreen = {}

--- Deregisters an event by identifier.
---@param identifier CS.Barotrauma.Identifier
function CS.Barotrauma.Plugins.IGameScreen.DeregisterResolutionChangeEvent(identifier) end

--- Registers an action to be executed when the screen resolution is changed.
---@param identifier CS.Barotrauma.Identifier
---@param onResolutionChanged fun()
function CS.Barotrauma.Plugins.IGameScreen.RegisterResolutionChangeEvent(identifier, onResolutionChanged) end

---@class CS.Barotrauma.Plugins.IOrderObjectiveFactory
CS.Barotrauma.Plugins.IOrderObjectiveFactory = {}

--- Creates a new AIObjective based on the passed order
---@param objectiveManager CS.Barotrauma.AIObjectiveManager
---@param order CS.Barotrauma.Order
---@param character CS.Barotrauma.Character
---@param priorityModifier number
---@return CS.Barotrauma.AIObjective
function CS.Barotrauma.Plugins.IOrderObjectiveFactory.CreateObjectiveFromOrder(objectiveManager, order, character, priorityModifier) end

--- Empty interface to avoid using the object type for plugin services. Every plugin service should implement this in the interface declaration so they can be gathered into a dictionary in PluginServiceProvider.
---@class CS.Barotrauma.Plugins.IPluginService
CS.Barotrauma.Plugins.IPluginService = {}

---@class CS.Barotrauma.Plugins.ISetting
--- Determines if there's any pending changes in this setting.
---@field HasPendingChanges boolean
--- An identifier that needs to be unique per settings service
---@field Identifier CS.Barotrauma.Identifier
--- Determines if this setting can be set, on the server-side it's used to verify if a client is indeed allowed to change this setting and on the client-side it's used to gray out the UI and prevent user interaction.
---@field IsAllowedToSet fun(setting: CS.Barotrauma.Plugins.ISetting, client: CS.Barotrauma.Networking.Client): boolean
--- Indicates that this setting was changed and must be propagated to all clients or the server.
---@field IsDirty boolean
--- Indicates whether this setting should be added to the settings UI automatically.
---@field ShowInUI boolean
--- Determines how this setting should be synced in multiplayer, see SettingSyncMode for more info.
---@field SyncMode CS.Barotrauma.Plugins.SettingSyncMode
CS.Barotrauma.Plugins.ISetting = {}

--- Called by settings UI to add any UI this setting has to the GUIList content.
---@param content CS.Barotrauma.GUIFrame
function CS.Barotrauma.Plugins.ISetting.AddUI(content) end

--- Applies any pending changes in this setting.
function CS.Barotrauma.Plugins.ISetting.Apply() end

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.Plugins.ISetting.Load(element) end

---@param readMessage CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Plugins.ISetting.ReadMessage(readMessage) end

--- Resets this setting back to it's default state.
function CS.Barotrauma.Plugins.ISetting.ResetToDefault() end

--- Reverts the pending changes back to the previous setting.
function CS.Barotrauma.Plugins.ISetting.Revert() end

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.Plugins.ISetting.Save(element) end

--- Return false to skip saving this setting, used to avoid unnecessarily saving default values.
---@return boolean
function CS.Barotrauma.Plugins.ISetting.ShouldSave() end

---@param writeMessage CS.Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.Plugins.ISetting.WriteMessage(writeMessage) end

--- Allows plugins to create their own settings that can be saved to disk, edited in game and networked.
---@class CS.Barotrauma.Plugins.ISettingsService: CS.Barotrauma.Plugins.IPluginService
--- The content package that this settings service belongs to.
---@field ContentPackage CS.Barotrauma.ContentPackage
--- If not null, the default setting UI creation for this plugin is overriden and the specified delegate will be called instead. This is useful if you want to completely take control over the UI of your plugin settings.
---@field OverrideUI fun(content: CS.Barotrauma.GUIFrame)
--- Returns all registered settings in this settings service.
---@field RegisteredSettings fun(): CS.Barotrauma.Plugins.ISetting
--- A save folder dedicated to this plugin that can be used to store files.
---@field SaveFolder string
CS.Barotrauma.Plugins.ISettingsService = {}

--- Load all settings.
function CS.Barotrauma.Plugins.ISettingsService.Load() end

--- Register a new setting that can be retrieved using the identifier.
---@param setting CS.Barotrauma.Plugins.ISetting
function CS.Barotrauma.Plugins.ISettingsService.RegisterSetting(setting) end

--- Save all settings.
function CS.Barotrauma.Plugins.ISettingsService.Save() end

--- Retrieve a setting by it's identifier.
---@generic T
---@param generic0 userdata
---@param identifier CS.Barotrauma.Identifier
---@return T
function CS.Barotrauma.Plugins.ISettingsService.RetrieveSetting(generic0, identifier) end

---@class CS.Barotrauma.Plugins.IStatusEffectAction
CS.Barotrauma.Plugins.IStatusEffectAction = {}

--- Called when a status effect with this action activates.
---@param effectParams CS.Barotrauma.Plugins.StatusEffectParams
function CS.Barotrauma.Plugins.IStatusEffectAction.Apply(effectParams) end

---@class CS.Barotrauma.Plugins.IStatusEffectActionFactory
CS.Barotrauma.Plugins.IStatusEffectActionFactory = {}

---@param statusEffect CS.Barotrauma.StatusEffect
---@param element CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.Plugins.IStatusEffectAction
function CS.Barotrauma.Plugins.IStatusEffectActionFactory.Create(statusEffect, element) end

---@param element CS.System.Xml.Linq.XElement
---@return boolean
function CS.Barotrauma.Plugins.IStatusEffectActionFactory.SupportsElement(element) end

--- Allows plugins to register custom status effect actions.
---@class CS.Barotrauma.Plugins.IStatusEffectService: CS.Barotrauma.Plugins.IPluginService
CS.Barotrauma.Plugins.IStatusEffectService = {}

--- Registers a new status effect action factory that is used to create a status effect action.
---@param actionFactory CS.Barotrauma.Plugins.IStatusEffectActionFactory
function CS.Barotrauma.Plugins.IStatusEffectService.RegisterAction(actionFactory) end

--- Transient service is created per-plugin and is disposed when the plugin is unloaded. Classes implementing this interface must have a constructor that takes PluginData and Assembly as a parameter and call ITransientService).
---@class CS.Barotrauma.Plugins.ITransientService: CS.System.IDisposable
---@field PluginAssembly CS.System.Reflection.Assembly
---@field PluginData CS.Barotrauma.PluginData
CS.Barotrauma.Plugins.ITransientService = {}

---@class CS.Barotrauma.Plugins.ImplEventActionRegistrar: CS.Barotrauma.Plugins.SimpleRegisteringService<CS.System.Type>
---@overload fun(data: CS.Barotrauma.PluginData, assembly: CS.System.Reflection.Assembly): CS.Barotrauma.Plugins.ImplEventActionRegistrar
CS.Barotrauma.Plugins.ImplEventActionRegistrar = {}

---@param item CS.System.Type
function CS.Barotrauma.Plugins.ImplEventActionRegistrar.OnDeregister(item) end

function CS.Barotrauma.Plugins.ImplEventActionRegistrar.RegisterAllEventActions() end

---@param ... CS.System.Type
function CS.Barotrauma.Plugins.ImplEventActionRegistrar.RegisterEventActions(...) end

---@generic T
---@param generic0 userdata
function CS.Barotrauma.Plugins.ImplEventActionRegistrar.RegisterEventAction(generic0) end

---@class CS.Barotrauma.Plugins.ImplGameScreen
---@field PluginAssembly CS.System.Reflection.Assembly
---@field PluginData CS.Barotrauma.PluginData
---@overload fun(data: CS.Barotrauma.PluginData, assembly: CS.System.Reflection.Assembly): CS.Barotrauma.Plugins.ImplGameScreen
CS.Barotrauma.Plugins.ImplGameScreen = {}

---@param identifier CS.Barotrauma.Identifier
function CS.Barotrauma.Plugins.ImplGameScreen.DeregisterResolutionChangeEvent(identifier) end

function CS.Barotrauma.Plugins.ImplGameScreen.Dispose() end

---@param identifier CS.Barotrauma.Identifier
---@param onResolutionChanged fun()
function CS.Barotrauma.Plugins.ImplGameScreen.RegisterResolutionChangeEvent(identifier, onResolutionChanged) end

---@class CS.Barotrauma.Plugins.PluginAssemblyInfo
---@field MatchesPlatform boolean
---@field MatchesTarget boolean
---@field AssemblyPath CS.Barotrauma.ContentPath
---@field Conditionals CS.Barotrauma.ContentPackage.FileConditional[]
---@field ContentPackage CS.Barotrauma.ContentPackage
---@field Hash CS.Barotrauma.Md5Hash
--- Specifies the platforms in which this assembly should be loaded.
---@field Platforms CS.Barotrauma.Plugins.PluginPlatforms
--- Specifies the targets in which this assembly should be loaded.
---@field Targets CS.Barotrauma.Plugins.PluginTargets
---@overload fun(element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Plugins.PluginAssemblyInfo
CS.Barotrauma.Plugins.PluginAssemblyInfo = {}

---@return CS.Barotrauma.Plugins.PluginPlatforms
function CS.Barotrauma.Plugins.PluginAssemblyInfo.GetCurrentPlatform() end

---@return CS.Barotrauma.Plugins.PluginTargets
function CS.Barotrauma.Plugins.PluginAssemblyInfo.GetCurrentTarget() end

---@return boolean
function CS.Barotrauma.Plugins.PluginAssemblyInfo.ShoudLoad() end

---@class CS.Barotrauma.Plugins.PluginMetadata
---@field Authors string
---@field GameVersion CS.System.Version
---@field IdentifierHash integer
---@field IsTrusted boolean
---@field Name string
---@field RepositoryUrl CS.Barotrauma.Option<string>
---@field Version CS.System.Version
---@overload fun(Name: string, GameVersion: CS.System.Version, Version: CS.System.Version, IdentifierHash: integer, RepositoryUrl: CS.Barotrauma.Option<string>, IsTrusted: boolean, Authors: string): CS.Barotrauma.Plugins.PluginMetadata
CS.Barotrauma.Plugins.PluginMetadata = {}

---@enum CS.Barotrauma.Plugins.PluginPlatforms
CS.Barotrauma.Plugins.PluginPlatforms = {
    None = 0,
    Windows = 1,
    Linux = 2,
    Mac = 4,
    Any = 7,
}

---@enum CS.Barotrauma.Plugins.PluginTargets
CS.Barotrauma.Plugins.PluginTargets = {
    None = 0,
    Client = 1,
    Server = 2,
    Any = 3,
}

---@enum CS.Barotrauma.Plugins.SettingSyncMode
CS.Barotrauma.Plugins.SettingSyncMode = {
    NoSync = 0,
    ClientPermissiveDesync = 1,
    ServerAuthority = 2,
}

---@class CS.Barotrauma.Plugins.SettingsService
---@field ContentPackage CS.Barotrauma.ContentPackage
---@field OverrideUI fun(content: CS.Barotrauma.GUIFrame)
---@field PluginAssembly CS.System.Reflection.Assembly
---@field PluginData CS.Barotrauma.PluginData
---@field RegisteredSettings fun(): CS.Barotrauma.Plugins.ISetting
---@field SaveFolder string
---@field private settingPathIdentifier string
---@field private settingsFilePath string
---@field private pluginAssembly CS.System.Reflection.Assembly
---@field private pluginData CS.Barotrauma.PluginData
---@field private pluginMetadata CS.Barotrauma.Plugins.PluginMetadata
---@field private registeredSettings CS.Barotrauma.Plugins.ISetting[]
---@overload fun(data: CS.Barotrauma.PluginData, assembly: CS.System.Reflection.Assembly): CS.Barotrauma.Plugins.SettingsService
CS.Barotrauma.Plugins.SettingsService = {}

---@param message CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Plugins.SettingsService.ClientRead(message) end

--- Sends a net message to the server requesting all settings to be sent to this client.
function CS.Barotrauma.Plugins.SettingsService.ClientRequestSettings() end

function CS.Barotrauma.Plugins.SettingsService.Dispose() end

--- Gets all settings that currently need to be written in a network update
---@private
---@param onlyDirty? boolean
---@return fun(): CS.Barotrauma.Plugins.ISetting
function CS.Barotrauma.Plugins.SettingsService.GetSettingsToWrite(onlyDirty) end

function CS.Barotrauma.Plugins.SettingsService.Load() end

--- Reads the value of a single setting from the message. Returns whether the rest of the settings in the message should be skipped.
---@private
---@param message CS.Barotrauma.Networking.IReadMessage
---@param identifier CS.Barotrauma.Identifier
---@param client CS.Barotrauma.Networking.Client
---@return CS.Barotrauma.Networking.SegmentTableReader.BreakSegmentReading<CS.Barotrauma.Identifier>
function CS.Barotrauma.Plugins.SettingsService.ReadSetting(message, identifier, client) end

---@private
---@param message CS.Barotrauma.Networking.IReadMessage
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.Plugins.SettingsService.ReadSettings(message, client) end

---@param setting CS.Barotrauma.Plugins.ISetting
function CS.Barotrauma.Plugins.SettingsService.RegisterSetting(setting) end

function CS.Barotrauma.Plugins.SettingsService.Save() end

--- Sends out a network update informing all clients (or the server) about setting changes.
function CS.Barotrauma.Plugins.SettingsService.SendNetworkUpdate() end

--- Tries to resolve a settings service from a plugin hash identifier.
---@private
---@param pluginHash integer
---@return boolean
---@return CS.Barotrauma.Plugins.SettingsService
function CS.Barotrauma.Plugins.SettingsService.TryResolveService(pluginHash) end

function CS.Barotrauma.Plugins.SettingsService.Update() end

---@private
---@param message CS.Barotrauma.Networking.IWriteMessage
---@param settingsToWrite fun(): CS.Barotrauma.Plugins.ISetting
function CS.Barotrauma.Plugins.SettingsService.WriteSettings(message, settingsToWrite) end

---@generic T
---@param generic0 userdata
---@param identifier CS.Barotrauma.Identifier
---@return T
function CS.Barotrauma.Plugins.SettingsService.RetrieveSetting(generic0, identifier) end

---@class CS.Barotrauma.Plugins.SimpleRegisteringService<T>
---@field PluginAssembly CS.System.Reflection.Assembly
---@field PluginData CS.Barotrauma.PluginData
---@field Disposed boolean
---@field protected Registered fun(): T
CS.Barotrauma.Plugins.SimpleRegisteringService = {}

---@class CS.Barotrauma.Plugins.StatusEffectParams
---@field DeltaTime number
---@field Entity CS.Barotrauma.Entity
---@field Targets fun(): CS.Barotrauma.ISerializableEntity
---@field WorldPosition CS.Microsoft.Xna.Framework.Vector2 | nil
---@overload fun(DeltaTime: number, Entity: CS.Barotrauma.Entity, Targets: (fun(): CS.Barotrauma.ISerializableEntity), WorldPosition: (CS.Microsoft.Xna.Framework.Vector2 | nil)): CS.Barotrauma.Plugins.StatusEffectParams
CS.Barotrauma.Plugins.StatusEffectParams = {}
