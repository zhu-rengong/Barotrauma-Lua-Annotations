---@meta
--- Auto-generated from LuaCsForBarotraumaPluginServer
--- Namespace: Barotrauma

---@class Barotrauma.LuaCsSetup: System.Object, Barotrauma.LuaCs.Events.IEventScreenSelected, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventScreenSelected>, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventEnabledPackageListChanged, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventEnabledPackageListChanged>, Barotrauma.LuaCs.Events.IEventReloadAllPackages, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventReloadAllPackages>
---@field Instance Barotrauma.LuaCsSetup
---@field DebugConsoleCommandVanillaIndex System.Int32
---@field PerformanceCounterService Barotrauma.PerformanceCounterService
---@field Logger Barotrauma.LuaCs.ILoggerService
---@field ConfigService Barotrauma.LuaCs.IConfigService
---@field PackageManagementService Barotrauma.LuaCs.IPackageManagementService
---@field PluginManagementService Barotrauma.LuaCs.IPluginManagementService
---@field LuaScriptManagementService Barotrauma.LuaCs.ILuaScriptManagementService
---@field NetworkingService Barotrauma.LuaCs.INetworkingService
---@field EventService Barotrauma.LuaCs.IEventService
---@field Game Barotrauma.LuaCs.LuaGame
---@field Lua MoonSharp.Interpreter.Script
---@field IsCsEnabledForSession System.Boolean
---@field IsCsEnabled System.Boolean
---@field CsRunPolicyValue System.String
---@field HideUserNamesInLogs System.Boolean
---@field UseCaching System.Boolean
---@field IsLuaSandboxDisabled System.Boolean
---@field CurrentRunState Barotrauma.RunState
---@field PerformanceCounter Barotrauma.LuaCsPerformanceCounter
---@field PluginPackageManager Barotrauma.LuaCs.IPluginManagementService
---@field Hook Barotrauma.LuaCs.Compatibility.ILuaCsHook
---@field Networking Barotrauma.LuaCs.INetworkingService
---@field Timer Barotrauma.LuaCs.Compatibility.ILuaCsTimer
---@field private _servicesProvider Barotrauma.LuaCs.IServicesProvider
---@field private _performanceCounterService Barotrauma.PerformanceCounterService
---@field private _eventService Barotrauma.LuaCs.IEventService
---@field private _game Barotrauma.LuaCs.LuaGame
---@field private _isCsEnabledForSession Barotrauma.LuaCs.Data.ISettingBase<System.Boolean>
---@field private _csRunPolicy Barotrauma.LuaCs.Data.ISettingList<System.String>
---@field private _hideUserNamesInLogs Barotrauma.LuaCs.Data.ISettingBase<System.Boolean>
---@field private _useCaching Barotrauma.LuaCs.Data.ISettingBase<System.Boolean>
---@field private _disableLuaSandbox Barotrauma.LuaCs.Data.ISettingBase<System.Boolean>
---@field private _runState Barotrauma.RunState
---@field private _runStateMachine Barotrauma.LuaCs.StateMachine<Barotrauma.RunState>
---@field PackageName System.String
---@field ClientAssemblyName System.String
---@field ServerAssemblyName System.String
---@field private _luaCsSetup Barotrauma.LuaCsSetup
---@field IsServer System.Boolean
---@field IsClient System.Boolean
CS.Barotrauma.LuaCsSetup = {}

---@package
function CS.Barotrauma.LuaCsSetup.ApplyServerListVisibility() end

---@private
function CS.Barotrauma.LuaCsSetup.SubscribeToLuaCsEvents() end

---@package
---@nodiscard
---@param luaCsPackage Barotrauma.ContentPackage
---@return System.Boolean
function CS.Barotrauma.LuaCsSetup.ReadHideFromServerListSetting(luaCsPackage) end

---@nodiscard
---@return Barotrauma.ContentPackage
function CS.Barotrauma.LuaCsSetup.GetLuaCsPackage() end

---@private
function CS.Barotrauma.LuaCsSetup.LoadLuaCsConfig() end

---@private
---@nodiscard
---@return Barotrauma.LuaCs.IServicesProvider
function CS.Barotrauma.LuaCsSetup.SetupServicesProvider() end

---@param package Barotrauma.CorePackage
---@param regularPackages System.Collections.Generic.IEnumerable<Barotrauma.RegularPackage>
function CS.Barotrauma.LuaCsSetup.OnEnabledPackageListChanged(package, regularPackages) end

function CS.Barotrauma.LuaCsSetup.OnReloadAllPackages() end

---@private
---@param packages System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPackage>
function CS.Barotrauma.LuaCsSetup.ProcessEnabledPackageChanges(packages) end

---@param targetRunState Barotrauma.RunState
function CS.Barotrauma.LuaCsSetup.SetRunState(targetRunState) end

---@private
---@nodiscard
---@return System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPackage>
function CS.Barotrauma.LuaCsSetup.GetEnabledPackagesList() end

---@private
---@nodiscard
---@param enabledRegular System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPackage>
---@return System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPackage>
function CS.Barotrauma.LuaCsSetup.GetLuaCsEnabledPackagesList(enabledRegular) end

---@private
---@nodiscard
---@return Barotrauma.LuaCs.StateMachine<Barotrauma.RunState>
function CS.Barotrauma.LuaCsSetup.SetupStateMachine() end

---@private
---@param onReadyToRun fun()
function CS.Barotrauma.LuaCsSetup.CheckReadyToRun(onReadyToRun) end

---@nodiscard
---@param __function__ System.Object
---@param ... System.Object
---@return MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCsSetup.CallLuaFunction(__function__, ...) end

function CS.Barotrauma.LuaCsSetup.Dispose() end

---@param screen Barotrauma.Screen
function CS.Barotrauma.LuaCsSetup.OnScreenSelected(screen) end

---@private
function CS.Barotrauma.LuaCsSetup.DisposeLuaCsConfig() end

---@param message System.Object
function CS.Barotrauma.LuaCsSetup.PrintLuaError(message) end

---@param message System.Object
function CS.Barotrauma.LuaCsSetup.PrintCsError(message) end

