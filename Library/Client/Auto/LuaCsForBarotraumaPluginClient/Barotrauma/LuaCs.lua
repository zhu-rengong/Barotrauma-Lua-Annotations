---@meta
--- Auto-generated from LuaCsForBarotraumaPluginClient
--- Namespace: Barotrauma.LuaCs

---@class Barotrauma.LuaCs.GUIUtil: System.Object
CS.Barotrauma.LuaCs.GUIUtil = {}

---@nodiscard
---@overload fun(parent: Barotrauma.GUILayoutGroup, split?: System.Boolean): System.ValueTuple<Barotrauma.GUILayoutGroup, Barotrauma.GUILayoutGroup>
---@param parent Barotrauma.GUIFrame
---@param split? System.Boolean
---@return System.ValueTuple<Barotrauma.GUILayoutGroup, Barotrauma.GUILayoutGroup>
function CS.Barotrauma.LuaCs.GUIUtil.CreateSidebars(parent, split) end

---@nodiscard
---@param parent Barotrauma.GUIFrame
---@return Barotrauma.GUILayoutGroup
function CS.Barotrauma.LuaCs.GUIUtil.CreateCenterLayout(parent) end

---@nodiscard
---@param parent Barotrauma.GUILayoutGroup
---@param adjustRatio Microsoft.Xna.Framework.Vector2
---@return Barotrauma.RectTransform
function CS.Barotrauma.LuaCs.GUIUtil.NewItemRectT(parent, adjustRatio) end

---@param parent Barotrauma.GUILayoutGroup
---@param adjustRatio Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.LuaCs.GUIUtil.Spacer(parent, adjustRatio) end

---@param component Barotrauma.GUIComponent
---@param clearSelfFromParent? System.Boolean
function CS.Barotrauma.LuaCs.GUIUtil.ClearChildElements(component, clearSelfFromParent) end

---@nodiscard
---@param parent Barotrauma.GUILayoutGroup
---@param str Barotrauma.LocalizedString
---@param font Barotrauma.GUIFont
---@param adjustRatio Microsoft.Xna.Framework.Vector2
---@return Barotrauma.GUITextBlock
function CS.Barotrauma.LuaCs.GUIUtil.Label(parent, str, font, adjustRatio) end

---@nodiscard
---@param parent Barotrauma.GUILayoutGroup
---@param range Microsoft.Xna.Framework.Vector2
---@param steps System.Int32
---@param labelFunc fun(arg: System.Single): System.String
---@param currentValue System.Single
---@param setter fun(obj: System.Single)
---@param tooltip Barotrauma.LocalizedString
---@param adjustRatio Microsoft.Xna.Framework.Vector2
---@return System.ValueTuple<Barotrauma.GUIScrollBar, Barotrauma.GUITextBlock>
function CS.Barotrauma.LuaCs.GUIUtil.Slider(parent, range, steps, labelFunc, currentValue, setter, tooltip, adjustRatio) end

---@nodiscard
---@param parent Barotrauma.GUILayoutGroup
---@param label Barotrauma.LocalizedString
---@param tooltip Barotrauma.LocalizedString
---@param currentValue System.Boolean
---@param setter fun(obj: System.Boolean)
---@param adjustRatio Microsoft.Xna.Framework.Vector2
---@return Barotrauma.GUITickBox
function CS.Barotrauma.LuaCs.GUIUtil.Tickbox(parent, label, tooltip, currentValue, setter, adjustRatio) end

---@nodiscard
---@param v System.Single
---@return System.String
function CS.Barotrauma.LuaCs.GUIUtil.Percentage(v) end

---@nodiscard
---@param v System.Single
---@return System.Int32
function CS.Barotrauma.LuaCs.GUIUtil.Round(v) end

---@nodiscard
---@generic T : System.Enum
---@param generic0 userdata
---@param parent Barotrauma.GUILayoutGroup
---@param textFunc fun(arg: T): Barotrauma.LocalizedString
---@param tooltipFunc fun(arg: T): Barotrauma.LocalizedString
---@param currentValue T
---@param setter fun(obj: T)
---@param adjustRatio Microsoft.Xna.Framework.Vector2
---@return Barotrauma.GUIDropDown
function CS.Barotrauma.LuaCs.GUIUtil.DropdownEnum(generic0, parent, textFunc, tooltipFunc, currentValue, setter, adjustRatio) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param parent Barotrauma.GUILayoutGroup
---@param textFunc fun(arg: T): Barotrauma.LocalizedString
---@param tooltipFunc fun(arg: T): Barotrauma.LocalizedString
---@param values System.Collections.Generic.IReadOnlyList<T>
---@param currentValue T
---@param setter fun(obj: T)
---@param adjustRatio Microsoft.Xna.Framework.Vector2
---@param listBoxScale? System.Single
---@return Barotrauma.GUIDropDown
function CS.Barotrauma.LuaCs.GUIUtil.Dropdown(generic0, parent, textFunc, tooltipFunc, values, currentValue, setter, adjustRatio, listBoxScale) end

---@class Barotrauma.LuaCs.ConfigService: System.Object, Barotrauma.LuaCs.IConfigService, Barotrauma.LuaCs.IReusableService, Barotrauma.LuaCs.IService, Barotrauma.LuaCs.ILuaConfigService, Barotrauma.LuaCs.ILuaService
---@field IsDisposed System.Boolean
---@field private _operationLock Barotrauma.LuaCs.AsyncReaderWriterLock
---@field private _settingsByPackageLock Barotrauma.LuaCs.AsyncReaderWriterLock
---@field private _isDisposed System.Int32
---@field private _settingsInstances System.Collections.Concurrent.ConcurrentDictionary<System.ValueTuple<Barotrauma.ContentPackage, System.String>, Barotrauma.LuaCs.Data.ISettingBase>
---@field private _instanceFactory System.Collections.Concurrent.ConcurrentDictionary<System.String, fun(arg: System.ValueTuple<Barotrauma.LuaCs.IConfigService, Barotrauma.LuaCs.Data.IConfigInfo>): Barotrauma.LuaCs.Data.ISettingBase>
---@field private _settingsInstancesByPackage System.Collections.Concurrent.ConcurrentDictionary<Barotrauma.ContentPackage, System.Collections.Concurrent.ConcurrentBag<Barotrauma.LuaCs.Data.ISettingBase>>
---@field private _settingsProfiles System.Collections.Concurrent.ConcurrentDictionary<System.ValueTuple<Barotrauma.ContentPackage, System.String>, Barotrauma.LuaCs.Data.IConfigProfileInfo>
---@field private _storageService Barotrauma.LuaCs.IStorageService
---@field private _logger Barotrauma.LuaCs.ILoggerService
---@field private _eventService Barotrauma.LuaCs.IEventService
---@field private _commandsService Barotrauma.LuaCs.IConsoleCommandsService
---@field private _infoProvider Barotrauma.LuaCs.ILuaCsInfoProvider
---@field private _configInfoParserService Barotrauma.LuaCs.IParserServiceOneToManyAsync<Barotrauma.LuaCs.Data.IConfigResourceInfo, Barotrauma.LuaCs.Data.IConfigInfo>
---@field private _configProfileInfoParserService Barotrauma.LuaCs.IParserServiceOneToManyAsync<Barotrauma.LuaCs.Data.IConfigResourceInfo, Barotrauma.LuaCs.Data.IConfigProfileInfo>
---@field package SaveDataFileName System.String
---@field private ConsoleProtectedSettings System.Collections.Generic.HashSet<System.String>
---@overload fun(logger: Barotrauma.LuaCs.ILoggerService, storageService: Barotrauma.LuaCs.IStorageService, configInfoParserService: Barotrauma.LuaCs.IParserServiceOneToManyAsync<Barotrauma.LuaCs.Data.IConfigResourceInfo, Barotrauma.LuaCs.Data.IConfigInfo>, configProfileInfoParserService: Barotrauma.LuaCs.IParserServiceOneToManyAsync<Barotrauma.LuaCs.Data.IConfigResourceInfo, Barotrauma.LuaCs.Data.IConfigProfileInfo>, eventService: Barotrauma.LuaCs.IEventService, commandsService: Barotrauma.LuaCs.IConsoleCommandsService, infoProvider: Barotrauma.LuaCs.ILuaCsInfoProvider): Barotrauma.LuaCs.ConfigService
CS.Barotrauma.LuaCs.ConfigService = {}

---@nodiscard
---@return System.Collections.Immutable.ImmutableArray<Barotrauma.LuaCs.Data.ISettingBase>
function CS.Barotrauma.LuaCs.ConfigService.GetDisplayableConfigs() end

function CS.Barotrauma.LuaCs.ConfigService.Dispose() end

---@nodiscard
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.ConfigService.Reset() end

---@private
---@nodiscard
---@param package Barotrauma.ContentPackage
---@param internalName System.String
---@return System.Boolean
function CS.Barotrauma.LuaCs.ConfigService.IsConsoleProtected(package, internalName) end

---@private
---@param commandsService Barotrauma.LuaCs.IConsoleCommandsService
function CS.Barotrauma.LuaCs.ConfigService.InjectCommands(commandsService) end

---@nodiscard
---@async
---@param configResources System.Collections.Immutable.ImmutableArray<Barotrauma.LuaCs.Data.IConfigResourceInfo>
---@return System.Threading.Tasks.Task<FluentResults.Result>
function CS.Barotrauma.LuaCs.ConfigService.LoadConfigsAsync(configResources) end

---@nodiscard
---@async
---@param configProfileResources System.Collections.Immutable.ImmutableArray<Barotrauma.LuaCs.Data.IConfigResourceInfo>
---@return System.Threading.Tasks.Task<FluentResults.Result>
function CS.Barotrauma.LuaCs.ConfigService.LoadConfigsProfilesAsync(configProfileResources) end

---@nodiscard
---@param setting Barotrauma.LuaCs.Data.ISettingBase
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.ConfigService.LoadSavedValueForConfig(setting) end

---@nodiscard
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.ConfigService.LoadSavedConfigsValues() end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@param internalName System.String
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.ConfigService.ApplyConfigProfile(package, internalName) end

---@nodiscard
---@param setting Barotrauma.LuaCs.Data.ISettingBase
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.ConfigService.SaveConfigValue(setting) end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.ConfigService.DisposePackageData(package) end

---@nodiscard
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.ConfigService.DisposeAllPackageData() end

---@generic T : Barotrauma.LuaCs.Data.ISettingBase
---@param generic0 userdata
---@param typeIdentifier System.String
---@param settingFactory fun(arg: System.ValueTuple<Barotrauma.LuaCs.IConfigService, Barotrauma.LuaCs.Data.IConfigInfo>): T
function CS.Barotrauma.LuaCs.ConfigService.RegisterSettingTypeInitializer(generic0, typeIdentifier, settingFactory) end

---@private
---@nodiscard
---@generic T : Barotrauma.LuaCs.Data.IBaseResourceInfo
---@param generic0 userdata
---@param resources System.Collections.Immutable.ImmutableArray<T>
---@return System.Collections.Immutable.ImmutableArray<T>
function CS.Barotrauma.LuaCs.ConfigService.SelectCompatible(generic0, resources) end

---@nodiscard
---@generic T : Barotrauma.LuaCs.Data.ISettingBase
---@param generic0 userdata
---@param package Barotrauma.ContentPackage
---@param internalName System.String
---@return System.Boolean
---@return T # instance
function CS.Barotrauma.LuaCs.ConfigService.TryGetConfig(generic0, package, internalName) end

---@param logger Barotrauma.LuaCs.ILoggerService
---@param storageService Barotrauma.LuaCs.IStorageService
---@param configInfoParserService Barotrauma.LuaCs.IParserServiceOneToManyAsync<Barotrauma.LuaCs.Data.IConfigResourceInfo, Barotrauma.LuaCs.Data.IConfigInfo>
---@param configProfileInfoParserService Barotrauma.LuaCs.IParserServiceOneToManyAsync<Barotrauma.LuaCs.Data.IConfigResourceInfo, Barotrauma.LuaCs.Data.IConfigProfileInfo>
---@param eventService Barotrauma.LuaCs.IEventService
---@param commandsService Barotrauma.LuaCs.IConsoleCommandsService
---@param infoProvider Barotrauma.LuaCs.ILuaCsInfoProvider
---@return Barotrauma.LuaCs.ConfigService
function CS.Barotrauma.LuaCs.ConfigService.__new(logger, storageService, configInfoParserService, configProfileInfoParserService, eventService, commandsService, infoProvider) end

---@class Barotrauma.LuaCs.LoggerService: System.Object, Barotrauma.LuaCs.ILoggerService, Barotrauma.LuaCs.IReusableService, Barotrauma.LuaCs.IService, Barotrauma.LuaCs.IClientLoggerService
---@field IsDisposed System.Boolean
---@field private _overlayFrame Barotrauma.GUIFrame
---@field private _textBlock Barotrauma.GUITextBlock
---@field private _showTimer System.Double
---@field private logSubscribers System.Collections.Generic.List<Barotrauma.LuaCs.ILoggerSubscriber>
---@field private logQueue System.Collections.Concurrent.ConcurrentQueue<Barotrauma.LuaCs.PendingLog>
---@field private TargetPrefix System.String
---@overload fun(): Barotrauma.LuaCs.LoggerService
CS.Barotrauma.LuaCs.LoggerService = {}

---@private
---@param message System.String
function CS.Barotrauma.LuaCs.LoggerService.CreateOverlay(message) end

function CS.Barotrauma.LuaCs.LoggerService.AddToGUIUpdateList() end

---@param message System.String
---@param time? System.Single
---@param duration? System.Single
function CS.Barotrauma.LuaCs.LoggerService.ShowErrorOverlay(message, time, duration) end

---@param subscriber Barotrauma.LuaCs.ILoggerSubscriber
function CS.Barotrauma.LuaCs.LoggerService.Subscribe(subscriber) end

---@param subscriber Barotrauma.LuaCs.ILoggerSubscriber
function CS.Barotrauma.LuaCs.LoggerService.Unsubscribe(subscriber) end

function CS.Barotrauma.LuaCs.LoggerService.ProcessLogs() end

---@param message System.String
---@param color? Microsoft.Xna.Framework.Color | nil
---@param messageType? Barotrauma.Networking.ServerLog.MessageType
function CS.Barotrauma.LuaCs.LoggerService.Log(message, color, messageType) end

---@param message System.String
function CS.Barotrauma.LuaCs.LoggerService.LogError(message) end

---@param message System.String
function CS.Barotrauma.LuaCs.LoggerService.LogWarning(message) end

---@param message System.String
---@param serverColor? Microsoft.Xna.Framework.Color | nil
---@param clientColor? Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.LuaCs.LoggerService.LogMessage(message, serverColor, clientColor) end

---@param exception System.Exception
---@param prefix? System.String
function CS.Barotrauma.LuaCs.LoggerService.HandleException(exception, prefix) end

---@param result FluentResults.Result
function CS.Barotrauma.LuaCs.LoggerService.LogResults(result) end

---@param message System.String
---@param color? Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.LuaCs.LoggerService.LogDebug(message, color) end

---@param message System.String
function CS.Barotrauma.LuaCs.LoggerService.LogDebugWarning(message) end

---@param message System.String
function CS.Barotrauma.LuaCs.LoggerService.LogDebugError(message) end

function CS.Barotrauma.LuaCs.LoggerService.Dispose() end

---@nodiscard
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.LoggerService.Reset() end

---@return Barotrauma.LuaCs.LoggerService
function CS.Barotrauma.LuaCs.LoggerService.__new() end

---@class Barotrauma.LuaCs.ModConfigFileParserService: System.Object, Barotrauma.LuaCs.IParserServiceAsync<Barotrauma.LuaCs.Data.ResourceParserInfo, Barotrauma.LuaCs.Data.IStylesResourceInfo>, Barotrauma.LuaCs.IService, Barotrauma.LuaCs.IParserServiceAsync<Barotrauma.LuaCs.Data.ResourceParserInfo, Barotrauma.LuaCs.Data.IAssemblyResourceInfo>, Barotrauma.LuaCs.IParserServiceAsync<Barotrauma.LuaCs.Data.ResourceParserInfo, Barotrauma.LuaCs.Data.ILuaScriptResourceInfo>, Barotrauma.LuaCs.IParserServiceAsync<Barotrauma.LuaCs.Data.ResourceParserInfo, Barotrauma.LuaCs.Data.IConfigResourceInfo>
---@field IsDisposed System.Boolean
---@field private _storageService Barotrauma.LuaCs.IStorageService
---@field private _operationsLock Barotrauma.LuaCs.AsyncReaderWriterLock
---@field private _isDisposed System.Int32
---@overload fun(storageService: Barotrauma.LuaCs.IStorageService): Barotrauma.LuaCs.ModConfigFileParserService
CS.Barotrauma.LuaCs.ModConfigFileParserService = {}

---@private
---@nodiscard
---@async
---@overload fun(src: Barotrauma.LuaCs.Data.ResourceParserInfo): System.Threading.Tasks.Task<FluentResults.Result<Barotrauma.LuaCs.Data.IAssemblyResourceInfo>>
---@overload fun(src: Barotrauma.LuaCs.Data.ResourceParserInfo): System.Threading.Tasks.Task<FluentResults.Result<Barotrauma.LuaCs.Data.IConfigResourceInfo>>
---@overload fun(src: Barotrauma.LuaCs.Data.ResourceParserInfo): System.Threading.Tasks.Task<FluentResults.Result<Barotrauma.LuaCs.Data.ILuaScriptResourceInfo>>
---@param src Barotrauma.LuaCs.Data.ResourceParserInfo
---@return System.Threading.Tasks.Task<FluentResults.Result<Barotrauma.LuaCs.Data.IStylesResourceInfo>>
function CS.Barotrauma.LuaCs.ModConfigFileParserService.TryParseResourceAsync(src) end

---@nodiscard
---@async
---@param sources System.Collections.Generic.IEnumerable<Barotrauma.LuaCs.Data.ResourceParserInfo>
---@return System.Threading.Tasks.Task<System.Collections.Immutable.ImmutableArray<FluentResults.Result<Barotrauma.LuaCs.Data.IStylesResourceInfo>>>
function CS.Barotrauma.LuaCs.ModConfigFileParserService.TryParseResourcesAsync(sources) end

function CS.Barotrauma.LuaCs.ModConfigFileParserService.Dispose() end

---@private
---@nodiscard
---@async
---@overload fun(sources: System.Collections.Generic.IEnumerable<Barotrauma.LuaCs.Data.ResourceParserInfo>): System.Threading.Tasks.Task<System.Collections.Immutable.ImmutableArray<FluentResults.Result<Barotrauma.LuaCs.Data.IConfigResourceInfo>>>
---@overload fun(sources: System.Collections.Generic.IEnumerable<Barotrauma.LuaCs.Data.ResourceParserInfo>): System.Threading.Tasks.Task<System.Collections.Immutable.ImmutableArray<FluentResults.Result<Barotrauma.LuaCs.Data.ILuaScriptResourceInfo>>>
---@param sources System.Collections.Generic.IEnumerable<Barotrauma.LuaCs.Data.ResourceParserInfo>
---@return System.Threading.Tasks.Task<System.Collections.Immutable.ImmutableArray<FluentResults.Result<Barotrauma.LuaCs.Data.IAssemblyResourceInfo>>>
function CS.Barotrauma.LuaCs.ModConfigFileParserService.TryParseResourcesAsync(sources) end

---@private
---@nodiscard
---@param src Barotrauma.LuaCs.Data.ResourceParserInfo
---@param elementName System.String
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.ModConfigFileParserService.CheckThrowNullRefs(src, elementName) end

---@private
---@nodiscard
---@async
---@param srcElement System.Xml.Linq.XElement
---@param srcOwner Barotrauma.ContentPackage
---@param fileExtension System.String
---@return System.Threading.Tasks.Task<FluentResults.Result<System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPath>>>
function CS.Barotrauma.LuaCs.ModConfigFileParserService.UnsafeGetCheckedFiles(srcElement, srcOwner, fileExtension) end

---@private
---@nodiscard
---@param element System.Xml.Linq.XElement
---@return System.ValueTuple<Barotrauma.LuaCs.Data.Platform, Barotrauma.LuaCs.Data.Target>
function CS.Barotrauma.LuaCs.ModConfigFileParserService.GetRuntimeEnvironment(element) end

---@private
---@nodiscard
---@async
---@generic T
---@param generic0 userdata
---@param sources System.Collections.Generic.IEnumerable<Barotrauma.LuaCs.Data.ResourceParserInfo>
---@return System.Threading.Tasks.Task<System.Collections.Immutable.ImmutableArray<FluentResults.Result<T>>>
function CS.Barotrauma.LuaCs.ModConfigFileParserService.TryParseGenericResourcesAsync(generic0, sources) end

---@param storageService Barotrauma.LuaCs.IStorageService
---@return Barotrauma.LuaCs.ModConfigFileParserService
function CS.Barotrauma.LuaCs.ModConfigFileParserService.__new(storageService) end

---@class Barotrauma.LuaCs.NetworkingService: System.Object, Barotrauma.LuaCs.INetworkingService, Barotrauma.LuaCs.IReusableService, Barotrauma.LuaCs.IService, Barotrauma.LuaCs.Compatibility.ILuaCsNetworking, Barotrauma.LuaCs.Compatibility.ILuaCsShim, Barotrauma.LuaCs.IEntityNetworkingService, Barotrauma.LuaCs.Events.IEventServerConnected, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventServerConnected>, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventServerRawNetMessageReceived, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventServerRawNetMessageReceived>, Barotrauma.LuaCs.Events.IEventSettingInstanceLifetime, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventSettingInstanceLifetime>
---@field ClientHeader Barotrauma.Networking.ClientPacketHeader
---@field ServerHeader Barotrauma.Networking.ServerPacketHeader
---@field IsActive System.Boolean
---@field IsSynchronized System.Boolean
---@field IsDisposed System.Boolean
---@field LastClientListUpdateID System.UInt16
---@field private receiveQueue System.Collections.Concurrent.ConcurrentDictionary<System.UInt16, System.Collections.Concurrent.ConcurrentQueue<Barotrauma.Networking.IReadMessage>>
---@field private clientHeader Barotrauma.Networking.ClientPacketHeader | nil
---@field private serverHeader Barotrauma.Networking.ServerPacketHeader | nil
---@field private netVars System.Collections.Concurrent.ConcurrentDictionary<Barotrauma.LuaCs.INetworkSyncVar, Barotrauma.LuaCs.NetworkingService.NetId>
---@field private netReceives System.Collections.Concurrent.ConcurrentDictionary<Barotrauma.LuaCs.NetworkingService.NetId, fun(netMessage: Barotrauma.Networking.IReadMessage)>
---@field private packetToId System.Collections.Concurrent.ConcurrentDictionary<System.UInt16, Barotrauma.LuaCs.NetworkingService.NetId>
---@field private idToPacket System.Collections.Concurrent.ConcurrentDictionary<Barotrauma.LuaCs.NetworkingService.NetId, System.UInt16>
---@field private _eventService Barotrauma.LuaCs.IEventService
---@field private _loggerService Barotrauma.LuaCs.ILoggerService
---@field private _networkIdProvider Barotrauma.LuaCs.INetworkIdProvider
---@field private client System.Net.Http.HttpClient
---@overload fun(eventService: Barotrauma.LuaCs.IEventService, networkIdProvider: Barotrauma.LuaCs.INetworkIdProvider, loggerService: Barotrauma.LuaCs.ILoggerService): Barotrauma.LuaCs.NetworkingService
CS.Barotrauma.LuaCs.NetworkingService = {}

function CS.Barotrauma.LuaCs.NetworkingService.OnServerConnected() end

---@private
function CS.Barotrauma.LuaCs.NetworkingService.ActivateNetVars() end

---@nodiscard
---@param netMessage Barotrauma.Networking.IReadMessage
---@param serverPacketHeader Barotrauma.Networking.ServerPacketHeader
---@return System.Boolean | nil
function CS.Barotrauma.LuaCs.NetworkingService.OnReceivedServerNetMessage(netMessage, serverPacketHeader) end

---@private
function CS.Barotrauma.LuaCs.NetworkingService.SendSyncMessage() end

---@nodiscard
---@overload fun(netId: Barotrauma.LuaCs.NetworkingService.NetId): Barotrauma.Networking.IWriteMessage
---@overload fun(netIdString: System.String): Barotrauma.Networking.IWriteMessage
---@overload fun(netIdGuid: System.Guid): Barotrauma.Networking.IWriteMessage
---@return Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.LuaCs.NetworkingService.Start() end

---@param netMessage Barotrauma.Networking.IWriteMessage
---@param deliveryMethod? Barotrauma.Networking.DeliveryMethod
function CS.Barotrauma.LuaCs.NetworkingService.SendToServer(netMessage, deliveryMethod) end

---@param netMessage Barotrauma.Networking.IWriteMessage
---@param deliveryMethod? Barotrauma.Networking.DeliveryMethod
function CS.Barotrauma.LuaCs.NetworkingService.Send(netMessage, deliveryMethod) end

---@private
---@param netId Barotrauma.LuaCs.NetworkingService.NetId
function CS.Barotrauma.LuaCs.NetworkingService.RequestId(netId) end

---@private
---@param netMessage Barotrauma.Networking.IReadMessage
---@param client? Barotrauma.Networking.Client
function CS.Barotrauma.LuaCs.NetworkingService.HandleNetMessageId(netMessage, client) end

---@private
---@param netMessage Barotrauma.Networking.IReadMessage
function CS.Barotrauma.LuaCs.NetworkingService.ReadIds(netMessage) end

---@overload fun(netIdString: System.String, callback: (fun(netMessage: Barotrauma.Networking.IReadMessage)))
---@overload fun(netIdGuid: System.Guid, callback: (fun(netMessage: Barotrauma.Networking.IReadMessage)))
---@param netIdString System.String
---@param callback fun(...: System.Object)
function CS.Barotrauma.LuaCs.NetworkingService.Receive(netIdString, callback) end

---@package
---@param netId Barotrauma.LuaCs.NetworkingService.NetId
---@param callback fun(netMessage: Barotrauma.Networking.IReadMessage)
function CS.Barotrauma.LuaCs.NetworkingService.Receive(netId, callback) end

---@private
---@param netMessage Barotrauma.Networking.IReadMessage
---@param netId Barotrauma.LuaCs.NetworkingService.NetId
---@param client? Barotrauma.Networking.Client
function CS.Barotrauma.LuaCs.NetworkingService.HandleNetMessage(netMessage, netId, client) end

---@private
---@param netMessage Barotrauma.Networking.IReadMessage
---@param client? Barotrauma.Networking.Client
function CS.Barotrauma.LuaCs.NetworkingService.HandleNetMessageString(netMessage, client) end

---@private
function CS.Barotrauma.LuaCs.NetworkingService.SubscribeToEvents() end

---@nodiscard
---@param var Barotrauma.LuaCs.INetworkSyncVar
---@return System.Guid
function CS.Barotrauma.LuaCs.NetworkingService.GetNetworkIdForInstance(var) end

---@param netVar Barotrauma.LuaCs.INetworkSyncVar
function CS.Barotrauma.LuaCs.NetworkingService.RegisterNetVar(netVar) end

---@param netVar Barotrauma.LuaCs.INetworkSyncVar
function CS.Barotrauma.LuaCs.NetworkingService.DeregisterNetVar(netVar) end

---@overload fun(netVar: Barotrauma.LuaCs.INetworkSyncVar, connection?: Barotrauma.Networking.NetworkConnection)
---@param netVar Barotrauma.LuaCs.INetworkSyncVar
function CS.Barotrauma.LuaCs.NetworkingService.SendNetVar(netVar) end

---@nodiscard
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.NetworkingService.Reset() end

function CS.Barotrauma.LuaCs.NetworkingService.Dispose() end

---@async
---@param url System.String
---@param callback fun(...: System.Object)
---@param data? System.String
---@param method? System.String
---@param contentType? System.String
---@param headers? System.Collections.Generic.Dictionary<System.String, System.String>
---@param savePath? System.String
function CS.Barotrauma.LuaCs.NetworkingService.HttpRequest(url, callback, data, method, contentType, headers, savePath) end

---@param url System.String
---@param callback fun(...: System.Object)
---@param data System.String
---@param contentType? System.String
---@param headers? System.Collections.Generic.Dictionary<System.String, System.String>
---@param savePath? System.String
function CS.Barotrauma.LuaCs.NetworkingService.HttpPost(url, callback, data, contentType, headers, savePath) end

---@param url System.String
---@param callback fun(...: System.Object)
---@param data System.String
---@param contentType? System.String
---@param headers? System.Collections.Generic.Dictionary<System.String, System.String>
---@param savePath? System.String
function CS.Barotrauma.LuaCs.NetworkingService.RequestPostHTTP(url, callback, data, contentType, headers, savePath) end

---@param url System.String
---@param callback fun(...: System.Object)
---@param headers? System.Collections.Generic.Dictionary<System.String, System.String>
---@param savePath? System.String
function CS.Barotrauma.LuaCs.NetworkingService.HttpGet(url, callback, headers, savePath) end

---@param url System.String
---@param callback fun(...: System.Object)
---@param headers? System.Collections.Generic.Dictionary<System.String, System.String>
---@param savePath? System.String
function CS.Barotrauma.LuaCs.NetworkingService.RequestGetHTTP(url, callback, headers, savePath) end

---@param entity Barotrauma.Networking.INetSerializable
---@param extraData Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.LuaCs.NetworkingService.CreateEntityEvent(entity, extraData) end

---@generic T : Barotrauma.LuaCs.Data.ISettingBase
---@param generic0 userdata
---@param configInstance T
function CS.Barotrauma.LuaCs.NetworkingService.OnSettingInstanceCreated(generic0, configInstance) end

---@generic T : Barotrauma.LuaCs.Data.ISettingBase
---@param generic0 userdata
---@param configInstance T
function CS.Barotrauma.LuaCs.NetworkingService.OnSettingInstanceDisposed(generic0, configInstance) end

---@param eventService Barotrauma.LuaCs.IEventService
---@param networkIdProvider Barotrauma.LuaCs.INetworkIdProvider
---@param loggerService Barotrauma.LuaCs.ILoggerService
---@return Barotrauma.LuaCs.NetworkingService
function CS.Barotrauma.LuaCs.NetworkingService.__new(eventService, networkIdProvider, loggerService) end

---@class Barotrauma.LuaCs.UIStylesCollection: Barotrauma.HashlessFile, Barotrauma.LuaCs.IUIStylesCollection, Barotrauma.LuaCs.IService
---@field Path Barotrauma.ContentPath
---@field IsDisposed System.Boolean
---@field private _fonts System.Collections.Concurrent.ConcurrentDictionary<System.String, Barotrauma.GUIFont>
---@field private _sprites System.Collections.Concurrent.ConcurrentDictionary<System.String, Barotrauma.GUISprite>
---@field private _spriteSheets System.Collections.Concurrent.ConcurrentDictionary<System.String, Barotrauma.GUISpriteSheet>
---@field private _cursors System.Collections.Concurrent.ConcurrentDictionary<System.String, Barotrauma.GUICursor>
---@field private _colors System.Collections.Concurrent.ConcurrentDictionary<System.String, Barotrauma.GUIColor>
---@field private _fakeFile Barotrauma.UIStyleFile
---@field private _storageService Barotrauma.LuaCs.IStorageService
---@field private _lock Barotrauma.LuaCs.AsyncReaderWriterLock
---@field private _isDisposed System.Int32
---@overload fun(path: Barotrauma.ContentPath, storageService: Barotrauma.LuaCs.IStorageService): Barotrauma.LuaCs.UIStylesCollection
CS.Barotrauma.LuaCs.UIStylesCollection = {}

---@nodiscard
---@param name System.String
---@return FluentResults.Result<Barotrauma.GUIFont>
function CS.Barotrauma.LuaCs.UIStylesCollection.GetFont(name) end

---@nodiscard
---@param name System.String
---@return FluentResults.Result<Barotrauma.GUISprite>
function CS.Barotrauma.LuaCs.UIStylesCollection.GetSprite(name) end

