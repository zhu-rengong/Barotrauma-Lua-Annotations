---@meta

--- Auto-generated from LuaCsForBarotraumaPluginClient
--- Namespace: Barotrauma.LuaCs

---@class CS.Barotrauma.LuaCs.AssemblyLoader: CS.System.Runtime.Loader.AssemblyLoadContext
---@field private AreOperationRunning boolean
---@field AssemblyReferences fun(): CS.Microsoft.CodeAnalysis.MetadataReference
---@field Id CS.System.Guid
---@field IsDisposed boolean
---@field IsReferenceOnlyMode boolean
---@field OwnerPackage CS.Barotrauma.ContentPackage
---@field private _dependencyResolvers table<string, CS.System.Runtime.Loader.AssemblyDependencyResolver>
---@field private _isDisposed integer
---@field private _isResolving CS.System.Threading.ThreadLocal<boolean>
---@field private _isResolvingNative CS.System.Threading.ThreadLocal<boolean>
---@field private _loadedAssemblyData table<CS.Barotrauma.LuaCs.AssemblyLoader.AssemblyOrStringKey, CS.Barotrauma.LuaCs.AssemblyLoader.AssemblyData>
---@field private _onResolvingManaged fun(arg1: CS.Barotrauma.LuaCs.IAssemblyLoaderService, arg2: CS.System.Reflection.AssemblyName): CS.System.Reflection.Assembly
---@field private _onResolvingUnmanagedDll fun(arg1: CS.System.Reflection.Assembly, arg2: string): CS.System.IntPtr
---@field private _onUnload fun(obj: CS.Barotrauma.LuaCs.IAssemblyLoaderService)
---@field private _operationsRunning integer
---@overload fun(initData: CS.Barotrauma.LuaCs.IAssemblyLoaderService.LoaderInitData): CS.Barotrauma.LuaCs.AssemblyLoader
CS.Barotrauma.LuaCs.AssemblyLoader = {}

---@param paths string[]
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.AssemblyLoader.AddDependencyPaths(paths) end

---@param assemblyName string
---@param compileWithInternalAccess boolean
---@param syntaxTrees CS.Microsoft.CodeAnalysis.SyntaxTree[]
---@param metadataReferences CS.Microsoft.CodeAnalysis.MetadataReference[]
---@param compilationOptions CS.Microsoft.CodeAnalysis.CSharp.CSharpCompilationOptions
---@return CS.FluentResults.Result<CS.System.Reflection.Assembly>
function CS.Barotrauma.LuaCs.AssemblyLoader.CompileScriptAssembly(assemblyName, compileWithInternalAccess, syntaxTrees, metadataReferences, compilationOptions) end

function CS.Barotrauma.LuaCs.AssemblyLoader.Dispose() end

---@private
function CS.Barotrauma.LuaCs.AssemblyLoader.DisposeInternal() end

---@protected
function CS.Barotrauma.LuaCs.AssemblyLoader.Finalize() end

---@param assemblyName string
---@return CS.FluentResults.Result<CS.System.Reflection.Assembly>
function CS.Barotrauma.LuaCs.AssemblyLoader.GetAssemblyByName(assemblyName) end

---@param typeName string
---@return CS.FluentResults.Result<CS.System.Type>
function CS.Barotrauma.LuaCs.AssemblyLoader.GetTypeInAssemblies(typeName) end

---@return CS.FluentResults.Result<CS.System.Type[]>
function CS.Barotrauma.LuaCs.AssemblyLoader.GetTypesInAssemblies() end

---@protected
---@param assemblyName CS.System.Reflection.AssemblyName
---@return CS.System.Reflection.Assembly
function CS.Barotrauma.LuaCs.AssemblyLoader.Load(assemblyName) end

---@param assemblyFilePath string
---@param additionalDependencyPaths string[]
---@return CS.FluentResults.Result<CS.System.Reflection.Assembly>
function CS.Barotrauma.LuaCs.AssemblyLoader.LoadAssemblyFromFile(assemblyFilePath, additionalDependencyPaths) end

---@protected
---@param unmanagedDllName string
---@return CS.System.IntPtr
function CS.Barotrauma.LuaCs.AssemblyLoader.LoadUnmanagedDll(unmanagedDllName) end

---@private
---@param assemblyLoadContext CS.System.Runtime.Loader.AssemblyLoadContext
---@param assemblyName CS.System.Reflection.AssemblyName
---@return CS.System.Reflection.Assembly
function CS.Barotrauma.LuaCs.AssemblyLoader.OnResolvingManagedAssembly(assemblyLoadContext, assemblyName) end

---@private
---@param invokingAssembly CS.System.Reflection.Assembly
---@param assemblyName string
---@return CS.System.IntPtr
function CS.Barotrauma.LuaCs.AssemblyLoader.OnResolvingUnmanagedDll(invokingAssembly, assemblyName) end

---@private
---@param context CS.System.Runtime.Loader.AssemblyLoadContext
function CS.Barotrauma.LuaCs.AssemblyLoader.OnUnload(context) end

---@return fun(): CS.System.Type
function CS.Barotrauma.LuaCs.AssemblyLoader.UnsafeGetTypesInAssemblies() end

---@private
---@return fun(): CS.System.Reflection.Assembly
function CS.Barotrauma.LuaCs.AssemblyLoader.get_Assemblies() end

---@class CS.Barotrauma.LuaCs.AssemblyLoader.AssemblyData
---@field Assembly CS.System.Reflection.Assembly
---@field AssemblyImageOrPath CS.OneOf.OneOf<integer[], string>
---@field AssemblyReference CS.Microsoft.CodeAnalysis.MetadataReference
---@field Types CS.System.Type[]
---@field TypesByName table<string, CS.System.Type>
---@overload fun(assembly: CS.System.Reflection.Assembly, assemblyImage: integer[]): CS.Barotrauma.LuaCs.AssemblyLoader.AssemblyData
---@overload fun(assembly: CS.System.Reflection.Assembly, path: string): CS.Barotrauma.LuaCs.AssemblyLoader.AssemblyData
CS.Barotrauma.LuaCs.AssemblyLoader.AssemblyData = {}

---@class CS.Barotrauma.LuaCs.AssemblyLoader.AssemblyOrStringKey
---@field Assembly CS.System.Reflection.Assembly
---@field AssemblyName string
---@field HashCode integer
---@overload fun(assembly: CS.System.Reflection.Assembly): CS.Barotrauma.LuaCs.AssemblyLoader.AssemblyOrStringKey
---@overload fun(assemblyName: string): CS.Barotrauma.LuaCs.AssemblyLoader.AssemblyOrStringKey
CS.Barotrauma.LuaCs.AssemblyLoader.AssemblyOrStringKey = {}

---@param x CS.Barotrauma.LuaCs.AssemblyLoader.AssemblyOrStringKey
---@param y CS.Barotrauma.LuaCs.AssemblyLoader.AssemblyOrStringKey
---@return boolean
function CS.Barotrauma.LuaCs.AssemblyLoader.AssemblyOrStringKey.Equals(x, y) end

---@param obj CS.Barotrauma.LuaCs.AssemblyLoader.AssemblyOrStringKey
---@return integer
function CS.Barotrauma.LuaCs.AssemblyLoader.AssemblyOrStringKey.GetHashCode(obj) end

---@class CS.Barotrauma.LuaCs.AssemblyLoader.Factory
---@field IsDisposed boolean
---@overload fun(): CS.Barotrauma.LuaCs.AssemblyLoader.Factory
CS.Barotrauma.LuaCs.AssemblyLoader.Factory = {}

---@param initData CS.Barotrauma.LuaCs.IAssemblyLoaderService.LoaderInitData
---@return CS.Barotrauma.LuaCs.IAssemblyLoaderService
function CS.Barotrauma.LuaCs.AssemblyLoader.Factory.CreateInstance(initData) end

function CS.Barotrauma.LuaCs.AssemblyLoader.Factory.Dispose() end

---@class CS.Barotrauma.LuaCs.AsyncReaderWriterLock
---@field private _readSemaphore CS.System.Threading.SemaphoreSlim
---@field private _readerCount integer
---@field private _writeSemaphore CS.System.Threading.SemaphoreSlim
---@overload fun(): CS.Barotrauma.LuaCs.AsyncReaderWriterLock
CS.Barotrauma.LuaCs.AsyncReaderWriterLock = {}

---@async
---@param token CS.System.Threading.CancellationToken
---@return CS.System.Threading.Tasks.Task<CS.System.IDisposable>
function CS.Barotrauma.LuaCs.AsyncReaderWriterLock.AcquireReaderLock(token) end

---@async
---@param token CS.System.Threading.CancellationToken
---@return CS.System.Threading.Tasks.Task<CS.System.IDisposable>
function CS.Barotrauma.LuaCs.AsyncReaderWriterLock.AcquireWriterLock(token) end

function CS.Barotrauma.LuaCs.AsyncReaderWriterLock.Dispose() end

---@private
function CS.Barotrauma.LuaCs.AsyncReaderWriterLock.ReleaseReaderLock() end

---@private
function CS.Barotrauma.LuaCs.AsyncReaderWriterLock.ReleaseWriterLock() end

---@class CS.Barotrauma.LuaCs.AsyncReaderWriterLock.LockToken
---@field private _action fun()
---@overload fun(action: (fun())): CS.Barotrauma.LuaCs.AsyncReaderWriterLock.LockToken
CS.Barotrauma.LuaCs.AsyncReaderWriterLock.LockToken = {}

function CS.Barotrauma.LuaCs.AsyncReaderWriterLock.LockToken.Dispose() end

---@class CS.Barotrauma.LuaCs.ConfigService
---@field IsDisposed boolean
---@field private _commandsService CS.Barotrauma.LuaCs.IConsoleCommandsService
---@field private _configInfoParserService CS.Barotrauma.LuaCs.IParserServiceOneToManyAsync<CS.Barotrauma.LuaCs.Data.IConfigResourceInfo, CS.Barotrauma.LuaCs.Data.IConfigInfo>
---@field private _configProfileInfoParserService CS.Barotrauma.LuaCs.IParserServiceOneToManyAsync<CS.Barotrauma.LuaCs.Data.IConfigResourceInfo, CS.Barotrauma.LuaCs.Data.IConfigProfileInfo>
---@field private _eventService CS.Barotrauma.LuaCs.IEventService
---@field private _infoProvider CS.Barotrauma.LuaCs.ILuaCsInfoProvider
---@field private _instanceFactory table<string, fun(arg: CS.System.ValueTuple<CS.Barotrauma.LuaCs.IConfigService, CS.Barotrauma.LuaCs.Data.IConfigInfo>): CS.Barotrauma.LuaCs.Data.ISettingBase>
---@field private _isDisposed integer
---@field private _logger CS.Barotrauma.LuaCs.ILoggerService
---@field private _operationLock CS.Barotrauma.LuaCs.AsyncReaderWriterLock
---@field private _settingsByPackageLock CS.Barotrauma.LuaCs.AsyncReaderWriterLock
---@field private _settingsInstances table<CS.System.ValueTuple<CS.Barotrauma.ContentPackage, string>, CS.Barotrauma.LuaCs.Data.ISettingBase>
---@field private _settingsInstancesByPackage table<CS.Barotrauma.ContentPackage, fun(): CS.Barotrauma.LuaCs.Data.ISettingBase>
---@field private _settingsProfiles table<CS.System.ValueTuple<CS.Barotrauma.ContentPackage, string>, CS.Barotrauma.LuaCs.Data.IConfigProfileInfo>
---@field private _storageService CS.Barotrauma.LuaCs.IStorageService
---@field private ConsoleProtectedSettings fun(): string
---@field package SaveDataFileName string
---@overload fun(logger: CS.Barotrauma.LuaCs.ILoggerService, storageService: CS.Barotrauma.LuaCs.IStorageService, configInfoParserService: CS.Barotrauma.LuaCs.IParserServiceOneToManyAsync<CS.Barotrauma.LuaCs.Data.IConfigResourceInfo, CS.Barotrauma.LuaCs.Data.IConfigInfo>, configProfileInfoParserService: CS.Barotrauma.LuaCs.IParserServiceOneToManyAsync<CS.Barotrauma.LuaCs.Data.IConfigResourceInfo, CS.Barotrauma.LuaCs.Data.IConfigProfileInfo>, eventService: CS.Barotrauma.LuaCs.IEventService, commandsService: CS.Barotrauma.LuaCs.IConsoleCommandsService, infoProvider: CS.Barotrauma.LuaCs.ILuaCsInfoProvider): CS.Barotrauma.LuaCs.ConfigService
CS.Barotrauma.LuaCs.ConfigService = {}

---@param package CS.Barotrauma.ContentPackage
---@param internalName string
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.ConfigService.ApplyConfigProfile(package, internalName) end

function CS.Barotrauma.LuaCs.ConfigService.Dispose() end

---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.ConfigService.DisposeAllPackageData() end

---@param package CS.Barotrauma.ContentPackage
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.ConfigService.DisposePackageData(package) end

---@return CS.Barotrauma.LuaCs.Data.ISettingBase[]
function CS.Barotrauma.LuaCs.ConfigService.GetDisplayableConfigs() end

---@private
---@param commandsService CS.Barotrauma.LuaCs.IConsoleCommandsService
function CS.Barotrauma.LuaCs.ConfigService.InjectCommands(commandsService) end

---@private
---@param package CS.Barotrauma.ContentPackage
---@param internalName string
---@return boolean
function CS.Barotrauma.LuaCs.ConfigService.IsConsoleProtected(package, internalName) end

---@async
---@param configResources CS.Barotrauma.LuaCs.Data.IConfigResourceInfo[]
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result>
function CS.Barotrauma.LuaCs.ConfigService.LoadConfigsAsync(configResources) end

---@async
---@param configProfileResources CS.Barotrauma.LuaCs.Data.IConfigResourceInfo[]
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result>
function CS.Barotrauma.LuaCs.ConfigService.LoadConfigsProfilesAsync(configProfileResources) end

---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.ConfigService.LoadSavedConfigsValues() end

---@param setting CS.Barotrauma.LuaCs.Data.ISettingBase
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.ConfigService.LoadSavedValueForConfig(setting) end

---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.ConfigService.Reset() end

---@param setting CS.Barotrauma.LuaCs.Data.ISettingBase
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.ConfigService.SaveConfigValue(setting) end

---@generic T
---@param generic0 userdata
---@param typeIdentifier string
---@param settingFactory fun(arg: CS.System.ValueTuple<CS.Barotrauma.LuaCs.IConfigService, CS.Barotrauma.LuaCs.Data.IConfigInfo>): T
function CS.Barotrauma.LuaCs.ConfigService.RegisterSettingTypeInitializer(generic0, typeIdentifier, settingFactory) end

---@private
---@generic T
---@param generic0 userdata
---@param resources T[]
---@return T[]
function CS.Barotrauma.LuaCs.ConfigService.SelectCompatible(generic0, resources) end

---@generic T
---@param generic0 userdata
---@param package CS.Barotrauma.ContentPackage
---@param internalName string
---@return boolean
---@return T
function CS.Barotrauma.LuaCs.ConfigService.TryGetConfig(generic0, package, internalName) end

---@class CS.Barotrauma.LuaCs.ConsoleCommandsService
---@field IsDisposed boolean
---@field private _isDisposed integer
---@field private _registeredCommands CS.Barotrauma.DebugConsole.Command[]
---@overload fun(): CS.Barotrauma.LuaCs.ConsoleCommandsService
CS.Barotrauma.LuaCs.ConsoleCommandsService = {}

---@param names string
---@param onExecute fun(obj: string[])
function CS.Barotrauma.LuaCs.ConsoleCommandsService.AssignOnExecute(names, onExecute) end

function CS.Barotrauma.LuaCs.ConsoleCommandsService.Dispose() end

---@param name string
---@param help string
---@param onExecute fun(obj: string[])
---@param getValidArgs fun(): string[][]
---@param isCheat? boolean
function CS.Barotrauma.LuaCs.ConsoleCommandsService.RegisterCommand(name, help, onExecute, getValidArgs, isCheat) end

---@param name string
function CS.Barotrauma.LuaCs.ConsoleCommandsService.RemoveCommand(name) end

function CS.Barotrauma.LuaCs.ConsoleCommandsService.RemoveRegisteredCommands() end

---@class CS.Barotrauma.LuaCs.DefaultLuaRegistrar
---@field IsDisposed boolean
---@field private _loggerService CS.Barotrauma.LuaCs.ILoggerService
---@field private _safeUserDataService CS.Barotrauma.LuaCs.ISafeLuaUserDataService
---@field private _userDataService CS.Barotrauma.LuaCs.ILuaUserDataService
---@overload fun(loggerService: CS.Barotrauma.LuaCs.ILoggerService, userDataService: CS.Barotrauma.LuaCs.ILuaUserDataService, safeUserDataService: CS.Barotrauma.LuaCs.ISafeLuaUserDataService): CS.Barotrauma.LuaCs.DefaultLuaRegistrar
CS.Barotrauma.LuaCs.DefaultLuaRegistrar = {}

---@private
function CS.Barotrauma.LuaCs.DefaultLuaRegistrar.ApplyRestrictions() end

function CS.Barotrauma.LuaCs.DefaultLuaRegistrar.Dispose() end

function CS.Barotrauma.LuaCs.DefaultLuaRegistrar.RegisterAll() end

---@private
function CS.Barotrauma.LuaCs.DefaultLuaRegistrar.RegisterClient() end

---@private
function CS.Barotrauma.LuaCs.DefaultLuaRegistrar.RegisterShared() end

---@class CS.Barotrauma.LuaCs.DefaultLuaRegistrar.OnTextChangedDelegateMemberDescriptor
---@field IsStatic boolean
---@field MemberAccess CS.MoonSharp.Interpreter.Interop.BasicDescriptors.MemberDescriptorAccess
---@field Name string
---@overload fun(): CS.Barotrauma.LuaCs.DefaultLuaRegistrar.OnTextChangedDelegateMemberDescriptor
CS.Barotrauma.LuaCs.DefaultLuaRegistrar.OnTextChangedDelegateMemberDescriptor = {}

---@param obj any
---@return CS.MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCs.DefaultLuaRegistrar.OnTextChangedDelegateMemberDescriptor.GetValue(obj) end

---@param obj any
---@param value CS.MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCs.DefaultLuaRegistrar.OnTextChangedDelegateMemberDescriptor.SetValue(obj, value) end

---@class CS.Barotrauma.LuaCs.DefaultLuaRegistrar.SteamIDMemberDescriptor
---@field IsStatic boolean
---@field MemberAccess CS.MoonSharp.Interpreter.Interop.BasicDescriptors.MemberDescriptorAccess
---@field Name string
---@overload fun(): CS.Barotrauma.LuaCs.DefaultLuaRegistrar.SteamIDMemberDescriptor
CS.Barotrauma.LuaCs.DefaultLuaRegistrar.SteamIDMemberDescriptor = {}

---@param obj any
---@return CS.MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCs.DefaultLuaRegistrar.SteamIDMemberDescriptor.GetValue(obj) end

---@param obj any
---@param value CS.MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCs.DefaultLuaRegistrar.SteamIDMemberDescriptor.SetValue(obj, value) end

---@class CS.Barotrauma.LuaCs.EventService
---@field IsDisposed boolean
---@field private _isDisposed integer
---@field private _loggerService CS.Barotrauma.LuaCs.ILoggerService
---@field private _luaAliasEventFactory table<CS.Barotrauma.LuaCs.EventService.TypeStringKey, CS.System.ValueTuple<CS.Barotrauma.LuaCs.EventService.TypeStringKey, fun(arg: (fun(args: any[]): any)): CS.Barotrauma.LuaCs.Events.IEvent>>
---@field private _luaLegacyEventsSubscribers table<CS.Barotrauma.LuaCs.EventService.TypeStringKey, table<CS.Barotrauma.LuaCs.EventService.TypeStringKey, fun(args: any[]): any>>
---@field private _luaPatcher CS.Barotrauma.LuaCs.ILuaPatcher
---@field private _operationsLock CS.Barotrauma.LuaCs.AsyncReaderWriterLock
---@field private _subscribedEventDispatchers table<CS.Barotrauma.LuaCs.IEventService, CS.Barotrauma.LuaCs.IEventService>
---@field private _subscribers table<CS.Barotrauma.LuaCs.EventService.TypeStringKey, table<CS.OneOf.OneOf<CS.Barotrauma.LuaCs.Events.IEvent, string>, CS.Barotrauma.LuaCs.Events.IEvent>>
---@overload fun(loggerService: CS.Barotrauma.LuaCs.ILoggerService, luaPatcher: CS.Barotrauma.LuaCs.ILuaPatcher): CS.Barotrauma.LuaCs.EventService
CS.Barotrauma.LuaCs.EventService = {}

---@param eventName string
---@param callback fun(args: any[]): any
---@param owner any
---@overload fun(eventName: string, identifier: string, callback: (fun(args: any[]): any), owner: any)
function CS.Barotrauma.LuaCs.EventService.Add(eventName, callback, owner) end

---@param eventService CS.Barotrauma.LuaCs.IEventService
function CS.Barotrauma.LuaCs.EventService.AddDispatcherEventService(eventService) end

---@param eventName string
---@param ... any
---@return any
function CS.Barotrauma.LuaCs.EventService.Call(eventName, ...) end

function CS.Barotrauma.LuaCs.EventService.ClearAllSubscribers() end

function CS.Barotrauma.LuaCs.EventService.Dispose() end

---@param className string
---@param methodName string
---@param patch fun(self: any, args: table<string, any>): any
---@param hookMethodType? CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType
---@overload fun(identifier: string, method: CS.System.Reflection.MethodBase, patch: (fun(self: any, args: table<string, any>): any), hookType?: CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType, owner: CS.Barotrauma.LuaCs.IAssemblyPlugin)
---@overload fun(identifier: string, className: string, methodName: string, patch: (fun(self: any, args: table<string, any>): any), hookMethodType?: CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType)
---@overload fun(className: string, methodName: string, parameterNames: string[], patch: (fun(self: any, args: table<string, any>): any), hookMethodType?: CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType)
---@overload fun(identifier: string, className: string, methodName: string, parameterNames: string[], patch: (fun(self: any, args: table<string, any>): any), hookMethodType?: CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType)
function CS.Barotrauma.LuaCs.EventService.HookMethod(className, methodName, patch, hookMethodType) end

---@param className string
---@param methodName string
---@param patch fun(instance: any, ptable: CS.Barotrauma.LuaCs.LuaPatcherService.ParameterTable): CS.MoonSharp.Interpreter.DynValue
---@param hookType? CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType
---@return string
---@overload fun(identifier: string, className: string, methodName: string, patch: (fun(instance: any, ptable: CS.Barotrauma.LuaCs.LuaPatcherService.ParameterTable): CS.MoonSharp.Interpreter.DynValue), hookType?: CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType): string
---@overload fun(className: string, methodName: string, parameterTypes: string[], patch: (fun(instance: any, ptable: CS.Barotrauma.LuaCs.LuaPatcherService.ParameterTable): CS.MoonSharp.Interpreter.DynValue), hookType?: CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType): string
---@overload fun(identifier: string, className: string, methodName: string, parameterTypes: string[], patch: (fun(instance: any, ptable: CS.Barotrauma.LuaCs.LuaPatcherService.ParameterTable): CS.MoonSharp.Interpreter.DynValue), hookType?: CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType): string
function CS.Barotrauma.LuaCs.EventService.Patch(className, methodName, patch, hookType) end

---@param eventName string
---@param identifier string
function CS.Barotrauma.LuaCs.EventService.Remove(eventName, identifier) end

---@param eventService CS.Barotrauma.LuaCs.IEventService
function CS.Barotrauma.LuaCs.EventService.RemoveDispatcherEventService(eventService) end

---@param identifier string
---@param className string
---@param methodName string
---@param hookType CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType
---@return boolean
---@overload fun(identifier: string, className: string, methodName: string, parameterTypes: string[], hookType: CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType): boolean
function CS.Barotrauma.LuaCs.EventService.RemovePatch(identifier, className, methodName, hookType) end

---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.EventService.Reset() end

---@param eventName string
---@param identifier string
function CS.Barotrauma.LuaCs.EventService.Unsubscribe(eventName, identifier) end

---@generic T
---@param generic0 userdata
function CS.Barotrauma.LuaCs.EventService.ClearAllEventSubscribers(generic0) end

---@generic T
---@param generic0 userdata
---@param action fun(obj: T)
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.EventService.PublishEvent(generic0, action) end

---@generic T
---@param generic0 userdata
---@param subscriberRunner fun(args: any[]): any
function CS.Barotrauma.LuaCs.EventService.PublishLuaEvent(generic0, subscriberRunner) end

---@generic T
---@param generic0 userdata
---@param luaEventName string
---@param targetMethod string
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.EventService.RegisterLuaEventAlias(generic0, luaEventName, targetMethod) end

---@generic T
---@param generic0 userdata
---@param subscriber T
---@return CS.FluentResults.Result
---@overload fun(generic0: userdata, identifier: string, callbacks: table<string, fun(args: any[]): any>)
function CS.Barotrauma.LuaCs.EventService.Subscribe(generic0, subscriber) end

---@class CS.Barotrauma.LuaCs.EventService.TypeStringKey
---@field Type CS.System.Type
---@field TypeName string
---@field HashCode integer
---@overload fun(type: CS.System.Type): CS.Barotrauma.LuaCs.EventService.TypeStringKey
---@overload fun(typeName: string): CS.Barotrauma.LuaCs.EventService.TypeStringKey
CS.Barotrauma.LuaCs.EventService.TypeStringKey = {}

---@param x CS.Barotrauma.LuaCs.EventService.TypeStringKey
---@param y CS.Barotrauma.LuaCs.EventService.TypeStringKey
---@return boolean
function CS.Barotrauma.LuaCs.EventService.TypeStringKey.Equals(x, y) end

---@param obj CS.Barotrauma.LuaCs.EventService.TypeStringKey
---@return integer
function CS.Barotrauma.LuaCs.EventService.TypeStringKey.GetHashCode(obj) end

---@class CS.Barotrauma.LuaCs.GUIUtil
CS.Barotrauma.LuaCs.GUIUtil = {}

---@param component CS.Barotrauma.GUIComponent
---@param clearSelfFromParent? boolean
function CS.Barotrauma.LuaCs.GUIUtil.ClearChildElements(component, clearSelfFromParent) end

