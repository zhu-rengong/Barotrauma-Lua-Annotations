---@meta
--- Auto-generated from LuaCsForBarotraumaPluginClient
--- Namespace: Barotrauma.LuaCs.Data

---@class Barotrauma.LuaCs.Data.IConfigInfo: Barotrauma.LuaCs.Data.IConfigDisplayInfo, Barotrauma.LuaCs.Data.IDataInfo
---@field DataType System.String
---@field Element System.Xml.Linq.XElement
---@field EditableStates Barotrauma.RunState
---@field NetSync Barotrauma.LuaCs.NetSync
CS.Barotrauma.LuaCs.Data.IConfigInfo = {}

---@class Barotrauma.LuaCs.Data.IConfigDisplayInfo
---@field DisplayName System.String
---@field Description System.String
---@field DisplayCategory System.String
---@field ShowInMenus System.Boolean
---@field Tooltip System.String
---@field ImageIconPath Barotrauma.ContentPath
CS.Barotrauma.LuaCs.Data.IConfigDisplayInfo = {}

---@class Barotrauma.LuaCs.Data.IDisplayable
CS.Barotrauma.LuaCs.Data.IDisplayable = {}

---@param layoutGroup Barotrauma.GUILayoutGroup
---@param relativeSize Microsoft.Xna.Framework.Vector2
---@param onSerializedValue fun(obj: System.String)
function CS.Barotrauma.LuaCs.Data.IDisplayable.AddDisplayComponent(layoutGroup, relativeSize, onSerializedValue) end

---@class Barotrauma.LuaCs.Data.ISettingBase: Barotrauma.LuaCs.Data.IDisplayable, Barotrauma.LuaCs.Data.IDataInfo
---@field IsDisposed System.Boolean
CS.Barotrauma.LuaCs.Data.ISettingBase = {}

---@nodiscard
---@return Barotrauma.LuaCs.Data.IConfigInfo
function CS.Barotrauma.LuaCs.Data.ISettingBase.GetConfigInfo() end

---@nodiscard
---@return Barotrauma.LuaCs.Data.IConfigDisplayInfo
function CS.Barotrauma.LuaCs.Data.ISettingBase.GetDisplayInfo() end

---@nodiscard
---@return System.Type
function CS.Barotrauma.LuaCs.Data.ISettingBase.GetValueType() end

---@nodiscard
---@return System.String
function CS.Barotrauma.LuaCs.Data.ISettingBase.GetStringValue() end

---@nodiscard
---@return System.String
function CS.Barotrauma.LuaCs.Data.ISettingBase.GetDefaultStringValue() end

---@nodiscard
---@param value OneOf.OneOf<System.String, System.Xml.Linq.XElement>
---@return System.Boolean
function CS.Barotrauma.LuaCs.Data.ISettingBase.TrySetSerializedValue(value) end

---@nodiscard
---@return OneOf.OneOf<System.String, System.Xml.Linq.XElement>
function CS.Barotrauma.LuaCs.Data.ISettingBase.GetSerializableValue() end

---@class Barotrauma.LuaCs.Data.ISettingControl: Barotrauma.LuaCs.Data.ISettingBase, Barotrauma.LuaCs.Data.IDisplayable, Barotrauma.LuaCs.Data.IDataInfo
---@field Value Barotrauma.KeyOrMouse
CS.Barotrauma.LuaCs.Data.ISettingControl = {}

---@nodiscard
---@param value Barotrauma.KeyOrMouse
---@return System.Boolean
function CS.Barotrauma.LuaCs.Data.ISettingControl.TrySetValue(value) end

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.LuaCs.Data.ISettingControl.IsDown() end

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.LuaCs.Data.ISettingControl.IsHit() end

---@class Barotrauma.LuaCs.Data.SettingControl: Barotrauma.LuaCs.Data.SettingBase, Barotrauma.LuaCs.Data.ISettingBase, Barotrauma.LuaCs.Data.IDisplayable, Barotrauma.LuaCs.Data.IDataInfo, Barotrauma.LuaCs.Data.ISettingControl
---@field Value Barotrauma.KeyOrMouse
---@field private _valueChangePredicate fun(arg: Barotrauma.OneOf<System.String, System.Xml.Linq.XElement, System.Object>): System.Boolean
---@field private InputListener Barotrauma.GUICustomComponent
---@overload fun(configInfo: Barotrauma.LuaCs.Data.IConfigInfo, valueChangePredicate: (fun(arg: Barotrauma.OneOf<System.String, System.Xml.Linq.XElement, System.Object>): System.Boolean)): Barotrauma.LuaCs.Data.SettingControl
CS.Barotrauma.LuaCs.Data.SettingControl = {}

---@protected
function CS.Barotrauma.LuaCs.Data.SettingControl.OnDispose() end

---@nodiscard
---@return System.Type
function CS.Barotrauma.LuaCs.Data.SettingControl.GetValueType() end

---@nodiscard
---@return System.String
function CS.Barotrauma.LuaCs.Data.SettingControl.GetStringValue() end

---@nodiscard
---@return System.String
function CS.Barotrauma.LuaCs.Data.SettingControl.GetDefaultStringValue() end

---@nodiscard
---@param value OneOf.OneOf<System.String, System.Xml.Linq.XElement>
---@return System.Boolean
function CS.Barotrauma.LuaCs.Data.SettingControl.TrySetSerializedValue(value) end

---@nodiscard
---@return OneOf.OneOf<System.String, System.Xml.Linq.XElement>
function CS.Barotrauma.LuaCs.Data.SettingControl.GetSerializableValue() end

---@nodiscard
---@param value Barotrauma.KeyOrMouse
---@return System.Boolean
function CS.Barotrauma.LuaCs.Data.SettingControl.TrySetValue(value) end

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.LuaCs.Data.SettingControl.IsDown() end

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.LuaCs.Data.SettingControl.IsHit() end

---@param layoutGroup Barotrauma.GUILayoutGroup
---@param relativeSize Microsoft.Xna.Framework.Vector2
---@param onSerializedValue fun(obj: System.String)
function CS.Barotrauma.LuaCs.Data.SettingControl.AddDisplayComponent(layoutGroup, relativeSize, onSerializedValue) end

---@param configInfo Barotrauma.LuaCs.Data.IConfigInfo
---@param valueChangePredicate fun(arg: Barotrauma.OneOf<System.String, System.Xml.Linq.XElement, System.Object>): System.Boolean
---@return Barotrauma.LuaCs.Data.SettingControl
function CS.Barotrauma.LuaCs.Data.SettingControl.__new(configInfo, valueChangePredicate) end