---@nodiscard
---@param name System.String
---@return FluentResults.Result<Barotrauma.GUISpriteSheet>
function CS.Barotrauma.LuaCs.UIStylesCollection.GetSpriteSheet(name) end

---@nodiscard
---@param name System.String
---@return FluentResults.Result<Barotrauma.GUICursor>
function CS.Barotrauma.LuaCs.UIStylesCollection.GetCursor(name) end

---@nodiscard
---@param name System.String
---@return FluentResults.Result<Barotrauma.GUIColor>
function CS.Barotrauma.LuaCs.UIStylesCollection.GetColor(name) end

function CS.Barotrauma.LuaCs.UIStylesCollection.LoadFile() end

function CS.Barotrauma.LuaCs.UIStylesCollection.UnloadFile() end

function CS.Barotrauma.LuaCs.UIStylesCollection.Sort() end

function CS.Barotrauma.LuaCs.UIStylesCollection.Dispose() end

---@param path Barotrauma.ContentPath
---@param storageService Barotrauma.LuaCs.IStorageService
---@return Barotrauma.LuaCs.UIStylesCollection
function CS.Barotrauma.LuaCs.UIStylesCollection.__new(path, storageService) end

---@class Barotrauma.LuaCs.UIStylesService: System.Object, Barotrauma.LuaCs.IUIStylesService, Barotrauma.LuaCs.IReusableService, Barotrauma.LuaCs.IService
---@field IsDisposed System.Boolean
---@field private _isDisposed System.Int32
---@field private _lock Barotrauma.LuaCs.AsyncReaderWriterLock
---@field private _storageService Barotrauma.LuaCs.IStorageService
---@field private _stylesCollectionFactory Barotrauma.LuaCs.IUIStylesCollection.IFactory
---@field private _stylesCollections System.Collections.Concurrent.ConcurrentDictionary<System.ValueTuple<Barotrauma.ContentPackage, System.String>, System.Collections.Immutable.ImmutableArray<Barotrauma.LuaCs.IUIStylesCollection>>
---@overload fun(stylesCollectionFactory: Barotrauma.LuaCs.IUIStylesCollection.IFactory, storageService: Barotrauma.LuaCs.IStorageService): Barotrauma.LuaCs.UIStylesService
CS.Barotrauma.LuaCs.UIStylesService = {}

function CS.Barotrauma.LuaCs.UIStylesService.Dispose() end

---@nodiscard
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.UIStylesService.Reset() end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@param internalName System.String
---@param assetName System.String
---@return FluentResults.Result<Barotrauma.GUIColor>
function CS.Barotrauma.LuaCs.UIStylesService.GetColor(package, internalName, assetName) end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@param internalName System.String
---@param assetName System.String
---@return FluentResults.Result<Barotrauma.GUICursor>
function CS.Barotrauma.LuaCs.UIStylesService.GetCursor(package, internalName, assetName) end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@param internalName System.String
---@param assetName System.String
---@return FluentResults.Result<Barotrauma.GUIFont>
function CS.Barotrauma.LuaCs.UIStylesService.GetFont(package, internalName, assetName) end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@param internalName System.String
---@param assetName System.String
---@return FluentResults.Result<Barotrauma.GUISprite>
function CS.Barotrauma.LuaCs.UIStylesService.GetSprite(package, internalName, assetName) end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@param internalName System.String
---@param assetName System.String
---@return FluentResults.Result<Barotrauma.GUISpriteSheet>
function CS.Barotrauma.LuaCs.UIStylesService.GetSpriteSheet(package, internalName, assetName) end

---@nodiscard
---@param resources System.Collections.Immutable.ImmutableArray<Barotrauma.LuaCs.Data.IStylesResourceInfo>
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.UIStylesService.LoadAssets(resources) end

---@nodiscard
---@param packages System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPackage>
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.UIStylesService.UnloadPackages(packages) end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.UIStylesService.UnloadPackage(package) end

---@nodiscard
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.UIStylesService.UnloadAllPackages() end

---@param stylesCollectionFactory Barotrauma.LuaCs.IUIStylesCollection.IFactory
---@param storageService Barotrauma.LuaCs.IStorageService
---@return Barotrauma.LuaCs.UIStylesService
function CS.Barotrauma.LuaCs.UIStylesService.__new(stylesCollectionFactory, storageService) end

---@class Barotrauma.LuaCs.IClientLoggerService: Barotrauma.LuaCs.IReusableService, Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.IClientLoggerService = {}

function CS.Barotrauma.LuaCs.IClientLoggerService.AddToGUIUpdateList() end

---@param message System.String
---@param time? System.Single
---@param duration? System.Single
function CS.Barotrauma.LuaCs.IClientLoggerService.ShowErrorOverlay(message, time, duration) end

---@class Barotrauma.LuaCs.IConfigService: Barotrauma.LuaCs.IReusableService, Barotrauma.LuaCs.IService, Barotrauma.LuaCs.ILuaConfigService, Barotrauma.LuaCs.ILuaService
CS.Barotrauma.LuaCs.IConfigService = {}

---@nodiscard
---@return System.Collections.Immutable.ImmutableArray<Barotrauma.LuaCs.Data.ISettingBase>
function CS.Barotrauma.LuaCs.IConfigService.GetDisplayableConfigs() end

---@nodiscard
---@async
---@param configResources System.Collections.Immutable.ImmutableArray<Barotrauma.LuaCs.Data.IConfigResourceInfo>
---@return System.Threading.Tasks.Task<FluentResults.Result>
function CS.Barotrauma.LuaCs.IConfigService.LoadConfigsAsync(configResources) end

---@nodiscard
---@async
---@param configProfileResources System.Collections.Immutable.ImmutableArray<Barotrauma.LuaCs.Data.IConfigResourceInfo>
---@return System.Threading.Tasks.Task<FluentResults.Result>
function CS.Barotrauma.LuaCs.IConfigService.LoadConfigsProfilesAsync(configProfileResources) end

---@nodiscard
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.IConfigService.LoadSavedConfigsValues() end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@param internalName System.String
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.IConfigService.ApplyConfigProfile(package, internalName) end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.IConfigService.DisposePackageData(package) end

---@nodiscard
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.IConfigService.DisposeAllPackageData() end

---@generic T : Barotrauma.LuaCs.Data.ISettingBase
---@param generic0 userdata
---@param typeIdentifier System.String
---@param settingFactory fun(arg: System.ValueTuple<Barotrauma.LuaCs.IConfigService, Barotrauma.LuaCs.Data.IConfigInfo>): T
function CS.Barotrauma.LuaCs.IConfigService.RegisterSettingTypeInitializer(generic0, typeIdentifier, settingFactory) end

---@class Barotrauma.LuaCs.ISettingsMenuSystem: Barotrauma.LuaCs.ISystem, Barotrauma.LuaCs.IReusableService, Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.ISettingsMenuSystem = {}

function CS.Barotrauma.LuaCs.ISettingsMenuSystem.RefreshOpenSettingsMenu() end

---@class Barotrauma.LuaCs.IUIStylesCollection: Barotrauma.LuaCs.IService
---@field Path Barotrauma.ContentPath
CS.Barotrauma.LuaCs.IUIStylesCollection = {}

---@nodiscard
---@param name System.String
---@return FluentResults.Result<Barotrauma.GUIFont>
function CS.Barotrauma.LuaCs.IUIStylesCollection.GetFont(name) end

---@nodiscard
---@param name System.String
---@return FluentResults.Result<Barotrauma.GUISprite>
function CS.Barotrauma.LuaCs.IUIStylesCollection.GetSprite(name) end

---@nodiscard
---@param name System.String
---@return FluentResults.Result<Barotrauma.GUISpriteSheet>
function CS.Barotrauma.LuaCs.IUIStylesCollection.GetSpriteSheet(name) end

---@nodiscard
---@param name System.String
---@return FluentResults.Result<Barotrauma.GUICursor>
function CS.Barotrauma.LuaCs.IUIStylesCollection.GetCursor(name) end

---@nodiscard
---@param name System.String
---@return FluentResults.Result<Barotrauma.GUIColor>
function CS.Barotrauma.LuaCs.IUIStylesCollection.GetColor(name) end

---@package
function CS.Barotrauma.LuaCs.IUIStylesCollection.LoadFile() end

---@package
function CS.Barotrauma.LuaCs.IUIStylesCollection.UnloadFile() end

---@package
function CS.Barotrauma.LuaCs.IUIStylesCollection.Sort() end

---@class Barotrauma.LuaCs.IUIStylesService: Barotrauma.LuaCs.IReusableService, Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.IUIStylesService = {}

---@nodiscard
---@param package Barotrauma.ContentPackage
---@param internalName System.String
---@param assetName System.String
---@return FluentResults.Result<Barotrauma.GUIColor>
function CS.Barotrauma.LuaCs.IUIStylesService.GetColor(package, internalName, assetName) end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@param internalName System.String
---@param assetName System.String
---@return FluentResults.Result<Barotrauma.GUICursor>
function CS.Barotrauma.LuaCs.IUIStylesService.GetCursor(package, internalName, assetName) end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@param internalName System.String
---@param assetName System.String
---@return FluentResults.Result<Barotrauma.GUIFont>
function CS.Barotrauma.LuaCs.IUIStylesService.GetFont(package, internalName, assetName) end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@param internalName System.String
---@param assetName System.String
---@return FluentResults.Result<Barotrauma.GUISprite>
function CS.Barotrauma.LuaCs.IUIStylesService.GetSprite(package, internalName, assetName) end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@param internalName System.String
---@param assetName System.String
---@return FluentResults.Result<Barotrauma.GUISpriteSheet>
function CS.Barotrauma.LuaCs.IUIStylesService.GetSpriteSheet(package, internalName, assetName) end

---@nodiscard
---@param resources System.Collections.Immutable.ImmutableArray<Barotrauma.LuaCs.Data.IStylesResourceInfo>
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.IUIStylesService.LoadAssets(resources) end

---@nodiscard
---@param packages System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPackage>
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.IUIStylesService.UnloadPackages(packages) end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.IUIStylesService.UnloadPackage(package) end

---@nodiscard
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.IUIStylesService.UnloadAllPackages() end

---@class Barotrauma.LuaCs.LuaCsPackageSettings: System.Object
---@field Identifier Barotrauma.Identifier
---@field SyncMode Barotrauma.Plugins.SettingSyncMode
---@field IsAllowedToSet fun(setting: Barotrauma.Plugins.ISetting, client: Barotrauma.Networking.Client): System.Boolean
---@field HasPendingChanges System.Boolean
---@field IsDirty System.Boolean
---@field ShowInUI System.Boolean
---@field private _configs System.Collections.Immutable.ImmutableArray<Barotrauma.LuaCs.Data.ISettingBase>
---@field private _configService Barotrauma.LuaCs.IConfigService
---@field private _pendingValues System.Collections.Generic.Dictionary<Barotrauma.LuaCs.Data.ISettingBase, System.String>
---@field private _content Barotrauma.GUIFrame
---@overload fun(package: Barotrauma.ContentPackage, configs: System.Collections.Generic.IEnumerable<Barotrauma.LuaCs.Data.ISettingBase>, configService: Barotrauma.LuaCs.IConfigService): Barotrauma.LuaCs.LuaCsPackageSettings
CS.Barotrauma.LuaCs.LuaCsPackageSettings = {}

function CS.Barotrauma.LuaCs.LuaCsPackageSettings.ResetToDefault() end

function CS.Barotrauma.LuaCs.LuaCsPackageSettings.Apply() end

function CS.Barotrauma.LuaCs.LuaCsPackageSettings.Revert() end

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.LuaCs.LuaCsPackageSettings.ShouldSave() end

---@param element System.Xml.Linq.XElement
function CS.Barotrauma.LuaCs.LuaCsPackageSettings.Load(element) end

---@param element System.Xml.Linq.XElement
function CS.Barotrauma.LuaCs.LuaCsPackageSettings.Save(element) end

---@param writeMessage Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.LuaCs.LuaCsPackageSettings.WriteMessage(writeMessage) end

---@param readMessage Barotrauma.Networking.IReadMessage
function CS.Barotrauma.LuaCs.LuaCsPackageSettings.ReadMessage(readMessage) end

---@param content Barotrauma.GUIFrame
function CS.Barotrauma.LuaCs.LuaCsPackageSettings.AddUI(content) end

---@private
---@param config Barotrauma.LuaCs.Data.ISettingBase
---@param value System.String
function CS.Barotrauma.LuaCs.LuaCsPackageSettings.SetAndSave(config, value) end

---@private
---@nodiscard
---@param config Barotrauma.LuaCs.Data.ISettingBase
---@return System.String
function CS.Barotrauma.LuaCs.LuaCsPackageSettings.GetName(config) end

---@private
---@nodiscard
---@param config Barotrauma.LuaCs.Data.ISettingBase
---@return System.String
function CS.Barotrauma.LuaCs.LuaCsPackageSettings.GetCategory(config) end

---@private
---@nodiscard
---@param token System.String
---@param fallback System.String
---@return System.String
function CS.Barotrauma.LuaCs.LuaCsPackageSettings.Localize(token, fallback) end

---@param package Barotrauma.ContentPackage
---@param configs System.Collections.Generic.IEnumerable<Barotrauma.LuaCs.Data.ISettingBase>
---@param configService Barotrauma.LuaCs.IConfigService
---@return Barotrauma.LuaCs.LuaCsPackageSettings
function CS.Barotrauma.LuaCs.LuaCsPackageSettings.__new(package, configs, configService) end

---@class Barotrauma.LuaCs.SettingsMenuSystem: System.Object, Barotrauma.LuaCs.ISettingsMenuSystem, Barotrauma.LuaCs.ISystem, Barotrauma.LuaCs.IReusableService, Barotrauma.LuaCs.IService
---@field IsDisposed System.Boolean
---@field private _harmony HarmonyLib.Harmony
---@field private _configService Barotrauma.LuaCs.IConfigService
---@field private _loggerService Barotrauma.LuaCs.ILoggerService
---@field private _services System.Collections.Generic.List<Barotrauma.Plugins.SettingsService>
---@field private _lastShouldNotifySettings System.Boolean
---@field private _isDisposed System.Int32
---@field private SystemInstance Barotrauma.LuaCs.SettingsMenuSystem
---@overload fun(configService: Barotrauma.LuaCs.IConfigService, loggerService: Barotrauma.LuaCs.ILoggerService): Barotrauma.LuaCs.SettingsMenuSystem
CS.Barotrauma.LuaCs.SettingsMenuSystem = {}

---@private
---@param shouldNotifySettings System.Boolean
function CS.Barotrauma.LuaCs.SettingsMenuSystem.SettingsMenu_RecreateModSettingsTab_Pre(shouldNotifySettings) end

function CS.Barotrauma.LuaCs.SettingsMenuSystem.RefreshOpenSettingsMenu() end

---@private
---@nodiscard
---@param __instance Barotrauma.Plugins.SettingsService
---@return System.Boolean
function CS.Barotrauma.LuaCs.SettingsMenuSystem.SettingsService_Load_Pre(__instance) end

---@private
---@nodiscard
---@param __instance Barotrauma.Plugins.SettingsService
---@return System.Boolean
function CS.Barotrauma.LuaCs.SettingsMenuSystem.SettingsService_Save_Pre(__instance) end

---@private
---@nodiscard
---@param service Barotrauma.Plugins.SettingsService
---@return System.Boolean
function CS.Barotrauma.LuaCs.SettingsMenuSystem.IsOwnService(service) end

---@private
function CS.Barotrauma.LuaCs.SettingsMenuSystem.SyncServices() end

---@private
function CS.Barotrauma.LuaCs.SettingsMenuSystem.RemoveServices() end

function CS.Barotrauma.LuaCs.SettingsMenuSystem.Dispose() end

---@nodiscard
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.SettingsMenuSystem.Reset() end

---@param configService Barotrauma.LuaCs.IConfigService
---@param loggerService Barotrauma.LuaCs.ILoggerService
---@return Barotrauma.LuaCs.SettingsMenuSystem
function CS.Barotrauma.LuaCs.SettingsMenuSystem.__new(configService, loggerService) end

---@class Barotrauma.LuaCs.Plugin: System.Object
---@field StatusEffectService Barotrauma.Plugins.IStatusEffectService
---@field DebugConsole Barotrauma.Plugins.IDebugConsole
---@field package OwnAssembly System.Reflection.Assembly
---@field private _statusEffectService Barotrauma.Plugins.IStatusEffectService
---@field private _debugConsole Barotrauma.Plugins.IDebugConsole
---@field private _initialized System.Boolean
---@field private _ownAssembly System.Reflection.Assembly
---@field private _ownData Barotrauma.PluginData
---@field private _ownMetadata Barotrauma.Plugins.PluginMetadata
---@field private _ownTransientServices System.Collections.Generic.List<Barotrauma.Plugins.ITransientService>
---@overload fun(): Barotrauma.LuaCs.Plugin
CS.Barotrauma.LuaCs.Plugin = {}

function CS.Barotrauma.LuaCs.Plugin.Init() end

---@private
---@param ownAssembly System.Reflection.Assembly
function CS.Barotrauma.LuaCs.Plugin.InstallAssemblyBridge(ownAssembly) end

---@private
---@param assembly System.Reflection.Assembly
---@param __result Barotrauma.Option<Barotrauma.Plugins.PluginMetadata>
---@return nil
---@return Barotrauma.Option<Barotrauma.Plugins.PluginMetadata> # __result
function CS.Barotrauma.LuaCs.Plugin.TryFindMetadataPostfix(assembly, __result) end

---@private
---@param assembly System.Reflection.Assembly
---@param __result Barotrauma.PluginData
---@return nil
---@return Barotrauma.PluginData # __result
function CS.Barotrauma.LuaCs.Plugin.TryFindPluginDataPostfix(assembly, __result) end

---@private
---@nodiscard
---@param assembly System.Reflection.Assembly
---@param service Barotrauma.Plugins.ITransientService
---@return System.Boolean
function CS.Barotrauma.LuaCs.Plugin.AddTransientServicePrefix(assembly, service) end

---@private
function CS.Barotrauma.LuaCs.Plugin.ReconstructPluginDataListPostfix() end

function CS.Barotrauma.LuaCs.Plugin.InitProjectSpecific() end

function CS.Barotrauma.LuaCs.Plugin.Dispose() end

function CS.Barotrauma.LuaCs.Plugin.OnContentLoaded() end

---@return Barotrauma.LuaCs.Plugin
function CS.Barotrauma.LuaCs.Plugin.__new() end

---@class Barotrauma.LuaCs.AsyncReaderWriterLock: System.Object
---@field private _readSemaphore System.Threading.SemaphoreSlim
---@field private _writeSemaphore System.Threading.SemaphoreSlim
---@field private _readerCount System.Int32
---@overload fun(): Barotrauma.LuaCs.AsyncReaderWriterLock
CS.Barotrauma.LuaCs.AsyncReaderWriterLock = {}

---@nodiscard
---@async
---@param token? System.Threading.CancellationToken
---@return System.Threading.Tasks.Task<System.IDisposable>
function CS.Barotrauma.LuaCs.AsyncReaderWriterLock.AcquireWriterLock(token) end

---@private
function CS.Barotrauma.LuaCs.AsyncReaderWriterLock.ReleaseWriterLock() end

---@nodiscard
---@async
---@param token? System.Threading.CancellationToken
---@return System.Threading.Tasks.Task<System.IDisposable>
function CS.Barotrauma.LuaCs.AsyncReaderWriterLock.AcquireReaderLock(token) end

---@private
function CS.Barotrauma.LuaCs.AsyncReaderWriterLock.ReleaseReaderLock() end

function CS.Barotrauma.LuaCs.AsyncReaderWriterLock.Dispose() end

---@return Barotrauma.LuaCs.AsyncReaderWriterLock
function CS.Barotrauma.LuaCs.AsyncReaderWriterLock.__new() end

---@class Barotrauma.LuaCs.SigilExtensions: System.Object
CS.Barotrauma.LuaCs.SigilExtensions = {}

---@param il Sigil.NonGeneric.Emit
---@param type System.Type
function CS.Barotrauma.LuaCs.SigilExtensions.LoadType(il, type) end

---@param il Sigil.NonGeneric.Emit
---@param type System.Type
function CS.Barotrauma.LuaCs.SigilExtensions.ToObject(il, type) end

---@overload fun(il: Sigil.NonGeneric.Emit, type: System.Type): nil, System.Type
---@param il Sigil.NonGeneric.Emit
---@param type System.Type
function CS.Barotrauma.LuaCs.SigilExtensions.DerefIfByRef(il, type) end

---@private
---@nodiscard
---@param baseType System.Type
---@param targetType System.Type
---@return System.Reflection.MethodInfo
function CS.Barotrauma.LuaCs.SigilExtensions.GetImplicitOperatorMethod(baseType, targetType) end

---@param il Sigil.NonGeneric.Emit
---@param value Sigil.Local
---@param targetType System.Type
function CS.Barotrauma.LuaCs.SigilExtensions.LoadLocalAndCast(il, value, targetType) end

---@param il Sigil.NonGeneric.Emit
---@param format System.String
---@param ... Sigil.Local
function CS.Barotrauma.LuaCs.SigilExtensions.FormatString(il, format, ...) end

---@overload fun(il: Sigil.NonGeneric.Emit, message: System.String)
---@param il Sigil.NonGeneric.Emit
function CS.Barotrauma.LuaCs.SigilExtensions.NewMessage(il) end

---@param il Sigil.NonGeneric.Emit
---@param action fun(obj: Sigil.NonGeneric.Emit)
function CS.Barotrauma.LuaCs.SigilExtensions.If(il, action) end

---@param il Sigil.NonGeneric.Emit
---@param action fun(obj: Sigil.NonGeneric.Emit)
function CS.Barotrauma.LuaCs.SigilExtensions.IfNot(il, action) end

---@param il Sigil.NonGeneric.Emit
---@param __if__? fun(obj: Sigil.NonGeneric.Emit)
---@param __else__? fun(obj: Sigil.NonGeneric.Emit)
function CS.Barotrauma.LuaCs.SigilExtensions.Branch(il, __if__, __else__) end

---@generic T
---@param generic0 userdata
---@param il Sigil.NonGeneric.Emit
---@param enumerable Sigil.Local
---@param action fun(arg1: Sigil.NonGeneric.Emit, arg2: Sigil.Local, arg3: Sigil.Label)
function CS.Barotrauma.LuaCs.SigilExtensions.ForEachEnumerable(generic0, il, enumerable, action) end

---@generic T
---@param generic0 userdata
---@param il Sigil.NonGeneric.Emit
---@param enumerator Sigil.Local
---@param action fun(arg1: Sigil.NonGeneric.Emit, arg2: Sigil.Local, arg3: Sigil.Label)
function CS.Barotrauma.LuaCs.SigilExtensions.ForEachEnumerator(generic0, il, enumerator, action) end

---@class Barotrauma.LuaCs.StateMachine<T>: System.Object
---@field CurrentState T
---@field private _states System.Collections.Concurrent.ConcurrentDictionary<T, Barotrauma.LuaCs.State<T>>
---@field private _currentState Barotrauma.LuaCs.State<T>
---@field private _errorOnSameStateSelected System.Boolean
---@field private _operationsLock Barotrauma.LuaCs.AsyncReaderWriterLock
---@overload fun(generic0: userdata, errorOnSameState: System.Boolean, defaultState: T, onEnter: (fun(obj: Barotrauma.LuaCs.State<T>)), onExit: (fun(obj: Barotrauma.LuaCs.State<T>))): Barotrauma.LuaCs.StateMachine<T>
CS.Barotrauma.LuaCs.StateMachine = {}

---@nodiscard
---@generic T : System.Enum
---@param stateId T
---@param onEnter fun(obj: Barotrauma.LuaCs.State<T>)
---@param onExit fun(obj: Barotrauma.LuaCs.State<T>)
---@return Barotrauma.LuaCs.StateMachine<T>
function CS.Barotrauma.LuaCs.StateMachine.AddState(stateId, onEnter, onExit) end

---@nodiscard
---@generic T : System.Enum
---@param stateId T
---@return Barotrauma.LuaCs.StateMachine<T>
function CS.Barotrauma.LuaCs.StateMachine.RemoveState(stateId) end

---@nodiscard
---@generic T : System.Enum
---@param oldStateId T
---@param newStateId T
---@param onEnter fun(obj: Barotrauma.LuaCs.State<T>)
---@param onExit fun(obj: Barotrauma.LuaCs.State<T>)
---@return Barotrauma.LuaCs.StateMachine<T>
function CS.Barotrauma.LuaCs.StateMachine.AddOrReplaceState(oldStateId, newStateId, onEnter, onExit) end

---@nodiscard
---@generic T : System.Enum
---@param stateId T
---@return Barotrauma.LuaCs.StateMachine<T>
function CS.Barotrauma.LuaCs.StateMachine.GotoState(stateId) end

---@generic T : System.Enum
---@param generic0 userdata
---@param errorOnSameState System.Boolean
---@param defaultState T
---@param onEnter fun(obj: Barotrauma.LuaCs.State<T>)
---@param onExit fun(obj: Barotrauma.LuaCs.State<T>)
---@return Barotrauma.LuaCs.StateMachine<T>
function CS.Barotrauma.LuaCs.StateMachine.__new(generic0, errorOnSameState, defaultState, onEnter, onExit) end

---@class Barotrauma.LuaCs.State<T>: System.Object
---@field StateId T
---@field private _onEnter fun(obj: Barotrauma.LuaCs.State<T>)
---@field private _onExit fun(obj: Barotrauma.LuaCs.State<T>)
---@overload fun(generic0: userdata, stateId: T, onEnterState: (fun(obj: Barotrauma.LuaCs.State<T>)), onExitState: (fun(obj: Barotrauma.LuaCs.State<T>))): Barotrauma.LuaCs.State<T>
CS.Barotrauma.LuaCs.State = {}

---@generic T : System.Enum
function CS.Barotrauma.LuaCs.State.OnEnter() end

---@generic T : System.Enum
function CS.Barotrauma.LuaCs.State.OnExit() end

---@generic T : System.Enum
---@param generic0 userdata
---@param stateId T
---@param onEnterState fun(obj: Barotrauma.LuaCs.State<T>)
---@param onExitState fun(obj: Barotrauma.LuaCs.State<T>)
---@return Barotrauma.LuaCs.State<T>
function CS.Barotrauma.LuaCs.State.__new(generic0, stateId, onEnterState, onExitState) end

---@class Barotrauma.LuaCs.INetCallback
---@field CallbackId System.UInt16
CS.Barotrauma.LuaCs.INetCallback = {}

---@class Barotrauma.LuaCs.INetworkIdProvider: Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.INetworkIdProvider = {}

---@nodiscard
---@overload fun(instance: Barotrauma.LuaCs.Data.IDataInfo, attachedItemComponent: Barotrauma.Items.Components.ItemComponent): System.Guid
---@param instance Barotrauma.LuaCs.Data.IDataInfo
---@return System.Guid
function CS.Barotrauma.LuaCs.INetworkIdProvider.GetNetworkIdForInstance(instance) end

---@nodiscard
---@generic TEntity : Barotrauma.Entity
---@param generic0 userdata
---@param instance Barotrauma.LuaCs.Data.IDataInfo
---@param attachedEntity TEntity
---@return System.Guid
function CS.Barotrauma.LuaCs.INetworkIdProvider.GetNetworkIdForInstance(generic0, instance, attachedEntity) end

---@class Barotrauma.LuaCs.INetworkSyncVar: Barotrauma.LuaCs.Data.IDataInfo
---@field InstanceId System.Guid
---@field SyncType Barotrauma.LuaCs.NetSync
---@field WritePermissions Barotrauma.Networking.ClientPermissions
CS.Barotrauma.LuaCs.INetworkSyncVar = {}

---@param networkingService Barotrauma.LuaCs.IEntityNetworkingService
function CS.Barotrauma.LuaCs.INetworkSyncVar.SetNetworkOwner(networkingService) end

---@param message Barotrauma.Networking.IReadMessage
function CS.Barotrauma.LuaCs.INetworkSyncVar.ReadNetMessage(message) end

---@param message Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.LuaCs.INetworkSyncVar.WriteNetMessage(message) end

---@enum Barotrauma.LuaCs.NetSync
CS.Barotrauma.LuaCs.NetSync = {
    None = 0,
    TwoWay = 1,
    ServerAuthority = 2,
    ClientOneWay = 3,
}

---@class Barotrauma.LuaCs.NetworkingIdProvider: System.Object, Barotrauma.LuaCs.INetworkIdProvider, Barotrauma.LuaCs.IService
---@field IsDisposed System.Boolean
---@overload fun(): Barotrauma.LuaCs.NetworkingIdProvider
CS.Barotrauma.LuaCs.NetworkingIdProvider = {}

function CS.Barotrauma.LuaCs.NetworkingIdProvider.Dispose() end

---@private
---@nodiscard
---@param id System.String
---@return System.Guid
function CS.Barotrauma.LuaCs.NetworkingIdProvider.GetNetworkIdFromStringMd5(id) end

---@nodiscard
---@overload fun(instance: Barotrauma.LuaCs.Data.IDataInfo, attachedItemComponent: Barotrauma.Items.Components.ItemComponent): System.Guid
---@param instance Barotrauma.LuaCs.Data.IDataInfo
---@return System.Guid
function CS.Barotrauma.LuaCs.NetworkingIdProvider.GetNetworkIdForInstance(instance) end

---@nodiscard
---@generic TEntity : Barotrauma.Entity
---@param generic0 userdata
---@param instance Barotrauma.LuaCs.Data.IDataInfo
---@param attachedEntity TEntity
---@return System.Guid
function CS.Barotrauma.LuaCs.NetworkingIdProvider.GetNetworkIdForInstance(generic0, instance, attachedEntity) end

---@return Barotrauma.LuaCs.NetworkingIdProvider
function CS.Barotrauma.LuaCs.NetworkingIdProvider.__new() end

---@class Barotrauma.LuaCs.AssemblyLoader: System.Runtime.Loader.AssemblyLoadContext, Barotrauma.LuaCs.IAssemblyLoaderService, Barotrauma.LuaCs.IService
---@field Id System.Guid
---@field OwnerPackage Barotrauma.ContentPackage
---@field IsReferenceOnlyMode System.Boolean
---@field IsDisposed System.Boolean
---@field private AreOperationRunning System.Boolean
---@field AssemblyReferences System.Collections.Generic.IEnumerable<Microsoft.CodeAnalysis.MetadataReference>
---@field private _isDisposed System.Int32
---@field private _operationsRunning System.Int32
---@field private _onUnload fun(obj: Barotrauma.LuaCs.IAssemblyLoaderService)
---@field private _onResolvingManaged fun(arg1: Barotrauma.LuaCs.IAssemblyLoaderService, arg2: System.Reflection.AssemblyName): System.Reflection.Assembly
---@field private _onResolvingUnmanagedDll fun(arg1: System.Reflection.Assembly, arg2: System.String): System.IntPtr
---@field private _dependencyResolvers System.Collections.Concurrent.ConcurrentDictionary<System.String, System.Runtime.Loader.AssemblyDependencyResolver>
---@field private _loadedAssemblyData System.Collections.Concurrent.ConcurrentDictionary<Barotrauma.LuaCs.AssemblyLoader.AssemblyOrStringKey, Barotrauma.LuaCs.AssemblyLoader.AssemblyData>
---@field private _isResolving System.Threading.ThreadLocal<System.Boolean>
---@field private _isResolvingNative System.Threading.ThreadLocal<System.Boolean>
---@overload fun(initData: Barotrauma.LuaCs.IAssemblyLoaderService.LoaderInitData): Barotrauma.LuaCs.AssemblyLoader
CS.Barotrauma.LuaCs.AssemblyLoader = {}

---@private
---@nodiscard
---@param invokingAssembly System.Reflection.Assembly
---@param assemblyName System.String
---@return System.IntPtr
function CS.Barotrauma.LuaCs.AssemblyLoader.OnResolvingUnmanagedDll(invokingAssembly, assemblyName) end