---@param parent CS.Barotrauma.GUIFrame
---@return CS.Barotrauma.GUILayoutGroup
function CS.Barotrauma.LuaCs.GUIUtil.CreateCenterLayout(parent) end

---@param parent CS.Barotrauma.GUIFrame
---@param split? boolean
---@return CS.System.ValueTuple<CS.Barotrauma.GUILayoutGroup, CS.Barotrauma.GUILayoutGroup>
---@overload fun(parent: CS.Barotrauma.GUILayoutGroup, split?: boolean): CS.System.ValueTuple<CS.Barotrauma.GUILayoutGroup, CS.Barotrauma.GUILayoutGroup>
function CS.Barotrauma.LuaCs.GUIUtil.CreateSidebars(parent, split) end

---@param parent CS.Barotrauma.GUILayoutGroup
---@param str CS.Barotrauma.LocalizedString
---@param font CS.Barotrauma.GUIFont
---@param adjustRatio CS.Microsoft.Xna.Framework.Vector2
---@return CS.Barotrauma.GUITextBlock
function CS.Barotrauma.LuaCs.GUIUtil.Label(parent, str, font, adjustRatio) end

---@param parent CS.Barotrauma.GUILayoutGroup
---@param adjustRatio CS.Microsoft.Xna.Framework.Vector2
---@return CS.Barotrauma.RectTransform
function CS.Barotrauma.LuaCs.GUIUtil.NewItemRectT(parent, adjustRatio) end

---@param v number
---@return string
function CS.Barotrauma.LuaCs.GUIUtil.Percentage(v) end

---@param v number
---@return integer
function CS.Barotrauma.LuaCs.GUIUtil.Round(v) end

---@param parent CS.Barotrauma.GUILayoutGroup
---@param range CS.Microsoft.Xna.Framework.Vector2
---@param steps integer
---@param labelFunc fun(arg: number): string
---@param currentValue number
---@param setter fun(obj: number)
---@param tooltip CS.Barotrauma.LocalizedString
---@param adjustRatio CS.Microsoft.Xna.Framework.Vector2
---@return CS.System.ValueTuple<CS.Barotrauma.GUIScrollBar, CS.Barotrauma.GUITextBlock>
function CS.Barotrauma.LuaCs.GUIUtil.Slider(parent, range, steps, labelFunc, currentValue, setter, tooltip, adjustRatio) end

---@param parent CS.Barotrauma.GUILayoutGroup
---@param adjustRatio CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.LuaCs.GUIUtil.Spacer(parent, adjustRatio) end

---@param parent CS.Barotrauma.GUILayoutGroup
---@param label CS.Barotrauma.LocalizedString
---@param tooltip CS.Barotrauma.LocalizedString
---@param currentValue boolean
---@param setter fun(obj: boolean)
---@param adjustRatio CS.Microsoft.Xna.Framework.Vector2
---@return CS.Barotrauma.GUITickBox
function CS.Barotrauma.LuaCs.GUIUtil.Tickbox(parent, label, tooltip, currentValue, setter, adjustRatio) end

---@generic T
---@param generic0 userdata
---@param parent CS.Barotrauma.GUILayoutGroup
---@param textFunc fun(arg: T): CS.Barotrauma.LocalizedString
---@param tooltipFunc fun(arg: T): CS.Barotrauma.LocalizedString
---@param values fun(): T
---@param currentValue T
---@param setter fun(obj: T)
---@param adjustRatio CS.Microsoft.Xna.Framework.Vector2
---@param listBoxScale? number
---@return CS.Barotrauma.GUIDropDown
function CS.Barotrauma.LuaCs.GUIUtil.Dropdown(generic0, parent, textFunc, tooltipFunc, values, currentValue, setter, adjustRatio, listBoxScale) end

---@generic T
---@param generic0 userdata
---@param parent CS.Barotrauma.GUILayoutGroup
---@param textFunc fun(arg: T): CS.Barotrauma.LocalizedString
---@param tooltipFunc fun(arg: T): CS.Barotrauma.LocalizedString
---@param currentValue T
---@param setter fun(obj: T)
---@param adjustRatio CS.Microsoft.Xna.Framework.Vector2
---@return CS.Barotrauma.GUIDropDown
function CS.Barotrauma.LuaCs.GUIUtil.DropdownEnum(generic0, parent, textFunc, tooltipFunc, currentValue, setter, adjustRatio) end

---@class CS.Barotrauma.LuaCs.HarmonyEventPatchesService
---@field IsDisposed boolean
---@field private Harmony CS.HarmonyLib.Harmony
---@field private _eventService CS.Barotrauma.LuaCs.IEventService
---@field private _impactPos CS.Microsoft.Xna.Framework.Vector2
---@field private _impactRagdoll CS.Barotrauma.Ragdoll
---@field private _impactVelocity CS.Microsoft.Xna.Framework.Vector2
---@field private _loggerService CS.Barotrauma.LuaCs.ILoggerService
---@overload fun(eventService: CS.Barotrauma.LuaCs.IEventService, loggerService: CS.Barotrauma.LuaCs.ILoggerService): CS.Barotrauma.LuaCs.HarmonyEventPatchesService
CS.Barotrauma.LuaCs.HarmonyEventPatchesService = {}

---@param __instance CS.Barotrauma.Affliction
---@param characterHealth CS.Barotrauma.CharacterHealth
---@param targetLimb CS.Barotrauma.Limb
---@param deltaTime number
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Affliction_Update_Post(__instance, characterHealth, targetLimb, deltaTime) end

---@param __instance CS.Barotrauma.CharacterHealth
---@param limbHealth CS.Barotrauma.CharacterHealth.LimbHealth
---@param newAffliction CS.Barotrauma.Affliction
---@param allowStacking boolean
---@return boolean
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.CharacterHealth_AddLimbAffliction_Pre(__instance, limbHealth, newAffliction, allowStacking) end

---@param __instance CS.Barotrauma.CharacterHealth
---@param hitLimb CS.Barotrauma.Limb
---@param attackResult CS.Barotrauma.AttackResult
---@param allowStacking boolean
---@return boolean
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.CharacterHealth_ApplyDamage_Pre(__instance, hitLimb, attackResult, allowStacking) end

---@param __result CS.Barotrauma.Character
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Character_Create_Post(__result) end

---@param __result CS.Barotrauma.AttackResult
---@param __instance CS.Barotrauma.Character
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param hitLimb CS.Barotrauma.Limb
---@param afflictions fun(): CS.Barotrauma.Affliction
---@param stun number
---@param playSound boolean
---@param attackImpulse CS.Microsoft.Xna.Framework.Vector2
---@param attacker CS.Barotrauma.Character
---@param damageMultiplier number
---@param allowStacking boolean
---@param penetration number
---@param shouldImplode boolean
---@param ignoreDamageOverlay boolean
---@param recalculateVitality boolean
---@return boolean
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Character_DamageLimb_Pre(__result, __instance, worldPosition, hitLimb, afflictions, stun, playSound, attackImpulse, attacker, damageMultiplier, allowStacking, penetration, shouldImplode, ignoreDamageOverlay, recalculateVitality) end

---@param __instance CS.Barotrauma.Character
---@param spawnPoint CS.Barotrauma.WayPoint
---@param isPvPMode boolean
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Character_GiveJobItems_Post(__instance, spawnPoint, isPvPMode) end

---@param __instance CS.Barotrauma.Character
---@param causeOfDeathAffliction CS.Barotrauma.Affliction
---@param causeOfDeath CS.Barotrauma.CauseOfDeathType
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Character_Kill_Post(__instance, causeOfDeathAffliction, causeOfDeath) end

---@param message CS.Barotrauma.Networking.ChatMessage
---@return boolean
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.ChatBox_AddMessage_Pre(message) end

---@param __instance CS.Barotrauma.Items.Components.Connection
---@param signal CS.Barotrauma.Items.Components.Signal
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Connection_SendSignal_Post(__instance, signal) end

function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.ContentPackageManager_Init_Post() end

function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.CoroutineManager_Update_Post() end

---@param command CS.Barotrauma.Identifier
---@param __result boolean
---@return boolean
---@return boolean
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.DebugConsole_IsCommandPermitted(command, __result) end

---@param deconstructor CS.Barotrauma.Items.Components.Deconstructor
---@param item CS.Barotrauma.Item
---@param allowRemove boolean
---@return boolean
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Deconstructor_ItemDeconstructed(deconstructor, item, allowRemove) end

---@param instructions fun(): CS.HarmonyLib.CodeInstruction
---@param generator CS.System.Reflection.Emit.ILGenerator
---@return fun(): CS.HarmonyLib.CodeInstruction
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Deconstructor_ProcessItem_Transpiler(instructions, generator) end

function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Dispose() end

function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.EnabledPackages_SetCore_Post() end

function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.EnabledPackages_SetRegular_Post() end

---@param message CS.Barotrauma.Networking.ChatMessage
---@return boolean
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.GameClient_AddChatMessage_Pre(message) end

---@param inc CS.Barotrauma.Networking.IReadMessage
---@return boolean
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.GameClient_ReadDataMessage_Pre(inc) end

---@param __instance CS.Barotrauma.GameSession
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.GameSession_EndMission_Post(__instance) end

function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.GameSession_EndRound_Pre() end

function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.GameSession_LoadPreviousSave_Pre() end

function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.GameSession_StartRound_Post() end

---@param __instance CS.Barotrauma.Gap
---@param hull1 CS.Barotrauma.Hull
---@param hull2 CS.Barotrauma.Hull
---@return boolean
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Gap_UpdateOxygen_Pre(__instance, hull1, hull2) end

---@param __instance CS.Barotrauma.Inventory
---@param item CS.Barotrauma.Item
---@param i integer
---@param user CS.Barotrauma.Character
---@param removeItem boolean
---@return boolean
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Inventory_PutItem_Prefix(__instance, item, i, user, removeItem) end

---@param __instance CS.Barotrauma.Inventory
---@param item CS.Barotrauma.Item
---@param index integer
---@param user CS.Barotrauma.Character
---@param swapWholeStack boolean
---@param __result boolean
---@return boolean
---@return boolean
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Inventory_TrySwapping_Prefix(__instance, item, index, user, swapWholeStack, __result) end

---@param __instance CS.Barotrauma.Item
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Item_Ctor_Post(__instance) end

---@param __instance CS.Barotrauma.Item
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Item_Remove_Post(__instance) end

---@param __instance CS.Barotrauma.Item
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Item_SecondaryUse_Pre(__instance, character) end

---@param __instance CS.Barotrauma.Item
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Item_ShallowRemove_Post(__instance) end

---@param __instance CS.Barotrauma.Item
---@param user CS.Barotrauma.Character
---@param targetLimb CS.Barotrauma.Limb
---@param useTarget CS.Barotrauma.Entity
---@return boolean
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Item_Use_Pre(__instance, user, targetLimb, useTarget) end

---@param __instance CS.Barotrauma.Screen
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.MainMenuScreen_LoadGame_Pre(__instance) end

---@param __instance CS.Barotrauma.Screen
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.MainMenuScreen_StartGame_Pre(__instance) end

---@param __instance CS.Barotrauma.Items.Components.MeleeWeapon
---@param targetFixture CS.FarseerPhysics.Dynamics.Fixture
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.MeleeWeapon_HandleImpact_Pre(__instance, targetFixture) end

---@param __instance CS.Barotrauma.Screen
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.MutableWorkshopMenu_Apply_Post(__instance) end

function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.PackageSource_Refresh_Post() end

---@private
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Patch() end

---@param deltaTime number
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.PlayerInput_Update_Pre(deltaTime) end

function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Ragdoll_ApplyImpact_Finalizer() end

---@param __instance CS.Barotrauma.Ragdoll
---@param impactPos CS.Microsoft.Xna.Framework.Vector2
---@param velocity CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Ragdoll_ApplyImpact_Pre(__instance, impactPos, velocity) end

---@param __instance CS.Barotrauma.Ragdoll
---@param __result number
---@return nil
---@return number
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Ragdoll_GetImpactDamage_Post(__instance, __result) end

---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Reset() end

---@param __instance CS.Barotrauma.Screen
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Screen_Selected_Post(__instance) end

---@param __instance CS.Barotrauma.StatusEffect
---@param deltaTime number
---@param entity CS.Barotrauma.Entity
---@param targets fun(): CS.Barotrauma.ISerializableEntity
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2 | nil
---@return boolean
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.StatusEffect_Apply_Pre(__instance, deltaTime, entity, targets, worldPosition) end

---@param value any
---@return nil
---@return any
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.SteamManager_SetServerListInfo_Pre(value) end

---@param __instance CS.Barotrauma.Screen
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.SubEditorScreen_Selected_Post(__instance) end

---@private
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.Unpatch() end

---@param __instance CS.Barotrauma.Items.Components.WifiComponent
---@param signal CS.Barotrauma.Items.Components.Signal
---@param sentFromChat boolean
---@return boolean
function CS.Barotrauma.LuaCs.HarmonyEventPatchesService.WifiComponent_TransmitSignal_Pre(__instance, signal, sentFromChat) end

---@class CS.Barotrauma.LuaCs.IAssemblyLoaderService: CS.Barotrauma.LuaCs.IService
---@field Assemblies fun(): CS.System.Reflection.Assembly
---@field AssemblyReferences fun(): CS.Microsoft.CodeAnalysis.MetadataReference
---@field Id CS.System.Guid
---@field IsReferenceOnlyMode boolean
---@field OwnerPackage CS.Barotrauma.ContentPackage
---@field InternalsAccessAssemblyName string
---@field InternalsAwareAssemblyName string
CS.Barotrauma.LuaCs.IAssemblyLoaderService = {}

---@param paths string[]
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.IAssemblyLoaderService.AddDependencyPaths(paths) end

---@param assemblyName string
---@param compileWithInternalAccess boolean
---@param syntaxTrees CS.Microsoft.CodeAnalysis.SyntaxTree[]
---@param metadataReferences CS.Microsoft.CodeAnalysis.MetadataReference[]
---@param compilationOptions CS.Microsoft.CodeAnalysis.CSharp.CSharpCompilationOptions
---@return CS.FluentResults.Result<CS.System.Reflection.Assembly>
function CS.Barotrauma.LuaCs.IAssemblyLoaderService.CompileScriptAssembly(assemblyName, compileWithInternalAccess, syntaxTrees, metadataReferences, compilationOptions) end

---@param assemblyName string
---@return CS.FluentResults.Result<CS.System.Reflection.Assembly>
function CS.Barotrauma.LuaCs.IAssemblyLoaderService.GetAssemblyByName(assemblyName) end

---@param typeName string
---@return CS.FluentResults.Result<CS.System.Type>
function CS.Barotrauma.LuaCs.IAssemblyLoaderService.GetTypeInAssemblies(typeName) end

---@return CS.FluentResults.Result<CS.System.Type[]>
function CS.Barotrauma.LuaCs.IAssemblyLoaderService.GetTypesInAssemblies() end

---@param assemblyFilePath string
---@param additionalDependencyPaths string[]
---@return CS.FluentResults.Result<CS.System.Reflection.Assembly>
function CS.Barotrauma.LuaCs.IAssemblyLoaderService.LoadAssemblyFromFile(assemblyFilePath, additionalDependencyPaths) end

---@return fun(): CS.System.Type
function CS.Barotrauma.LuaCs.IAssemblyLoaderService.UnsafeGetTypesInAssemblies() end

---@class CS.Barotrauma.LuaCs.IAssemblyLoaderService.IFactory: CS.Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.IAssemblyLoaderService.IFactory = {}

---@param initData CS.Barotrauma.LuaCs.IAssemblyLoaderService.LoaderInitData
---@return CS.Barotrauma.LuaCs.IAssemblyLoaderService
function CS.Barotrauma.LuaCs.IAssemblyLoaderService.IFactory.CreateInstance(initData) end

---@class CS.Barotrauma.LuaCs.IAssemblyLoaderService.LoaderInitData
---@field InstanceId CS.System.Guid
---@field IsReferenceMode boolean
---@field Name string
---@field OnResolvingManaged fun(arg1: CS.Barotrauma.LuaCs.IAssemblyLoaderService, arg2: CS.System.Reflection.AssemblyName): CS.System.Reflection.Assembly
---@field OnResolvingUnmanagedDll fun(arg1: CS.System.Reflection.Assembly, arg2: string): CS.System.IntPtr
---@field OnUnload fun(obj: CS.Barotrauma.LuaCs.IAssemblyLoaderService)
---@field OwnerPackage CS.Barotrauma.ContentPackage
---@overload fun(original: CS.Barotrauma.LuaCs.IAssemblyLoaderService.LoaderInitData): CS.Barotrauma.LuaCs.IAssemblyLoaderService.LoaderInitData
---@overload fun(InstanceId: CS.System.Guid, Name: string, IsReferenceMode: boolean, OwnerPackage: CS.Barotrauma.ContentPackage, OnUnload: (fun(obj: CS.Barotrauma.LuaCs.IAssemblyLoaderService)), OnResolvingManaged: (fun(arg1: CS.Barotrauma.LuaCs.IAssemblyLoaderService, arg2: CS.System.Reflection.AssemblyName): CS.System.Reflection.Assembly), OnResolvingUnmanagedDll: (fun(arg1: CS.System.Reflection.Assembly, arg2: string): CS.System.IntPtr)): CS.Barotrauma.LuaCs.IAssemblyLoaderService.LoaderInitData
CS.Barotrauma.LuaCs.IAssemblyLoaderService.LoaderInitData = {}

---@class CS.Barotrauma.LuaCs.IAssemblyManagementService: CS.Barotrauma.LuaCs.IPluginManagementService
CS.Barotrauma.LuaCs.IAssemblyManagementService = {}

---@param assemblyName CS.OneOf.OneOf<CS.System.Reflection.AssemblyName, string>
---@param excludedContexts CS.System.Guid[]
---@return CS.FluentResults.Result<CS.System.Reflection.Assembly>
---@return CS.System.Guid[]
function CS.Barotrauma.LuaCs.IAssemblyManagementService.GetLoadedAssembly(assemblyName, excludedContexts) end

---@class CS.Barotrauma.LuaCs.IAssemblyPlugin: CS.System.IDisposable
CS.Barotrauma.LuaCs.IAssemblyPlugin = {}

---@class CS.Barotrauma.LuaCs.IClientLoggerService: CS.Barotrauma.LuaCs.IReusableService
CS.Barotrauma.LuaCs.IClientLoggerService = {}

function CS.Barotrauma.LuaCs.IClientLoggerService.AddToGUIUpdateList() end

---@param message string
---@param time? number
---@param duration? number
function CS.Barotrauma.LuaCs.IClientLoggerService.ShowErrorOverlay(message, time, duration) end

---@class CS.Barotrauma.LuaCs.IConfigService: CS.Barotrauma.LuaCs.IReusableService
CS.Barotrauma.LuaCs.IConfigService = {}

---@param package CS.Barotrauma.ContentPackage
---@param internalName string
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.IConfigService.ApplyConfigProfile(package, internalName) end

---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.IConfigService.DisposeAllPackageData() end

---@param package CS.Barotrauma.ContentPackage
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.IConfigService.DisposePackageData(package) end

---@return CS.Barotrauma.LuaCs.Data.ISettingBase[]
function CS.Barotrauma.LuaCs.IConfigService.GetDisplayableConfigs() end

---@async
---@param configResources CS.Barotrauma.LuaCs.Data.IConfigResourceInfo[]
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result>
function CS.Barotrauma.LuaCs.IConfigService.LoadConfigsAsync(configResources) end

---@async
---@param configProfileResources CS.Barotrauma.LuaCs.Data.IConfigResourceInfo[]
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result>
function CS.Barotrauma.LuaCs.IConfigService.LoadConfigsProfilesAsync(configProfileResources) end

---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.IConfigService.LoadSavedConfigsValues() end

---@generic T
---@param generic0 userdata
---@param typeIdentifier string
---@param settingFactory fun(arg: CS.System.ValueTuple<CS.Barotrauma.LuaCs.IConfigService, CS.Barotrauma.LuaCs.Data.IConfigInfo>): T
function CS.Barotrauma.LuaCs.IConfigService.RegisterSettingTypeInitializer(generic0, typeIdentifier, settingFactory) end

---@class CS.Barotrauma.LuaCs.IConsoleCommandsService: CS.Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.IConsoleCommandsService = {}

---@param names string
---@param onExecute fun(obj: string[])
function CS.Barotrauma.LuaCs.IConsoleCommandsService.AssignOnExecute(names, onExecute) end

---@param name string
---@param help string
---@param onExecute fun(obj: string[])
---@param getValidArgs fun(): string[][]
---@param isCheat? boolean
function CS.Barotrauma.LuaCs.IConsoleCommandsService.RegisterCommand(name, help, onExecute, getValidArgs, isCheat) end

---@param name string
function CS.Barotrauma.LuaCs.IConsoleCommandsService.RemoveCommand(name) end

function CS.Barotrauma.LuaCs.IConsoleCommandsService.RemoveRegisteredCommands() end

---@class CS.Barotrauma.LuaCs.IDefaultLuaRegistrar: CS.Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.IDefaultLuaRegistrar = {}

function CS.Barotrauma.LuaCs.IDefaultLuaRegistrar.RegisterAll() end

---@class CS.Barotrauma.LuaCs.IEntityNetworkingService
CS.Barotrauma.LuaCs.IEntityNetworkingService = {}

---@param netVar CS.Barotrauma.LuaCs.INetworkSyncVar
function CS.Barotrauma.LuaCs.IEntityNetworkingService.DeregisterNetVar(netVar) end

---@param var CS.Barotrauma.LuaCs.INetworkSyncVar
---@return CS.System.Guid
function CS.Barotrauma.LuaCs.IEntityNetworkingService.GetNetworkIdForInstance(var) end

---@param netVar CS.Barotrauma.LuaCs.INetworkSyncVar
function CS.Barotrauma.LuaCs.IEntityNetworkingService.RegisterNetVar(netVar) end

---@param netVar CS.Barotrauma.LuaCs.INetworkSyncVar
---@overload fun(netVar: CS.Barotrauma.LuaCs.INetworkSyncVar, connection: CS.Barotrauma.Networking.NetworkConnection)
function CS.Barotrauma.LuaCs.IEntityNetworkingService.SendNetVar(netVar) end

---@class CS.Barotrauma.LuaCs.IEventService: CS.Barotrauma.LuaCs.IReusableService
CS.Barotrauma.LuaCs.IEventService = {}

---@param eventService CS.Barotrauma.LuaCs.IEventService
function CS.Barotrauma.LuaCs.IEventService.AddDispatcherEventService(eventService) end

function CS.Barotrauma.LuaCs.IEventService.ClearAllSubscribers() end

---@param eventService CS.Barotrauma.LuaCs.IEventService
function CS.Barotrauma.LuaCs.IEventService.RemoveDispatcherEventService(eventService) end

---@generic T
---@param generic0 userdata
function CS.Barotrauma.LuaCs.IEventService.ClearAllEventSubscribers(generic0) end

---@generic T
---@param generic0 userdata
---@param action fun(obj: T)
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.IEventService.PublishEvent(generic0, action) end

---@generic T
---@param generic0 userdata
---@param subscriber T
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.IEventService.Subscribe(generic0, subscriber) end

---@generic T
---@param generic0 userdata
---@param subscriber T
function CS.Barotrauma.LuaCs.IEventService.Unsubscribe(generic0, subscriber) end

---@class CS.Barotrauma.LuaCs.ILoggerService: CS.Barotrauma.LuaCs.IReusableService
CS.Barotrauma.LuaCs.ILoggerService = {}

---@param exception CS.System.Exception
---@param prefix string
---@overload fun(ex: CS.System.Exception, origin: CS.Barotrauma.LuaCs.LuaCsMessageOrigin)
function CS.Barotrauma.LuaCs.ILoggerService.HandleException(exception, prefix) end

---@param message string
---@param color CS.Microsoft.Xna.Framework.Color | nil
---@param messageType? CS.Barotrauma.Networking.ServerLog.MessageType
function CS.Barotrauma.LuaCs.ILoggerService.Log(message, color, messageType) end

---@param message string
---@param color CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.LuaCs.ILoggerService.LogDebug(message, color) end

---@param message string
function CS.Barotrauma.LuaCs.ILoggerService.LogDebugError(message) end

---@param message string
function CS.Barotrauma.LuaCs.ILoggerService.LogDebugWarning(message) end

---@param message string
---@overload fun(message: string, origin: CS.Barotrauma.LuaCs.LuaCsMessageOrigin)
function CS.Barotrauma.LuaCs.ILoggerService.LogError(message) end

---@param message string
---@param serverColor CS.Microsoft.Xna.Framework.Color | nil
---@param clientColor CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.LuaCs.ILoggerService.LogMessage(message, serverColor, clientColor) end

---@param result CS.FluentResults.Result
function CS.Barotrauma.LuaCs.ILoggerService.LogResults(result) end

---@param message string
function CS.Barotrauma.LuaCs.ILoggerService.LogWarning(message) end

function CS.Barotrauma.LuaCs.ILoggerService.ProcessLogs() end

---@param subscriber CS.Barotrauma.LuaCs.ILoggerSubscriber
function CS.Barotrauma.LuaCs.ILoggerService.Subscribe(subscriber) end

---@param subscriber CS.Barotrauma.LuaCs.ILoggerSubscriber
function CS.Barotrauma.LuaCs.ILoggerService.Unsubscribe(subscriber) end

---@class CS.Barotrauma.LuaCs.ILoggerSubscriber
CS.Barotrauma.LuaCs.ILoggerSubscriber = {}

---@param pendingLog CS.Barotrauma.LuaCs.PendingLog
function CS.Barotrauma.LuaCs.ILoggerSubscriber.OnLog(pendingLog) end

---@class CS.Barotrauma.LuaCs.ILuaConfigService: CS.Barotrauma.LuaCs.ILuaService
CS.Barotrauma.LuaCs.ILuaConfigService = {}

---@param setting CS.Barotrauma.LuaCs.Data.ISettingBase
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.ILuaConfigService.LoadSavedValueForConfig(setting) end

---@param setting CS.Barotrauma.LuaCs.Data.ISettingBase
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.ILuaConfigService.SaveConfigValue(setting) end