---@class Barotrauma.LuaCs.Data.IStylesResourceInfo: Barotrauma.LuaCs.Data.IBaseResourceInfo, Barotrauma.LuaCs.Data.IResourceInfo, Barotrauma.LuaCs.Data.IPlatformInfo, Barotrauma.LuaCs.Data.IDataInfo, Barotrauma.LuaCs.Data.IDependencyInfo
CS.Barotrauma.LuaCs.Data.IStylesResourceInfo = {}

---@class Barotrauma.LuaCs.Data.StylesResourceInfo: Barotrauma.LuaCs.Data.BaseResourceInfo, Barotrauma.LuaCs.Data.IBaseResourceInfo, Barotrauma.LuaCs.Data.IResourceInfo, Barotrauma.LuaCs.Data.IPlatformInfo, Barotrauma.LuaCs.Data.IDataInfo, Barotrauma.LuaCs.Data.IDependencyInfo, Barotrauma.LuaCs.Data.IStylesResourceInfo
---@overload fun(): Barotrauma.LuaCs.Data.StylesResourceInfo
CS.Barotrauma.LuaCs.Data.StylesResourceInfo = {}

---@return Barotrauma.LuaCs.Data.StylesResourceInfo
function CS.Barotrauma.LuaCs.Data.StylesResourceInfo.__new() end

---@class Barotrauma.LuaCs.Data.IModConfigInfo: Barotrauma.LuaCs.Data.IAssembliesResourcesInfo, Barotrauma.LuaCs.Data.ILuaScriptsResourcesInfo, Barotrauma.LuaCs.Data.IConfigsResourcesInfo
---@field Styles System.Collections.Immutable.ImmutableArray<Barotrauma.LuaCs.Data.IStylesResourceInfo>
---@field Package Barotrauma.ContentPackage
CS.Barotrauma.LuaCs.Data.IModConfigInfo = {}

---@class Barotrauma.LuaCs.Data.ModConfigInfo: System.Object, Barotrauma.LuaCs.Data.IModConfigInfo, Barotrauma.LuaCs.Data.IAssembliesResourcesInfo, Barotrauma.LuaCs.Data.ILuaScriptsResourcesInfo, Barotrauma.LuaCs.Data.IConfigsResourcesInfo
---@field Styles System.Collections.Immutable.ImmutableArray<Barotrauma.LuaCs.Data.IStylesResourceInfo>
---@field Package Barotrauma.ContentPackage
---@field Assemblies System.Collections.Immutable.ImmutableArray<Barotrauma.LuaCs.Data.IAssemblyResourceInfo>
---@field LuaScripts System.Collections.Immutable.ImmutableArray<Barotrauma.LuaCs.Data.ILuaScriptResourceInfo>
---@field Configs System.Collections.Immutable.ImmutableArray<Barotrauma.LuaCs.Data.IConfigResourceInfo>
---@overload fun(): Barotrauma.LuaCs.Data.ModConfigInfo
CS.Barotrauma.LuaCs.Data.ModConfigInfo = {}

---@return Barotrauma.LuaCs.Data.ModConfigInfo
function CS.Barotrauma.LuaCs.Data.ModConfigInfo.__new() end

---@class Barotrauma.LuaCs.Data.BaseResourceInfo: System.Object, Barotrauma.LuaCs.Data.IBaseResourceInfo, Barotrauma.LuaCs.Data.IResourceInfo, Barotrauma.LuaCs.Data.IPlatformInfo, Barotrauma.LuaCs.Data.IDataInfo, Barotrauma.LuaCs.Data.IDependencyInfo
---@field SupportedPlatforms Barotrauma.LuaCs.Data.Platform
---@field SupportedTargets Barotrauma.LuaCs.Data.Target
---@field LoadPriority System.Int32
---@field FilePaths System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPath>
---@field Optional System.Boolean
---@field InternalName System.String
---@field OwnerPackage Barotrauma.ContentPackage
---@field RequiredPackages System.Collections.Immutable.ImmutableArray<Barotrauma.Identifier>
---@field IncompatiblePackages System.Collections.Immutable.ImmutableArray<Barotrauma.Identifier>
---@overload fun(): Barotrauma.LuaCs.Data.BaseResourceInfo
CS.Barotrauma.LuaCs.Data.BaseResourceInfo = {}

---@return Barotrauma.LuaCs.Data.BaseResourceInfo
function CS.Barotrauma.LuaCs.Data.BaseResourceInfo.__new() end

---@class Barotrauma.LuaCs.Data.AssemblyResourceInfo: Barotrauma.LuaCs.Data.BaseResourceInfo, Barotrauma.LuaCs.Data.IBaseResourceInfo, Barotrauma.LuaCs.Data.IResourceInfo, Barotrauma.LuaCs.Data.IPlatformInfo, Barotrauma.LuaCs.Data.IDataInfo, Barotrauma.LuaCs.Data.IDependencyInfo, Barotrauma.LuaCs.Data.IAssemblyResourceInfo
---@field FriendlyName System.String
---@field IsScript System.Boolean
---@field UseInternalAccessName System.Boolean
---@field IsReferenceModeOnly System.Boolean
---@overload fun(): Barotrauma.LuaCs.Data.AssemblyResourceInfo
CS.Barotrauma.LuaCs.Data.AssemblyResourceInfo = {}

---@return Barotrauma.LuaCs.Data.AssemblyResourceInfo
function CS.Barotrauma.LuaCs.Data.AssemblyResourceInfo.__new() end

---@class Barotrauma.LuaCs.Data.ConfigResourceInfo: Barotrauma.LuaCs.Data.BaseResourceInfo, Barotrauma.LuaCs.Data.IBaseResourceInfo, Barotrauma.LuaCs.Data.IResourceInfo, Barotrauma.LuaCs.Data.IPlatformInfo, Barotrauma.LuaCs.Data.IDataInfo, Barotrauma.LuaCs.Data.IDependencyInfo, Barotrauma.LuaCs.Data.IConfigResourceInfo
---@overload fun(): Barotrauma.LuaCs.Data.ConfigResourceInfo
CS.Barotrauma.LuaCs.Data.ConfigResourceInfo = {}

---@return Barotrauma.LuaCs.Data.ConfigResourceInfo
function CS.Barotrauma.LuaCs.Data.ConfigResourceInfo.__new() end