---@private
---@nodiscard
---@param assemblyLoadContext System.Runtime.Loader.AssemblyLoadContext
---@param assemblyName System.Reflection.AssemblyName
---@return System.Reflection.Assembly
function CS.Barotrauma.LuaCs.AssemblyLoader.OnResolvingManagedAssembly(assemblyLoadContext, assemblyName) end

---@nodiscard
---@param paths System.Collections.Immutable.ImmutableArray<System.String>
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.AssemblyLoader.AddDependencyPaths(paths) end

---@nodiscard
---@param assemblyName System.String
---@param compileWithInternalAccess System.Boolean
---@param syntaxTrees System.Collections.Immutable.ImmutableArray<Microsoft.CodeAnalysis.SyntaxTree>
---@param metadataReferences System.Collections.Immutable.ImmutableArray<Microsoft.CodeAnalysis.MetadataReference>
---@param compilationOptions? Microsoft.CodeAnalysis.CSharp.CSharpCompilationOptions
---@return FluentResults.Result<System.Reflection.Assembly>
function CS.Barotrauma.LuaCs.AssemblyLoader.CompileScriptAssembly(assemblyName, compileWithInternalAccess, syntaxTrees, metadataReferences, compilationOptions) end

---@nodiscard
---@param assemblyFilePath System.String
---@param additionalDependencyPaths System.Collections.Immutable.ImmutableArray<System.String>
---@return FluentResults.Result<System.Reflection.Assembly>
function CS.Barotrauma.LuaCs.AssemblyLoader.LoadAssemblyFromFile(assemblyFilePath, additionalDependencyPaths) end

---@nodiscard
---@param assemblyName System.String
---@return FluentResults.Result<System.Reflection.Assembly>
function CS.Barotrauma.LuaCs.AssemblyLoader.GetAssemblyByName(assemblyName) end

---@nodiscard
---@return FluentResults.Result<System.Collections.Immutable.ImmutableArray<System.Type>>
function CS.Barotrauma.LuaCs.AssemblyLoader.GetTypesInAssemblies() end

---@nodiscard
---@return System.Collections.Generic.IEnumerable<System.Type>
function CS.Barotrauma.LuaCs.AssemblyLoader.UnsafeGetTypesInAssemblies() end

---@nodiscard
---@param typeName System.String
---@return FluentResults.Result<System.Type>
function CS.Barotrauma.LuaCs.AssemblyLoader.GetTypeInAssemblies(typeName) end

function CS.Barotrauma.LuaCs.AssemblyLoader.Dispose() end

---@protected
function CS.Barotrauma.LuaCs.AssemblyLoader.Finalize() end

---@private
---@param context System.Runtime.Loader.AssemblyLoadContext
function CS.Barotrauma.LuaCs.AssemblyLoader.OnUnload(context) end

---@private
function CS.Barotrauma.LuaCs.AssemblyLoader.DisposeInternal() end

---@protected
---@nodiscard
---@param assemblyName System.Reflection.AssemblyName
---@return System.Reflection.Assembly
function CS.Barotrauma.LuaCs.AssemblyLoader.Load(assemblyName) end

---@protected
---@nodiscard
---@param unmanagedDllName System.String
---@return System.IntPtr
function CS.Barotrauma.LuaCs.AssemblyLoader.LoadUnmanagedDll(unmanagedDllName) end

---@private
---@nodiscard
---@return System.Collections.Generic.IEnumerable<System.Reflection.Assembly>
function CS.Barotrauma.LuaCs.AssemblyLoader.get_Assemblies() end

---@param initData Barotrauma.LuaCs.IAssemblyLoaderService.LoaderInitData
---@return Barotrauma.LuaCs.AssemblyLoader
function CS.Barotrauma.LuaCs.AssemblyLoader.__new(initData) end

---@class Barotrauma.LuaCs.IAssemblyLoaderService: Barotrauma.LuaCs.IService
---@field Id System.Guid
---@field OwnerPackage Barotrauma.ContentPackage
---@field IsReferenceOnlyMode System.Boolean
---@field Assemblies System.Collections.Generic.IEnumerable<System.Reflection.Assembly>
---@field AssemblyReferences System.Collections.Generic.IEnumerable<Microsoft.CodeAnalysis.MetadataReference>
---@field InternalsAccessAssemblyName System.String
---@field InternalsAwareAssemblyName System.String
CS.Barotrauma.LuaCs.IAssemblyLoaderService = {}

---@nodiscard
---@param paths System.Collections.Immutable.ImmutableArray<System.String>
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.IAssemblyLoaderService.AddDependencyPaths(paths) end

---@nodiscard
---@param assemblyName System.String
---@param compileWithInternalAccess System.Boolean
---@param syntaxTrees System.Collections.Immutable.ImmutableArray<Microsoft.CodeAnalysis.SyntaxTree>
---@param metadataReferences System.Collections.Immutable.ImmutableArray<Microsoft.CodeAnalysis.MetadataReference>
---@param compilationOptions? Microsoft.CodeAnalysis.CSharp.CSharpCompilationOptions
---@return FluentResults.Result<System.Reflection.Assembly>
function CS.Barotrauma.LuaCs.IAssemblyLoaderService.CompileScriptAssembly(assemblyName, compileWithInternalAccess, syntaxTrees, metadataReferences, compilationOptions) end

---@nodiscard
---@param assemblyFilePath System.String
---@param additionalDependencyPaths System.Collections.Immutable.ImmutableArray<System.String>
---@return FluentResults.Result<System.Reflection.Assembly>
function CS.Barotrauma.LuaCs.IAssemblyLoaderService.LoadAssemblyFromFile(assemblyFilePath, additionalDependencyPaths) end

---@nodiscard
---@param assemblyName System.String
---@return FluentResults.Result<System.Reflection.Assembly>
function CS.Barotrauma.LuaCs.IAssemblyLoaderService.GetAssemblyByName(assemblyName) end

---@nodiscard
---@return FluentResults.Result<System.Collections.Immutable.ImmutableArray<System.Type>>
function CS.Barotrauma.LuaCs.IAssemblyLoaderService.GetTypesInAssemblies() end

---@nodiscard
---@return System.Collections.Generic.IEnumerable<System.Type>
function CS.Barotrauma.LuaCs.IAssemblyLoaderService.UnsafeGetTypesInAssemblies() end

---@nodiscard
---@param typeName System.String
---@return FluentResults.Result<System.Type>
function CS.Barotrauma.LuaCs.IAssemblyLoaderService.GetTypeInAssemblies(typeName) end

---@class Barotrauma.LuaCs.IAssemblyPlugin: Barotrauma.LuaCs.Events.IEventPluginPreInitialize, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventPluginPreInitialize>, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventPluginInitialize, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventPluginInitialize>, Barotrauma.LuaCs.Events.IEventPluginLoadCompleted, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventPluginLoadCompleted>
CS.Barotrauma.LuaCs.IAssemblyPlugin = {}

---@class Barotrauma.LuaCs.LegacyTypeRedirector: System.Object
---@field private GameAssemblyNames System.String[]
CS.Barotrauma.LuaCs.LegacyTypeRedirector = {}

---@nodiscard
---@param originalPath System.String
---@param redirectedAssembly System.Byte[]
---@return System.String
function CS.Barotrauma.LuaCs.LegacyTypeRedirector.WriteRedirectedAssembly(originalPath, redirectedAssembly) end

---@nodiscard
---@param assemblyPath System.String
---@return System.Byte[]
function CS.Barotrauma.LuaCs.LegacyTypeRedirector.TryRedirect(assemblyPath) end

---@private
---@nodiscard
---@param module Mono.Cecil.ModuleDefinition
---@param name System.Reflection.AssemblyName
---@return Mono.Cecil.AssemblyNameReference
function CS.Barotrauma.LuaCs.LegacyTypeRedirector.AddReference(module, name) end

---@class Barotrauma.LuaCs.ConsoleCommandsService: System.Object, Barotrauma.LuaCs.IConsoleCommandsService, Barotrauma.LuaCs.IService
---@field IsDisposed System.Boolean
---@field private _registeredCommands System.Collections.Generic.List<Barotrauma.DebugConsole.Command>
---@field private _isDisposed System.Int32
---@overload fun(): Barotrauma.LuaCs.ConsoleCommandsService
CS.Barotrauma.LuaCs.ConsoleCommandsService = {}

function CS.Barotrauma.LuaCs.ConsoleCommandsService.Dispose() end

---@param name System.String
---@param help System.String
---@param onExecute fun(obj: System.String[])
---@param getValidArgs? fun(): (System.String[][])
---@param isCheat? System.Boolean
function CS.Barotrauma.LuaCs.ConsoleCommandsService.RegisterCommand(name, help, onExecute, getValidArgs, isCheat) end

---@param names System.String
---@param onExecute fun(obj: System.String[])
function CS.Barotrauma.LuaCs.ConsoleCommandsService.AssignOnExecute(names, onExecute) end

---@param name System.String
function CS.Barotrauma.LuaCs.ConsoleCommandsService.RemoveCommand(name) end

function CS.Barotrauma.LuaCs.ConsoleCommandsService.RemoveRegisteredCommands() end

---@return Barotrauma.LuaCs.ConsoleCommandsService
function CS.Barotrauma.LuaCs.ConsoleCommandsService.__new() end

---@class Barotrauma.LuaCs.EventService: System.Object, Barotrauma.LuaCs.IEventService, Barotrauma.LuaCs.IReusableService, Barotrauma.LuaCs.IService, Barotrauma.LuaCs.ILuaEventService, Barotrauma.LuaCs.ILuaSafeEventService, Barotrauma.LuaCs.ILuaService, Barotrauma.LuaCs.Compatibility.ILuaCsHook, Barotrauma.LuaCs.ILuaPatcher, Barotrauma.LuaCs.Compatibility.ILuaCsShim
---@field IsDisposed System.Boolean
---@field private _loggerService Barotrauma.LuaCs.ILoggerService
---@field private _luaPatcher Barotrauma.LuaCs.ILuaPatcher
---@field private _operationsLock Barotrauma.LuaCs.AsyncReaderWriterLock
---@field private _subscribers System.Collections.Concurrent.ConcurrentDictionary<Barotrauma.LuaCs.EventService.TypeStringKey, System.Collections.Concurrent.ConcurrentDictionary<OneOf.OneOf<Barotrauma.LuaCs.Events.IEvent, System.String>, Barotrauma.LuaCs.Events.IEvent>>
---@field private _luaAliasEventFactory System.Collections.Concurrent.ConcurrentDictionary<Barotrauma.LuaCs.EventService.TypeStringKey, System.ValueTuple<Barotrauma.LuaCs.EventService.TypeStringKey, fun(arg: (fun(...: System.Object): System.Object)): Barotrauma.LuaCs.Events.IEvent>>
---@field private _luaLegacyEventsSubscribers System.Collections.Concurrent.ConcurrentDictionary<Barotrauma.LuaCs.EventService.TypeStringKey, System.Collections.Concurrent.ConcurrentDictionary<Barotrauma.LuaCs.EventService.TypeStringKey, fun(...: System.Object): System.Object>>
---@field private _subscribedEventDispatchers System.Collections.Concurrent.ConcurrentDictionary<Barotrauma.LuaCs.IEventService, Barotrauma.LuaCs.IEventService>
---@field private _isDisposed System.Int32
---@overload fun(loggerService: Barotrauma.LuaCs.ILoggerService, luaPatcher: Barotrauma.LuaCs.ILuaPatcher): Barotrauma.LuaCs.EventService
CS.Barotrauma.LuaCs.EventService = {}

function CS.Barotrauma.LuaCs.EventService.Dispose() end

---@nodiscard
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.EventService.Reset() end

---@overload fun(eventName: System.String, identifier: System.String, callback: (fun(...: System.Object): System.Object), owner?: System.Object)
---@param eventName System.String
---@param callback fun(...: System.Object): System.Object
---@param owner? System.Object
function CS.Barotrauma.LuaCs.EventService.Add(eventName, callback, owner) end

---@nodiscard
---@param eventName System.String
---@param ... System.Object
---@return System.Object
function CS.Barotrauma.LuaCs.EventService.Call(eventName, ...) end

---@param eventName System.String
---@param identifier System.String
function CS.Barotrauma.LuaCs.EventService.Remove(eventName, identifier) end

---@param eventName System.String
---@param identifier System.String
function CS.Barotrauma.LuaCs.EventService.Unsubscribe(eventName, identifier) end

function CS.Barotrauma.LuaCs.EventService.ClearAllSubscribers() end

---@param eventService Barotrauma.LuaCs.IEventService
function CS.Barotrauma.LuaCs.EventService.AddDispatcherEventService(eventService) end

---@param eventService Barotrauma.LuaCs.IEventService
function CS.Barotrauma.LuaCs.EventService.RemoveDispatcherEventService(eventService) end

---@nodiscard
---@overload fun(identifier: System.String, className: System.String, methodName: System.String, patch: (fun(instance: System.Object, ptable: Barotrauma.LuaCs.LuaPatcherService.ParameterTable): MoonSharp.Interpreter.DynValue), hookType?: Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType): System.String
---@overload fun(className: System.String, methodName: System.String, parameterTypes: System.String[], patch: (fun(instance: System.Object, ptable: Barotrauma.LuaCs.LuaPatcherService.ParameterTable): MoonSharp.Interpreter.DynValue), hookType?: Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType): System.String
---@overload fun(identifier: System.String, className: System.String, methodName: System.String, parameterTypes: System.String[], patch: (fun(instance: System.Object, ptable: Barotrauma.LuaCs.LuaPatcherService.ParameterTable): MoonSharp.Interpreter.DynValue), hookType?: Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType): System.String
---@param className System.String
---@param methodName System.String
---@param patch fun(instance: System.Object, ptable: Barotrauma.LuaCs.LuaPatcherService.ParameterTable): MoonSharp.Interpreter.DynValue
---@param hookType? Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType
---@return System.String
function CS.Barotrauma.LuaCs.EventService.Patch(className, methodName, patch, hookType) end

---@nodiscard
---@overload fun(identifier: System.String, className: System.String, methodName: System.String, parameterTypes: System.String[], hookType: Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType): System.Boolean
---@param identifier System.String
---@param className System.String
---@param methodName System.String
---@param hookType Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType
---@return System.Boolean
function CS.Barotrauma.LuaCs.EventService.RemovePatch(identifier, className, methodName, hookType) end

---@overload fun(identifier: System.String, method: System.Reflection.MethodBase, patch: (fun(self: System.Object, args: System.Collections.Generic.Dictionary<System.String, System.Object>): System.Object), hookType?: Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType, owner?: Barotrauma.LuaCs.IAssemblyPlugin)
---@overload fun(identifier: System.String, className: System.String, methodName: System.String, patch: (fun(self: System.Object, args: System.Collections.Generic.Dictionary<System.String, System.Object>): System.Object), hookMethodType?: Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType)
---@overload fun(className: System.String, methodName: System.String, parameterNames: System.String[], patch: (fun(self: System.Object, args: System.Collections.Generic.Dictionary<System.String, System.Object>): System.Object), hookMethodType?: Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType)
---@overload fun(identifier: System.String, className: System.String, methodName: System.String, parameterNames: System.String[], patch: (fun(self: System.Object, args: System.Collections.Generic.Dictionary<System.String, System.Object>): System.Object), hookMethodType?: Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType)
---@param className System.String
---@param methodName System.String
---@param patch fun(self: System.Object, args: System.Collections.Generic.Dictionary<System.String, System.Object>): System.Object
---@param hookMethodType? Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType
function CS.Barotrauma.LuaCs.EventService.HookMethod(className, methodName, patch, hookMethodType) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param eventName System.String
---@param ... System.Object
---@return T
function CS.Barotrauma.LuaCs.EventService.Call(generic0, eventName, ...) end

---@generic T
---@param generic0 userdata
---@param identifier System.String
---@param callbacks System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
function CS.Barotrauma.LuaCs.EventService.Subscribe(generic0, identifier, callbacks) end

---@generic T
---@param generic0 userdata
---@param subscriberRunner fun(...: System.Object): System.Object
function CS.Barotrauma.LuaCs.EventService.PublishLuaEvent(generic0, subscriberRunner) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param luaEventName System.String
---@param targetMethod System.String
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.EventService.RegisterLuaEventAlias(generic0, luaEventName, targetMethod) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param subscriber T
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.EventService.Subscribe(generic0, subscriber) end

---@generic T : Barotrauma.LuaCs.Events.IEvent
---@param generic0 userdata
---@param subscriber T
function CS.Barotrauma.LuaCs.EventService.Unsubscribe(generic0, subscriber) end

---@generic T : Barotrauma.LuaCs.Events.IEvent
---@param generic0 userdata
function CS.Barotrauma.LuaCs.EventService.ClearAllEventSubscribers(generic0) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param action fun(obj: T)
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.EventService.PublishEvent(generic0, action) end

---@param loggerService Barotrauma.LuaCs.ILoggerService
---@param luaPatcher Barotrauma.LuaCs.ILuaPatcher
---@return Barotrauma.LuaCs.EventService
function CS.Barotrauma.LuaCs.EventService.__new(loggerService, luaPatcher) end

---@class Barotrauma.LuaCs.HarmonyEventPatchesService: System.Object, Barotrauma.LuaCs.ISystem, Barotrauma.LuaCs.IReusableService, Barotrauma.LuaCs.IService
---@field IsDisposed System.Boolean
---@field private Harmony HarmonyLib.Harmony
---@field private _eventService Barotrauma.LuaCs.IEventService
---@field private _loggerService Barotrauma.LuaCs.ILoggerService
---@field private _impactRagdoll Barotrauma.Ragdoll
---@field private _impactPos Microsoft.Xna.Framework.Vector2
---@field private _impactVelocity Microsoft.Xna.Framework.Vector2
---@overload fun(eventService: Barotrauma.LuaCs.IEventService, loggerService: Barotrauma.LuaCs.ILoggerService): Barotrauma.LuaCs.HarmonyEventPatchesService
CS.Barotrauma.LuaCs.HarmonyEventPatchesService = {}

---@nodiscard
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Reset() end

---@private
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Patch() end

---@private
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Unpatch() end

function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.CoroutineManager_Update_Post() end

function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.GameSession_StartRound_Post() end

---@param value System.Object
---@return nil
---@return System.Object # value
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.SteamManager_SetServerListInfo_Pre(value) end

function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.GameSession_EndRound_Pre() end

function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.GameSession_LoadPreviousSave_Pre() end

---@param __instance Barotrauma.GameSession
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.GameSession_EndMission_Post(__instance) end

---@param __instance Barotrauma.Screen
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Screen_Selected_Post(__instance) end

---@param __instance Barotrauma.Screen
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.MainMenuScreen_StartGame_Pre(__instance) end

---@param __instance Barotrauma.Screen
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.MainMenuScreen_LoadGame_Pre(__instance) end

---@param __instance Barotrauma.Screen
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.MutableWorkshopMenu_Apply_Post(__instance) end

function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.PackageSource_Refresh_Post() end

function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.ContentPackageManager_Init_Post() end

function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.EnabledPackages_SetCore_Post() end

function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.EnabledPackages_SetRegular_Post() end

---@nodiscard
---@param inc Barotrauma.Networking.IReadMessage
---@return System.Boolean
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.GameClient_ReadDataMessage_Pre(inc) end

---@param __instance Barotrauma.Screen
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.SubEditorScreen_Selected_Post(__instance) end

---@param deltaTime System.Double
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.PlayerInput_Update_Pre(deltaTime) end

---@nodiscard
---@param command Barotrauma.Identifier
---@param __result System.Boolean
---@return System.Boolean
---@return System.Boolean # __result
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.DebugConsole_IsCommandPermitted(command, __result) end

---@nodiscard
---@param message Barotrauma.Networking.ChatMessage
---@return System.Boolean
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.GameClient_AddChatMessage_Pre(message) end

---@nodiscard
---@param message Barotrauma.Networking.ChatMessage
---@return System.Boolean
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.ChatBox_AddMessage_Pre(message) end

---@param __result Barotrauma.Character
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Character_Create_Post(__result) end

---@param __instance Barotrauma.Character
---@param causeOfDeathAffliction Barotrauma.Affliction
---@param causeOfDeath Barotrauma.CauseOfDeathType
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Character_Kill_Post(__instance, causeOfDeathAffliction, causeOfDeath) end

---@param __instance Barotrauma.Character
---@param spawnPoint Barotrauma.WayPoint
---@param isPvPMode System.Boolean
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Character_GiveJobItems_Post(__instance, spawnPoint, isPvPMode) end

---@nodiscard
---@param __result Barotrauma.AttackResult
---@param __instance Barotrauma.Character
---@param worldPosition Microsoft.Xna.Framework.Vector2
---@param hitLimb Barotrauma.Limb
---@param afflictions System.Collections.Generic.IEnumerable<Barotrauma.Affliction>
---@param stun System.Single
---@param playSound System.Boolean
---@param attackImpulse Microsoft.Xna.Framework.Vector2
---@param attacker Barotrauma.Character
---@param damageMultiplier System.Single
---@param allowStacking System.Boolean
---@param penetration System.Single
---@param shouldImplode System.Boolean
---@param ignoreDamageOverlay System.Boolean
---@param recalculateVitality System.Boolean
---@return System.Boolean
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Character_DamageLimb_Pre(__result, __instance, worldPosition, hitLimb, afflictions, stun, playSound, attackImpulse, attacker, damageMultiplier, allowStacking, penetration, shouldImplode, ignoreDamageOverlay, recalculateVitality) end

---@param __instance Barotrauma.Affliction
---@param characterHealth Barotrauma.CharacterHealth
---@param targetLimb Barotrauma.Limb
---@param deltaTime System.Single
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Affliction_Update_Post(__instance, characterHealth, targetLimb, deltaTime) end

---@param __instance Barotrauma.Items.Components.Connection
---@param signal Barotrauma.Items.Components.Signal
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Connection_SendSignal_Post(__instance, signal) end

---@param __instance Barotrauma.Item
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Item_Ctor_Post(__instance) end

---@param __instance Barotrauma.Item
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Item_Remove_Post(__instance) end

---@param __instance Barotrauma.Item
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Item_ShallowRemove_Post(__instance) end

---@nodiscard
---@param __instance Barotrauma.Item
---@param user Barotrauma.Character
---@param targetLimb Barotrauma.Limb
---@param useTarget Barotrauma.Entity
---@return System.Boolean
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Item_Use_Pre(__instance, user, targetLimb, useTarget) end

---@nodiscard
---@param __instance Barotrauma.Item
---@param character Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Item_SecondaryUse_Pre(__instance, character) end

---@nodiscard
---@param __instance Barotrauma.Inventory
---@param item Barotrauma.Item
---@param i System.Int32
---@param user Barotrauma.Character
---@param removeItem System.Boolean
---@return System.Boolean
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Inventory_PutItem_Prefix(__instance, item, i, user, removeItem) end

---@nodiscard
---@param __instance Barotrauma.Inventory
---@param item Barotrauma.Item
---@param index System.Int32
---@param user Barotrauma.Character
---@param swapWholeStack System.Boolean
---@param __result System.Boolean
---@return System.Boolean
---@return System.Boolean # __result
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Inventory_TrySwapping_Prefix(__instance, item, index, user, swapWholeStack, __result) end

---@nodiscard
---@param __instance Barotrauma.CharacterHealth
---@param hitLimb Barotrauma.Limb
---@param attackResult Barotrauma.AttackResult
---@param allowStacking System.Boolean
---@return System.Boolean
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.CharacterHealth_ApplyDamage_Pre(__instance, hitLimb, attackResult, allowStacking) end

---@nodiscard
---@param __instance Barotrauma.CharacterHealth
---@param limbHealth Barotrauma.CharacterHealth.LimbHealth
---@param newAffliction Barotrauma.Affliction
---@param allowStacking System.Boolean
---@return System.Boolean
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.CharacterHealth_AddLimbAffliction_Pre(__instance, limbHealth, newAffliction, allowStacking) end

---@nodiscard
---@param __instance Barotrauma.Gap
---@param hull1 Barotrauma.Hull
---@param hull2 Barotrauma.Hull
---@return System.Boolean
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Gap_UpdateOxygen_Pre(__instance, hull1, hull2) end

---@param __instance Barotrauma.Items.Components.MeleeWeapon
---@param targetFixture FarseerPhysics.Dynamics.Fixture
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.MeleeWeapon_HandleImpact_Pre(__instance, targetFixture) end

---@param __instance Barotrauma.Ragdoll
---@param impactPos Microsoft.Xna.Framework.Vector2
---@param velocity Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Ragdoll_ApplyImpact_Pre(__instance, impactPos, velocity) end

function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Ragdoll_ApplyImpact_Finalizer() end

---@param __instance Barotrauma.Ragdoll
---@param __result System.Single
---@return nil
---@return System.Single # __result
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Ragdoll_GetImpactDamage_Post(__instance, __result) end

---@nodiscard
---@param __instance Barotrauma.Items.Components.WifiComponent
---@param signal Barotrauma.Items.Components.Signal
---@param sentFromChat System.Boolean
---@return System.Boolean
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.WifiComponent_TransmitSignal_Pre(__instance, signal, sentFromChat) end

---@nodiscard
---@param __instance Barotrauma.StatusEffect
---@param deltaTime System.Single
---@param entity Barotrauma.Entity
---@param targets System.Collections.Generic.IReadOnlyList<Barotrauma.ISerializableEntity>
---@param worldPosition Microsoft.Xna.Framework.Vector2 | nil
---@return System.Boolean
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.StatusEffect_Apply_Pre(__instance, deltaTime, entity, targets, worldPosition) end

---@nodiscard
---@param instructions System.Collections.Generic.IEnumerable<HarmonyLib.CodeInstruction>
---@param generator System.Reflection.Emit.ILGenerator
---@return System.Collections.Generic.IEnumerable<HarmonyLib.CodeInstruction>
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Deconstructor_ProcessItem_Transpiler(instructions, generator) end

---@nodiscard
---@param deconstructor Barotrauma.Items.Components.Deconstructor
---@param item Barotrauma.Item
---@param allowRemove System.Boolean
---@return System.Boolean
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Deconstructor_ItemDeconstructed(deconstructor, item, allowRemove) end

function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Dispose() end

---@param eventService Barotrauma.LuaCs.IEventService
---@param loggerService Barotrauma.LuaCs.ILoggerService
---@return Barotrauma.LuaCs.HarmonyEventPatchesService
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.__new(eventService, loggerService) end

---@class Barotrauma.LuaCs.LuaCsInfoProvider: System.Object, Barotrauma.LuaCs.ILuaCsInfoProvider, Barotrauma.LuaCs.IService
---@field IsDisposed System.Boolean
---@field IsCsEnabled System.Boolean
---@field HideUserNamesInLogs System.Boolean
---@field UseCaching System.Boolean
---@field CurrentRunState Barotrauma.RunState
---@field LuaCsForBarotraumaPackage Barotrauma.ContentPackage
---@overload fun(): Barotrauma.LuaCs.LuaCsInfoProvider
CS.Barotrauma.LuaCs.LuaCsInfoProvider = {}

function CS.Barotrauma.LuaCs.LuaCsInfoProvider.Dispose() end

---@return Barotrauma.LuaCs.LuaCsInfoProvider
function CS.Barotrauma.LuaCs.LuaCsInfoProvider.__new() end

---@class Barotrauma.LuaCs.LuaScriptManagementService: System.Object, Barotrauma.LuaCs.ILuaScriptManagementService, Barotrauma.LuaCs.IReusableService, Barotrauma.LuaCs.IService, Barotrauma.LuaCs.ILuaDataService, Barotrauma.LuaCs.ILuaService, Barotrauma.LuaCs.Events.IEventAssemblyUnloading, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventAssemblyUnloading>, Barotrauma.LuaCs.Events.IEvent
---@field InternalScript MoonSharp.Interpreter.Script
---@field IsRunning System.Boolean
---@field IsDisposed System.Boolean
---@field private _script MoonSharp.Interpreter.Script
---@field private _isRunning System.Boolean
---@field private _resourcesInfo System.Collections.Generic.List<Barotrauma.LuaCs.Data.ILuaScriptResourceInfo>
---@field private _operationsLock Barotrauma.LuaCs.AsyncReaderWriterLock
---@field private _userDataService Barotrauma.LuaCs.ILuaUserDataService
---@field private _safeUserDataService Barotrauma.LuaCs.ISafeLuaUserDataService
---@field private _luaScriptLoader Barotrauma.LuaCs.ILuaScriptLoader
---@field private _luaScriptServicesConfig Barotrauma.LuaCs.Data.ILuaScriptServicesConfig
---@field private _loggerService Barotrauma.LuaCs.ILoggerService
---@field private _luaGame Barotrauma.LuaCs.LuaGame
---@field private _eventService Barotrauma.LuaCs.IEventService
---@field private _luaCsTimer Barotrauma.LuaCs.Compatibility.ILuaCsTimer
---@field private _defaultLuaRegistrar Barotrauma.LuaCs.IDefaultLuaRegistrar
---@field private _pluginManagementService Barotrauma.LuaCs.IPluginManagementService
---@field private _networkingService Barotrauma.LuaCs.INetworkingService
---@field private _commandsService Barotrauma.LuaCs.IConsoleCommandsService
---@field private _configService Barotrauma.LuaCs.ILuaConfigService
---@field private _luaCsInfoProvider Barotrauma.LuaCs.ILuaCsInfoProvider
---@field private _packageManagementService System.Lazy<Barotrauma.LuaCs.IPackageManagementService>
---@overload fun(loggerService: Barotrauma.LuaCs.ILoggerService, loader: Barotrauma.LuaCs.ILuaScriptLoader, userDataService: Barotrauma.LuaCs.ILuaUserDataService, safeUserDataService: Barotrauma.LuaCs.ISafeLuaUserDataService, defaultLuaRegistrar: Barotrauma.LuaCs.IDefaultLuaRegistrar, luaScriptServicesConfig: Barotrauma.LuaCs.Data.ILuaScriptServicesConfig, pluginManagementService: Barotrauma.LuaCs.IPluginManagementService, networkingService: Barotrauma.LuaCs.INetworkingService, luaGame: Barotrauma.LuaCs.LuaGame, eventService: Barotrauma.LuaCs.IEventService, luaCsTimer: Barotrauma.LuaCs.Compatibility.ILuaCsTimer, commandsService: Barotrauma.LuaCs.IConsoleCommandsService, luaCsInfoProvider: Barotrauma.LuaCs.ILuaCsInfoProvider, configService: Barotrauma.LuaCs.ILuaConfigService, packageManagementService: System.Lazy<Barotrauma.LuaCs.IPackageManagementService>): Barotrauma.LuaCs.LuaScriptManagementService
CS.Barotrauma.LuaCs.LuaScriptManagementService = {}

---@private
---@param commands Barotrauma.LuaCs.IConsoleCommandsService
function CS.Barotrauma.LuaCs.LuaScriptManagementService.RegisterConsoleCommands(commands) end

---@param useCaching System.Boolean
function CS.Barotrauma.LuaCs.LuaScriptManagementService.SetCachingPolicy(useCaching) end

---@nodiscard
---@async
---@param resourcesInfo System.Collections.Immutable.ImmutableArray<Barotrauma.LuaCs.Data.ILuaScriptResourceInfo>
---@return System.Threading.Tasks.Task<FluentResults.Result>
function CS.Barotrauma.LuaCs.LuaScriptManagementService.LoadScriptResourcesAsync(resourcesInfo) end

---@nodiscard
---@param code System.String
---@return FluentResults.Result<MoonSharp.Interpreter.DynValue>
function CS.Barotrauma.LuaCs.LuaScriptManagementService.DoString(code) end

---@private
---@nodiscard
---@param file System.String
---@param globalContext? MoonSharp.Interpreter.Table
---@param codeStringFriendly? System.String
---@return MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCs.LuaScriptManagementService.DoFile(file, globalContext, codeStringFriendly) end