---@param message System.Object
function CS.Barotrauma.LuaCsSetup.PrintGenericError(message) end

---@package
---@param message System.Object
function CS.Barotrauma.LuaCsSetup.PrintMessage(message) end

---@param message System.Object
function CS.Barotrauma.LuaCsSetup.PrintCsMessage(message) end

---@package
---@param ex System.Exception
---@param origin Barotrauma.LuaCs.LuaCsMessageOrigin
function CS.Barotrauma.LuaCsSetup.HandleException(ex, origin) end

---@class Barotrauma.MapEntityExtensions: System.Object
CS.Barotrauma.MapEntityExtensions = {}

---@param entity Barotrauma.MapEntity
---@param other Barotrauma.MapEntity
function CS.Barotrauma.MapEntityExtensions.AddLinked(entity, other) end

---@class Barotrauma.ClientExtensions: System.Object
CS.Barotrauma.ClientExtensions = {}

---@param client Barotrauma.Networking.Client
---@param character Barotrauma.Character
function CS.Barotrauma.ClientExtensions.SetClientCharacter(client, character) end

---@param client Barotrauma.Networking.Client
---@param reason? System.String
function CS.Barotrauma.ClientExtensions.Kick(client, reason) end

---@param client Barotrauma.Networking.Client
---@param reason? System.String
---@param seconds? System.Single
function CS.Barotrauma.ClientExtensions.Ban(client, reason, seconds) end

---@nodiscard
---@param client Barotrauma.Networking.Client
---@param permissions Barotrauma.Networking.ClientPermissions
---@return System.Boolean
function CS.Barotrauma.ClientExtensions.CheckPermission(client, permissions) end

---@class Barotrauma.ItemExtensions: System.Object
CS.Barotrauma.ItemExtensions = {}

---@nodiscard
---@param item Barotrauma.Item
---@param component System.String
---@return System.Object
function CS.Barotrauma.ItemExtensions.GetComponentString(item, component) end

---@nodiscard
---@overload fun(item: Barotrauma.Item, component: System.String, extraData: System.Object[]): System.Object
---@param item Barotrauma.Item
---@param component System.String
---@return System.Object
function CS.Barotrauma.ItemExtensions.CreateServerEventString(item, component) end

---@class Barotrauma.QualityExtensions: System.Object
CS.Barotrauma.QualityExtensions = {}

---@param quality Barotrauma.Items.Components.Quality
---@param statType Barotrauma.Items.Components.Quality.StatType
---@param value System.Single
function CS.Barotrauma.QualityExtensions.SetValue(quality, statType, value) end

---@class Barotrauma.LuaCsConfig: System.Object
---@overload fun(): Barotrauma.LuaCsConfig
CS.Barotrauma.LuaCsConfig = {}

---@private
---@nodiscard
---@param typesElem System.Xml.Linq.XElement
---@return System.Type[]
function CS.Barotrauma.LuaCsConfig.LoadDocTypes(typesElem) end

---@private
---@nodiscard
---@param types System.Collections.Generic.IEnumerable<System.Type>
---@return System.Collections.Generic.IEnumerable<System.Xml.Linq.XElement>
function CS.Barotrauma.LuaCsConfig.SaveDocTypes(types) end

---@private
---@nodiscard
---@param types System.Type[]
---@param elem System.Xml.Linq.XElement
---@return System.Type
function CS.Barotrauma.LuaCsConfig.GetTypeAttr(types, elem) end

---@private
---@nodiscard
---@param elem System.Xml.Linq.XElement
---@return Barotrauma.LuaCsConfig.ValueType
function CS.Barotrauma.LuaCsConfig.GetValueType(elem) end

---@private
---@nodiscard
---@param types System.Type[]
---@param elem System.Xml.Linq.XElement
---@return System.Object
function CS.Barotrauma.LuaCsConfig.ParseValue(types, elem) end

---@private
---@param types System.Collections.Generic.List<System.Type>
---@param type System.Type
---@param elem System.Xml.Linq.XElement
function CS.Barotrauma.LuaCsConfig.AddTypeAttr(types, type, elem) end

---@private
---@nodiscard
---@param types System.Collections.Generic.List<System.Type>
---@param name System.String
---@param value System.Object
---@return System.Xml.Linq.XElement
function CS.Barotrauma.LuaCsConfig.ParseObject(types, name, value) end

---@overload fun(path: System.String, obj: System.Object)
---@param file System.IO.FileStream
---@param obj System.Object
function CS.Barotrauma.LuaCsConfig.Save(file, obj) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param file System.IO.FileStream
---@return T
function CS.Barotrauma.LuaCsConfig.Load(generic0, file) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param path System.String
---@return T
function CS.Barotrauma.LuaCsConfig.Load(generic0, path) end

---@return Barotrauma.LuaCsConfig
function CS.Barotrauma.LuaCsConfig.__new() end

---@deprecated
---@class Barotrauma.LuaCsPerformanceCounter: System.Object
---@field MemoryUsage System.Single
---@field EnablePerformanceCounter System.Boolean
---@field UpdateElapsedTime System.Double
---@field HookElapsedTime System.Collections.Generic.Dictionary<System.String, System.Collections.Generic.Dictionary<System.String, System.Double>>
---@overload fun(): Barotrauma.LuaCsPerformanceCounter
CS.Barotrauma.LuaCsPerformanceCounter = {}

---@param eventName System.String
---@param hookName System.String
---@param ticks System.Int64
function CS.Barotrauma.LuaCsPerformanceCounter.SetHookElapsedTicks(eventName, hookName, ticks) end

---@return Barotrauma.LuaCsPerformanceCounter
function CS.Barotrauma.LuaCsPerformanceCounter.__new() end

---@alias Barotrauma.LuaCsMessageLogger fun(message: System.String)

---@alias Barotrauma.LuaCsErrorHandler fun(ex: System.Exception, origin: Barotrauma.LuaCs.LuaCsMessageOrigin)

---@alias Barotrauma.LuaCsExceptionHandler fun(ex: System.Exception, origin: Barotrauma.LuaCs.LuaCsMessageOrigin)