---@class Barotrauma.LuaCs.Data.LuaScriptsResourceInfo: Barotrauma.LuaCs.Data.BaseResourceInfo, Barotrauma.LuaCs.Data.IBaseResourceInfo, Barotrauma.LuaCs.Data.IResourceInfo, Barotrauma.LuaCs.Data.IPlatformInfo, Barotrauma.LuaCs.Data.IDataInfo, Barotrauma.LuaCs.Data.IDependencyInfo, Barotrauma.LuaCs.Data.ILuaScriptResourceInfo
---@field IsAutorun System.Boolean
---@field RunUnrestricted System.Boolean
---@overload fun(): Barotrauma.LuaCs.Data.LuaScriptsResourceInfo
CS.Barotrauma.LuaCs.Data.LuaScriptsResourceInfo = {}

---@return Barotrauma.LuaCs.Data.LuaScriptsResourceInfo
function CS.Barotrauma.LuaCs.Data.LuaScriptsResourceInfo.__new() end

---@class Barotrauma.LuaCs.Data.ConfigInfo: System.Object, Barotrauma.LuaCs.Data.IConfigInfo, Barotrauma.LuaCs.Data.IConfigDisplayInfo, Barotrauma.LuaCs.Data.IDataInfo
---@field InternalName System.String
---@field OwnerPackage Barotrauma.ContentPackage
---@field DataType System.String
---@field Element System.Xml.Linq.XElement
---@field EditableStates Barotrauma.RunState
---@field NetSync Barotrauma.LuaCs.NetSync
---@field DisplayName System.String
---@field Description System.String
---@field DisplayCategory System.String
---@field ShowInMenus System.Boolean
---@field Tooltip System.String
---@field ImageIconPath Barotrauma.ContentPath
---@overload fun(): Barotrauma.LuaCs.Data.ConfigInfo
CS.Barotrauma.LuaCs.Data.ConfigInfo = {}

---@return Barotrauma.LuaCs.Data.ConfigInfo
function CS.Barotrauma.LuaCs.Data.ConfigInfo.__new() end

---@class Barotrauma.LuaCs.Data.ConfigProfileInfo: System.Object, Barotrauma.LuaCs.Data.IConfigProfileInfo, Barotrauma.LuaCs.Data.IDataInfo
---@field InternalName System.String
---@field OwnerPackage Barotrauma.ContentPackage
---@field ProfileValues System.Collections.Generic.IReadOnlyList<System.ValueTuple<System.String, System.Xml.Linq.XElement>>
---@overload fun(): Barotrauma.LuaCs.Data.ConfigProfileInfo
CS.Barotrauma.LuaCs.Data.ConfigProfileInfo = {}

---@return Barotrauma.LuaCs.Data.ConfigProfileInfo
function CS.Barotrauma.LuaCs.Data.ConfigProfileInfo.__new() end

---@enum Barotrauma.LuaCs.Data.Platform
CS.Barotrauma.LuaCs.Data.Platform = {
    Linux = 1,
    OSX = 2,
    Windows = 4,
    Any = 7,
}

---@enum Barotrauma.LuaCs.Data.Target
CS.Barotrauma.LuaCs.Data.Target = {
    Client = 1,
    Server = 2,
    Any = 3,
}

---@class Barotrauma.LuaCs.Data.IDependencyInfo
---@field RequiredPackages System.Collections.Immutable.ImmutableArray<Barotrauma.Identifier>
---@field IncompatiblePackages System.Collections.Immutable.ImmutableArray<Barotrauma.Identifier>
CS.Barotrauma.LuaCs.Data.IDependencyInfo = {}

---@class Barotrauma.LuaCs.Data.IPlatformInfo
---@field SupportedPlatforms Barotrauma.LuaCs.Data.Platform
---@field SupportedTargets Barotrauma.LuaCs.Data.Target
CS.Barotrauma.LuaCs.Data.IPlatformInfo = {}

---@class Barotrauma.LuaCs.Data.IResourceInfo: Barotrauma.LuaCs.Data.IPlatformInfo
---@field LoadPriority System.Int32
---@field FilePaths System.Collections.Immutable.ImmutableArray<Barotrauma.ContentPath>
---@field Optional System.Boolean
CS.Barotrauma.LuaCs.Data.IResourceInfo = {}

---@class Barotrauma.LuaCs.Data.IConfigProfileInfo: Barotrauma.LuaCs.Data.IDataInfo
---@field ProfileValues System.Collections.Generic.IReadOnlyList<System.ValueTuple<System.String, System.Xml.Linq.XElement>>
CS.Barotrauma.LuaCs.Data.IConfigProfileInfo = {}

---@class Barotrauma.LuaCs.Data.IDataInfo
---@field InternalName System.String
---@field OwnerPackage Barotrauma.ContentPackage
CS.Barotrauma.LuaCs.Data.IDataInfo = {}

---@private
---@nodiscard
---@overload fun(x: Barotrauma.LuaCs.Data.IDataInfo, y: Barotrauma.LuaCs.Data.IDataInfo): System.Boolean
---@param other Barotrauma.LuaCs.Data.IDataInfo
---@return System.Boolean
function CS.Barotrauma.LuaCs.Data.IDataInfo.Equals(other) end

---@private
---@nodiscard
---@param obj Barotrauma.LuaCs.Data.IDataInfo
---@return System.Int32
function CS.Barotrauma.LuaCs.Data.IDataInfo.GetHashCode(obj) end

---@class Barotrauma.LuaCs.Data.ResourceParserInfo: System.Object
---@field Owner Barotrauma.ContentPackage
---@field Element System.Xml.Linq.XElement
---@field Required System.Collections.Immutable.ImmutableArray<Barotrauma.Identifier>
---@field Incompatible System.Collections.Immutable.ImmutableArray<Barotrauma.Identifier>
---@overload fun(Owner: Barotrauma.ContentPackage, Element: System.Xml.Linq.XElement, Required: System.Collections.Immutable.ImmutableArray<Barotrauma.Identifier>, Incompatible: System.Collections.Immutable.ImmutableArray<Barotrauma.Identifier>): Barotrauma.LuaCs.Data.ResourceParserInfo
CS.Barotrauma.LuaCs.Data.ResourceParserInfo = {}

---@param Owner Barotrauma.ContentPackage
---@param Element System.Xml.Linq.XElement
---@param Required System.Collections.Immutable.ImmutableArray<Barotrauma.Identifier>
---@param Incompatible System.Collections.Immutable.ImmutableArray<Barotrauma.Identifier>
---@return Barotrauma.LuaCs.Data.ResourceParserInfo
function CS.Barotrauma.LuaCs.Data.ResourceParserInfo.__new(Owner, Element, Required, Incompatible) end

---@class Barotrauma.LuaCs.Data.IBaseResourceInfo: Barotrauma.LuaCs.Data.IResourceInfo, Barotrauma.LuaCs.Data.IPlatformInfo, Barotrauma.LuaCs.Data.IDataInfo, Barotrauma.LuaCs.Data.IDependencyInfo
CS.Barotrauma.LuaCs.Data.IBaseResourceInfo = {}

