---@meta
--- Auto-generated from DedicatedServer
--- Namespace: Barotrauma.Plugins

---@class Barotrauma.Plugins.ExtraFields: System.Object
---@field private fields System.Collections.Generic.Dictionary<System.String, System.Object>
---@overload fun(): Barotrauma.Plugins.ExtraFields
CS.Barotrauma.Plugins.ExtraFields = {}

---@generic T
---@param generic0 userdata
---@param key System.String
---@param value T
function CS.Barotrauma.Plugins.ExtraFields.Set(generic0, key, value) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param key System.String
---@return T
function CS.Barotrauma.Plugins.ExtraFields.Get(generic0, key) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param key System.String
---@return System.Boolean
---@return T # value
function CS.Barotrauma.Plugins.ExtraFields.TryGet(generic0, key) end

---@return Barotrauma.Plugins.ExtraFields
function CS.Barotrauma.Plugins.ExtraFields.__new() end

---@enum Barotrauma.Plugins.AssemblyVerificationResult
CS.Barotrauma.Plugins.AssemblyVerificationResult = {
    MissingSignature = 0,
    InvalidSignature = 1,
    Success = 2,
}

---@class Barotrauma.Plugins.PluginMetadata: System.ValueType
---@field Name System.String
---@field GameVersion System.Version
---@field Version System.Version
---@field IdentifierHash System.UInt32
---@field RepositoryUrl Barotrauma.Option<System.String>
---@field IsTrusted System.Boolean
---@field Authors System.String
---@overload fun(Name: System.String, GameVersion: System.Version, Version: System.Version, IdentifierHash: System.UInt32, RepositoryUrl: Barotrauma.Option<System.String>, IsTrusted: System.Boolean, Authors: System.String): Barotrauma.Plugins.PluginMetadata
CS.Barotrauma.Plugins.PluginMetadata = {}

---@param Name System.String
---@param GameVersion System.Version
---@param Version System.Version
---@param IdentifierHash System.UInt32
---@param RepositoryUrl Barotrauma.Option<System.String>
---@param IsTrusted System.Boolean
---@param Authors System.String
---@return Barotrauma.Plugins.PluginMetadata
function CS.Barotrauma.Plugins.PluginMetadata.__new(Name, GameVersion, Version, IdentifierHash, RepositoryUrl, IsTrusted, Authors) end

---@enum Barotrauma.Plugins.PluginPlatforms
CS.Barotrauma.Plugins.PluginPlatforms = {
    None = 0,
    Windows = 1,
    Linux = 2,
    Mac = 4,
    Any = 7,
}

---@enum Barotrauma.Plugins.PluginTargets
CS.Barotrauma.Plugins.PluginTargets = {
    None = 0,
    Client = 1,
    Server = 2,
    Any = 3,
}

---@class Barotrauma.Plugins.PluginAssemblyInfo: System.Object
---@field MatchesTarget System.Boolean
---@field MatchesPlatform System.Boolean
---@field ContentPackage Barotrauma.ContentPackage
---@field AssemblyPath Barotrauma.ContentPath
---@field Hash Barotrauma.Md5Hash
---@field Platforms Barotrauma.Plugins.PluginPlatforms
---@field Targets Barotrauma.Plugins.PluginTargets
---@field Conditionals System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPackage.FileConditional>
---@overload fun(element: Barotrauma.ContentXElement): Barotrauma.Plugins.PluginAssemblyInfo
CS.Barotrauma.Plugins.PluginAssemblyInfo = {}

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Plugins.PluginAssemblyInfo.ShoudLoad() end

---@nodiscard
---@return Barotrauma.Plugins.PluginTargets
function CS.Barotrauma.Plugins.PluginAssemblyInfo.GetCurrentTarget() end

---@nodiscard
---@return Barotrauma.Plugins.PluginPlatforms
function CS.Barotrauma.Plugins.PluginAssemblyInfo.GetCurrentPlatform() end

---@param element Barotrauma.ContentXElement
---@return Barotrauma.Plugins.PluginAssemblyInfo
function CS.Barotrauma.Plugins.PluginAssemblyInfo.__new(element) end

