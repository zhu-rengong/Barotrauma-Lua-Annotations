---@meta

--- Auto-generated from LuaCsForBarotraumaPluginClient
--- Namespace: Barotrauma.LuaCs.Data

---@class CS.Barotrauma.LuaCs.Data.AssemblyResourceInfo: CS.Barotrauma.LuaCs.Data.BaseResourceInfo
---@field FriendlyName string
---@field IsReferenceModeOnly boolean
---@field IsScript boolean
---@field UseInternalAccessName boolean
---@overload fun(): CS.Barotrauma.LuaCs.Data.AssemblyResourceInfo
---@overload fun(original: CS.Barotrauma.LuaCs.Data.AssemblyResourceInfo): CS.Barotrauma.LuaCs.Data.AssemblyResourceInfo
CS.Barotrauma.LuaCs.Data.AssemblyResourceInfo = {}

---@class CS.Barotrauma.LuaCs.Data.BaseResourceInfo
---@field FilePaths CS.Barotrauma.ContentPath[]
---@field IncompatiblePackages CS.Barotrauma.Identifier[]
---@field InternalName string
---@field LoadPriority integer
---@field Optional boolean
---@field OwnerPackage CS.Barotrauma.ContentPackage
---@field RequiredPackages CS.Barotrauma.Identifier[]
---@field SupportedPlatforms CS.Barotrauma.LuaCs.Data.Platform
---@field SupportedTargets CS.Barotrauma.LuaCs.Data.Target
---@overload fun(): CS.Barotrauma.LuaCs.Data.BaseResourceInfo
---@overload fun(original: CS.Barotrauma.LuaCs.Data.BaseResourceInfo): CS.Barotrauma.LuaCs.Data.BaseResourceInfo
CS.Barotrauma.LuaCs.Data.BaseResourceInfo = {}

---@class CS.Barotrauma.LuaCs.Data.ConfigInfo
---@field DataType string
---@field Description string
---@field DisplayCategory string
---@field DisplayName string
---@field EditableStates CS.Barotrauma.RunState
---@field Element CS.System.Xml.Linq.XElement
---@field ImageIconPath CS.Barotrauma.ContentPath
---@field InternalName string
---@field NetSync CS.Barotrauma.LuaCs.NetSync
---@field OwnerPackage CS.Barotrauma.ContentPackage
---@field ShowInMenus boolean
---@field Tooltip string
---@overload fun(): CS.Barotrauma.LuaCs.Data.ConfigInfo
---@overload fun(original: CS.Barotrauma.LuaCs.Data.ConfigInfo): CS.Barotrauma.LuaCs.Data.ConfigInfo
CS.Barotrauma.LuaCs.Data.ConfigInfo = {}

---@class CS.Barotrauma.LuaCs.Data.ConfigProfileInfo
---@field InternalName string
---@field OwnerPackage CS.Barotrauma.ContentPackage
---@field ProfileValues fun(): CS.System.ValueTuple<string, CS.System.Xml.Linq.XElement>
---@overload fun(): CS.Barotrauma.LuaCs.Data.ConfigProfileInfo
---@overload fun(original: CS.Barotrauma.LuaCs.Data.ConfigProfileInfo): CS.Barotrauma.LuaCs.Data.ConfigProfileInfo
CS.Barotrauma.LuaCs.Data.ConfigProfileInfo = {}

---@class CS.Barotrauma.LuaCs.Data.ConfigResourceInfo: CS.Barotrauma.LuaCs.Data.BaseResourceInfo
---@overload fun(): CS.Barotrauma.LuaCs.Data.ConfigResourceInfo
---@overload fun(original: CS.Barotrauma.LuaCs.Data.ConfigResourceInfo): CS.Barotrauma.LuaCs.Data.ConfigResourceInfo
CS.Barotrauma.LuaCs.Data.ConfigResourceInfo = {}

---@class CS.Barotrauma.LuaCs.Data.ConfigServiceConfig
---@field FileNamePattern string
---@field IsDisposed boolean
---@field LocalConfigPathPartial string
---@overload fun(): CS.Barotrauma.LuaCs.Data.ConfigServiceConfig
---@overload fun(original: CS.Barotrauma.LuaCs.Data.ConfigServiceConfig): CS.Barotrauma.LuaCs.Data.ConfigServiceConfig
CS.Barotrauma.LuaCs.Data.ConfigServiceConfig = {}