---@class Barotrauma.LuaCs.Data.IConfigResourceInfo: Barotrauma.LuaCs.Data.IBaseResourceInfo, Barotrauma.LuaCs.Data.IResourceInfo, Barotrauma.LuaCs.Data.IPlatformInfo, Barotrauma.LuaCs.Data.IDataInfo, Barotrauma.LuaCs.Data.IDependencyInfo
CS.Barotrauma.LuaCs.Data.IConfigResourceInfo = {}

---@class Barotrauma.LuaCs.Data.ILuaScriptResourceInfo: Barotrauma.LuaCs.Data.IBaseResourceInfo, Barotrauma.LuaCs.Data.IResourceInfo, Barotrauma.LuaCs.Data.IPlatformInfo, Barotrauma.LuaCs.Data.IDataInfo, Barotrauma.LuaCs.Data.IDependencyInfo
---@field IsAutorun System.Boolean
---@field RunUnrestricted System.Boolean
CS.Barotrauma.LuaCs.Data.ILuaScriptResourceInfo = {}

---@class Barotrauma.LuaCs.Data.IAssemblyResourceInfo: Barotrauma.LuaCs.Data.IBaseResourceInfo, Barotrauma.LuaCs.Data.IResourceInfo, Barotrauma.LuaCs.Data.IPlatformInfo, Barotrauma.LuaCs.Data.IDataInfo, Barotrauma.LuaCs.Data.IDependencyInfo
---@field FriendlyName System.String
---@field IsScript System.Boolean
---@field UseInternalAccessName System.Boolean
---@field IsReferenceModeOnly System.Boolean
CS.Barotrauma.LuaCs.Data.IAssemblyResourceInfo = {}

---@class Barotrauma.LuaCs.Data.IAssembliesResourcesInfo
---@field Assemblies System.Collections.Immutable.ImmutableArray<Barotrauma.LuaCs.Data.IAssemblyResourceInfo>
CS.Barotrauma.LuaCs.Data.IAssembliesResourcesInfo = {}

---@class Barotrauma.LuaCs.Data.ILuaScriptsResourcesInfo
---@field LuaScripts System.Collections.Immutable.ImmutableArray<Barotrauma.LuaCs.Data.ILuaScriptResourceInfo>
CS.Barotrauma.LuaCs.Data.ILuaScriptsResourcesInfo = {}

---@class Barotrauma.LuaCs.Data.IConfigsResourcesInfo
---@field Configs System.Collections.Immutable.ImmutableArray<Barotrauma.LuaCs.Data.IConfigResourceInfo>
CS.Barotrauma.LuaCs.Data.IConfigsResourcesInfo = {}

---@class Barotrauma.LuaCs.Data.IRunConfig
---@field UseNonPublicizedAssemblies System.Boolean
---@field AutoGenerated System.Boolean
---@field UseInternalAssemblyName System.Boolean
---@field Client System.String
---@field Server System.String
CS.Barotrauma.LuaCs.Data.IRunConfig = {}

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.LuaCs.Data.IRunConfig.IsForced() end

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.LuaCs.Data.IRunConfig.IsStandard() end

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.LuaCs.Data.IRunConfig.IsForcedOrStandard() end

---@class Barotrauma.LuaCs.Data.ISettingBase<T>: Barotrauma.LuaCs.Data.IDisplayable, Barotrauma.LuaCs.Data.IDataInfo
---@field Value T
---@field DefaultValue T
CS.Barotrauma.LuaCs.Data.ISettingBase = {}

---@nodiscard
---@generic T
---@param value T
---@return System.Boolean
function CS.Barotrauma.LuaCs.Data.ISettingBase.TrySetValue(value) end

---@class Barotrauma.LuaCs.Data.ISettingRangeBase<T>: Barotrauma.LuaCs.Data.ISettingBase<T>, Barotrauma.LuaCs.Data.ISettingBase, Barotrauma.LuaCs.Data.IDisplayable, Barotrauma.LuaCs.Data.IDataInfo
---@field MinValue T
---@field MaxValue T
---@field IncrementalSteps System.Int32
CS.Barotrauma.LuaCs.Data.ISettingRangeBase = {}

---@class Barotrauma.LuaCs.Data.ISettingList<T>: Barotrauma.LuaCs.Data.ISettingBase<T>, Barotrauma.LuaCs.Data.ISettingBase, Barotrauma.LuaCs.Data.IDisplayable, Barotrauma.LuaCs.Data.IDataInfo
---@field Options System.Collections.Generic.IReadOnlyList<T>
---@field StringOptions System.Collections.Generic.IReadOnlyList<System.String>
CS.Barotrauma.LuaCs.Data.ISettingList = {}

---@nodiscard
---@generic T
---@param index System.Int32
---@return System.Boolean
function CS.Barotrauma.LuaCs.Data.ISettingList.TrySetValueByIndex(index) end

---@class Barotrauma.LuaCs.Data.IStorageServiceConfig: Barotrauma.LuaCs.IService
---@field LocalModsDirectory System.String
---@field DlcModsDirectory System.String
---@field WorkshopModsDirectory System.String
---@field GameSettingsConfigPath System.String
---@field TempDownloadsDirectory System.String
---@field LocalDataSavePath System.String
---@field LocalDataPathRegex System.String
---@field LocalPackageDataPath System.String
CS.Barotrauma.LuaCs.Data.IStorageServiceConfig = {}

---@class Barotrauma.LuaCs.Data.StorageServiceConfig: System.Object, Barotrauma.LuaCs.Data.IStorageServiceConfig, Barotrauma.LuaCs.IService
---@field LocalModsDirectory System.String
---@field DlcModsDirectory System.String
---@field WorkshopModsDirectory System.String
---@field GameSettingsConfigPath System.String
---@field TempDownloadsDirectory System.String
---@field LocalDataSavePath System.String
---@field LocalDataPathRegex System.String
---@field RunLocation System.String
---@field LocalPackageDataPath System.String
---@field IsDisposed System.Boolean
---@field private ExecutionLocation System.String
---@overload fun(): Barotrauma.LuaCs.Data.StorageServiceConfig
CS.Barotrauma.LuaCs.Data.StorageServiceConfig = {}

function CS.Barotrauma.LuaCs.Data.StorageServiceConfig.Dispose() end

---@return Barotrauma.LuaCs.Data.StorageServiceConfig
function CS.Barotrauma.LuaCs.Data.StorageServiceConfig.__new() end