---@enum Barotrauma.RunState
CS.Barotrauma.RunState = {
    Unloaded = 0,
    LoadedNoExec = 1,
    Running = 2,
}

---@class Barotrauma.ModUtils: System.Object
CS.Barotrauma.ModUtils = {}

---@nodiscard
---@generic K
---@generic V
---@param generic0 userdata
---@param generic1 userdata
---@param dict System.Collections.Generic.IDictionary<K, V>
---@param key K
---@param valueFactory fun(): V
---@return V
function CS.Barotrauma.ModUtils.TryGetOrSet(generic0, generic1, dict, key, valueFactory) end

---@class Barotrauma.AssemblyExtensions: System.Object
CS.Barotrauma.AssemblyExtensions = {}

---@nodiscard
---@param assembly System.Reflection.Assembly
---@return System.Collections.Generic.IEnumerable<System.Type>
function CS.Barotrauma.AssemblyExtensions.GetSafeTypes(assembly) end

---@class Barotrauma.CollectionExtensions: System.Object
CS.Barotrauma.CollectionExtensions = {}

---@nodiscard
---@async
---@generic T
---@param generic0 userdata
---@param source System.Collections.Generic.IEnumerable<T>
---@param funcBody fun(arg: T): System.Threading.Tasks.Task
---@param maxDegreeOfParallelism? System.Int32
---@return System.Threading.Tasks.Task
function CS.Barotrauma.CollectionExtensions.ParallelForEachAsync(generic0, source, funcBody, maxDegreeOfParallelism) end

---@deprecated
---@class Barotrauma.ACsMod: System.Object, Barotrauma.LuaCs.IAssemblyPlugin, Barotrauma.LuaCs.Events.IEventPluginPreInitialize, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventPluginPreInitialize>, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventPluginInitialize, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventPluginInitialize>, Barotrauma.LuaCs.Events.IEventPluginLoadCompleted, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventPluginLoadCompleted>
---@field LoadedMods System.Collections.Generic.List<Barotrauma.ACsMod>
---@field IsDisposed System.Boolean
---@field private mods System.Collections.Generic.List<Barotrauma.ACsMod>
---@field private MOD_STORE System.String
CS.Barotrauma.ACsMod = {}

function CS.Barotrauma.ACsMod.Initialize() end

function CS.Barotrauma.ACsMod.OnLoadCompleted() end

function CS.Barotrauma.ACsMod.PreInitPatching() end

function CS.Barotrauma.ACsMod.Dispose() end

function CS.Barotrauma.ACsMod.Stop() end

---@deprecated
---@nodiscard
---@generic T : Barotrauma.ACsMod
---@param generic0 userdata
---@return System.String
function CS.Barotrauma.ACsMod.GetStoreFolder(generic0) end

---@deprecated
---@class Barotrauma.RunConfig: System.Object, Barotrauma.LuaCs.Data.IRunConfig
---@field Server System.String
---@field Client System.String
---@field Dependencies Barotrauma.RunConfig.Dependency[]
---@field UseNonPublicizedAssemblies System.Boolean
---@field UseInternalAssemblyName System.Boolean
---@field AutoGenerated System.Boolean
---@overload fun(): Barotrauma.RunConfig
---@overload fun(autoGenerated: System.Boolean): Barotrauma.RunConfig
CS.Barotrauma.RunConfig = {}

---@nodiscard
---@return Barotrauma.RunConfig
function CS.Barotrauma.RunConfig.Sanitize() end

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.RunConfig.IsForced() end

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.RunConfig.IsStandard() end

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.RunConfig.IsForcedOrStandard() end

---@overload fun(autoGenerated: System.Boolean): Barotrauma.RunConfig
---@return Barotrauma.RunConfig
function CS.Barotrauma.RunConfig.__new() end

---@class Barotrauma.LuaConverters: System.Object
---@field private _luaScriptManagementService Barotrauma.LuaCs.ILuaScriptManagementService
---@overload fun(luaScriptManagementService: Barotrauma.LuaCs.ILuaScriptManagementService): Barotrauma.LuaConverters
CS.Barotrauma.LuaConverters = {}

---@private
---@nodiscard
---@param __function__ System.Object
---@param ... System.Object
---@return MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaConverters.Call(__function__, ...) end

function CS.Barotrauma.LuaConverters.RegisterLuaConverters() end

---@private
function CS.Barotrauma.LuaConverters.RegisterAction() end

---@private
---@generic T
---@param generic0 userdata
function CS.Barotrauma.LuaConverters.RegisterImmutableArray(generic0) end

---@private
---@generic T1
---@generic T2
---@param generic0 userdata
---@param generic1 userdata
function CS.Barotrauma.LuaConverters.RegisterEither(generic0, generic1) end

---@private
---@generic T
---@param generic0 userdata
---@param dataType MoonSharp.Interpreter.DataType
function CS.Barotrauma.LuaConverters.RegisterOption(generic0, dataType) end

---@private
---@generic T
---@param generic0 userdata
function CS.Barotrauma.LuaConverters.RegisterAction(generic0) end

---@private
---@generic T1
---@generic T2
---@param generic0 userdata
---@param generic1 userdata
function CS.Barotrauma.LuaConverters.RegisterAction(generic0, generic1) end

---@private
---@generic T1
---@param generic0 userdata
function CS.Barotrauma.LuaConverters.RegisterFunc(generic0) end

---@private
---@generic T1
---@generic T2
---@param generic0 userdata
---@param generic1 userdata
function CS.Barotrauma.LuaConverters.RegisterFunc(generic0, generic1) end

---@private
---@generic T1
---@generic T2
---@generic T3
---@generic T4
---@generic T5
---@param generic0 userdata
---@param generic1 userdata
---@param generic2 userdata
---@param generic3 userdata
---@param generic4 userdata
function CS.Barotrauma.LuaConverters.RegisterFunc(generic0, generic1, generic2, generic3, generic4) end

---@param luaScriptManagementService Barotrauma.LuaCs.ILuaScriptManagementService
---@return Barotrauma.LuaConverters
function CS.Barotrauma.LuaConverters.__new(luaScriptManagementService) end