function CS.Barotrauma.LuaCs.Data.ConfigServiceConfig.Dispose() end

---@class CS.Barotrauma.LuaCs.Data.IAssembliesResourcesInfo
---@field Assemblies CS.Barotrauma.LuaCs.Data.IAssemblyResourceInfo[]
CS.Barotrauma.LuaCs.Data.IAssembliesResourcesInfo = {}

---@class CS.Barotrauma.LuaCs.Data.IAssemblyResourceInfo: CS.Barotrauma.LuaCs.Data.IBaseResourceInfo
---@field FriendlyName string
---@field IsReferenceModeOnly boolean
---@field IsScript boolean
---@field UseInternalAccessName boolean
CS.Barotrauma.LuaCs.Data.IAssemblyResourceInfo = {}

---@class CS.Barotrauma.LuaCs.Data.IBaseResourceInfo: CS.Barotrauma.LuaCs.Data.IResourceInfo
CS.Barotrauma.LuaCs.Data.IBaseResourceInfo = {}

---@class CS.Barotrauma.LuaCs.Data.IConfigDisplayInfo
---@field Description string
---@field DisplayCategory string
---@field DisplayName string
---@field ImageIconPath CS.Barotrauma.ContentPath
---@field ShowInMenus boolean
---@field Tooltip string
CS.Barotrauma.LuaCs.Data.IConfigDisplayInfo = {}

---@class CS.Barotrauma.LuaCs.Data.IConfigInfo: CS.Barotrauma.LuaCs.Data.IConfigDisplayInfo
---@field DataType string
---@field EditableStates CS.Barotrauma.RunState
---@field Element CS.System.Xml.Linq.XElement
---@field NetSync CS.Barotrauma.LuaCs.NetSync
CS.Barotrauma.LuaCs.Data.IConfigInfo = {}

---@class CS.Barotrauma.LuaCs.Data.IConfigProfileInfo: CS.Barotrauma.LuaCs.Data.IDataInfo
---@field ProfileValues fun(): CS.System.ValueTuple<string, CS.System.Xml.Linq.XElement>
CS.Barotrauma.LuaCs.Data.IConfigProfileInfo = {}

---@class CS.Barotrauma.LuaCs.Data.IConfigResourceInfo: CS.Barotrauma.LuaCs.Data.IBaseResourceInfo
CS.Barotrauma.LuaCs.Data.IConfigResourceInfo = {}

---@class CS.Barotrauma.LuaCs.Data.IConfigServiceConfig: CS.Barotrauma.LuaCs.IService
---@field FileNamePattern string
---@field LocalConfigPathPartial string
CS.Barotrauma.LuaCs.Data.IConfigServiceConfig = {}

---@class CS.Barotrauma.LuaCs.Data.IConfigsResourcesInfo
---@field Configs CS.Barotrauma.LuaCs.Data.IConfigResourceInfo[]
CS.Barotrauma.LuaCs.Data.IConfigsResourcesInfo = {}

---@class CS.Barotrauma.LuaCs.Data.IDataInfo: CS.System.Collections.Generic.IEqualityComparer<CS.Barotrauma.LuaCs.Data.IDataInfo>
---@field InternalName string
---@field OwnerPackage CS.Barotrauma.ContentPackage
CS.Barotrauma.LuaCs.Data.IDataInfo = {}

---@private
---@param other CS.Barotrauma.LuaCs.Data.IDataInfo
---@return boolean
---@overload fun(x: CS.Barotrauma.LuaCs.Data.IDataInfo, y: CS.Barotrauma.LuaCs.Data.IDataInfo): boolean
function CS.Barotrauma.LuaCs.Data.IDataInfo.Equals(other) end

---@private
---@param obj CS.Barotrauma.LuaCs.Data.IDataInfo
---@return integer
function CS.Barotrauma.LuaCs.Data.IDataInfo.GetHashCode(obj) end

---@class CS.Barotrauma.LuaCs.Data.IDependencyInfo
---@field IncompatiblePackages CS.Barotrauma.Identifier[]
---@field RequiredPackages CS.Barotrauma.Identifier[]
CS.Barotrauma.LuaCs.Data.IDependencyInfo = {}