---@generic T
---@param generic0 userdata
---@param package CS.Barotrauma.ContentPackage
---@param internalName string
---@return boolean
---@return T
function CS.Barotrauma.LuaCs.ILuaConfigService.TryGetConfig(generic0, package, internalName) end

---@class CS.Barotrauma.LuaCs.ILuaCsInfoProvider: CS.Barotrauma.LuaCs.IService
---@field CurrentRunState CS.Barotrauma.RunState
---@field HideUserNamesInLogs boolean
---@field IsCsEnabled boolean
---@field LuaCsForBarotraumaPackage CS.Barotrauma.ContentPackage
---@field UseCaching boolean
CS.Barotrauma.LuaCs.ILuaCsInfoProvider = {}

---@class CS.Barotrauma.LuaCs.ILuaDataService: CS.Barotrauma.LuaCs.ILuaService
CS.Barotrauma.LuaCs.ILuaDataService = {}

---@class CS.Barotrauma.LuaCs.ILuaEventService: CS.Barotrauma.LuaCs.ILuaSafeEventService
CS.Barotrauma.LuaCs.ILuaEventService = {}

---@class CS.Barotrauma.LuaCs.ILuaNetworkingService: CS.Barotrauma.LuaCs.ILuaService
CS.Barotrauma.LuaCs.ILuaNetworkingService = {}

---@class CS.Barotrauma.LuaCs.ILuaPackageManagementService: CS.Barotrauma.LuaCs.ILuaService
CS.Barotrauma.LuaCs.ILuaPackageManagementService = {}

---@class CS.Barotrauma.LuaCs.ILuaPackageService: CS.Barotrauma.LuaCs.ILuaService
CS.Barotrauma.LuaCs.ILuaPackageService = {}

---@class CS.Barotrauma.LuaCs.ILuaPatcher: CS.Barotrauma.LuaCs.IReusableService
CS.Barotrauma.LuaCs.ILuaPatcher = {}

---@param className string
---@param methodName string
---@param patch fun(self: any, args: table<string, any>): any
---@param hookMethodType? CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType
---@overload fun(identifier: string, method: CS.System.Reflection.MethodBase, patch: (fun(self: any, args: table<string, any>): any), hookType?: CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType, owner: CS.Barotrauma.LuaCs.IAssemblyPlugin)
---@overload fun(identifier: string, className: string, methodName: string, patch: (fun(self: any, args: table<string, any>): any), hookMethodType?: CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType)
---@overload fun(className: string, methodName: string, parameterNames: string[], patch: (fun(self: any, args: table<string, any>): any), hookMethodType?: CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType)
---@overload fun(identifier: string, className: string, methodName: string, parameterNames: string[], patch: (fun(self: any, args: table<string, any>): any), hookMethodType?: CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType)
function CS.Barotrauma.LuaCs.ILuaPatcher.HookMethod(className, methodName, patch, hookMethodType) end

---@param className string
---@param methodName string
---@param patch fun(instance: any, ptable: CS.Barotrauma.LuaCs.LuaPatcherService.ParameterTable): CS.MoonSharp.Interpreter.DynValue
---@param hookType? CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType
---@return string
---@overload fun(identifier: string, className: string, methodName: string, patch: (fun(instance: any, ptable: CS.Barotrauma.LuaCs.LuaPatcherService.ParameterTable): CS.MoonSharp.Interpreter.DynValue), hookType?: CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType): string
---@overload fun(className: string, methodName: string, parameterTypes: string[], patch: (fun(instance: any, ptable: CS.Barotrauma.LuaCs.LuaPatcherService.ParameterTable): CS.MoonSharp.Interpreter.DynValue), hookType?: CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType): string
---@overload fun(identifier: string, className: string, methodName: string, parameterTypes: string[], patch: (fun(instance: any, ptable: CS.Barotrauma.LuaCs.LuaPatcherService.ParameterTable): CS.MoonSharp.Interpreter.DynValue), hookType?: CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType): string
function CS.Barotrauma.LuaCs.ILuaPatcher.Patch(className, methodName, patch, hookType) end

---@param identifier string
---@param className string
---@param methodName string
---@param hookType CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType
---@return boolean
---@overload fun(identifier: string, className: string, methodName: string, parameterTypes: string[], hookType: CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType): boolean
function CS.Barotrauma.LuaCs.ILuaPatcher.RemovePatch(identifier, className, methodName, hookType) end

---@class CS.Barotrauma.LuaCs.ILuaSafeEventService: CS.Barotrauma.LuaCs.ILuaService
CS.Barotrauma.LuaCs.ILuaSafeEventService = {}

---@param eventName string
---@param identifier string
function CS.Barotrauma.LuaCs.ILuaSafeEventService.Unsubscribe(eventName, identifier) end

---@generic T
---@param generic0 userdata
---@param subscriberRunner fun(args: any[]): any
function CS.Barotrauma.LuaCs.ILuaSafeEventService.PublishLuaEvent(generic0, subscriberRunner) end

---@generic T
---@param generic0 userdata
---@param luaEventName string
---@param targetMethod string
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.ILuaSafeEventService.RegisterLuaEventAlias(generic0, luaEventName, targetMethod) end

---@generic T
---@param generic0 userdata
---@param identifier string
---@param callbacks table<string, fun(args: any[]): any>
function CS.Barotrauma.LuaCs.ILuaSafeEventService.Subscribe(generic0, identifier, callbacks) end

---@class CS.Barotrauma.LuaCs.ILuaScriptLoader: CS.Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.ILuaScriptLoader = {}

---@async
---@param resourceInfos CS.Barotrauma.LuaCs.Data.ILuaScriptResourceInfo[]
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result<CS.System.ValueTuple<CS.Barotrauma.ContentPath, CS.FluentResults.Result<string>>[]>>
function CS.Barotrauma.LuaCs.ILuaScriptLoader.CacheResourcesAsync(resourceInfos) end

function CS.Barotrauma.LuaCs.ILuaScriptLoader.ClearCaches() end

---@param useCaching boolean
function CS.Barotrauma.LuaCs.ILuaScriptLoader.SetCachingPolicy(useCaching) end

---@class CS.Barotrauma.LuaCs.ILuaScriptManagementService: CS.Barotrauma.LuaCs.IReusableService
---@field InternalScript CS.MoonSharp.Interpreter.Script
CS.Barotrauma.LuaCs.ILuaScriptManagementService = {}

---@param luaFunction any
---@param ... any
---@return CS.MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCs.ILuaScriptManagementService.CallFunctionSafe(luaFunction, ...) end

---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.ILuaScriptManagementService.DisposeAllPackageResources() end

---@param package CS.Barotrauma.ContentPackage
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.ILuaScriptManagementService.DisposePackageResources(package) end

---@param code string
---@return CS.FluentResults.Result<CS.MoonSharp.Interpreter.DynValue>
function CS.Barotrauma.LuaCs.ILuaScriptManagementService.DoString(code) end

---@param executionOrder CS.Barotrauma.LuaCs.Data.ILuaScriptResourceInfo[]
---@param enableSandbox boolean
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.ILuaScriptManagementService.ExecuteLoadedScripts(executionOrder, enableSandbox) end

---@param tableName string
---@return any
function CS.Barotrauma.LuaCs.ILuaScriptManagementService.GetGlobalTableValue(tableName) end

---@async
---@param resourcesInfo CS.Barotrauma.LuaCs.Data.ILuaScriptResourceInfo[]
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result>
function CS.Barotrauma.LuaCs.ILuaScriptManagementService.LoadScriptResourcesAsync(resourcesInfo) end

---@param useCaching boolean
function CS.Barotrauma.LuaCs.ILuaScriptManagementService.SetCachingPolicy(useCaching) end

---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.ILuaScriptManagementService.UnloadActiveScripts() end

---@class CS.Barotrauma.LuaCs.ILuaService: CS.Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.ILuaService = {}

---@class CS.Barotrauma.LuaCs.ILuaUserDataService: CS.Barotrauma.LuaCs.IReusableService
---@field Descriptors fun(): CS.System.Collections.Generic.KeyValuePair<string, CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor>
CS.Barotrauma.LuaCs.ILuaUserDataService = {}

---@param userdata any
function CS.Barotrauma.LuaCs.ILuaUserDataService.AddCallMetaTable(userdata) end

---@param IUUD CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param fieldName string
---@param value CS.MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCs.ILuaUserDataService.AddField(IUUD, fieldName, value) end

---@param IUUD CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param methodName string
---@param __function__ any
function CS.Barotrauma.LuaCs.ILuaUserDataService.AddMethod(IUUD, methodName, __function__) end

---@param typeName string
---@return any
function CS.Barotrauma.LuaCs.ILuaUserDataService.CreateEnumTable(typeName) end

---@param typeName string
---@return any
function CS.Barotrauma.LuaCs.ILuaUserDataService.CreateStatic(typeName) end

---@param scriptObject CS.MoonSharp.Interpreter.DynValue
---@param desiredTypeDescriptor CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@return CS.MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCs.ILuaUserDataService.CreateUserDataFromDescriptor(scriptObject, desiredTypeDescriptor) end

---@param scriptObject CS.MoonSharp.Interpreter.DynValue
---@param desiredType CS.System.Type
---@return CS.MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCs.ILuaUserDataService.CreateUserDataFromType(scriptObject, desiredType) end

---@param obj any
---@param memberName string
---@return boolean
function CS.Barotrauma.LuaCs.ILuaUserDataService.HasMember(obj, memberName) end

---@param typeName string
---@return boolean
function CS.Barotrauma.LuaCs.ILuaUserDataService.IsRegistered(typeName) end

---@param obj any
---@param typeName string
---@return boolean
function CS.Barotrauma.LuaCs.ILuaUserDataService.IsTargetType(obj, typeName) end

---@param IUUD CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param fieldName string
function CS.Barotrauma.LuaCs.ILuaUserDataService.MakeFieldAccessible(IUUD, fieldName) end

---@param IUUD CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param methodName string
---@param parameters string[]
function CS.Barotrauma.LuaCs.ILuaUserDataService.MakeMethodAccessible(IUUD, methodName, parameters) end

---@param IUUD CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param propertyName string
function CS.Barotrauma.LuaCs.ILuaUserDataService.MakePropertyAccessible(IUUD, propertyName) end

---@param typeName string
function CS.Barotrauma.LuaCs.ILuaUserDataService.RegisterExtensionType(typeName) end

---@param typeName string
---@return CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor
function CS.Barotrauma.LuaCs.ILuaUserDataService.RegisterType(typeName) end

---@param IUUD CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param memberName string
function CS.Barotrauma.LuaCs.ILuaUserDataService.RemoveMember(IUUD, memberName) end

---@param obj any
---@return string
function CS.Barotrauma.LuaCs.ILuaUserDataService.TypeOf(obj) end

---@param typeName string
---@param deleteHistory? boolean
function CS.Barotrauma.LuaCs.ILuaUserDataService.UnregisterType(typeName, deleteHistory) end

---@class CS.Barotrauma.LuaCs.IModConfigService: CS.Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.IModConfigService = {}

---@async
---@param src CS.Barotrauma.ContentPackage
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result<CS.Barotrauma.LuaCs.Data.IModConfigInfo>>
function CS.Barotrauma.LuaCs.IModConfigService.CreateConfigAsync(src) end

---@async
---@param src CS.Barotrauma.ContentPackage[]
---@return CS.System.Threading.Tasks.Task<CS.System.ValueTuple<CS.Barotrauma.ContentPackage, CS.FluentResults.Result<CS.Barotrauma.LuaCs.Data.IModConfigInfo>>[]>
function CS.Barotrauma.LuaCs.IModConfigService.CreateConfigsAsync(src) end

---@class CS.Barotrauma.LuaCs.INetCallback
---@field CallbackId integer
CS.Barotrauma.LuaCs.INetCallback = {}

---@class CS.Barotrauma.LuaCs.INetworkIdProvider: CS.Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.INetworkIdProvider = {}

---@param instance CS.Barotrauma.LuaCs.Data.IDataInfo
---@return CS.System.Guid
---@overload fun(instance: CS.Barotrauma.LuaCs.Data.IDataInfo, attachedItemComponent: CS.Barotrauma.Items.Components.ItemComponent): CS.System.Guid
function CS.Barotrauma.LuaCs.INetworkIdProvider.GetNetworkIdForInstance(instance) end

---@class CS.Barotrauma.LuaCs.INetworkSyncVar: CS.Barotrauma.LuaCs.Data.IDataInfo
---@field InstanceId CS.System.Guid
---@field SyncType CS.Barotrauma.LuaCs.NetSync
---@field WritePermissions CS.Barotrauma.Networking.ClientPermissions
CS.Barotrauma.LuaCs.INetworkSyncVar = {}

---@param message CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.LuaCs.INetworkSyncVar.ReadNetMessage(message) end

---@param networkingService CS.Barotrauma.LuaCs.IEntityNetworkingService
function CS.Barotrauma.LuaCs.INetworkSyncVar.SetNetworkOwner(networkingService) end

---@param message CS.Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.LuaCs.INetworkSyncVar.WriteNetMessage(message) end

---@class CS.Barotrauma.LuaCs.INetworkingService: CS.Barotrauma.LuaCs.IReusableService
---@field IsActive boolean
---@field IsSynchronized boolean
CS.Barotrauma.LuaCs.INetworkingService = {}

---@param netId string
---@param action fun(netMessage: CS.Barotrauma.Networking.IReadMessage)
---@overload fun(netId: CS.System.Guid, action: (fun(netMessage: CS.Barotrauma.Networking.IReadMessage)))
function CS.Barotrauma.LuaCs.INetworkingService.Receive(netId, action) end

---@param netMessage CS.Barotrauma.Networking.IWriteMessage
---@param deliveryMethod? CS.Barotrauma.Networking.DeliveryMethod
function CS.Barotrauma.LuaCs.INetworkingService.SendToServer(netMessage, deliveryMethod) end

---@param netId string
---@return CS.Barotrauma.Networking.IWriteMessage
---@overload fun(netId: CS.System.Guid): CS.Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.LuaCs.INetworkingService.Start(netId) end

---@class CS.Barotrauma.LuaCs.IPackageManagementService: CS.Barotrauma.LuaCs.IReusableService
CS.Barotrauma.LuaCs.IPackageManagementService = {}

---@param executionOrder CS.Barotrauma.ContentPackage[]
---@param executeCsAssemblies boolean
---@param enableLuaSandbox boolean
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.IPackageManagementService.ExecuteLoadedPackages(executionOrder, executeCsAssemblies, enableLuaSandbox) end

---@return CS.Barotrauma.ContentPackage[]
function CS.Barotrauma.LuaCs.IPackageManagementService.GetAllLoadedPackages() end

---@return CS.Barotrauma.ContentPackage[]
function CS.Barotrauma.LuaCs.IPackageManagementService.GetLoadedUnrestrictedPackages() end

---@param package CS.Barotrauma.ContentPackage
---@return CS.FluentResults.Result<CS.Barotrauma.LuaCs.Data.IModConfigInfo>
function CS.Barotrauma.LuaCs.IPackageManagementService.GetModConfigForPackage(package) end

---@return boolean
function CS.Barotrauma.LuaCs.IPackageManagementService.IsAnyPackageLoaded() end

---@return boolean
function CS.Barotrauma.LuaCs.IPackageManagementService.IsAnyPackageRunning() end

---@param package CS.Barotrauma.ContentPackage
---@return boolean
function CS.Barotrauma.LuaCs.IPackageManagementService.IsPackageRunning(package) end

---@param package CS.Barotrauma.ContentPackage
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.IPackageManagementService.LoadPackageInfo(package) end

---@param packages CS.Barotrauma.ContentPackage[]
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.IPackageManagementService.LoadPackagesInfo(packages) end

---@param package CS.Barotrauma.ContentPackage
---@return boolean
function CS.Barotrauma.LuaCs.IPackageManagementService.PackageContainsAnyRunnableResource(package) end

---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.IPackageManagementService.StopRunningPackages() end

---@param packages CS.Barotrauma.ContentPackage[]
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.IPackageManagementService.SyncLoadedPackagesList(packages) end

---@param name string
---@return boolean
---@return CS.Barotrauma.ContentPackage
function CS.Barotrauma.LuaCs.IPackageManagementService.TryGetLoadedPackageByName(name) end

---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.IPackageManagementService.UnloadAllPackages() end

---@param package CS.Barotrauma.ContentPackage
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.IPackageManagementService.UnloadPackage(package) end

---@param packages CS.Barotrauma.ContentPackage[]
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.IPackageManagementService.UnloadPackages(packages) end

---@class CS.Barotrauma.LuaCs.IParserService<TSrc, TOut>: CS.Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.IParserService = {}

---@class CS.Barotrauma.LuaCs.IParserServiceAsync<TSrc, TOut>: CS.Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.IParserServiceAsync = {}

---@class CS.Barotrauma.LuaCs.IParserServiceOneToManyAsync<TSrc, TOut>: CS.Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.IParserServiceOneToManyAsync = {}

---@class CS.Barotrauma.LuaCs.IPluginManagementService: CS.Barotrauma.LuaCs.IReusableService
CS.Barotrauma.LuaCs.IPluginManagementService = {}

---@param executionOrder CS.Barotrauma.ContentPackage[]
---@param excludeAlreadyRunningPackages? boolean
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.IPluginManagementService.ActivatePluginInstances(executionOrder, excludeAlreadyRunningPackages) end

---@param typeName string
---@param isByRefType? boolean
---@param includeInterfaces? boolean
---@param includeDefaultContext? boolean
---@return CS.System.Type
function CS.Barotrauma.LuaCs.IPluginManagementService.GetType(typeName, isByRefType, includeInterfaces, includeDefaultContext) end

---@param resources CS.Barotrauma.LuaCs.Data.IAssemblyResourceInfo[]
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.IPluginManagementService.LoadAssemblyResources(resources) end

---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.IPluginManagementService.UnloadManagedAssemblies() end

---@generic T
---@param generic0 userdata
---@param includeInterfaces? boolean
---@param includeAbstractTypes? boolean
---@param includeDefaultContext? boolean
---@return CS.FluentResults.Result<CS.System.Type[]>
function CS.Barotrauma.LuaCs.IPluginManagementService.GetImplementingTypes(generic0, includeInterfaces, includeAbstractTypes, includeDefaultContext) end

---@generic TPlugin
---@param generic0 userdata
---@return boolean
---@return CS.Barotrauma.ContentPackage
function CS.Barotrauma.LuaCs.IPluginManagementService.TryGetPackageForPlugin(generic0) end

---@class CS.Barotrauma.LuaCs.IPluginService: CS.Barotrauma.LuaCs.IReusableService
CS.Barotrauma.LuaCs.IPluginService = {}

---@param newState CS.Barotrauma.LuaCs.PluginRunState
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.IPluginService.AdvancePluginStates(newState) end

---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.IPluginService.DisposePlugins() end

---@return CS.Barotrauma.LuaCs.PluginRunState
function CS.Barotrauma.LuaCs.IPluginService.GetPluginRunState() end

---@param friendlyName string
---@return boolean
function CS.Barotrauma.LuaCs.IPluginService.IsAssemblyLoaded(friendlyName) end

---@generic T
---@param generic0 userdata
---@return CS.FluentResults.Result<T[]>
function CS.Barotrauma.LuaCs.IPluginService.GetLoadedPluginTypesInPackage(generic0) end

---@generic T
---@param generic0 userdata
---@param assemblyResourcesInfo fun(): CS.Barotrauma.LuaCs.Data.IAssemblyResourceInfo
---@param injectServices boolean
---@return CS.FluentResults.Result
---@return T[]
function CS.Barotrauma.LuaCs.IPluginService.LoadAndInstanceTypes(generic0, assemblyResourcesInfo, injectServices) end

---@class CS.Barotrauma.LuaCs.IReusableService: CS.Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.IReusableService = {}

---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.IReusableService.Reset() end

---@class CS.Barotrauma.LuaCs.ISafeLuaUserDataService: CS.Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.ISafeLuaUserDataService = {}

---@param userdata any
function CS.Barotrauma.LuaCs.ISafeLuaUserDataService.AddCallMetaTable(userdata) end

---@param IUUD CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param fieldName string
---@param value CS.MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCs.ISafeLuaUserDataService.AddField(IUUD, fieldName, value) end

---@param IUUD CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param methodName string
---@param __function__ any
function CS.Barotrauma.LuaCs.ISafeLuaUserDataService.AddMethod(IUUD, methodName, __function__) end

---@param typeName string
---@return any
function CS.Barotrauma.LuaCs.ISafeLuaUserDataService.CreateEnumTable(typeName) end

---@param typeName string
---@return any
function CS.Barotrauma.LuaCs.ISafeLuaUserDataService.CreateStatic(typeName) end

---@param scriptObject CS.MoonSharp.Interpreter.DynValue
---@param desiredTypeDescriptor CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@return CS.MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCs.ISafeLuaUserDataService.CreateUserDataFromDescriptor(scriptObject, desiredTypeDescriptor) end

---@param scriptObject CS.MoonSharp.Interpreter.DynValue
---@param desiredType CS.System.Type
---@return CS.MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCs.ISafeLuaUserDataService.CreateUserDataFromType(scriptObject, desiredType) end

---@param obj any
---@param memberName string
---@return boolean
function CS.Barotrauma.LuaCs.ISafeLuaUserDataService.HasMember(obj, memberName) end

---@param typeName string
---@return boolean
function CS.Barotrauma.LuaCs.ISafeLuaUserDataService.IsAllowed(typeName) end

---@param typeName string
---@return boolean
function CS.Barotrauma.LuaCs.ISafeLuaUserDataService.IsRegistered(typeName) end

---@param obj any
---@param typeName string
---@return boolean
function CS.Barotrauma.LuaCs.ISafeLuaUserDataService.IsTargetType(obj, typeName) end

---@param IUUD CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param fieldName string
function CS.Barotrauma.LuaCs.ISafeLuaUserDataService.MakeFieldAccessible(IUUD, fieldName) end

---@param IUUD CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param methodName string
---@param parameters string[]
function CS.Barotrauma.LuaCs.ISafeLuaUserDataService.MakeMethodAccessible(IUUD, methodName, parameters) end

---@param IUUD CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param propertyName string
function CS.Barotrauma.LuaCs.ISafeLuaUserDataService.MakePropertyAccessible(IUUD, propertyName) end

---@param typeName string
function CS.Barotrauma.LuaCs.ISafeLuaUserDataService.RegisterExtensionType(typeName) end

---@param typeName string
---@return CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor
function CS.Barotrauma.LuaCs.ISafeLuaUserDataService.RegisterType(typeName) end

---@param IUUD CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param memberName string
function CS.Barotrauma.LuaCs.ISafeLuaUserDataService.RemoveMember(IUUD, memberName) end

---@param obj any
---@return string
function CS.Barotrauma.LuaCs.ISafeLuaUserDataService.TypeOf(obj) end

---@param typeName string
---@param deleteHistory? boolean
function CS.Barotrauma.LuaCs.ISafeLuaUserDataService.UnregisterType(typeName, deleteHistory) end

---@class CS.Barotrauma.LuaCs.ISafeStorageService: CS.Barotrauma.LuaCs.IStorageService
CS.Barotrauma.LuaCs.ISafeStorageService = {}

---@class CS.Barotrauma.LuaCs.ISafeStorageValidation
CS.Barotrauma.LuaCs.ISafeStorageValidation = {}

---@param path string
---@param readOnly? boolean
function CS.Barotrauma.LuaCs.ISafeStorageValidation.AddFileToWhitelist(path, readOnly) end

---@param paths string[]
---@param readOnly? boolean
function CS.Barotrauma.LuaCs.ISafeStorageValidation.AddFilesToWhitelist(paths, readOnly) end

function CS.Barotrauma.LuaCs.ISafeStorageValidation.ClearAllWhitelists() end

---@param path string
---@param readOnly boolean
---@param checkWhitelistOnly? boolean
---@return boolean
function CS.Barotrauma.LuaCs.ISafeStorageValidation.IsFileAccessible(path, readOnly, checkWhitelistOnly) end

---@param path string
function CS.Barotrauma.LuaCs.ISafeStorageValidation.RemoveFileFromAllWhitelists(path) end

---@param filePaths string[]
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.ISafeStorageValidation.SetReadOnlyWhitelist(filePaths) end

---@param filePaths string[]
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.ISafeStorageValidation.SetReadWriteWhitelist(filePaths) end

---@class CS.Barotrauma.LuaCs.IService: CS.System.IDisposable
---@field IsDisposed boolean
CS.Barotrauma.LuaCs.IService = {}

---@overload fun(service: CS.Barotrauma.LuaCs.IService)
function CS.Barotrauma.LuaCs.IService.CheckDisposed() end

---@class CS.Barotrauma.LuaCs.IServicesProvider
---@field OnServiceInstanced CS.EventFacade<fun(arg1: CS.System.Type, arg2: CS.Barotrauma.LuaCs.IService)>
CS.Barotrauma.LuaCs.IServicesProvider = {}

function CS.Barotrauma.LuaCs.IServicesProvider.CompileAndRun() end

function CS.Barotrauma.LuaCs.IServicesProvider.DisposeAndReset() end

---@generic TSvc
---@param generic0 userdata
---@return TSvc[]
function CS.Barotrauma.LuaCs.IServicesProvider.GetAllServices(generic0) end

---@generic TSvcInterface
---@param generic0 userdata
---@return TSvcInterface
function CS.Barotrauma.LuaCs.IServicesProvider.GetService(generic0) end

---@generic T
---@param generic0 userdata
---@param inst T
function CS.Barotrauma.LuaCs.IServicesProvider.InjectServices(generic0, inst) end

---@generic TSvcInterface
---@param generic0 userdata
---@param factory fun(arg: CS.LightInject.ServiceContainer): TSvcInterface
function CS.Barotrauma.LuaCs.IServicesProvider.RegisterServiceResolver(generic0, factory) end

---@generic TSvcInterface
---@generic TService
---@param generic0 userdata
---@param generic1 userdata
---@param lifetime CS.Barotrauma.LuaCs.ServiceLifetime
---@param lifetimeInstance CS.LightInject.ILifetime
---@overload fun(generic0: userdata, generic1: userdata, name: string, lifetime: CS.Barotrauma.LuaCs.ServiceLifetime, lifetimeInstance: CS.LightInject.ILifetime)
function CS.Barotrauma.LuaCs.IServicesProvider.RegisterServiceType(generic0, generic1, lifetime, lifetimeInstance) end