---@class Barotrauma.LuaCsLogger: System.Object
---@overload fun(): Barotrauma.LuaCsLogger
CS.Barotrauma.LuaCsLogger = {}

---@param ex System.Exception
---@param origin Barotrauma.LuaCs.LuaCsMessageOrigin
function CS.Barotrauma.LuaCsLogger.HandleException(ex, origin) end

---@overload fun(message: System.String, origin: Barotrauma.LuaCs.LuaCsMessageOrigin)
---@param message System.String
function CS.Barotrauma.LuaCsLogger.LogError(message) end

---@param message System.String
---@param serverColor? Microsoft.Xna.Framework.Color | nil
---@param clientColor? Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.LuaCsLogger.LogMessage(message, serverColor, clientColor) end

---@param message System.String
---@param color? Microsoft.Xna.Framework.Color | nil
---@param messageType? Barotrauma.Networking.ServerLog.MessageType
function CS.Barotrauma.LuaCsLogger.Log(message, color, messageType) end

---@return Barotrauma.LuaCsLogger
function CS.Barotrauma.LuaCsLogger.__new() end

---@class Barotrauma.IPerformanceData
---@field Identifier System.String
---@field ElapsedTicks System.Int64
CS.Barotrauma.IPerformanceData = {}

---@class Barotrauma.SimplePerformanceData: System.Object, Barotrauma.IPerformanceData
---@field Identifier System.String
---@field ElapsedTicks System.Int64
---@overload fun(identifier: System.String, elapsedTicks: System.Int64): Barotrauma.SimplePerformanceData
CS.Barotrauma.SimplePerformanceData = {}

---@param identifier System.String
---@param elapsedTicks System.Int64
---@return Barotrauma.SimplePerformanceData
function CS.Barotrauma.SimplePerformanceData.__new(identifier, elapsedTicks) end

---@class Barotrauma.PerformanceCounterService: System.Object, Barotrauma.LuaCs.IReusableService, Barotrauma.LuaCs.IService
---@field EnablePerformanceCounter System.Boolean
---@field IsDisposed System.Boolean
---@field private _data System.Collections.Generic.Dictionary<System.String, System.Collections.Generic.List<Barotrauma.IPerformanceData>>
---@overload fun(): Barotrauma.PerformanceCounterService
CS.Barotrauma.PerformanceCounterService = {}

---@param data Barotrauma.IPerformanceData
function CS.Barotrauma.PerformanceCounterService.AddElapsedTicks(data) end

---@param identifier System.String
---@param maxSize System.Int32
function CS.Barotrauma.PerformanceCounterService.Trim(identifier, maxSize) end

---@nodiscard
---@return FluentResults.Result
function CS.Barotrauma.PerformanceCounterService.Reset() end

function CS.Barotrauma.PerformanceCounterService.Dispose() end

---@nodiscard
---@generic T : Barotrauma.IPerformanceData
---@param generic0 userdata
---@param identifier System.String
---@return T
function CS.Barotrauma.PerformanceCounterService.GetLatestSnapshot(generic0, identifier) end

---@nodiscard
---@generic T : Barotrauma.IPerformanceData
---@param generic0 userdata
---@param identifier System.String
---@param length System.Int32
---@return T[]
function CS.Barotrauma.PerformanceCounterService.GetSnapshot(generic0, identifier, length) end

---@return Barotrauma.PerformanceCounterService
function CS.Barotrauma.PerformanceCounterService.__new() end

---@class Barotrauma.LuaCsSteam: System.Object
---@field private lastTimeChecked System.Double
---@field private itemsBeingDownloaded System.Collections.Generic.List<Barotrauma.LuaCsSteam.WorkshopItemDownload>
---@overload fun(): Barotrauma.LuaCsSteam
CS.Barotrauma.LuaCsSteam = {}

---@private
---@param sourceDirName System.String
---@param destDirName System.String
---@param copySubDirs System.Boolean
---@param overwriteExisting? System.Boolean
function CS.Barotrauma.LuaCsSteam.CopyFolder(sourceDirName, destDirName, copySubDirs, overwriteExisting) end

---@private
---@async
---@param download Barotrauma.LuaCsSteam.WorkshopItemDownload
---@param startDownload? System.Boolean
function CS.Barotrauma.LuaCsSteam.DownloadWorkshopItemAsync(download, startDownload) end

---@async
---@param id System.UInt64
---@param destination System.String
---@param callback fun(...: System.Object)
function CS.Barotrauma.LuaCsSteam.DownloadWorkshopItem(id, destination, callback) end

---@param item Steamworks.Ugc.Item
---@param destination System.String
---@param callback fun(...: System.Object)
function CS.Barotrauma.LuaCsSteam.DownloadWorkshopItem(item, destination, callback) end

---@async
---@param id System.UInt64
---@param callback fun(...: System.Object)
function CS.Barotrauma.LuaCsSteam.GetWorkshopItem(id, callback) end

function CS.Barotrauma.LuaCsSteam.Update() end

---@return Barotrauma.LuaCsSteam
function CS.Barotrauma.LuaCsSteam.__new() end

---@class Barotrauma.LuaCsTimer: System.Object, Barotrauma.LuaCs.Compatibility.ILuaCsTimer, Barotrauma.LuaCs.IReusableService, Barotrauma.LuaCs.IService, Barotrauma.LuaCs.Compatibility.ILuaCsShim, Barotrauma.LuaCs.Events.IEventUpdate, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventUpdate>, Barotrauma.LuaCs.Events.IEvent
---@field Time System.Double
---@field IsDisposed System.Boolean
---@field private timedActions System.Collections.Generic.List<Barotrauma.LuaCsTimer.TimedAction>
---@field private _eventService Barotrauma.LuaCs.IEventService
---@field private _loggerService Barotrauma.LuaCs.ILoggerService
---@overload fun(eventService: Barotrauma.LuaCs.IEventService, loggerService: Barotrauma.LuaCs.ILoggerService): Barotrauma.LuaCsTimer
CS.Barotrauma.LuaCsTimer = {}