---@class CS.Barotrauma.LuaCs.Data.IDisplayable
CS.Barotrauma.LuaCs.Data.IDisplayable = {}

---@param layoutGroup CS.Barotrauma.GUILayoutGroup
---@param relativeSize CS.Microsoft.Xna.Framework.Vector2
---@param onSerializedValue fun(obj: string)
function CS.Barotrauma.LuaCs.Data.IDisplayable.AddDisplayComponent(layoutGroup, relativeSize, onSerializedValue) end

---@class CS.Barotrauma.LuaCs.Data.ILuaScriptResourceInfo: CS.Barotrauma.LuaCs.Data.IBaseResourceInfo
---@field IsAutorun boolean
---@field RunUnrestricted boolean
CS.Barotrauma.LuaCs.Data.ILuaScriptResourceInfo = {}

---@class CS.Barotrauma.LuaCs.Data.ILuaScriptServicesConfig: CS.Barotrauma.LuaCs.IService
---@field SafeLuaIOEnabled boolean
---@field UseCaching boolean
CS.Barotrauma.LuaCs.Data.ILuaScriptServicesConfig = {}

---@class CS.Barotrauma.LuaCs.Data.ILuaScriptsResourcesInfo
---@field LuaScripts CS.Barotrauma.LuaCs.Data.ILuaScriptResourceInfo[]
CS.Barotrauma.LuaCs.Data.ILuaScriptsResourcesInfo = {}

---@class CS.Barotrauma.LuaCs.Data.IModConfigInfo: CS.Barotrauma.LuaCs.Data.IAssembliesResourcesInfo
---@field Package CS.Barotrauma.ContentPackage
---@field Styles CS.Barotrauma.LuaCs.Data.IStylesResourceInfo[]
CS.Barotrauma.LuaCs.Data.IModConfigInfo = {}

---@class CS.Barotrauma.LuaCs.Data.IPackageManagementServiceConfig: CS.Barotrauma.LuaCs.IService
---@field IsCsEnabled boolean
CS.Barotrauma.LuaCs.Data.IPackageManagementServiceConfig = {}

---@class CS.Barotrauma.LuaCs.Data.IPlatformInfo
---@field SupportedPlatforms CS.Barotrauma.LuaCs.Data.Platform
---@field SupportedTargets CS.Barotrauma.LuaCs.Data.Target
CS.Barotrauma.LuaCs.Data.IPlatformInfo = {}

---@class CS.Barotrauma.LuaCs.Data.IResourceInfo: CS.Barotrauma.LuaCs.Data.IPlatformInfo
---@field FilePaths CS.Barotrauma.ContentPath[]
---@field LoadPriority integer
---@field Optional boolean
CS.Barotrauma.LuaCs.Data.IResourceInfo = {}

---@class CS.Barotrauma.LuaCs.Data.IRunConfig
---@field AutoGenerated boolean
---@field Client string
---@field Server string
---@field UseInternalAssemblyName boolean
---@field UseNonPublicizedAssemblies boolean
CS.Barotrauma.LuaCs.Data.IRunConfig = {}

---@return boolean
function CS.Barotrauma.LuaCs.Data.IRunConfig.IsForced() end

---@return boolean
function CS.Barotrauma.LuaCs.Data.IRunConfig.IsForcedOrStandard() end

---@return boolean
function CS.Barotrauma.LuaCs.Data.IRunConfig.IsStandard() end

---@class CS.Barotrauma.LuaCs.Data.ISettingBase<T>: CS.Barotrauma.LuaCs.Data.IDisplayable
---@field DefaultValue T
---@field Value T
CS.Barotrauma.LuaCs.Data.ISettingBase = {}

---@class CS.Barotrauma.LuaCs.Data.ISettingBase.IFactory<T>
CS.Barotrauma.LuaCs.Data.ISettingBase.IFactory = {}

---@class CS.Barotrauma.LuaCs.Data.ISettingControl: CS.Barotrauma.LuaCs.Data.ISettingBase
---@field Value CS.Barotrauma.KeyOrMouse
CS.Barotrauma.LuaCs.Data.ISettingControl = {}

---@return boolean
function CS.Barotrauma.LuaCs.Data.ISettingControl.IsDown() end

---@return boolean
function CS.Barotrauma.LuaCs.Data.ISettingControl.IsHit() end