---@generic TSvcInterface
---@param generic0 userdata
---@return boolean
---@return TSvcInterface
---@overload fun(generic0: userdata, name: string): boolean, TSvcInterface
function CS.Barotrauma.LuaCs.IServicesProvider.TryGetService(generic0) end

---@class CS.Barotrauma.LuaCs.ISettingsMenuSystem: CS.Barotrauma.LuaCs.ISystem
CS.Barotrauma.LuaCs.ISettingsMenuSystem = {}

function CS.Barotrauma.LuaCs.ISettingsMenuSystem.RefreshOpenSettingsMenu() end

---@class CS.Barotrauma.LuaCs.IStorageService: CS.Barotrauma.LuaCs.IService
---@field UseCaching boolean
CS.Barotrauma.LuaCs.IStorageService = {}

---@param directoryPath string
---@return CS.FluentResults.Result<boolean>
function CS.Barotrauma.LuaCs.IStorageService.DirectoryExists(directoryPath) end

---@param filePath string
---@return CS.FluentResults.Result<boolean>
function CS.Barotrauma.LuaCs.IStorageService.FileExists(filePath) end

---@param package CS.Barotrauma.ContentPackage
---@param localSubfolder string
---@param regexFilter string
---@param searchRecursively boolean
---@return CS.FluentResults.Result<string[]>
function CS.Barotrauma.LuaCs.IStorageService.FindFilesInPackage(package, localSubfolder, regexFilter, searchRecursively) end

---@param package CS.Barotrauma.ContentPackage
---@param localFilePath string
---@return CS.FluentResults.Result<integer[]>
function CS.Barotrauma.LuaCs.IStorageService.LoadLocalBinary(package, localFilePath) end

---@async
---@param package CS.Barotrauma.ContentPackage
---@param localFilePath string
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result<integer[]>>
function CS.Barotrauma.LuaCs.IStorageService.LoadLocalBinaryAsync(package, localFilePath) end

---@param package CS.Barotrauma.ContentPackage
---@param localFilePath string
---@return CS.FluentResults.Result<string>
function CS.Barotrauma.LuaCs.IStorageService.LoadLocalText(package, localFilePath) end

---@async
---@param package CS.Barotrauma.ContentPackage
---@param localFilePath string
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result<string>>
function CS.Barotrauma.LuaCs.IStorageService.LoadLocalTextAsync(package, localFilePath) end

---@param package CS.Barotrauma.ContentPackage
---@param localFilePath string
---@return CS.FluentResults.Result<CS.System.Xml.Linq.XDocument>
function CS.Barotrauma.LuaCs.IStorageService.LoadLocalXml(package, localFilePath) end

---@async
---@param package CS.Barotrauma.ContentPackage
---@param localFilePath string
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result<CS.System.Xml.Linq.XDocument>>
function CS.Barotrauma.LuaCs.IStorageService.LoadLocalXmlAsync(package, localFilePath) end

---@param filePath CS.Barotrauma.ContentPath
---@return CS.FluentResults.Result<integer[]>
function CS.Barotrauma.LuaCs.IStorageService.LoadPackageBinary(filePath) end

---@async
---@param filePath CS.Barotrauma.ContentPath
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result<integer[]>>
function CS.Barotrauma.LuaCs.IStorageService.LoadPackageBinaryAsync(filePath) end

---@param filePaths CS.Barotrauma.ContentPath[]
---@return CS.System.ValueTuple<CS.Barotrauma.ContentPath, CS.FluentResults.Result<integer[]>>[]
function CS.Barotrauma.LuaCs.IStorageService.LoadPackageBinaryFiles(filePaths) end

---@async
---@param filePaths CS.Barotrauma.ContentPath[]
---@return CS.System.Threading.Tasks.Task<CS.System.ValueTuple<CS.Barotrauma.ContentPath, CS.FluentResults.Result<integer[]>>[]>
function CS.Barotrauma.LuaCs.IStorageService.LoadPackageBinaryFilesAsync(filePaths) end

---@param filePath CS.Barotrauma.ContentPath
---@return CS.FluentResults.Result<string>
function CS.Barotrauma.LuaCs.IStorageService.LoadPackageText(filePath) end

---@async
---@param filePath CS.Barotrauma.ContentPath
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result<string>>
function CS.Barotrauma.LuaCs.IStorageService.LoadPackageTextAsync(filePath) end

---@param filePaths CS.Barotrauma.ContentPath[]
---@return CS.System.ValueTuple<CS.Barotrauma.ContentPath, CS.FluentResults.Result<string>>[]
function CS.Barotrauma.LuaCs.IStorageService.LoadPackageTextFiles(filePaths) end

---@async
---@param filePaths CS.Barotrauma.ContentPath[]
---@return CS.System.Threading.Tasks.Task<CS.System.ValueTuple<CS.Barotrauma.ContentPath, CS.FluentResults.Result<string>>[]>
function CS.Barotrauma.LuaCs.IStorageService.LoadPackageTextFilesAsync(filePaths) end

---@param filePath CS.Barotrauma.ContentPath
---@return CS.FluentResults.Result<CS.System.Xml.Linq.XDocument>
function CS.Barotrauma.LuaCs.IStorageService.LoadPackageXml(filePath) end

---@async
---@param filePath CS.Barotrauma.ContentPath
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result<CS.System.Xml.Linq.XDocument>>
function CS.Barotrauma.LuaCs.IStorageService.LoadPackageXmlAsync(filePath) end

---@param filePaths CS.Barotrauma.ContentPath[]
---@return CS.System.ValueTuple<CS.Barotrauma.ContentPath, CS.FluentResults.Result<CS.System.Xml.Linq.XDocument>>[]
function CS.Barotrauma.LuaCs.IStorageService.LoadPackageXmlFiles(filePaths) end

---@async
---@param filePaths CS.Barotrauma.ContentPath[]
---@return CS.System.Threading.Tasks.Task<CS.System.ValueTuple<CS.Barotrauma.ContentPath, CS.FluentResults.Result<CS.System.Xml.Linq.XDocument>>[]>
function CS.Barotrauma.LuaCs.IStorageService.LoadPackageXmlFilesAsync(filePaths) end

function CS.Barotrauma.LuaCs.IStorageService.PurgeCache() end

---@param absolutePath string
function CS.Barotrauma.LuaCs.IStorageService.PurgeFileFromCache(absolutePath) end

---@param ... string
function CS.Barotrauma.LuaCs.IStorageService.PurgeFilesFromCache(...) end

---@param package CS.Barotrauma.ContentPackage
---@param localFilePath string
---@param bytes integer[]
---@return CS.FluentResults.Result
---@return integer[]
function CS.Barotrauma.LuaCs.IStorageService.SaveLocalBinary(package, localFilePath, bytes) end

---@async
---@param package CS.Barotrauma.ContentPackage
---@param localFilePath string
---@param bytes integer[]
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result>
function CS.Barotrauma.LuaCs.IStorageService.SaveLocalBinaryAsync(package, localFilePath, bytes) end

---@param package CS.Barotrauma.ContentPackage
---@param localFilePath string
---@param text string
---@return CS.FluentResults.Result
---@return string
function CS.Barotrauma.LuaCs.IStorageService.SaveLocalText(package, localFilePath, text) end

---@async
---@param package CS.Barotrauma.ContentPackage
---@param localFilePath string
---@param text string
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result>
function CS.Barotrauma.LuaCs.IStorageService.SaveLocalTextAsync(package, localFilePath, text) end

---@param package CS.Barotrauma.ContentPackage
---@param localFilePath string
---@param document CS.System.Xml.Linq.XDocument
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.IStorageService.SaveLocalXml(package, localFilePath, document) end

---@async
---@param package CS.Barotrauma.ContentPackage
---@param localFilePath string
---@param document CS.System.Xml.Linq.XDocument
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result>
function CS.Barotrauma.LuaCs.IStorageService.SaveLocalXmlAsync(package, localFilePath, document) end

---@param filePath string
---@return CS.FluentResults.Result<integer[]>
function CS.Barotrauma.LuaCs.IStorageService.TryLoadBinary(filePath) end

---@async
---@param filePath string
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result<integer[]>>
function CS.Barotrauma.LuaCs.IStorageService.TryLoadBinaryAsync(filePath) end

---@param filePath string
---@param encoding CS.System.Text.Encoding
---@return CS.FluentResults.Result<string>
function CS.Barotrauma.LuaCs.IStorageService.TryLoadText(filePath, encoding) end

---@async
---@param filePath string
---@param encoding CS.System.Text.Encoding
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result<string>>
function CS.Barotrauma.LuaCs.IStorageService.TryLoadTextAsync(filePath, encoding) end

---@param filePath string
---@param encoding CS.System.Text.Encoding
---@return CS.FluentResults.Result<CS.System.Xml.Linq.XDocument>
function CS.Barotrauma.LuaCs.IStorageService.TryLoadXml(filePath, encoding) end

---@async
---@param filePath string
---@param encoding CS.System.Text.Encoding
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result<CS.System.Xml.Linq.XDocument>>
function CS.Barotrauma.LuaCs.IStorageService.TryLoadXmlAsync(filePath, encoding) end

---@param filePath string
---@param bytes integer[]
---@return CS.FluentResults.Result
---@return integer[]
function CS.Barotrauma.LuaCs.IStorageService.TrySaveBinary(filePath, bytes) end

---@async
---@param filePath string
---@param bytes integer[]
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result>
function CS.Barotrauma.LuaCs.IStorageService.TrySaveBinaryAsync(filePath, bytes) end

---@param filePath string
---@param text string
---@param encoding CS.System.Text.Encoding
---@return CS.FluentResults.Result
---@return string
function CS.Barotrauma.LuaCs.IStorageService.TrySaveText(filePath, text, encoding) end

---@async
---@param filePath string
---@param text string
---@param encoding CS.System.Text.Encoding
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result>
function CS.Barotrauma.LuaCs.IStorageService.TrySaveTextAsync(filePath, text, encoding) end

---@param filePath string
---@param document CS.System.Xml.Linq.XDocument
---@param encoding CS.System.Text.Encoding
---@return CS.FluentResults.Result
---@return CS.System.Xml.Linq.XDocument
function CS.Barotrauma.LuaCs.IStorageService.TrySaveXml(filePath, document, encoding) end

---@async
---@param filePath string
---@param document CS.System.Xml.Linq.XDocument
---@param encoding CS.System.Text.Encoding
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result>
function CS.Barotrauma.LuaCs.IStorageService.TrySaveXmlAsync(filePath, document, encoding) end

---@class CS.Barotrauma.LuaCs.ISystem: CS.Barotrauma.LuaCs.IReusableService
CS.Barotrauma.LuaCs.ISystem = {}

---@class CS.Barotrauma.LuaCs.IUIStylesCollection: CS.Barotrauma.LuaCs.IService
---@field Path CS.Barotrauma.ContentPath
CS.Barotrauma.LuaCs.IUIStylesCollection = {}

---@param name string
---@return CS.FluentResults.Result<CS.Barotrauma.GUIColor>
function CS.Barotrauma.LuaCs.IUIStylesCollection.GetColor(name) end

---@param name string
---@return CS.FluentResults.Result<CS.Barotrauma.GUICursor>
function CS.Barotrauma.LuaCs.IUIStylesCollection.GetCursor(name) end

---@param name string
---@return CS.FluentResults.Result<CS.Barotrauma.GUIFont>
function CS.Barotrauma.LuaCs.IUIStylesCollection.GetFont(name) end

---@param name string
---@return CS.FluentResults.Result<CS.Barotrauma.GUISprite>
function CS.Barotrauma.LuaCs.IUIStylesCollection.GetSprite(name) end

---@param name string
---@return CS.FluentResults.Result<CS.Barotrauma.GUISpriteSheet>
function CS.Barotrauma.LuaCs.IUIStylesCollection.GetSpriteSheet(name) end

---@package
function CS.Barotrauma.LuaCs.IUIStylesCollection.LoadFile() end

---@package
function CS.Barotrauma.LuaCs.IUIStylesCollection.Sort() end

---@package
function CS.Barotrauma.LuaCs.IUIStylesCollection.UnloadFile() end

---@class CS.Barotrauma.LuaCs.IUIStylesCollection.IFactory: CS.Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.IUIStylesCollection.IFactory = {}

---@param info CS.Barotrauma.LuaCs.Data.IStylesResourceInfo
---@param storageService CS.Barotrauma.LuaCs.IStorageService
---@return fun(): CS.Barotrauma.LuaCs.IUIStylesCollection
function CS.Barotrauma.LuaCs.IUIStylesCollection.IFactory.CreateInstance(info, storageService) end

---@class CS.Barotrauma.LuaCs.IUIStylesService: CS.Barotrauma.LuaCs.IReusableService
CS.Barotrauma.LuaCs.IUIStylesService = {}

---@param package CS.Barotrauma.ContentPackage
---@param internalName string
---@param assetName string
---@return CS.FluentResults.Result<CS.Barotrauma.GUIColor>
function CS.Barotrauma.LuaCs.IUIStylesService.GetColor(package, internalName, assetName) end

---@param package CS.Barotrauma.ContentPackage
---@param internalName string
---@param assetName string
---@return CS.FluentResults.Result<CS.Barotrauma.GUICursor>
function CS.Barotrauma.LuaCs.IUIStylesService.GetCursor(package, internalName, assetName) end

---@param package CS.Barotrauma.ContentPackage
---@param internalName string
---@param assetName string
---@return CS.FluentResults.Result<CS.Barotrauma.GUIFont>
function CS.Barotrauma.LuaCs.IUIStylesService.GetFont(package, internalName, assetName) end

---@param package CS.Barotrauma.ContentPackage
---@param internalName string
---@param assetName string
---@return CS.FluentResults.Result<CS.Barotrauma.GUISprite>
function CS.Barotrauma.LuaCs.IUIStylesService.GetSprite(package, internalName, assetName) end

---@param package CS.Barotrauma.ContentPackage
---@param internalName string
---@param assetName string
---@return CS.FluentResults.Result<CS.Barotrauma.GUISpriteSheet>
function CS.Barotrauma.LuaCs.IUIStylesService.GetSpriteSheet(package, internalName, assetName) end

---@param resources CS.Barotrauma.LuaCs.Data.IStylesResourceInfo[]
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.IUIStylesService.LoadAssets(resources) end

---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.IUIStylesService.UnloadAllPackages() end

---@param package CS.Barotrauma.ContentPackage
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.IUIStylesService.UnloadPackage(package) end

---@param packages CS.Barotrauma.ContentPackage[]
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.IUIStylesService.UnloadPackages(packages) end

---@class CS.Barotrauma.LuaCs.LegacyTypeRedirector
---@field private GameAssemblyNames string[]
CS.Barotrauma.LuaCs.LegacyTypeRedirector = {}

---@private
---@param module CS.Mono.Cecil.ModuleDefinition
---@param name CS.System.Reflection.AssemblyName
---@return CS.Mono.Cecil.AssemblyNameReference
function CS.Barotrauma.LuaCs.LegacyTypeRedirector.AddReference(module, name) end

---@param assemblyPath string
---@return integer[]
function CS.Barotrauma.LuaCs.LegacyTypeRedirector.TryRedirect(assemblyPath) end

---@param originalPath string
---@param redirectedAssembly integer[]
---@return string
function CS.Barotrauma.LuaCs.LegacyTypeRedirector.WriteRedirectedAssembly(originalPath, redirectedAssembly) end

---@class CS.Barotrauma.LuaCs.LoggerService
---@field IsDisposed boolean
---@field private _overlayFrame CS.Barotrauma.GUIFrame
---@field private _showTimer number
---@field private _textBlock CS.Barotrauma.GUITextBlock
---@field private logQueue fun(): CS.Barotrauma.LuaCs.PendingLog
---@field private logSubscribers CS.Barotrauma.LuaCs.ILoggerSubscriber[]
---@field private TargetPrefix string
---@overload fun(): CS.Barotrauma.LuaCs.LoggerService
CS.Barotrauma.LuaCs.LoggerService = {}

function CS.Barotrauma.LuaCs.LoggerService.AddToGUIUpdateList() end

---@private
---@param message string
function CS.Barotrauma.LuaCs.LoggerService.CreateOverlay(message) end

function CS.Barotrauma.LuaCs.LoggerService.Dispose() end

---@param exception CS.System.Exception
---@param prefix string
function CS.Barotrauma.LuaCs.LoggerService.HandleException(exception, prefix) end

---@param message string
---@param color CS.Microsoft.Xna.Framework.Color | nil
---@param messageType? CS.Barotrauma.Networking.ServerLog.MessageType
function CS.Barotrauma.LuaCs.LoggerService.Log(message, color, messageType) end

---@param message string
---@param color CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.LuaCs.LoggerService.LogDebug(message, color) end

---@param message string
function CS.Barotrauma.LuaCs.LoggerService.LogDebugError(message) end

---@param message string
function CS.Barotrauma.LuaCs.LoggerService.LogDebugWarning(message) end

---@param message string
function CS.Barotrauma.LuaCs.LoggerService.LogError(message) end

---@param message string
---@param serverColor CS.Microsoft.Xna.Framework.Color | nil
---@param clientColor CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.LuaCs.LoggerService.LogMessage(message, serverColor, clientColor) end

---@param result CS.FluentResults.Result
function CS.Barotrauma.LuaCs.LoggerService.LogResults(result) end

---@param message string
function CS.Barotrauma.LuaCs.LoggerService.LogWarning(message) end

function CS.Barotrauma.LuaCs.LoggerService.ProcessLogs() end

---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.LoggerService.Reset() end

---@param message string
---@param time? number
---@param duration? number
function CS.Barotrauma.LuaCs.LoggerService.ShowErrorOverlay(message, time, duration) end

---@param subscriber CS.Barotrauma.LuaCs.ILoggerSubscriber
function CS.Barotrauma.LuaCs.LoggerService.Subscribe(subscriber) end

---@param subscriber CS.Barotrauma.LuaCs.ILoggerSubscriber
function CS.Barotrauma.LuaCs.LoggerService.Unsubscribe(subscriber) end

---@class CS.Barotrauma.LuaCs.LuaCsInfoProvider
---@field CurrentRunState CS.Barotrauma.RunState
---@field HideUserNamesInLogs boolean
---@field IsCsEnabled boolean
---@field IsDisposed boolean
---@field LuaCsForBarotraumaPackage CS.Barotrauma.ContentPackage
---@field UseCaching boolean
---@overload fun(): CS.Barotrauma.LuaCs.LuaCsInfoProvider
CS.Barotrauma.LuaCs.LuaCsInfoProvider = {}

function CS.Barotrauma.LuaCs.LuaCsInfoProvider.Dispose() end

---@enum CS.Barotrauma.LuaCs.LuaCsMessageOrigin
CS.Barotrauma.LuaCs.LuaCsMessageOrigin = {
    LuaCs = 0,
    Unknown = 1,
    LuaMod = 2,
    CSharpMod = 3,
}

---@class CS.Barotrauma.LuaCs.LuaCsPackageSettings
---@field HasPendingChanges boolean
---@field Identifier CS.Barotrauma.Identifier
---@field IsAllowedToSet fun(setting: CS.Barotrauma.Plugins.ISetting, client: CS.Barotrauma.Networking.Client): boolean
---@field IsDirty boolean
---@field ShowInUI boolean
---@field SyncMode CS.Barotrauma.Plugins.SettingSyncMode
---@field private _configService CS.Barotrauma.LuaCs.IConfigService
---@field private _configs CS.Barotrauma.LuaCs.Data.ISettingBase[]
---@field private _content CS.Barotrauma.GUIFrame
---@field private _pendingValues table<CS.Barotrauma.LuaCs.Data.ISettingBase, string>
---@overload fun(package: CS.Barotrauma.ContentPackage, configs: (fun(): CS.Barotrauma.LuaCs.Data.ISettingBase), configService: CS.Barotrauma.LuaCs.IConfigService): CS.Barotrauma.LuaCs.LuaCsPackageSettings
CS.Barotrauma.LuaCs.LuaCsPackageSettings = {}

---@param content CS.Barotrauma.GUIFrame
function CS.Barotrauma.LuaCs.LuaCsPackageSettings.AddUI(content) end

function CS.Barotrauma.LuaCs.LuaCsPackageSettings.Apply() end

---@private
---@param config CS.Barotrauma.LuaCs.Data.ISettingBase
---@return string
function CS.Barotrauma.LuaCs.LuaCsPackageSettings.GetCategory(config) end

---@private
---@param config CS.Barotrauma.LuaCs.Data.ISettingBase
---@return string
function CS.Barotrauma.LuaCs.LuaCsPackageSettings.GetName(config) end

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.LuaCs.LuaCsPackageSettings.Load(element) end

---@private
---@param token string
---@param fallback string
---@return string
function CS.Barotrauma.LuaCs.LuaCsPackageSettings.Localize(token, fallback) end

---@param readMessage CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.LuaCs.LuaCsPackageSettings.ReadMessage(readMessage) end

function CS.Barotrauma.LuaCs.LuaCsPackageSettings.ResetToDefault() end

function CS.Barotrauma.LuaCs.LuaCsPackageSettings.Revert() end

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.LuaCs.LuaCsPackageSettings.Save(element) end

---@private
---@param config CS.Barotrauma.LuaCs.Data.ISettingBase
---@param value string
function CS.Barotrauma.LuaCs.LuaCsPackageSettings.SetAndSave(config, value) end

---@return boolean
function CS.Barotrauma.LuaCs.LuaCsPackageSettings.ShouldSave() end

---@param writeMessage CS.Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.LuaCs.LuaCsPackageSettings.WriteMessage(writeMessage) end

---@class CS.Barotrauma.LuaCs.LuaGame
---@field ActiveChatMode CS.Barotrauma.ChatMode
---@field CharacterUpdateInterval integer
---@field ChatBox CS.Barotrauma.ChatBox
---@field Client CS.Barotrauma.Networking.GameClient
---@field Commands CS.Barotrauma.DebugConsole.Command[]
---@field GameScreen CS.Barotrauma.GameScreen
---@field GameSession CS.Barotrauma.GameSession
---@field GapUpdateInterval integer
---@field IsDisposed boolean
---@field IsMultiplayer boolean
---@field IsSingleplayer boolean
---@field IsSubEditor boolean
---@field LightManager CS.Barotrauma.Lights.LightManager
---@field MainMenuScreen CS.Barotrauma.MainMenuScreen
---@field MapEntityUpdateInterval integer
---@field MyID integer
---@field NetLobbyScreen CS.Barotrauma.NetLobbyScreen
---@field ParticleManager CS.Barotrauma.Particles.ParticleManager
---@field Paused boolean
---@field Peer CS.Barotrauma.Networking.ClientPeer
---@field PoweredUpdateInterval integer
---@field RespawnManager CS.Barotrauma.Networking.RespawnManager
---@field RoundStarted boolean
---@field SaveFolder string
---@field ServerSettings CS.Barotrauma.Networking.ServerSettings
---@field SessionId integer
---@field SoundManager CS.Barotrauma.Sounds.SoundManager
---@field SubEditorScreen CS.Barotrauma.SubEditorScreen
---@field World CS.FarseerPhysics.Dynamics.World
---@field ForceLocalVoice boolean | nil
---@field ForceVoice boolean | nil
---@field Settings CS.MoonSharp.Interpreter.DynValue
---@field UpdatePriorityCharacters fun(): CS.Barotrauma.Character
---@field UpdatePriorityItems fun(): CS.Barotrauma.Item
---@field private _consoleCommands CS.Barotrauma.LuaCs.IConsoleCommandsService
---@field allowWifiChat boolean
---@field disableDisconnectCharacter boolean
---@field disableSpamFilter boolean
---@field private enableControlHusk boolean
---@field overrideRespawnSub boolean
---@field overrideSignalRadio boolean
---@field overrideTraitors boolean
---@field private pendingPriorityChanges CS.System.ValueTuple<CS.Barotrauma.LuaCs.LuaGame.PriorityOp, CS.Barotrauma.Entity>[]
---@field private ControlHuskRef fun(instance: CS.Barotrauma.AfflictionPrefabHusk): boolean
---@overload fun(consoleCommands: CS.Barotrauma.LuaCs.IConsoleCommandsService): CS.Barotrauma.LuaCs.LuaGame
CS.Barotrauma.LuaCs.LuaGame = {}

---@param name string
---@param onExecute fun(args: any[])
---@param getValidArgs fun(args: any[]): any
---@param isCheat? boolean
---@overload fun(name: string, help: string, onExecute: (fun(args: any[])), getValidArgs: (fun(args: any[]): any), isCheat?: boolean)
function CS.Barotrauma.LuaCs.LuaGame.AddCommand(name, onExecute, getValidArgs, isCheat) end

---@param character CS.Barotrauma.Character
function CS.Barotrauma.LuaCs.LuaGame.AddPriorityCharacter(character) end

---@param item CS.Barotrauma.Item
function CS.Barotrauma.LuaCs.LuaGame.AddPriorityItem(item) end

---@param o boolean
function CS.Barotrauma.LuaCs.LuaGame.AllowWifiChat(o) end

---@package
function CS.Barotrauma.LuaCs.LuaGame.ApplyPendingPriorityChanges() end

---@param names string
---@param onExecute any
function CS.Barotrauma.LuaCs.LuaGame.AssignOnExecute(names, onExecute) end

function CS.Barotrauma.LuaCs.LuaGame.ClearPriorityCharacter() end

function CS.Barotrauma.LuaCs.LuaGame.ClearPriorityItem() end

---@param value string
---@param stepsTaken? integer
---@param sender CS.Barotrauma.Character
---@param source CS.Barotrauma.Item
---@param power? number
---@param strength? number
---@return CS.Barotrauma.Items.Components.Signal
function CS.Barotrauma.LuaCs.LuaGame.CreateSignal(value, stepsTaken, sender, source, power, strength) end

---@param o boolean
function CS.Barotrauma.LuaCs.LuaGame.DisableDisconnectCharacter(o) end

---@param o boolean
function CS.Barotrauma.LuaCs.LuaGame.DisableSpamFilter(o) end

function CS.Barotrauma.LuaCs.LuaGame.Dispose() end

---@param o boolean
function CS.Barotrauma.LuaCs.LuaGame.EnableControlHusk(o) end