---@class Barotrauma.Plugins.ImplEventActionRegistrar: Barotrauma.Plugins.SimpleRegisteringService<System.Type>, Barotrauma.Plugins.ITransientService, Barotrauma.Plugins.IEventActionRegistrar, Barotrauma.Plugins.IPluginService
---@overload fun(data: Barotrauma.PluginData, assembly: System.Reflection.Assembly): Barotrauma.Plugins.ImplEventActionRegistrar
CS.Barotrauma.Plugins.ImplEventActionRegistrar = {}

---@param ... System.Type
function CS.Barotrauma.Plugins.ImplEventActionRegistrar.RegisterEventActions(...) end

---@param item System.Type
function CS.Barotrauma.Plugins.ImplEventActionRegistrar.OnDeregister(item) end

function CS.Barotrauma.Plugins.ImplEventActionRegistrar.RegisterAllEventActions() end

---@generic T : Barotrauma.EventAction
---@param generic0 userdata
function CS.Barotrauma.Plugins.ImplEventActionRegistrar.RegisterEventAction(generic0) end

---@param data Barotrauma.PluginData
---@param assembly System.Reflection.Assembly
---@return Barotrauma.Plugins.ImplEventActionRegistrar
function CS.Barotrauma.Plugins.ImplEventActionRegistrar.__new(data, assembly) end

---@class Barotrauma.Plugins.ImplGameScreen: System.Object, Barotrauma.Plugins.IGameScreen, Barotrauma.Plugins.IPluginService, Barotrauma.Plugins.ITransientService
---@field PluginAssembly System.Reflection.Assembly
---@field PluginData Barotrauma.PluginData
---@overload fun(data: Barotrauma.PluginData, assembly: System.Reflection.Assembly): Barotrauma.Plugins.ImplGameScreen
CS.Barotrauma.Plugins.ImplGameScreen = {}

---@param identifier Barotrauma.Identifier
---@param onResolutionChanged fun()
function CS.Barotrauma.Plugins.ImplGameScreen.RegisterResolutionChangeEvent(identifier, onResolutionChanged) end

---@param identifier Barotrauma.Identifier
function CS.Barotrauma.Plugins.ImplGameScreen.DeregisterResolutionChangeEvent(identifier) end

function CS.Barotrauma.Plugins.ImplGameScreen.Dispose() end

---@param data Barotrauma.PluginData
---@param assembly System.Reflection.Assembly
---@return Barotrauma.Plugins.ImplGameScreen
function CS.Barotrauma.Plugins.ImplGameScreen.__new(data, assembly) end

---@class Barotrauma.Plugins.SettingsService: System.Object, Barotrauma.Plugins.ISettingsService, Barotrauma.Plugins.IPluginService, Barotrauma.Plugins.ITransientService
---@field private settingPathIdentifier System.String
---@field SaveFolder System.String
---@field ContentPackage Barotrauma.ContentPackage
---@field RegisteredSettings System.Collections.Generic.IEnumerable<Barotrauma.Plugins.ISetting>
---@field private settingsFilePath System.String
---@field PluginAssembly System.Reflection.Assembly
---@field PluginData Barotrauma.PluginData
---@field private pluginAssembly System.Reflection.Assembly
---@field private pluginData Barotrauma.PluginData
---@field private registeredSettings System.Collections.Generic.List<Barotrauma.Plugins.ISetting>
---@field private pluginMetadata Barotrauma.Plugins.PluginMetadata
---@overload fun(data: Barotrauma.PluginData, assembly: System.Reflection.Assembly): Barotrauma.Plugins.SettingsService
CS.Barotrauma.Plugins.SettingsService = {}

---@param setting Barotrauma.Plugins.ISetting
function CS.Barotrauma.Plugins.SettingsService.RegisterSetting(setting) end

function CS.Barotrauma.Plugins.SettingsService.Load() end

function CS.Barotrauma.Plugins.SettingsService.Save() end

function CS.Barotrauma.Plugins.SettingsService.Dispose() end

---@private
---@nodiscard
---@param pluginHash System.UInt32
---@return System.Boolean
---@return Barotrauma.Plugins.SettingsService # service
function CS.Barotrauma.Plugins.SettingsService.TryResolveService(pluginHash) end