---@class Barotrauma.LuaCs.Data.IConfigServiceConfig: Barotrauma.LuaCs.IService
---@field LocalConfigPathPartial System.String
---@field FileNamePattern System.String
CS.Barotrauma.LuaCs.Data.IConfigServiceConfig = {}

---@class Barotrauma.LuaCs.Data.ConfigServiceConfig: System.Object, Barotrauma.LuaCs.Data.IConfigServiceConfig, Barotrauma.LuaCs.IService
---@field LocalConfigPathPartial System.String
---@field FileNamePattern System.String
---@field IsDisposed System.Boolean
---@overload fun(): Barotrauma.LuaCs.Data.ConfigServiceConfig
CS.Barotrauma.LuaCs.Data.ConfigServiceConfig = {}

function CS.Barotrauma.LuaCs.Data.ConfigServiceConfig.Dispose() end

---@return Barotrauma.LuaCs.Data.ConfigServiceConfig
function CS.Barotrauma.LuaCs.Data.ConfigServiceConfig.__new() end

---@class Barotrauma.LuaCs.Data.ILuaScriptServicesConfig: Barotrauma.LuaCs.IService
---@field SafeLuaIOEnabled System.Boolean
---@field UseCaching System.Boolean
CS.Barotrauma.LuaCs.Data.ILuaScriptServicesConfig = {}

---@class Barotrauma.LuaCs.Data.LuaScriptServicesConfig: System.Object, Barotrauma.LuaCs.Data.ILuaScriptServicesConfig, Barotrauma.LuaCs.IService
---@field SafeLuaIOEnabled System.Boolean
---@field UseCaching System.Boolean
---@field IsDisposed System.Boolean
---@overload fun(): Barotrauma.LuaCs.Data.LuaScriptServicesConfig
CS.Barotrauma.LuaCs.Data.LuaScriptServicesConfig = {}

function CS.Barotrauma.LuaCs.Data.LuaScriptServicesConfig.Dispose() end

---@return Barotrauma.LuaCs.Data.LuaScriptServicesConfig
function CS.Barotrauma.LuaCs.Data.LuaScriptServicesConfig.__new() end

---@class Barotrauma.LuaCs.Data.IPackageManagementServiceConfig: Barotrauma.LuaCs.IService
---@field IsCsEnabled System.Boolean
CS.Barotrauma.LuaCs.Data.IPackageManagementServiceConfig = {}

---@class Barotrauma.LuaCs.Data.PackageManagementServiceConfig: System.Object, Barotrauma.LuaCs.Data.IPackageManagementServiceConfig, Barotrauma.LuaCs.IService
---@field IsDisposed System.Boolean
---@field IsCsEnabled System.Boolean
---@overload fun(): Barotrauma.LuaCs.Data.PackageManagementServiceConfig
CS.Barotrauma.LuaCs.Data.PackageManagementServiceConfig = {}

function CS.Barotrauma.LuaCs.Data.PackageManagementServiceConfig.Dispose() end

---@return Barotrauma.LuaCs.Data.PackageManagementServiceConfig
function CS.Barotrauma.LuaCs.Data.PackageManagementServiceConfig.__new() end

---@class Barotrauma.LuaCs.Data.SettingBase: System.Object, Barotrauma.LuaCs.Data.ISettingBase, Barotrauma.LuaCs.Data.IDisplayable, Barotrauma.LuaCs.Data.IDataInfo
---@field protected ConfigInfo Barotrauma.LuaCs.Data.IConfigInfo
---@field InternalName System.String
---@field OwnerPackage Barotrauma.ContentPackage
---@field IsDisposed System.Boolean
---@field private _isDisposed System.Int32
CS.Barotrauma.LuaCs.Data.SettingBase = {}

---@nodiscard
---@return Barotrauma.LuaCs.Data.IConfigInfo
function CS.Barotrauma.LuaCs.Data.SettingBase.GetConfigInfo() end

---@nodiscard
---@return Barotrauma.LuaCs.Data.IConfigDisplayInfo
function CS.Barotrauma.LuaCs.Data.SettingBase.GetDisplayInfo() end

---@nodiscard
---@param other Barotrauma.LuaCs.Data.ISettingBase
---@return System.Boolean
function CS.Barotrauma.LuaCs.Data.SettingBase.Equals(other) end

---@protected
function CS.Barotrauma.LuaCs.Data.SettingBase.OnDispose() end

function CS.Barotrauma.LuaCs.Data.SettingBase.Dispose() end

---@nodiscard
---@return System.Type
function CS.Barotrauma.LuaCs.Data.SettingBase.GetValueType() end

---@nodiscard
---@return System.String
function CS.Barotrauma.LuaCs.Data.SettingBase.GetStringValue() end

---@nodiscard
---@return System.String
function CS.Barotrauma.LuaCs.Data.SettingBase.GetDefaultStringValue() end

---@nodiscard
---@param value OneOf.OneOf<System.String, System.Xml.Linq.XElement>
---@return System.Boolean
function CS.Barotrauma.LuaCs.Data.SettingBase.TrySetSerializedValue(value) end

---@nodiscard
---@return OneOf.OneOf<System.String, System.Xml.Linq.XElement>
function CS.Barotrauma.LuaCs.Data.SettingBase.GetSerializableValue() end

---@param layoutGroup Barotrauma.GUILayoutGroup
---@param relativeSize Microsoft.Xna.Framework.Vector2
---@param onSerializedValue fun(obj: System.String)
function CS.Barotrauma.LuaCs.Data.SettingBase.AddDisplayComponent(layoutGroup, relativeSize, onSerializedValue) end

---@class Barotrauma.LuaCs.Data.SettingEntry<T>: Barotrauma.LuaCs.Data.SettingBase, Barotrauma.LuaCs.Data.ISettingBase, Barotrauma.LuaCs.Data.IDisplayable, Barotrauma.LuaCs.Data.IDataInfo, Barotrauma.LuaCs.Data.ISettingBase<T>, Barotrauma.LuaCs.INetworkSyncVar
---@field Value T
---@field DefaultValue T
---@field InstanceId System.Guid
---@field SyncType Barotrauma.LuaCs.NetSync
---@field WritePermissions Barotrauma.Networking.ClientPermissions
---@field protected ValueChangePredicate fun(arg: Barotrauma.OneOf<System.String, System.Xml.Linq.XElement, System.Object>): System.Boolean
---@field protected NetworkingService Barotrauma.LuaCs.IEntityNetworkingService
---@overload fun(generic0: userdata, configInfo: Barotrauma.LuaCs.Data.IConfigInfo, valueChangePredicate: (fun(arg: Barotrauma.OneOf<System.String, System.Xml.Linq.XElement, System.Object>): System.Boolean)): Barotrauma.LuaCs.Data.SettingEntry<T>
CS.Barotrauma.LuaCs.Data.SettingEntry = {}