---@param command string
function CS.Barotrauma.LuaCs.LuaGame.ExecuteCommand(command) end

---@param pos CS.Microsoft.Xna.Framework.Vector2
---@param range? number
---@param force? number
---@param damage? number
---@param structureDamage? number
---@param itemDamage? number
---@param empStrength? number
---@param ballastFloraStrength? number
function CS.Barotrauma.LuaCs.LuaGame.Explode(pos, range, force, damage, structureDamage, itemDamage, empStrength, ballastFloraStrength) end

---@param item CS.Barotrauma.Item
---@return CS.Barotrauma.Items.Components.CustomInterface
function CS.Barotrauma.LuaCs.LuaGame.GetCustomInterface(item) end

---@return CS.Barotrauma.ContentPackage[]
function CS.Barotrauma.LuaCs.LuaGame.GetEnabledContentPackages() end

---@param item CS.Barotrauma.Item
---@return CS.Barotrauma.Items.Components.Fabricator
function CS.Barotrauma.LuaCs.LuaGame.GetFabricatorComponent(item) end

---@param item CS.Barotrauma.Item
---@return CS.Barotrauma.Items.Components.Holdable
function CS.Barotrauma.LuaCs.LuaGame.GetHoldableComponent(item) end

---@param itemNameOrId string
---@return CS.Barotrauma.ItemPrefab
function CS.Barotrauma.LuaCs.LuaGame.GetItemPrefab(itemNameOrId) end

---@param item CS.Barotrauma.Item
---@return CS.Barotrauma.Items.Components.LightComponent
function CS.Barotrauma.LuaCs.LuaGame.GetLightComponent(item) end

---@return CS.Barotrauma.Submarine
function CS.Barotrauma.LuaCs.LuaGame.GetRespawnSub() end

---@param sub CS.Barotrauma.Submarine
---@return CS.Barotrauma.Items.Components.Steering
function CS.Barotrauma.LuaCs.LuaGame.GetSubmarineSteering(sub) end

---@param item CS.Barotrauma.Item
---@return CS.Barotrauma.Items.Components.WifiComponent
function CS.Barotrauma.LuaCs.LuaGame.GetWifiComponent(item) end

---@param path string
function CS.Barotrauma.LuaCs.LuaGame.LoadGame(path) end

---@param o boolean
function CS.Barotrauma.LuaCs.LuaGame.OverrideRespawnSub(o) end

---@param o boolean
function CS.Barotrauma.LuaCs.LuaGame.OverrideSignalRadio(o) end

---@param o boolean
function CS.Barotrauma.LuaCs.LuaGame.OverrideTraitors(o) end

---@param name string
function CS.Barotrauma.LuaCs.LuaGame.RemoveCommand(name) end

---@param character CS.Barotrauma.Character
function CS.Barotrauma.LuaCs.LuaGame.RemovePriorityCharacter(character) end

---@param item CS.Barotrauma.Item
function CS.Barotrauma.LuaCs.LuaGame.RemovePriorityItem(item) end

---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.LuaGame.Reset() end

---@param path string
function CS.Barotrauma.LuaCs.LuaGame.SaveGame(path) end

---@param name string
---@param pos CS.Microsoft.Xna.Framework.Vector2
---@param inventory? boolean
---@param character CS.Barotrauma.Character
---@return string
function CS.Barotrauma.LuaCs.LuaGame.SpawnItem(name, pos, inventory, character) end

function CS.Barotrauma.LuaCs.LuaGame.Stop() end

---@enum CS.Barotrauma.LuaCs.LuaGame.PriorityOp
CS.Barotrauma.LuaCs.LuaGame.PriorityOp = {
    Add = 0,
    Remove = 1,
    ClearItems = 2,
    ClearCharacters = 3,
}

---@class CS.Barotrauma.LuaCs.LuaPatcherService
---@field IsDisposed boolean
---@field private compatHookPostfixMethods table<integer, fun(): CS.System.ValueTuple<string, fun(self: any, args: table<string, any>): any>>
---@field private compatHookPrefixMethods table<integer, fun(): CS.System.ValueTuple<string, fun(self: any, args: table<string, any>): any>>
---@field private harmony CS.HarmonyLib.Harmony
---@field private patchModuleBuilder CS.System.Lazy<CS.System.Reflection.Emit.ModuleBuilder>
---@field private registeredPatches table<CS.Barotrauma.LuaCs.LuaPatcherService.MethodKey, CS.Barotrauma.LuaCs.LuaPatcherService.PatchedMethod>
---@field private FIELD_LUACS string
---@field private InvalidIdentifierCharsRegex CS.System.Text.RegularExpressions.Regex
---@field private _miHookLuaCsPatchPostfix CS.System.Reflection.MethodInfo
---@field private _miHookLuaCsPatchPrefix CS.System.Reflection.MethodInfo
---@field private _miHookLuaCsPatchRetPostfix CS.System.Reflection.MethodInfo
---@field private _miHookLuaCsPatchRetPrefix CS.System.Reflection.MethodInfo
---@field private instance CS.Barotrauma.LuaCs.LuaPatcherService
---@field private prohibitedHooks string[]
---@field private sandboxAllowedPatchAssemblies CS.System.Reflection.Assembly[]
---@overload fun(): CS.Barotrauma.LuaCs.LuaPatcherService
CS.Barotrauma.LuaCs.LuaPatcherService = {}

---@private
function CS.Barotrauma.LuaCs.LuaPatcherService.ClearAll() end

---@private
---@param identifier string
---@param original CS.System.Reflection.MethodBase
---@param hookType CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType
---@return CS.System.Reflection.MethodInfo
function CS.Barotrauma.LuaCs.LuaPatcherService.CreateDynamicHarmonyPatch(identifier, original, hookType) end

---@private
---@return CS.System.Reflection.Emit.ModuleBuilder
function CS.Barotrauma.LuaCs.LuaPatcherService.CreateModuleBuilder() end

function CS.Barotrauma.LuaCs.LuaPatcherService.Dispose() end

---@private
---@param __originalMethod CS.System.Reflection.MethodBase
---@param __args any[]
---@param __instance any
function CS.Barotrauma.LuaCs.LuaPatcherService.HookLuaCsPatchPostfix(__originalMethod, __args, __instance) end

---@private
---@param __originalMethod CS.System.Reflection.MethodBase
---@param __args any[]
---@param __instance any
---@return boolean
function CS.Barotrauma.LuaCs.LuaPatcherService.HookLuaCsPatchPrefix(__originalMethod, __args, __instance) end

---@private
---@param __originalMethod CS.System.Reflection.MethodBase
---@param __args any[]
---@param __result any
---@param __instance any
---@return nil
---@return any
function CS.Barotrauma.LuaCs.LuaPatcherService.HookLuaCsPatchRetPostfix(__originalMethod, __args, __result, __instance) end

---@private
---@param __originalMethod CS.System.Reflection.MethodBase
---@param __args any[]
---@param __result any
---@param __instance any
---@return boolean
---@return any
function CS.Barotrauma.LuaCs.LuaPatcherService.HookLuaCsPatchRetPrefix(__originalMethod, __args, __result, __instance) end

---@param className string
---@param methodName string
---@param patch fun(self: any, args: table<string, any>): any
---@param hookMethodType? CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType
---@overload fun(identifier: string, method: CS.System.Reflection.MethodBase, patch: (fun(self: any, args: table<string, any>): any), hookType?: CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType, owner: CS.Barotrauma.LuaCs.IAssemblyPlugin)
---@overload fun(identifier: string, className: string, methodName: string, patch: (fun(self: any, args: table<string, any>): any), hookMethodType?: CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType)
---@overload fun(className: string, methodName: string, parameterNames: string[], patch: (fun(self: any, args: table<string, any>): any), hookMethodType?: CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType)
---@overload fun(identifier: string, className: string, methodName: string, parameterNames: string[], patch: (fun(self: any, args: table<string, any>): any), hookMethodType?: CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType)
function CS.Barotrauma.LuaCs.LuaPatcherService.HookMethod(className, methodName, patch, hookMethodType) end

---@private
---@param identifier string
---@return string
function CS.Barotrauma.LuaCs.LuaPatcherService.NormalizeIdentifier(identifier) end

---@private
---@param identifier string
---@param method CS.System.Reflection.MethodBase
---@param patch fun(instance: any, ptable: CS.Barotrauma.LuaCs.LuaPatcherService.ParameterTable): CS.MoonSharp.Interpreter.DynValue
---@param hookType? CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType
---@return string
---@overload fun(className: string, methodName: string, patch: (fun(instance: any, ptable: CS.Barotrauma.LuaCs.LuaPatcherService.ParameterTable): CS.MoonSharp.Interpreter.DynValue), hookType?: CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType): string
---@overload fun(identifier: string, className: string, methodName: string, patch: (fun(instance: any, ptable: CS.Barotrauma.LuaCs.LuaPatcherService.ParameterTable): CS.MoonSharp.Interpreter.DynValue), hookType?: CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType): string
---@overload fun(className: string, methodName: string, parameterTypes: string[], patch: (fun(instance: any, ptable: CS.Barotrauma.LuaCs.LuaPatcherService.ParameterTable): CS.MoonSharp.Interpreter.DynValue), hookType?: CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType): string
---@overload fun(identifier: string, className: string, methodName: string, parameterTypes: string[], patch: (fun(instance: any, ptable: CS.Barotrauma.LuaCs.LuaPatcherService.ParameterTable): CS.MoonSharp.Interpreter.DynValue), hookType?: CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType): string
function CS.Barotrauma.LuaCs.LuaPatcherService.Patch(identifier, method, patch, hookType) end

---@private
---@param candidates fun(): CS.System.Reflection.MethodBase
---@param className string
---@param methodName string
---@return CS.System.Reflection.MethodBase
function CS.Barotrauma.LuaCs.LuaPatcherService.PickOverload(candidates, className, methodName) end

---@private
---@param identifier string
---@param method CS.System.Reflection.MethodBase
---@param hookType CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType
---@return boolean
---@overload fun(identifier: string, className: string, methodName: string, hookType: CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType): boolean
---@overload fun(identifier: string, className: string, methodName: string, parameterTypes: string[], hookType: CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType): boolean
function CS.Barotrauma.LuaCs.LuaPatcherService.RemovePatch(identifier, method, hookType) end

---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.LuaPatcherService.Reset() end

---@private
---@param className string
---@param methodName string
---@param parameters string[]
---@return CS.System.Reflection.MethodBase
function CS.Barotrauma.LuaCs.LuaPatcherService.ResolveMethod(className, methodName, parameters) end

---@param identifier string
---@param method CS.System.Reflection.MethodBase
---@param hookType? CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType
---@overload fun(identifier: string, className: string, methodName: string, parameterNames: string[], hookType?: CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType)
function CS.Barotrauma.LuaCs.LuaPatcherService.UnhookMethod(identifier, method, hookType) end

---@private
---@param method CS.System.Reflection.MethodBase
function CS.Barotrauma.LuaCs.LuaPatcherService.ValidatePatchTarget(method) end

---@private
---@param __originalMethod CS.System.Reflection.MethodBase
---@param __args any[]
---@param __instance any
---@param hookType CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType
---@return nil
---@return any
function CS.Barotrauma.LuaCs.LuaPatcherService._hookLuaCsPatch(__originalMethod, __args, __instance, hookType) end

---@class CS.Barotrauma.LuaCs.LuaPatcherService.DynamicParameterMapping
---@field HarmonyPatchParamType CS.System.Type
---@field OriginalMethodParamType CS.System.Type
---@field ParameterName string
---@overload fun(name: string, originalMethodParamType: CS.System.Type, harmonyPatchParamType: CS.System.Type): CS.Barotrauma.LuaCs.LuaPatcherService.DynamicParameterMapping
CS.Barotrauma.LuaCs.LuaPatcherService.DynamicParameterMapping = {}

---@class CS.Barotrauma.LuaCs.LuaPatcherService.LuaCsHookCallback
---@field func fun(args: any[]): any
---@field hookName string
---@field name string
---@overload fun(name: string, hookName: string, func: (fun(args: any[]): any)): CS.Barotrauma.LuaCs.LuaPatcherService.LuaCsHookCallback
CS.Barotrauma.LuaCs.LuaPatcherService.LuaCsHookCallback = {}

---@class CS.Barotrauma.LuaCs.LuaPatcherService.LuaCsPatch
---@field Identifier string
---@field PatchFunc fun(instance: any, ptable: CS.Barotrauma.LuaCs.LuaPatcherService.ParameterTable): CS.MoonSharp.Interpreter.DynValue
---@overload fun(): CS.Barotrauma.LuaCs.LuaPatcherService.LuaCsPatch
CS.Barotrauma.LuaCs.LuaPatcherService.LuaCsPatch = {}

---@class CS.Barotrauma.LuaCs.LuaPatcherService.MethodKey
---@field MetadataToken integer
---@field ModuleHandle CS.System.ModuleHandle
---@overload fun(): CS.Barotrauma.LuaCs.LuaPatcherService.MethodKey
CS.Barotrauma.LuaCs.LuaPatcherService.MethodKey = {}

---@param method CS.System.Reflection.MethodBase
---@return CS.Barotrauma.LuaCs.LuaPatcherService.MethodKey
function CS.Barotrauma.LuaCs.LuaPatcherService.MethodKey.Create(method) end

---@param obj any
---@return boolean
---@overload fun(other: CS.Barotrauma.LuaCs.LuaPatcherService.MethodKey): boolean
function CS.Barotrauma.LuaCs.LuaPatcherService.MethodKey.Equals(obj) end

---@return integer
function CS.Barotrauma.LuaCs.LuaPatcherService.MethodKey.GetHashCode() end

---@class CS.Barotrauma.LuaCs.LuaPatcherService.ParameterTable
---@field OriginalParameters table<string, any>
---@field OriginalReturnValue any
---@field PreventExecution boolean
---@field ReturnValue any
---@field private parameters table<string, any>
---@field private returnValue any
---@field private returnValueModified boolean
---@overload fun(dict: table<string, any>): CS.Barotrauma.LuaCs.LuaPatcherService.ParameterTable
CS.Barotrauma.LuaCs.LuaPatcherService.ParameterTable = {}

---@class CS.Barotrauma.LuaCs.LuaPatcherService.PatchedMethod
---@field HarmonyPostfixMethod CS.System.Reflection.MethodInfo
---@field HarmonyPrefixMethod CS.System.Reflection.MethodInfo
---@field Postfixes table<string, CS.Barotrauma.LuaCs.LuaPatcherService.LuaCsPatch>
---@field Prefixes table<string, CS.Barotrauma.LuaCs.LuaPatcherService.LuaCsPatch>
---@overload fun(harmonyPrefix: CS.System.Reflection.MethodInfo, harmonyPostfix: CS.System.Reflection.MethodInfo): CS.Barotrauma.LuaCs.LuaPatcherService.PatchedMethod
CS.Barotrauma.LuaCs.LuaPatcherService.PatchedMethod = {}

---@return CS.System.Collections.Generic.IEnumerator<CS.Barotrauma.LuaCs.LuaPatcherService.LuaCsPatch>
function CS.Barotrauma.LuaCs.LuaPatcherService.PatchedMethod.GetPostfixEnumerator() end

---@return CS.System.Collections.Generic.IEnumerator<CS.Barotrauma.LuaCs.LuaPatcherService.LuaCsPatch>
function CS.Barotrauma.LuaCs.LuaPatcherService.PatchedMethod.GetPrefixEnumerator() end

---@class CS.Barotrauma.LuaCs.LuaScriptLoader: CS.MoonSharp.Interpreter.Loaders.ScriptLoaderBase
---@field IsDisposed boolean
---@field private _isDisposed integer
---@field private _loggerService CS.System.Lazy<CS.Barotrauma.LuaCs.ILoggerService>
---@field private _storageService CS.Barotrauma.LuaCs.ISafeStorageService
---@overload fun(storageService: CS.Barotrauma.LuaCs.ISafeStorageService, loggerService: CS.System.Lazy<CS.Barotrauma.LuaCs.ILoggerService>): CS.Barotrauma.LuaCs.LuaScriptLoader
CS.Barotrauma.LuaCs.LuaScriptLoader = {}

---@param path string
---@param readOnly? boolean
function CS.Barotrauma.LuaCs.LuaScriptLoader.AddFileToWhitelist(path, readOnly) end

---@param paths string[]
---@param readOnly? boolean
function CS.Barotrauma.LuaCs.LuaScriptLoader.AddFilesToWhitelist(paths, readOnly) end

---@async
---@param resourceInfos CS.Barotrauma.LuaCs.Data.ILuaScriptResourceInfo[]
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result<CS.System.ValueTuple<CS.Barotrauma.ContentPath, CS.FluentResults.Result<string>>[]>>
function CS.Barotrauma.LuaCs.LuaScriptLoader.CacheResourcesAsync(resourceInfos) end

function CS.Barotrauma.LuaCs.LuaScriptLoader.ClearAllWhitelists() end

function CS.Barotrauma.LuaCs.LuaScriptLoader.ClearCaches() end

function CS.Barotrauma.LuaCs.LuaScriptLoader.Dispose() end

---@param path string
---@param readOnly boolean
---@param checkWhitelistOnly? boolean
---@return boolean
function CS.Barotrauma.LuaCs.LuaScriptLoader.IsFileAccessible(path, readOnly, checkWhitelistOnly) end

---@param file string
---@param globalContext CS.MoonSharp.Interpreter.Table
---@return any
function CS.Barotrauma.LuaCs.LuaScriptLoader.LoadFile(file, globalContext) end

---@param path string
function CS.Barotrauma.LuaCs.LuaScriptLoader.RemoveFileFromAllWhitelists(path) end

---@param file string
---@return boolean
function CS.Barotrauma.LuaCs.LuaScriptLoader.ScriptFileExists(file) end

---@param useCaching boolean
function CS.Barotrauma.LuaCs.LuaScriptLoader.SetCachingPolicy(useCaching) end

---@param filePaths string[]
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.LuaScriptLoader.SetReadOnlyWhitelist(filePaths) end

---@param filePaths string[]
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.LuaScriptLoader.SetReadWriteWhitelist(filePaths) end

---@private
---@param message string
---@param result CS.FluentResults.Result
function CS.Barotrauma.LuaCs.LuaScriptLoader.UnsafeLogErrors(message, result) end

---@class CS.Barotrauma.LuaCs.LuaScriptManagementService
---@field InternalScript CS.MoonSharp.Interpreter.Script
---@field IsDisposed boolean
---@field IsRunning boolean
---@field private _commandsService CS.Barotrauma.LuaCs.IConsoleCommandsService
---@field private _configService CS.Barotrauma.LuaCs.ILuaConfigService
---@field private _defaultLuaRegistrar CS.Barotrauma.LuaCs.IDefaultLuaRegistrar
---@field private _eventService CS.Barotrauma.LuaCs.IEventService
---@field private _isRunning boolean
---@field private _loggerService CS.Barotrauma.LuaCs.ILoggerService
---@field private _luaCsInfoProvider CS.Barotrauma.LuaCs.ILuaCsInfoProvider
---@field private _luaCsTimer CS.Barotrauma.LuaCs.Compatibility.ILuaCsTimer
---@field private _luaGame CS.Barotrauma.LuaCs.LuaGame
---@field private _luaScriptLoader CS.Barotrauma.LuaCs.ILuaScriptLoader
---@field private _luaScriptServicesConfig CS.Barotrauma.LuaCs.Data.ILuaScriptServicesConfig
---@field private _networkingService CS.Barotrauma.LuaCs.INetworkingService
---@field private _operationsLock CS.Barotrauma.LuaCs.AsyncReaderWriterLock
---@field private _packageManagementService CS.System.Lazy<CS.Barotrauma.LuaCs.IPackageManagementService>
---@field private _pluginManagementService CS.Barotrauma.LuaCs.IPluginManagementService
---@field private _resourcesInfo CS.Barotrauma.LuaCs.Data.ILuaScriptResourceInfo[]
---@field private _safeUserDataService CS.Barotrauma.LuaCs.ISafeLuaUserDataService
---@field private _script CS.MoonSharp.Interpreter.Script
---@field private _userDataService CS.Barotrauma.LuaCs.ILuaUserDataService
---@overload fun(loggerService: CS.Barotrauma.LuaCs.ILoggerService, loader: CS.Barotrauma.LuaCs.ILuaScriptLoader, userDataService: CS.Barotrauma.LuaCs.ILuaUserDataService, safeUserDataService: CS.Barotrauma.LuaCs.ISafeLuaUserDataService, defaultLuaRegistrar: CS.Barotrauma.LuaCs.IDefaultLuaRegistrar, luaScriptServicesConfig: CS.Barotrauma.LuaCs.Data.ILuaScriptServicesConfig, pluginManagementService: CS.Barotrauma.LuaCs.IPluginManagementService, networkingService: CS.Barotrauma.LuaCs.INetworkingService, luaGame: CS.Barotrauma.LuaCs.LuaGame, eventService: CS.Barotrauma.LuaCs.IEventService, luaCsTimer: CS.Barotrauma.LuaCs.Compatibility.ILuaCsTimer, commandsService: CS.Barotrauma.LuaCs.IConsoleCommandsService, luaCsInfoProvider: CS.Barotrauma.LuaCs.ILuaCsInfoProvider, configService: CS.Barotrauma.LuaCs.ILuaConfigService, packageManagementService: CS.System.Lazy<CS.Barotrauma.LuaCs.IPackageManagementService>): CS.Barotrauma.LuaCs.LuaScriptManagementService
CS.Barotrauma.LuaCs.LuaScriptManagementService = {}

---@param luaFunction any
---@param ... any
---@return CS.MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCs.LuaScriptManagementService.CallFunctionSafe(luaFunction, ...) end

function CS.Barotrauma.LuaCs.LuaScriptManagementService.Dispose() end

---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.LuaScriptManagementService.DisposeAllPackageResources() end

---@param package CS.Barotrauma.ContentPackage
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.LuaScriptManagementService.DisposePackageResources(package) end

---@private
---@param file string
---@param globalContext CS.MoonSharp.Interpreter.Table
---@param codeStringFriendly string
---@return CS.MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCs.LuaScriptManagementService.DoFile(file, globalContext, codeStringFriendly) end

---@param code string
---@return CS.FluentResults.Result<CS.MoonSharp.Interpreter.DynValue>
function CS.Barotrauma.LuaCs.LuaScriptManagementService.DoString(code) end

---@param executionOrder CS.Barotrauma.LuaCs.Data.ILuaScriptResourceInfo[]
---@param enableSandbox boolean
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.LuaScriptManagementService.ExecuteLoadedScripts(executionOrder, enableSandbox) end

---@param tableName string
---@return any
function CS.Barotrauma.LuaCs.LuaScriptManagementService.GetGlobalTableValue(tableName) end

---@private
---@param file string
---@param globalContext CS.MoonSharp.Interpreter.Table
---@param codeStringFriendly string
---@return CS.MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCs.LuaScriptManagementService.LoadFile(file, globalContext, codeStringFriendly) end

---@async
---@param resourcesInfo CS.Barotrauma.LuaCs.Data.ILuaScriptResourceInfo[]
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result>
function CS.Barotrauma.LuaCs.LuaScriptManagementService.LoadScriptResourcesAsync(resourcesInfo) end

---@param assembly CS.System.Reflection.Assembly
function CS.Barotrauma.LuaCs.LuaScriptManagementService.OnAssemblyUnloading(assembly) end

---@private
---@param commands CS.Barotrauma.LuaCs.IConsoleCommandsService
function CS.Barotrauma.LuaCs.LuaScriptManagementService.RegisterConsoleCommands(commands) end

---@private
function CS.Barotrauma.LuaCs.LuaScriptManagementService.RegisterLuaEvents() end

---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.LuaScriptManagementService.Reset() end

---@param useCaching boolean
function CS.Barotrauma.LuaCs.LuaScriptManagementService.SetCachingPolicy(useCaching) end

---@private
---@param enableSandbox boolean
function CS.Barotrauma.LuaCs.LuaScriptManagementService.SetupEnvironment(enableSandbox) end

---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.LuaScriptManagementService.UnloadActiveScripts() end

---@class CS.Barotrauma.LuaCs.LuaUserDataService
---@field Descriptors fun(): CS.System.Collections.Generic.KeyValuePair<string, CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor>
---@field IsDisposed boolean
---@field private _pluginManagementService CS.Barotrauma.LuaCs.IPluginManagementService
---@field private descriptors table<string, CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor>
---@overload fun(pluginManagementService: CS.Barotrauma.LuaCs.IPluginManagementService): CS.Barotrauma.LuaCs.LuaUserDataService
CS.Barotrauma.LuaCs.LuaUserDataService = {}

---@param userdata any
function CS.Barotrauma.LuaCs.LuaUserDataService.AddCallMetaTable(userdata) end

---@param IUUD CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param fieldName string
---@param value CS.MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCs.LuaUserDataService.AddField(IUUD, fieldName, value) end

---@param IUUD CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param methodName string
---@param __function__ any
function CS.Barotrauma.LuaCs.LuaUserDataService.AddMethod(IUUD, methodName, __function__) end

---@param typeName string
---@return any
function CS.Barotrauma.LuaCs.LuaUserDataService.CreateEnumTable(typeName) end

---@param typeName string
---@return any
function CS.Barotrauma.LuaCs.LuaUserDataService.CreateStatic(typeName) end

---@param scriptObject CS.MoonSharp.Interpreter.DynValue
---@param desiredTypeDescriptor CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@return CS.MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCs.LuaUserDataService.CreateUserDataFromDescriptor(scriptObject, desiredTypeDescriptor) end

---@param scriptObject CS.MoonSharp.Interpreter.DynValue
---@param desiredType CS.System.Type
---@return CS.MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCs.LuaUserDataService.CreateUserDataFromType(scriptObject, desiredType) end

function CS.Barotrauma.LuaCs.LuaUserDataService.Dispose() end

---@private
---@param type CS.System.Type
---@param fieldName string
---@return CS.System.Reflection.FieldInfo
function CS.Barotrauma.LuaCs.LuaUserDataService.FindFieldRecursively(type, fieldName) end

---@private
---@param type CS.System.Type
---@param methodName string
---@param types CS.System.Type[]
---@return CS.System.Reflection.MethodInfo
function CS.Barotrauma.LuaCs.LuaUserDataService.FindMethodRecursively(type, methodName, types) end