---@private
---@nodiscard
---@param onlyDirty? System.Boolean
---@return System.Collections.Generic.IEnumerable<Barotrauma.Plugins.ISetting>
function CS.Barotrauma.Plugins.SettingsService.GetSettingsToWrite(onlyDirty) end

function CS.Barotrauma.Plugins.SettingsService.Update() end

function CS.Barotrauma.Plugins.SettingsService.SendNetworkUpdate() end

---@private
---@param message Barotrauma.Networking.IWriteMessage
---@param settingsToWrite System.Collections.Generic.IEnumerable<Barotrauma.Plugins.ISetting>
function CS.Barotrauma.Plugins.SettingsService.WriteSettings(message, settingsToWrite) end

---@private
---@param message Barotrauma.Networking.IReadMessage
---@param client Barotrauma.Networking.Client
function CS.Barotrauma.Plugins.SettingsService.ReadSettings(message, client) end

---@private
---@nodiscard
---@param message Barotrauma.Networking.IReadMessage
---@param identifier Barotrauma.Identifier
---@param client Barotrauma.Networking.Client
---@return Barotrauma.Networking.SegmentTableReader.BreakSegmentReading<Barotrauma.Identifier>
function CS.Barotrauma.Plugins.SettingsService.ReadSetting(message, identifier, client) end

---@private
---@param client Barotrauma.Networking.Client
function CS.Barotrauma.Plugins.SettingsService.SendAllSettingsToClient(client) end

---@param message Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Plugins.SettingsService.ServerRead(message) end

---@nodiscard
---@generic T : Barotrauma.Plugins.ISetting
---@param generic0 userdata
---@param identifier Barotrauma.Identifier
---@return T
function CS.Barotrauma.Plugins.SettingsService.RetrieveSetting(generic0, identifier) end

---@param data Barotrauma.PluginData
---@param assembly System.Reflection.Assembly
---@return Barotrauma.Plugins.SettingsService
function CS.Barotrauma.Plugins.SettingsService.__new(data, assembly) end

---@class Barotrauma.Plugins.IOrderObjectiveFactory
CS.Barotrauma.Plugins.IOrderObjectiveFactory = {}

---@nodiscard
---@param objectiveManager Barotrauma.AIObjectiveManager
---@param order Barotrauma.Order
---@param character Barotrauma.Character
---@param priorityModifier System.Single
---@return Barotrauma.AIObjective
function CS.Barotrauma.Plugins.IOrderObjectiveFactory.CreateObjectiveFromOrder(objectiveManager, order, character, priorityModifier) end

---@enum Barotrauma.Plugins.CommandFlags
CS.Barotrauma.Plugins.CommandFlags = {
    None = 0,
    IsCheat = 1,
    DoNotRelayToServer = 2,
}

---@class Barotrauma.Plugins.IDebugConsole: Barotrauma.Plugins.IPluginService
CS.Barotrauma.Plugins.IDebugConsole = {}

---@param message System.String
---@param color? Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.Plugins.IDebugConsole.NewMessage(message, color) end

---@param message System.String
---@param exception? System.Exception
function CS.Barotrauma.Plugins.IDebugConsole.ThrowError(message, exception) end

---@param message System.String
function CS.Barotrauma.Plugins.IDebugConsole.AddWarning(message) end

---@param command System.String
---@param helpMessage System.String
---@param flags Barotrauma.Plugins.CommandFlags
---@param onCommandExecuted fun(args: System.String[])
---@param onCommandExecutedByClient? fun(client: Barotrauma.Networking.Client, cursorPos: Microsoft.Xna.Framework.Vector2, args: System.String[])
---@param getValidArgs? fun(): (System.String[][])
function CS.Barotrauma.Plugins.IDebugConsole.RegisterCommand(command, helpMessage, flags, onCommandExecuted, onCommandExecutedByClient, getValidArgs) end

---@param fixedSeed? System.String
---@param amount? System.Int32 | nil
---@param onMapGenerated? fun(arg1: System.String, arg2: Barotrauma.Map, arg3: Barotrauma.CampaignMode)
---@param onBatchFinished? fun()
function CS.Barotrauma.Plugins.IDebugConsole.StartTestMaps(fixedSeed, amount, onMapGenerated, onBatchFinished) end

---@param command System.String
function CS.Barotrauma.Plugins.IDebugConsole.DeregisterCommand(command) end