---@nodiscard
---@return System.Double
function CS.Barotrauma.LuaCsTimer.GetTime() end

---@private
---@param timedAction Barotrauma.LuaCsTimer.TimedAction
function CS.Barotrauma.LuaCsTimer.AddTimer(timedAction) end

function CS.Barotrauma.LuaCsTimer.Clear() end

---@param action fun(...: System.Object)
---@param millisecondDelay System.Int32
function CS.Barotrauma.LuaCsTimer.Wait(action, millisecondDelay) end

---@param action fun(...: System.Object)
function CS.Barotrauma.LuaCsTimer.NextFrame(action) end

---@param fixedDeltaTime System.Double
function CS.Barotrauma.LuaCsTimer.OnUpdate(fixedDeltaTime) end

---@private
function CS.Barotrauma.LuaCsTimer.SubscribeToEvents() end

---@nodiscard
---@return FluentResults.Result
function CS.Barotrauma.LuaCsTimer.Reset() end

function CS.Barotrauma.LuaCsTimer.Dispose() end

---@param eventService Barotrauma.LuaCs.IEventService
---@param loggerService Barotrauma.LuaCs.ILoggerService
---@return Barotrauma.LuaCsTimer
function CS.Barotrauma.LuaCsTimer.__new(eventService, loggerService) end

---@class Barotrauma.LuaCsFile: System.Object
---@field private SaveFolder System.String
---@field private ProhibitedWriteExtensions System.String[]
---@overload fun(): Barotrauma.LuaCsFile
CS.Barotrauma.LuaCsFile = {}

---@private
---@nodiscard
---@param path System.String
---@return System.String
function CS.Barotrauma.LuaCsFile.GetFullPath(path) end

---@private
---@nodiscard
---@param fullPath System.String
---@param directory System.String
---@param includeSelf? System.Boolean
---@return System.Boolean
function CS.Barotrauma.LuaCsFile.IsInDirectory(fullPath, directory, includeSelf) end

---@nodiscard
---@param path System.String
---@return System.Boolean
function CS.Barotrauma.LuaCsFile.CanReadFromPath(path) end

---@nodiscard
---@param path System.String
---@return System.Boolean
function CS.Barotrauma.LuaCsFile.CanWriteToPath(path) end

---@nodiscard
---@param path System.String
---@param write? System.Boolean
---@param origin? Barotrauma.LuaCs.LuaCsMessageOrigin
---@return System.Boolean
function CS.Barotrauma.LuaCsFile.IsPathAllowedException(path, write, origin) end

---@nodiscard
---@param path System.String
---@param write? System.Boolean
---@return System.Boolean
function CS.Barotrauma.LuaCsFile.IsPathAllowedLuaException(path, write) end

---@nodiscard
---@param path System.String
---@param write? System.Boolean
---@return System.Boolean
function CS.Barotrauma.LuaCsFile.IsPathAllowedCsException(path, write) end

---@nodiscard
---@param path System.String
---@return System.String
function CS.Barotrauma.LuaCsFile.Read(path) end

---@param path System.String
---@param text System.String
function CS.Barotrauma.LuaCsFile.Write(path, text) end

---@param path System.String
function CS.Barotrauma.LuaCsFile.Delete(path) end

---@param path System.String
function CS.Barotrauma.LuaCsFile.DeleteDirectory(path) end

---@param path System.String
---@param destination System.String
function CS.Barotrauma.LuaCsFile.Move(path, destination) end

---@nodiscard
---@param path System.String
---@return System.IO.FileStream
function CS.Barotrauma.LuaCsFile.OpenRead(path) end

---@nodiscard
---@param path System.String
---@return System.IO.FileStream
function CS.Barotrauma.LuaCsFile.OpenWrite(path) end

---@nodiscard
---@param path System.String
---@return System.Boolean
function CS.Barotrauma.LuaCsFile.Exists(path) end

---@nodiscard
---@param path System.String
---@return System.Boolean
function CS.Barotrauma.LuaCsFile.CreateDirectory(path) end

---@nodiscard
---@param path System.String
---@return System.Boolean
function CS.Barotrauma.LuaCsFile.DirectoryExists(path) end

---@nodiscard
---@param path System.String
---@return System.String[]
function CS.Barotrauma.LuaCsFile.GetFiles(path) end

---@nodiscard
---@param path System.String
---@return System.String[]
function CS.Barotrauma.LuaCsFile.GetDirectories(path) end

---@nodiscard
---@param sDir System.String
---@return System.String[]
function CS.Barotrauma.LuaCsFile.DirSearch(sDir) end

---@return Barotrauma.LuaCsFile
function CS.Barotrauma.LuaCsFile.__new() end

---@class Barotrauma.LuaPlatformAccessor: MoonSharp.Interpreter.Platforms.PlatformAccessorBase
---@overload fun(): Barotrauma.LuaPlatformAccessor
CS.Barotrauma.LuaPlatformAccessor = {}

---@nodiscard
---@param mode System.String
---@return System.IO.FileMode
function CS.Barotrauma.LuaPlatformAccessor.ParseFileMode(mode) end

---@nodiscard
---@param mode System.String
---@return System.IO.FileAccess
function CS.Barotrauma.LuaPlatformAccessor.ParseFileAccess(mode) end

---@nodiscard
---@param envvarname System.String
---@return System.String
function CS.Barotrauma.LuaPlatformAccessor.GetEnvironmentVariable(envvarname) end

---@nodiscard
---@param module MoonSharp.Interpreter.CoreModules
---@return MoonSharp.Interpreter.CoreModules
function CS.Barotrauma.LuaPlatformAccessor.FilterSupportedCoreModules(module) end

---@nodiscard
---@param script MoonSharp.Interpreter.Script
---@param filename System.String
---@param encoding System.Text.Encoding
---@param mode System.String
---@return System.IO.Stream
function CS.Barotrauma.LuaPlatformAccessor.IO_OpenFile(script, filename, encoding, mode) end

---@nodiscard
---@param type MoonSharp.Interpreter.Platforms.StandardFileType
---@return System.IO.Stream
function CS.Barotrauma.LuaPlatformAccessor.IO_GetStandardStream(type) end