---@private
---@param type CS.System.Type
---@param propertyName string
---@return CS.System.Reflection.PropertyInfo
function CS.Barotrauma.LuaCs.LuaUserDataService.FindPropertyRecursively(type, propertyName) end

---@private
---@param typeName string
---@return CS.System.Type
function CS.Barotrauma.LuaCs.LuaUserDataService.GetType(typeName) end

---@param obj any
---@param memberName string
---@return boolean
function CS.Barotrauma.LuaCs.LuaUserDataService.HasMember(obj, memberName) end

---@param typeName string
---@return boolean
function CS.Barotrauma.LuaCs.LuaUserDataService.IsRegistered(typeName) end

---@param obj any
---@param typeName string
---@return boolean
function CS.Barotrauma.LuaCs.LuaUserDataService.IsTargetType(obj, typeName) end

---@param IUUD CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param fieldName string
function CS.Barotrauma.LuaCs.LuaUserDataService.MakeFieldAccessible(IUUD, fieldName) end

---@param IUUD CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param methodName string
---@param parameters string[]
function CS.Barotrauma.LuaCs.LuaUserDataService.MakeMethodAccessible(IUUD, methodName, parameters) end

---@param IUUD CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param propertyName string
function CS.Barotrauma.LuaCs.LuaUserDataService.MakePropertyAccessible(IUUD, propertyName) end

---@param typeName string
function CS.Barotrauma.LuaCs.LuaUserDataService.RegisterExtensionType(typeName) end

---@param typeName string
---@return CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor
function CS.Barotrauma.LuaCs.LuaUserDataService.RegisterType(typeName) end

---@param IUUD CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param memberName string
function CS.Barotrauma.LuaCs.LuaUserDataService.RemoveMember(IUUD, memberName) end

---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.LuaUserDataService.Reset() end

---@param obj any
---@return string
function CS.Barotrauma.LuaCs.LuaUserDataService.TypeOf(obj) end

---@param typeName string
---@param deleteHistory? boolean
function CS.Barotrauma.LuaCs.LuaUserDataService.UnregisterType(typeName, deleteHistory) end

---@class CS.Barotrauma.LuaCs.ModConfigFileParserService
---@field IsDisposed boolean
---@field private _isDisposed integer
---@field private _operationsLock CS.Barotrauma.LuaCs.AsyncReaderWriterLock
---@field private _storageService CS.Barotrauma.LuaCs.IStorageService
---@overload fun(storageService: CS.Barotrauma.LuaCs.IStorageService): CS.Barotrauma.LuaCs.ModConfigFileParserService
CS.Barotrauma.LuaCs.ModConfigFileParserService = {}

---@private
---@param src CS.Barotrauma.LuaCs.Data.ResourceParserInfo
---@param elementName string
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.ModConfigFileParserService.CheckThrowNullRefs(src, elementName) end

function CS.Barotrauma.LuaCs.ModConfigFileParserService.Dispose() end

---@private
---@param element CS.System.Xml.Linq.XElement
---@return CS.System.ValueTuple<CS.Barotrauma.LuaCs.Data.Platform, CS.Barotrauma.LuaCs.Data.Target>
function CS.Barotrauma.LuaCs.ModConfigFileParserService.GetRuntimeEnvironment(element) end

---@private
---@async
---@param src CS.Barotrauma.LuaCs.Data.ResourceParserInfo
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result<CS.Barotrauma.LuaCs.Data.IStylesResourceInfo>>
---@overload fun(src: CS.Barotrauma.LuaCs.Data.ResourceParserInfo): CS.System.Threading.Tasks.Task<CS.FluentResults.Result<CS.Barotrauma.LuaCs.Data.IAssemblyResourceInfo>>
---@overload fun(src: CS.Barotrauma.LuaCs.Data.ResourceParserInfo): CS.System.Threading.Tasks.Task<CS.FluentResults.Result<CS.Barotrauma.LuaCs.Data.IConfigResourceInfo>>
---@overload fun(src: CS.Barotrauma.LuaCs.Data.ResourceParserInfo): CS.System.Threading.Tasks.Task<CS.FluentResults.Result<CS.Barotrauma.LuaCs.Data.ILuaScriptResourceInfo>>
function CS.Barotrauma.LuaCs.ModConfigFileParserService.TryParseResourceAsync(src) end

---@async
---@param sources fun(): CS.Barotrauma.LuaCs.Data.ResourceParserInfo
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result<CS.Barotrauma.LuaCs.Data.IStylesResourceInfo>[]>
---@overload fun(sources: (fun(): CS.Barotrauma.LuaCs.Data.ResourceParserInfo)): CS.System.Threading.Tasks.Task<CS.FluentResults.Result<CS.Barotrauma.LuaCs.Data.IAssemblyResourceInfo>[]>
---@overload fun(sources: (fun(): CS.Barotrauma.LuaCs.Data.ResourceParserInfo)): CS.System.Threading.Tasks.Task<CS.FluentResults.Result<CS.Barotrauma.LuaCs.Data.IConfigResourceInfo>[]>
---@overload fun(sources: (fun(): CS.Barotrauma.LuaCs.Data.ResourceParserInfo)): CS.System.Threading.Tasks.Task<CS.FluentResults.Result<CS.Barotrauma.LuaCs.Data.ILuaScriptResourceInfo>[]>
function CS.Barotrauma.LuaCs.ModConfigFileParserService.TryParseResourcesAsync(sources) end

---@private
---@async
---@param srcElement CS.System.Xml.Linq.XElement
---@param srcOwner CS.Barotrauma.ContentPackage
---@param fileExtension string
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result<CS.Barotrauma.ContentPath[]>>
function CS.Barotrauma.LuaCs.ModConfigFileParserService.UnsafeGetCheckedFiles(srcElement, srcOwner, fileExtension) end

---@private
---@async
---@generic T
---@param generic0 userdata
---@param sources fun(): CS.Barotrauma.LuaCs.Data.ResourceParserInfo
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result<T>[]>
function CS.Barotrauma.LuaCs.ModConfigFileParserService.TryParseGenericResourcesAsync(generic0, sources) end

---@class CS.Barotrauma.LuaCs.ModConfigService
---@field IsDisposed boolean
---@field private _assemblyParserService CS.Barotrauma.LuaCs.IParserServiceAsync<CS.Barotrauma.LuaCs.Data.ResourceParserInfo, CS.Barotrauma.LuaCs.Data.IAssemblyResourceInfo>
---@field private _configParserService CS.Barotrauma.LuaCs.IParserServiceAsync<CS.Barotrauma.LuaCs.Data.ResourceParserInfo, CS.Barotrauma.LuaCs.Data.IConfigResourceInfo>
---@field private _isDisposed integer
---@field private _logger CS.Barotrauma.LuaCs.ILoggerService
---@field private _luaScriptParserService CS.Barotrauma.LuaCs.IParserServiceAsync<CS.Barotrauma.LuaCs.Data.ResourceParserInfo, CS.Barotrauma.LuaCs.Data.ILuaScriptResourceInfo>
---@field private _operationsLock CS.Barotrauma.LuaCs.AsyncReaderWriterLock
---@field private _storageService CS.Barotrauma.LuaCs.IStorageService
---@field private _stylesParserService CS.Barotrauma.LuaCs.IParserServiceAsync<CS.Barotrauma.LuaCs.Data.ResourceParserInfo, CS.Barotrauma.LuaCs.Data.IStylesResourceInfo>
---@overload fun(storageService: CS.Barotrauma.LuaCs.IStorageService, assemblyParserService: CS.Barotrauma.LuaCs.IParserServiceAsync<CS.Barotrauma.LuaCs.Data.ResourceParserInfo, CS.Barotrauma.LuaCs.Data.IAssemblyResourceInfo>, luaScriptParserService: CS.Barotrauma.LuaCs.IParserServiceAsync<CS.Barotrauma.LuaCs.Data.ResourceParserInfo, CS.Barotrauma.LuaCs.Data.ILuaScriptResourceInfo>, configParserService: CS.Barotrauma.LuaCs.IParserServiceAsync<CS.Barotrauma.LuaCs.Data.ResourceParserInfo, CS.Barotrauma.LuaCs.Data.IConfigResourceInfo>, stylesParserService: CS.Barotrauma.LuaCs.IParserServiceAsync<CS.Barotrauma.LuaCs.Data.ResourceParserInfo, CS.Barotrauma.LuaCs.Data.IStylesResourceInfo>, logger: CS.Barotrauma.LuaCs.ILoggerService): CS.Barotrauma.LuaCs.ModConfigService
CS.Barotrauma.LuaCs.ModConfigService = {}

---@async
---@param src CS.Barotrauma.ContentPackage
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result<CS.Barotrauma.LuaCs.Data.IModConfigInfo>>
function CS.Barotrauma.LuaCs.ModConfigService.CreateConfigAsync(src) end

---@async
---@param src CS.Barotrauma.ContentPackage[]
---@return CS.System.Threading.Tasks.Task<CS.System.ValueTuple<CS.Barotrauma.ContentPackage, CS.FluentResults.Result<CS.Barotrauma.LuaCs.Data.IModConfigInfo>>[]>
function CS.Barotrauma.LuaCs.ModConfigService.CreateConfigsAsync(src) end

---@private
---@async
---@param owner CS.Barotrauma.ContentPackage
---@param src CS.System.Xml.Linq.XElement
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result<CS.Barotrauma.LuaCs.Data.IModConfigInfo>>
function CS.Barotrauma.LuaCs.ModConfigService.CreateFromConfigXmlAsync(owner, src) end

---@private
---@async
---@param src CS.Barotrauma.ContentPackage
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result<CS.Barotrauma.LuaCs.Data.IModConfigInfo>>
function CS.Barotrauma.LuaCs.ModConfigService.CreateFromLegacyAsync(src) end

function CS.Barotrauma.LuaCs.ModConfigService.Dispose() end

---@private
---@async
---@param src CS.Barotrauma.ContentPackage
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result<CS.System.Xml.Linq.XElement>>
function CS.Barotrauma.LuaCs.ModConfigService.TryGetModConfigXmlAsync(src) end

---@alias CS.Barotrauma.LuaCs.NetMessageReceived fun(netMessage: CS.Barotrauma.Networking.IReadMessage)

---@enum CS.Barotrauma.LuaCs.NetSync
CS.Barotrauma.LuaCs.NetSync = {
    None = 0,
    TwoWay = 1,
    ServerAuthority = 2,
    ClientOneWay = 3,
}

---@class CS.Barotrauma.LuaCs.NetworkingIdProvider
---@field IsDisposed boolean
---@overload fun(): CS.Barotrauma.LuaCs.NetworkingIdProvider
CS.Barotrauma.LuaCs.NetworkingIdProvider = {}

function CS.Barotrauma.LuaCs.NetworkingIdProvider.Dispose() end

---@param instance CS.Barotrauma.LuaCs.Data.IDataInfo
---@return CS.System.Guid
---@overload fun(instance: CS.Barotrauma.LuaCs.Data.IDataInfo, attachedItemComponent: CS.Barotrauma.Items.Components.ItemComponent): CS.System.Guid
function CS.Barotrauma.LuaCs.NetworkingIdProvider.GetNetworkIdForInstance(instance) end

---@private
---@param id string
---@return CS.System.Guid
function CS.Barotrauma.LuaCs.NetworkingIdProvider.GetNetworkIdFromStringMd5(id) end

---@class CS.Barotrauma.LuaCs.NetworkingService
---@field ClientHeader CS.Barotrauma.Networking.ClientPacketHeader
---@field IsActive boolean
---@field IsDisposed boolean
---@field IsSynchronized boolean
---@field LastClientListUpdateID integer
---@field ServerHeader CS.Barotrauma.Networking.ServerPacketHeader
---@field private _eventService CS.Barotrauma.LuaCs.IEventService
---@field private _loggerService CS.Barotrauma.LuaCs.ILoggerService
---@field private _networkIdProvider CS.Barotrauma.LuaCs.INetworkIdProvider
---@field private clientHeader CS.Barotrauma.Networking.ClientPacketHeader | nil
---@field private idToPacket table<CS.Barotrauma.LuaCs.NetworkingService.NetId, integer>
---@field private netReceives table<CS.Barotrauma.LuaCs.NetworkingService.NetId, fun(netMessage: CS.Barotrauma.Networking.IReadMessage)>
---@field private netVars table<CS.Barotrauma.LuaCs.INetworkSyncVar, CS.Barotrauma.LuaCs.NetworkingService.NetId>
---@field private packetToId table<integer, CS.Barotrauma.LuaCs.NetworkingService.NetId>
---@field private receiveQueue table<integer, fun(): CS.Barotrauma.Networking.IReadMessage>
---@field private serverHeader CS.Barotrauma.Networking.ServerPacketHeader | nil
---@field private client CS.System.Net.Http.HttpClient
---@overload fun(eventService: CS.Barotrauma.LuaCs.IEventService, networkIdProvider: CS.Barotrauma.LuaCs.INetworkIdProvider, loggerService: CS.Barotrauma.LuaCs.ILoggerService): CS.Barotrauma.LuaCs.NetworkingService
CS.Barotrauma.LuaCs.NetworkingService = {}

---@private
function CS.Barotrauma.LuaCs.NetworkingService.ActivateNetVars() end

---@param entity CS.Barotrauma.Networking.INetSerializable
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.LuaCs.NetworkingService.CreateEntityEvent(entity, extraData) end

---@param netVar CS.Barotrauma.LuaCs.INetworkSyncVar
function CS.Barotrauma.LuaCs.NetworkingService.DeregisterNetVar(netVar) end

function CS.Barotrauma.LuaCs.NetworkingService.Dispose() end

---@param var CS.Barotrauma.LuaCs.INetworkSyncVar
---@return CS.System.Guid
function CS.Barotrauma.LuaCs.NetworkingService.GetNetworkIdForInstance(var) end

---@private
---@param netMessage CS.Barotrauma.Networking.IReadMessage
---@param netId CS.Barotrauma.LuaCs.NetworkingService.NetId
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.LuaCs.NetworkingService.HandleNetMessage(netMessage, netId, client) end

---@private
---@param netMessage CS.Barotrauma.Networking.IReadMessage
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.LuaCs.NetworkingService.HandleNetMessageId(netMessage, client) end

---@private
---@param netMessage CS.Barotrauma.Networking.IReadMessage
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.LuaCs.NetworkingService.HandleNetMessageString(netMessage, client) end

---@param url string
---@param callback fun(args: any[])
---@param headers table<string, string>
---@param savePath string
function CS.Barotrauma.LuaCs.NetworkingService.HttpGet(url, callback, headers, savePath) end

---@param url string
---@param callback fun(args: any[])
---@param data string
---@param contentType? string
---@param headers table<string, string>
---@param savePath string
function CS.Barotrauma.LuaCs.NetworkingService.HttpPost(url, callback, data, contentType, headers, savePath) end

---@param url string
---@param callback fun(args: any[])
---@param data string
---@param method? string
---@param contentType? string
---@param headers table<string, string>
---@param savePath string
function CS.Barotrauma.LuaCs.NetworkingService.HttpRequest(url, callback, data, method, contentType, headers, savePath) end

---@param netMessage CS.Barotrauma.Networking.IReadMessage
---@param serverPacketHeader CS.Barotrauma.Networking.ServerPacketHeader
---@return boolean | nil
function CS.Barotrauma.LuaCs.NetworkingService.OnReceivedServerNetMessage(netMessage, serverPacketHeader) end

function CS.Barotrauma.LuaCs.NetworkingService.OnServerConnected() end

---@private
---@param netMessage CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.LuaCs.NetworkingService.ReadIds(netMessage) end

---@param netIdString string
---@param callback fun(args: any[])
---@overload fun(netIdString: string, callback: (fun(netMessage: CS.Barotrauma.Networking.IReadMessage)))
---@overload fun(netIdGuid: CS.System.Guid, callback: (fun(netMessage: CS.Barotrauma.Networking.IReadMessage)))
---@overload fun(netId: CS.Barotrauma.LuaCs.NetworkingService.NetId, callback: (fun(netMessage: CS.Barotrauma.Networking.IReadMessage)))
function CS.Barotrauma.LuaCs.NetworkingService.Receive(netIdString, callback) end

---@param netVar CS.Barotrauma.LuaCs.INetworkSyncVar
function CS.Barotrauma.LuaCs.NetworkingService.RegisterNetVar(netVar) end

---@param url string
---@param callback fun(args: any[])
---@param headers table<string, string>
---@param savePath string
function CS.Barotrauma.LuaCs.NetworkingService.RequestGetHTTP(url, callback, headers, savePath) end

---@private
---@param netId CS.Barotrauma.LuaCs.NetworkingService.NetId
function CS.Barotrauma.LuaCs.NetworkingService.RequestId(netId) end

---@param url string
---@param callback fun(args: any[])
---@param data string
---@param contentType? string
---@param headers table<string, string>
---@param savePath string
function CS.Barotrauma.LuaCs.NetworkingService.RequestPostHTTP(url, callback, data, contentType, headers, savePath) end

---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.NetworkingService.Reset() end

---@param netMessage CS.Barotrauma.Networking.IWriteMessage
---@param deliveryMethod? CS.Barotrauma.Networking.DeliveryMethod
function CS.Barotrauma.LuaCs.NetworkingService.Send(netMessage, deliveryMethod) end

---@param netVar CS.Barotrauma.LuaCs.INetworkSyncVar
---@overload fun(netVar: CS.Barotrauma.LuaCs.INetworkSyncVar, connection: CS.Barotrauma.Networking.NetworkConnection)
function CS.Barotrauma.LuaCs.NetworkingService.SendNetVar(netVar) end

---@private
function CS.Barotrauma.LuaCs.NetworkingService.SendSyncMessage() end

---@param netMessage CS.Barotrauma.Networking.IWriteMessage
---@param deliveryMethod? CS.Barotrauma.Networking.DeliveryMethod
function CS.Barotrauma.LuaCs.NetworkingService.SendToServer(netMessage, deliveryMethod) end

---@return CS.Barotrauma.Networking.IWriteMessage
---@overload fun(netId: CS.Barotrauma.LuaCs.NetworkingService.NetId): CS.Barotrauma.Networking.IWriteMessage
---@overload fun(netIdString: string): CS.Barotrauma.Networking.IWriteMessage
---@overload fun(netIdGuid: CS.System.Guid): CS.Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.LuaCs.NetworkingService.Start() end

---@private
function CS.Barotrauma.LuaCs.NetworkingService.SubscribeToEvents() end

---@generic T
---@param generic0 userdata
---@param configInstance T
function CS.Barotrauma.LuaCs.NetworkingService.OnSettingInstanceCreated(generic0, configInstance) end

---@generic T
---@param generic0 userdata
---@param configInstance T
function CS.Barotrauma.LuaCs.NetworkingService.OnSettingInstanceDisposed(generic0, configInstance) end

---@enum CS.Barotrauma.LuaCs.NetworkingService.ClientToServer
CS.Barotrauma.LuaCs.NetworkingService.ClientToServer = {
    NetMessageInternalId = 0,
    NetMessageNetId = 1,
    RequestSingleNetId = 2,
    RequestSync = 3,
}

---@class CS.Barotrauma.LuaCs.NetworkingService.NetId
---@field private _value string
---@overload fun(netId: string): CS.Barotrauma.LuaCs.NetworkingService.NetId
CS.Barotrauma.LuaCs.NetworkingService.NetId = {}

---@param message CS.Barotrauma.Networking.IReadMessage
---@return CS.Barotrauma.LuaCs.NetworkingService.NetId
function CS.Barotrauma.LuaCs.NetworkingService.NetId.Read(message) end

---@param message CS.Barotrauma.Networking.IWriteMessage
---@param netId CS.Barotrauma.LuaCs.NetworkingService.NetId
function CS.Barotrauma.LuaCs.NetworkingService.NetId.Write(message, netId) end

---@enum CS.Barotrauma.LuaCs.NetworkingService.ServerToClient
CS.Barotrauma.LuaCs.NetworkingService.ServerToClient = {
    NetMessageInternalId = 0,
    NetMessageNetId = 1,
    ReceiveNetIds = 2,
}

---@class CS.Barotrauma.LuaCs.PackageManagementService
---@field IsDisposed boolean
---@field private _commandsService CS.Barotrauma.LuaCs.IConsoleCommandsService
---@field private _configService CS.Barotrauma.LuaCs.IConfigService
---@field private _executionLock CS.Barotrauma.LuaCs.AsyncReaderWriterLock
---@field private _isDisposed integer
---@field private _loadedPackages table<CS.Barotrauma.ContentPackage, CS.Barotrauma.LuaCs.Data.IModConfigInfo>
---@field private _logger CS.Barotrauma.LuaCs.ILoggerService
---@field private _luaScriptManagementService CS.Barotrauma.LuaCs.ILuaScriptManagementService
---@field private _modConfigService CS.Barotrauma.LuaCs.IModConfigService
---@field private _operationsLock CS.Barotrauma.LuaCs.AsyncReaderWriterLock
---@field private _packageNameCache table<string, CS.Barotrauma.ContentPackage>
---@field private _pluginManagementService CS.Barotrauma.LuaCs.IPluginManagementService
---@field private _runConfig CS.Barotrauma.LuaCs.Data.IPackageManagementServiceConfig
---@field private _runningPackages table<CS.Barotrauma.ContentPackage, CS.Barotrauma.LuaCs.Data.IModConfigInfo>
---@field private _uiStylesService CS.Barotrauma.LuaCs.IUIStylesService
---@overload fun(logger: CS.Barotrauma.LuaCs.ILoggerService, modConfigService: CS.Barotrauma.LuaCs.IModConfigService, luaScriptManagementService: CS.Barotrauma.LuaCs.ILuaScriptManagementService, pluginManagementService: CS.Barotrauma.LuaCs.IPluginManagementService, configService: CS.Barotrauma.LuaCs.IConfigService, commandsService: CS.Barotrauma.LuaCs.IConsoleCommandsService, uiStylesService: CS.Barotrauma.LuaCs.IUIStylesService, runConfig: CS.Barotrauma.LuaCs.Data.IPackageManagementServiceConfig): CS.Barotrauma.LuaCs.PackageManagementService
CS.Barotrauma.LuaCs.PackageManagementService = {}

function CS.Barotrauma.LuaCs.PackageManagementService.Dispose() end

---@param executionOrder CS.Barotrauma.ContentPackage[]
---@param executeCsAssemblies boolean
---@param enableLuaSandbox boolean
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.PackageManagementService.ExecuteLoadedPackages(executionOrder, executeCsAssemblies, enableLuaSandbox) end

---@return CS.Barotrauma.ContentPackage[]
function CS.Barotrauma.LuaCs.PackageManagementService.GetAllLoadedPackages() end

---@return CS.Barotrauma.ContentPackage[]
function CS.Barotrauma.LuaCs.PackageManagementService.GetLoadedUnrestrictedPackages() end

---@param package CS.Barotrauma.ContentPackage
---@return CS.FluentResults.Result<CS.Barotrauma.LuaCs.Data.IModConfigInfo>
function CS.Barotrauma.LuaCs.PackageManagementService.GetModConfigForPackage(package) end

---@return boolean
function CS.Barotrauma.LuaCs.PackageManagementService.IsAnyPackageLoaded() end

---@return boolean
function CS.Barotrauma.LuaCs.PackageManagementService.IsAnyPackageRunning() end

---@param package CS.Barotrauma.ContentPackage
---@return boolean
function CS.Barotrauma.LuaCs.PackageManagementService.IsPackageRunning(package) end

---@param package CS.Barotrauma.ContentPackage
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.PackageManagementService.LoadPackageInfo(package) end

---@param packages CS.Barotrauma.ContentPackage[]
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.PackageManagementService.LoadPackagesInfo(packages) end

---@param package CS.Barotrauma.ContentPackage
---@return boolean
function CS.Barotrauma.LuaCs.PackageManagementService.PackageContainsAnyRunnableResource(package) end

---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.PackageManagementService.Reset() end

---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.PackageManagementService.StopRunningPackages() end

---@param packages CS.Barotrauma.ContentPackage[]
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.PackageManagementService.SyncLoadedPackagesList(packages) end

---@param name string
---@return boolean
---@return CS.Barotrauma.ContentPackage
function CS.Barotrauma.LuaCs.PackageManagementService.TryGetLoadedPackageByName(name) end

---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.PackageManagementService.UnloadAllPackages() end

---@param package CS.Barotrauma.ContentPackage
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.PackageManagementService.UnloadPackage(package) end

---@param packages CS.Barotrauma.ContentPackage[]
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.PackageManagementService.UnloadPackages(packages) end

---@private
---@param package CS.Barotrauma.ContentPackage
---@param config CS.Barotrauma.LuaCs.Data.IModConfigInfo
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.PackageManagementService.UnsafeAddPackageInternal(package, config) end

---@private
---@generic T
---@param generic0 userdata
---@param resources T[]
---@param enabledPackagesIdents fun(): CS.Barotrauma.Identifier
---@param loadingOrder CS.Barotrauma.ContentPackage[]
---@return T[]
function CS.Barotrauma.LuaCs.PackageManagementService.SelectCompatible(generic0, resources, enabledPackagesIdents, loadingOrder) end

---@class CS.Barotrauma.LuaCs.PendingLog
---@field Color CS.Microsoft.Xna.Framework.Color | nil
---@field Message string
---@field MessageType CS.Barotrauma.Networking.ServerLog.MessageType
---@overload fun(Message: string, Color: (CS.Microsoft.Xna.Framework.Color | nil), MessageType: CS.Barotrauma.Networking.ServerLog.MessageType): CS.Barotrauma.LuaCs.PendingLog
CS.Barotrauma.LuaCs.PendingLog = {}

---@class CS.Barotrauma.LuaCs.PerThreadLifetime
---@field private _instance CS.System.Threading.ThreadLocal<any>
---@overload fun(): CS.Barotrauma.LuaCs.PerThreadLifetime
CS.Barotrauma.LuaCs.PerThreadLifetime = {}

---@param createInstance fun(): any
---@param scope CS.LightInject.Scope
---@return any
function CS.Barotrauma.LuaCs.PerThreadLifetime.GetInstance(createInstance, scope) end