---@nodiscard
---@generic T
---@param value T
---@return System.Boolean
function CS.Barotrauma.LuaCs.Data.SettingEntry.TrySetValue(value) end

---@private
---@nodiscard
---@generic T
---@param value T
---@return System.Boolean
function CS.Barotrauma.LuaCs.Data.SettingEntry.TrySetValueInternal(value) end

---@private
---@nodiscard
---@generic T
---@param value T
---@return System.Boolean
function CS.Barotrauma.LuaCs.Data.SettingEntry.TrySetValueNetwork(value) end

---@protected
---@generic T
function CS.Barotrauma.LuaCs.Data.SettingEntry.OnDispose() end

---@nodiscard
---@generic T
---@return System.Type
function CS.Barotrauma.LuaCs.Data.SettingEntry.GetValueType() end

---@nodiscard
---@generic T
---@return System.String
function CS.Barotrauma.LuaCs.Data.SettingEntry.GetStringValue() end

---@nodiscard
---@generic T
---@return System.String
function CS.Barotrauma.LuaCs.Data.SettingEntry.GetDefaultStringValue() end

---@nodiscard
---@generic T
---@param value OneOf.OneOf<System.String, System.Xml.Linq.XElement>
---@return System.Boolean
function CS.Barotrauma.LuaCs.Data.SettingEntry.TrySetSerializedValue(value) end

---@nodiscard
---@generic T
---@return OneOf.OneOf<System.String, System.Xml.Linq.XElement>
function CS.Barotrauma.LuaCs.Data.SettingEntry.GetSerializableValue() end

---@generic T
---@param networkingService Barotrauma.LuaCs.IEntityNetworkingService
function CS.Barotrauma.LuaCs.Data.SettingEntry.SetNetworkOwner(networkingService) end

---@generic T
---@param message Barotrauma.Networking.IReadMessage
function CS.Barotrauma.LuaCs.Data.SettingEntry.ReadNetMessage(message) end

---@generic T
---@param message Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.LuaCs.Data.SettingEntry.WriteNetMessage(message) end

---@generic T
---@param layoutGroup Barotrauma.GUILayoutGroup
---@param relativeSize Microsoft.Xna.Framework.Vector2
---@param onSerializedValue fun(obj: System.String)
function CS.Barotrauma.LuaCs.Data.SettingEntry.AddDisplayComponent(layoutGroup, relativeSize, onSerializedValue) end

---@generic T
---@param generic0 userdata
---@param configInfo Barotrauma.LuaCs.Data.IConfigInfo
---@param valueChangePredicate fun(arg: Barotrauma.OneOf<System.String, System.Xml.Linq.XElement, System.Object>): System.Boolean
---@return Barotrauma.LuaCs.Data.SettingEntry<T>
function CS.Barotrauma.LuaCs.Data.SettingEntry.__new(generic0, configInfo, valueChangePredicate) end

---@class Barotrauma.LuaCs.Data.SettingList<T>: Barotrauma.LuaCs.Data.SettingEntry<T>, Barotrauma.LuaCs.Data.ISettingBase, Barotrauma.LuaCs.Data.IDisplayable, Barotrauma.LuaCs.Data.IDataInfo, Barotrauma.LuaCs.Data.ISettingBase<T>, Barotrauma.LuaCs.INetworkSyncVar, Barotrauma.LuaCs.Data.ISettingList<T>
---@field Options System.Collections.Generic.IReadOnlyList<T>
---@field StringOptions System.Collections.Generic.IReadOnlyList<System.String>
---@field private _valuesList System.Collections.Generic.List<T>
---@overload fun(generic0: userdata, configInfo: Barotrauma.LuaCs.Data.IConfigInfo, valueChangePredicate: (fun(arg: Barotrauma.OneOf<System.String, System.Xml.Linq.XElement, System.Object>): System.Boolean)): Barotrauma.LuaCs.Data.SettingList<T>
CS.Barotrauma.LuaCs.Data.SettingList = {}

---@nodiscard
---@generic T
---@param value T
---@return System.Boolean
function CS.Barotrauma.LuaCs.Data.SettingList.TrySetValue(value) end

---@nodiscard
---@generic T
---@param index System.Int32
---@return System.Boolean
function CS.Barotrauma.LuaCs.Data.SettingList.TrySetValueByIndex(index) end

---@generic T
---@param layoutGroup Barotrauma.GUILayoutGroup
---@param relativeSize Microsoft.Xna.Framework.Vector2
---@param onSerializedValue fun(obj: System.String)
function CS.Barotrauma.LuaCs.Data.SettingList.AddDisplayComponent(layoutGroup, relativeSize, onSerializedValue) end

---@generic T
---@param generic0 userdata
---@param configInfo Barotrauma.LuaCs.Data.IConfigInfo
---@param valueChangePredicate fun(arg: Barotrauma.OneOf<System.String, System.Xml.Linq.XElement, System.Object>): System.Boolean
---@return Barotrauma.LuaCs.Data.SettingList<T>
function CS.Barotrauma.LuaCs.Data.SettingList.__new(generic0, configInfo, valueChangePredicate) end

---@class Barotrauma.LuaCs.Data.SettingRangeBase<T>: Barotrauma.LuaCs.Data.SettingEntry<T>, Barotrauma.LuaCs.Data.ISettingBase, Barotrauma.LuaCs.Data.IDisplayable, Barotrauma.LuaCs.Data.IDataInfo, Barotrauma.LuaCs.Data.ISettingBase<T>, Barotrauma.LuaCs.INetworkSyncVar, Barotrauma.LuaCs.Data.ISettingRangeBase<T>
---@field MinValue T
---@field MaxValue T
---@field IncrementalSteps System.Int32
---@overload fun(generic0: userdata, configInfo: Barotrauma.LuaCs.Data.IConfigInfo, valueChangePredicate: (fun(arg: Barotrauma.OneOf<System.String, System.Xml.Linq.XElement, System.Object>): System.Boolean)): Barotrauma.LuaCs.Data.SettingRangeBase<T>
CS.Barotrauma.LuaCs.Data.SettingRangeBase = {}

---@generic T
---@param generic0 userdata
---@param configInfo Barotrauma.LuaCs.Data.IConfigInfo
---@param valueChangePredicate fun(arg: Barotrauma.OneOf<System.String, System.Xml.Linq.XElement, System.Object>): System.Boolean
---@return Barotrauma.LuaCs.Data.SettingRangeBase<T>
function CS.Barotrauma.LuaCs.Data.SettingRangeBase.__new(generic0, configInfo, valueChangePredicate) end