---@class Barotrauma.Plugins.IEventActionRegistrar: Barotrauma.Plugins.IPluginService
CS.Barotrauma.Plugins.IEventActionRegistrar = {}

---@param ... System.Type
function CS.Barotrauma.Plugins.IEventActionRegistrar.RegisterEventActions(...) end

function CS.Barotrauma.Plugins.IEventActionRegistrar.RegisterAllEventActions() end

---@generic T : Barotrauma.EventAction
---@param generic0 userdata
function CS.Barotrauma.Plugins.IEventActionRegistrar.RegisterEventAction(generic0) end

---@alias Barotrauma.Plugins.EntityEventClientReadDelegate<TNetSerializable> fun(entity: TNetSerializable, msg: Barotrauma.Networking.IReadMessage, sendingTime: System.Single)

---@alias Barotrauma.Plugins.EntityEventServerReadDelegate<TNetSerializable> fun(entity: TNetSerializable, msg: Barotrauma.Networking.IReadMessage, client: Barotrauma.Networking.Client)

---@alias Barotrauma.Plugins.EntityEventClientWriteDelegate<TNetSerializable> fun(entity: TNetSerializable, msg: Barotrauma.Networking.IWriteMessage, extraData: Barotrauma.Networking.NetEntityEvent.IData)

---@alias Barotrauma.Plugins.EntityEventServerWriteDelegate<TNetSerializable> fun(entity: TNetSerializable, msg: Barotrauma.Networking.IWriteMessage, client: Barotrauma.Networking.Client, extraData: Barotrauma.Networking.NetEntityEvent.IData)

---@class Barotrauma.Plugins.IGameScreen: Barotrauma.Plugins.IPluginService
CS.Barotrauma.Plugins.IGameScreen = {}

---@param identifier Barotrauma.Identifier
---@param onResolutionChanged fun()
function CS.Barotrauma.Plugins.IGameScreen.RegisterResolutionChangeEvent(identifier, onResolutionChanged) end

---@param identifier Barotrauma.Identifier
function CS.Barotrauma.Plugins.IGameScreen.DeregisterResolutionChangeEvent(identifier) end

---@class Barotrauma.Plugins.ISettingsService: Barotrauma.Plugins.IPluginService
---@field ContentPackage Barotrauma.ContentPackage
---@field SaveFolder System.String
---@field RegisteredSettings System.Collections.Generic.IEnumerable<Barotrauma.Plugins.ISetting>
CS.Barotrauma.Plugins.ISettingsService = {}

---@param setting Barotrauma.Plugins.ISetting
function CS.Barotrauma.Plugins.ISettingsService.RegisterSetting(setting) end

function CS.Barotrauma.Plugins.ISettingsService.Load() end

function CS.Barotrauma.Plugins.ISettingsService.Save() end

---@nodiscard
---@generic T : Barotrauma.Plugins.ISetting
---@param generic0 userdata
---@param identifier Barotrauma.Identifier
---@return T
function CS.Barotrauma.Plugins.ISettingsService.RetrieveSetting(generic0, identifier) end

---@enum Barotrauma.Plugins.SettingSyncMode
CS.Barotrauma.Plugins.SettingSyncMode = {
    NoSync = 0,
    ClientPermissiveDesync = 1,
    ServerAuthority = 2,
}

---@class Barotrauma.Plugins.ISetting
---@field Identifier Barotrauma.Identifier
---@field SyncMode Barotrauma.Plugins.SettingSyncMode
---@field IsAllowedToSet fun(setting: Barotrauma.Plugins.ISetting, client: Barotrauma.Networking.Client): System.Boolean
---@field HasPendingChanges System.Boolean
---@field IsDirty System.Boolean
---@field ShowInUI System.Boolean
CS.Barotrauma.Plugins.ISetting = {}

function CS.Barotrauma.Plugins.ISetting.ResetToDefault() end

function CS.Barotrauma.Plugins.ISetting.Apply() end

function CS.Barotrauma.Plugins.ISetting.Revert() end

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Plugins.ISetting.ShouldSave() end

---@param element System.Xml.Linq.XElement
function CS.Barotrauma.Plugins.ISetting.Load(element) end

---@param element System.Xml.Linq.XElement
function CS.Barotrauma.Plugins.ISetting.Save(element) end