---@private
---@nodiscard
---@param file System.String
---@param globalContext? MoonSharp.Interpreter.Table
---@param codeStringFriendly? System.String
---@return MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCs.LuaScriptManagementService.LoadFile(file, globalContext, codeStringFriendly) end

---@private
function CS.Barotrauma.LuaCs.LuaScriptManagementService.RegisterLuaEvents() end

---@private
---@param enableSandbox System.Boolean
function CS.Barotrauma.LuaCs.LuaScriptManagementService.SetupEnvironment(enableSandbox) end

---@nodiscard
---@param executionOrder System.Collections.Immutable.ImmutableArray<Barotrauma.LuaCs.Data.ILuaScriptResourceInfo>
---@param enableSandbox System.Boolean
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.LuaScriptManagementService.ExecuteLoadedScripts(executionOrder, enableSandbox) end

---@nodiscard
---@param luaFunction System.Object
---@param ... System.Object
---@return MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCs.LuaScriptManagementService.CallFunctionSafe(luaFunction, ...) end

---@nodiscard
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.LuaScriptManagementService.UnloadActiveScripts() end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.LuaScriptManagementService.DisposePackageResources(package) end

---@nodiscard
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.LuaScriptManagementService.DisposeAllPackageResources() end

---@nodiscard
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.LuaScriptManagementService.Reset() end

function CS.Barotrauma.LuaCs.LuaScriptManagementService.Dispose() end

---@nodiscard
---@param tableName System.String
---@return System.Object
function CS.Barotrauma.LuaCs.LuaScriptManagementService.GetGlobalTableValue(tableName) end

---@param assembly System.Reflection.Assembly
function CS.Barotrauma.LuaCs.LuaScriptManagementService.OnAssemblyUnloading(assembly) end

---@param loggerService Barotrauma.LuaCs.ILoggerService
---@param loader Barotrauma.LuaCs.ILuaScriptLoader
---@param userDataService Barotrauma.LuaCs.ILuaUserDataService
---@param safeUserDataService Barotrauma.LuaCs.ISafeLuaUserDataService
---@param defaultLuaRegistrar Barotrauma.LuaCs.IDefaultLuaRegistrar
---@param luaScriptServicesConfig Barotrauma.LuaCs.Data.ILuaScriptServicesConfig
---@param pluginManagementService Barotrauma.LuaCs.IPluginManagementService
---@param networkingService Barotrauma.LuaCs.INetworkingService
---@param luaGame Barotrauma.LuaCs.LuaGame
---@param eventService Barotrauma.LuaCs.IEventService
---@param luaCsTimer Barotrauma.LuaCs.Compatibility.ILuaCsTimer
---@param commandsService Barotrauma.LuaCs.IConsoleCommandsService
---@param luaCsInfoProvider Barotrauma.LuaCs.ILuaCsInfoProvider
---@param configService Barotrauma.LuaCs.ILuaConfigService
---@param packageManagementService System.Lazy<Barotrauma.LuaCs.IPackageManagementService>
---@return Barotrauma.LuaCs.LuaScriptManagementService
function CS.Barotrauma.LuaCs.LuaScriptManagementService.__new(loggerService, loader, userDataService, safeUserDataService, defaultLuaRegistrar, luaScriptServicesConfig, pluginManagementService, networkingService, luaGame, eventService, luaCsTimer, commandsService, luaCsInfoProvider, configService, packageManagementService) end

---@class Barotrauma.LuaCs.ModConfigService: System.Object, Barotrauma.LuaCs.IModConfigService, Barotrauma.LuaCs.IService
---@field IsDisposed System.Boolean
---@field private _storageService Barotrauma.LuaCs.IStorageService
---@field private _logger Barotrauma.LuaCs.ILoggerService
---@field private _assemblyParserService Barotrauma.LuaCs.IParserServiceAsync<Barotrauma.LuaCs.Data.ResourceParserInfo, Barotrauma.LuaCs.Data.IAssemblyResourceInfo>
---@field private _luaScriptParserService Barotrauma.LuaCs.IParserServiceAsync<Barotrauma.LuaCs.Data.ResourceParserInfo, Barotrauma.LuaCs.Data.ILuaScriptResourceInfo>
---@field private _configParserService Barotrauma.LuaCs.IParserServiceAsync<Barotrauma.LuaCs.Data.ResourceParserInfo, Barotrauma.LuaCs.Data.IConfigResourceInfo>
---@field private _stylesParserService Barotrauma.LuaCs.IParserServiceAsync<Barotrauma.LuaCs.Data.ResourceParserInfo, Barotrauma.LuaCs.Data.IStylesResourceInfo>
---@field private _operationsLock Barotrauma.LuaCs.AsyncReaderWriterLock
---@field private _isDisposed System.Int32
---@overload fun(storageService: Barotrauma.LuaCs.IStorageService, assemblyParserService: Barotrauma.LuaCs.IParserServiceAsync<Barotrauma.LuaCs.Data.ResourceParserInfo, Barotrauma.LuaCs.Data.IAssemblyResourceInfo>, luaScriptParserService: Barotrauma.LuaCs.IParserServiceAsync<Barotrauma.LuaCs.Data.ResourceParserInfo, Barotrauma.LuaCs.Data.ILuaScriptResourceInfo>, configParserService: Barotrauma.LuaCs.IParserServiceAsync<Barotrauma.LuaCs.Data.ResourceParserInfo, Barotrauma.LuaCs.Data.IConfigResourceInfo>, stylesParserService: Barotrauma.LuaCs.IParserServiceAsync<Barotrauma.LuaCs.Data.ResourceParserInfo, Barotrauma.LuaCs.Data.IStylesResourceInfo>, logger: Barotrauma.LuaCs.ILoggerService): Barotrauma.LuaCs.ModConfigService
CS.Barotrauma.LuaCs.ModConfigService = {}

function CS.Barotrauma.LuaCs.ModConfigService.Dispose() end

---@nodiscard
---@async
---@param src Barotrauma.ContentPackage
---@return System.Threading.Tasks.Task<FluentResults.Result<Barotrauma.LuaCs.Data.IModConfigInfo>>
function CS.Barotrauma.LuaCs.ModConfigService.CreateConfigAsync(src) end

---@nodiscard
---@async
---@param src System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPackage>
---@return System.Threading.Tasks.Task<System.Collections.Immutable.ImmutableArray<System.ValueTuple<Barotrauma.ContentPackage, FluentResults.Result<Barotrauma.LuaCs.Data.IModConfigInfo>>>>
function CS.Barotrauma.LuaCs.ModConfigService.CreateConfigsAsync(src) end

---@private
---@nodiscard
---@async
---@param src Barotrauma.ContentPackage
---@return System.Threading.Tasks.Task<FluentResults.Result<System.Xml.Linq.XElement>>
function CS.Barotrauma.LuaCs.ModConfigService.TryGetModConfigXmlAsync(src) end

---@private
---@nodiscard
---@async
---@param owner Barotrauma.ContentPackage
---@param src System.Xml.Linq.XElement
---@return System.Threading.Tasks.Task<FluentResults.Result<Barotrauma.LuaCs.Data.IModConfigInfo>>
function CS.Barotrauma.LuaCs.ModConfigService.CreateFromConfigXmlAsync(owner, src) end

---@private
---@nodiscard
---@async
---@param src Barotrauma.ContentPackage
---@return System.Threading.Tasks.Task<FluentResults.Result<Barotrauma.LuaCs.Data.IModConfigInfo>>
function CS.Barotrauma.LuaCs.ModConfigService.CreateFromLegacyAsync(src) end

---@param storageService Barotrauma.LuaCs.IStorageService
---@param assemblyParserService Barotrauma.LuaCs.IParserServiceAsync<Barotrauma.LuaCs.Data.ResourceParserInfo, Barotrauma.LuaCs.Data.IAssemblyResourceInfo>
---@param luaScriptParserService Barotrauma.LuaCs.IParserServiceAsync<Barotrauma.LuaCs.Data.ResourceParserInfo, Barotrauma.LuaCs.Data.ILuaScriptResourceInfo>
---@param configParserService Barotrauma.LuaCs.IParserServiceAsync<Barotrauma.LuaCs.Data.ResourceParserInfo, Barotrauma.LuaCs.Data.IConfigResourceInfo>
---@param stylesParserService Barotrauma.LuaCs.IParserServiceAsync<Barotrauma.LuaCs.Data.ResourceParserInfo, Barotrauma.LuaCs.Data.IStylesResourceInfo>
---@param logger Barotrauma.LuaCs.ILoggerService
---@return Barotrauma.LuaCs.ModConfigService
function CS.Barotrauma.LuaCs.ModConfigService.__new(storageService, assemblyParserService, luaScriptParserService, configParserService, stylesParserService, logger) end

---@class Barotrauma.LuaCs.PackageManagementService: System.Object, Barotrauma.LuaCs.IPackageManagementService, Barotrauma.LuaCs.IReusableService, Barotrauma.LuaCs.IService
---@field IsDisposed System.Boolean
---@field private _logger Barotrauma.LuaCs.ILoggerService
---@field private _modConfigService Barotrauma.LuaCs.IModConfigService
---@field private _configService Barotrauma.LuaCs.IConfigService
---@field private _luaScriptManagementService Barotrauma.LuaCs.ILuaScriptManagementService
---@field private _pluginManagementService Barotrauma.LuaCs.IPluginManagementService
---@field private _commandsService Barotrauma.LuaCs.IConsoleCommandsService
---@field private _uiStylesService Barotrauma.LuaCs.IUIStylesService
---@field private _runConfig Barotrauma.LuaCs.Data.IPackageManagementServiceConfig
---@field private _loadedPackages System.Collections.Concurrent.ConcurrentDictionary<Barotrauma.ContentPackage, Barotrauma.LuaCs.Data.IModConfigInfo>
---@field private _runningPackages System.Collections.Concurrent.ConcurrentDictionary<Barotrauma.ContentPackage, Barotrauma.LuaCs.Data.IModConfigInfo>
---@field private _packageNameCache System.Collections.Concurrent.ConcurrentDictionary<System.String, Barotrauma.ContentPackage>
---@field private _operationsLock Barotrauma.LuaCs.AsyncReaderWriterLock
---@field private _executionLock Barotrauma.LuaCs.AsyncReaderWriterLock
---@field private _isDisposed System.Int32
---@overload fun(logger: Barotrauma.LuaCs.ILoggerService, modConfigService: Barotrauma.LuaCs.IModConfigService, luaScriptManagementService: Barotrauma.LuaCs.ILuaScriptManagementService, pluginManagementService: Barotrauma.LuaCs.IPluginManagementService, configService: Barotrauma.LuaCs.IConfigService, commandsService: Barotrauma.LuaCs.IConsoleCommandsService, uiStylesService: Barotrauma.LuaCs.IUIStylesService, runConfig: Barotrauma.LuaCs.Data.IPackageManagementServiceConfig): Barotrauma.LuaCs.PackageManagementService
CS.Barotrauma.LuaCs.PackageManagementService = {}

function CS.Barotrauma.LuaCs.PackageManagementService.Dispose() end

---@nodiscard
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.PackageManagementService.Reset() end

---@nodiscard
---@param name System.String
---@return System.Boolean
---@return Barotrauma.ContentPackage # package
function CS.Barotrauma.LuaCs.PackageManagementService.TryGetLoadedPackageByName(name) end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.PackageManagementService.LoadPackageInfo(package) end

---@nodiscard
---@param packages System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPackage>
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.PackageManagementService.LoadPackagesInfo(packages) end

---@private
---@nodiscard
---@param package Barotrauma.ContentPackage
---@param config Barotrauma.LuaCs.Data.IModConfigInfo
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.PackageManagementService.UnsafeAddPackageInternal(package, config) end

---@nodiscard
---@param executionOrder System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPackage>
---@param executeCsAssemblies System.Boolean
---@param enableLuaSandbox System.Boolean
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.PackageManagementService.ExecuteLoadedPackages(executionOrder, executeCsAssemblies, enableLuaSandbox) end

---@nodiscard
---@param packages System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPackage>
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.PackageManagementService.SyncLoadedPackagesList(packages) end

---@nodiscard
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.PackageManagementService.StopRunningPackages() end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.PackageManagementService.UnloadPackage(package) end

---@nodiscard
---@param packages System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPackage>
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.PackageManagementService.UnloadPackages(packages) end

---@nodiscard
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.PackageManagementService.UnloadAllPackages() end

---@nodiscard
---@return System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPackage>
function CS.Barotrauma.LuaCs.PackageManagementService.GetAllLoadedPackages() end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@return System.Boolean
function CS.Barotrauma.LuaCs.PackageManagementService.IsPackageRunning(package) end

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.LuaCs.PackageManagementService.IsAnyPackageLoaded() end

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.LuaCs.PackageManagementService.IsAnyPackageRunning() end

---@nodiscard
---@return System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPackage>
function CS.Barotrauma.LuaCs.PackageManagementService.GetLoadedUnrestrictedPackages() end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@return System.Boolean
function CS.Barotrauma.LuaCs.PackageManagementService.PackageContainsAnyRunnableResource(package) end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@return FluentResults.Result<Barotrauma.LuaCs.Data.IModConfigInfo>
function CS.Barotrauma.LuaCs.PackageManagementService.GetModConfigForPackage(package) end

---@private
---@nodiscard
---@generic T : Barotrauma.LuaCs.Data.IBaseResourceInfo
---@param generic0 userdata
---@param resources System.Collections.Immutable.ImmutableArray<T>
---@param enabledPackagesIdents System.Collections.Immutable.ImmutableHashSet<Barotrauma.Identifier>
---@param loadingOrder System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPackage>
---@return System.Collections.Immutable.ImmutableArray<T>
function CS.Barotrauma.LuaCs.PackageManagementService.SelectCompatible(generic0, resources, enabledPackagesIdents, loadingOrder) end

---@param logger Barotrauma.LuaCs.ILoggerService
---@param modConfigService Barotrauma.LuaCs.IModConfigService
---@param luaScriptManagementService Barotrauma.LuaCs.ILuaScriptManagementService
---@param pluginManagementService Barotrauma.LuaCs.IPluginManagementService
---@param configService Barotrauma.LuaCs.IConfigService
---@param commandsService Barotrauma.LuaCs.IConsoleCommandsService
---@param uiStylesService Barotrauma.LuaCs.IUIStylesService
---@param runConfig Barotrauma.LuaCs.Data.IPackageManagementServiceConfig
---@return Barotrauma.LuaCs.PackageManagementService
function CS.Barotrauma.LuaCs.PackageManagementService.__new(logger, modConfigService, luaScriptManagementService, pluginManagementService, configService, commandsService, uiStylesService, runConfig) end

---@class Barotrauma.LuaCs.PluginManagementService: System.Object, Barotrauma.LuaCs.IAssemblyManagementService, Barotrauma.LuaCs.IPluginManagementService, Barotrauma.LuaCs.IReusableService, Barotrauma.LuaCs.IService
---@field private BaseMetadataReferences System.Collections.Generic.IEnumerable<Microsoft.CodeAnalysis.MetadataReference>
---@field private BaseMetadataReferencesWithBarotrauma System.Collections.Generic.IEnumerable<Microsoft.CodeAnalysis.MetadataReference>
---@field private Net80References System.Collections.Generic.IEnumerable<Microsoft.CodeAnalysis.MetadataReference>
---@field IsDisposed System.Boolean
---@field private _baseMetadataReferences System.Collections.Immutable.ImmutableArray<Microsoft.CodeAnalysis.MetadataReference>
---@field private _baseMetadataReferencesNonPublicized System.Collections.Immutable.ImmutableArray<Microsoft.CodeAnalysis.MetadataReference>
---@field private _backgroundGCCleanupThread System.Threading.Thread
---@field private _backgroundGCWatchdogTicks System.Int64
---@field private _isDisposed System.Int32
---@field private _assemblyLoaderFactory Barotrauma.LuaCs.IAssemblyLoaderService.IFactory
---@field private _storageService Barotrauma.LuaCs.IStorageService
---@field private _logger Barotrauma.LuaCs.ILoggerService
---@field private _eventService System.Lazy<Barotrauma.LuaCs.IEventService>
---@field private _configService System.Lazy<Barotrauma.LuaCs.IConfigService>
---@field private _luaScriptManagementService System.Lazy<Barotrauma.LuaCs.ILuaScriptManagementService>
---@field private _pluginEventService Barotrauma.LuaCs.IEventService
---@field private _pluginLuaPatcherService System.Lazy<Barotrauma.LuaCs.ILuaPatcher>
---@field private _consoleCommandServiceFactory fun(): Barotrauma.LuaCs.IConsoleCommandsService
---@field private _internalConsoleCommandsService Barotrauma.LuaCs.IConsoleCommandsService
---@field private _luaCsInfoProvider Barotrauma.LuaCs.ILuaCsInfoProvider
---@field private _assemblyLoaders System.Collections.Concurrent.ConcurrentDictionary<Barotrauma.ContentPackage, Barotrauma.LuaCs.IAssemblyLoaderService>
---@field private _pluginPackageLookup System.Collections.Concurrent.ConcurrentDictionary<System.Type, Barotrauma.ContentPackage>
---@field private _pluginInstances System.Collections.Concurrent.ConcurrentDictionary<Barotrauma.ContentPackage, System.Collections.Immutable.ImmutableArray<Barotrauma.LuaCs.IAssemblyPlugin>>
---@field private _unloadingAssemblyLoaders System.Runtime.CompilerServices.ConditionalWeakTable<Barotrauma.LuaCs.IAssemblyLoaderService, Barotrauma.ContentPackage>
---@field private _loadedNativeLibraries System.Collections.Concurrent.ConcurrentBag<System.IntPtr>
---@field private _operationsLock Barotrauma.LuaCs.AsyncReaderWriterLock
---@field private _vanillaPluginAssemblies System.Collections.Immutable.ImmutableArray<System.Reflection.Assembly>
---@field private _pluginInjectorContainer LightInject.ServiceContainer
---@field private ScriptParseOptions Microsoft.CodeAnalysis.CSharp.CSharpParseOptions
---@field private PLATFORM_TARGET System.String
---@field private ARCHITECTURE_TARGET System.String
---@field private CompilationOptions Microsoft.CodeAnalysis.CSharp.CSharpCompilationOptions
---@field private BaseAssemblyImports Microsoft.CodeAnalysis.SyntaxTree
---@field private GC_TASK_COMPLETION_TIMEOUT System.Int32
---@field private GC_BACKGND_MAXITERATIONS System.Int32
---@field private GC_BACKGND_INTERVAL_MILLIS System.Int32
---@field private GC_BACKGND_GENERATION_WAIT_MILLIS System.Int32
---@field private ExcludedNet80References System.String[]
---@overload fun(assemblyLoaderFactory: Barotrauma.LuaCs.IAssemblyLoaderService.IFactory, storageService: Barotrauma.LuaCs.IStorageService, logger: Barotrauma.LuaCs.ILoggerService, eventService: System.Lazy<Barotrauma.LuaCs.IEventService>, luaScriptManagementService: System.Lazy<Barotrauma.LuaCs.ILuaScriptManagementService>, configService: System.Lazy<Barotrauma.LuaCs.IConfigService>, pluginLuaPatcherService: System.Lazy<Barotrauma.LuaCs.ILuaPatcher>, consoleCommandServiceFactory: (fun(): Barotrauma.LuaCs.IConsoleCommandsService), luaCsInfoProvider: Barotrauma.LuaCs.ILuaCsInfoProvider): Barotrauma.LuaCs.PluginManagementService
CS.Barotrauma.LuaCs.PluginManagementService = {}

function CS.Barotrauma.LuaCs.PluginManagementService.Dispose() end

---@private
function CS.Barotrauma.LuaCs.PluginManagementService.UnsafeDisposeResourcesInternal() end

---@nodiscard
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.PluginManagementService.Reset() end

---@private
---@param cmdService Barotrauma.LuaCs.IConsoleCommandsService
function CS.Barotrauma.LuaCs.PluginManagementService.RegisterCommands(cmdService) end

---@private
---@nodiscard
---@return LightInject.ServiceContainer
function CS.Barotrauma.LuaCs.PluginManagementService.CreatePluginServiceContainer() end

---@nodiscard
---@param typeName System.String
---@param isByRefType? System.Boolean
---@param includeInterfaces? System.Boolean
---@param includeDefaultContext? System.Boolean
---@return System.Type
function CS.Barotrauma.LuaCs.PluginManagementService.GetType(typeName, isByRefType, includeInterfaces, includeDefaultContext) end

---@nodiscard
---@param executionOrder System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPackage>
---@param excludeAlreadyRunningPackages? System.Boolean
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.PluginManagementService.ActivatePluginInstances(executionOrder, excludeAlreadyRunningPackages) end

---@nodiscard
---@param resources System.Collections.Immutable.ImmutableArray<Barotrauma.LuaCs.Data.IAssemblyResourceInfo>
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.PluginManagementService.LoadAssemblyResources(resources) end

---@private
---@nodiscard
---@param sourceCode System.String
---@return System.String
function CS.Barotrauma.LuaCs.PluginManagementService.DoSourceCodeTextCompatibilityPass(sourceCode) end

---@private
---@nodiscard
---@param callerAssembly System.Reflection.Assembly
---@param targetAssemblyName System.String
---@return System.IntPtr
function CS.Barotrauma.LuaCs.PluginManagementService.OnAssemblyLoaderResolvingUnmanaged(callerAssembly, targetAssemblyName) end

---@private
---@nodiscard
---@param requestingLoader Barotrauma.LuaCs.IAssemblyLoaderService
---@param searchName System.Reflection.AssemblyName
---@return System.Reflection.Assembly
function CS.Barotrauma.LuaCs.PluginManagementService.OnAssemblyLoaderResolvingManaged(requestingLoader, searchName) end

---@private
---@nodiscard
---@return System.Collections.Immutable.ImmutableArray<System.Reflection.Assembly>
function CS.Barotrauma.LuaCs.PluginManagementService.GetVanillaPluginAssemblies() end

---@private
---@nodiscard
---@param assemblies System.Collections.Immutable.ImmutableArray<System.Reflection.Assembly>
---@param searchName System.Reflection.AssemblyName
---@return System.Reflection.Assembly
function CS.Barotrauma.LuaCs.PluginManagementService.FindVanillaPluginAssembly(assemblies, searchName) end

---@private
---@nodiscard
---@param assemblies System.Collections.Immutable.ImmutableArray<System.Reflection.Assembly>
---@return System.Collections.Immutable.ImmutableArray<System.ValueTuple<System.String, Microsoft.CodeAnalysis.MetadataReference>>
function CS.Barotrauma.LuaCs.PluginManagementService.CreateVanillaPluginMetadataReferences(assemblies) end

---@private
---@nodiscard
---@param reference Microsoft.CodeAnalysis.MetadataReference
---@return System.String
function CS.Barotrauma.LuaCs.PluginManagementService.GetMetadataReferenceName(reference) end

---@private
---@param loader Barotrauma.LuaCs.IAssemblyLoaderService
function CS.Barotrauma.LuaCs.PluginManagementService.OnAssemblyLoaderUnloading(loader) end

---@nodiscard
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.PluginManagementService.UnloadManagedAssemblies() end

---@private
function CS.Barotrauma.LuaCs.PluginManagementService.SafeLogUnloadingPackages() end

---@private
---@param completionSuccess System.Threading.Tasks.TaskCompletionSource<System.Boolean>
function CS.Barotrauma.LuaCs.PluginManagementService.GCCleanupTask(completionSuccess) end

---@private
---@nodiscard
---@async
---@param logResults System.Boolean
---@param runOnMainThread System.Boolean
---@return System.Threading.Tasks.Task
function CS.Barotrauma.LuaCs.PluginManagementService.RunGC(logResults, runOnMainThread) end

---@nodiscard
---@param assemblyName OneOf.OneOf<System.Reflection.AssemblyName, System.String>
---@param excludedContexts System.Guid[]
---@return FluentResults.Result<System.Reflection.Assembly>
---@return System.Guid[] # excludedContexts
function CS.Barotrauma.LuaCs.PluginManagementService.GetLoadedAssembly(assemblyName, excludedContexts) end

---@private
---@nodiscard
---@param assemblyName OneOf.OneOf<System.Reflection.AssemblyName, System.String>
---@param excludedContexts System.Guid[]
---@return FluentResults.Result<System.Reflection.Assembly>
---@return System.Guid[] # excludedContexts
function CS.Barotrauma.LuaCs.PluginManagementService.GetLoadedAssembly(assemblyName, excludedContexts) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param includeInterfaces? System.Boolean
---@param includeAbstractTypes? System.Boolean
---@param includeDefaultContext? System.Boolean
---@return FluentResults.Result<System.Collections.Immutable.ImmutableArray<System.Type>>
function CS.Barotrauma.LuaCs.PluginManagementService.GetImplementingTypes(generic0, includeInterfaces, includeAbstractTypes, includeDefaultContext) end

---@nodiscard
---@generic TPlugin
---@param generic0 userdata
---@return System.Boolean
---@return Barotrauma.ContentPackage # ownerPackage
function CS.Barotrauma.LuaCs.PluginManagementService.TryGetPackageForPlugin(generic0) end

---@param assemblyLoaderFactory Barotrauma.LuaCs.IAssemblyLoaderService.IFactory
---@param storageService Barotrauma.LuaCs.IStorageService
---@param logger Barotrauma.LuaCs.ILoggerService
---@param eventService System.Lazy<Barotrauma.LuaCs.IEventService>
---@param luaScriptManagementService System.Lazy<Barotrauma.LuaCs.ILuaScriptManagementService>
---@param configService System.Lazy<Barotrauma.LuaCs.IConfigService>
---@param pluginLuaPatcherService System.Lazy<Barotrauma.LuaCs.ILuaPatcher>
---@param consoleCommandServiceFactory fun(): Barotrauma.LuaCs.IConsoleCommandsService
---@param luaCsInfoProvider Barotrauma.LuaCs.ILuaCsInfoProvider
---@return Barotrauma.LuaCs.PluginManagementService
function CS.Barotrauma.LuaCs.PluginManagementService.__new(assemblyLoaderFactory, storageService, logger, eventService, luaScriptManagementService, configService, pluginLuaPatcherService, consoleCommandServiceFactory, luaCsInfoProvider) end

---@class Barotrauma.LuaCs.PluginService: System.Object
---@overload fun(): Barotrauma.LuaCs.PluginService
CS.Barotrauma.LuaCs.PluginService = {}

---@return Barotrauma.LuaCs.PluginService
function CS.Barotrauma.LuaCs.PluginService.__new() end

---@class Barotrauma.LuaCs.ReflectionUtilsPatches: System.Object
---@field private ModAssemblyTypes System.Collections.Concurrent.ConcurrentDictionary<System.Reflection.Assembly, System.Collections.Immutable.ImmutableArray<System.Type>>
---@field private DerivedTypesCache System.Collections.Concurrent.ConcurrentDictionary<System.Type, System.Collections.Immutable.ImmutableArray<System.Type>>
CS.Barotrauma.LuaCs.ReflectionUtilsPatches = {}

---@param assembly System.Reflection.Assembly
function CS.Barotrauma.LuaCs.ReflectionUtilsPatches.AddNonAbstractAssemblyTypes(assembly) end

---@param assembly System.Reflection.Assembly
function CS.Barotrauma.LuaCs.ReflectionUtilsPatches.RemoveAssemblyFromCache(assembly) end

function CS.Barotrauma.LuaCs.ReflectionUtilsPatches.ResetCache() end

---@private
---@nodiscard
---@param assembly System.Reflection.Assembly
---@return System.Collections.Immutable.ImmutableArray<System.Type>
function CS.Barotrauma.LuaCs.ReflectionUtilsPatches.GetNonAbstractTypes(assembly) end

---@private
---@param type System.Type
---@param __result System.Collections.Generic.IEnumerable<System.Type>
---@return nil
---@return System.Collections.Generic.IEnumerable<System.Type> # __result
function CS.Barotrauma.LuaCs.ReflectionUtilsPatches.ReflectionUtils_GetDerivedNonAbstract_Post(type, __result) end

---@class Barotrauma.LuaCs.SafeStorageService: Barotrauma.LuaCs.StorageService, Barotrauma.LuaCs.IStorageService, Barotrauma.LuaCs.IService, Barotrauma.LuaCs.ISafeStorageService, Barotrauma.LuaCs.ISafeStorageValidation
---@field private _fileListRead System.Collections.Concurrent.ConcurrentDictionary<System.String, System.Byte>
---@field private _fileListWrite System.Collections.Concurrent.ConcurrentDictionary<System.String, System.Byte>
---@field private _higherOperationsLock Barotrauma.LuaCs.AsyncReaderWriterLock
---@overload fun(configData: Barotrauma.LuaCs.Data.IStorageServiceConfig): Barotrauma.LuaCs.SafeStorageService
CS.Barotrauma.LuaCs.SafeStorageService = {}

---@private
---@nodiscard
---@param path System.String
---@return System.String
function CS.Barotrauma.LuaCs.SafeStorageService.GetFullPath(path) end

---@nodiscard
---@param path System.String
---@param readOnly System.Boolean
---@param checkWhitelistOnly? System.Boolean
---@return System.Boolean
function CS.Barotrauma.LuaCs.SafeStorageService.IsFileAccessible(path, readOnly, checkWhitelistOnly) end

---@param path System.String
---@param readOnly? System.Boolean
function CS.Barotrauma.LuaCs.SafeStorageService.AddFileToWhitelist(path, readOnly) end

---@param paths System.Collections.Immutable.ImmutableArray<System.String>
---@param readOnly? System.Boolean
function CS.Barotrauma.LuaCs.SafeStorageService.AddFilesToWhitelist(paths, readOnly) end

---@param path System.String
function CS.Barotrauma.LuaCs.SafeStorageService.RemoveFileFromAllWhitelists(path) end

---@nodiscard
---@param filePaths System.Collections.Immutable.ImmutableArray<System.String>
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.SafeStorageService.SetReadOnlyWhitelist(filePaths) end

---@nodiscard
---@param filePaths System.Collections.Immutable.ImmutableArray<System.String>
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.SafeStorageService.SetReadWriteWhitelist(filePaths) end

function CS.Barotrauma.LuaCs.SafeStorageService.ClearAllWhitelists() end

---@private
---@nodiscard
---@param package Barotrauma.ContentPackage
---@param localFilePath System.String
---@param bytes System.Byte[]
---@return FluentResults.Result
---@return System.Byte[] # bytes
function CS.Barotrauma.LuaCs.SafeStorageService.SaveLocalBinary(package, localFilePath, bytes) end

---@private
---@nodiscard
---@param package Barotrauma.ContentPackage
---@param localFilePath System.String
---@param text System.String
---@return FluentResults.Result
---@return System.String # text
function CS.Barotrauma.LuaCs.SafeStorageService.SaveLocalText(package, localFilePath, text) end

---@param configData Barotrauma.LuaCs.Data.IStorageServiceConfig
---@return Barotrauma.LuaCs.SafeStorageService
function CS.Barotrauma.LuaCs.SafeStorageService.__new(configData) end

---@class Barotrauma.LuaCs.ServicesProvider: System.Object, Barotrauma.LuaCs.IServicesProvider
---@field private ServiceContainer LightInject.ServiceContainer
---@field private _serviceContainerInst LightInject.ServiceContainer
---@field private _systemInstances System.Collections.Immutable.ImmutableArray<Barotrauma.LuaCs.ISystem>
---@field private _serviceLock System.Threading.ReaderWriterLockSlim
---@overload fun(): Barotrauma.LuaCs.ServicesProvider
CS.Barotrauma.LuaCs.ServicesProvider = {}

function CS.Barotrauma.LuaCs.ServicesProvider.CompileAndRun() end

function CS.Barotrauma.LuaCs.ServicesProvider.DisposeAndReset() end

---@generic TSvcInterface : Barotrauma.LuaCs.IService
---@generic TService : Barotrauma.LuaCs.IService
---@param generic0 userdata
---@param generic1 userdata
---@param lifetime Barotrauma.LuaCs.ServiceLifetime
---@param lifetimeInstance? LightInject.ILifetime
function CS.Barotrauma.LuaCs.ServicesProvider.RegisterServiceType(generic0, generic1, lifetime, lifetimeInstance) end