---@nodiscard
---@return System.String
function CS.Barotrauma.LuaPlatformAccessor.IO_OS_GetTempFilename() end

---@param exitCode System.Int32
function CS.Barotrauma.LuaPlatformAccessor.OS_ExitFast(exitCode) end

---@nodiscard
---@param file System.String
---@return System.Boolean
function CS.Barotrauma.LuaPlatformAccessor.OS_FileExists(file) end

---@param file System.String
function CS.Barotrauma.LuaPlatformAccessor.OS_FileDelete(file) end

---@param src System.String
---@param dst System.String
function CS.Barotrauma.LuaPlatformAccessor.OS_FileMove(src, dst) end

---@nodiscard
---@param cmdline System.String
---@return System.Int32
function CS.Barotrauma.LuaPlatformAccessor.OS_Execute(cmdline) end

---@nodiscard
---@return System.String
function CS.Barotrauma.LuaPlatformAccessor.GetPlatformNamePrefix() end

---@param content System.String
function CS.Barotrauma.LuaPlatformAccessor.DefaultPrint(content) end

---@return Barotrauma.LuaPlatformAccessor
function CS.Barotrauma.LuaPlatformAccessor.__new() end

---@class Barotrauma.LuaRequire: System.Object
---@field private lua MoonSharp.Interpreter.Script
---@field private loadedModules System.Collections.Generic.Dictionary<System.String, MoonSharp.Interpreter.DynValue>
---@overload fun(lua: MoonSharp.Interpreter.Script): Barotrauma.LuaRequire
CS.Barotrauma.LuaRequire = {}

---@private
---@nodiscard
---@param moduleName System.String
---@param returnValue MoonSharp.Interpreter.DynValue
---@return System.Boolean
---@return MoonSharp.Interpreter.DynValue # returnValue
function CS.Barotrauma.LuaRequire.GetExistingReturnValue(moduleName, returnValue) end

---@private
---@nodiscard
---@param contentPackagePath System.String
---@return System.String
function CS.Barotrauma.LuaRequire.FixContentPackagePath(contentPackagePath) end

---@private
---@nodiscard
---@overload fun(moduleName: System.String, environment: MoonSharp.Interpreter.Table): System.String
---@param path System.String
---@return System.String
function CS.Barotrauma.LuaRequire.GetContentPackagePath(path) end

---@private
---@param moduleName System.String
---@param returnValue MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaRequire.SaveReturnValue(moduleName, returnValue) end

---@private
---@param moduleName System.String
---@param environment MoonSharp.Interpreter.Table
---@param returnValue MoonSharp.Interpreter.DynValue
---@return nil
---@return MoonSharp.Interpreter.DynValue # returnValue
function CS.Barotrauma.LuaRequire.ExecuteModule(moduleName, environment, returnValue) end

---@nodiscard
---@param moduleName System.String
---@param globalContext MoonSharp.Interpreter.Table
---@return MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaRequire.Require(moduleName, globalContext) end

---@param lua MoonSharp.Interpreter.Script
---@return Barotrauma.LuaRequire
function CS.Barotrauma.LuaRequire.__new(lua) end

---@class Barotrauma.LuaSByte: System.ValueType
---@field Value System.SByte
---@overload fun(v: System.Double): Barotrauma.LuaSByte
---@overload fun(v: System.String, radix?: System.Int32): Barotrauma.LuaSByte
CS.Barotrauma.LuaSByte = {}

---@nodiscard
---@return System.String
function CS.Barotrauma.LuaSByte.ToString() end

---@overload fun(v: System.String, radix?: System.Int32): Barotrauma.LuaSByte
---@param v System.Double
---@return Barotrauma.LuaSByte
function CS.Barotrauma.LuaSByte.__new(v) end

---@class Barotrauma.LuaByte: System.ValueType
---@field Value System.Byte
---@overload fun(v: System.Double): Barotrauma.LuaByte
---@overload fun(v: System.String, radix?: System.Int32): Barotrauma.LuaByte
CS.Barotrauma.LuaByte = {}

---@nodiscard
---@return System.String
function CS.Barotrauma.LuaByte.ToString() end

---@overload fun(v: System.String, radix?: System.Int32): Barotrauma.LuaByte
---@param v System.Double
---@return Barotrauma.LuaByte
function CS.Barotrauma.LuaByte.__new(v) end

---@class Barotrauma.LuaInt16: System.ValueType
---@field Value System.Int16
---@overload fun(v: System.Double): Barotrauma.LuaInt16
---@overload fun(v: System.String, radix?: System.Int32): Barotrauma.LuaInt16
CS.Barotrauma.LuaInt16 = {}

---@nodiscard
---@return System.String
function CS.Barotrauma.LuaInt16.ToString() end

---@overload fun(v: System.String, radix?: System.Int32): Barotrauma.LuaInt16
---@param v System.Double
---@return Barotrauma.LuaInt16
function CS.Barotrauma.LuaInt16.__new(v) end

---@class Barotrauma.LuaUInt16: System.ValueType
---@field Value System.UInt16
---@overload fun(v: System.Double): Barotrauma.LuaUInt16
---@overload fun(v: System.String, radix?: System.Int32): Barotrauma.LuaUInt16
CS.Barotrauma.LuaUInt16 = {}

---@nodiscard
---@return System.String
function CS.Barotrauma.LuaUInt16.ToString() end

---@overload fun(v: System.String, radix?: System.Int32): Barotrauma.LuaUInt16
---@param v System.Double
---@return Barotrauma.LuaUInt16
function CS.Barotrauma.LuaUInt16.__new(v) end

---@class Barotrauma.LuaInt32: System.ValueType
---@field Value System.Int32
---@overload fun(v: System.Double): Barotrauma.LuaInt32
---@overload fun(v: System.String, radix?: System.Int32): Barotrauma.LuaInt32
CS.Barotrauma.LuaInt32 = {}

---@nodiscard
---@return System.String
function CS.Barotrauma.LuaInt32.ToString() end