---@param value CS.Barotrauma.KeyOrMouse
---@return boolean
function CS.Barotrauma.LuaCs.Data.ISettingControl.TrySetValue(value) end

---@class CS.Barotrauma.LuaCs.Data.ISettingList<T>: CS.Barotrauma.LuaCs.Data.ISettingBase<T>
---@field Options fun(): T
---@field StringOptions fun(): string
CS.Barotrauma.LuaCs.Data.ISettingList = {}

---@class CS.Barotrauma.LuaCs.Data.ISettingRangeBase<T>: CS.Barotrauma.LuaCs.Data.ISettingBase<T>
---@field IncrementalSteps integer
---@field MaxValue T
---@field MinValue T
CS.Barotrauma.LuaCs.Data.ISettingRangeBase = {}

---@class CS.Barotrauma.LuaCs.Data.ISettingsRegistrationProvider: CS.Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.Data.ISettingsRegistrationProvider = {}

---@param configService CS.Barotrauma.LuaCs.IConfigService
---@param valueChangePredicate fun(arg: CS.Barotrauma.OneOf<string, CS.System.Xml.Linq.XElement, any>): boolean
function CS.Barotrauma.LuaCs.Data.ISettingsRegistrationProvider.RegisterTypeProviders(configService, valueChangePredicate) end

---@class CS.Barotrauma.LuaCs.Data.IStorageServiceConfig: CS.Barotrauma.LuaCs.IService
---@field DlcModsDirectory string
---@field GameSettingsConfigPath string
---@field LocalDataPathRegex string
---@field LocalDataSavePath string
---@field LocalModsDirectory string
---@field LocalPackageDataPath string
---@field TempDownloadsDirectory string
---@field WorkshopModsDirectory string
CS.Barotrauma.LuaCs.Data.IStorageServiceConfig = {}

---@class CS.Barotrauma.LuaCs.Data.IStylesResourceInfo: CS.Barotrauma.LuaCs.Data.IBaseResourceInfo
CS.Barotrauma.LuaCs.Data.IStylesResourceInfo = {}

---@class CS.Barotrauma.LuaCs.Data.LuaScriptServicesConfig
---@field IsDisposed boolean
---@field SafeLuaIOEnabled boolean
---@field UseCaching boolean
---@overload fun(): CS.Barotrauma.LuaCs.Data.LuaScriptServicesConfig
---@overload fun(original: CS.Barotrauma.LuaCs.Data.LuaScriptServicesConfig): CS.Barotrauma.LuaCs.Data.LuaScriptServicesConfig
CS.Barotrauma.LuaCs.Data.LuaScriptServicesConfig = {}

function CS.Barotrauma.LuaCs.Data.LuaScriptServicesConfig.Dispose() end

---@class CS.Barotrauma.LuaCs.Data.LuaScriptsResourceInfo: CS.Barotrauma.LuaCs.Data.BaseResourceInfo
---@field IsAutorun boolean
---@field RunUnrestricted boolean
---@overload fun(): CS.Barotrauma.LuaCs.Data.LuaScriptsResourceInfo
---@overload fun(original: CS.Barotrauma.LuaCs.Data.LuaScriptsResourceInfo): CS.Barotrauma.LuaCs.Data.LuaScriptsResourceInfo
CS.Barotrauma.LuaCs.Data.LuaScriptsResourceInfo = {}

---@class CS.Barotrauma.LuaCs.Data.ModConfigInfo
---@field Assemblies CS.Barotrauma.LuaCs.Data.IAssemblyResourceInfo[]
---@field Configs CS.Barotrauma.LuaCs.Data.IConfigResourceInfo[]
---@field LuaScripts CS.Barotrauma.LuaCs.Data.ILuaScriptResourceInfo[]
---@field Package CS.Barotrauma.ContentPackage
---@field Styles CS.Barotrauma.LuaCs.Data.IStylesResourceInfo[]
---@overload fun(): CS.Barotrauma.LuaCs.Data.ModConfigInfo
---@overload fun(original: CS.Barotrauma.LuaCs.Data.ModConfigInfo): CS.Barotrauma.LuaCs.Data.ModConfigInfo
CS.Barotrauma.LuaCs.Data.ModConfigInfo = {}