---@generic TSvcInterface : Barotrauma.LuaCs.IService
---@generic TService : Barotrauma.LuaCs.IService
---@param generic0 userdata
---@param generic1 userdata
---@param name System.String
---@param lifetime Barotrauma.LuaCs.ServiceLifetime
---@param lifetimeInstance? LightInject.ILifetime
function CS.Barotrauma.LuaCs.ServicesProvider.RegisterServiceType(generic0, generic1, name, lifetime, lifetimeInstance) end

---@generic TSvcInterface : Barotrauma.LuaCs.IService
---@param generic0 userdata
---@param factory fun(arg: LightInject.ServiceContainer): TSvcInterface
function CS.Barotrauma.LuaCs.ServicesProvider.RegisterServiceResolver(generic0, factory) end

---@generic T : userdata
---@param generic0 userdata
---@param inst T
function CS.Barotrauma.LuaCs.ServicesProvider.InjectServices(generic0, inst) end

---@nodiscard
---@generic TSvcInterface : Barotrauma.LuaCs.IService
---@param generic0 userdata
---@return System.Boolean
---@return TSvcInterface # service
function CS.Barotrauma.LuaCs.ServicesProvider.TryGetService(generic0) end

---@nodiscard
---@generic TSvcInterface : Barotrauma.LuaCs.IService
---@param generic0 userdata
---@return TSvcInterface
function CS.Barotrauma.LuaCs.ServicesProvider.GetService(generic0) end

---@nodiscard
---@generic TSvcInterface : Barotrauma.LuaCs.IService
---@param generic0 userdata
---@param name System.String
---@return System.Boolean
---@return TSvcInterface # service
function CS.Barotrauma.LuaCs.ServicesProvider.TryGetService(generic0, name) end

---@nodiscard
---@generic TSvc : Barotrauma.LuaCs.IService
---@param generic0 userdata
---@return System.Collections.Immutable.ImmutableArray<TSvc>
function CS.Barotrauma.LuaCs.ServicesProvider.GetAllServices(generic0) end

---@return Barotrauma.LuaCs.ServicesProvider
function CS.Barotrauma.LuaCs.ServicesProvider.__new() end

---@class Barotrauma.LuaCs.PerThreadLifetime: System.Object
---@field private _instance System.Threading.ThreadLocal<System.Object>
---@overload fun(): Barotrauma.LuaCs.PerThreadLifetime
CS.Barotrauma.LuaCs.PerThreadLifetime = {}

---@nodiscard
---@param createInstance fun(): System.Object
---@param scope LightInject.Scope
---@return System.Object
function CS.Barotrauma.LuaCs.PerThreadLifetime.GetInstance(createInstance, scope) end

---@return Barotrauma.LuaCs.PerThreadLifetime
function CS.Barotrauma.LuaCs.PerThreadLifetime.__new() end

---@class Barotrauma.LuaCs.SettingsFileParserService: System.Object, Barotrauma.LuaCs.IParserServiceOneToManyAsync<Barotrauma.LuaCs.Data.IConfigResourceInfo, Barotrauma.LuaCs.Data.IConfigInfo>, Barotrauma.LuaCs.IService, Barotrauma.LuaCs.IParserServiceOneToManyAsync<Barotrauma.LuaCs.Data.IConfigResourceInfo, Barotrauma.LuaCs.Data.IConfigProfileInfo>
---@field IsDisposed System.Boolean
---@field private _operationLock Barotrauma.LuaCs.AsyncReaderWriterLock
---@field private _isDisposed System.Int32
---@field private _storageService Barotrauma.LuaCs.IStorageService
---@overload fun(storageService: Barotrauma.LuaCs.IStorageService): Barotrauma.LuaCs.SettingsFileParserService
CS.Barotrauma.LuaCs.SettingsFileParserService = {}

function CS.Barotrauma.LuaCs.SettingsFileParserService.Dispose() end

---@private
---@nodiscard
---@async
---@overload fun(src: Barotrauma.LuaCs.Data.IConfigResourceInfo): System.Threading.Tasks.Task<FluentResults.Result<System.Collections.Immutable.ImmutableArray<Barotrauma.LuaCs.Data.IConfigProfileInfo>>>
---@param src Barotrauma.LuaCs.Data.IConfigResourceInfo
---@return System.Threading.Tasks.Task<FluentResults.Result<System.Collections.Immutable.ImmutableArray<Barotrauma.LuaCs.Data.IConfigInfo>>>
function CS.Barotrauma.LuaCs.SettingsFileParserService.TryParseResourcesAsync(src) end

---@param storageService Barotrauma.LuaCs.IStorageService
---@return Barotrauma.LuaCs.SettingsFileParserService
function CS.Barotrauma.LuaCs.SettingsFileParserService.__new(storageService) end

---@class Barotrauma.LuaCs.StorageService: System.Object, Barotrauma.LuaCs.IStorageService, Barotrauma.LuaCs.IService
---@field protected IsReadOperationAllowedEval fun(arg: System.String): System.Boolean
---@field protected IsWriteOperationAllowedEval fun(arg: System.String): System.Boolean
---@field IsDisposed System.Boolean
---@field UseCaching System.Boolean
---@field private _fsCache System.Collections.Concurrent.ConcurrentDictionary<System.String, OneOf.OneOf<System.Byte[], System.String, System.Xml.Linq.XDocument>>
---@field protected ConfigData Barotrauma.LuaCs.Data.IStorageServiceConfig
---@field protected OperationsLock Barotrauma.LuaCs.AsyncReaderWriterLock
---@field private _isReadOperationAllowedEval fun(arg: System.String): System.Boolean
---@field private _isWriteOperationAllowedEval fun(arg: System.String): System.Boolean
---@field private _isDisposed System.Int32
---@field private _useCaching System.Int32
---@overload fun(configData: Barotrauma.LuaCs.Data.IStorageServiceConfig): Barotrauma.LuaCs.StorageService
CS.Barotrauma.LuaCs.StorageService = {}

function CS.Barotrauma.LuaCs.StorageService.Dispose() end

function CS.Barotrauma.LuaCs.StorageService.PurgeCache() end

---@param absolutePath System.String
function CS.Barotrauma.LuaCs.StorageService.PurgeFileFromCache(absolutePath) end

---@param ... System.String
function CS.Barotrauma.LuaCs.StorageService.PurgeFilesFromCache(...) end

---@protected
---@nodiscard
---@param package Barotrauma.ContentPackage
---@param localFilePath System.String
---@return FluentResults.Result<System.String>
function CS.Barotrauma.LuaCs.StorageService.GetAbsolutePathForLocal(package, localFilePath) end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@param localFilePath System.String
---@return FluentResults.Result<System.Xml.Linq.XDocument>
function CS.Barotrauma.LuaCs.StorageService.LoadLocalXml(package, localFilePath) end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@param localFilePath System.String
---@return FluentResults.Result<System.Byte[]>
function CS.Barotrauma.LuaCs.StorageService.LoadLocalBinary(package, localFilePath) end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@param localFilePath System.String
---@return FluentResults.Result<System.String>
function CS.Barotrauma.LuaCs.StorageService.LoadLocalText(package, localFilePath) end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@param localFilePath System.String
---@param document System.Xml.Linq.XDocument
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.StorageService.SaveLocalXml(package, localFilePath, document) end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@param localFilePath System.String
---@param bytes System.Byte[]
---@return FluentResults.Result
---@return System.Byte[] # bytes
function CS.Barotrauma.LuaCs.StorageService.SaveLocalBinary(package, localFilePath, bytes) end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@param localFilePath System.String
---@param text System.String
---@return FluentResults.Result
---@return System.String # text
function CS.Barotrauma.LuaCs.StorageService.SaveLocalText(package, localFilePath, text) end

---@nodiscard
---@async
---@param package Barotrauma.ContentPackage
---@param localFilePath System.String
---@return System.Threading.Tasks.Task<FluentResults.Result<System.Xml.Linq.XDocument>>
function CS.Barotrauma.LuaCs.StorageService.LoadLocalXmlAsync(package, localFilePath) end

---@nodiscard
---@async
---@param package Barotrauma.ContentPackage
---@param localFilePath System.String
---@return System.Threading.Tasks.Task<FluentResults.Result<System.Byte[]>>
function CS.Barotrauma.LuaCs.StorageService.LoadLocalBinaryAsync(package, localFilePath) end

---@nodiscard
---@async
---@param package Barotrauma.ContentPackage
---@param localFilePath System.String
---@return System.Threading.Tasks.Task<FluentResults.Result<System.String>>
function CS.Barotrauma.LuaCs.StorageService.LoadLocalTextAsync(package, localFilePath) end

---@nodiscard
---@async
---@param package Barotrauma.ContentPackage
---@param localFilePath System.String
---@param document System.Xml.Linq.XDocument
---@return System.Threading.Tasks.Task<FluentResults.Result>
function CS.Barotrauma.LuaCs.StorageService.SaveLocalXmlAsync(package, localFilePath, document) end

---@nodiscard
---@async
---@param package Barotrauma.ContentPackage
---@param localFilePath System.String
---@param bytes System.Byte[]
---@return System.Threading.Tasks.Task<FluentResults.Result>
function CS.Barotrauma.LuaCs.StorageService.SaveLocalBinaryAsync(package, localFilePath, bytes) end

---@nodiscard
---@async
---@param package Barotrauma.ContentPackage
---@param localFilePath System.String
---@param text System.String
---@return System.Threading.Tasks.Task<FluentResults.Result>
function CS.Barotrauma.LuaCs.StorageService.SaveLocalTextAsync(package, localFilePath, text) end

---@private
---@nodiscard
---@param contentPath Barotrauma.ContentPath
---@return System.Boolean
function CS.Barotrauma.LuaCs.StorageService.IsPackagePathValid(contentPath) end

---@nodiscard
---@param filePath Barotrauma.ContentPath
---@return FluentResults.Result<System.Xml.Linq.XDocument>
function CS.Barotrauma.LuaCs.StorageService.LoadPackageXml(filePath) end

---@nodiscard
---@param filePath Barotrauma.ContentPath
---@return FluentResults.Result<System.Byte[]>
function CS.Barotrauma.LuaCs.StorageService.LoadPackageBinary(filePath) end

---@nodiscard
---@param filePath Barotrauma.ContentPath
---@return FluentResults.Result<System.String>
function CS.Barotrauma.LuaCs.StorageService.LoadPackageText(filePath) end

---@nodiscard
---@param filePaths System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPath>
---@return System.Collections.Immutable.ImmutableArray<System.ValueTuple<Barotrauma.ContentPath, FluentResults.Result<System.Xml.Linq.XDocument>>>
function CS.Barotrauma.LuaCs.StorageService.LoadPackageXmlFiles(filePaths) end

---@nodiscard
---@param filePaths System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPath>
---@return System.Collections.Immutable.ImmutableArray<System.ValueTuple<Barotrauma.ContentPath, FluentResults.Result<System.Byte[]>>>
function CS.Barotrauma.LuaCs.StorageService.LoadPackageBinaryFiles(filePaths) end

---@nodiscard
---@param filePaths System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPath>
---@return System.Collections.Immutable.ImmutableArray<System.ValueTuple<Barotrauma.ContentPath, FluentResults.Result<System.String>>>
function CS.Barotrauma.LuaCs.StorageService.LoadPackageTextFiles(filePaths) end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@param localSubfolder System.String
---@param regexFilter System.String
---@param searchRecursively System.Boolean
---@return FluentResults.Result<System.Collections.Immutable.ImmutableArray<System.String>>
function CS.Barotrauma.LuaCs.StorageService.FindFilesInPackage(package, localSubfolder, regexFilter, searchRecursively) end

---@nodiscard
---@async
---@param filePath Barotrauma.ContentPath
---@return System.Threading.Tasks.Task<FluentResults.Result<System.Xml.Linq.XDocument>>
function CS.Barotrauma.LuaCs.StorageService.LoadPackageXmlAsync(filePath) end

---@nodiscard
---@async
---@param filePath Barotrauma.ContentPath
---@return System.Threading.Tasks.Task<FluentResults.Result<System.Byte[]>>
function CS.Barotrauma.LuaCs.StorageService.LoadPackageBinaryAsync(filePath) end

---@nodiscard
---@async
---@param filePath Barotrauma.ContentPath
---@return System.Threading.Tasks.Task<FluentResults.Result<System.String>>
function CS.Barotrauma.LuaCs.StorageService.LoadPackageTextAsync(filePath) end

---@nodiscard
---@async
---@param filePaths System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPath>
---@return System.Threading.Tasks.Task<System.Collections.Immutable.ImmutableArray<System.ValueTuple<Barotrauma.ContentPath, FluentResults.Result<System.Xml.Linq.XDocument>>>>
function CS.Barotrauma.LuaCs.StorageService.LoadPackageXmlFilesAsync(filePaths) end

---@nodiscard
---@async
---@param filePaths System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPath>
---@return System.Threading.Tasks.Task<System.Collections.Immutable.ImmutableArray<System.ValueTuple<Barotrauma.ContentPath, FluentResults.Result<System.Byte[]>>>>
function CS.Barotrauma.LuaCs.StorageService.LoadPackageBinaryFilesAsync(filePaths) end

---@nodiscard
---@async
---@param filePaths System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPath>
---@return System.Threading.Tasks.Task<System.Collections.Immutable.ImmutableArray<System.ValueTuple<Barotrauma.ContentPath, FluentResults.Result<System.String>>>>
function CS.Barotrauma.LuaCs.StorageService.LoadPackageTextFilesAsync(filePaths) end

---@private
---@nodiscard
---@param filePath System.String
---@return FluentResults.Result<System.Xml.Linq.XDocument>
function CS.Barotrauma.LuaCs.StorageService.TryLoadXml(filePath) end

---@nodiscard
---@param filePath System.String
---@param encoding System.Text.Encoding
---@return FluentResults.Result<System.Xml.Linq.XDocument>
function CS.Barotrauma.LuaCs.StorageService.TryLoadXml(filePath, encoding) end

---@private
---@nodiscard
---@param filePath System.String
---@return FluentResults.Result<System.String>
function CS.Barotrauma.LuaCs.StorageService.TryLoadText(filePath) end

---@nodiscard
---@param filePath System.String
---@param encoding System.Text.Encoding
---@return FluentResults.Result<System.String>
function CS.Barotrauma.LuaCs.StorageService.TryLoadText(filePath, encoding) end

---@nodiscard
---@param filePath System.String
---@return FluentResults.Result<System.Byte[]>
function CS.Barotrauma.LuaCs.StorageService.TryLoadBinary(filePath) end

---@nodiscard
---@param filePath System.String
---@param document System.Xml.Linq.XDocument
---@param encoding? System.Text.Encoding
---@return FluentResults.Result
---@return System.Xml.Linq.XDocument # document
function CS.Barotrauma.LuaCs.StorageService.TrySaveXml(filePath, document, encoding) end

---@nodiscard
---@param filePath System.String
---@param text System.String
---@param encoding? System.Text.Encoding
---@return FluentResults.Result
---@return System.String # text
function CS.Barotrauma.LuaCs.StorageService.TrySaveText(filePath, text, encoding) end

---@nodiscard
---@param filePath System.String
---@param bytes System.Byte[]
---@return FluentResults.Result
---@return System.Byte[] # bytes
function CS.Barotrauma.LuaCs.StorageService.TrySaveBinary(filePath, bytes) end

---@nodiscard
---@param filePath System.String
---@return FluentResults.Result<System.Boolean>
function CS.Barotrauma.LuaCs.StorageService.FileExists(filePath) end

---@nodiscard
---@param directoryPath System.String
---@return FluentResults.Result<System.Boolean>
function CS.Barotrauma.LuaCs.StorageService.DirectoryExists(directoryPath) end

---@nodiscard
---@async
---@param filePath System.String
---@param encoding? System.Text.Encoding
---@return System.Threading.Tasks.Task<FluentResults.Result<System.Xml.Linq.XDocument>>
function CS.Barotrauma.LuaCs.StorageService.TryLoadXmlAsync(filePath, encoding) end

---@nodiscard
---@async
---@param filePath System.String
---@param encoding? System.Text.Encoding
---@return System.Threading.Tasks.Task<FluentResults.Result<System.String>>
function CS.Barotrauma.LuaCs.StorageService.TryLoadTextAsync(filePath, encoding) end

---@nodiscard
---@async
---@param filePath System.String
---@return System.Threading.Tasks.Task<FluentResults.Result<System.Byte[]>>
function CS.Barotrauma.LuaCs.StorageService.TryLoadBinaryAsync(filePath) end

---@nodiscard
---@async
---@param filePath System.String
---@param document System.Xml.Linq.XDocument
---@param encoding? System.Text.Encoding
---@return System.Threading.Tasks.Task<FluentResults.Result>
function CS.Barotrauma.LuaCs.StorageService.TrySaveXmlAsync(filePath, document, encoding) end

---@nodiscard
---@async
---@param filePath System.String
---@param text System.String
---@param encoding? System.Text.Encoding
---@return System.Threading.Tasks.Task<FluentResults.Result>
function CS.Barotrauma.LuaCs.StorageService.TrySaveTextAsync(filePath, text, encoding) end

---@nodiscard
---@async
---@param filePath System.String
---@param bytes System.Byte[]
---@return System.Threading.Tasks.Task<FluentResults.Result>
function CS.Barotrauma.LuaCs.StorageService.TrySaveBinaryAsync(filePath, bytes) end

---@private
---@nodiscard
---@async
---@param funcName System.String
---@param filepath System.String
---@param operation fun(): System.Threading.Tasks.Task<FluentResults.Result>
---@return System.Threading.Tasks.Task<FluentResults.Result>
function CS.Barotrauma.LuaCs.StorageService.IOExceptionsOperationRunnerAsync(funcName, filepath, operation) end

---@private
---@nodiscard
---@param funcName System.String
---@param filepath System.String
---@param operation fun(): FluentResults.Result
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.StorageService.IOExceptionsOperationRunner(funcName, filepath, operation) end

---@private
---@nodiscard
---@overload fun(funcName: System.String, localfp: System.String, package: Barotrauma.ContentPackage): FluentResults.Error
---@param funcName System.String
---@param localfp System.String
---@return FluentResults.Error
function CS.Barotrauma.LuaCs.StorageService.GetGeneralError(funcName, localfp) end

---@private
---@nodiscard
---@param package Barotrauma.ContentPackage
---@param localFilePath System.String
---@param bytes System.Byte[]
---@return FluentResults.Result
---@return System.Byte[] # bytes
function CS.Barotrauma.LuaCs.StorageService.SaveLocalBinary(package, localFilePath, bytes) end

---@private
---@nodiscard
---@param package Barotrauma.ContentPackage
---@param localFilePath System.String
---@param text System.String
---@return FluentResults.Result
---@return System.String # text
function CS.Barotrauma.LuaCs.StorageService.SaveLocalText(package, localFilePath, text) end

---@private
---@nodiscard
---@generic T
---@param generic0 userdata
---@param package Barotrauma.ContentPackage
---@param localFilePath System.String
---@param dataLoader fun(arg: System.String): FluentResults.Result<T>
---@return FluentResults.Result<T>
function CS.Barotrauma.LuaCs.StorageService.LoadLocalData(generic0, package, localFilePath, dataLoader) end

---@private
---@nodiscard
---@generic T
---@param generic0 userdata
---@param package Barotrauma.ContentPackage
---@param localFilePath System.String
---@param data T
---@param dataSaver fun(arg1: System.String, arg2: T): FluentResults.Result
---@return FluentResults.Result
---@return T # data
function CS.Barotrauma.LuaCs.StorageService.SaveLocalData(generic0, package, localFilePath, data, dataSaver) end

---@private
---@nodiscard
---@async
---@generic T
---@param generic0 userdata
---@param package Barotrauma.ContentPackage
---@param localFilePath System.String
---@param dataLoader fun(arg: System.String): System.Threading.Tasks.Task<FluentResults.Result<T>>
---@return System.Threading.Tasks.Task<FluentResults.Result<T>>
function CS.Barotrauma.LuaCs.StorageService.LoadLocalDataAsync(generic0, package, localFilePath, dataLoader) end

---@private
---@nodiscard
---@async
---@generic T
---@param generic0 userdata
---@param package Barotrauma.ContentPackage
---@param localFilePath System.String
---@param data T
---@param dataSaver fun(arg1: System.String, arg2: T): System.Threading.Tasks.Task<FluentResults.Result>
---@return System.Threading.Tasks.Task<FluentResults.Result>
function CS.Barotrauma.LuaCs.StorageService.SaveLocalDataAsync(generic0, package, localFilePath, data, dataSaver) end

---@private
---@nodiscard
---@generic T
---@param generic0 userdata
---@param contentPath Barotrauma.ContentPath
---@param dataLoader fun(arg: System.String): FluentResults.Result<T>
---@return FluentResults.Result<T>
function CS.Barotrauma.LuaCs.StorageService.LoadPackageData(generic0, contentPath, dataLoader) end

---@private
---@nodiscard
---@generic T
---@param generic0 userdata
---@param filePaths System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPath>
---@param dataLoader fun(arg: System.String): FluentResults.Result<T>
---@return System.Collections.Immutable.ImmutableArray<System.ValueTuple<Barotrauma.ContentPath, FluentResults.Result<T>>>
function CS.Barotrauma.LuaCs.StorageService.LoadPackageDataFiles(generic0, filePaths, dataLoader) end

---@private
---@nodiscard
---@async
---@generic T
---@param generic0 userdata
---@param contentPath Barotrauma.ContentPath
---@param dataLoader fun(arg: System.String): System.Threading.Tasks.Task<FluentResults.Result<T>>
---@return System.Threading.Tasks.Task<FluentResults.Result<T>>
function CS.Barotrauma.LuaCs.StorageService.LoadPackageDataAsync(generic0, contentPath, dataLoader) end

---@private
---@nodiscard
---@async
---@generic T
---@param generic0 userdata
---@param filePaths System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPath>
---@param dataLoader fun(arg: System.String): System.Threading.Tasks.Task<FluentResults.Result<T>>
---@return System.Threading.Tasks.Task<System.Collections.Immutable.ImmutableArray<System.ValueTuple<Barotrauma.ContentPath, FluentResults.Result<T>>>>
function CS.Barotrauma.LuaCs.StorageService.LoadPackageDataFilesAsync(generic0, filePaths, dataLoader) end

---@private
---@nodiscard
---@async
---@generic T
---@param generic0 userdata
---@param funcName System.String
---@param filepath System.String
---@param operation fun(): System.Threading.Tasks.Task<FluentResults.Result<T>>
---@return System.Threading.Tasks.Task<FluentResults.Result<T>>
function CS.Barotrauma.LuaCs.StorageService.IOExceptionsOperationRunnerAsync(generic0, funcName, filepath, operation) end

---@private
---@nodiscard
---@generic T
---@param generic0 userdata
---@param funcName System.String
---@param filepath System.String
---@param operation fun(): FluentResults.Result<T>
---@return FluentResults.Result<T>
function CS.Barotrauma.LuaCs.StorageService.IOExceptionsOperationRunner(generic0, funcName, filepath, operation) end

---@private
---@nodiscard
---@generic TReturn
---@generic TException : System.Exception
---@param generic0 userdata
---@param generic1 userdata
---@param exception TException
---@param package Barotrauma.ContentPackage
---@return FluentResults.Result<TReturn>
function CS.Barotrauma.LuaCs.StorageService.ReturnException(generic0, generic1, exception, package) end

---@private
---@nodiscard
---@generic TException : System.Exception
---@param generic0 userdata
---@param exception TException
---@param package Barotrauma.ContentPackage
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.StorageService.ReturnException(generic0, exception, package) end

---@private
---@nodiscard
---@generic TException : System.Exception
---@param generic0 userdata
---@param exception TException
---@param filePath System.String
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.StorageService.ReturnException(generic0, exception, filePath) end

---@param configData Barotrauma.LuaCs.Data.IStorageServiceConfig
---@return Barotrauma.LuaCs.StorageService
function CS.Barotrauma.LuaCs.StorageService.__new(configData) end

---@class Barotrauma.LuaCs.UpdatePriorityService: System.Object, Barotrauma.LuaCs.ISystem, Barotrauma.LuaCs.IReusableService, Barotrauma.LuaCs.IService
---@field IsDisposed System.Boolean
---@field MapEntityUpdateInterval System.Int32
---@field PoweredUpdateInterval System.Int32
---@field CharacterUpdateInterval System.Int32
---@field private _harmony HarmonyLib.Harmony
---@field private _game Barotrauma.LuaCs.LuaGame
---@field private _mapEntityUpdateInterval System.Int32
---@field private _poweredUpdateInterval System.Int32
---@field private _characterUpdateInterval System.Int32
---@field private _mapEntityUpdateTick System.Int32
---@field private _characterUpdateTick System.Int32
---@overload fun(game: Barotrauma.LuaCs.LuaGame): Barotrauma.LuaCs.UpdatePriorityService
CS.Barotrauma.LuaCs.UpdatePriorityService = {}

function CS.Barotrauma.LuaCs.UpdatePriorityService.ResetIntervals() end

---@private
---@nodiscard
---@param deltaTime System.Single
---@param cam Barotrauma.Camera
---@return System.Boolean
function CS.Barotrauma.LuaCs.UpdatePriorityService.MapEntity_UpdateAll_Pre(deltaTime, cam) end

---@private
---@nodiscard
---@param deltaTime System.Single
---@param cam Barotrauma.Camera
---@return System.Boolean
function CS.Barotrauma.LuaCs.UpdatePriorityService.Character_UpdateAll_Pre(deltaTime, cam) end

---@private
---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.LuaCs.UpdatePriorityService.CharacterUpdateAll(deltaTime, cam) end

---@nodiscard
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.UpdatePriorityService.Reset() end

function CS.Barotrauma.LuaCs.UpdatePriorityService.Dispose() end

---@param game Barotrauma.LuaCs.LuaGame
---@return Barotrauma.LuaCs.UpdatePriorityService
function CS.Barotrauma.LuaCs.UpdatePriorityService.__new(game) end

---@class Barotrauma.LuaCs.IAssemblyManagementService: Barotrauma.LuaCs.IPluginManagementService, Barotrauma.LuaCs.IReusableService, Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.IAssemblyManagementService = {}

---@nodiscard
---@param assemblyName OneOf.OneOf<System.Reflection.AssemblyName, System.String>
---@param excludedContexts System.Guid[]
---@return FluentResults.Result<System.Reflection.Assembly>
---@return System.Guid[] # excludedContexts
function CS.Barotrauma.LuaCs.IAssemblyManagementService.GetLoadedAssembly(assemblyName, excludedContexts) end

---@class Barotrauma.LuaCs.IConsoleCommandsService: Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.IConsoleCommandsService = {}

---@param name System.String
---@param help System.String
---@param onExecute fun(obj: System.String[])
---@param getValidArgs? fun(): (System.String[][])
---@param isCheat? System.Boolean
function CS.Barotrauma.LuaCs.IConsoleCommandsService.RegisterCommand(name, help, onExecute, getValidArgs, isCheat) end

---@param names System.String
---@param onExecute fun(obj: System.String[])
function CS.Barotrauma.LuaCs.IConsoleCommandsService.AssignOnExecute(names, onExecute) end

---@param name System.String
function CS.Barotrauma.LuaCs.IConsoleCommandsService.RemoveCommand(name) end

function CS.Barotrauma.LuaCs.IConsoleCommandsService.RemoveRegisteredCommands() end

---@class Barotrauma.LuaCs.IEventService: Barotrauma.LuaCs.IReusableService, Barotrauma.LuaCs.IService, Barotrauma.LuaCs.ILuaEventService, Barotrauma.LuaCs.ILuaSafeEventService, Barotrauma.LuaCs.ILuaService, Barotrauma.LuaCs.Compatibility.ILuaCsHook, Barotrauma.LuaCs.ILuaPatcher, Barotrauma.LuaCs.Compatibility.ILuaCsShim
CS.Barotrauma.LuaCs.IEventService = {}

function CS.Barotrauma.LuaCs.IEventService.ClearAllSubscribers() end

---@param eventService Barotrauma.LuaCs.IEventService
function CS.Barotrauma.LuaCs.IEventService.AddDispatcherEventService(eventService) end

---@param eventService Barotrauma.LuaCs.IEventService
function CS.Barotrauma.LuaCs.IEventService.RemoveDispatcherEventService(eventService) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param subscriber T
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.IEventService.Subscribe(generic0, subscriber) end

---@generic T : Barotrauma.LuaCs.Events.IEvent
---@param generic0 userdata
---@param subscriber T
function CS.Barotrauma.LuaCs.IEventService.Unsubscribe(generic0, subscriber) end

---@generic T : Barotrauma.LuaCs.Events.IEvent
---@param generic0 userdata
function CS.Barotrauma.LuaCs.IEventService.ClearAllEventSubscribers(generic0) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param action fun(obj: T)
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.IEventService.PublishEvent(generic0, action) end

---@class Barotrauma.LuaCs.IParserService<TSrc, TOut>: Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.IParserService = {}

---@nodiscard
---@generic TSrc
---@generic TOut
---@param src TSrc
---@return FluentResults.Result<TOut>
function CS.Barotrauma.LuaCs.IParserService.TryParseResource(src) end

---@nodiscard
---@generic TSrc
---@generic TOut
---@param sources System.Collections.Generic.IEnumerable<TSrc>
---@return System.Collections.Immutable.ImmutableArray<FluentResults.Result<TOut>>
function CS.Barotrauma.LuaCs.IParserService.TryParseResources(sources) end

---@class Barotrauma.LuaCs.IParserServiceAsync<TSrc, TOut>: Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.IParserServiceAsync = {}

---@nodiscard
---@async
---@generic TSrc
---@generic TOut
---@param src TSrc
---@return System.Threading.Tasks.Task<FluentResults.Result<TOut>>
function CS.Barotrauma.LuaCs.IParserServiceAsync.TryParseResourceAsync(src) end

---@nodiscard
---@async
---@generic TSrc
---@generic TOut
---@param sources System.Collections.Generic.IEnumerable<TSrc>
---@return System.Threading.Tasks.Task<System.Collections.Immutable.ImmutableArray<FluentResults.Result<TOut>>>
function CS.Barotrauma.LuaCs.IParserServiceAsync.TryParseResourcesAsync(sources) end

---@class Barotrauma.LuaCs.IParserServiceOneToManyAsync<TSrc, TOut>: Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.IParserServiceOneToManyAsync = {}

---@nodiscard
---@async
---@generic TSrc
---@generic TOut
---@param src TSrc
---@return System.Threading.Tasks.Task<FluentResults.Result<System.Collections.Immutable.ImmutableArray<TOut>>>
function CS.Barotrauma.LuaCs.IParserServiceOneToManyAsync.TryParseResourcesAsync(src) end

---@class Barotrauma.LuaCs.PendingLog: System.ValueType
---@field Message System.String
---@field Color Microsoft.Xna.Framework.Color | nil
---@field MessageType Barotrauma.Networking.ServerLog.MessageType
---@overload fun(Message: System.String, Color: Microsoft.Xna.Framework.Color | nil, MessageType: Barotrauma.Networking.ServerLog.MessageType): Barotrauma.LuaCs.PendingLog
CS.Barotrauma.LuaCs.PendingLog = {}

---@param Message System.String
---@param Color Microsoft.Xna.Framework.Color | nil
---@param MessageType Barotrauma.Networking.ServerLog.MessageType
---@return Barotrauma.LuaCs.PendingLog
function CS.Barotrauma.LuaCs.PendingLog.__new(Message, Color, MessageType) end

---@class Barotrauma.LuaCs.ILoggerSubscriber
CS.Barotrauma.LuaCs.ILoggerSubscriber = {}

---@param pendingLog Barotrauma.LuaCs.PendingLog
function CS.Barotrauma.LuaCs.ILoggerSubscriber.OnLog(pendingLog) end