---@overload fun(v: System.String, radix?: System.Int32): Barotrauma.LuaInt32
---@param v System.Double
---@return Barotrauma.LuaInt32
function CS.Barotrauma.LuaInt32.__new(v) end

---@class Barotrauma.LuaUInt32: System.ValueType
---@field Value System.UInt32
---@overload fun(v: System.Double): Barotrauma.LuaUInt32
---@overload fun(v: System.String, radix?: System.Int32): Barotrauma.LuaUInt32
CS.Barotrauma.LuaUInt32 = {}

---@nodiscard
---@return System.String
function CS.Barotrauma.LuaUInt32.ToString() end

---@overload fun(v: System.String, radix?: System.Int32): Barotrauma.LuaUInt32
---@param v System.Double
---@return Barotrauma.LuaUInt32
function CS.Barotrauma.LuaUInt32.__new(v) end

---@class Barotrauma.LuaInt64: System.ValueType
---@field Value System.Int64
---@overload fun(v: System.Double): Barotrauma.LuaInt64
---@overload fun(lo: System.Double, hi: System.Double): Barotrauma.LuaInt64
---@overload fun(v: System.String, radix?: System.Int32): Barotrauma.LuaInt64
CS.Barotrauma.LuaInt64 = {}

---@nodiscard
---@return System.String
function CS.Barotrauma.LuaInt64.ToString() end

---@overload fun(lo: System.Double, hi: System.Double): Barotrauma.LuaInt64
---@overload fun(v: System.String, radix?: System.Int32): Barotrauma.LuaInt64
---@param v System.Double
---@return Barotrauma.LuaInt64
function CS.Barotrauma.LuaInt64.__new(v) end

---@class Barotrauma.LuaUInt64: System.ValueType
---@field Value System.UInt64
---@overload fun(v: System.Double): Barotrauma.LuaUInt64
---@overload fun(lo: System.Double, hi: System.Double): Barotrauma.LuaUInt64
---@overload fun(v: System.String, radix?: System.Int32): Barotrauma.LuaUInt64
CS.Barotrauma.LuaUInt64 = {}

---@nodiscard
---@return System.String
function CS.Barotrauma.LuaUInt64.ToString() end

---@overload fun(lo: System.Double, hi: System.Double): Barotrauma.LuaUInt64
---@overload fun(v: System.String, radix?: System.Int32): Barotrauma.LuaUInt64
---@param v System.Double
---@return Barotrauma.LuaUInt64
function CS.Barotrauma.LuaUInt64.__new(v) end

---@class Barotrauma.LuaSingle: System.ValueType
---@field Value System.Single
---@overload fun(v: System.Double): Barotrauma.LuaSingle
---@overload fun(v: System.String): Barotrauma.LuaSingle
CS.Barotrauma.LuaSingle = {}

---@nodiscard
---@return System.String
function CS.Barotrauma.LuaSingle.ToString() end

---@overload fun(v: System.String): Barotrauma.LuaSingle
---@param v System.Double
---@return Barotrauma.LuaSingle
function CS.Barotrauma.LuaSingle.__new(v) end

---@class Barotrauma.LuaDouble: System.ValueType
---@field Value System.Double
---@overload fun(v: System.Double): Barotrauma.LuaDouble
---@overload fun(v: System.String): Barotrauma.LuaDouble
CS.Barotrauma.LuaDouble = {}

---@nodiscard
---@return System.String
function CS.Barotrauma.LuaDouble.ToString() end

---@overload fun(v: System.String): Barotrauma.LuaDouble
---@param v System.Double
---@return Barotrauma.LuaDouble
function CS.Barotrauma.LuaDouble.__new(v) end

---@alias Barotrauma.LuaCsPatch fun(self: System.Object, args: System.Collections.Generic.Dictionary<System.String, System.Object>): System.Object

---@alias Barotrauma.LuaCsAction fun(...: System.Object)

---@alias Barotrauma.LuaCsFunc fun(...: System.Object): System.Object

---@alias Barotrauma.LuaCsPatchFunc fun(instance: System.Object, ptable: Barotrauma.LuaCs.LuaPatcherService.ParameterTable): MoonSharp.Interpreter.DynValue

---@enum Barotrauma.LuaCsConfig.ValueType
CS.Barotrauma.LuaCsConfig.ValueType = {
    None = 0,
    Text = 1,
    Integer = 2,
    Decimal = 3,
    Boolean = 4,
    Collection = 5,
    Object = 6,
    Enum = 7,
}

---@class Barotrauma.ModUtils.ItemPrefab: System.Object
CS.Barotrauma.ModUtils.ItemPrefab = {}

---@package
---@nodiscard
---@param itemNameOrId System.String
---@return Barotrauma.ItemPrefab
function CS.Barotrauma.ModUtils.ItemPrefab.GetItemPrefab(itemNameOrId) end

---@class Barotrauma.ModUtils.Client: System.Object
---@field package ClientList System.Collections.Generic.IReadOnlyList<Barotrauma.Networking.Client>
CS.Barotrauma.ModUtils.Client = {}

---@package
---@nodiscard
---@param client Barotrauma.Networking.Client
---@return System.UInt64
function CS.Barotrauma.ModUtils.Client.GetSteamId(client) end

---@package
---@param playerName System.String
function CS.Barotrauma.ModUtils.Client.UnbanPlayer(playerName) end

---@package
---@param player System.String
---@param reason System.String
---@param range? System.Boolean
---@param seconds? System.Single
function CS.Barotrauma.ModUtils.Client.BanPlayer(player, reason, range, seconds) end

---@class Barotrauma.ModUtils.Definitions: System.Object
---@field LuaCsForBarotrauma System.String
CS.Barotrauma.ModUtils.Definitions = {}

---@class Barotrauma.ModUtils.Environment: System.Object
---@field MainThreadId System.Int32
---@field IsMainThread System.Boolean
---@field CurrentPlatform Barotrauma.LuaCs.Data.Platform
---@field CurrentTarget Barotrauma.LuaCs.Data.Target
CS.Barotrauma.ModUtils.Environment = {}