---@class CS.Barotrauma.LuaCs.Data.PackageManagementServiceConfig
---@field IsCsEnabled boolean
---@field IsDisposed boolean
---@overload fun(): CS.Barotrauma.LuaCs.Data.PackageManagementServiceConfig
CS.Barotrauma.LuaCs.Data.PackageManagementServiceConfig = {}

function CS.Barotrauma.LuaCs.Data.PackageManagementServiceConfig.Dispose() end

---@enum CS.Barotrauma.LuaCs.Data.Platform
CS.Barotrauma.LuaCs.Data.Platform = {
    Linux = 1,
    OSX = 2,
    Windows = 4,
    Any = 7,
}

---@class CS.Barotrauma.LuaCs.Data.ResourceParserInfo
---@field Element CS.System.Xml.Linq.XElement
---@field Incompatible CS.Barotrauma.Identifier[]
---@field Owner CS.Barotrauma.ContentPackage
---@field Required CS.Barotrauma.Identifier[]
---@overload fun(original: CS.Barotrauma.LuaCs.Data.ResourceParserInfo): CS.Barotrauma.LuaCs.Data.ResourceParserInfo
---@overload fun(Owner: CS.Barotrauma.ContentPackage, Element: CS.System.Xml.Linq.XElement, Required: CS.Barotrauma.Identifier[], Incompatible: CS.Barotrauma.Identifier[]): CS.Barotrauma.LuaCs.Data.ResourceParserInfo
CS.Barotrauma.LuaCs.Data.ResourceParserInfo = {}

---@class CS.Barotrauma.LuaCs.Data.SettingBase
---@field protected ConfigInfo CS.Barotrauma.LuaCs.Data.IConfigInfo
---@field InternalName string
---@field IsDisposed boolean
---@field OwnerPackage CS.Barotrauma.ContentPackage
---@field private _isDisposed integer
---@field OnValueChanged CS.EventFacade<fun(obj: CS.Barotrauma.LuaCs.Data.ISettingBase)>
CS.Barotrauma.LuaCs.Data.SettingBase = {}

---@param layoutGroup CS.Barotrauma.GUILayoutGroup
---@param relativeSize CS.Microsoft.Xna.Framework.Vector2
---@param onSerializedValue fun(obj: string)
function CS.Barotrauma.LuaCs.Data.SettingBase.AddDisplayComponent(layoutGroup, relativeSize, onSerializedValue) end

function CS.Barotrauma.LuaCs.Data.SettingBase.Dispose() end

---@param other CS.Barotrauma.LuaCs.Data.ISettingBase
---@return boolean
function CS.Barotrauma.LuaCs.Data.SettingBase.Equals(other) end

---@return CS.Barotrauma.LuaCs.Data.IConfigInfo
function CS.Barotrauma.LuaCs.Data.SettingBase.GetConfigInfo() end

---@return string
function CS.Barotrauma.LuaCs.Data.SettingBase.GetDefaultStringValue() end

---@return CS.Barotrauma.LuaCs.Data.IConfigDisplayInfo
function CS.Barotrauma.LuaCs.Data.SettingBase.GetDisplayInfo() end

---@return CS.OneOf.OneOf<string, CS.System.Xml.Linq.XElement>
function CS.Barotrauma.LuaCs.Data.SettingBase.GetSerializableValue() end

---@return string
function CS.Barotrauma.LuaCs.Data.SettingBase.GetStringValue() end

---@return CS.System.Type
function CS.Barotrauma.LuaCs.Data.SettingBase.GetValueType() end

---@protected
function CS.Barotrauma.LuaCs.Data.SettingBase.OnDispose() end

---@param value CS.OneOf.OneOf<string, CS.System.Xml.Linq.XElement>
---@return boolean
function CS.Barotrauma.LuaCs.Data.SettingBase.TrySetSerializedValue(value) end

---@class CS.Barotrauma.LuaCs.Data.SettingControl: CS.Barotrauma.LuaCs.Data.SettingBase
---@field Value CS.Barotrauma.KeyOrMouse
---@field private _valueChangePredicate fun(arg: CS.Barotrauma.OneOf<string, CS.System.Xml.Linq.XElement, any>): boolean
---@field private InputListener CS.Barotrauma.GUICustomComponent
---@field OnValueChanged CS.EventFacade<fun(obj: CS.Barotrauma.LuaCs.Data.ISettingBase)>
---@overload fun(configInfo: CS.Barotrauma.LuaCs.Data.IConfigInfo, valueChangePredicate: (fun(arg: CS.Barotrauma.OneOf<string, CS.System.Xml.Linq.XElement, any>): boolean)): CS.Barotrauma.LuaCs.Data.SettingControl
CS.Barotrauma.LuaCs.Data.SettingControl = {}