---@class Barotrauma.LuaCs.ILoggerService: Barotrauma.LuaCs.IReusableService, Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.ILoggerService = {}

---@param subscriber Barotrauma.LuaCs.ILoggerSubscriber
function CS.Barotrauma.LuaCs.ILoggerService.Subscribe(subscriber) end

---@param subscriber Barotrauma.LuaCs.ILoggerSubscriber
function CS.Barotrauma.LuaCs.ILoggerService.Unsubscribe(subscriber) end

function CS.Barotrauma.LuaCs.ILoggerService.ProcessLogs() end

---@overload fun(ex: System.Exception, origin: Barotrauma.LuaCs.LuaCsMessageOrigin)
---@param exception System.Exception
---@param prefix? System.String
function CS.Barotrauma.LuaCs.ILoggerService.HandleException(exception, prefix) end

---@overload fun(message: System.String, origin: Barotrauma.LuaCs.LuaCsMessageOrigin)
---@param message System.String
function CS.Barotrauma.LuaCs.ILoggerService.LogError(message) end

---@param message System.String
function CS.Barotrauma.LuaCs.ILoggerService.LogWarning(message) end

---@param message System.String
---@param serverColor? Microsoft.Xna.Framework.Color | nil
---@param clientColor? Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.LuaCs.ILoggerService.LogMessage(message, serverColor, clientColor) end

---@param message System.String
---@param color? Microsoft.Xna.Framework.Color | nil
---@param messageType? Barotrauma.Networking.ServerLog.MessageType
function CS.Barotrauma.LuaCs.ILoggerService.Log(message, color, messageType) end

---@param result FluentResults.Result
function CS.Barotrauma.LuaCs.ILoggerService.LogResults(result) end

---@param message System.String
---@param color? Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.LuaCs.ILoggerService.LogDebug(message, color) end

---@param message System.String
function CS.Barotrauma.LuaCs.ILoggerService.LogDebugWarning(message) end

---@param message System.String
function CS.Barotrauma.LuaCs.ILoggerService.LogDebugError(message) end

---@enum Barotrauma.LuaCs.LuaCsMessageOrigin
CS.Barotrauma.LuaCs.LuaCsMessageOrigin = {
    LuaCs = 0,
    Unknown = 1,
    LuaMod = 2,
    CSharpMod = 3,
}

---@class Barotrauma.LuaCs.ILuaCsInfoProvider: Barotrauma.LuaCs.IService
---@field IsCsEnabled System.Boolean
---@field HideUserNamesInLogs System.Boolean
---@field UseCaching System.Boolean
---@field CurrentRunState Barotrauma.RunState
---@field LuaCsForBarotraumaPackage Barotrauma.ContentPackage
CS.Barotrauma.LuaCs.ILuaCsInfoProvider = {}

---@class Barotrauma.LuaCs.ILuaScriptManagementService: Barotrauma.LuaCs.IReusableService, Barotrauma.LuaCs.IService
---@field InternalScript MoonSharp.Interpreter.Script
CS.Barotrauma.LuaCs.ILuaScriptManagementService = {}

---@nodiscard
---@param tableName System.String
---@return System.Object
function CS.Barotrauma.LuaCs.ILuaScriptManagementService.GetGlobalTableValue(tableName) end

---@nodiscard
---@param code System.String
---@return FluentResults.Result<MoonSharp.Interpreter.DynValue>
function CS.Barotrauma.LuaCs.ILuaScriptManagementService.DoString(code) end

---@nodiscard
---@param luaFunction System.Object
---@param ... System.Object
---@return MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCs.ILuaScriptManagementService.CallFunctionSafe(luaFunction, ...) end

---@param useCaching System.Boolean
function CS.Barotrauma.LuaCs.ILuaScriptManagementService.SetCachingPolicy(useCaching) end

---@nodiscard
---@async
---@param resourcesInfo System.Collections.Immutable.ImmutableArray<Barotrauma.LuaCs.Data.ILuaScriptResourceInfo>
---@return System.Threading.Tasks.Task<FluentResults.Result>
function CS.Barotrauma.LuaCs.ILuaScriptManagementService.LoadScriptResourcesAsync(resourcesInfo) end

---@nodiscard
---@param executionOrder System.Collections.Immutable.ImmutableArray<Barotrauma.LuaCs.Data.ILuaScriptResourceInfo>
---@param enableSandbox System.Boolean
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.ILuaScriptManagementService.ExecuteLoadedScripts(executionOrder, enableSandbox) end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.ILuaScriptManagementService.DisposePackageResources(package) end

---@nodiscard
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.ILuaScriptManagementService.UnloadActiveScripts() end

---@nodiscard
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.ILuaScriptManagementService.DisposeAllPackageResources() end

---@class Barotrauma.LuaCs.IModConfigService: Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.IModConfigService = {}

---@nodiscard
---@async
---@param src Barotrauma.ContentPackage
---@return System.Threading.Tasks.Task<FluentResults.Result<Barotrauma.LuaCs.Data.IModConfigInfo>>
function CS.Barotrauma.LuaCs.IModConfigService.CreateConfigAsync(src) end

---@nodiscard
---@async
---@param src System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPackage>
---@return System.Threading.Tasks.Task<System.Collections.Immutable.ImmutableArray<System.ValueTuple<Barotrauma.ContentPackage, FluentResults.Result<Barotrauma.LuaCs.Data.IModConfigInfo>>>>
function CS.Barotrauma.LuaCs.IModConfigService.CreateConfigsAsync(src) end

---@alias Barotrauma.LuaCs.NetMessageReceived fun(netMessage: Barotrauma.Networking.IReadMessage)

---@class Barotrauma.LuaCs.INetworkingService: Barotrauma.LuaCs.IReusableService, Barotrauma.LuaCs.IService, Barotrauma.LuaCs.Compatibility.ILuaCsNetworking, Barotrauma.LuaCs.Compatibility.ILuaCsShim, Barotrauma.LuaCs.IEntityNetworkingService
---@field IsActive System.Boolean
---@field IsSynchronized System.Boolean
CS.Barotrauma.LuaCs.INetworkingService = {}

---@nodiscard
---@overload fun(netId: System.Guid): Barotrauma.Networking.IWriteMessage
---@param netId System.String
---@return Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.LuaCs.INetworkingService.Start(netId) end

---@overload fun(netId: System.Guid, action: (fun(netMessage: Barotrauma.Networking.IReadMessage)))
---@param netId System.String
---@param action fun(netMessage: Barotrauma.Networking.IReadMessage)
function CS.Barotrauma.LuaCs.INetworkingService.Receive(netId, action) end

---@param netMessage Barotrauma.Networking.IWriteMessage
---@param deliveryMethod? Barotrauma.Networking.DeliveryMethod
function CS.Barotrauma.LuaCs.INetworkingService.SendToServer(netMessage, deliveryMethod) end

---@class Barotrauma.LuaCs.IEntityNetworkingService
CS.Barotrauma.LuaCs.IEntityNetworkingService = {}

---@nodiscard
---@param var Barotrauma.LuaCs.INetworkSyncVar
---@return System.Guid
function CS.Barotrauma.LuaCs.IEntityNetworkingService.GetNetworkIdForInstance(var) end

---@param netVar Barotrauma.LuaCs.INetworkSyncVar
function CS.Barotrauma.LuaCs.IEntityNetworkingService.RegisterNetVar(netVar) end

---@param netVar Barotrauma.LuaCs.INetworkSyncVar
function CS.Barotrauma.LuaCs.IEntityNetworkingService.DeregisterNetVar(netVar) end

---@overload fun(netVar: Barotrauma.LuaCs.INetworkSyncVar, connection: Barotrauma.Networking.NetworkConnection)
---@param netVar Barotrauma.LuaCs.INetworkSyncVar
function CS.Barotrauma.LuaCs.IEntityNetworkingService.SendNetVar(netVar) end

---@class Barotrauma.LuaCs.IPackageManagementService: Barotrauma.LuaCs.IReusableService, Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.IPackageManagementService = {}

---@nodiscard
---@param name System.String
---@return System.Boolean
---@return Barotrauma.ContentPackage # package
function CS.Barotrauma.LuaCs.IPackageManagementService.TryGetLoadedPackageByName(name) end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.IPackageManagementService.LoadPackageInfo(package) end

---@nodiscard
---@param packages System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPackage>
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.IPackageManagementService.LoadPackagesInfo(packages) end

---@nodiscard
---@param executionOrder System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPackage>
---@param executeCsAssemblies System.Boolean
---@param enableLuaSandbox System.Boolean
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.IPackageManagementService.ExecuteLoadedPackages(executionOrder, executeCsAssemblies, enableLuaSandbox) end

---@nodiscard
---@param packages System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPackage>
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.IPackageManagementService.SyncLoadedPackagesList(packages) end

---@nodiscard
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.IPackageManagementService.StopRunningPackages() end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.IPackageManagementService.UnloadPackage(package) end

---@nodiscard
---@param packages System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPackage>
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.IPackageManagementService.UnloadPackages(packages) end

---@nodiscard
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.IPackageManagementService.UnloadAllPackages() end

---@nodiscard
---@return System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPackage>
function CS.Barotrauma.LuaCs.IPackageManagementService.GetAllLoadedPackages() end

---@nodiscard
---@return System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPackage>
function CS.Barotrauma.LuaCs.IPackageManagementService.GetLoadedUnrestrictedPackages() end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@return System.Boolean
function CS.Barotrauma.LuaCs.IPackageManagementService.IsPackageRunning(package) end

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.LuaCs.IPackageManagementService.IsAnyPackageLoaded() end

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.LuaCs.IPackageManagementService.IsAnyPackageRunning() end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@return System.Boolean
function CS.Barotrauma.LuaCs.IPackageManagementService.PackageContainsAnyRunnableResource(package) end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@return FluentResults.Result<Barotrauma.LuaCs.Data.IModConfigInfo>
function CS.Barotrauma.LuaCs.IPackageManagementService.GetModConfigForPackage(package) end

---@class Barotrauma.LuaCs.IPluginManagementService: Barotrauma.LuaCs.IReusableService, Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.IPluginManagementService = {}

---@nodiscard
---@param typeName System.String
---@param isByRefType? System.Boolean
---@param includeInterfaces? System.Boolean
---@param includeDefaultContext? System.Boolean
---@return System.Type
function CS.Barotrauma.LuaCs.IPluginManagementService.GetType(typeName, isByRefType, includeInterfaces, includeDefaultContext) end

---@nodiscard
---@param executionOrder System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPackage>
---@param excludeAlreadyRunningPackages? System.Boolean
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.IPluginManagementService.ActivatePluginInstances(executionOrder, excludeAlreadyRunningPackages) end

---@nodiscard
---@param resources System.Collections.Immutable.ImmutableArray<Barotrauma.LuaCs.Data.IAssemblyResourceInfo>
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.IPluginManagementService.LoadAssemblyResources(resources) end

---@nodiscard
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.IPluginManagementService.UnloadManagedAssemblies() end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param includeInterfaces? System.Boolean
---@param includeAbstractTypes? System.Boolean
---@param includeDefaultContext? System.Boolean
---@return FluentResults.Result<System.Collections.Immutable.ImmutableArray<System.Type>>
function CS.Barotrauma.LuaCs.IPluginManagementService.GetImplementingTypes(generic0, includeInterfaces, includeAbstractTypes, includeDefaultContext) end

---@nodiscard
---@generic TPlugin
---@param generic0 userdata
---@return System.Boolean
---@return Barotrauma.ContentPackage # ownerPackage
function CS.Barotrauma.LuaCs.IPluginManagementService.TryGetPackageForPlugin(generic0) end

---@class Barotrauma.LuaCs.IPluginService: Barotrauma.LuaCs.IReusableService, Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.IPluginService = {}

---@nodiscard
---@param friendlyName System.String
---@return System.Boolean
function CS.Barotrauma.LuaCs.IPluginService.IsAssemblyLoaded(friendlyName) end

---@nodiscard
---@param newState Barotrauma.LuaCs.PluginRunState
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.IPluginService.AdvancePluginStates(newState) end

---@nodiscard
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.IPluginService.DisposePlugins() end

---@nodiscard
---@return Barotrauma.LuaCs.PluginRunState
function CS.Barotrauma.LuaCs.IPluginService.GetPluginRunState() end

---@nodiscard
---@generic T : Barotrauma.LuaCs.IAssemblyPlugin
---@param generic0 userdata
---@param assemblyResourcesInfo System.Collections.Generic.IEnumerable<Barotrauma.LuaCs.Data.IAssemblyResourceInfo>
---@param injectServices System.Boolean
---@return FluentResults.Result
---@return System.Collections.Immutable.ImmutableArray<T> # typeInstances
function CS.Barotrauma.LuaCs.IPluginService.LoadAndInstanceTypes(generic0, assemblyResourcesInfo, injectServices) end

---@nodiscard
---@generic T : Barotrauma.LuaCs.IAssemblyPlugin
---@param generic0 userdata
---@return FluentResults.Result<System.Collections.Immutable.ImmutableArray<T>>
function CS.Barotrauma.LuaCs.IPluginService.GetLoadedPluginTypesInPackage(generic0) end

---@enum Barotrauma.LuaCs.PluginRunState
CS.Barotrauma.LuaCs.PluginRunState = {
    Instanced = 0,
    PreInitialization = 1,
    Initialized = 2,
    LoadingCompleted = 3,
    Disposed = 4,
}

---@class Barotrauma.LuaCs.ISafeStorageService: Barotrauma.LuaCs.IStorageService, Barotrauma.LuaCs.IService, Barotrauma.LuaCs.ISafeStorageValidation
CS.Barotrauma.LuaCs.ISafeStorageService = {}

---@class Barotrauma.LuaCs.ISafeStorageValidation
CS.Barotrauma.LuaCs.ISafeStorageValidation = {}

---@nodiscard
---@param path System.String
---@param readOnly System.Boolean
---@param checkWhitelistOnly? System.Boolean
---@return System.Boolean
function CS.Barotrauma.LuaCs.ISafeStorageValidation.IsFileAccessible(path, readOnly, checkWhitelistOnly) end

---@param path System.String
---@param readOnly? System.Boolean
function CS.Barotrauma.LuaCs.ISafeStorageValidation.AddFileToWhitelist(path, readOnly) end

---@param paths System.Collections.Immutable.ImmutableArray<System.String>
---@param readOnly? System.Boolean
function CS.Barotrauma.LuaCs.ISafeStorageValidation.AddFilesToWhitelist(paths, readOnly) end

---@param path System.String
function CS.Barotrauma.LuaCs.ISafeStorageValidation.RemoveFileFromAllWhitelists(path) end

---@nodiscard
---@param filePaths System.Collections.Immutable.ImmutableArray<System.String>
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.ISafeStorageValidation.SetReadOnlyWhitelist(filePaths) end

---@nodiscard
---@param filePaths System.Collections.Immutable.ImmutableArray<System.String>
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.ISafeStorageValidation.SetReadWriteWhitelist(filePaths) end

function CS.Barotrauma.LuaCs.ISafeStorageValidation.ClearAllWhitelists() end

---@class Barotrauma.LuaCs.ISystem: Barotrauma.LuaCs.IReusableService, Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.ISystem = {}

---@class Barotrauma.LuaCs.IReusableService: Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.IReusableService = {}

---@nodiscard
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.IReusableService.Reset() end

---@class Barotrauma.LuaCs.IService
---@field IsDisposed System.Boolean
CS.Barotrauma.LuaCs.IService = {}

---@overload fun(service: Barotrauma.LuaCs.IService)
function CS.Barotrauma.LuaCs.IService.CheckDisposed() end

---@class Barotrauma.LuaCs.IServicesProvider
CS.Barotrauma.LuaCs.IServicesProvider = {}

function CS.Barotrauma.LuaCs.IServicesProvider.CompileAndRun() end

function CS.Barotrauma.LuaCs.IServicesProvider.DisposeAndReset() end

---@generic TSvcInterface : Barotrauma.LuaCs.IService
---@generic TService : Barotrauma.LuaCs.IService
---@param generic0 userdata
---@param generic1 userdata
---@param lifetime Barotrauma.LuaCs.ServiceLifetime
---@param lifetimeInstance? LightInject.ILifetime
function CS.Barotrauma.LuaCs.IServicesProvider.RegisterServiceType(generic0, generic1, lifetime, lifetimeInstance) end

---@generic TSvcInterface : Barotrauma.LuaCs.IService
---@generic TService : Barotrauma.LuaCs.IService
---@param generic0 userdata
---@param generic1 userdata
---@param name System.String
---@param lifetime Barotrauma.LuaCs.ServiceLifetime
---@param lifetimeInstance? LightInject.ILifetime
function CS.Barotrauma.LuaCs.IServicesProvider.RegisterServiceType(generic0, generic1, name, lifetime, lifetimeInstance) end

---@generic TSvcInterface : Barotrauma.LuaCs.IService
---@param generic0 userdata
---@param factory fun(arg: LightInject.ServiceContainer): TSvcInterface
function CS.Barotrauma.LuaCs.IServicesProvider.RegisterServiceResolver(generic0, factory) end

---@generic T : userdata
---@param generic0 userdata
---@param inst T
function CS.Barotrauma.LuaCs.IServicesProvider.InjectServices(generic0, inst) end

---@nodiscard
---@generic TSvcInterface : Barotrauma.LuaCs.IService
---@param generic0 userdata
---@return System.Boolean
---@return TSvcInterface # service
function CS.Barotrauma.LuaCs.IServicesProvider.TryGetService(generic0) end

---@nodiscard
---@generic TSvcInterface : Barotrauma.LuaCs.IService
---@param generic0 userdata
---@return TSvcInterface
function CS.Barotrauma.LuaCs.IServicesProvider.GetService(generic0) end

---@nodiscard
---@generic TSvcInterface : Barotrauma.LuaCs.IService
---@param generic0 userdata
---@param name System.String
---@return System.Boolean
---@return TSvcInterface # service
function CS.Barotrauma.LuaCs.IServicesProvider.TryGetService(generic0, name) end

---@nodiscard
---@generic TSvc : Barotrauma.LuaCs.IService
---@param generic0 userdata
---@return System.Collections.Immutable.ImmutableArray<TSvc>
function CS.Barotrauma.LuaCs.IServicesProvider.GetAllServices(generic0) end

---@enum Barotrauma.LuaCs.ServiceLifetime
CS.Barotrauma.LuaCs.ServiceLifetime = {
    Transient = 0,
    Singleton = 1,
    PerThread = 2,
    Invalid = 3,
    Custom = 4,
}

---@class Barotrauma.LuaCs.IStorageService: Barotrauma.LuaCs.IService
---@field UseCaching System.Boolean
CS.Barotrauma.LuaCs.IStorageService = {}

function CS.Barotrauma.LuaCs.IStorageService.PurgeCache() end

---@param absolutePath System.String
function CS.Barotrauma.LuaCs.IStorageService.PurgeFileFromCache(absolutePath) end

---@param ... System.String
function CS.Barotrauma.LuaCs.IStorageService.PurgeFilesFromCache(...) end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@param localFilePath System.String
---@return FluentResults.Result<System.Xml.Linq.XDocument>
function CS.Barotrauma.LuaCs.IStorageService.LoadLocalXml(package, localFilePath) end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@param localFilePath System.String
---@return FluentResults.Result<System.Byte[]>
function CS.Barotrauma.LuaCs.IStorageService.LoadLocalBinary(package, localFilePath) end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@param localFilePath System.String
---@return FluentResults.Result<System.String>
function CS.Barotrauma.LuaCs.IStorageService.LoadLocalText(package, localFilePath) end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@param localFilePath System.String
---@param document System.Xml.Linq.XDocument
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.IStorageService.SaveLocalXml(package, localFilePath, document) end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@param localFilePath System.String
---@param bytes System.Byte[]
---@return FluentResults.Result
---@return System.Byte[] # bytes
function CS.Barotrauma.LuaCs.IStorageService.SaveLocalBinary(package, localFilePath, bytes) end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@param localFilePath System.String
---@param text System.String
---@return FluentResults.Result
---@return System.String # text
function CS.Barotrauma.LuaCs.IStorageService.SaveLocalText(package, localFilePath, text) end

---@nodiscard
---@async
---@param package Barotrauma.ContentPackage
---@param localFilePath System.String
---@return System.Threading.Tasks.Task<FluentResults.Result<System.Xml.Linq.XDocument>>
function CS.Barotrauma.LuaCs.IStorageService.LoadLocalXmlAsync(package, localFilePath) end

---@nodiscard
---@async
---@param package Barotrauma.ContentPackage
---@param localFilePath System.String
---@return System.Threading.Tasks.Task<FluentResults.Result<System.Byte[]>>
function CS.Barotrauma.LuaCs.IStorageService.LoadLocalBinaryAsync(package, localFilePath) end

---@nodiscard
---@async
---@param package Barotrauma.ContentPackage
---@param localFilePath System.String
---@return System.Threading.Tasks.Task<FluentResults.Result<System.String>>
function CS.Barotrauma.LuaCs.IStorageService.LoadLocalTextAsync(package, localFilePath) end

---@nodiscard
---@async
---@param package Barotrauma.ContentPackage
---@param localFilePath System.String
---@param document System.Xml.Linq.XDocument
---@return System.Threading.Tasks.Task<FluentResults.Result>
function CS.Barotrauma.LuaCs.IStorageService.SaveLocalXmlAsync(package, localFilePath, document) end

---@nodiscard
---@async
---@param package Barotrauma.ContentPackage
---@param localFilePath System.String
---@param bytes System.Byte[]
---@return System.Threading.Tasks.Task<FluentResults.Result>
function CS.Barotrauma.LuaCs.IStorageService.SaveLocalBinaryAsync(package, localFilePath, bytes) end

---@nodiscard
---@async
---@param package Barotrauma.ContentPackage
---@param localFilePath System.String
---@param text System.String
---@return System.Threading.Tasks.Task<FluentResults.Result>
function CS.Barotrauma.LuaCs.IStorageService.SaveLocalTextAsync(package, localFilePath, text) end

---@nodiscard
---@param filePath Barotrauma.ContentPath
---@return FluentResults.Result<System.Xml.Linq.XDocument>
function CS.Barotrauma.LuaCs.IStorageService.LoadPackageXml(filePath) end

---@nodiscard
---@param filePath Barotrauma.ContentPath
---@return FluentResults.Result<System.Byte[]>
function CS.Barotrauma.LuaCs.IStorageService.LoadPackageBinary(filePath) end

---@nodiscard
---@param filePath Barotrauma.ContentPath
---@return FluentResults.Result<System.String>
function CS.Barotrauma.LuaCs.IStorageService.LoadPackageText(filePath) end

---@nodiscard
---@param filePaths System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPath>
---@return System.Collections.Immutable.ImmutableArray<System.ValueTuple<Barotrauma.ContentPath, FluentResults.Result<System.Xml.Linq.XDocument>>>
function CS.Barotrauma.LuaCs.IStorageService.LoadPackageXmlFiles(filePaths) end

---@nodiscard
---@param filePaths System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPath>
---@return System.Collections.Immutable.ImmutableArray<System.ValueTuple<Barotrauma.ContentPath, FluentResults.Result<System.Byte[]>>>
function CS.Barotrauma.LuaCs.IStorageService.LoadPackageBinaryFiles(filePaths) end

---@nodiscard
---@param filePaths System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPath>
---@return System.Collections.Immutable.ImmutableArray<System.ValueTuple<Barotrauma.ContentPath, FluentResults.Result<System.String>>>
function CS.Barotrauma.LuaCs.IStorageService.LoadPackageTextFiles(filePaths) end

---@nodiscard
---@param package Barotrauma.ContentPackage
---@param localSubfolder System.String
---@param regexFilter System.String
---@param searchRecursively System.Boolean
---@return FluentResults.Result<System.Collections.Immutable.ImmutableArray<System.String>>
function CS.Barotrauma.LuaCs.IStorageService.FindFilesInPackage(package, localSubfolder, regexFilter, searchRecursively) end

---@nodiscard
---@async
---@param filePath Barotrauma.ContentPath
---@return System.Threading.Tasks.Task<FluentResults.Result<System.Xml.Linq.XDocument>>
function CS.Barotrauma.LuaCs.IStorageService.LoadPackageXmlAsync(filePath) end

---@nodiscard
---@async
---@param filePath Barotrauma.ContentPath
---@return System.Threading.Tasks.Task<FluentResults.Result<System.Byte[]>>
function CS.Barotrauma.LuaCs.IStorageService.LoadPackageBinaryAsync(filePath) end

---@nodiscard
---@async
---@param filePath Barotrauma.ContentPath
---@return System.Threading.Tasks.Task<FluentResults.Result<System.String>>
function CS.Barotrauma.LuaCs.IStorageService.LoadPackageTextAsync(filePath) end

---@nodiscard
---@async
---@param filePaths System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPath>
---@return System.Threading.Tasks.Task<System.Collections.Immutable.ImmutableArray<System.ValueTuple<Barotrauma.ContentPath, FluentResults.Result<System.Xml.Linq.XDocument>>>>
function CS.Barotrauma.LuaCs.IStorageService.LoadPackageXmlFilesAsync(filePaths) end

---@nodiscard
---@async
---@param filePaths System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPath>
---@return System.Threading.Tasks.Task<System.Collections.Immutable.ImmutableArray<System.ValueTuple<Barotrauma.ContentPath, FluentResults.Result<System.Byte[]>>>>
function CS.Barotrauma.LuaCs.IStorageService.LoadPackageBinaryFilesAsync(filePaths) end

---@nodiscard
---@async
---@param filePaths System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPath>
---@return System.Threading.Tasks.Task<System.Collections.Immutable.ImmutableArray<System.ValueTuple<Barotrauma.ContentPath, FluentResults.Result<System.String>>>>
function CS.Barotrauma.LuaCs.IStorageService.LoadPackageTextFilesAsync(filePaths) end

---@nodiscard
---@param filePath System.String
---@param encoding? System.Text.Encoding
---@return FluentResults.Result<System.Xml.Linq.XDocument>
function CS.Barotrauma.LuaCs.IStorageService.TryLoadXml(filePath, encoding) end

---@nodiscard
---@param filePath System.String
---@param encoding? System.Text.Encoding
---@return FluentResults.Result<System.String>
function CS.Barotrauma.LuaCs.IStorageService.TryLoadText(filePath, encoding) end

---@nodiscard
---@param filePath System.String
---@return FluentResults.Result<System.Byte[]>
function CS.Barotrauma.LuaCs.IStorageService.TryLoadBinary(filePath) end

---@nodiscard
---@param filePath System.String
---@param document System.Xml.Linq.XDocument
---@param encoding? System.Text.Encoding
---@return FluentResults.Result
---@return System.Xml.Linq.XDocument # document
function CS.Barotrauma.LuaCs.IStorageService.TrySaveXml(filePath, document, encoding) end

---@nodiscard
---@param filePath System.String
---@param text System.String
---@param encoding? System.Text.Encoding
---@return FluentResults.Result
---@return System.String # text
function CS.Barotrauma.LuaCs.IStorageService.TrySaveText(filePath, text, encoding) end

---@nodiscard
---@param filePath System.String
---@param bytes System.Byte[]
---@return FluentResults.Result
---@return System.Byte[] # bytes
function CS.Barotrauma.LuaCs.IStorageService.TrySaveBinary(filePath, bytes) end

---@nodiscard
---@param filePath System.String
---@return FluentResults.Result<System.Boolean>
function CS.Barotrauma.LuaCs.IStorageService.FileExists(filePath) end

---@nodiscard
---@param directoryPath System.String
---@return FluentResults.Result<System.Boolean>
function CS.Barotrauma.LuaCs.IStorageService.DirectoryExists(directoryPath) end

---@nodiscard
---@async
---@param filePath System.String
---@param encoding? System.Text.Encoding
---@return System.Threading.Tasks.Task<FluentResults.Result<System.Xml.Linq.XDocument>>
function CS.Barotrauma.LuaCs.IStorageService.TryLoadXmlAsync(filePath, encoding) end

---@nodiscard
---@async
---@param filePath System.String
---@param encoding? System.Text.Encoding
---@return System.Threading.Tasks.Task<FluentResults.Result<System.String>>
function CS.Barotrauma.LuaCs.IStorageService.TryLoadTextAsync(filePath, encoding) end

---@nodiscard
---@async
---@param filePath System.String
---@return System.Threading.Tasks.Task<FluentResults.Result<System.Byte[]>>
function CS.Barotrauma.LuaCs.IStorageService.TryLoadBinaryAsync(filePath) end

---@nodiscard
---@async
---@param filePath System.String
---@param document System.Xml.Linq.XDocument
---@param encoding? System.Text.Encoding
---@return System.Threading.Tasks.Task<FluentResults.Result>
function CS.Barotrauma.LuaCs.IStorageService.TrySaveXmlAsync(filePath, document, encoding) end

---@nodiscard
---@async
---@param filePath System.String
---@param text System.String
---@param encoding? System.Text.Encoding
---@return System.Threading.Tasks.Task<FluentResults.Result>
function CS.Barotrauma.LuaCs.IStorageService.TrySaveTextAsync(filePath, text, encoding) end

---@nodiscard
---@async
---@param filePath System.String
---@param bytes System.Byte[]
---@return System.Threading.Tasks.Task<FluentResults.Result>
function CS.Barotrauma.LuaCs.IStorageService.TrySaveBinaryAsync(filePath, bytes) end

---@class Barotrauma.LuaCs.IDefaultLuaRegistrar: Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.IDefaultLuaRegistrar = {}

function CS.Barotrauma.LuaCs.IDefaultLuaRegistrar.RegisterAll() end

---@class Barotrauma.LuaCs.DefaultLuaRegistrar: System.Object, Barotrauma.LuaCs.IDefaultLuaRegistrar, Barotrauma.LuaCs.IService
---@field IsDisposed System.Boolean
---@field private _userDataService Barotrauma.LuaCs.ILuaUserDataService
---@field private _safeUserDataService Barotrauma.LuaCs.ISafeLuaUserDataService
---@field private _loggerService Barotrauma.LuaCs.ILoggerService
---@overload fun(loggerService: Barotrauma.LuaCs.ILoggerService, userDataService: Barotrauma.LuaCs.ILuaUserDataService, safeUserDataService: Barotrauma.LuaCs.ISafeLuaUserDataService): Barotrauma.LuaCs.DefaultLuaRegistrar
CS.Barotrauma.LuaCs.DefaultLuaRegistrar = {}

---@private
function CS.Barotrauma.LuaCs.DefaultLuaRegistrar.ApplyRestrictions() end

---@private
function CS.Barotrauma.LuaCs.DefaultLuaRegistrar.RegisterShared() end

---@private
function CS.Barotrauma.LuaCs.DefaultLuaRegistrar.RegisterClient() end

function CS.Barotrauma.LuaCs.DefaultLuaRegistrar.RegisterAll() end

function CS.Barotrauma.LuaCs.DefaultLuaRegistrar.Dispose() end

---@param loggerService Barotrauma.LuaCs.ILoggerService
---@param userDataService Barotrauma.LuaCs.ILuaUserDataService
---@param safeUserDataService Barotrauma.LuaCs.ISafeLuaUserDataService
---@return Barotrauma.LuaCs.DefaultLuaRegistrar
function CS.Barotrauma.LuaCs.DefaultLuaRegistrar.__new(loggerService, userDataService, safeUserDataService) end

---@class Barotrauma.LuaCs.ILuaConfigService: Barotrauma.LuaCs.ILuaService, Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.ILuaConfigService = {}

---@nodiscard
---@param setting Barotrauma.LuaCs.Data.ISettingBase
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.ILuaConfigService.LoadSavedValueForConfig(setting) end

---@nodiscard
---@param setting Barotrauma.LuaCs.Data.ISettingBase
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.ILuaConfigService.SaveConfigValue(setting) end

---@nodiscard
---@generic T : Barotrauma.LuaCs.Data.ISettingBase
---@param generic0 userdata
---@param package Barotrauma.ContentPackage
---@param internalName System.String
---@return System.Boolean
---@return T # instance
function CS.Barotrauma.LuaCs.ILuaConfigService.TryGetConfig(generic0, package, internalName) end