---@class Barotrauma.LuaCs.Data.SettingRangeFloat: Barotrauma.LuaCs.Data.SettingRangeBase<System.Single>, Barotrauma.LuaCs.Data.ISettingBase, Barotrauma.LuaCs.Data.IDisplayable, Barotrauma.LuaCs.Data.IDataInfo, Barotrauma.LuaCs.Data.ISettingBase<System.Single>, Barotrauma.LuaCs.INetworkSyncVar, Barotrauma.LuaCs.Data.ISettingRangeBase<System.Single>
---@overload fun(configInfo: Barotrauma.LuaCs.Data.IConfigInfo, valueChangePredicate: (fun(arg: Barotrauma.OneOf<System.String, System.Xml.Linq.XElement, System.Object>): System.Boolean)): Barotrauma.LuaCs.Data.SettingRangeFloat
CS.Barotrauma.LuaCs.Data.SettingRangeFloat = {}

---@nodiscard
---@param value System.Single
---@return System.Boolean
function CS.Barotrauma.LuaCs.Data.SettingRangeFloat.TrySetValue(value) end

---@param layoutGroup Barotrauma.GUILayoutGroup
---@param relativeSize Microsoft.Xna.Framework.Vector2
---@param onSerializedValue fun(obj: System.String)
function CS.Barotrauma.LuaCs.Data.SettingRangeFloat.AddDisplayComponent(layoutGroup, relativeSize, onSerializedValue) end

---@param configInfo Barotrauma.LuaCs.Data.IConfigInfo
---@param valueChangePredicate fun(arg: Barotrauma.OneOf<System.String, System.Xml.Linq.XElement, System.Object>): System.Boolean
---@return Barotrauma.LuaCs.Data.SettingRangeFloat
function CS.Barotrauma.LuaCs.Data.SettingRangeFloat.__new(configInfo, valueChangePredicate) end

---@class Barotrauma.LuaCs.Data.SettingRangeInt: Barotrauma.LuaCs.Data.SettingRangeBase<System.Int32>, Barotrauma.LuaCs.Data.ISettingBase, Barotrauma.LuaCs.Data.IDisplayable, Barotrauma.LuaCs.Data.IDataInfo, Barotrauma.LuaCs.Data.ISettingBase<System.Int32>, Barotrauma.LuaCs.INetworkSyncVar, Barotrauma.LuaCs.Data.ISettingRangeBase<System.Int32>
---@overload fun(configInfo: Barotrauma.LuaCs.Data.IConfigInfo, valueChangePredicate: (fun(arg: Barotrauma.OneOf<System.String, System.Xml.Linq.XElement, System.Object>): System.Boolean)): Barotrauma.LuaCs.Data.SettingRangeInt
CS.Barotrauma.LuaCs.Data.SettingRangeInt = {}

---@nodiscard
---@param value System.Int32
---@return System.Boolean
function CS.Barotrauma.LuaCs.Data.SettingRangeInt.TrySetValue(value) end

---@param layoutGroup Barotrauma.GUILayoutGroup
---@param relativeSize Microsoft.Xna.Framework.Vector2
---@param onSerializedValue fun(obj: System.String)
function CS.Barotrauma.LuaCs.Data.SettingRangeInt.AddDisplayComponent(layoutGroup, relativeSize, onSerializedValue) end

---@param configInfo Barotrauma.LuaCs.Data.IConfigInfo
---@param valueChangePredicate fun(arg: Barotrauma.OneOf<System.String, System.Xml.Linq.XElement, System.Object>): System.Boolean
---@return Barotrauma.LuaCs.Data.SettingRangeInt
function CS.Barotrauma.LuaCs.Data.SettingRangeInt.__new(configInfo, valueChangePredicate) end

---@class Barotrauma.LuaCs.Data.ISettingsRegistrationProvider: Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.Data.ISettingsRegistrationProvider = {}

---@param configService Barotrauma.LuaCs.IConfigService
---@param valueChangePredicate fun(arg: Barotrauma.OneOf<System.String, System.Xml.Linq.XElement, System.Object>): System.Boolean
function CS.Barotrauma.LuaCs.Data.ISettingsRegistrationProvider.RegisterTypeProviders(configService, valueChangePredicate) end

---@class Barotrauma.LuaCs.Data.SettingsEntryRegistrar: System.Object, Barotrauma.LuaCs.Data.ISettingsRegistrationProvider, Barotrauma.LuaCs.IService
---@field IsDisposed System.Boolean
---@field private _infoProvider Barotrauma.LuaCs.ILuaCsInfoProvider
---@field private _isDisposed System.Int32
---@overload fun(infoProvider: Barotrauma.LuaCs.ILuaCsInfoProvider): Barotrauma.LuaCs.Data.SettingsEntryRegistrar
CS.Barotrauma.LuaCs.Data.SettingsEntryRegistrar = {}

---@param configService Barotrauma.LuaCs.IConfigService
---@param valueChangePredicate fun(arg: Barotrauma.OneOf<System.String, System.Xml.Linq.XElement, System.Object>): System.Boolean
function CS.Barotrauma.LuaCs.Data.SettingsEntryRegistrar.RegisterTypeProviders(configService, valueChangePredicate) end

---@private
---@nodiscard
---@param info Barotrauma.LuaCs.Data.IConfigInfo
---@param newValue Barotrauma.OneOf<System.String, System.Xml.Linq.XElement, System.Object>
---@param valueChangePredicate fun(arg: Barotrauma.OneOf<System.String, System.Xml.Linq.XElement, System.Object>): System.Boolean
---@return System.Boolean
function CS.Barotrauma.LuaCs.Data.SettingsEntryRegistrar.IsValueChangeAllowed(info, newValue, valueChangePredicate) end

function CS.Barotrauma.LuaCs.Data.SettingsEntryRegistrar.Dispose() end

---@private
---@generic T
---@param generic0 userdata
---@param configService Barotrauma.LuaCs.IConfigService
---@param typeName System.String
---@param valueChangePredicate fun(arg: Barotrauma.OneOf<System.String, System.Xml.Linq.XElement, System.Object>): System.Boolean
function CS.Barotrauma.LuaCs.Data.SettingsEntryRegistrar.RegisterSettingList(generic0, configService, typeName, valueChangePredicate) end