---@class CS.Barotrauma.LuaCs.Plugin
---@field DebugConsole CS.Barotrauma.Plugins.IDebugConsole
---@field package OwnAssembly CS.System.Reflection.Assembly
---@field StatusEffectService CS.Barotrauma.Plugins.IStatusEffectService
---@field private _debugConsole CS.Barotrauma.Plugins.IDebugConsole
---@field private _initialized boolean
---@field private _ownAssembly CS.System.Reflection.Assembly
---@field private _ownData CS.Barotrauma.PluginData
---@field private _ownMetadata CS.Barotrauma.Plugins.PluginMetadata
---@field private _ownTransientServices CS.Barotrauma.Plugins.ITransientService[]
---@field private _statusEffectService CS.Barotrauma.Plugins.IStatusEffectService
---@overload fun(): CS.Barotrauma.LuaCs.Plugin
CS.Barotrauma.LuaCs.Plugin = {}

---@private
---@param assembly CS.System.Reflection.Assembly
---@param service CS.Barotrauma.Plugins.ITransientService
---@return boolean
function CS.Barotrauma.LuaCs.Plugin.AddTransientServicePrefix(assembly, service) end

function CS.Barotrauma.LuaCs.Plugin.Dispose() end

function CS.Barotrauma.LuaCs.Plugin.Init() end

function CS.Barotrauma.LuaCs.Plugin.InitProjectSpecific() end

---@private
---@param ownAssembly CS.System.Reflection.Assembly
function CS.Barotrauma.LuaCs.Plugin.InstallAssemblyBridge(ownAssembly) end

function CS.Barotrauma.LuaCs.Plugin.OnContentLoaded() end

---@private
function CS.Barotrauma.LuaCs.Plugin.ReconstructPluginDataListPostfix() end

---@private
---@param assembly CS.System.Reflection.Assembly
---@param __result CS.Barotrauma.Option<CS.Barotrauma.Plugins.PluginMetadata>
---@return nil
---@return CS.Barotrauma.Option<CS.Barotrauma.Plugins.PluginMetadata>
function CS.Barotrauma.LuaCs.Plugin.TryFindMetadataPostfix(assembly, __result) end

---@private
---@param assembly CS.System.Reflection.Assembly
---@param __result CS.Barotrauma.PluginData
---@return nil
---@return CS.Barotrauma.PluginData
function CS.Barotrauma.LuaCs.Plugin.TryFindPluginDataPostfix(assembly, __result) end

---@class CS.Barotrauma.LuaCs.PluginManagementService
---@field private BaseMetadataReferences fun(): CS.Microsoft.CodeAnalysis.MetadataReference
---@field private BaseMetadataReferencesWithBarotrauma fun(): CS.Microsoft.CodeAnalysis.MetadataReference
---@field IsDisposed boolean
---@field private Net80References fun(): CS.Microsoft.CodeAnalysis.MetadataReference
---@field private _assemblyLoaderFactory CS.Barotrauma.LuaCs.IAssemblyLoaderService.IFactory
---@field private _assemblyLoaders table<CS.Barotrauma.ContentPackage, CS.Barotrauma.LuaCs.IAssemblyLoaderService>
---@field private _backgroundGCCleanupThread CS.System.Threading.Thread
---@field private _backgroundGCWatchdogTicks integer
---@field private _baseMetadataReferences CS.Microsoft.CodeAnalysis.MetadataReference[]
---@field private _baseMetadataReferencesNonPublicized CS.Microsoft.CodeAnalysis.MetadataReference[]
---@field private _configService CS.System.Lazy<CS.Barotrauma.LuaCs.IConfigService>
---@field private _consoleCommandServiceFactory fun(): CS.Barotrauma.LuaCs.IConsoleCommandsService
---@field private _eventService CS.System.Lazy<CS.Barotrauma.LuaCs.IEventService>
---@field private _internalConsoleCommandsService CS.Barotrauma.LuaCs.IConsoleCommandsService
---@field private _isDisposed integer
---@field private _loadedNativeLibraries fun(): CS.System.IntPtr
---@field private _logger CS.Barotrauma.LuaCs.ILoggerService
---@field private _luaCsInfoProvider CS.Barotrauma.LuaCs.ILuaCsInfoProvider
---@field private _luaScriptManagementService CS.System.Lazy<CS.Barotrauma.LuaCs.ILuaScriptManagementService>
---@field private _operationsLock CS.Barotrauma.LuaCs.AsyncReaderWriterLock
---@field private _pluginEventService CS.Barotrauma.LuaCs.IEventService
---@field private _pluginInjectorContainer CS.LightInject.ServiceContainer
---@field private _pluginInstances table<CS.Barotrauma.ContentPackage, CS.Barotrauma.LuaCs.IAssemblyPlugin[]>
---@field private _pluginLuaPatcherService CS.System.Lazy<CS.Barotrauma.LuaCs.ILuaPatcher>
---@field private _pluginPackageLookup table<CS.System.Type, CS.Barotrauma.ContentPackage>
---@field private _storageService CS.Barotrauma.LuaCs.IStorageService
---@field private _unloadingAssemblyLoaders fun(): CS.System.Collections.Generic.KeyValuePair<CS.Barotrauma.LuaCs.IAssemblyLoaderService, CS.Barotrauma.ContentPackage>
---@field private _vanillaPluginAssemblies CS.System.Reflection.Assembly[]
---@field private ARCHITECTURE_TARGET string
---@field private BaseAssemblyImports CS.Microsoft.CodeAnalysis.SyntaxTree
---@field private CompilationOptions CS.Microsoft.CodeAnalysis.CSharp.CSharpCompilationOptions
---@field private ExcludedNet80References string[]
---@field private GC_BACKGND_GENERATION_WAIT_MILLIS integer
---@field private GC_BACKGND_INTERVAL_MILLIS integer
---@field private GC_BACKGND_MAXITERATIONS integer
---@field private GC_TASK_COMPLETION_TIMEOUT integer
---@field private PLATFORM_TARGET string
---@field private ScriptParseOptions CS.Microsoft.CodeAnalysis.CSharp.CSharpParseOptions
---@overload fun(assemblyLoaderFactory: CS.Barotrauma.LuaCs.IAssemblyLoaderService.IFactory, storageService: CS.Barotrauma.LuaCs.IStorageService, logger: CS.Barotrauma.LuaCs.ILoggerService, eventService: CS.System.Lazy<CS.Barotrauma.LuaCs.IEventService>, luaScriptManagementService: CS.System.Lazy<CS.Barotrauma.LuaCs.ILuaScriptManagementService>, configService: CS.System.Lazy<CS.Barotrauma.LuaCs.IConfigService>, pluginLuaPatcherService: CS.System.Lazy<CS.Barotrauma.LuaCs.ILuaPatcher>, consoleCommandServiceFactory: (fun(): CS.Barotrauma.LuaCs.IConsoleCommandsService), luaCsInfoProvider: CS.Barotrauma.LuaCs.ILuaCsInfoProvider): CS.Barotrauma.LuaCs.PluginManagementService
CS.Barotrauma.LuaCs.PluginManagementService = {}

---@param executionOrder CS.Barotrauma.ContentPackage[]
---@param excludeAlreadyRunningPackages? boolean
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.PluginManagementService.ActivatePluginInstances(executionOrder, excludeAlreadyRunningPackages) end

---@private
---@return CS.LightInject.ServiceContainer
function CS.Barotrauma.LuaCs.PluginManagementService.CreatePluginServiceContainer() end

---@private
---@param assemblies CS.System.Reflection.Assembly[]
---@return CS.System.ValueTuple<string, CS.Microsoft.CodeAnalysis.MetadataReference>[]
function CS.Barotrauma.LuaCs.PluginManagementService.CreateVanillaPluginMetadataReferences(assemblies) end

function CS.Barotrauma.LuaCs.PluginManagementService.Dispose() end

---@private
---@param sourceCode string
---@return string
function CS.Barotrauma.LuaCs.PluginManagementService.DoSourceCodeTextCompatibilityPass(sourceCode) end

---@private
---@param assemblies CS.System.Reflection.Assembly[]
---@param searchName CS.System.Reflection.AssemblyName
---@return CS.System.Reflection.Assembly
function CS.Barotrauma.LuaCs.PluginManagementService.FindVanillaPluginAssembly(assemblies, searchName) end

---@private
---@param completionSuccess CS.System.Threading.Tasks.TaskCompletionSource<boolean>
function CS.Barotrauma.LuaCs.PluginManagementService.GCCleanupTask(completionSuccess) end

---@param assemblyName CS.OneOf.OneOf<CS.System.Reflection.AssemblyName, string>
---@param excludedContexts CS.System.Guid[]
---@return CS.FluentResults.Result<CS.System.Reflection.Assembly>
---@return CS.System.Guid[]
---@overload fun(assemblyName: CS.OneOf.OneOf<CS.System.Reflection.AssemblyName, string>, excludedContexts: CS.System.Guid[]): CS.FluentResults.Result<CS.System.Reflection.Assembly>, CS.System.Guid[]
function CS.Barotrauma.LuaCs.PluginManagementService.GetLoadedAssembly(assemblyName, excludedContexts) end

---@private
---@param reference CS.Microsoft.CodeAnalysis.MetadataReference
---@return string
function CS.Barotrauma.LuaCs.PluginManagementService.GetMetadataReferenceName(reference) end

---@param typeName string
---@param isByRefType? boolean
---@param includeInterfaces? boolean
---@param includeDefaultContext? boolean
---@return CS.System.Type
function CS.Barotrauma.LuaCs.PluginManagementService.GetType(typeName, isByRefType, includeInterfaces, includeDefaultContext) end

---@private
---@return CS.System.Reflection.Assembly[]
function CS.Barotrauma.LuaCs.PluginManagementService.GetVanillaPluginAssemblies() end

---@param resources CS.Barotrauma.LuaCs.Data.IAssemblyResourceInfo[]
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.PluginManagementService.LoadAssemblyResources(resources) end

---@private
---@param requestingLoader CS.Barotrauma.LuaCs.IAssemblyLoaderService
---@param searchName CS.System.Reflection.AssemblyName
---@return CS.System.Reflection.Assembly
function CS.Barotrauma.LuaCs.PluginManagementService.OnAssemblyLoaderResolvingManaged(requestingLoader, searchName) end

---@private
---@param callerAssembly CS.System.Reflection.Assembly
---@param targetAssemblyName string
---@return CS.System.IntPtr
function CS.Barotrauma.LuaCs.PluginManagementService.OnAssemblyLoaderResolvingUnmanaged(callerAssembly, targetAssemblyName) end

---@private
---@param loader CS.Barotrauma.LuaCs.IAssemblyLoaderService
function CS.Barotrauma.LuaCs.PluginManagementService.OnAssemblyLoaderUnloading(loader) end

---@private
---@param cmdService CS.Barotrauma.LuaCs.IConsoleCommandsService
function CS.Barotrauma.LuaCs.PluginManagementService.RegisterCommands(cmdService) end

---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.PluginManagementService.Reset() end

---@private
---@async
---@param logResults boolean
---@param runOnMainThread boolean
---@return CS.System.Threading.Tasks.Task
function CS.Barotrauma.LuaCs.PluginManagementService.RunGC(logResults, runOnMainThread) end

---@private
function CS.Barotrauma.LuaCs.PluginManagementService.SafeLogUnloadingPackages() end

---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.PluginManagementService.UnloadManagedAssemblies() end

---@private
function CS.Barotrauma.LuaCs.PluginManagementService.UnsafeDisposeResourcesInternal() end

---@generic T
---@param generic0 userdata
---@param includeInterfaces? boolean
---@param includeAbstractTypes? boolean
---@param includeDefaultContext? boolean
---@return CS.FluentResults.Result<CS.System.Type[]>
function CS.Barotrauma.LuaCs.PluginManagementService.GetImplementingTypes(generic0, includeInterfaces, includeAbstractTypes, includeDefaultContext) end

---@generic TPlugin
---@param generic0 userdata
---@return boolean
---@return CS.Barotrauma.ContentPackage
function CS.Barotrauma.LuaCs.PluginManagementService.TryGetPackageForPlugin(generic0) end

---@enum CS.Barotrauma.LuaCs.PluginRunState
CS.Barotrauma.LuaCs.PluginRunState = {
    Instanced = 0,
    PreInitialization = 1,
    Initialized = 2,
    LoadingCompleted = 3,
    Disposed = 4,
}

---@class CS.Barotrauma.LuaCs.PluginService
---@overload fun(): CS.Barotrauma.LuaCs.PluginService
CS.Barotrauma.LuaCs.PluginService = {}

---@class CS.Barotrauma.LuaCs.ReflectionUtilsPatches
---@field private DerivedTypesCache table<CS.System.Type, CS.System.Type[]>
---@field private ModAssemblyTypes table<CS.System.Reflection.Assembly, CS.System.Type[]>
CS.Barotrauma.LuaCs.ReflectionUtilsPatches = {}

---@param assembly CS.System.Reflection.Assembly
function CS.Barotrauma.LuaCs.ReflectionUtilsPatches.AddNonAbstractAssemblyTypes(assembly) end

---@private
---@param assembly CS.System.Reflection.Assembly
---@return CS.System.Type[]
function CS.Barotrauma.LuaCs.ReflectionUtilsPatches.GetNonAbstractTypes(assembly) end

---@private
---@param type CS.System.Type
---@param __result fun(): CS.System.Type
---@return nil
---@return fun(): CS.System.Type
function CS.Barotrauma.LuaCs.ReflectionUtilsPatches.ReflectionUtils_GetDerivedNonAbstract_Post(type, __result) end

---@param assembly CS.System.Reflection.Assembly
function CS.Barotrauma.LuaCs.ReflectionUtilsPatches.RemoveAssemblyFromCache(assembly) end

function CS.Barotrauma.LuaCs.ReflectionUtilsPatches.ResetCache() end

---@class CS.Barotrauma.LuaCs.SafeLuaUserDataService
---@field IsDisposed boolean
---@field private _userDataService CS.Barotrauma.LuaCs.ILuaUserDataService
---@field private LockedTypePrefixes string[]
---@overload fun(userDataService: CS.Barotrauma.LuaCs.ILuaUserDataService): CS.Barotrauma.LuaCs.SafeLuaUserDataService
CS.Barotrauma.LuaCs.SafeLuaUserDataService = {}

---@param userdata any
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.AddCallMetaTable(userdata) end

---@param IUUD CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param fieldName string
---@param value CS.MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.AddField(IUUD, fieldName, value) end

---@param IUUD CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param methodName string
---@param __function__ any
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.AddMethod(IUUD, methodName, __function__) end

---@private
---@param typeName string
---@return boolean
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.CanBeReRegistered(typeName) end

---@private
---@param typeName string
---@return boolean
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.CanBeRegistered(typeName) end

---@private
---@param typeName string
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.CheckAllowed(typeName) end

---@private
---@param descriptor CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.CheckCanEditMembers(descriptor) end

---@param typeName string
---@return any
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.CreateEnumTable(typeName) end

---@param typeName string
---@return any
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.CreateStatic(typeName) end

---@param scriptObject CS.MoonSharp.Interpreter.DynValue
---@param desiredTypeDescriptor CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@return CS.MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.CreateUserDataFromDescriptor(scriptObject, desiredTypeDescriptor) end

---@param scriptObject CS.MoonSharp.Interpreter.DynValue
---@param desiredType CS.System.Type
---@return CS.MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.CreateUserDataFromType(scriptObject, desiredType) end

function CS.Barotrauma.LuaCs.SafeLuaUserDataService.Dispose() end

---@param obj any
---@param memberName string
---@return boolean
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.HasMember(obj, memberName) end

---@param typeName string
---@return boolean
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.IsAllowed(typeName) end

---@private
---@param typeName string
---@return boolean
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.IsLocked(typeName) end

---@param typeName string
---@return boolean
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.IsRegistered(typeName) end

---@param obj any
---@param typeName string
---@return boolean
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.IsTargetType(obj, typeName) end

---@param IUUD CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param fieldName string
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.MakeFieldAccessible(IUUD, fieldName) end

---@param IUUD CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param methodName string
---@param parameters string[]
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.MakeMethodAccessible(IUUD, methodName, parameters) end

---@param IUUD CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param propertyName string
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.MakePropertyAccessible(IUUD, propertyName) end

---@param typeName string
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.RegisterExtensionType(typeName) end

---@param typeName string
---@return CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.RegisterType(typeName) end

---@param IUUD CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@param memberName string
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.RemoveMember(IUUD, memberName) end

---@param obj any
---@return string
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.TypeOf(obj) end

---@param typeName string
---@param deleteHistory? boolean
function CS.Barotrauma.LuaCs.SafeLuaUserDataService.UnregisterType(typeName, deleteHistory) end

---@class CS.Barotrauma.LuaCs.SafeStorageService: CS.Barotrauma.LuaCs.StorageService
---@field private _fileListRead table<string, integer>
---@field private _fileListWrite table<string, integer>
---@field private _higherOperationsLock CS.Barotrauma.LuaCs.AsyncReaderWriterLock
---@overload fun(configData: CS.Barotrauma.LuaCs.Data.IStorageServiceConfig): CS.Barotrauma.LuaCs.SafeStorageService
CS.Barotrauma.LuaCs.SafeStorageService = {}

---@param path string
---@param readOnly? boolean
function CS.Barotrauma.LuaCs.SafeStorageService.AddFileToWhitelist(path, readOnly) end

---@param paths string[]
---@param readOnly? boolean
function CS.Barotrauma.LuaCs.SafeStorageService.AddFilesToWhitelist(paths, readOnly) end

function CS.Barotrauma.LuaCs.SafeStorageService.ClearAllWhitelists() end

---@private
---@param path string
---@return string
function CS.Barotrauma.LuaCs.SafeStorageService.GetFullPath(path) end

---@param path string
---@param readOnly boolean
---@param checkWhitelistOnly? boolean
---@return boolean
function CS.Barotrauma.LuaCs.SafeStorageService.IsFileAccessible(path, readOnly, checkWhitelistOnly) end

---@param path string
function CS.Barotrauma.LuaCs.SafeStorageService.RemoveFileFromAllWhitelists(path) end

---@private
---@param package CS.Barotrauma.ContentPackage
---@param localFilePath string
---@param bytes integer[]
---@return CS.FluentResults.Result
---@return integer[]
function CS.Barotrauma.LuaCs.SafeStorageService.SaveLocalBinary(package, localFilePath, bytes) end

---@private
---@param package CS.Barotrauma.ContentPackage
---@param localFilePath string
---@param text string
---@return CS.FluentResults.Result
---@return string
function CS.Barotrauma.LuaCs.SafeStorageService.SaveLocalText(package, localFilePath, text) end

---@param filePaths string[]
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.SafeStorageService.SetReadOnlyWhitelist(filePaths) end

---@param filePaths string[]
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.SafeStorageService.SetReadWriteWhitelist(filePaths) end

---@enum CS.Barotrauma.LuaCs.ServiceLifetime
CS.Barotrauma.LuaCs.ServiceLifetime = {
    Transient = 0,
    Singleton = 1,
    PerThread = 2,
    Invalid = 3,
    Custom = 4,
}

---@class CS.Barotrauma.LuaCs.ServicesProvider
---@field private ServiceContainer CS.LightInject.ServiceContainer
---@field private _serviceContainerInst CS.LightInject.ServiceContainer
---@field private _serviceLock CS.System.Threading.ReaderWriterLockSlim
---@field private _systemInstances CS.Barotrauma.LuaCs.ISystem[]
---@field OnServiceInstanced CS.EventFacade<fun(arg1: CS.System.Type, arg2: CS.Barotrauma.LuaCs.IService)>
---@overload fun(): CS.Barotrauma.LuaCs.ServicesProvider
CS.Barotrauma.LuaCs.ServicesProvider = {}

function CS.Barotrauma.LuaCs.ServicesProvider.CompileAndRun() end

function CS.Barotrauma.LuaCs.ServicesProvider.DisposeAndReset() end

---@generic TSvc
---@param generic0 userdata
---@return TSvc[]
function CS.Barotrauma.LuaCs.ServicesProvider.GetAllServices(generic0) end

---@generic TSvcInterface
---@param generic0 userdata
---@return TSvcInterface
function CS.Barotrauma.LuaCs.ServicesProvider.GetService(generic0) end

---@generic T
---@param generic0 userdata
---@param inst T
function CS.Barotrauma.LuaCs.ServicesProvider.InjectServices(generic0, inst) end

---@generic TSvcInterface
---@param generic0 userdata
---@param factory fun(arg: CS.LightInject.ServiceContainer): TSvcInterface
function CS.Barotrauma.LuaCs.ServicesProvider.RegisterServiceResolver(generic0, factory) end

---@generic TSvcInterface
---@generic TService
---@param generic0 userdata
---@param generic1 userdata
---@param lifetime CS.Barotrauma.LuaCs.ServiceLifetime
---@param lifetimeInstance CS.LightInject.ILifetime
---@overload fun(generic0: userdata, generic1: userdata, name: string, lifetime: CS.Barotrauma.LuaCs.ServiceLifetime, lifetimeInstance: CS.LightInject.ILifetime)
function CS.Barotrauma.LuaCs.ServicesProvider.RegisterServiceType(generic0, generic1, lifetime, lifetimeInstance) end

---@generic TSvcInterface
---@param generic0 userdata
---@return boolean
---@return TSvcInterface
---@overload fun(generic0: userdata, name: string): boolean, TSvcInterface
function CS.Barotrauma.LuaCs.ServicesProvider.TryGetService(generic0) end

---@class CS.Barotrauma.LuaCs.SettingsFileParserService
---@field IsDisposed boolean
---@field private _isDisposed integer
---@field private _operationLock CS.Barotrauma.LuaCs.AsyncReaderWriterLock
---@field private _storageService CS.Barotrauma.LuaCs.IStorageService
---@overload fun(storageService: CS.Barotrauma.LuaCs.IStorageService): CS.Barotrauma.LuaCs.SettingsFileParserService
CS.Barotrauma.LuaCs.SettingsFileParserService = {}

function CS.Barotrauma.LuaCs.SettingsFileParserService.Dispose() end

---@private
---@async
---@param src CS.Barotrauma.LuaCs.Data.IConfigResourceInfo
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result<CS.Barotrauma.LuaCs.Data.IConfigInfo[]>>
---@overload fun(src: CS.Barotrauma.LuaCs.Data.IConfigResourceInfo): CS.System.Threading.Tasks.Task<CS.FluentResults.Result<CS.Barotrauma.LuaCs.Data.IConfigProfileInfo[]>>
function CS.Barotrauma.LuaCs.SettingsFileParserService.TryParseResourcesAsync(src) end

---@class CS.Barotrauma.LuaCs.SettingsMenuSystem
---@field IsDisposed boolean
---@field private _configService CS.Barotrauma.LuaCs.IConfigService
---@field private _harmony CS.HarmonyLib.Harmony
---@field private _isDisposed integer
---@field private _lastShouldNotifySettings boolean
---@field private _loggerService CS.Barotrauma.LuaCs.ILoggerService
---@field private _services CS.Barotrauma.Plugins.SettingsService[]
---@field private SystemInstance CS.Barotrauma.LuaCs.SettingsMenuSystem
---@overload fun(configService: CS.Barotrauma.LuaCs.IConfigService, loggerService: CS.Barotrauma.LuaCs.ILoggerService): CS.Barotrauma.LuaCs.SettingsMenuSystem
CS.Barotrauma.LuaCs.SettingsMenuSystem = {}

function CS.Barotrauma.LuaCs.SettingsMenuSystem.Dispose() end

---@private
---@param service CS.Barotrauma.Plugins.SettingsService
---@return boolean
function CS.Barotrauma.LuaCs.SettingsMenuSystem.IsOwnService(service) end

function CS.Barotrauma.LuaCs.SettingsMenuSystem.RefreshOpenSettingsMenu() end

---@private
function CS.Barotrauma.LuaCs.SettingsMenuSystem.RemoveServices() end

---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.SettingsMenuSystem.Reset() end

---@private
---@param shouldNotifySettings boolean
function CS.Barotrauma.LuaCs.SettingsMenuSystem.SettingsMenu_RecreateModSettingsTab_Pre(shouldNotifySettings) end

---@private
---@param __instance CS.Barotrauma.Plugins.SettingsService
---@return boolean
function CS.Barotrauma.LuaCs.SettingsMenuSystem.SettingsService_Load_Pre(__instance) end

---@private
---@param __instance CS.Barotrauma.Plugins.SettingsService
---@return boolean
function CS.Barotrauma.LuaCs.SettingsMenuSystem.SettingsService_Save_Pre(__instance) end

---@private
function CS.Barotrauma.LuaCs.SettingsMenuSystem.SyncServices() end

---@class CS.Barotrauma.LuaCs.SigilExtensions
CS.Barotrauma.LuaCs.SigilExtensions = {}

---@param il CS.Sigil.NonGeneric.Emit
---@param __if__ fun(obj: CS.Sigil.NonGeneric.Emit)
---@param __else__ fun(obj: CS.Sigil.NonGeneric.Emit)
function CS.Barotrauma.LuaCs.SigilExtensions.Branch(il, __if__, __else__) end

---@param il CS.Sigil.NonGeneric.Emit
---@param type CS.System.Type
---@overload fun(il: CS.Sigil.NonGeneric.Emit, type: CS.System.Type): nil, CS.System.Type
function CS.Barotrauma.LuaCs.SigilExtensions.DerefIfByRef(il, type) end

---@param il CS.Sigil.NonGeneric.Emit
---@param format string
---@param ... CS.Sigil.Local
function CS.Barotrauma.LuaCs.SigilExtensions.FormatString(il, format, ...) end

---@private
---@param baseType CS.System.Type
---@param targetType CS.System.Type
---@return CS.System.Reflection.MethodInfo
function CS.Barotrauma.LuaCs.SigilExtensions.GetImplicitOperatorMethod(baseType, targetType) end

---@param il CS.Sigil.NonGeneric.Emit
---@param action fun(obj: CS.Sigil.NonGeneric.Emit)
function CS.Barotrauma.LuaCs.SigilExtensions.If(il, action) end

---@param il CS.Sigil.NonGeneric.Emit
---@param action fun(obj: CS.Sigil.NonGeneric.Emit)
function CS.Barotrauma.LuaCs.SigilExtensions.IfNot(il, action) end