---@class Barotrauma.LuaCs.ILuaDataService: Barotrauma.LuaCs.ILuaService, Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.ILuaDataService = {}

---@class Barotrauma.LuaCs.ILuaSafeEventService: Barotrauma.LuaCs.ILuaService, Barotrauma.LuaCs.IService, Barotrauma.LuaCs.Compatibility.ILuaCsHook, Barotrauma.LuaCs.ILuaPatcher, Barotrauma.LuaCs.IReusableService, Barotrauma.LuaCs.Compatibility.ILuaCsShim
CS.Barotrauma.LuaCs.ILuaSafeEventService = {}

---@param eventName System.String
---@param identifier System.String
function CS.Barotrauma.LuaCs.ILuaSafeEventService.Unsubscribe(eventName, identifier) end

---@generic T
---@param generic0 userdata
---@param identifier System.String
---@param callbacks System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
function CS.Barotrauma.LuaCs.ILuaSafeEventService.Subscribe(generic0, identifier, callbacks) end

---@generic T
---@param generic0 userdata
---@param subscriberRunner fun(...: System.Object): System.Object
function CS.Barotrauma.LuaCs.ILuaSafeEventService.PublishLuaEvent(generic0, subscriberRunner) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param luaEventName System.String
---@param targetMethod System.String
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.ILuaSafeEventService.RegisterLuaEventAlias(generic0, luaEventName, targetMethod) end

---@class Barotrauma.LuaCs.ILuaEventService: Barotrauma.LuaCs.ILuaSafeEventService, Barotrauma.LuaCs.ILuaService, Barotrauma.LuaCs.IService, Barotrauma.LuaCs.Compatibility.ILuaCsHook, Barotrauma.LuaCs.ILuaPatcher, Barotrauma.LuaCs.IReusableService, Barotrauma.LuaCs.Compatibility.ILuaCsShim
CS.Barotrauma.LuaCs.ILuaEventService = {}

---@class Barotrauma.LuaCs.ILuaNetworkingService: Barotrauma.LuaCs.ILuaService, Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.ILuaNetworkingService = {}

---@class Barotrauma.LuaCs.ILuaPackageManagementService: Barotrauma.LuaCs.ILuaService, Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.ILuaPackageManagementService = {}

---@class Barotrauma.LuaCs.ILuaPackageService: Barotrauma.LuaCs.ILuaService, Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.ILuaPackageService = {}

---@class Barotrauma.LuaCs.ILuaPatcher: Barotrauma.LuaCs.IReusableService, Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.ILuaPatcher = {}

---@nodiscard
---@overload fun(identifier: System.String, className: System.String, methodName: System.String, patch: (fun(instance: System.Object, ptable: Barotrauma.LuaCs.LuaPatcherService.ParameterTable): MoonSharp.Interpreter.DynValue), hookType?: Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType): System.String
---@overload fun(className: System.String, methodName: System.String, parameterTypes: System.String[], patch: (fun(instance: System.Object, ptable: Barotrauma.LuaCs.LuaPatcherService.ParameterTable): MoonSharp.Interpreter.DynValue), hookType?: Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType): System.String
---@overload fun(identifier: System.String, className: System.String, methodName: System.String, parameterTypes: System.String[], patch: (fun(instance: System.Object, ptable: Barotrauma.LuaCs.LuaPatcherService.ParameterTable): MoonSharp.Interpreter.DynValue), hookType?: Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType): System.String
---@param className System.String
---@param methodName System.String
---@param patch fun(instance: System.Object, ptable: Barotrauma.LuaCs.LuaPatcherService.ParameterTable): MoonSharp.Interpreter.DynValue
---@param hookType? Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType
---@return System.String
function CS.Barotrauma.LuaCs.ILuaPatcher.Patch(className, methodName, patch, hookType) end

---@nodiscard
---@overload fun(identifier: System.String, className: System.String, methodName: System.String, parameterTypes: System.String[], hookType: Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType): System.Boolean
---@param identifier System.String
---@param className System.String
---@param methodName System.String
---@param hookType Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType
---@return System.Boolean
function CS.Barotrauma.LuaCs.ILuaPatcher.RemovePatch(identifier, className, methodName, hookType) end

---@overload fun(identifier: System.String, method: System.Reflection.MethodBase, patch: (fun(self: System.Object, args: System.Collections.Generic.Dictionary<System.String, System.Object>): System.Object), hookType?: Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType, owner?: Barotrauma.LuaCs.IAssemblyPlugin)
---@overload fun(identifier: System.String, className: System.String, methodName: System.String, patch: (fun(self: System.Object, args: System.Collections.Generic.Dictionary<System.String, System.Object>): System.Object), hookMethodType?: Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType)
---@overload fun(className: System.String, methodName: System.String, parameterNames: System.String[], patch: (fun(self: System.Object, args: System.Collections.Generic.Dictionary<System.String, System.Object>): System.Object), hookMethodType?: Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType)
---@overload fun(identifier: System.String, className: System.String, methodName: System.String, parameterNames: System.String[], patch: (fun(self: System.Object, args: System.Collections.Generic.Dictionary<System.String, System.Object>): System.Object), hookMethodType?: Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType)
---@param className System.String
---@param methodName System.String
---@param patch fun(self: System.Object, args: System.Collections.Generic.Dictionary<System.String, System.Object>): System.Object
---@param hookMethodType? Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType
function CS.Barotrauma.LuaCs.ILuaPatcher.HookMethod(className, methodName, patch, hookMethodType) end

---@class Barotrauma.LuaCs.ILuaScriptLoader: Barotrauma.LuaCs.IService, Barotrauma.LuaCs.ISafeStorageValidation
CS.Barotrauma.LuaCs.ILuaScriptLoader = {}

function CS.Barotrauma.LuaCs.ILuaScriptLoader.ClearCaches() end

---@param useCaching System.Boolean
function CS.Barotrauma.LuaCs.ILuaScriptLoader.SetCachingPolicy(useCaching) end

---@nodiscard
---@async
---@param resourceInfos System.Collections.Immutable.ImmutableArray<Barotrauma.LuaCs.Data.ILuaScriptResourceInfo>
---@return System.Threading.Tasks.Task<FluentResults.Result<System.Collections.Immutable.ImmutableArray<System.ValueTuple<Barotrauma.ContentPath, FluentResults.Result<System.String>>>>>
function CS.Barotrauma.LuaCs.ILuaScriptLoader.CacheResourcesAsync(resourceInfos) end

---@class Barotrauma.LuaCs.ILuaService: Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.ILuaService = {}

---@class Barotrauma.LuaCs.LuaGame: System.Object, Barotrauma.LuaCs.IReusableService, Barotrauma.LuaCs.IService
---@field IsSingleplayer System.Boolean
---@field IsMultiplayer System.Boolean
---@field SaveFolder System.String
---@field Client Barotrauma.Networking.GameClient
---@field Paused System.Boolean
---@field SessionId System.Byte
---@field MyID System.Byte
---@field ActiveChatMode Barotrauma.ChatMode
---@field ChatBox Barotrauma.ChatBox
---@field SoundManager Barotrauma.Sounds.SoundManager
---@field LightManager Barotrauma.Lights.LightManager
---@field SubEditorScreen Barotrauma.SubEditorScreen
---@field MainMenuScreen Barotrauma.MainMenuScreen
---@field ParticleManager Barotrauma.Particles.ParticleManager
---@field IsSubEditor System.Boolean
---@field ServerSettings Barotrauma.Networking.ServerSettings
---@field RespawnManager Barotrauma.Networking.RespawnManager
---@field Commands System.Collections.Generic.List<Barotrauma.DebugConsole.Command>
---@field MapEntityUpdateInterval System.Int32
---@field GapUpdateInterval System.Int32
---@field PoweredUpdateInterval System.Int32
---@field CharacterUpdateInterval System.Int32
---@field RoundStarted System.Boolean
---@field GameSession Barotrauma.GameSession
---@field NetLobbyScreen Barotrauma.NetLobbyScreen
---@field GameScreen Barotrauma.GameScreen
---@field World FarseerPhysics.Dynamics.World
---@field Peer Barotrauma.Networking.ClientPeer
---@field IsDisposed System.Boolean
---@field ForceVoice System.Boolean | nil
---@field ForceLocalVoice System.Boolean | nil
---@field Settings MoonSharp.Interpreter.DynValue
---@field allowWifiChat System.Boolean
---@field overrideTraitors System.Boolean
---@field overrideRespawnSub System.Boolean
---@field overrideSignalRadio System.Boolean
---@field disableSpamFilter System.Boolean
---@field disableDisconnectCharacter System.Boolean
---@field private enableControlHusk System.Boolean
---@field UpdatePriorityItems System.Collections.Generic.HashSet<Barotrauma.Item>
---@field UpdatePriorityCharacters System.Collections.Generic.HashSet<Barotrauma.Character>
---@field private pendingPriorityChanges System.Collections.Generic.List<System.ValueTuple<Barotrauma.LuaCs.LuaGame.PriorityOp, Barotrauma.Entity>>
---@field private _consoleCommands Barotrauma.LuaCs.IConsoleCommandsService
---@field private ControlHuskRef fun(instance?: Barotrauma.AfflictionPrefabHusk): System.Boolean
---@overload fun(consoleCommands: Barotrauma.LuaCs.IConsoleCommandsService): Barotrauma.LuaCs.LuaGame
CS.Barotrauma.LuaCs.LuaGame = {}

---@param item Barotrauma.Item
function CS.Barotrauma.LuaCs.LuaGame.AddPriorityItem(item) end

---@param item Barotrauma.Item
function CS.Barotrauma.LuaCs.LuaGame.RemovePriorityItem(item) end

function CS.Barotrauma.LuaCs.LuaGame.ClearPriorityItem() end

---@param character Barotrauma.Character
function CS.Barotrauma.LuaCs.LuaGame.AddPriorityCharacter(character) end

---@param character Barotrauma.Character
function CS.Barotrauma.LuaCs.LuaGame.RemovePriorityCharacter(character) end

function CS.Barotrauma.LuaCs.LuaGame.ClearPriorityCharacter() end

---@package
function CS.Barotrauma.LuaCs.LuaGame.ApplyPendingPriorityChanges() end

---@param o System.Boolean
function CS.Barotrauma.LuaCs.LuaGame.OverrideTraitors(o) end

---@param o System.Boolean
function CS.Barotrauma.LuaCs.LuaGame.OverrideRespawnSub(o) end

---@param o System.Boolean
function CS.Barotrauma.LuaCs.LuaGame.AllowWifiChat(o) end

---@param o System.Boolean
function CS.Barotrauma.LuaCs.LuaGame.OverrideSignalRadio(o) end

---@param o System.Boolean
function CS.Barotrauma.LuaCs.LuaGame.DisableSpamFilter(o) end

---@param o System.Boolean
function CS.Barotrauma.LuaCs.LuaGame.DisableDisconnectCharacter(o) end

---@param o System.Boolean
function CS.Barotrauma.LuaCs.LuaGame.EnableControlHusk(o) end

---@param pos Microsoft.Xna.Framework.Vector2
---@param range? System.Single
---@param force? System.Single
---@param damage? System.Single
---@param structureDamage? System.Single
---@param itemDamage? System.Single
---@param empStrength? System.Single
---@param ballastFloraStrength? System.Single
function CS.Barotrauma.LuaCs.LuaGame.Explode(pos, range, force, damage, structureDamage, itemDamage, empStrength, ballastFloraStrength) end

---@nodiscard
---@param name System.String
---@param pos Microsoft.Xna.Framework.Vector2
---@param inventory? System.Boolean
---@param character? Barotrauma.Character
---@return System.String
function CS.Barotrauma.LuaCs.LuaGame.SpawnItem(name, pos, inventory, character) end

---@nodiscard
---@return Barotrauma.ContentPackage[]
function CS.Barotrauma.LuaCs.LuaGame.GetEnabledContentPackages() end

---@nodiscard
---@param itemNameOrId System.String
---@return Barotrauma.ItemPrefab
function CS.Barotrauma.LuaCs.LuaGame.GetItemPrefab(itemNameOrId) end

---@nodiscard
---@return Barotrauma.Submarine
function CS.Barotrauma.LuaCs.LuaGame.GetRespawnSub() end

---@nodiscard
---@param sub Barotrauma.Submarine
---@return Barotrauma.Items.Components.Steering
function CS.Barotrauma.LuaCs.LuaGame.GetSubmarineSteering(sub) end

---@nodiscard
---@param item Barotrauma.Item
---@return Barotrauma.Items.Components.WifiComponent
function CS.Barotrauma.LuaCs.LuaGame.GetWifiComponent(item) end

---@nodiscard
---@param item Barotrauma.Item
---@return Barotrauma.Items.Components.LightComponent
function CS.Barotrauma.LuaCs.LuaGame.GetLightComponent(item) end

---@nodiscard
---@param item Barotrauma.Item
---@return Barotrauma.Items.Components.CustomInterface
function CS.Barotrauma.LuaCs.LuaGame.GetCustomInterface(item) end

---@nodiscard
---@param item Barotrauma.Item
---@return Barotrauma.Items.Components.Fabricator
function CS.Barotrauma.LuaCs.LuaGame.GetFabricatorComponent(item) end

---@nodiscard
---@param item Barotrauma.Item
---@return Barotrauma.Items.Components.Holdable
function CS.Barotrauma.LuaCs.LuaGame.GetHoldableComponent(item) end

---@param command System.String
function CS.Barotrauma.LuaCs.LuaGame.ExecuteCommand(command) end

---@nodiscard
---@param value System.String
---@param stepsTaken? System.Int32
---@param sender? Barotrauma.Character
---@param source? Barotrauma.Item
---@param power? System.Single
---@param strength? System.Single
---@return Barotrauma.Items.Components.Signal
function CS.Barotrauma.LuaCs.LuaGame.CreateSignal(value, stepsTaken, sender, source, power, strength) end

---@param name System.String
function CS.Barotrauma.LuaCs.LuaGame.RemoveCommand(name) end

---@overload fun(name: System.String, help: System.String, onExecute: (fun(...: System.Object)), getValidArgs?: (fun(...: System.Object): System.Object), isCheat?: System.Boolean)
---@param name System.String
---@param onExecute fun(...: System.Object)
---@param getValidArgs? fun(...: System.Object): System.Object
---@param isCheat? System.Boolean
function CS.Barotrauma.LuaCs.LuaGame.AddCommand(name, onExecute, getValidArgs, isCheat) end

---@param names System.String
---@param onExecute System.Object
function CS.Barotrauma.LuaCs.LuaGame.AssignOnExecute(names, onExecute) end

---@param path System.String
function CS.Barotrauma.LuaCs.LuaGame.SaveGame(path) end

---@param path System.String
function CS.Barotrauma.LuaCs.LuaGame.LoadGame(path) end

function CS.Barotrauma.LuaCs.LuaGame.Stop() end

---@nodiscard
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.LuaGame.Reset() end

function CS.Barotrauma.LuaCs.LuaGame.Dispose() end

---@param consoleCommands Barotrauma.LuaCs.IConsoleCommandsService
---@return Barotrauma.LuaCs.LuaGame
function CS.Barotrauma.LuaCs.LuaGame.__new(consoleCommands) end

---@class Barotrauma.LuaCs.LuaPatcherService: System.Object, Barotrauma.LuaCs.ILuaPatcher, Barotrauma.LuaCs.IReusableService, Barotrauma.LuaCs.IService
---@field IsDisposed System.Boolean
---@field private compatHookPrefixMethods System.Collections.Generic.Dictionary<System.Int64, System.Collections.Generic.HashSet<System.ValueTuple<System.String, fun(self: System.Object, args: System.Collections.Generic.Dictionary<System.String, System.Object>): System.Object>>>
---@field private compatHookPostfixMethods System.Collections.Generic.Dictionary<System.Int64, System.Collections.Generic.HashSet<System.ValueTuple<System.String, fun(self: System.Object, args: System.Collections.Generic.Dictionary<System.String, System.Object>): System.Object>>>
---@field private harmony HarmonyLib.Harmony
---@field private patchModuleBuilder System.Lazy<System.Reflection.Emit.ModuleBuilder>
---@field private registeredPatches System.Collections.Generic.Dictionary<Barotrauma.LuaCs.LuaPatcherService.MethodKey, Barotrauma.LuaCs.LuaPatcherService.PatchedMethod>
---@field private instance Barotrauma.LuaCs.LuaPatcherService
---@field private _miHookLuaCsPatchPrefix System.Reflection.MethodInfo
---@field private _miHookLuaCsPatchPostfix System.Reflection.MethodInfo
---@field private _miHookLuaCsPatchRetPrefix System.Reflection.MethodInfo
---@field private _miHookLuaCsPatchRetPostfix System.Reflection.MethodInfo
---@field private prohibitedHooks System.String[]
---@field private sandboxAllowedPatchAssemblies System.Reflection.Assembly[]
---@field private InvalidIdentifierCharsRegex System.Text.RegularExpressions.Regex
---@field private FIELD_LUACS System.String
---@overload fun(): Barotrauma.LuaCs.LuaPatcherService
CS.Barotrauma.LuaCs.LuaPatcherService = {}

---@private
---@param __originalMethod System.Reflection.MethodBase
---@param __args System.Object[]
---@param __instance System.Object
---@param hookType Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType
---@return nil
---@return System.Object # result
function CS.Barotrauma.LuaCs.LuaPatcherService._hookLuaCsPatch(__originalMethod, __args, __instance, hookType) end

---@private
---@nodiscard
---@param __originalMethod System.Reflection.MethodBase
---@param __args System.Object[]
---@param __instance System.Object
---@return System.Boolean
function CS.Barotrauma.LuaCs.LuaPatcherService.HookLuaCsPatchPrefix(__originalMethod, __args, __instance) end

---@private
---@param __originalMethod System.Reflection.MethodBase
---@param __args System.Object[]
---@param __instance System.Object
function CS.Barotrauma.LuaCs.LuaPatcherService.HookLuaCsPatchPostfix(__originalMethod, __args, __instance) end

---@private
---@nodiscard
---@param __originalMethod System.Reflection.MethodBase
---@param __args System.Object[]
---@param __result System.Object
---@param __instance System.Object
---@return System.Boolean
---@return System.Object # __result
function CS.Barotrauma.LuaCs.LuaPatcherService.HookLuaCsPatchRetPrefix(__originalMethod, __args, __result, __instance) end

---@private
---@param __originalMethod System.Reflection.MethodBase
---@param __args System.Object[]
---@param __result System.Object
---@param __instance System.Object
---@return nil
---@return System.Object # __result
function CS.Barotrauma.LuaCs.LuaPatcherService.HookLuaCsPatchRetPostfix(__originalMethod, __args, __result, __instance) end

---@overload fun(identifier: System.String, method: System.Reflection.MethodBase, patch: (fun(self: System.Object, args: System.Collections.Generic.Dictionary<System.String, System.Object>): System.Object), hookType?: Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType, owner?: Barotrauma.LuaCs.IAssemblyPlugin)
---@overload fun(identifier: System.String, className: System.String, methodName: System.String, patch: (fun(self: System.Object, args: System.Collections.Generic.Dictionary<System.String, System.Object>): System.Object), hookMethodType?: Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType)
---@overload fun(className: System.String, methodName: System.String, parameterNames: System.String[], patch: (fun(self: System.Object, args: System.Collections.Generic.Dictionary<System.String, System.Object>): System.Object), hookMethodType?: Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType)
---@overload fun(identifier: System.String, className: System.String, methodName: System.String, parameterNames: System.String[], patch: (fun(self: System.Object, args: System.Collections.Generic.Dictionary<System.String, System.Object>): System.Object), hookMethodType?: Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType)
---@param className System.String
---@param methodName System.String
---@param patch fun(self: System.Object, args: System.Collections.Generic.Dictionary<System.String, System.Object>): System.Object
---@param hookMethodType? Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType
function CS.Barotrauma.LuaCs.LuaPatcherService.HookMethod(className, methodName, patch, hookMethodType) end

---@param identifier System.String
---@param method System.Reflection.MethodBase
---@param hookType? Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType
function CS.Barotrauma.LuaCs.LuaPatcherService.UnhookMethod(identifier, method, hookType) end

---@protected
---@param identifier System.String
---@param className System.String
---@param methodName System.String
---@param parameterNames System.String[]
---@param hookType? Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType
function CS.Barotrauma.LuaCs.LuaPatcherService.UnhookMethod(identifier, className, methodName, parameterNames, hookType) end

---@private
---@param method System.Reflection.MethodBase
function CS.Barotrauma.LuaCs.LuaPatcherService.ValidatePatchTarget(method) end

---@private
---@nodiscard
---@param identifier System.String
---@return System.String
function CS.Barotrauma.LuaCs.LuaPatcherService.NormalizeIdentifier(identifier) end

---@private
---@nodiscard
---@return System.Reflection.Emit.ModuleBuilder
function CS.Barotrauma.LuaCs.LuaPatcherService.CreateModuleBuilder() end

---@private
---@nodiscard
---@param className System.String
---@param methodName System.String
---@param parameters System.String[]
---@return System.Reflection.MethodBase
function CS.Barotrauma.LuaCs.LuaPatcherService.ResolveMethod(className, methodName, parameters) end

---@private
---@nodiscard
---@param candidates System.Collections.Generic.IEnumerable<System.Reflection.MethodBase>
---@param className System.String
---@param methodName System.String
---@return System.Reflection.MethodBase
function CS.Barotrauma.LuaCs.LuaPatcherService.PickOverload(candidates, className, methodName) end

---@private
---@nodiscard
---@param identifier System.String
---@param original System.Reflection.MethodBase
---@param hookType Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType
---@return System.Reflection.MethodInfo
function CS.Barotrauma.LuaCs.LuaPatcherService.CreateDynamicHarmonyPatch(identifier, original, hookType) end

---@private
---@nodiscard
---@param identifier System.String
---@param method System.Reflection.MethodBase
---@param patch fun(instance: System.Object, ptable: Barotrauma.LuaCs.LuaPatcherService.ParameterTable): MoonSharp.Interpreter.DynValue
---@param hookType? Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType
---@return System.String
function CS.Barotrauma.LuaCs.LuaPatcherService.Patch(identifier, method, patch, hookType) end

---@nodiscard
---@overload fun(identifier: System.String, className: System.String, methodName: System.String, patch: (fun(instance: System.Object, ptable: Barotrauma.LuaCs.LuaPatcherService.ParameterTable): MoonSharp.Interpreter.DynValue), hookType?: Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType): System.String
---@overload fun(className: System.String, methodName: System.String, parameterTypes: System.String[], patch: (fun(instance: System.Object, ptable: Barotrauma.LuaCs.LuaPatcherService.ParameterTable): MoonSharp.Interpreter.DynValue), hookType?: Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType): System.String
---@overload fun(identifier: System.String, className: System.String, methodName: System.String, parameterTypes: System.String[], patch: (fun(instance: System.Object, ptable: Barotrauma.LuaCs.LuaPatcherService.ParameterTable): MoonSharp.Interpreter.DynValue), hookType?: Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType): System.String
---@param className System.String
---@param methodName System.String
---@param patch fun(instance: System.Object, ptable: Barotrauma.LuaCs.LuaPatcherService.ParameterTable): MoonSharp.Interpreter.DynValue
---@param hookType? Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType
---@return System.String
function CS.Barotrauma.LuaCs.LuaPatcherService.Patch(className, methodName, patch, hookType) end

---@private
---@nodiscard
---@param identifier System.String
---@param method System.Reflection.MethodBase
---@param hookType Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType
---@return System.Boolean
function CS.Barotrauma.LuaCs.LuaPatcherService.RemovePatch(identifier, method, hookType) end

---@nodiscard
---@overload fun(identifier: System.String, className: System.String, methodName: System.String, parameterTypes: System.String[], hookType: Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType): System.Boolean
---@param identifier System.String
---@param className System.String
---@param methodName System.String
---@param hookType Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType
---@return System.Boolean
function CS.Barotrauma.LuaCs.LuaPatcherService.RemovePatch(identifier, className, methodName, hookType) end

---@private
function CS.Barotrauma.LuaCs.LuaPatcherService.ClearAll() end

function CS.Barotrauma.LuaCs.LuaPatcherService.Dispose() end

---@nodiscard
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.LuaPatcherService.Reset() end

---@return Barotrauma.LuaCs.LuaPatcherService
function CS.Barotrauma.LuaCs.LuaPatcherService.__new() end

---@class Barotrauma.LuaCs.LuaScriptLoader: MoonSharp.Interpreter.Loaders.ScriptLoaderBase, Barotrauma.LuaCs.ILuaScriptLoader, Barotrauma.LuaCs.IService, Barotrauma.LuaCs.ISafeStorageValidation
---@field IsDisposed System.Boolean
---@field private _storageService Barotrauma.LuaCs.ISafeStorageService
---@field private _loggerService System.Lazy<Barotrauma.LuaCs.ILoggerService>
---@field private _isDisposed System.Int32
---@overload fun(storageService: Barotrauma.LuaCs.ISafeStorageService, loggerService: System.Lazy<Barotrauma.LuaCs.ILoggerService>): Barotrauma.LuaCs.LuaScriptLoader
CS.Barotrauma.LuaCs.LuaScriptLoader = {}

---@nodiscard
---@param file System.String
---@param globalContext MoonSharp.Interpreter.Table
---@return System.Object
function CS.Barotrauma.LuaCs.LuaScriptLoader.LoadFile(file, globalContext) end

function CS.Barotrauma.LuaCs.LuaScriptLoader.ClearCaches() end

---@param useCaching System.Boolean
function CS.Barotrauma.LuaCs.LuaScriptLoader.SetCachingPolicy(useCaching) end

---@nodiscard
---@async
---@param resourceInfos System.Collections.Immutable.ImmutableArray<Barotrauma.LuaCs.Data.ILuaScriptResourceInfo>
---@return System.Threading.Tasks.Task<FluentResults.Result<System.Collections.Immutable.ImmutableArray<System.ValueTuple<Barotrauma.ContentPath, FluentResults.Result<System.String>>>>>
function CS.Barotrauma.LuaCs.LuaScriptLoader.CacheResourcesAsync(resourceInfos) end

---@nodiscard
---@param file System.String
---@return System.Boolean
function CS.Barotrauma.LuaCs.LuaScriptLoader.ScriptFileExists(file) end

---@private
---@param message System.String
---@param result? FluentResults.Result
function CS.Barotrauma.LuaCs.LuaScriptLoader.UnsafeLogErrors(message, result) end

function CS.Barotrauma.LuaCs.LuaScriptLoader.Dispose() end

---@nodiscard
---@param path System.String
---@param readOnly System.Boolean
---@param checkWhitelistOnly? System.Boolean
---@return System.Boolean
function CS.Barotrauma.LuaCs.LuaScriptLoader.IsFileAccessible(path, readOnly, checkWhitelistOnly) end

---@param path System.String
---@param readOnly? System.Boolean
function CS.Barotrauma.LuaCs.LuaScriptLoader.AddFileToWhitelist(path, readOnly) end

---@param paths System.Collections.Immutable.ImmutableArray<System.String>
---@param readOnly? System.Boolean
function CS.Barotrauma.LuaCs.LuaScriptLoader.AddFilesToWhitelist(paths, readOnly) end

---@param path System.String
function CS.Barotrauma.LuaCs.LuaScriptLoader.RemoveFileFromAllWhitelists(path) end

---@nodiscard
---@param filePaths System.Collections.Immutable.ImmutableArray<System.String>
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.LuaScriptLoader.SetReadOnlyWhitelist(filePaths) end

---@nodiscard
---@param filePaths System.Collections.Immutable.ImmutableArray<System.String>
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.LuaScriptLoader.SetReadWriteWhitelist(filePaths) end

function CS.Barotrauma.LuaCs.LuaScriptLoader.ClearAllWhitelists() end

---@param storageService Barotrauma.LuaCs.ISafeStorageService
---@param loggerService System.Lazy<Barotrauma.LuaCs.ILoggerService>
---@return Barotrauma.LuaCs.LuaScriptLoader
function CS.Barotrauma.LuaCs.LuaScriptLoader.__new(storageService, loggerService) end

---@class Barotrauma.LuaCs.ILuaUserDataService: Barotrauma.LuaCs.IReusableService, Barotrauma.LuaCs.IService
---@field Descriptors System.Collections.Generic.IReadOnlyDictionary<System.String, MoonSharp.Interpreter.Interop.IUserDataDescriptor>
CS.Barotrauma.LuaCs.ILuaUserDataService = {}

---@nodiscard
---@param typeName System.String
---@return MoonSharp.Interpreter.Interop.IUserDataDescriptor
function CS.Barotrauma.LuaCs.ILuaUserDataService.RegisterType(typeName) end

---@param typeName System.String
function CS.Barotrauma.LuaCs.ILuaUserDataService.RegisterExtensionType(typeName) end

---@nodiscard
---@param typeName System.String
---@return System.Boolean
function CS.Barotrauma.LuaCs.ILuaUserDataService.IsRegistered(typeName) end

---@param typeName System.String
---@param deleteHistory? System.Boolean
function CS.Barotrauma.LuaCs.ILuaUserDataService.UnregisterType(typeName, deleteHistory) end

---@nodiscard
---@param typeName System.String
---@return System.Object
function CS.Barotrauma.LuaCs.ILuaUserDataService.CreateStatic(typeName) end

---@nodiscard
---@param obj System.Object
---@param typeName System.String
---@return System.Boolean
function CS.Barotrauma.LuaCs.ILuaUserDataService.IsTargetType(obj, typeName) end

---@nodiscard
---@param obj System.Object
---@return System.String
function CS.Barotrauma.LuaCs.ILuaUserDataService.TypeOf(obj) end

---@nodiscard
---@param typeName System.String
---@return System.Object
function CS.Barotrauma.LuaCs.ILuaUserDataService.CreateEnumTable(typeName) end

---@param IUUD MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param fieldName System.String
function CS.Barotrauma.LuaCs.ILuaUserDataService.MakeFieldAccessible(IUUD, fieldName) end

---@param IUUD MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param methodName System.String
---@param parameters? System.String[]
function CS.Barotrauma.LuaCs.ILuaUserDataService.MakeMethodAccessible(IUUD, methodName, parameters) end

---@param IUUD MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param propertyName System.String
function CS.Barotrauma.LuaCs.ILuaUserDataService.MakePropertyAccessible(IUUD, propertyName) end

---@param IUUD MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param methodName System.String
---@param __function__ System.Object
function CS.Barotrauma.LuaCs.ILuaUserDataService.AddMethod(IUUD, methodName, __function__) end

---@param IUUD MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param fieldName System.String
---@param value MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCs.ILuaUserDataService.AddField(IUUD, fieldName, value) end

---@param IUUD MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param memberName System.String
function CS.Barotrauma.LuaCs.ILuaUserDataService.RemoveMember(IUUD, memberName) end

---@nodiscard
---@param obj System.Object
---@param memberName System.String
---@return System.Boolean
function CS.Barotrauma.LuaCs.ILuaUserDataService.HasMember(obj, memberName) end

---@nodiscard
---@param scriptObject MoonSharp.Interpreter.DynValue
---@param desiredTypeDescriptor MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@return MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCs.ILuaUserDataService.CreateUserDataFromDescriptor(scriptObject, desiredTypeDescriptor) end

---@nodiscard
---@param scriptObject MoonSharp.Interpreter.DynValue
---@param desiredType System.Type
---@return MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCs.ILuaUserDataService.CreateUserDataFromType(scriptObject, desiredType) end

---@param userdata System.Object
function CS.Barotrauma.LuaCs.ILuaUserDataService.AddCallMetaTable(userdata) end