---@param writeMessage Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.Plugins.ISetting.WriteMessage(writeMessage) end

---@param readMessage Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Plugins.ISetting.ReadMessage(readMessage) end

---@class Barotrauma.Plugins.StatusEffectParams: System.ValueType
---@field DeltaTime System.Single
---@field Entity Barotrauma.Entity
---@field Targets System.Collections.Generic.IReadOnlyList<Barotrauma.ISerializableEntity>
---@field WorldPosition Microsoft.Xna.Framework.Vector2 | nil
---@overload fun(DeltaTime: System.Single, Entity: Barotrauma.Entity, Targets: System.Collections.Generic.IReadOnlyList<Barotrauma.ISerializableEntity>, WorldPosition: Microsoft.Xna.Framework.Vector2 | nil): Barotrauma.Plugins.StatusEffectParams
CS.Barotrauma.Plugins.StatusEffectParams = {}

---@param DeltaTime System.Single
---@param Entity Barotrauma.Entity
---@param Targets System.Collections.Generic.IReadOnlyList<Barotrauma.ISerializableEntity>
---@param WorldPosition Microsoft.Xna.Framework.Vector2 | nil
---@return Barotrauma.Plugins.StatusEffectParams
function CS.Barotrauma.Plugins.StatusEffectParams.__new(DeltaTime, Entity, Targets, WorldPosition) end

---@class Barotrauma.Plugins.IStatusEffectService: Barotrauma.Plugins.IPluginService
CS.Barotrauma.Plugins.IStatusEffectService = {}

---@param actionFactory Barotrauma.Plugins.IStatusEffectActionFactory
function CS.Barotrauma.Plugins.IStatusEffectService.RegisterAction(actionFactory) end

---@class Barotrauma.Plugins.IStatusEffectAction
CS.Barotrauma.Plugins.IStatusEffectAction = {}

---@param effectParams Barotrauma.Plugins.StatusEffectParams
function CS.Barotrauma.Plugins.IStatusEffectAction.Apply(effectParams) end

---@class Barotrauma.Plugins.IStatusEffectActionFactory
CS.Barotrauma.Plugins.IStatusEffectActionFactory = {}

---@nodiscard
---@param element System.Xml.Linq.XElement
---@return System.Boolean
function CS.Barotrauma.Plugins.IStatusEffectActionFactory.SupportsElement(element) end

---@nodiscard
---@param statusEffect Barotrauma.StatusEffect
---@param element System.Xml.Linq.XElement
---@return Barotrauma.Plugins.IStatusEffectAction
function CS.Barotrauma.Plugins.IStatusEffectActionFactory.Create(statusEffect, element) end

---@class Barotrauma.Plugins.IPluginService
CS.Barotrauma.Plugins.IPluginService = {}

---@class Barotrauma.Plugins.ITransientService
---@field PluginAssembly System.Reflection.Assembly
---@field PluginData Barotrauma.PluginData
CS.Barotrauma.Plugins.ITransientService = {}

---@class Barotrauma.Plugins.SimpleRegisteringService<T>: System.Object, Barotrauma.Plugins.ITransientService
---@field PluginAssembly System.Reflection.Assembly
---@field PluginData Barotrauma.PluginData
---@field Disposed System.Boolean
---@field protected Registered System.Collections.Generic.HashSet<T>
CS.Barotrauma.Plugins.SimpleRegisteringService = {}

---@protected
---@generic T
---@param item T
function CS.Barotrauma.Plugins.SimpleRegisteringService.Register(item) end

---@protected
---@generic T
---@param item T
function CS.Barotrauma.Plugins.SimpleRegisteringService.Deregister(item) end

---@generic T
---@param item T
function CS.Barotrauma.Plugins.SimpleRegisteringService.OnDeregister(item) end

---@generic T
function CS.Barotrauma.Plugins.SimpleRegisteringService.Dispose() end

---@alias Barotrauma.Plugins.IDebugConsole.OnCommandExecutedDelegate fun(args: System.String[])

---@alias Barotrauma.Plugins.IDebugConsole.OnCommandExecutedByClientDelegate fun(client: Barotrauma.Networking.Client, cursorPos: Microsoft.Xna.Framework.Vector2, args: System.String[])