---@private
---@generic T
---@param generic0 userdata
---@param configService Barotrauma.LuaCs.IConfigService
---@param typeName System.String
---@param valueChangePredicate fun(arg: Barotrauma.OneOf<System.String, System.Xml.Linq.XElement, System.Object>): System.Boolean
function CS.Barotrauma.LuaCs.Data.SettingsEntryRegistrar.RegisterSettingEntry(generic0, configService, typeName, valueChangePredicate) end

---@param infoProvider Barotrauma.LuaCs.ILuaCsInfoProvider
---@return Barotrauma.LuaCs.Data.SettingsEntryRegistrar
function CS.Barotrauma.LuaCs.Data.SettingsEntryRegistrar.__new(infoProvider) end

---@class Barotrauma.LuaCs.Data.ISettingBase.IFactory<T>
CS.Barotrauma.LuaCs.Data.ISettingBase.IFactory = {}

---@nodiscard
---@generic T : Barotrauma.LuaCs.Data.ISettingBase
---@param configInfo Barotrauma.LuaCs.Data.IConfigInfo
---@param valueChangePredicate fun(arg: Barotrauma.OneOf<System.String, System.Xml.Linq.XElement, System.Object>): System.Boolean
---@return T
function CS.Barotrauma.LuaCs.Data.ISettingBase.IFactory.CreateInstance(configInfo, valueChangePredicate) end

---@class Barotrauma.LuaCs.Data.SettingControl.Factory: System.Object, Barotrauma.LuaCs.Data.ISettingBase.IFactory<Barotrauma.LuaCs.Data.ISettingBase>
---@overload fun(): Barotrauma.LuaCs.Data.SettingControl.Factory
CS.Barotrauma.LuaCs.Data.SettingControl.Factory = {}

---@nodiscard
---@param configInfo Barotrauma.LuaCs.Data.IConfigInfo
---@param valueChangePredicate fun(arg: Barotrauma.OneOf<System.String, System.Xml.Linq.XElement, System.Object>): System.Boolean
---@return Barotrauma.LuaCs.Data.ISettingBase
function CS.Barotrauma.LuaCs.Data.SettingControl.Factory.CreateInstance(configInfo, valueChangePredicate) end

---@return Barotrauma.LuaCs.Data.SettingControl.Factory
function CS.Barotrauma.LuaCs.Data.SettingControl.Factory.__new() end

---@class Barotrauma.LuaCs.Data.SettingEntry.Factory<T>: System.Object, Barotrauma.LuaCs.Data.ISettingBase.IFactory<Barotrauma.LuaCs.Data.ISettingBase<T>>
---@overload fun(generic0: userdata): Barotrauma.LuaCs.Data.SettingEntry.Factory<T>
CS.Barotrauma.LuaCs.Data.SettingEntry.Factory = {}

---@nodiscard
---@generic T
---@param configInfo Barotrauma.LuaCs.Data.IConfigInfo
---@param valueChangePredicate fun(arg: Barotrauma.OneOf<System.String, System.Xml.Linq.XElement, System.Object>): System.Boolean
---@return Barotrauma.LuaCs.Data.ISettingBase<T>
function CS.Barotrauma.LuaCs.Data.SettingEntry.Factory.CreateInstance(configInfo, valueChangePredicate) end

---@generic T
---@param generic0 userdata
---@return Barotrauma.LuaCs.Data.SettingEntry.Factory<T>
function CS.Barotrauma.LuaCs.Data.SettingEntry.Factory.__new(generic0) end

---@class Barotrauma.LuaCs.Data.SettingList.LFactory<T>: System.Object, Barotrauma.LuaCs.Data.ISettingBase.IFactory<Barotrauma.LuaCs.Data.ISettingList<T>>
---@overload fun(generic0: userdata): Barotrauma.LuaCs.Data.SettingList.LFactory<T>
CS.Barotrauma.LuaCs.Data.SettingList.LFactory = {}

---@nodiscard
---@generic T
---@param configInfo Barotrauma.LuaCs.Data.IConfigInfo
---@param valueChangePredicate fun(arg: Barotrauma.OneOf<System.String, System.Xml.Linq.XElement, System.Object>): System.Boolean
---@return Barotrauma.LuaCs.Data.ISettingList<T>
function CS.Barotrauma.LuaCs.Data.SettingList.LFactory.CreateInstance(configInfo, valueChangePredicate) end

---@generic T
---@param generic0 userdata
---@return Barotrauma.LuaCs.Data.SettingList.LFactory<T>
function CS.Barotrauma.LuaCs.Data.SettingList.LFactory.__new(generic0) end

---@class Barotrauma.LuaCs.Data.SettingRangeFloat.RangeFactory: System.Object, Barotrauma.LuaCs.Data.ISettingBase.IFactory<Barotrauma.LuaCs.Data.SettingRangeFloat>
---@overload fun(): Barotrauma.LuaCs.Data.SettingRangeFloat.RangeFactory
CS.Barotrauma.LuaCs.Data.SettingRangeFloat.RangeFactory = {}

---@nodiscard
---@param configInfo Barotrauma.LuaCs.Data.IConfigInfo
---@param valueChangePredicate fun(arg: Barotrauma.OneOf<System.String, System.Xml.Linq.XElement, System.Object>): System.Boolean
---@return Barotrauma.LuaCs.Data.SettingRangeFloat
function CS.Barotrauma.LuaCs.Data.SettingRangeFloat.RangeFactory.CreateInstance(configInfo, valueChangePredicate) end

---@return Barotrauma.LuaCs.Data.SettingRangeFloat.RangeFactory
function CS.Barotrauma.LuaCs.Data.SettingRangeFloat.RangeFactory.__new() end

---@class Barotrauma.LuaCs.Data.SettingRangeInt.RangeFactory: System.Object, Barotrauma.LuaCs.Data.ISettingBase.IFactory<Barotrauma.LuaCs.Data.SettingRangeInt>
---@overload fun(): Barotrauma.LuaCs.Data.SettingRangeInt.RangeFactory
CS.Barotrauma.LuaCs.Data.SettingRangeInt.RangeFactory = {}

---@nodiscard
---@param configInfo Barotrauma.LuaCs.Data.IConfigInfo
---@param valueChangePredicate fun(arg: Barotrauma.OneOf<System.String, System.Xml.Linq.XElement, System.Object>): System.Boolean
---@return Barotrauma.LuaCs.Data.SettingRangeInt
function CS.Barotrauma.LuaCs.Data.SettingRangeInt.RangeFactory.CreateInstance(configInfo, valueChangePredicate) end

---@return Barotrauma.LuaCs.Data.SettingRangeInt.RangeFactory
function CS.Barotrauma.LuaCs.Data.SettingRangeInt.RangeFactory.__new() end