---@param il CS.Sigil.NonGeneric.Emit
---@param value CS.Sigil.Local
---@param targetType CS.System.Type
function CS.Barotrauma.LuaCs.SigilExtensions.LoadLocalAndCast(il, value, targetType) end

---@param il CS.Sigil.NonGeneric.Emit
---@param type CS.System.Type
function CS.Barotrauma.LuaCs.SigilExtensions.LoadType(il, type) end

---@param il CS.Sigil.NonGeneric.Emit
---@overload fun(il: CS.Sigil.NonGeneric.Emit, message: string)
function CS.Barotrauma.LuaCs.SigilExtensions.NewMessage(il) end

---@param il CS.Sigil.NonGeneric.Emit
---@param type CS.System.Type
function CS.Barotrauma.LuaCs.SigilExtensions.ToObject(il, type) end

---@generic T
---@param generic0 userdata
---@param il CS.Sigil.NonGeneric.Emit
---@param enumerable CS.Sigil.Local
---@param action fun(arg1: CS.Sigil.NonGeneric.Emit, arg2: CS.Sigil.Local, arg3: CS.Sigil.Label)
function CS.Barotrauma.LuaCs.SigilExtensions.ForEachEnumerable(generic0, il, enumerable, action) end

---@generic T
---@param generic0 userdata
---@param il CS.Sigil.NonGeneric.Emit
---@param enumerator CS.Sigil.Local
---@param action fun(arg1: CS.Sigil.NonGeneric.Emit, arg2: CS.Sigil.Local, arg3: CS.Sigil.Label)
function CS.Barotrauma.LuaCs.SigilExtensions.ForEachEnumerator(generic0, il, enumerator, action) end

---@class CS.Barotrauma.LuaCs.State<T>
---@field StateId T
---@field private _onEnter fun(obj: CS.Barotrauma.LuaCs.State<T>)
---@field private _onExit fun(obj: CS.Barotrauma.LuaCs.State<T>)
---@overload fun(stateId: T, onEnterState: (fun(obj: CS.Barotrauma.LuaCs.State<T>)), onExitState: (fun(obj: CS.Barotrauma.LuaCs.State<T>))): CS.Barotrauma.LuaCs.State<T>
CS.Barotrauma.LuaCs.State = {}

---@class CS.Barotrauma.LuaCs.StateMachine<T>
---@field CurrentState T
---@field private _currentState CS.Barotrauma.LuaCs.State<T>
---@field private _errorOnSameStateSelected boolean
---@field private _operationsLock CS.Barotrauma.LuaCs.AsyncReaderWriterLock
---@field private _states table<T, CS.Barotrauma.LuaCs.State<T>>
---@overload fun(errorOnSameState: boolean, defaultState: T, onEnter: (fun(obj: CS.Barotrauma.LuaCs.State<T>)), onExit: (fun(obj: CS.Barotrauma.LuaCs.State<T>))): CS.Barotrauma.LuaCs.StateMachine<T>
CS.Barotrauma.LuaCs.StateMachine = {}

---@class CS.Barotrauma.LuaCs.StorageService
---@field IsDisposed boolean
---@field protected IsReadOperationAllowedEval fun(arg: string): boolean
---@field protected IsWriteOperationAllowedEval fun(arg: string): boolean
---@field UseCaching boolean
---@field protected ConfigData CS.Barotrauma.LuaCs.Data.IStorageServiceConfig
---@field protected OperationsLock CS.Barotrauma.LuaCs.AsyncReaderWriterLock
---@field private _fsCache table<string, CS.OneOf.OneOf<integer[], string, CS.System.Xml.Linq.XDocument>>
---@field private _isDisposed integer
---@field private _isReadOperationAllowedEval fun(arg: string): boolean
---@field private _isWriteOperationAllowedEval fun(arg: string): boolean
---@field private _useCaching integer
---@overload fun(configData: CS.Barotrauma.LuaCs.Data.IStorageServiceConfig): CS.Barotrauma.LuaCs.StorageService
CS.Barotrauma.LuaCs.StorageService = {}

---@param directoryPath string
---@return CS.FluentResults.Result<boolean>
function CS.Barotrauma.LuaCs.StorageService.DirectoryExists(directoryPath) end

function CS.Barotrauma.LuaCs.StorageService.Dispose() end

---@param filePath string
---@return CS.FluentResults.Result<boolean>
function CS.Barotrauma.LuaCs.StorageService.FileExists(filePath) end

---@param package CS.Barotrauma.ContentPackage
---@param localSubfolder string
---@param regexFilter string
---@param searchRecursively boolean
---@return CS.FluentResults.Result<string[]>
function CS.Barotrauma.LuaCs.StorageService.FindFilesInPackage(package, localSubfolder, regexFilter, searchRecursively) end

---@protected
---@param package CS.Barotrauma.ContentPackage
---@param localFilePath string
---@return CS.FluentResults.Result<string>
function CS.Barotrauma.LuaCs.StorageService.GetAbsolutePathForLocal(package, localFilePath) end

---@private
---@param funcName string
---@param localfp string
---@return CS.FluentResults.Error
---@overload fun(funcName: string, localfp: string, package: CS.Barotrauma.ContentPackage): CS.FluentResults.Error
function CS.Barotrauma.LuaCs.StorageService.GetGeneralError(funcName, localfp) end

---@private
---@param funcName string
---@param filepath string
---@param operation fun(): CS.FluentResults.Result
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.StorageService.IOExceptionsOperationRunner(funcName, filepath, operation) end

---@private
---@async
---@param funcName string
---@param filepath string
---@param operation fun(): CS.System.Threading.Tasks.Task<CS.FluentResults.Result>
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result>
function CS.Barotrauma.LuaCs.StorageService.IOExceptionsOperationRunnerAsync(funcName, filepath, operation) end

---@private
---@param contentPath CS.Barotrauma.ContentPath
---@return boolean
function CS.Barotrauma.LuaCs.StorageService.IsPackagePathValid(contentPath) end

---@param package CS.Barotrauma.ContentPackage
---@param localFilePath string
---@return CS.FluentResults.Result<integer[]>
function CS.Barotrauma.LuaCs.StorageService.LoadLocalBinary(package, localFilePath) end

---@async
---@param package CS.Barotrauma.ContentPackage
---@param localFilePath string
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result<integer[]>>
function CS.Barotrauma.LuaCs.StorageService.LoadLocalBinaryAsync(package, localFilePath) end

---@param package CS.Barotrauma.ContentPackage
---@param localFilePath string
---@return CS.FluentResults.Result<string>
function CS.Barotrauma.LuaCs.StorageService.LoadLocalText(package, localFilePath) end

---@async
---@param package CS.Barotrauma.ContentPackage
---@param localFilePath string
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result<string>>
function CS.Barotrauma.LuaCs.StorageService.LoadLocalTextAsync(package, localFilePath) end

---@param package CS.Barotrauma.ContentPackage
---@param localFilePath string
---@return CS.FluentResults.Result<CS.System.Xml.Linq.XDocument>
function CS.Barotrauma.LuaCs.StorageService.LoadLocalXml(package, localFilePath) end

---@async
---@param package CS.Barotrauma.ContentPackage
---@param localFilePath string
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result<CS.System.Xml.Linq.XDocument>>
function CS.Barotrauma.LuaCs.StorageService.LoadLocalXmlAsync(package, localFilePath) end

---@param filePath CS.Barotrauma.ContentPath
---@return CS.FluentResults.Result<integer[]>
function CS.Barotrauma.LuaCs.StorageService.LoadPackageBinary(filePath) end

---@async
---@param filePath CS.Barotrauma.ContentPath
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result<integer[]>>
function CS.Barotrauma.LuaCs.StorageService.LoadPackageBinaryAsync(filePath) end

---@param filePaths CS.Barotrauma.ContentPath[]
---@return CS.System.ValueTuple<CS.Barotrauma.ContentPath, CS.FluentResults.Result<integer[]>>[]
function CS.Barotrauma.LuaCs.StorageService.LoadPackageBinaryFiles(filePaths) end

---@async
---@param filePaths CS.Barotrauma.ContentPath[]
---@return CS.System.Threading.Tasks.Task<CS.System.ValueTuple<CS.Barotrauma.ContentPath, CS.FluentResults.Result<integer[]>>[]>
function CS.Barotrauma.LuaCs.StorageService.LoadPackageBinaryFilesAsync(filePaths) end

---@param filePath CS.Barotrauma.ContentPath
---@return CS.FluentResults.Result<string>
function CS.Barotrauma.LuaCs.StorageService.LoadPackageText(filePath) end

---@async
---@param filePath CS.Barotrauma.ContentPath
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result<string>>
function CS.Barotrauma.LuaCs.StorageService.LoadPackageTextAsync(filePath) end

---@param filePaths CS.Barotrauma.ContentPath[]
---@return CS.System.ValueTuple<CS.Barotrauma.ContentPath, CS.FluentResults.Result<string>>[]
function CS.Barotrauma.LuaCs.StorageService.LoadPackageTextFiles(filePaths) end

---@async
---@param filePaths CS.Barotrauma.ContentPath[]
---@return CS.System.Threading.Tasks.Task<CS.System.ValueTuple<CS.Barotrauma.ContentPath, CS.FluentResults.Result<string>>[]>
function CS.Barotrauma.LuaCs.StorageService.LoadPackageTextFilesAsync(filePaths) end

---@param filePath CS.Barotrauma.ContentPath
---@return CS.FluentResults.Result<CS.System.Xml.Linq.XDocument>
function CS.Barotrauma.LuaCs.StorageService.LoadPackageXml(filePath) end

---@async
---@param filePath CS.Barotrauma.ContentPath
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result<CS.System.Xml.Linq.XDocument>>
function CS.Barotrauma.LuaCs.StorageService.LoadPackageXmlAsync(filePath) end

---@param filePaths CS.Barotrauma.ContentPath[]
---@return CS.System.ValueTuple<CS.Barotrauma.ContentPath, CS.FluentResults.Result<CS.System.Xml.Linq.XDocument>>[]
function CS.Barotrauma.LuaCs.StorageService.LoadPackageXmlFiles(filePaths) end

---@async
---@param filePaths CS.Barotrauma.ContentPath[]
---@return CS.System.Threading.Tasks.Task<CS.System.ValueTuple<CS.Barotrauma.ContentPath, CS.FluentResults.Result<CS.System.Xml.Linq.XDocument>>[]>
function CS.Barotrauma.LuaCs.StorageService.LoadPackageXmlFilesAsync(filePaths) end

function CS.Barotrauma.LuaCs.StorageService.PurgeCache() end

---@param absolutePath string
function CS.Barotrauma.LuaCs.StorageService.PurgeFileFromCache(absolutePath) end

---@param ... string
function CS.Barotrauma.LuaCs.StorageService.PurgeFilesFromCache(...) end

---@param package CS.Barotrauma.ContentPackage
---@param localFilePath string
---@param bytes integer[]
---@return CS.FluentResults.Result
---@return integer[]
---@overload fun(package: CS.Barotrauma.ContentPackage, localFilePath: string, bytes: integer[]): CS.FluentResults.Result, integer[]
function CS.Barotrauma.LuaCs.StorageService.SaveLocalBinary(package, localFilePath, bytes) end

---@async
---@param package CS.Barotrauma.ContentPackage
---@param localFilePath string
---@param bytes integer[]
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result>
function CS.Barotrauma.LuaCs.StorageService.SaveLocalBinaryAsync(package, localFilePath, bytes) end

---@param package CS.Barotrauma.ContentPackage
---@param localFilePath string
---@param text string
---@return CS.FluentResults.Result
---@return string
---@overload fun(package: CS.Barotrauma.ContentPackage, localFilePath: string, text: string): CS.FluentResults.Result, string
function CS.Barotrauma.LuaCs.StorageService.SaveLocalText(package, localFilePath, text) end

---@async
---@param package CS.Barotrauma.ContentPackage
---@param localFilePath string
---@param text string
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result>
function CS.Barotrauma.LuaCs.StorageService.SaveLocalTextAsync(package, localFilePath, text) end

---@param package CS.Barotrauma.ContentPackage
---@param localFilePath string
---@param document CS.System.Xml.Linq.XDocument
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.StorageService.SaveLocalXml(package, localFilePath, document) end

---@async
---@param package CS.Barotrauma.ContentPackage
---@param localFilePath string
---@param document CS.System.Xml.Linq.XDocument
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result>
function CS.Barotrauma.LuaCs.StorageService.SaveLocalXmlAsync(package, localFilePath, document) end

---@param filePath string
---@return CS.FluentResults.Result<integer[]>
function CS.Barotrauma.LuaCs.StorageService.TryLoadBinary(filePath) end

---@async
---@param filePath string
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result<integer[]>>
function CS.Barotrauma.LuaCs.StorageService.TryLoadBinaryAsync(filePath) end

---@private
---@param filePath string
---@return CS.FluentResults.Result<string>
---@overload fun(filePath: string, encoding: CS.System.Text.Encoding): CS.FluentResults.Result<string>
function CS.Barotrauma.LuaCs.StorageService.TryLoadText(filePath) end

---@async
---@param filePath string
---@param encoding CS.System.Text.Encoding
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result<string>>
function CS.Barotrauma.LuaCs.StorageService.TryLoadTextAsync(filePath, encoding) end

---@private
---@param filePath string
---@return CS.FluentResults.Result<CS.System.Xml.Linq.XDocument>
---@overload fun(filePath: string, encoding: CS.System.Text.Encoding): CS.FluentResults.Result<CS.System.Xml.Linq.XDocument>
function CS.Barotrauma.LuaCs.StorageService.TryLoadXml(filePath) end

---@async
---@param filePath string
---@param encoding CS.System.Text.Encoding
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result<CS.System.Xml.Linq.XDocument>>
function CS.Barotrauma.LuaCs.StorageService.TryLoadXmlAsync(filePath, encoding) end

---@param filePath string
---@param bytes integer[]
---@return CS.FluentResults.Result
---@return integer[]
function CS.Barotrauma.LuaCs.StorageService.TrySaveBinary(filePath, bytes) end

---@async
---@param filePath string
---@param bytes integer[]
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result>
function CS.Barotrauma.LuaCs.StorageService.TrySaveBinaryAsync(filePath, bytes) end

---@param filePath string
---@param text string
---@param encoding CS.System.Text.Encoding
---@return CS.FluentResults.Result
---@return string
function CS.Barotrauma.LuaCs.StorageService.TrySaveText(filePath, text, encoding) end

---@async
---@param filePath string
---@param text string
---@param encoding CS.System.Text.Encoding
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result>
function CS.Barotrauma.LuaCs.StorageService.TrySaveTextAsync(filePath, text, encoding) end

---@param filePath string
---@param document CS.System.Xml.Linq.XDocument
---@param encoding CS.System.Text.Encoding
---@return CS.FluentResults.Result
---@return CS.System.Xml.Linq.XDocument
function CS.Barotrauma.LuaCs.StorageService.TrySaveXml(filePath, document, encoding) end

---@async
---@param filePath string
---@param document CS.System.Xml.Linq.XDocument
---@param encoding CS.System.Text.Encoding
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result>
function CS.Barotrauma.LuaCs.StorageService.TrySaveXmlAsync(filePath, document, encoding) end

---@private
---@generic T
---@param generic0 userdata
---@param package CS.Barotrauma.ContentPackage
---@param localFilePath string
---@param dataLoader fun(arg: string): CS.FluentResults.Result<T>
---@return CS.FluentResults.Result<T>
function CS.Barotrauma.LuaCs.StorageService.LoadLocalData(generic0, package, localFilePath, dataLoader) end

---@private
---@async
---@generic T
---@param generic0 userdata
---@param package CS.Barotrauma.ContentPackage
---@param localFilePath string
---@param dataLoader fun(arg: string): CS.System.Threading.Tasks.Task<CS.FluentResults.Result<T>>
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result<T>>
function CS.Barotrauma.LuaCs.StorageService.LoadLocalDataAsync(generic0, package, localFilePath, dataLoader) end

---@private
---@generic T
---@param generic0 userdata
---@param contentPath CS.Barotrauma.ContentPath
---@param dataLoader fun(arg: string): CS.FluentResults.Result<T>
---@return CS.FluentResults.Result<T>
function CS.Barotrauma.LuaCs.StorageService.LoadPackageData(generic0, contentPath, dataLoader) end

---@private
---@async
---@generic T
---@param generic0 userdata
---@param contentPath CS.Barotrauma.ContentPath
---@param dataLoader fun(arg: string): CS.System.Threading.Tasks.Task<CS.FluentResults.Result<T>>
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result<T>>
function CS.Barotrauma.LuaCs.StorageService.LoadPackageDataAsync(generic0, contentPath, dataLoader) end

---@private
---@generic T
---@param generic0 userdata
---@param filePaths CS.Barotrauma.ContentPath[]
---@param dataLoader fun(arg: string): CS.FluentResults.Result<T>
---@return CS.System.ValueTuple<CS.Barotrauma.ContentPath, CS.FluentResults.Result<T>>[]
function CS.Barotrauma.LuaCs.StorageService.LoadPackageDataFiles(generic0, filePaths, dataLoader) end

---@private
---@async
---@generic T
---@param generic0 userdata
---@param filePaths CS.Barotrauma.ContentPath[]
---@param dataLoader fun(arg: string): CS.System.Threading.Tasks.Task<CS.FluentResults.Result<T>>
---@return CS.System.Threading.Tasks.Task<CS.System.ValueTuple<CS.Barotrauma.ContentPath, CS.FluentResults.Result<T>>[]>
function CS.Barotrauma.LuaCs.StorageService.LoadPackageDataFilesAsync(generic0, filePaths, dataLoader) end

---@private
---@generic TReturn
---@generic TException
---@param generic0 userdata
---@param generic1 userdata
---@param exception TException
---@param package CS.Barotrauma.ContentPackage
---@return CS.FluentResults.Result<TReturn>
---@overload fun(generic0: userdata, exception: TException, package: CS.Barotrauma.ContentPackage): CS.FluentResults.Result
---@overload fun(generic0: userdata, exception: TException, filePath: string): CS.FluentResults.Result
function CS.Barotrauma.LuaCs.StorageService.ReturnException(generic0, generic1, exception, package) end

---@private
---@generic T
---@param generic0 userdata
---@param package CS.Barotrauma.ContentPackage
---@param localFilePath string
---@param data T
---@param dataSaver fun(arg1: string, arg2: T): CS.FluentResults.Result
---@return CS.FluentResults.Result
---@return T
function CS.Barotrauma.LuaCs.StorageService.SaveLocalData(generic0, package, localFilePath, data, dataSaver) end

---@private
---@async
---@generic T
---@param generic0 userdata
---@param package CS.Barotrauma.ContentPackage
---@param localFilePath string
---@param data T
---@param dataSaver fun(arg1: string, arg2: T): CS.System.Threading.Tasks.Task<CS.FluentResults.Result>
---@return CS.System.Threading.Tasks.Task<CS.FluentResults.Result>
function CS.Barotrauma.LuaCs.StorageService.SaveLocalDataAsync(generic0, package, localFilePath, data, dataSaver) end

---@class CS.Barotrauma.LuaCs.UIStylesCollection: CS.Barotrauma.HashlessFile
---@field IsDisposed boolean
---@field Path CS.Barotrauma.ContentPath
---@field private _colors table<string, CS.Barotrauma.GUIColor>
---@field private _cursors table<string, CS.Barotrauma.GUICursor>
---@field private _fakeFile CS.Barotrauma.UIStyleFile
---@field private _fonts table<string, CS.Barotrauma.GUIFont>
---@field private _isDisposed integer
---@field private _lock CS.Barotrauma.LuaCs.AsyncReaderWriterLock
---@field private _spriteSheets table<string, CS.Barotrauma.GUISpriteSheet>
---@field private _sprites table<string, CS.Barotrauma.GUISprite>
---@field private _storageService CS.Barotrauma.LuaCs.IStorageService
---@overload fun(path: CS.Barotrauma.ContentPath, storageService: CS.Barotrauma.LuaCs.IStorageService): CS.Barotrauma.LuaCs.UIStylesCollection
CS.Barotrauma.LuaCs.UIStylesCollection = {}

function CS.Barotrauma.LuaCs.UIStylesCollection.Dispose() end

---@param name string
---@return CS.FluentResults.Result<CS.Barotrauma.GUIColor>
function CS.Barotrauma.LuaCs.UIStylesCollection.GetColor(name) end

---@param name string
---@return CS.FluentResults.Result<CS.Barotrauma.GUICursor>
function CS.Barotrauma.LuaCs.UIStylesCollection.GetCursor(name) end

---@param name string
---@return CS.FluentResults.Result<CS.Barotrauma.GUIFont>
function CS.Barotrauma.LuaCs.UIStylesCollection.GetFont(name) end

---@param name string
---@return CS.FluentResults.Result<CS.Barotrauma.GUISprite>
function CS.Barotrauma.LuaCs.UIStylesCollection.GetSprite(name) end

---@param name string
---@return CS.FluentResults.Result<CS.Barotrauma.GUISpriteSheet>
function CS.Barotrauma.LuaCs.UIStylesCollection.GetSpriteSheet(name) end

function CS.Barotrauma.LuaCs.UIStylesCollection.LoadFile() end

function CS.Barotrauma.LuaCs.UIStylesCollection.Sort() end

function CS.Barotrauma.LuaCs.UIStylesCollection.UnloadFile() end

---@class CS.Barotrauma.LuaCs.UIStylesCollection.Factory
---@field IsDisposed boolean
---@overload fun(): CS.Barotrauma.LuaCs.UIStylesCollection.Factory
CS.Barotrauma.LuaCs.UIStylesCollection.Factory = {}

---@param info CS.Barotrauma.LuaCs.Data.IStylesResourceInfo
---@param storageService CS.Barotrauma.LuaCs.IStorageService
---@return fun(): CS.Barotrauma.LuaCs.IUIStylesCollection
function CS.Barotrauma.LuaCs.UIStylesCollection.Factory.CreateInstance(info, storageService) end

function CS.Barotrauma.LuaCs.UIStylesCollection.Factory.Dispose() end

---@class CS.Barotrauma.LuaCs.UIStylesService
---@field IsDisposed boolean
---@field private _isDisposed integer
---@field private _lock CS.Barotrauma.LuaCs.AsyncReaderWriterLock
---@field private _storageService CS.Barotrauma.LuaCs.IStorageService
---@field private _stylesCollectionFactory CS.Barotrauma.LuaCs.IUIStylesCollection.IFactory
---@field private _stylesCollections table<CS.System.ValueTuple<CS.Barotrauma.ContentPackage, string>, CS.Barotrauma.LuaCs.IUIStylesCollection[]>
---@overload fun(stylesCollectionFactory: CS.Barotrauma.LuaCs.IUIStylesCollection.IFactory, storageService: CS.Barotrauma.LuaCs.IStorageService): CS.Barotrauma.LuaCs.UIStylesService
CS.Barotrauma.LuaCs.UIStylesService = {}

function CS.Barotrauma.LuaCs.UIStylesService.Dispose() end

---@param package CS.Barotrauma.ContentPackage
---@param internalName string
---@param assetName string
---@return CS.FluentResults.Result<CS.Barotrauma.GUIColor>
function CS.Barotrauma.LuaCs.UIStylesService.GetColor(package, internalName, assetName) end

---@param package CS.Barotrauma.ContentPackage
---@param internalName string
---@param assetName string
---@return CS.FluentResults.Result<CS.Barotrauma.GUICursor>
function CS.Barotrauma.LuaCs.UIStylesService.GetCursor(package, internalName, assetName) end

---@param package CS.Barotrauma.ContentPackage
---@param internalName string
---@param assetName string
---@return CS.FluentResults.Result<CS.Barotrauma.GUIFont>
function CS.Barotrauma.LuaCs.UIStylesService.GetFont(package, internalName, assetName) end

---@param package CS.Barotrauma.ContentPackage
---@param internalName string
---@param assetName string
---@return CS.FluentResults.Result<CS.Barotrauma.GUISprite>
function CS.Barotrauma.LuaCs.UIStylesService.GetSprite(package, internalName, assetName) end

---@param package CS.Barotrauma.ContentPackage
---@param internalName string
---@param assetName string
---@return CS.FluentResults.Result<CS.Barotrauma.GUISpriteSheet>
function CS.Barotrauma.LuaCs.UIStylesService.GetSpriteSheet(package, internalName, assetName) end

---@param resources CS.Barotrauma.LuaCs.Data.IStylesResourceInfo[]
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.UIStylesService.LoadAssets(resources) end

---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.UIStylesService.Reset() end

---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.UIStylesService.UnloadAllPackages() end

---@param package CS.Barotrauma.ContentPackage
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.UIStylesService.UnloadPackage(package) end

---@param packages CS.Barotrauma.ContentPackage[]
---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.UIStylesService.UnloadPackages(packages) end

---@class CS.Barotrauma.LuaCs.UpdatePriorityService
---@field CharacterUpdateInterval integer
---@field IsDisposed boolean
---@field MapEntityUpdateInterval integer
---@field PoweredUpdateInterval integer
---@field private _harmony CS.HarmonyLib.Harmony
---@field private _characterUpdateInterval integer
---@field private _characterUpdateTick integer
---@field private _game CS.Barotrauma.LuaCs.LuaGame
---@field private _mapEntityUpdateInterval integer
---@field private _mapEntityUpdateTick integer
---@field private _poweredUpdateInterval integer
---@overload fun(game: CS.Barotrauma.LuaCs.LuaGame): CS.Barotrauma.LuaCs.UpdatePriorityService
CS.Barotrauma.LuaCs.UpdatePriorityService = {}

---@private
---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.LuaCs.UpdatePriorityService.CharacterUpdateAll(deltaTime, cam) end

---@private
---@param deltaTime number
---@param cam CS.Barotrauma.Camera
---@return boolean
function CS.Barotrauma.LuaCs.UpdatePriorityService.Character_UpdateAll_Pre(deltaTime, cam) end

function CS.Barotrauma.LuaCs.UpdatePriorityService.Dispose() end

---@private
---@param deltaTime number
---@param cam CS.Barotrauma.Camera
---@return boolean
function CS.Barotrauma.LuaCs.UpdatePriorityService.MapEntity_UpdateAll_Pre(deltaTime, cam) end

---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCs.UpdatePriorityService.Reset() end

function CS.Barotrauma.LuaCs.UpdatePriorityService.ResetIntervals() end