---@param layoutGroup CS.Barotrauma.GUILayoutGroup
---@param relativeSize CS.Microsoft.Xna.Framework.Vector2
---@param onSerializedValue fun(obj: string)
function CS.Barotrauma.LuaCs.Data.SettingControl.AddDisplayComponent(layoutGroup, relativeSize, onSerializedValue) end

---@return string
function CS.Barotrauma.LuaCs.Data.SettingControl.GetDefaultStringValue() end

---@return CS.OneOf.OneOf<string, CS.System.Xml.Linq.XElement>
function CS.Barotrauma.LuaCs.Data.SettingControl.GetSerializableValue() end

---@return string
function CS.Barotrauma.LuaCs.Data.SettingControl.GetStringValue() end

---@return CS.System.Type
function CS.Barotrauma.LuaCs.Data.SettingControl.GetValueType() end

---@return boolean
function CS.Barotrauma.LuaCs.Data.SettingControl.IsDown() end

---@return boolean
function CS.Barotrauma.LuaCs.Data.SettingControl.IsHit() end

---@protected
function CS.Barotrauma.LuaCs.Data.SettingControl.OnDispose() end

---@param value CS.OneOf.OneOf<string, CS.System.Xml.Linq.XElement>
---@return boolean
function CS.Barotrauma.LuaCs.Data.SettingControl.TrySetSerializedValue(value) end

---@param value CS.Barotrauma.KeyOrMouse
---@return boolean
function CS.Barotrauma.LuaCs.Data.SettingControl.TrySetValue(value) end

---@class CS.Barotrauma.LuaCs.Data.SettingControl.Factory
---@overload fun(): CS.Barotrauma.LuaCs.Data.SettingControl.Factory
CS.Barotrauma.LuaCs.Data.SettingControl.Factory = {}

---@param configInfo CS.Barotrauma.LuaCs.Data.IConfigInfo
---@param valueChangePredicate fun(arg: CS.Barotrauma.OneOf<string, CS.System.Xml.Linq.XElement, any>): boolean
---@return CS.Barotrauma.LuaCs.Data.ISettingBase
function CS.Barotrauma.LuaCs.Data.SettingControl.Factory.CreateInstance(configInfo, valueChangePredicate) end

---@class CS.Barotrauma.LuaCs.Data.SettingEntry<T>: CS.Barotrauma.LuaCs.Data.SettingBase
---@field DefaultValue T
---@field InstanceId CS.System.Guid
---@field SyncType CS.Barotrauma.LuaCs.NetSync
---@field Value T
---@field WritePermissions CS.Barotrauma.Networking.ClientPermissions
---@field protected NetworkingService CS.Barotrauma.LuaCs.IEntityNetworkingService
---@field protected ValueChangePredicate fun(arg: CS.Barotrauma.OneOf<string, CS.System.Xml.Linq.XElement, any>): boolean
---@field OnValueChanged CS.EventFacade<fun(obj: CS.Barotrauma.LuaCs.Data.ISettingBase)>
---@overload fun(configInfo: CS.Barotrauma.LuaCs.Data.IConfigInfo, valueChangePredicate: (fun(arg: CS.Barotrauma.OneOf<string, CS.System.Xml.Linq.XElement, any>): boolean)): CS.Barotrauma.LuaCs.Data.SettingEntry<T>
CS.Barotrauma.LuaCs.Data.SettingEntry = {}

---@class CS.Barotrauma.LuaCs.Data.SettingEntry.Factory<T>
---@overload fun(): CS.Barotrauma.LuaCs.Data.SettingEntry.Factory<T>
CS.Barotrauma.LuaCs.Data.SettingEntry.Factory = {}