---@package
function CS.Barotrauma.ModUtils.Environment.SetCurrentThreadAsMain() end

---@class Barotrauma.ModUtils.Logging: System.Object
CS.Barotrauma.ModUtils.Logging = {}

---@param s System.String
function CS.Barotrauma.ModUtils.Logging.PrintMessage(s) end

---@param s System.String
function CS.Barotrauma.ModUtils.Logging.PrintWarning(s) end

---@param s System.String
function CS.Barotrauma.ModUtils.Logging.PrintError(s) end

---@class Barotrauma.ModUtils.IO: System.Object
CS.Barotrauma.ModUtils.IO = {}

---@nodiscard
---@param folder System.String
---@param pattern System.String
---@param option System.IO.SearchOption
---@return System.Collections.Generic.IEnumerable<System.String>
function CS.Barotrauma.ModUtils.IO.FindAllFilesInDirectory(folder, pattern, option) end

---@nodiscard
---@overload fun(path: System.String, fileName: System.String): System.String
---@param filePath System.String
---@return System.String
function CS.Barotrauma.ModUtils.IO.PrepareFilePathString(filePath) end

---@nodiscard
---@param fileName System.String
---@return System.String
function CS.Barotrauma.ModUtils.IO.SanitizeFileName(fileName) end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@return System.String
function CS.Barotrauma.ModUtils.IO.GetContentPackageDir(package) end

---@nodiscard
---@param path System.String
---@return System.String
function CS.Barotrauma.ModUtils.IO.SanitizePath(path) end

---@nodiscard
---@param filePath System.String
---@param fileDataFactory? fun(): System.String
---@param createFile? System.Boolean
---@return Barotrauma.ModUtils.IO.IOActionResultState
---@return System.String # fileText
function CS.Barotrauma.ModUtils.IO.GetOrCreateFileText(filePath, fileDataFactory, createFile) end

---@nodiscard
---@param filePath System.String
---@param fileDataFactory? fun(): System.String
---@return Barotrauma.ModUtils.IO.IOActionResultState
---@return System.String # formattedFilePath
function CS.Barotrauma.ModUtils.IO.CreateFilePath(filePath, fileDataFactory) end

---@nodiscard
---@param filePath System.String
---@param fileText System.String
---@return Barotrauma.ModUtils.IO.IOActionResultState
function CS.Barotrauma.ModUtils.IO.WriteFileText(filePath, fileText) end

---@nodiscard
---@generic T : userdata
---@param generic0 userdata
---@param filepath System.String
---@param typeFactory? fun(): T
---@param createFile? System.Boolean
---@return System.Boolean
---@return T # instance
function CS.Barotrauma.ModUtils.IO.LoadOrCreateTypeXml(generic0, filepath, typeFactory, createFile) end

---@class Barotrauma.ModUtils.Game: System.Object
CS.Barotrauma.ModUtils.Game = {}

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.ModUtils.Game.IsRoundInProgress() end

---@class Barotrauma.ModUtils.Threading: System.Object
CS.Barotrauma.ModUtils.Threading = {}

---@nodiscard
---@param var System.Int32
---@return System.Boolean
---@return System.Int32 # var
function CS.Barotrauma.ModUtils.Threading.GetBool(var) end

---@param var System.Int32
---@param value System.Boolean
---@return nil
---@return System.Int32 # var
function CS.Barotrauma.ModUtils.Threading.SetBool(var, value) end

---@nodiscard
---@param var System.Int32
---@return System.Boolean
---@return System.Int32 # var
function CS.Barotrauma.ModUtils.Threading.CheckIfClearAndSetBool(var) end

---@nodiscard
---@param var System.Int32
---@return System.Boolean
---@return System.Int32 # var
function CS.Barotrauma.ModUtils.Threading.CheckIfSetAndClearBool(var) end

---@class Barotrauma.RunConfig.Dependency: System.Object
---@field SteamWorkshopId System.UInt64
---@field PackageName System.String
---@overload fun(): Barotrauma.RunConfig.Dependency
CS.Barotrauma.RunConfig.Dependency = {}

---@return Barotrauma.RunConfig.Dependency
function CS.Barotrauma.RunConfig.Dependency.__new() end

---@class Barotrauma.LuaCsSteam.WorkshopItemDownload: System.ValueType
---@field Item Steamworks.Ugc.Item
---@field Destination System.String
---@field Callback fun(...: System.Object)
CS.Barotrauma.LuaCsSteam.WorkshopItemDownload = {}

---@class Barotrauma.LuaCsTimer.TimerComparer: System.Object
---@overload fun(): Barotrauma.LuaCsTimer.TimerComparer
CS.Barotrauma.LuaCsTimer.TimerComparer = {}

---@nodiscard
---@param timedAction1 Barotrauma.LuaCsTimer.TimedAction
---@param timedAction2 Barotrauma.LuaCsTimer.TimedAction
---@return System.Int32
function CS.Barotrauma.LuaCsTimer.TimerComparer.Compare(timedAction1, timedAction2) end

---@return Barotrauma.LuaCsTimer.TimerComparer
function CS.Barotrauma.LuaCsTimer.TimerComparer.__new() end

---@class Barotrauma.LuaCsTimer.TimedAction: System.Object
---@field Action fun(...: System.Object)
---@field ExecutionTime System.Double
---@overload fun(action: (fun(...: System.Object)), delayMs: System.Int32): Barotrauma.LuaCsTimer.TimedAction
CS.Barotrauma.LuaCsTimer.TimedAction = {}

---@param action fun(...: System.Object)
---@param delayMs System.Int32
---@return Barotrauma.LuaCsTimer.TimedAction
function CS.Barotrauma.LuaCsTimer.TimedAction.__new(action, delayMs) end

---@enum Barotrauma.ModUtils.IO.IOActionResultState
CS.Barotrauma.ModUtils.IO.IOActionResultState = {
    Success = 0,
    FileNotFound = 1,
    FilePathNull = 2,
    FilePathInvalid = 3,
    DirectoryMissing = 4,
    PathTooLong = 5,
    InvalidOperation = 6,
    IOFailure = 7,
    UnknownError = 8,
}