---@class Barotrauma.LuaCs.LuaUserDataService: System.Object, Barotrauma.LuaCs.ILuaUserDataService, Barotrauma.LuaCs.IReusableService, Barotrauma.LuaCs.IService
---@field IsDisposed System.Boolean
---@field Descriptors System.Collections.Generic.IReadOnlyDictionary<System.String, MoonSharp.Interpreter.Interop.IUserDataDescriptor>
---@field private descriptors System.Collections.Concurrent.ConcurrentDictionary<System.String, MoonSharp.Interpreter.Interop.IUserDataDescriptor>
---@field private _pluginManagementService Barotrauma.LuaCs.IPluginManagementService
---@field [System.String] MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@overload fun(pluginManagementService: Barotrauma.LuaCs.IPluginManagementService): Barotrauma.LuaCs.LuaUserDataService
CS.Barotrauma.LuaCs.LuaUserDataService = {}

---@private
---@nodiscard
---@param typeName System.String
---@return System.Type
function CS.Barotrauma.LuaCs.LuaUserDataService.GetType(typeName) end

---@nodiscard
---@param typeName System.String
---@return MoonSharp.Interpreter.Interop.IUserDataDescriptor
function CS.Barotrauma.LuaCs.LuaUserDataService.RegisterType(typeName) end

---@param typeName System.String
function CS.Barotrauma.LuaCs.LuaUserDataService.RegisterExtensionType(typeName) end

---@nodiscard
---@param typeName System.String
---@return System.Boolean
function CS.Barotrauma.LuaCs.LuaUserDataService.IsRegistered(typeName) end

---@param typeName System.String
---@param deleteHistory? System.Boolean
function CS.Barotrauma.LuaCs.LuaUserDataService.UnregisterType(typeName, deleteHistory) end

---@nodiscard
---@param obj System.Object
---@param typeName System.String
---@return System.Boolean
function CS.Barotrauma.LuaCs.LuaUserDataService.IsTargetType(obj, typeName) end

---@nodiscard
---@param obj System.Object
---@return System.String
function CS.Barotrauma.LuaCs.LuaUserDataService.TypeOf(obj) end

---@nodiscard
---@param typeName System.String
---@return System.Object
function CS.Barotrauma.LuaCs.LuaUserDataService.CreateEnumTable(typeName) end

---@nodiscard
---@param typeName System.String
---@return System.Object
function CS.Barotrauma.LuaCs.LuaUserDataService.CreateStatic(typeName) end

---@private
---@nodiscard
---@param type System.Type
---@param fieldName System.String
---@return System.Reflection.FieldInfo
function CS.Barotrauma.LuaCs.LuaUserDataService.FindFieldRecursively(type, fieldName) end

---@param IUUD MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param fieldName System.String
function CS.Barotrauma.LuaCs.LuaUserDataService.MakeFieldAccessible(IUUD, fieldName) end

---@private
---@nodiscard
---@param type System.Type
---@param methodName System.String
---@param types? System.Type[]
---@return System.Reflection.MethodInfo
function CS.Barotrauma.LuaCs.LuaUserDataService.FindMethodRecursively(type, methodName, types) end

---@param IUUD MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param methodName System.String
---@param parameters? System.String[]
function CS.Barotrauma.LuaCs.LuaUserDataService.MakeMethodAccessible(IUUD, methodName, parameters) end

---@private
---@nodiscard
---@param type System.Type
---@param propertyName System.String
---@return System.Reflection.PropertyInfo
function CS.Barotrauma.LuaCs.LuaUserDataService.FindPropertyRecursively(type, propertyName) end

---@param IUUD MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param propertyName System.String
function CS.Barotrauma.LuaCs.LuaUserDataService.MakePropertyAccessible(IUUD, propertyName) end

---@param IUUD MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param methodName System.String
---@param __function__ System.Object
function CS.Barotrauma.LuaCs.LuaUserDataService.AddMethod(IUUD, methodName, __function__) end

---@param IUUD MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param fieldName System.String
---@param value MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCs.LuaUserDataService.AddField(IUUD, fieldName, value) end

---@param IUUD MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param memberName System.String
function CS.Barotrauma.LuaCs.LuaUserDataService.RemoveMember(IUUD, memberName) end

---@nodiscard
---@param obj System.Object
---@param memberName System.String
---@return System.Boolean
function CS.Barotrauma.LuaCs.LuaUserDataService.HasMember(obj, memberName) end

---@nodiscard
---@param scriptObject MoonSharp.Interpreter.DynValue
---@param desiredTypeDescriptor MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@return MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCs.LuaUserDataService.CreateUserDataFromDescriptor(scriptObject, desiredTypeDescriptor) end

---@nodiscard
---@param scriptObject MoonSharp.Interpreter.DynValue
---@param desiredType System.Type
---@return MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCs.LuaUserDataService.CreateUserDataFromType(scriptObject, desiredType) end

---@param userdata System.Object
function CS.Barotrauma.LuaCs.LuaUserDataService.AddCallMetaTable(userdata) end

function CS.Barotrauma.LuaCs.LuaUserDataService.Dispose() end

---@nodiscard
---@return FluentResults.Result
function CS.Barotrauma.LuaCs.LuaUserDataService.Reset() end

---@param pluginManagementService Barotrauma.LuaCs.IPluginManagementService
---@return Barotrauma.LuaCs.LuaUserDataService
function CS.Barotrauma.LuaCs.LuaUserDataService.__new(pluginManagementService) end

---@class Barotrauma.LuaCs.ISafeLuaUserDataService: Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.ISafeLuaUserDataService = {}

---@nodiscard
---@param typeName System.String
---@return System.Boolean
function CS.Barotrauma.LuaCs.ISafeLuaUserDataService.IsAllowed(typeName) end

---@nodiscard
---@param typeName System.String
---@return MoonSharp.Interpreter.Interop.IUserDataDescriptor
function CS.Barotrauma.LuaCs.ISafeLuaUserDataService.RegisterType(typeName) end

---@param typeName System.String
function CS.Barotrauma.LuaCs.ISafeLuaUserDataService.RegisterExtensionType(typeName) end

---@nodiscard
---@param typeName System.String
---@return System.Boolean
function CS.Barotrauma.LuaCs.ISafeLuaUserDataService.IsRegistered(typeName) end

---@param typeName System.String
---@param deleteHistory? System.Boolean
function CS.Barotrauma.LuaCs.ISafeLuaUserDataService.UnregisterType(typeName, deleteHistory) end

---@nodiscard
---@param typeName System.String
---@return System.Object
function CS.Barotrauma.LuaCs.ISafeLuaUserDataService.CreateStatic(typeName) end

---@nodiscard
---@param obj System.Object
---@param typeName System.String
---@return System.Boolean
function CS.Barotrauma.LuaCs.ISafeLuaUserDataService.IsTargetType(obj, typeName) end

---@nodiscard
---@param obj System.Object
---@return System.String
function CS.Barotrauma.LuaCs.ISafeLuaUserDataService.TypeOf(obj) end

---@nodiscard
---@param typeName System.String
---@return System.Object
function CS.Barotrauma.LuaCs.ISafeLuaUserDataService.CreateEnumTable(typeName) end

---@param IUUD MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param fieldName System.String
function CS.Barotrauma.LuaCs.ISafeLuaUserDataService.MakeFieldAccessible(IUUD, fieldName) end

---@param IUUD MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param methodName System.String
---@param parameters? System.String[]
function CS.Barotrauma.LuaCs.ISafeLuaUserDataService.MakeMethodAccessible(IUUD, methodName, parameters) end

---@param IUUD MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param propertyName System.String
function CS.Barotrauma.LuaCs.ISafeLuaUserDataService.MakePropertyAccessible(IUUD, propertyName) end

---@param IUUD MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param methodName System.String
---@param __function__ System.Object
function CS.Barotrauma.LuaCs.ISafeLuaUserDataService.AddMethod(IUUD, methodName, __function__) end

---@param IUUD MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param fieldName System.String
---@param value MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCs.ISafeLuaUserDataService.AddField(IUUD, fieldName, value) end

---@param IUUD MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param memberName System.String
function CS.Barotrauma.LuaCs.ISafeLuaUserDataService.RemoveMember(IUUD, memberName) end

---@nodiscard
---@param obj System.Object
---@param memberName System.String
---@return System.Boolean
function CS.Barotrauma.LuaCs.ISafeLuaUserDataService.HasMember(obj, memberName) end

---@nodiscard
---@param scriptObject MoonSharp.Interpreter.DynValue
---@param desiredTypeDescriptor MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@return MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCs.ISafeLuaUserDataService.CreateUserDataFromDescriptor(scriptObject, desiredTypeDescriptor) end

---@nodiscard
---@param scriptObject MoonSharp.Interpreter.DynValue
---@param desiredType System.Type
---@return MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCs.ISafeLuaUserDataService.CreateUserDataFromType(scriptObject, desiredType) end

---@param userdata System.Object
function CS.Barotrauma.LuaCs.ISafeLuaUserDataService.AddCallMetaTable(userdata) end

---@class Barotrauma.LuaCs.SafeLuaUserDataService: System.Object, Barotrauma.LuaCs.ISafeLuaUserDataService, Barotrauma.LuaCs.IService
---@field IsDisposed System.Boolean
---@field private _userDataService Barotrauma.LuaCs.ILuaUserDataService
---@field private LockedTypePrefixes System.String[]
---@field [System.String] MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@overload fun(userDataService: Barotrauma.LuaCs.ILuaUserDataService): Barotrauma.LuaCs.SafeLuaUserDataService
CS.Barotrauma.LuaCs.SafeLuaUserDataService = {}

---@private
---@nodiscard
---@param typeName System.String
---@return System.Boolean
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.IsLocked(typeName) end

---@private
---@param descriptor MoonSharp.Interpreter.Interop.IUserDataDescriptor
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.CheckCanEditMembers(descriptor) end

---@private
---@nodiscard
---@param typeName System.String
---@return System.Boolean
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.CanBeRegistered(typeName) end

---@private
---@nodiscard
---@param typeName System.String
---@return System.Boolean
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.CanBeReRegistered(typeName) end

---@nodiscard
---@param typeName System.String
---@return System.Boolean
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.IsAllowed(typeName) end

---@private
---@param typeName System.String
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.CheckAllowed(typeName) end

---@nodiscard
---@param typeName System.String
---@return MoonSharp.Interpreter.Interop.IUserDataDescriptor
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.RegisterType(typeName) end

---@param typeName System.String
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.RegisterExtensionType(typeName) end

---@nodiscard
---@param typeName System.String
---@return System.Boolean
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.IsRegistered(typeName) end

---@param typeName System.String
---@param deleteHistory? System.Boolean
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.UnregisterType(typeName, deleteHistory) end

---@nodiscard
---@param typeName System.String
---@return System.Object
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.CreateStatic(typeName) end

---@nodiscard
---@param obj System.Object
---@param typeName System.String
---@return System.Boolean
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.IsTargetType(obj, typeName) end

---@nodiscard
---@param obj System.Object
---@return System.String
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.TypeOf(obj) end

---@nodiscard
---@param typeName System.String
---@return System.Object
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.CreateEnumTable(typeName) end

---@param IUUD MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param fieldName System.String
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.MakeFieldAccessible(IUUD, fieldName) end

---@param IUUD MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param methodName System.String
---@param parameters? System.String[]
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.MakeMethodAccessible(IUUD, methodName, parameters) end

---@param IUUD MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param propertyName System.String
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.MakePropertyAccessible(IUUD, propertyName) end

---@param IUUD MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param methodName System.String
---@param __function__ System.Object
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.AddMethod(IUUD, methodName, __function__) end

---@param IUUD MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param fieldName System.String
---@param value MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.AddField(IUUD, fieldName, value) end

---@param IUUD MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param memberName System.String
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.RemoveMember(IUUD, memberName) end

---@nodiscard
---@param obj System.Object
---@param memberName System.String
---@return System.Boolean
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.HasMember(obj, memberName) end

---@nodiscard
---@param scriptObject MoonSharp.Interpreter.DynValue
---@param desiredTypeDescriptor MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@return MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.CreateUserDataFromDescriptor(scriptObject, desiredTypeDescriptor) end

---@nodiscard
---@param scriptObject MoonSharp.Interpreter.DynValue
---@param desiredType System.Type
---@return MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.CreateUserDataFromType(scriptObject, desiredType) end

---@param userdata System.Object
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.AddCallMetaTable(userdata) end

function CS.Barotrauma.LuaCs.SafeLuaUserDataService.Dispose() end

---@param userDataService Barotrauma.LuaCs.ILuaUserDataService
---@return Barotrauma.LuaCs.SafeLuaUserDataService
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.__new(userDataService) end

---@class Barotrauma.LuaCs.NetworkingService.NetId: System.ValueType
---@field private _value System.String
---@overload fun(netId: System.String): Barotrauma.LuaCs.NetworkingService.NetId
CS.Barotrauma.LuaCs.NetworkingService.NetId = {}

---@param message Barotrauma.Networking.IWriteMessage
---@param netId Barotrauma.LuaCs.NetworkingService.NetId
function CS.Barotrauma.LuaCs.NetworkingService.NetId.Write(message, netId) end

---@nodiscard
---@param message Barotrauma.Networking.IReadMessage
---@return Barotrauma.LuaCs.NetworkingService.NetId
function CS.Barotrauma.LuaCs.NetworkingService.NetId.Read(message) end

---@param netId System.String
---@return Barotrauma.LuaCs.NetworkingService.NetId
function CS.Barotrauma.LuaCs.NetworkingService.NetId.__new(netId) end

---@enum Barotrauma.LuaCs.NetworkingService.ClientToServer
CS.Barotrauma.LuaCs.NetworkingService.ClientToServer = {
    NetMessageInternalId = 0,
    NetMessageNetId = 1,
    RequestSingleNetId = 2,
    RequestSync = 3,
}

---@enum Barotrauma.LuaCs.NetworkingService.ServerToClient
CS.Barotrauma.LuaCs.NetworkingService.ServerToClient = {
    NetMessageInternalId = 0,
    NetMessageNetId = 1,
    ReceiveNetIds = 2,
}

---@class Barotrauma.LuaCs.UIStylesCollection.Factory: System.Object, Barotrauma.LuaCs.IUIStylesCollection.IFactory, Barotrauma.LuaCs.IService
---@field IsDisposed System.Boolean
---@overload fun(): Barotrauma.LuaCs.UIStylesCollection.Factory
CS.Barotrauma.LuaCs.UIStylesCollection.Factory = {}

---@nodiscard
---@param info Barotrauma.LuaCs.Data.IStylesResourceInfo
---@param storageService Barotrauma.LuaCs.IStorageService
---@return System.Collections.Generic.IEnumerable<Barotrauma.LuaCs.IUIStylesCollection>
function CS.Barotrauma.LuaCs.UIStylesCollection.Factory.CreateInstance(info, storageService) end

function CS.Barotrauma.LuaCs.UIStylesCollection.Factory.Dispose() end

---@return Barotrauma.LuaCs.UIStylesCollection.Factory
function CS.Barotrauma.LuaCs.UIStylesCollection.Factory.__new() end

---@class Barotrauma.LuaCs.IUIStylesCollection.IFactory: Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.IUIStylesCollection.IFactory = {}

---@nodiscard
---@param info Barotrauma.LuaCs.Data.IStylesResourceInfo
---@param storageService Barotrauma.LuaCs.IStorageService
---@return System.Collections.Generic.IEnumerable<Barotrauma.LuaCs.IUIStylesCollection>
function CS.Barotrauma.LuaCs.IUIStylesCollection.IFactory.CreateInstance(info, storageService) end

---@class Barotrauma.LuaCs.AsyncReaderWriterLock.LockToken: System.Object
---@field private _action fun()
---@overload fun(action: (fun())): Barotrauma.LuaCs.AsyncReaderWriterLock.LockToken
CS.Barotrauma.LuaCs.AsyncReaderWriterLock.LockToken = {}

function CS.Barotrauma.LuaCs.AsyncReaderWriterLock.LockToken.Dispose() end

---@param action fun()
---@return Barotrauma.LuaCs.AsyncReaderWriterLock.LockToken
function CS.Barotrauma.LuaCs.AsyncReaderWriterLock.LockToken.__new(action) end

---@class Barotrauma.LuaCs.AssemblyLoader.Factory: System.Object, Barotrauma.LuaCs.IAssemblyLoaderService.IFactory, Barotrauma.LuaCs.IService
---@field IsDisposed System.Boolean
---@overload fun(): Barotrauma.LuaCs.AssemblyLoader.Factory
CS.Barotrauma.LuaCs.AssemblyLoader.Factory = {}

---@nodiscard
---@param initData Barotrauma.LuaCs.IAssemblyLoaderService.LoaderInitData
---@return Barotrauma.LuaCs.IAssemblyLoaderService
function CS.Barotrauma.LuaCs.AssemblyLoader.Factory.CreateInstance(initData) end

function CS.Barotrauma.LuaCs.AssemblyLoader.Factory.Dispose() end

---@return Barotrauma.LuaCs.AssemblyLoader.Factory
function CS.Barotrauma.LuaCs.AssemblyLoader.Factory.__new() end

---@class Barotrauma.LuaCs.AssemblyLoader.AssemblyData: System.ValueType
---@field Assembly System.Reflection.Assembly
---@field AssemblyImageOrPath OneOf.OneOf<System.Byte[], System.String>
---@field AssemblyReference Microsoft.CodeAnalysis.MetadataReference
---@field Types System.Collections.Immutable.ImmutableArray<System.Type>
---@field TypesByName System.Collections.Immutable.ImmutableDictionary<System.String, System.Type>
---@overload fun(assembly: System.Reflection.Assembly, assemblyImage: System.Byte[]): Barotrauma.LuaCs.AssemblyLoader.AssemblyData
---@overload fun(assembly: System.Reflection.Assembly, path: System.String): Barotrauma.LuaCs.AssemblyLoader.AssemblyData
CS.Barotrauma.LuaCs.AssemblyLoader.AssemblyData = {}

---@overload fun(assembly: System.Reflection.Assembly, path: System.String): Barotrauma.LuaCs.AssemblyLoader.AssemblyData
---@param assembly System.Reflection.Assembly
---@param assemblyImage System.Byte[]
---@return Barotrauma.LuaCs.AssemblyLoader.AssemblyData
function CS.Barotrauma.LuaCs.AssemblyLoader.AssemblyData.__new(assembly, assemblyImage) end

---@class Barotrauma.LuaCs.AssemblyLoader.AssemblyOrStringKey: System.ValueType
---@field Assembly System.Reflection.Assembly
---@field AssemblyName System.String
---@field HashCode System.Int32
---@overload fun(assembly: System.Reflection.Assembly): Barotrauma.LuaCs.AssemblyLoader.AssemblyOrStringKey
---@overload fun(assemblyName: System.String): Barotrauma.LuaCs.AssemblyLoader.AssemblyOrStringKey
CS.Barotrauma.LuaCs.AssemblyLoader.AssemblyOrStringKey = {}

---@nodiscard
---@param x Barotrauma.LuaCs.AssemblyLoader.AssemblyOrStringKey
---@param y Barotrauma.LuaCs.AssemblyLoader.AssemblyOrStringKey
---@return System.Boolean
function CS.Barotrauma.LuaCs.AssemblyLoader.AssemblyOrStringKey.Equals(x, y) end

---@nodiscard
---@param obj Barotrauma.LuaCs.AssemblyLoader.AssemblyOrStringKey
---@return System.Int32
function CS.Barotrauma.LuaCs.AssemblyLoader.AssemblyOrStringKey.GetHashCode(obj) end

---@overload fun(assemblyName: System.String): Barotrauma.LuaCs.AssemblyLoader.AssemblyOrStringKey
---@param assembly System.Reflection.Assembly
---@return Barotrauma.LuaCs.AssemblyLoader.AssemblyOrStringKey
function CS.Barotrauma.LuaCs.AssemblyLoader.AssemblyOrStringKey.__new(assembly) end

---@class Barotrauma.LuaCs.IAssemblyLoaderService.IFactory: Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.IAssemblyLoaderService.IFactory = {}

---@nodiscard
---@param initData Barotrauma.LuaCs.IAssemblyLoaderService.LoaderInitData
---@return Barotrauma.LuaCs.IAssemblyLoaderService
function CS.Barotrauma.LuaCs.IAssemblyLoaderService.IFactory.CreateInstance(initData) end

---@class Barotrauma.LuaCs.IAssemblyLoaderService.LoaderInitData: System.Object
---@field InstanceId System.Guid
---@field Name System.String
---@field IsReferenceMode System.Boolean
---@field OwnerPackage Barotrauma.ContentPackage
---@field OnUnload fun(obj: Barotrauma.LuaCs.IAssemblyLoaderService)
---@field OnResolvingManaged fun(arg1: Barotrauma.LuaCs.IAssemblyLoaderService, arg2: System.Reflection.AssemblyName): System.Reflection.Assembly
---@field OnResolvingUnmanagedDll fun(arg1: System.Reflection.Assembly, arg2: System.String): System.IntPtr
---@overload fun(InstanceId: System.Guid, Name: System.String, IsReferenceMode: System.Boolean, OwnerPackage: Barotrauma.ContentPackage, OnUnload: (fun(obj: Barotrauma.LuaCs.IAssemblyLoaderService)), OnResolvingManaged: (fun(arg1: Barotrauma.LuaCs.IAssemblyLoaderService, arg2: System.Reflection.AssemblyName): System.Reflection.Assembly), OnResolvingUnmanagedDll: (fun(arg1: System.Reflection.Assembly, arg2: System.String): System.IntPtr)): Barotrauma.LuaCs.IAssemblyLoaderService.LoaderInitData
CS.Barotrauma.LuaCs.IAssemblyLoaderService.LoaderInitData = {}

---@param InstanceId System.Guid
---@param Name System.String
---@param IsReferenceMode System.Boolean
---@param OwnerPackage Barotrauma.ContentPackage
---@param OnUnload fun(obj: Barotrauma.LuaCs.IAssemblyLoaderService)
---@param OnResolvingManaged fun(arg1: Barotrauma.LuaCs.IAssemblyLoaderService, arg2: System.Reflection.AssemblyName): System.Reflection.Assembly
---@param OnResolvingUnmanagedDll fun(arg1: System.Reflection.Assembly, arg2: System.String): System.IntPtr
---@return Barotrauma.LuaCs.IAssemblyLoaderService.LoaderInitData
function CS.Barotrauma.LuaCs.IAssemblyLoaderService.LoaderInitData.__new(InstanceId, Name, IsReferenceMode, OwnerPackage, OnUnload, OnResolvingManaged, OnResolvingUnmanagedDll) end

---@class Barotrauma.LuaCs.EventService.TypeStringKey: System.ValueType
---@field Type System.Type
---@field TypeName System.String
---@field HashCode System.Int32
---@overload fun(type: System.Type): Barotrauma.LuaCs.EventService.TypeStringKey
---@overload fun(typeName: System.String): Barotrauma.LuaCs.EventService.TypeStringKey
CS.Barotrauma.LuaCs.EventService.TypeStringKey = {}

---@nodiscard
---@param x Barotrauma.LuaCs.EventService.TypeStringKey
---@param y Barotrauma.LuaCs.EventService.TypeStringKey
---@return System.Boolean
function CS.Barotrauma.LuaCs.EventService.TypeStringKey.Equals(x, y) end

---@nodiscard
---@param obj Barotrauma.LuaCs.EventService.TypeStringKey
---@return System.Int32
function CS.Barotrauma.LuaCs.EventService.TypeStringKey.GetHashCode(obj) end

---@overload fun(typeName: System.String): Barotrauma.LuaCs.EventService.TypeStringKey
---@param type System.Type
---@return Barotrauma.LuaCs.EventService.TypeStringKey
function CS.Barotrauma.LuaCs.EventService.TypeStringKey.__new(type) end

---@class Barotrauma.LuaCs.DefaultLuaRegistrar.SteamIDMemberDescriptor: System.Object
---@field IsStatic System.Boolean
---@field Name System.String
---@field MemberAccess MoonSharp.Interpreter.Interop.BasicDescriptors.MemberDescriptorAccess
---@overload fun(): Barotrauma.LuaCs.DefaultLuaRegistrar.SteamIDMemberDescriptor
CS.Barotrauma.LuaCs.DefaultLuaRegistrar.SteamIDMemberDescriptor = {}

---@nodiscard
---@param script MoonSharp.Interpreter.Script
---@param obj System.Object
---@return MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCs.DefaultLuaRegistrar.SteamIDMemberDescriptor.GetValue(script, obj) end

---@param script MoonSharp.Interpreter.Script
---@param obj System.Object
---@param value MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCs.DefaultLuaRegistrar.SteamIDMemberDescriptor.SetValue(script, obj, value) end

---@return Barotrauma.LuaCs.DefaultLuaRegistrar.SteamIDMemberDescriptor
function CS.Barotrauma.LuaCs.DefaultLuaRegistrar.SteamIDMemberDescriptor.__new() end

---@class Barotrauma.LuaCs.DefaultLuaRegistrar.OnTextChangedDelegateMemberDescriptor: System.Object
---@field IsStatic System.Boolean
---@field Name System.String
---@field MemberAccess MoonSharp.Interpreter.Interop.BasicDescriptors.MemberDescriptorAccess
---@overload fun(): Barotrauma.LuaCs.DefaultLuaRegistrar.OnTextChangedDelegateMemberDescriptor
CS.Barotrauma.LuaCs.DefaultLuaRegistrar.OnTextChangedDelegateMemberDescriptor = {}

---@nodiscard
---@param script MoonSharp.Interpreter.Script
---@param obj System.Object
---@return MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCs.DefaultLuaRegistrar.OnTextChangedDelegateMemberDescriptor.GetValue(script, obj) end

---@param script MoonSharp.Interpreter.Script
---@param obj System.Object
---@param value MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCs.DefaultLuaRegistrar.OnTextChangedDelegateMemberDescriptor.SetValue(script, obj, value) end

---@return Barotrauma.LuaCs.DefaultLuaRegistrar.OnTextChangedDelegateMemberDescriptor
function CS.Barotrauma.LuaCs.DefaultLuaRegistrar.OnTextChangedDelegateMemberDescriptor.__new() end

---@enum Barotrauma.LuaCs.LuaGame.PriorityOp
CS.Barotrauma.LuaCs.LuaGame.PriorityOp = {
    Add = 0,
    Remove = 1,
    ClearItems = 2,
    ClearCharacters = 3,
}

---@class Barotrauma.LuaCs.LuaPatcherService.LuaCsHookCallback: System.Object
---@field name System.String
---@field hookName System.String
---@field func fun(...: System.Object): System.Object
---@overload fun(name: System.String, hookName: System.String, func: (fun(...: System.Object): System.Object)): Barotrauma.LuaCs.LuaPatcherService.LuaCsHookCallback
CS.Barotrauma.LuaCs.LuaPatcherService.LuaCsHookCallback = {}

---@param name System.String
---@param hookName System.String
---@param func fun(...: System.Object): System.Object
---@return Barotrauma.LuaCs.LuaPatcherService.LuaCsHookCallback
function CS.Barotrauma.LuaCs.LuaPatcherService.LuaCsHookCallback.__new(name, hookName, func) end

---@class Barotrauma.LuaCs.LuaPatcherService.LuaCsPatch: System.Object
---@field Identifier System.String
---@field PatchFunc fun(instance: System.Object, ptable: Barotrauma.LuaCs.LuaPatcherService.ParameterTable): MoonSharp.Interpreter.DynValue
---@overload fun(): Barotrauma.LuaCs.LuaPatcherService.LuaCsPatch
CS.Barotrauma.LuaCs.LuaPatcherService.LuaCsPatch = {}

---@return Barotrauma.LuaCs.LuaPatcherService.LuaCsPatch
function CS.Barotrauma.LuaCs.LuaPatcherService.LuaCsPatch.__new() end

---@class Barotrauma.LuaCs.LuaPatcherService.PatchedMethod: System.Object
---@field HarmonyPrefixMethod System.Reflection.MethodInfo
---@field HarmonyPostfixMethod System.Reflection.MethodInfo
---@field Prefixes System.Collections.Generic.Dictionary<System.String, Barotrauma.LuaCs.LuaPatcherService.LuaCsPatch>
---@field Postfixes System.Collections.Generic.Dictionary<System.String, Barotrauma.LuaCs.LuaPatcherService.LuaCsPatch>
---@overload fun(harmonyPrefix: System.Reflection.MethodInfo, harmonyPostfix: System.Reflection.MethodInfo): Barotrauma.LuaCs.LuaPatcherService.PatchedMethod
CS.Barotrauma.LuaCs.LuaPatcherService.PatchedMethod = {}

---@nodiscard
---@return System.Collections.Generic.IEnumerator<Barotrauma.LuaCs.LuaPatcherService.LuaCsPatch>
function CS.Barotrauma.LuaCs.LuaPatcherService.PatchedMethod.GetPrefixEnumerator() end

---@nodiscard
---@return System.Collections.Generic.IEnumerator<Barotrauma.LuaCs.LuaPatcherService.LuaCsPatch>
function CS.Barotrauma.LuaCs.LuaPatcherService.PatchedMethod.GetPostfixEnumerator() end

---@param harmonyPrefix System.Reflection.MethodInfo
---@param harmonyPostfix System.Reflection.MethodInfo
---@return Barotrauma.LuaCs.LuaPatcherService.PatchedMethod
function CS.Barotrauma.LuaCs.LuaPatcherService.PatchedMethod.__new(harmonyPrefix, harmonyPostfix) end

---@class Barotrauma.LuaCs.LuaPatcherService.ParameterTable: System.Object
---@field OriginalReturnValue System.Object
---@field ReturnValue System.Object
---@field PreventExecution System.Boolean
---@field OriginalParameters System.Collections.Generic.Dictionary<System.String, System.Object>
---@field ModifiedParameters System.Collections.Generic.Dictionary<System.String, System.Object>
---@field private parameters System.Collections.Generic.Dictionary<System.String, System.Object>
---@field private returnValueModified System.Boolean
---@field private returnValue System.Object
---@field [System.String] System.Object
---@overload fun(dict: System.Collections.Generic.Dictionary<System.String, System.Object>): Barotrauma.LuaCs.LuaPatcherService.ParameterTable
CS.Barotrauma.LuaCs.LuaPatcherService.ParameterTable = {}

---@param dict System.Collections.Generic.Dictionary<System.String, System.Object>
---@return Barotrauma.LuaCs.LuaPatcherService.ParameterTable
function CS.Barotrauma.LuaCs.LuaPatcherService.ParameterTable.__new(dict) end

---@class Barotrauma.LuaCs.LuaPatcherService.MethodKey: System.ValueType
---@field ModuleHandle System.ModuleHandle
---@field MetadataToken System.Int32
CS.Barotrauma.LuaCs.LuaPatcherService.MethodKey = {}

---@nodiscard
---@overload fun(other: Barotrauma.LuaCs.LuaPatcherService.MethodKey): System.Boolean
---@param obj System.Object
---@return System.Boolean
function CS.Barotrauma.LuaCs.LuaPatcherService.MethodKey.Equals(obj) end

---@nodiscard
---@return System.Int32
function CS.Barotrauma.LuaCs.LuaPatcherService.MethodKey.GetHashCode() end

---@nodiscard
---@param method System.Reflection.MethodBase
---@return Barotrauma.LuaCs.LuaPatcherService.MethodKey
function CS.Barotrauma.LuaCs.LuaPatcherService.MethodKey.Create(method) end

---@class Barotrauma.LuaCs.LuaPatcherService.DynamicParameterMapping: System.Object
---@field ParameterName System.String
---@field OriginalMethodParamType System.Type
---@field HarmonyPatchParamType System.Type
---@overload fun(name: System.String, originalMethodParamType: System.Type, harmonyPatchParamType: System.Type): Barotrauma.LuaCs.LuaPatcherService.DynamicParameterMapping
CS.Barotrauma.LuaCs.LuaPatcherService.DynamicParameterMapping = {}

---@param name System.String
---@param originalMethodParamType System.Type
---@param harmonyPatchParamType System.Type
---@return Barotrauma.LuaCs.LuaPatcherService.DynamicParameterMapping
function CS.Barotrauma.LuaCs.LuaPatcherService.DynamicParameterMapping.__new(name, originalMethodParamType, harmonyPatchParamType) end