---@class CS.Barotrauma.LuaCs.Data.SettingList<T>: CS.Barotrauma.LuaCs.Data.SettingEntry<T>
---@field Options fun(): T
---@field StringOptions fun(): string
---@field private _valuesList T[]
---@overload fun(configInfo: CS.Barotrauma.LuaCs.Data.IConfigInfo, valueChangePredicate: (fun(arg: CS.Barotrauma.OneOf<string, CS.System.Xml.Linq.XElement, any>): boolean)): CS.Barotrauma.LuaCs.Data.SettingList<T>
CS.Barotrauma.LuaCs.Data.SettingList = {}

---@class CS.Barotrauma.LuaCs.Data.SettingList.LFactory<T>
---@overload fun(): CS.Barotrauma.LuaCs.Data.SettingList.LFactory<T>
CS.Barotrauma.LuaCs.Data.SettingList.LFactory = {}

---@class CS.Barotrauma.LuaCs.Data.SettingRangeBase<T>: CS.Barotrauma.LuaCs.Data.SettingEntry<T>
---@field IncrementalSteps integer
---@field MaxValue T
---@field MinValue T
CS.Barotrauma.LuaCs.Data.SettingRangeBase = {}

---@class CS.Barotrauma.LuaCs.Data.SettingRangeFloat: CS.Barotrauma.LuaCs.Data.SettingRangeBase<number>
---@overload fun(configInfo: CS.Barotrauma.LuaCs.Data.IConfigInfo, valueChangePredicate: (fun(arg: CS.Barotrauma.OneOf<string, CS.System.Xml.Linq.XElement, any>): boolean)): CS.Barotrauma.LuaCs.Data.SettingRangeFloat
CS.Barotrauma.LuaCs.Data.SettingRangeFloat = {}

---@param layoutGroup CS.Barotrauma.GUILayoutGroup
---@param relativeSize CS.Microsoft.Xna.Framework.Vector2
---@param onSerializedValue fun(obj: string)
function CS.Barotrauma.LuaCs.Data.SettingRangeFloat.AddDisplayComponent(layoutGroup, relativeSize, onSerializedValue) end

---@param value number
---@return boolean
function CS.Barotrauma.LuaCs.Data.SettingRangeFloat.TrySetValue(value) end

---@class CS.Barotrauma.LuaCs.Data.SettingRangeFloat.RangeFactory
---@overload fun(): CS.Barotrauma.LuaCs.Data.SettingRangeFloat.RangeFactory
CS.Barotrauma.LuaCs.Data.SettingRangeFloat.RangeFactory = {}

---@param configInfo CS.Barotrauma.LuaCs.Data.IConfigInfo
---@param valueChangePredicate fun(arg: CS.Barotrauma.OneOf<string, CS.System.Xml.Linq.XElement, any>): boolean
---@return CS.Barotrauma.LuaCs.Data.SettingRangeFloat
function CS.Barotrauma.LuaCs.Data.SettingRangeFloat.RangeFactory.CreateInstance(configInfo, valueChangePredicate) end

---@class CS.Barotrauma.LuaCs.Data.SettingRangeInt: CS.Barotrauma.LuaCs.Data.SettingRangeBase<integer>
---@overload fun(configInfo: CS.Barotrauma.LuaCs.Data.IConfigInfo, valueChangePredicate: (fun(arg: CS.Barotrauma.OneOf<string, CS.System.Xml.Linq.XElement, any>): boolean)): CS.Barotrauma.LuaCs.Data.SettingRangeInt
CS.Barotrauma.LuaCs.Data.SettingRangeInt = {}

---@param layoutGroup CS.Barotrauma.GUILayoutGroup
---@param relativeSize CS.Microsoft.Xna.Framework.Vector2
---@param onSerializedValue fun(obj: string)
function CS.Barotrauma.LuaCs.Data.SettingRangeInt.AddDisplayComponent(layoutGroup, relativeSize, onSerializedValue) end

---@param value integer
---@return boolean
function CS.Barotrauma.LuaCs.Data.SettingRangeInt.TrySetValue(value) end

---@class CS.Barotrauma.LuaCs.Data.SettingRangeInt.RangeFactory
---@overload fun(): CS.Barotrauma.LuaCs.Data.SettingRangeInt.RangeFactory
CS.Barotrauma.LuaCs.Data.SettingRangeInt.RangeFactory = {}

---@param configInfo CS.Barotrauma.LuaCs.Data.IConfigInfo
---@param valueChangePredicate fun(arg: CS.Barotrauma.OneOf<string, CS.System.Xml.Linq.XElement, any>): boolean
---@return CS.Barotrauma.LuaCs.Data.SettingRangeInt
function CS.Barotrauma.LuaCs.Data.SettingRangeInt.RangeFactory.CreateInstance(configInfo, valueChangePredicate) end

---@class CS.Barotrauma.LuaCs.Data.SettingsEntryRegistrar
---@field IsDisposed boolean
---@field private _infoProvider CS.Barotrauma.LuaCs.ILuaCsInfoProvider
---@field private _isDisposed integer
---@overload fun(infoProvider: CS.Barotrauma.LuaCs.ILuaCsInfoProvider): CS.Barotrauma.LuaCs.Data.SettingsEntryRegistrar
CS.Barotrauma.LuaCs.Data.SettingsEntryRegistrar = {}

function CS.Barotrauma.LuaCs.Data.SettingsEntryRegistrar.Dispose() end

---@private
---@param info CS.Barotrauma.LuaCs.Data.IConfigInfo
---@param newValue CS.Barotrauma.OneOf<string, CS.System.Xml.Linq.XElement, any>
---@param valueChangePredicate fun(arg: CS.Barotrauma.OneOf<string, CS.System.Xml.Linq.XElement, any>): boolean
---@return boolean
function CS.Barotrauma.LuaCs.Data.SettingsEntryRegistrar.IsValueChangeAllowed(info, newValue, valueChangePredicate) end

---@param configService CS.Barotrauma.LuaCs.IConfigService
---@param valueChangePredicate fun(arg: CS.Barotrauma.OneOf<string, CS.System.Xml.Linq.XElement, any>): boolean
function CS.Barotrauma.LuaCs.Data.SettingsEntryRegistrar.RegisterTypeProviders(configService, valueChangePredicate) end

---@private
---@generic T
---@param generic0 userdata
---@param configService CS.Barotrauma.LuaCs.IConfigService
---@param typeName string
---@param valueChangePredicate fun(arg: CS.Barotrauma.OneOf<string, CS.System.Xml.Linq.XElement, any>): boolean
function CS.Barotrauma.LuaCs.Data.SettingsEntryRegistrar.RegisterSettingEntry(generic0, configService, typeName, valueChangePredicate) end

---@private
---@generic T
---@param generic0 userdata
---@param configService CS.Barotrauma.LuaCs.IConfigService
---@param typeName string
---@param valueChangePredicate fun(arg: CS.Barotrauma.OneOf<string, CS.System.Xml.Linq.XElement, any>): boolean
function CS.Barotrauma.LuaCs.Data.SettingsEntryRegistrar.RegisterSettingList(generic0, configService, typeName, valueChangePredicate) end

---@class CS.Barotrauma.LuaCs.Data.StorageServiceConfig
---@field DlcModsDirectory string
---@field GameSettingsConfigPath string
---@field IsDisposed boolean
---@field LocalDataPathRegex string
---@field LocalDataSavePath string
---@field LocalModsDirectory string
---@field LocalPackageDataPath string
---@field RunLocation string
---@field TempDownloadsDirectory string
---@field WorkshopModsDirectory string
---@field private ExecutionLocation string
---@overload fun(): CS.Barotrauma.LuaCs.Data.StorageServiceConfig
---@overload fun(original: CS.Barotrauma.LuaCs.Data.StorageServiceConfig): CS.Barotrauma.LuaCs.Data.StorageServiceConfig
CS.Barotrauma.LuaCs.Data.StorageServiceConfig = {}

function CS.Barotrauma.LuaCs.Data.StorageServiceConfig.Dispose() end

---@class CS.Barotrauma.LuaCs.Data.StylesResourceInfo: CS.Barotrauma.LuaCs.Data.BaseResourceInfo
---@overload fun(): CS.Barotrauma.LuaCs.Data.StylesResourceInfo
---@overload fun(original: CS.Barotrauma.LuaCs.Data.StylesResourceInfo): CS.Barotrauma.LuaCs.Data.StylesResourceInfo
CS.Barotrauma.LuaCs.Data.StylesResourceInfo = {}

---@enum CS.Barotrauma.LuaCs.Data.Target
CS.Barotrauma.LuaCs.Data.Target = {
    Client = 1,
    Server = 2,
    Any = 3,
}
