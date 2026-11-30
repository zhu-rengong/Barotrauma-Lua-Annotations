---@meta

--- Auto-generated from LuaCsForBarotraumaPluginServer
--- Auto-generated from DedicatedServer
--- Auto-generated from BarotraumaCore
--- Namespace: Barotrauma

---@class CS.Barotrauma.Location.LoadedMission
---@field DestinationIndex integer
---@field MissionPrefab CS.Barotrauma.MissionPrefab
---@field OriginLocationIndex integer
---@field PathLocationIndices integer[]
---@field SelectedMission boolean
---@field TimesAttempted integer
---@field WorldStepsSinceUnlocked integer
---@field WorldStepsUntilExpiry integer
---@overload fun(element: CS.System.Xml.Linq.XElement): CS.Barotrauma.Location.LoadedMission
CS.Barotrauma.Location.LoadedMission = {}

---@class CS.Barotrauma.Location.StoreInfo
---@field Balance integer
---@field CustomStoreType CS.Barotrauma.Identifier
---@field DailySpecials CS.Barotrauma.ItemPrefab[]
---@field DisplayName CS.Barotrauma.LocalizedString
---@field Identifier CS.Barotrauma.Identifier
---@field KeepWhenStoresRecreated boolean
---@field Location CS.Barotrauma.Location
---@field private MaxReputationModifier number
---@field MerchantFaction CS.Barotrauma.Identifier
---@field private MinReputationModifier number
---@field PriceModifier integer
---@field RequestedGoods CS.Barotrauma.ItemPrefab[]
---@field StepsSinceSpecialsUpdated integer
---@field Stock CS.Barotrauma.PurchasedItem[]
---@field StoreIdentifiers fun(): CS.Barotrauma.Identifier
---@overload fun(location: CS.Barotrauma.Location): CS.Barotrauma.Location.StoreInfo
---@overload fun(location: CS.Barotrauma.Location, identifier: CS.Barotrauma.Identifier): CS.Barotrauma.Location.StoreInfo
---@overload fun(location: CS.Barotrauma.Location, storeElement: CS.System.Xml.Linq.XElement): CS.Barotrauma.Location.StoreInfo
CS.Barotrauma.Location.StoreInfo = {}

---@param items CS.Barotrauma.SoldItem[]
function CS.Barotrauma.Location.StoreInfo.AddStock(items) end

---@param itemPrefab CS.Barotrauma.ItemPrefab
---@param priceInfo CS.Barotrauma.PriceInfo
---@return CS.Barotrauma.PurchasedItem
---@overload fun(location: CS.Barotrauma.Location, itemPrefab: CS.Barotrauma.ItemPrefab, priceInfo: CS.Barotrauma.PriceInfo): CS.Barotrauma.PurchasedItem
---@overload fun(location: CS.Barotrauma.Location, itemPrefab: CS.Barotrauma.ItemPrefab, priceInfo: CS.Barotrauma.PriceInfo, lifetimeStockLeft: (integer | nil)): CS.Barotrauma.PurchasedItem
function CS.Barotrauma.Location.StoreInfo.CreateInitialStockItem(itemPrefab, priceInfo) end

---@return CS.Barotrauma.PurchasedItem[]
function CS.Barotrauma.Location.StoreInfo.CreateStock() end

function CS.Barotrauma.Location.StoreInfo.GeneratePriceModifier() end

function CS.Barotrauma.Location.StoreInfo.GenerateSpecials() end

---@param item CS.Barotrauma.ItemPrefab
---@param priceInfo CS.Barotrauma.PriceInfo
---@param considerDailySpecials? boolean
---@return integer
function CS.Barotrauma.Location.StoreInfo.GetAdjustedItemBuyPrice(item, priceInfo, considerDailySpecials) end

---@param item CS.Barotrauma.ItemPrefab
---@param priceInfo CS.Barotrauma.PriceInfo
---@param considerRequestedGoods? boolean
---@return integer
function CS.Barotrauma.Location.StoreInfo.GetAdjustedItemSellPrice(item, priceInfo, considerRequestedGoods) end

---@return CS.Barotrauma.Identifier
function CS.Barotrauma.Location.StoreInfo.GetMerchantOrLocationFactionIdentifier() end

---@private
---@param item CS.Barotrauma.ItemPrefab
---@param priceInfo CS.Barotrauma.PriceInfo
---@return number
function CS.Barotrauma.Location.StoreInfo.GetPluginBuyPriceMultiplier(item, priceInfo) end

---@param buying boolean
---@return number
function CS.Barotrauma.Location.StoreInfo.GetReputationModifier(buying) end

---@param item CS.Barotrauma.ItemPrefab
---@param priceInfo CS.Barotrauma.PriceInfo
---@return boolean
function CS.Barotrauma.Location.StoreInfo.IsMarkedUp(item, priceInfo) end

---@param priceInfo CS.Barotrauma.PriceInfo
---@return boolean
function CS.Barotrauma.Location.StoreInfo.MeetsPurchaseRequirements(priceInfo) end

---@private
---@param storeKey CS.Barotrauma.Identifier
---@return CS.Barotrauma.Identifier[]
function CS.Barotrauma.Location.StoreInfo.ParseStoreIdentifiers(storeKey) end

---@param items CS.Barotrauma.PurchasedItem[]
function CS.Barotrauma.Location.StoreInfo.RemoveStock(items) end

---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.Location.StoreInfo.Save() end

---@param factionIdentifier CS.Barotrauma.Identifier
function CS.Barotrauma.Location.StoreInfo.SetMerchantFaction(factionIdentifier) end

---@return string
function CS.Barotrauma.Location.StoreInfo.ToString() end

---@param item CS.Barotrauma.ItemPrefab
---@return boolean
---@return CS.Barotrauma.PriceInfo
function CS.Barotrauma.Location.StoreInfo.TryOverridePriceInfo(item) end

---@class CS.Barotrauma.Location.TakenItem
---@field Identifier CS.Barotrauma.Identifier
---@field ModuleIndex integer
---@field OriginalContainerIndex integer
---@field OriginalID integer
---@overload fun(item: CS.Barotrauma.Item): CS.Barotrauma.Location.TakenItem
---@overload fun(identifier: CS.Barotrauma.Identifier, originalID: integer, originalContainerIndex: integer, moduleIndex: integer): CS.Barotrauma.Location.TakenItem
CS.Barotrauma.Location.TakenItem = {}

---@param obj CS.Barotrauma.Location.TakenItem
---@return boolean
function CS.Barotrauma.Location.TakenItem.IsEqual(obj) end

---@param item CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.Location.TakenItem.Matches(item) end

---@class CS.Barotrauma.LocationConnection
--- Missions that take place in this level, originating from the location at either side.
---@field AvailableMissions fun(): CS.Barotrauma.Mission
---@field CenterPos CS.Microsoft.Xna.Framework.Vector2
---@field Length number
---@field LevelData CS.Barotrauma.LevelData
---@field Locations CS.Barotrauma.Location[]
---@field Biome CS.Barotrauma.Biome
---@field CrackSegments CS.Microsoft.Xna.Framework.Vector2[][]
---@field Difficulty number
---@field Locked boolean
---@field Passed boolean
---@overload fun(location1: CS.Barotrauma.Location, location2: CS.Barotrauma.Location): CS.Barotrauma.LocationConnection
CS.Barotrauma.LocationConnection = {}

---@param location CS.Barotrauma.Location
---@return CS.Barotrauma.Location
function CS.Barotrauma.LocationConnection.OtherLocation(location) end

---@class CS.Barotrauma.LocationType: CS.Barotrauma.PrefabWithUintIdentifier
--- Can this location type be used in the random, non-campaign levels that don't take place in any specific zone
---@field AllowInRandomLevels boolean
---@field BiomeGate CS.Barotrauma.LocationType.BiomeGateSetting
---@field DailySpecialPriceModifier number
--- Default number of daily specials in stores. Defaults to 1. Can be overridden by the Store definition.
---@field DailySpecialsCount integer
---@field DescriptionInRadiation CS.Barotrauma.Identifier
--- Used as criteria for validating if a given event set is suitable for this locationType. For example, if set to "city", events that appear in "city" type locations can also appear here (in addition to events configured to be suitable specifically for this location type).
---@field EventLocationType CS.Barotrauma.Identifier
--- If set, forces the location to be assigned to this faction. Set to "None" if you don't want the location to be assigned to any faction.
---@field Faction CS.Barotrauma.Identifier
---@field ForceAsStartOutpost boolean
--- Does this location type by default have any hireable characters? Note that the faction the location belongs to might offer some hires on top of this. Use HasHireableCharacters unless you want to specifically exclude the faction-specific hires.
---@field HasHireableCharacters boolean
---@field HasOutpost boolean
--- If set to true, only event sets that explicitly define this location type in LocationTypeIdentifiers can be selected at this location. Defaults to false.
---@field IgnoreGenericEvents boolean
--- When unlocking a mission, the destination is chosen semi-randomly, preferring paths with less missions, and paths that lead further on the map. This can be used to increase/decrease the preference of choosing a path leading to this location type. Used as a multiplier for the weights of the paths (e.g. 10 would mean the path is x10 more likely to be selected).
---@field MissionDestinationPreferability number
---@field NameFormats fun(): string
---@field RadiationSprite CS.Barotrauma.Sprite
---@field ReplaceInRadiation CS.Barotrauma.Identifier
---@field RequestGoodBuyPriceModifier number
---@field RequestGoodPriceModifier number
--- Default number of requested goods in stores. Defaults to 1. Can be overridden by the Store definition.
---@field RequestedGoodsCount integer
--- If set, forces the location to be assigned to this secondary faction. Set to "None" if you don't want the location to be assigned to any secondary faction.
---@field SecondaryFaction CS.Barotrauma.Identifier
--- Should submarines that can be sold by any faction (= submarines without any SoldByFaction restrictions) be sellable at this location type?
---@field SellSubmarinesSoldByAnyFaction boolean
---@field ShipyardPriceMultiplier number
--- If enabled, an indicator (icon and an arrow pointing towards the location) will be shown on the map when the location is off-screen. Defaults to false.
---@field ShowOffScreenIndicator boolean
---@field Sprite CS.Barotrauma.Sprite
---@field SpriteColor CS.Microsoft.Xna.Framework.Color
---@field StoreBuyPriceModifier number
---@field StoreInitialBalance integer
---@field StoreMaxReputationModifier number
---@field StoreMinReputationModifier number
--- In percentages
---@field StorePriceModifierRange integer
---@field StoreSellPriceModifier number
--- Can be used to make the submarine tiers available from the given location type also available from this location type. For example, if set to "city", submarine tiers that can be purchased from the "city" type locations can also be purchased from here.
---@field SubmarineTierLocationType CS.Barotrauma.Identifier
--- When unlocking a mission, the destination is chosen semi-randomly, preferring paths with less missions, and paths that lead further on the map. This can be used to ensure at least one mission is unlocked on the path leading to this location type, even if it requires backtracking.
---@field TryToGuaranteeAsMissionDestination boolean
--- If set, outpost modules configured to be suitable for the specified location type can also be used in this type of location.
---@field UseOutpostModulesOfLocationType CS.Barotrauma.Identifier
---@field UsePortraitInRandomLoadingScreens boolean
--- Should automatic docking always be refused when approaching the outpost in this location?
---@field AlwaysRefuseAutoDocking boolean
---@field AreaSettings CS.Barotrauma.LocationType.AreaSettingData[]
--- Custom text displayed when auto docking is refused in this location.
---@field AutoDockingRefuseText string
--- Can be used to make the location type use the same background music tracks as another location type.
---@field BackgroundMusicLocationType CS.Barotrauma.Identifier
---@field BeaconStationChance number
---@field CanChangeTo CS.Barotrauma.LocationTypeChange[]
---@field ConfigElement CS.Barotrauma.ContentXElement
---@field Description CS.Barotrauma.LocalizedString
--- If set, the type of the location can never be changed (e.g. by missions, events, or a player claiming the outpost)
---@field DisallowLocationTypeChanges boolean
--- Forces all locations of this LocationType to use the given name. Can either be a text tag or the actual name.
---@field ForceLocationName CS.Barotrauma.Identifier
--- Identifiers of the stores that a location of this type is forced to have. Can be used to allow stores that are normally not available in this location type, in case there's e.g. ways for events to spawn some special merchants in the location, without that merchant being present in the outpost generation parameters.
---@field ForcedStoreIdentifiers CS.Barotrauma.Identifier[]
---@field HideEntitySubcategories string[]
--- What percentage of the default population must be alive before killed characters stop being replaced and the outpost starts a countdown to being abandoned?
---@field InsufficientPopulationThreshold number
--- Is this location type considered valid for e.g. events and missions that should be available in "any outpost"?
---@field IsValidForAnyOutpostEventOrMission boolean
---@field MissionIdentifiers CS.Barotrauma.Identifier[]
---@field MissionTags CS.Barotrauma.Identifier[]
---@field Name CS.Barotrauma.LocalizedString
---@field OutpostTeam CS.Barotrauma.CharacterTeamType
--- Should automatic docking be refused when entering this type of outpost for the first time?
---@field RefuseAutoDockingOnFirstVisit boolean
--- How many world steps it takes until killed characters are replaced with new ones?
---@field ReplaceKilledCharactersAfter integer
---@field ShowSonarMarker boolean
---@field private forceOutpostGenerationParamsIdentifier CS.Barotrauma.Identifier
---@field private hireableJobs CS.System.ValueTuple<CS.Barotrauma.Identifier, number, boolean>[]
---@field private nameFormatLanguage CS.Barotrauma.LanguageIdentifier
---@field private nameFormats string[] | nil
---@field private nameIdentifiers CS.Barotrauma.Identifier[] | nil
---@field private portraits CS.Barotrauma.Sprite[]
---@field private rawNames string[]
---@field private totalHireableWeight number
---@field Prefabs fun(): CS.Barotrauma.LocationType
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.LocationTypesFile): CS.Barotrauma.LocationType
CS.Barotrauma.LocationType = {}

function CS.Barotrauma.LocationType.Dispose() end

---@return CS.Barotrauma.OutpostGenerationParams
function CS.Barotrauma.LocationType.GetForcedOutpostGenerationParams() end

---@return fun(): CS.Barotrauma.JobPrefab
function CS.Barotrauma.LocationType.GetHireablesMissingFromCrew() end

---@param randomSeed integer
---@return CS.Barotrauma.Sprite
function CS.Barotrauma.LocationType.GetPortrait(randomSeed) end

---@return CS.Barotrauma.JobPrefab
function CS.Barotrauma.LocationType.GetRandomHireable() end

---@param rand CS.System.Random
---@param existingLocations fun(): CS.Barotrauma.Location
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.LocationType.GetRandomNameId(rand, existingLocations) end

---@param rand CS.System.Random
---@param existingLocations fun(): CS.Barotrauma.Location
---@return string
function CS.Barotrauma.LocationType.GetRandomRawName(rand, existingLocations) end

---@return boolean
function CS.Barotrauma.LocationType.HasCounts() end

---@param zone integer | nil
---@param biomeIdentifier CS.Barotrauma.Identifier | nil
---@return boolean
function CS.Barotrauma.LocationType.IsValidForZoneOrBiome(zone, biomeIdentifier) end

---@param rand CS.System.Random
---@param zone integer | nil
---@param biomeId CS.Barotrauma.Identifier | nil
---@param requireOutpost? boolean
---@param predicate fun(arg: CS.Barotrauma.LocationType): boolean
---@return CS.Barotrauma.LocationType
function CS.Barotrauma.LocationType.Random(rand, zone, biomeId, requireOutpost, predicate) end

---@return string
function CS.Barotrauma.LocationType.ToString() end

---@class CS.Barotrauma.LocationType.AreaSettingData
---@field Commonness number
---@field DesiredPosition number | nil
---@field HasCounts boolean
---@field HasValidData boolean
---@field MaxCount integer | nil
---@field MinCount integer | nil
CS.Barotrauma.LocationType.AreaSettingData = {}

---@param zone integer | nil
---@param biomeId CS.Barotrauma.Identifier | nil
---@return boolean
function CS.Barotrauma.LocationType.AreaSettingData.Matches(zone, biomeId) end

---@param biomeIdentifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.LocationType.AreaSettingData.MatchesBiome(biomeIdentifier) end

---@param map CS.Barotrauma.Map
---@param location CS.Barotrauma.Location
---@return boolean
function CS.Barotrauma.LocationType.AreaSettingData.MatchesLocation(map, location) end

---@param locationTypeCount CS.Barotrauma.MapLocationTypeGenerator.LocationTypeCount
---@return boolean
function CS.Barotrauma.LocationType.AreaSettingData.MatchesRemainingCount(locationTypeCount) end

---@param zoneIndex integer
---@return boolean
function CS.Barotrauma.LocationType.AreaSettingData.MatchesZone(zoneIndex) end

---@enum CS.Barotrauma.LocationType.BiomeGateSetting
CS.Barotrauma.LocationType.BiomeGateSetting = {
    Allow = 0,
    Deny = 1,
    Force = 2,
}

---@class CS.Barotrauma.LocationTypeChange
---@field ChangeToType CS.Barotrauma.Identifier
--- The location can't change it's type for this many turns after this location type changes occurs
---@field CooldownAfterChange integer
---@field CurrentType CS.Barotrauma.Identifier
--- The change can't happen if there's one or more of the given types of locations near this one
---@field DisallowedAdjacentLocations CS.Barotrauma.Identifier[]
--- How close the location needs to be to one of the DisallowedAdjacentLocations for the change to be disabled
---@field DisallowedProximity integer
--- Modifiers that adjust the base Probability of the ChangeTo. NOTE: Applied in the order they're defined in the XML, which matters especially when mixing Add and Multiply
---@field Modifiers fun(): CS.Barotrauma.LocationTypeChange.Modifier
--- Base probability per world step for the location to change. Can be further modified by child Modifier elements.
---@field Probability number
---@field RequireDiscovered boolean
--- If a type change is triggered, a value is randomly chosen within this range and the change is delayed for that many world steps.
---@field RequiredDurationRange CS.Microsoft.Xna.Framework.Point
---@field private messageTag string
---@field private requireChangeMessages boolean
--- Hard requirements for the location type change to occur.
---@field private requirements CS.Barotrauma.LocationTypeChange.Modifier
---@overload fun(currentType: CS.Barotrauma.Identifier, element: CS.Barotrauma.ContentXElement, requireChangeMessages: boolean, parentDebugName: string, defaultProbability?: number): CS.Barotrauma.LocationTypeChange
CS.Barotrauma.LocationTypeChange = {}

---@param location CS.Barotrauma.Location
---@return number
function CS.Barotrauma.LocationTypeChange.DetermineProbability(location) end

---@param faction CS.Barotrauma.Faction
---@return fun(): string
function CS.Barotrauma.LocationTypeChange.GetMessages(faction) end

---@class CS.Barotrauma.LocationTypeChange.Modifier
---@field Function CS.Barotrauma.LocationTypeChange.Modifier.FunctionType
---@field MaxPopulation number
---@field MinPopulation number
---@field ProbabilityModifier number
---@field ProximityProbabilityIncrease number
---@field RequireBeaconStation boolean
---@field RequireHuntingGrounds boolean
---@field RequiredLocations CS.Barotrauma.Identifier[]
---@field RequiredProximity integer
---@field RequiredProximityForProbabilityIncrease integer
---@overload fun(element: CS.Barotrauma.ContentXElement, change: CS.Barotrauma.LocationTypeChange, parentDebugName: string, isRootElement?: boolean): CS.Barotrauma.LocationTypeChange.Modifier
CS.Barotrauma.LocationTypeChange.Modifier = {}

---@param startLocation CS.Barotrauma.Location
---@param distance integer
---@return boolean
function CS.Barotrauma.LocationTypeChange.Modifier.AnyWithinDistance(startLocation, distance) end

---@return boolean
function CS.Barotrauma.LocationTypeChange.Modifier.HasAnyNearbyLocationRequirements() end

---@private
---@param element CS.Barotrauma.ContentXElement
---@return boolean
function CS.Barotrauma.LocationTypeChange.Modifier.HasProbabilityAttribute(element) end

---@param connection CS.Barotrauma.LocationConnection
---@return boolean
function CS.Barotrauma.LocationTypeChange.Modifier.MatchesConnection(connection) end

---@param location CS.Barotrauma.Location
---@return boolean
function CS.Barotrauma.LocationTypeChange.Modifier.MatchesLocation(location) end

---@enum CS.Barotrauma.LocationTypeChange.Modifier.FunctionType
CS.Barotrauma.LocationTypeChange.Modifier.FunctionType = {
    Add = 0,
    Multiply = 1,
}

---@class CS.Barotrauma.LocationTypesFile: CS.Barotrauma.GenericPrefabFile<CS.Barotrauma.LocationType>
---@field protected Prefabs fun(): CS.Barotrauma.LocationType
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.LocationTypesFile
CS.Barotrauma.LocationTypesFile = {}

---@protected
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.LocationType
function CS.Barotrauma.LocationTypesFile.CreatePrefab(element) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.LocationTypesFile.MatchesPlural(identifier) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.LocationTypesFile.MatchesSingular(identifier) end

---@enum CS.Barotrauma.LosMode
CS.Barotrauma.LosMode = {
    None = 0,
    Transparent = 1,
    Opaque = 2,
}

---@class CS.Barotrauma.LowerLString: CS.Barotrauma.LocalizedString
---@field Loaded boolean
---@field UsingDefaultLanguageAsFallback boolean
---@field private nestedStr CS.Barotrauma.LocalizedString
---@operator len: integer
---@overload fun(nestedStr: CS.Barotrauma.LocalizedString): CS.Barotrauma.LowerLString
CS.Barotrauma.LowerLString = {}

function CS.Barotrauma.LowerLString.RetrieveValue() end

---@class CS.Barotrauma.LuaByte
---@field Value integer
---@overload fun(v: number): CS.Barotrauma.LuaByte
---@overload fun(v: string, radix?: integer): CS.Barotrauma.LuaByte
CS.Barotrauma.LuaByte = {}

---@return string
function CS.Barotrauma.LuaByte.ToString() end

---@class CS.Barotrauma.LuaConverters
---@field private _luaScriptManagementService CS.Barotrauma.LuaCs.ILuaScriptManagementService
---@overload fun(luaScriptManagementService: CS.Barotrauma.LuaCs.ILuaScriptManagementService): CS.Barotrauma.LuaConverters
CS.Barotrauma.LuaConverters = {}

---@private
---@param __function__ any
---@param ... any
---@return CS.MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaConverters.Call(__function__, ...) end

---@private
function CS.Barotrauma.LuaConverters.RegisterAction() end

function CS.Barotrauma.LuaConverters.RegisterLuaConverters() end

---@private
---@generic T1
---@generic T2
---@param generic0 userdata
---@param generic1 userdata
function CS.Barotrauma.LuaConverters.RegisterEither(generic0, generic1) end

---@private
---@generic T1
---@param generic0 userdata
---@overload fun(generic0: userdata, generic1: userdata)
---@overload fun(generic0: userdata, generic1: userdata, generic2: userdata, generic3: userdata, generic4: userdata)
function CS.Barotrauma.LuaConverters.RegisterFunc(generic0) end

---@private
---@generic T
---@param generic0 userdata
function CS.Barotrauma.LuaConverters.RegisterImmutableArray(generic0) end

---@private
---@generic T
---@param generic0 userdata
---@param dataType CS.MoonSharp.Interpreter.DataType
function CS.Barotrauma.LuaConverters.RegisterOption(generic0, dataType) end

---@alias CS.Barotrauma.LuaCsAction fun(args: any[])

---@class CS.Barotrauma.LuaCsConfig
---@overload fun(): CS.Barotrauma.LuaCsConfig
CS.Barotrauma.LuaCsConfig = {}

---@private
---@param types CS.System.Type[]
---@param type CS.System.Type
---@param elem CS.System.Xml.Linq.XElement
function CS.Barotrauma.LuaCsConfig.AddTypeAttr(types, type, elem) end

---@private
---@param types CS.System.Type[]
---@param elem CS.System.Xml.Linq.XElement
---@return CS.System.Type
function CS.Barotrauma.LuaCsConfig.GetTypeAttr(types, elem) end

---@private
---@param elem CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.LuaCsConfig.ValueType
function CS.Barotrauma.LuaCsConfig.GetValueType(elem) end

---@private
---@param typesElem CS.System.Xml.Linq.XElement
---@return CS.System.Type[]
function CS.Barotrauma.LuaCsConfig.LoadDocTypes(typesElem) end

---@private
---@param types CS.System.Type[]
---@param name string
---@param value any
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.LuaCsConfig.ParseObject(types, name, value) end

---@private
---@param types CS.System.Type[]
---@param elem CS.System.Xml.Linq.XElement
---@return any
function CS.Barotrauma.LuaCsConfig.ParseValue(types, elem) end

---@param file CS.System.IO.FileStream
---@param obj any
---@overload fun(path: string, obj: any)
function CS.Barotrauma.LuaCsConfig.Save(file, obj) end

---@private
---@param types fun(): CS.System.Type
---@return fun(): CS.System.Xml.Linq.XElement
function CS.Barotrauma.LuaCsConfig.SaveDocTypes(types) end

---@generic T
---@param generic0 userdata
---@param file CS.System.IO.FileStream
---@return T
---@overload fun(generic0: userdata, path: string): T
function CS.Barotrauma.LuaCsConfig.Load(generic0, file) end

---@enum CS.Barotrauma.LuaCsConfig.ValueType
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

---@alias CS.Barotrauma.LuaCsErrorHandler fun(ex: CS.System.Exception, origin: CS.Barotrauma.LuaCs.LuaCsMessageOrigin)

---@alias CS.Barotrauma.LuaCsExceptionHandler fun(ex: CS.System.Exception, origin: CS.Barotrauma.LuaCs.LuaCsMessageOrigin)

---@class CS.Barotrauma.LuaCsFile
---@field private SaveFolder string
---@field private ProhibitedWriteExtensions string[]
---@overload fun(): CS.Barotrauma.LuaCsFile
CS.Barotrauma.LuaCsFile = {}

---@param path string
---@return boolean
function CS.Barotrauma.LuaCsFile.CanReadFromPath(path) end

---@param path string
---@return boolean
function CS.Barotrauma.LuaCsFile.CanWriteToPath(path) end

---@param path string
---@return boolean
function CS.Barotrauma.LuaCsFile.CreateDirectory(path) end

---@param path string
function CS.Barotrauma.LuaCsFile.Delete(path) end

---@param path string
function CS.Barotrauma.LuaCsFile.DeleteDirectory(path) end

---@param sDir string
---@return string[]
function CS.Barotrauma.LuaCsFile.DirSearch(sDir) end

---@param path string
---@return boolean
function CS.Barotrauma.LuaCsFile.DirectoryExists(path) end

---@param path string
---@return boolean
function CS.Barotrauma.LuaCsFile.Exists(path) end

---@param path string
---@return string[]
function CS.Barotrauma.LuaCsFile.GetDirectories(path) end

---@param path string
---@return string[]
function CS.Barotrauma.LuaCsFile.GetFiles(path) end

---@private
---@param path string
---@return string
function CS.Barotrauma.LuaCsFile.GetFullPath(path) end

---@private
---@param fullPath string
---@param directory string
---@param includeSelf? boolean
---@return boolean
function CS.Barotrauma.LuaCsFile.IsInDirectory(fullPath, directory, includeSelf) end

---@param path string
---@param write? boolean
---@return boolean
function CS.Barotrauma.LuaCsFile.IsPathAllowedCsException(path, write) end

---@param path string
---@param write? boolean
---@param origin? CS.Barotrauma.LuaCs.LuaCsMessageOrigin
---@return boolean
function CS.Barotrauma.LuaCsFile.IsPathAllowedException(path, write, origin) end

---@param path string
---@param write? boolean
---@return boolean
function CS.Barotrauma.LuaCsFile.IsPathAllowedLuaException(path, write) end

---@param path string
---@param destination string
function CS.Barotrauma.LuaCsFile.Move(path, destination) end

---@param path string
---@return CS.System.IO.FileStream
function CS.Barotrauma.LuaCsFile.OpenRead(path) end

---@param path string
---@return CS.System.IO.FileStream
function CS.Barotrauma.LuaCsFile.OpenWrite(path) end

---@param path string
---@return string
function CS.Barotrauma.LuaCsFile.Read(path) end

---@param path string
---@param text string
function CS.Barotrauma.LuaCsFile.Write(path, text) end

---@alias CS.Barotrauma.LuaCsFunc fun(args: any[]): any

---@class CS.Barotrauma.LuaCsLogger
---@overload fun(): CS.Barotrauma.LuaCsLogger
CS.Barotrauma.LuaCsLogger = {}

---@param ex CS.System.Exception
---@param origin CS.Barotrauma.LuaCs.LuaCsMessageOrigin
function CS.Barotrauma.LuaCsLogger.HandleException(ex, origin) end

---@param message string
---@param color CS.Microsoft.Xna.Framework.Color | nil
---@param messageType? CS.Barotrauma.Networking.ServerLog.MessageType
function CS.Barotrauma.LuaCsLogger.Log(message, color, messageType) end

---@param message string
---@overload fun(message: string, origin: CS.Barotrauma.LuaCs.LuaCsMessageOrigin)
function CS.Barotrauma.LuaCsLogger.LogError(message) end

---@param message string
---@param serverColor CS.Microsoft.Xna.Framework.Color | nil
---@param clientColor CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.LuaCsLogger.LogMessage(message, serverColor, clientColor) end

---@alias CS.Barotrauma.LuaCsMessageLogger fun(message: string)

---@alias CS.Barotrauma.LuaCsPatch fun(self: any, args: table<string, any>): any

---@alias CS.Barotrauma.LuaCsPatchFunc fun(instance: any, ptable: CS.Barotrauma.LuaCs.LuaPatcherService.ParameterTable): CS.MoonSharp.Interpreter.DynValue

---@deprecated
---@class CS.Barotrauma.LuaCsPerformanceCounter
---@field MemoryUsage number
---@field EnablePerformanceCounter boolean
---@field HookElapsedTime table<string, table<string, number>>
---@field UpdateElapsedTime number
---@overload fun(): CS.Barotrauma.LuaCsPerformanceCounter
CS.Barotrauma.LuaCsPerformanceCounter = {}

---@param eventName string
---@param hookName string
---@param ticks integer
function CS.Barotrauma.LuaCsPerformanceCounter.SetHookElapsedTicks(eventName, hookName, ticks) end

---@class CS.Barotrauma.LuaCsSetup
---@field ConfigService CS.Barotrauma.LuaCs.IConfigService
---@field CsRunPolicyValue string
---@field CurrentRunState CS.Barotrauma.RunState
---@field DebugConsoleCommandVanillaIndex integer
---@field EventService CS.Barotrauma.LuaCs.IEventService
---@field Game CS.Barotrauma.LuaCs.LuaGame
---@field HideUserNamesInLogs boolean
---@field Hook CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook
---@field Instance CS.Barotrauma.LuaCsSetup
---@field IsCsEnabled boolean
---@field IsCsEnabledForSession boolean
---@field IsLuaSandboxDisabled boolean
---@field Logger CS.Barotrauma.LuaCs.ILoggerService
---@field Lua CS.MoonSharp.Interpreter.Script
---@field LuaScriptManagementService CS.Barotrauma.LuaCs.ILuaScriptManagementService
---@field Networking CS.Barotrauma.LuaCs.INetworkingService
---@field NetworkingService CS.Barotrauma.LuaCs.INetworkingService
---@field PackageManagementService CS.Barotrauma.LuaCs.IPackageManagementService
---@field PerformanceCounter CS.Barotrauma.LuaCsPerformanceCounter
---@field PerformanceCounterService CS.Barotrauma.PerformanceCounterService
---@field PluginManagementService CS.Barotrauma.LuaCs.IPluginManagementService
---@field PluginPackageManager CS.Barotrauma.LuaCs.IPluginManagementService
---@field Timer CS.Barotrauma.LuaCs.Compatibility.ILuaCsTimer
---@field UseCaching boolean
---@field private _csRunPolicy CS.Barotrauma.LuaCs.Data.ISettingList<string>
---@field private _disableLuaSandbox CS.Barotrauma.LuaCs.Data.ISettingBase<boolean>
---@field private _eventService CS.Barotrauma.LuaCs.IEventService
---@field private _game CS.Barotrauma.LuaCs.LuaGame
---@field private _hideUserNamesInLogs CS.Barotrauma.LuaCs.Data.ISettingBase<boolean>
---@field private _isCsEnabledForSession CS.Barotrauma.LuaCs.Data.ISettingBase<boolean>
---@field private _performanceCounterService CS.Barotrauma.PerformanceCounterService
---@field private _runState CS.Barotrauma.RunState
---@field private _runStateMachine CS.Barotrauma.LuaCs.StateMachine<CS.Barotrauma.RunState>
---@field private _servicesProvider CS.Barotrauma.LuaCs.IServicesProvider
---@field private _useCaching CS.Barotrauma.LuaCs.Data.ISettingBase<boolean>
---@field ClientAssemblyName string
---@field IsClient boolean
---@field IsServer boolean
---@field PackageName string
---@field ServerAssemblyName string
---@field private _luaCsSetup CS.Barotrauma.LuaCsSetup
---@overload fun(): CS.Barotrauma.LuaCsSetup
CS.Barotrauma.LuaCsSetup = {}

---@package
function CS.Barotrauma.LuaCsSetup.ApplyServerListVisibility() end

---@param __function__ any
---@param ... any
---@return CS.MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCsSetup.CallLuaFunction(__function__, ...) end

---@private
---@param onReadyToRun fun()
function CS.Barotrauma.LuaCsSetup.CheckReadyToRun(onReadyToRun) end

function CS.Barotrauma.LuaCsSetup.Dispose() end

---@private
function CS.Barotrauma.LuaCsSetup.DisposeLuaCsConfig() end

---@private
---@return CS.Barotrauma.ContentPackage[]
function CS.Barotrauma.LuaCsSetup.GetEnabledPackagesList() end

---@private
---@param enabledRegular CS.Barotrauma.ContentPackage[]
---@return CS.Barotrauma.ContentPackage[]
function CS.Barotrauma.LuaCsSetup.GetLuaCsEnabledPackagesList(enabledRegular) end

---@return CS.Barotrauma.ContentPackage
function CS.Barotrauma.LuaCsSetup.GetLuaCsPackage() end

---@package
---@param ex CS.System.Exception
---@param origin CS.Barotrauma.LuaCs.LuaCsMessageOrigin
function CS.Barotrauma.LuaCsSetup.HandleException(ex, origin) end

---@private
function CS.Barotrauma.LuaCsSetup.LoadLuaCsConfig() end

---@param package CS.Barotrauma.CorePackage
---@param regularPackages fun(): CS.Barotrauma.RegularPackage
function CS.Barotrauma.LuaCsSetup.OnEnabledPackageListChanged(package, regularPackages) end

function CS.Barotrauma.LuaCsSetup.OnReloadAllPackages() end

---@param screen CS.Barotrauma.Screen
function CS.Barotrauma.LuaCsSetup.OnScreenSelected(screen) end

---@param message any
function CS.Barotrauma.LuaCsSetup.PrintCsError(message) end

---@param message any
function CS.Barotrauma.LuaCsSetup.PrintCsMessage(message) end

---@param message any
function CS.Barotrauma.LuaCsSetup.PrintGenericError(message) end

---@param message any
function CS.Barotrauma.LuaCsSetup.PrintLuaError(message) end

---@package
---@param message any
function CS.Barotrauma.LuaCsSetup.PrintMessage(message) end

---@private
---@param packages CS.Barotrauma.ContentPackage[]
function CS.Barotrauma.LuaCsSetup.ProcessEnabledPackageChanges(packages) end

---@package
---@param luaCsPackage CS.Barotrauma.ContentPackage
---@return boolean
function CS.Barotrauma.LuaCsSetup.ReadHideFromServerListSetting(luaCsPackage) end

---@param targetRunState CS.Barotrauma.RunState
function CS.Barotrauma.LuaCsSetup.SetRunState(targetRunState) end

---@private
---@return CS.Barotrauma.LuaCs.IServicesProvider
function CS.Barotrauma.LuaCsSetup.SetupServicesProvider() end

---@private
---@return CS.Barotrauma.LuaCs.StateMachine<CS.Barotrauma.RunState>
function CS.Barotrauma.LuaCsSetup.SetupStateMachine() end

---@private
function CS.Barotrauma.LuaCsSetup.SubscribeToLuaCsEvents() end

---@class CS.Barotrauma.LuaCsSteam
---@field private itemsBeingDownloaded CS.Barotrauma.LuaCsSteam.WorkshopItemDownload[]
---@field private lastTimeChecked number
---@overload fun(): CS.Barotrauma.LuaCsSteam
CS.Barotrauma.LuaCsSteam = {}

---@private
---@param sourceDirName string
---@param destDirName string
---@param copySubDirs boolean
---@param overwriteExisting? boolean
function CS.Barotrauma.LuaCsSteam.CopyFolder(sourceDirName, destDirName, copySubDirs, overwriteExisting) end

---@param id string
---@param destination string
---@param callback fun(args: any[])
---@overload fun(item: CS.Steamworks.Ugc.Item, destination: string, callback: (fun(args: any[])))
function CS.Barotrauma.LuaCsSteam.DownloadWorkshopItem(id, destination, callback) end

---@private
---@param download CS.Barotrauma.LuaCsSteam.WorkshopItemDownload
---@param startDownload? boolean
function CS.Barotrauma.LuaCsSteam.DownloadWorkshopItemAsync(download, startDownload) end

---@param id string
---@param callback fun(args: any[])
function CS.Barotrauma.LuaCsSteam.GetWorkshopItem(id, callback) end

function CS.Barotrauma.LuaCsSteam.Update() end

---@class CS.Barotrauma.LuaCsSteam.WorkshopItemDownload
---@field Callback fun(args: any[])
---@field Destination string
---@field Item CS.Steamworks.Ugc.Item
---@overload fun(): CS.Barotrauma.LuaCsSteam.WorkshopItemDownload
CS.Barotrauma.LuaCsSteam.WorkshopItemDownload = {}

---@class CS.Barotrauma.LuaCsTimer
---@field IsDisposed boolean
---@field Time number
---@field private _eventService CS.Barotrauma.LuaCs.IEventService
---@field private _loggerService CS.Barotrauma.LuaCs.ILoggerService
---@field private timedActions CS.Barotrauma.LuaCsTimer.TimedAction[]
---@overload fun(eventService: CS.Barotrauma.LuaCs.IEventService, loggerService: CS.Barotrauma.LuaCs.ILoggerService): CS.Barotrauma.LuaCsTimer
CS.Barotrauma.LuaCsTimer = {}

---@private
---@param timedAction CS.Barotrauma.LuaCsTimer.TimedAction
function CS.Barotrauma.LuaCsTimer.AddTimer(timedAction) end

function CS.Barotrauma.LuaCsTimer.Clear() end

function CS.Barotrauma.LuaCsTimer.Dispose() end

---@return number
function CS.Barotrauma.LuaCsTimer.GetTime() end

---@param action fun(args: any[])
function CS.Barotrauma.LuaCsTimer.NextFrame(action) end

---@param fixedDeltaTime number
function CS.Barotrauma.LuaCsTimer.OnUpdate(fixedDeltaTime) end

---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCsTimer.Reset() end

---@private
function CS.Barotrauma.LuaCsTimer.SubscribeToEvents() end

---@param action fun(args: any[])
---@param millisecondDelay integer
function CS.Barotrauma.LuaCsTimer.Wait(action, millisecondDelay) end

---@class CS.Barotrauma.LuaCsTimer.TimedAction
---@field Action fun(args: any[])
---@field ExecutionTime number
---@overload fun(action: (fun(args: any[])), delayMs: integer): CS.Barotrauma.LuaCsTimer.TimedAction
CS.Barotrauma.LuaCsTimer.TimedAction = {}

---@class CS.Barotrauma.LuaCsTimer.TimerComparer
---@overload fun(): CS.Barotrauma.LuaCsTimer.TimerComparer
CS.Barotrauma.LuaCsTimer.TimerComparer = {}

---@param timedAction1 CS.Barotrauma.LuaCsTimer.TimedAction
---@param timedAction2 CS.Barotrauma.LuaCsTimer.TimedAction
---@return integer
function CS.Barotrauma.LuaCsTimer.TimerComparer.Compare(timedAction1, timedAction2) end

---@class CS.Barotrauma.LuaDouble
---@field Value number
---@overload fun(v: number): CS.Barotrauma.LuaDouble
---@overload fun(v: string): CS.Barotrauma.LuaDouble
CS.Barotrauma.LuaDouble = {}

---@return string
function CS.Barotrauma.LuaDouble.ToString() end

---@class CS.Barotrauma.LuaInt16
---@field Value integer
---@overload fun(v: number): CS.Barotrauma.LuaInt16
---@overload fun(v: string, radix?: integer): CS.Barotrauma.LuaInt16
CS.Barotrauma.LuaInt16 = {}

---@return string
function CS.Barotrauma.LuaInt16.ToString() end

---@class CS.Barotrauma.LuaInt32
---@field Value integer
---@overload fun(v: number): CS.Barotrauma.LuaInt32
---@overload fun(v: string, radix?: integer): CS.Barotrauma.LuaInt32
CS.Barotrauma.LuaInt32 = {}

---@return string
function CS.Barotrauma.LuaInt32.ToString() end

---@class CS.Barotrauma.LuaInt64
---@field Value integer
---@overload fun(v: number): CS.Barotrauma.LuaInt64
---@overload fun(lo: number, hi: number): CS.Barotrauma.LuaInt64
---@overload fun(v: string, radix?: integer): CS.Barotrauma.LuaInt64
CS.Barotrauma.LuaInt64 = {}

---@return string
function CS.Barotrauma.LuaInt64.ToString() end

---@class CS.Barotrauma.LuaPlatformAccessor: CS.MoonSharp.Interpreter.Platforms.PlatformAccessorBase
---@overload fun(): CS.Barotrauma.LuaPlatformAccessor
CS.Barotrauma.LuaPlatformAccessor = {}

---@param content string
function CS.Barotrauma.LuaPlatformAccessor.DefaultPrint(content) end

---@param module CS.MoonSharp.Interpreter.CoreModules
---@return CS.MoonSharp.Interpreter.CoreModules
function CS.Barotrauma.LuaPlatformAccessor.FilterSupportedCoreModules(module) end

---@param envvarname string
---@return string
function CS.Barotrauma.LuaPlatformAccessor.GetEnvironmentVariable(envvarname) end

---@return string
function CS.Barotrauma.LuaPlatformAccessor.GetPlatformNamePrefix() end

---@param type CS.MoonSharp.Interpreter.Platforms.StandardFileType
---@return CS.System.IO.Stream
function CS.Barotrauma.LuaPlatformAccessor.IO_GetStandardStream(type) end

---@return string
function CS.Barotrauma.LuaPlatformAccessor.IO_OS_GetTempFilename() end

---@param filename string
---@param encoding CS.System.Text.Encoding
---@param mode string
---@return CS.System.IO.Stream
function CS.Barotrauma.LuaPlatformAccessor.IO_OpenFile(filename, encoding, mode) end

---@param cmdline string
---@return integer
function CS.Barotrauma.LuaPlatformAccessor.OS_Execute(cmdline) end

---@param exitCode integer
function CS.Barotrauma.LuaPlatformAccessor.OS_ExitFast(exitCode) end

---@param file string
function CS.Barotrauma.LuaPlatformAccessor.OS_FileDelete(file) end

---@param file string
---@return boolean
function CS.Barotrauma.LuaPlatformAccessor.OS_FileExists(file) end

---@param src string
---@param dst string
function CS.Barotrauma.LuaPlatformAccessor.OS_FileMove(src, dst) end

---@param mode string
---@return CS.System.IO.FileAccess
function CS.Barotrauma.LuaPlatformAccessor.ParseFileAccess(mode) end

---@param mode string
---@return CS.System.IO.FileMode
function CS.Barotrauma.LuaPlatformAccessor.ParseFileMode(mode) end

---@class CS.Barotrauma.LuaRequire
---@field private loadedModules table<string, CS.MoonSharp.Interpreter.DynValue>
---@field private lua CS.MoonSharp.Interpreter.Script
---@overload fun(): CS.Barotrauma.LuaRequire
CS.Barotrauma.LuaRequire = {}

---@private
---@param moduleName string
---@param environment CS.MoonSharp.Interpreter.Table
---@param returnValue CS.MoonSharp.Interpreter.DynValue
---@return nil
---@return CS.MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaRequire.ExecuteModule(moduleName, environment, returnValue) end

---@private
---@param contentPackagePath string
---@return string
function CS.Barotrauma.LuaRequire.FixContentPackagePath(contentPackagePath) end

---@private
---@param path string
---@return string
---@overload fun(moduleName: string, environment: CS.MoonSharp.Interpreter.Table): string
function CS.Barotrauma.LuaRequire.GetContentPackagePath(path) end

---@private
---@param moduleName string
---@param returnValue CS.MoonSharp.Interpreter.DynValue
---@return boolean
---@return CS.MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaRequire.GetExistingReturnValue(moduleName, returnValue) end

---@param moduleName string
---@param globalContext CS.MoonSharp.Interpreter.Table
---@return CS.MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaRequire.Require(moduleName, globalContext) end

---@private
---@param moduleName string
---@param returnValue CS.MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaRequire.SaveReturnValue(moduleName, returnValue) end

---@class CS.Barotrauma.LuaSByte
---@field Value integer
---@overload fun(v: number): CS.Barotrauma.LuaSByte
---@overload fun(v: string, radix?: integer): CS.Barotrauma.LuaSByte
CS.Barotrauma.LuaSByte = {}

---@return string
function CS.Barotrauma.LuaSByte.ToString() end

---@class CS.Barotrauma.LuaSingle
---@field Value number
---@overload fun(v: number): CS.Barotrauma.LuaSingle
---@overload fun(v: string): CS.Barotrauma.LuaSingle
CS.Barotrauma.LuaSingle = {}

---@return string
function CS.Barotrauma.LuaSingle.ToString() end

---@class CS.Barotrauma.LuaUInt16
---@field Value integer
---@overload fun(v: number): CS.Barotrauma.LuaUInt16
---@overload fun(v: string, radix?: integer): CS.Barotrauma.LuaUInt16
CS.Barotrauma.LuaUInt16 = {}

---@return string
function CS.Barotrauma.LuaUInt16.ToString() end

---@class CS.Barotrauma.LuaUInt32
---@field Value integer
---@overload fun(v: number): CS.Barotrauma.LuaUInt32
---@overload fun(v: string, radix?: integer): CS.Barotrauma.LuaUInt32
CS.Barotrauma.LuaUInt32 = {}

---@return string
function CS.Barotrauma.LuaUInt32.ToString() end

---@class CS.Barotrauma.LuaUInt64
---@field Value string
---@overload fun(v: number): CS.Barotrauma.LuaUInt64
---@overload fun(lo: number, hi: number): CS.Barotrauma.LuaUInt64
---@overload fun(v: string, radix?: integer): CS.Barotrauma.LuaUInt64
CS.Barotrauma.LuaUInt64 = {}

---@return string
function CS.Barotrauma.LuaUInt64.ToString() end

--- Mersenne Twister based random
---@class CS.Barotrauma.MTRandom: CS.System.Random
---@field private mag01 integer[]
---@field private mt integer[]
---@field private mti integer
---@field private LOWER_MASK integer
---@field private M integer
---@field private MATRIX_A integer
---@field private N integer
---@field private TEMPER1 integer
---@field private TEMPER2 integer
---@field private TEMPER3 integer
---@field private TEMPER4 integer
---@field private TEMPER5 integer
---@field private TEMPER6 integer
---@field private UPPER_MASK integer
---@field private c_realUnitInt number
---@overload fun(): CS.Barotrauma.MTRandom
---@overload fun(seed: integer): CS.Barotrauma.MTRandom
CS.Barotrauma.MTRandom = {}

---@private
function CS.Barotrauma.MTRandom.GenRandAll() end

--- (Re)initialize this instance with provided 32 bit seed
---@private
---@param seed integer
function CS.Barotrauma.MTRandom.Initialize(seed) end

--- Generates a random value that is greater or equal than 0 and less than Int32.MaxValue
---@return integer
---@overload fun(maxValue: integer): integer
---@overload fun(minValue: integer, maxValue: integer): integer
function CS.Barotrauma.MTRandom.Next() end

---@param buffer integer[]
---@overload fun()
function CS.Barotrauma.MTRandom.NextBytes(buffer) end

--- Returns random value larger or equal to 0.0 and less than 1.0
---@return number
function CS.Barotrauma.MTRandom.NextDouble() end

--- Generates a random value greater or equal than 0 and less or equal than Int32.MaxValue (inclusively)
---@return integer
function CS.Barotrauma.MTRandom.NextInt32() end

--- Generates a random value from UInt32.MinValue to UInt32.MaxValue, inclusively
---@private
---@return integer
function CS.Barotrauma.MTRandom.NextUInt32() end

---@class CS.Barotrauma.MalfunctionEvent: CS.Barotrauma.Event
---@field private decreaseConditionAmount number
---@field private duration number
---@field private maxItemAmount integer
---@field private minItemAmount integer
---@field private targetItemIdentifiers CS.Barotrauma.Identifier[]
---@field private targetItems CS.Barotrauma.Item[]
---@field private timer number
---@overload fun(prefab: CS.Barotrauma.EventPrefab, seed: integer): CS.Barotrauma.MalfunctionEvent
CS.Barotrauma.MalfunctionEvent = {}

---@protected
---@param parentSet CS.Barotrauma.EventSet
function CS.Barotrauma.MalfunctionEvent.InitEventSpecific(parentSet) end

---@return string
function CS.Barotrauma.MalfunctionEvent.ToString() end

---@param deltaTime number
function CS.Barotrauma.MalfunctionEvent.Update(deltaTime) end

---@class CS.Barotrauma.Map
---@field Connections CS.Barotrauma.LocationConnection[]
---@field CurrentLocation CS.Barotrauma.Location
---@field CurrentLocationIndex integer
---@field EndLocations fun(): CS.Barotrauma.Location
---@field GenerationParams CS.Barotrauma.MapGenerationParams
---@field Height integer
---@field LocationToTeleportTo CS.Barotrauma.Location
---@field Locations CS.Barotrauma.Location[]
---@field OrderedBiomes fun(): CS.Barotrauma.Biome
---@field Seed string
---@field SelectedConnection CS.Barotrauma.LocationConnection
---@field SelectedLocation CS.Barotrauma.Location
---@field SelectedLocationIndex integer
---@field StartLocation CS.Barotrauma.Location
---@field Width integer
---@field WorldStepCount integer
---@field AllowDebugTeleport boolean
--- From -> To
---@field OnLocationChanged CS.Barotrauma.NamedEvent<CS.Barotrauma.Map.LocationChangeInfo>
---@field OnLocationSelected fun(arg1: CS.Barotrauma.Location, arg2: CS.Barotrauma.LocationConnection)
---@field OnMissionsSelected fun(arg1: CS.Barotrauma.LocationConnection, arg2: (fun(): CS.Barotrauma.Mission))
---@field Radiation CS.Barotrauma.Radiation
---@field private _orderedBiomes fun(): CS.Barotrauma.Biome
---@field private endLocations CS.Barotrauma.Location[]
---@field private furthestDiscoveredLocation CS.Barotrauma.Location
---@field private generationParams CS.Barotrauma.MapGenerationParams
--- Discovered location = location that's visible on the map, not necessarily visited. Locations can be discovered by e.g. a mission unlocking in some remote location.
---@field private locationsDiscovered CS.Barotrauma.Location[]
--- Visited location = a location the player has either actually visited, or a "remotely visited" location.
---@field private locationsVisited CS.Barotrauma.Location[]
--- Locations that have been marked as visited without the players actually going there (e.g. reached by an expedition). Subset of locationsVisited. Removed from here when the players visit the location themselves.
---@field private locationsVisitedRemotely fun(): CS.Barotrauma.Location
---@field private trackedLocationDiscoveryAndVisitOrder boolean
---@overload fun(settings: CS.Barotrauma.CampaignSettings): CS.Barotrauma.Map
---@overload fun(campaign: CS.Barotrauma.CampaignMode, element: CS.System.Xml.Linq.XElement): CS.Barotrauma.Map
---@overload fun(campaign: CS.Barotrauma.CampaignMode, seed: string): CS.Barotrauma.Map
CS.Barotrauma.Map = {}

---@private
---@param lt CS.Barotrauma.LocationType
---@return boolean
function CS.Barotrauma.Map.AllowAsBiomeGate(lt) end

--- Assign biomes for the connections between locations, ad for the locations that don't yet have a biome assigned.
---@private
---@param rand CS.System.Random
function CS.Barotrauma.Map.AssignBiomes(rand) end

--- Assigns the correct outpost generation parameters to the end locations. Also checks and ensures that all of them are correctly assigned to the end biome, and have a location type that can be generated in the end biome. Strangely shaped custom maps may sometimes generate in a way that there aren't enough locations in the last biome to assign as the end locations, and we may end up choosing locations in the second-to-last biome instead - let's correct that here.
---@private
---@param campaign CS.Barotrauma.CampaignMode
function CS.Barotrauma.Map.AssignEndLocationLevelData(campaign) end

---@param connection CS.Barotrauma.LocationConnection
---@param campaign CS.Barotrauma.CampaignMode
---@return number
function CS.Barotrauma.Map.CalculateDifficultyForConnection(connection, campaign) end

---@param location CS.Barotrauma.Location
---@param campaign CS.Barotrauma.CampaignMode
---@return number
function CS.Barotrauma.Map.CalculateDifficultyForLocation(location, campaign) end

---@private
---@param mapPosition number
---@param campaign CS.Barotrauma.CampaignMode
---@param biome CS.Barotrauma.Biome
---@return number
function CS.Barotrauma.Map.CalculateDifficultyForMapPosition(mapPosition, campaign, biome) end

--- Changes the type of a location. Can be used by plugins to change location types.
---@private
---@param campaign CS.Barotrauma.CampaignMode
---@param location CS.Barotrauma.Location
---@param change CS.Barotrauma.LocationTypeChange
---@return boolean
---@overload fun(campaign: CS.Barotrauma.CampaignMode, location: CS.Barotrauma.Location, newType: CS.Barotrauma.LocationType, cooldownAfterChange?: integer): boolean
function CS.Barotrauma.Map.ChangeLocationType(campaign, location, change) end

function CS.Barotrauma.Map.CheckForErrors() end

--- Clears the history of discovered and visited locations. Used when loading a save file to reset the state before applying the saved data, and when resetting the campaign map after finishing the campaign.
function CS.Barotrauma.Map.ClearLocationHistory() end

---@private
---@param campaign CS.Barotrauma.CampaignMode
function CS.Barotrauma.Map.CreateEndLocation(campaign) end

---@private
---@return boolean
function CS.Barotrauma.Map.DetermineRadiationDisabledByPlugin() end

---@param location CS.Barotrauma.Location
---@param checkTalents? boolean
function CS.Barotrauma.Map.Discover(location, checkTalents) end

---@private
---@param seeds CS.Barotrauma.LocationConnection[]
function CS.Barotrauma.Map.ExpandBiomes(seeds) end

---@private
---@param campaign CS.Barotrauma.CampaignMode
---@param location CS.Barotrauma.Location
function CS.Barotrauma.Map.ForceLocationTypeToNone(campaign, location) end

---@private
---@param campaign CS.Barotrauma.CampaignMode
function CS.Barotrauma.Map.Generate(campaign) end

---@param mapPos CS.Microsoft.Xna.Framework.Vector2
---@return CS.Barotrauma.Biome
---@overload fun(xPos: number): CS.Barotrauma.Biome
function CS.Barotrauma.Map.GetBiome(mapPos) end

---@param location CS.Barotrauma.Location
---@return integer | nil
function CS.Barotrauma.Map.GetDiscoveryIndex(location) end

---@param startLocation CS.Barotrauma.Location
---@param maxDistance integer
---@param criteria fun(arg: CS.Barotrauma.Location): boolean
---@param connectionCriteria fun(arg: CS.Barotrauma.LocationConnection): boolean
---@return integer
function CS.Barotrauma.Map.GetDistanceToClosestLocationOrConnection(startLocation, maxDistance, criteria, connectionCriteria) end

--- Difficulty of the most difficult level the player has visited themselves (ignores locations only visited remotely, e.g. by an expedition).
---@return number
function CS.Barotrauma.Map.GetHighestVisitedLevelDifficulty() end

---@param startLocation CS.Barotrauma.Location
---@param maxDistance integer
---@param connectionFilter fun(arg: CS.Barotrauma.LocationConnection): boolean
---@return fun(): CS.Barotrauma.Location
function CS.Barotrauma.Map.GetLocationsWithinDistance(startLocation, maxDistance, connectionFilter) end

---@param startLocation CS.Barotrauma.Location
---@param destination CS.Barotrauma.Location
---@param maxDistance integer
---@param connectionFilter fun(arg: CS.Barotrauma.LocationConnection): boolean
---@return CS.Barotrauma.Location[]
function CS.Barotrauma.Map.GetPathToLocation(startLocation, destination, maxDistance, connectionFilter) end

--- Returns the location prior to the final location. The type of this location is hard-coded just as that of the final location.
---@private
---@return CS.Barotrauma.Location
function CS.Barotrauma.Map.GetPreviousToEndLocation() end

---@return fun(): integer
function CS.Barotrauma.Map.GetSelectedMissionIndices() end

---@param location CS.Barotrauma.Location
---@param includeLocationsWithoutOutpost? boolean
---@return integer | nil
function CS.Barotrauma.Map.GetVisitIndex(location, includeLocationsWithoutOutpost) end

---@param xPos number
---@return integer
function CS.Barotrauma.Map.GetZoneIndex(xPos) end

---@param location CS.Barotrauma.Location
---@return boolean
function CS.Barotrauma.Map.IsDiscovered(location) end

---@param location CS.Barotrauma.Location
---@return boolean
function CS.Barotrauma.Map.IsVisited(location) end

--- Load a previously saved map from an xml element
---@param campaign CS.Barotrauma.CampaignMode
---@param element CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.Map
function CS.Barotrauma.Map.Load(campaign, element) end

--- Load the state of an existing map from xml (current state of locations, where the crew is now, etc).
---@param campaign CS.Barotrauma.CampaignMode
---@param element CS.System.Xml.Linq.XElement
---@param showNotifications boolean
function CS.Barotrauma.Map.LoadState(campaign, element, showNotifications) end

---@param startLocation CS.Barotrauma.Location
---@param maxDistance integer
---@param criteria fun(arg: CS.Barotrauma.Location): boolean
---@param connectionCriteria fun(arg: CS.Barotrauma.LocationConnection): boolean
---@return boolean
function CS.Barotrauma.Map.LocationOrConnectionWithinDistance(startLocation, maxDistance, criteria, connectionCriteria) end

---@param teleportDirectlyToSelectedLocation? boolean
function CS.Barotrauma.Map.MoveToNextLocation(teleportDirectlyToSelectedLocation) end

--- The original location type change logic.
---@private
---@param campaign CS.Barotrauma.CampaignMode
---@param location CS.Barotrauma.Location
---@return boolean
function CS.Barotrauma.Map.ProcessXmlBasedTypeChange(campaign, location) end

---@private
---@param campaign CS.Barotrauma.CampaignMode
---@param location CS.Barotrauma.Location
---@return boolean
function CS.Barotrauma.Map.ProgressLocationTypeChanges(campaign, location) end

---@param campaign CS.Barotrauma.CampaignMode
---@overload fun(campaign: CS.Barotrauma.CampaignMode, roundLocation: CS.Barotrauma.Location, roundMissions: (fun(): CS.Barotrauma.Mission))
---@overload fun(campaign: CS.Barotrauma.CampaignMode, transitionType: CS.Barotrauma.CampaignMode.TransitionType, roundDuration: number, roundLocation: CS.Barotrauma.Location, roundMissions: (fun(): CS.Barotrauma.Mission))
---@overload fun(campaign: CS.Barotrauma.CampaignMode, transitionType: CS.Barotrauma.CampaignMode.TransitionType, steps: integer, roundLocation: CS.Barotrauma.Location, roundMissions: (fun(): CS.Barotrauma.Mission))
function CS.Barotrauma.Map.ProgressWorld(campaign) end

function CS.Barotrauma.Map.Remove() end

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.Map.Save(element) end

---@param index integer
---@overload fun(location: CS.Barotrauma.Location)
function CS.Barotrauma.Map.SelectLocation(index) end

---@param missionIndices fun(): integer
function CS.Barotrauma.Map.SelectMission(missionIndices) end

---@param preferUndiscovered boolean
function CS.Barotrauma.Map.SelectRandomLocation(preferUndiscovered) end

---@param index integer
function CS.Barotrauma.Map.SetLocation(index) end

---@private
---@param location CS.Barotrauma.Location
function CS.Barotrauma.Map.UpdateProximityTimers(location) end

---@param location CS.Barotrauma.Location
---@param resetTimeSinceVisited? boolean
---@param incrementTimesVisited? boolean
---@param visitedRemotely? boolean
---@param checkTalents? boolean
function CS.Barotrauma.Map.Visit(location, resetTimeSinceVisited, incrementTimesVisited, visitedRemotely, checkTalents) end

---@class CS.Barotrauma.Map.LocationChangeInfo
---@field NewLocation CS.Barotrauma.Location
---@field PrevLocation CS.Barotrauma.Location
---@overload fun(prevLocation: CS.Barotrauma.Location, newLocation: CS.Barotrauma.Location): CS.Barotrauma.Map.LocationChangeInfo
CS.Barotrauma.Map.LocationChangeInfo = {}

---@class CS.Barotrauma.MapEntity: CS.Barotrauma.Entity
---@field AllowedLinks fun(): CS.Barotrauma.Identifier
---@field DisallowedUpgrades string
---@field DrawBelowWater boolean
---@field DrawOverWater boolean
---@field ExternalHighlight boolean
---@field FlippedX boolean
---@field FlippedY boolean
--- The entity will be invisible in-game. Note that this differs from IsDisabled: the entity is still updated, and e.g. items' effects will still be executed.
---@field HiddenInGame boolean
---@field HighlightedEntities fun(): CS.Barotrauma.MapEntity
--- Disabled entities are invisible and don't do anything. Used e.g. to hide faction-specific layers and unused doors at the sides of outpost modules.
---@field IsDisabled boolean
--- Is the entity hidden due to HiddenInGame (invisible) or IsDisabled (entirely disabled, not doing anything) or IsHiddenByLinkedEntity (temporarily hidden by another entity?)
---@field IsHidden boolean
---@field IsHighlighted boolean
---@field Layer string
---@field Linkable boolean
---@field Name string
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field Rect CS.Microsoft.Xna.Framework.Rectangle
---@field RectHeight integer
---@field RectWidth integer
---@field RemoveIfLinkedOutpostDoorInUse boolean
---@field ResizeHorizontal boolean
---@field ResizeVertical boolean
---@field RotationRad number
--- Rotation taking into account flipping: if the entity is flipped on either axis, the rotation is negated (but not if it's flipped on both axes, two flips is essentially double negation).
---@field RotationRadWithFlipping number
---@field RotationWithFlipping number
---@field Scale number
---@field SightRange number
---@field SimPosition CS.Microsoft.Xna.Framework.Vector2
---@field SoundRange number
---@field Sprite CS.Barotrauma.Sprite
---@field SpriteDepth number
---@field SpriteDepthOverrideIsSet boolean
---@field SpriteOverrideDepth number
---@field WorldRect CS.Microsoft.Xna.Framework.Rectangle
---@field DisallowedUpgradeSet fun(): CS.Barotrauma.Identifier
---@field IsHiddenByLinkedEntity boolean
---@field OriginalContainerIndex integer
--- The index of the outpost module this entity was originally a part of. -1 if not an outpost item, 0 if the outpost is fully pre-built and not generated from individual modules. Needed for the logic that handles removing taken items from the outpost Item}).
---@field OriginalModuleIndex integer
---@field Prefab CS.Barotrauma.MapEntityPrefab
---@field ShouldBeSaved boolean
--- List of upgrades this item has
---@field protected Upgrades CS.Barotrauma.Upgrade[]
---@field private _spriteOverrideDepth number
---@field private externalHighlight boolean
---@field protected flippedX boolean
---@field protected flippedY boolean
---@field private isHighlighted boolean
---@field linkedTo CS.Barotrauma.MapEntity[]
---@field protected linkedToID integer[]
--- Update the linkedTo-lists of the entities based on the linkedToID-lists Has to be done after all the entities have been loaded (an entity can't be linked to some other entity that hasn't been loaded yet)
---@field private mapLoadedCalled boolean
---@field protected rect CS.Microsoft.Xna.Framework.Rectangle
---@field unresolvedLinkedToID integer[]
---@field MapEntityList CS.Barotrauma.MapEntity[]
--- List used for shuffling the gaps in UpdateAll without having to instantiate a new collection
---@field private gapUpdateList CS.Barotrauma.Gap[]
---@field protected highlightedEntities fun(): CS.Barotrauma.MapEntity
---@field private tempHighlightedEntities CS.Barotrauma.MapEntity[]
CS.Barotrauma.MapEntity = {}

--- Adds a new upgrade to the item
---@param upgrade CS.Barotrauma.Upgrade
---@param createNetworkEvent? boolean
---@return boolean
function CS.Barotrauma.MapEntity.AddUpgrade(upgrade, createNetworkEvent) end

---@protected
function CS.Barotrauma.MapEntity.CheckIsHighlighted() end

function CS.Barotrauma.MapEntity.CleanUpStaticReferences() end

function CS.Barotrauma.MapEntity.ClearHighlightedEntities() end

---@return CS.Barotrauma.MapEntity
---@overload fun(entitiesToClone: CS.Barotrauma.MapEntity[]): CS.Barotrauma.MapEntity[]
function CS.Barotrauma.MapEntity.Clone() end

---@private
---@param entities CS.Barotrauma.MapEntity[]
function CS.Barotrauma.MapEntity.CreateDroppedStacks(entities) end

--- Flip the entity horizontally
---@param relativeToSub boolean
---@param force? boolean
function CS.Barotrauma.MapEntity.FlipX(relativeToSub, force) end

--- Flip the entity vertically
---@param relativeToSub boolean
---@param force? boolean
function CS.Barotrauma.MapEntity.FlipY(relativeToSub, force) end

---@return CS.Barotrauma.Quad2D
function CS.Barotrauma.MapEntity.GetTransformedQuad() end

---@param identifier CS.Barotrauma.Identifier
---@return CS.Barotrauma.Upgrade
function CS.Barotrauma.MapEntity.GetUpgrade(identifier) end

---@return CS.Barotrauma.Upgrade[]
function CS.Barotrauma.MapEntity.GetUpgrades() end

---@param linkedEntity CS.Barotrauma.MapEntity
function CS.Barotrauma.MapEntity.HandleHidingLinkedEntity(linkedEntity) end

---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.MapEntity.HasUpgrade(identifier) end

---@param entities fun(): CS.Barotrauma.MapEntity
function CS.Barotrauma.MapEntity.InitializeLoadedLinks(entities) end

---@protected
function CS.Barotrauma.MapEntity.InsertToList() end

---@param position CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Barotrauma.MapEntity.IsMouseOn(position) end

---@param submarine CS.Barotrauma.Submarine
---@param parentElement CS.System.Xml.Linq.XElement
---@param filePath string
---@param idOffset integer
---@return CS.Barotrauma.MapEntity[]
function CS.Barotrauma.MapEntity.LoadAll(submarine, parentElement, filePath, idOffset) end

---@param entities CS.Barotrauma.MapEntity[]
---@param updateHulls boolean
function CS.Barotrauma.MapEntity.MapLoaded(entities, updateHulls) end

---@param amount CS.Microsoft.Xna.Framework.Vector2
---@param ignoreContacts? boolean
function CS.Barotrauma.MapEntity.Move(amount, ignoreContacts) end

function CS.Barotrauma.MapEntity.OnMapLoaded() end

---@protected
---@param element CS.System.Xml.Linq.XElement
---@param idRemap CS.Barotrauma.IdRemap
function CS.Barotrauma.MapEntity.ParseLinks(element, idRemap) end

function CS.Barotrauma.MapEntity.Remove() end

---@param e CS.Barotrauma.MapEntity
function CS.Barotrauma.MapEntity.RemoveLinked(e) end

---@param childRemap CS.Barotrauma.IdRemap
function CS.Barotrauma.MapEntity.ResolveLinks(childRemap) end

---@param parentElement CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.MapEntity.Save(parentElement) end

---@protected
---@param element CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.MapEntity.SaveLinkedEntities(element) end

---@param disabled boolean
function CS.Barotrauma.MapEntity.SetDisabled(disabled) end

---@param upgrade CS.Barotrauma.Upgrade
---@param createNetworkEvent? boolean
function CS.Barotrauma.MapEntity.SetUpgrade(upgrade, createNetworkEvent) end

--- Remove the entity from the entity list without removing links to other entities
function CS.Barotrauma.MapEntity.ShallowRemove() end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.MapEntity.Update(deltaTime, cam) end

--- Call Update() on every object in Entity.list
---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.MapEntity.UpdateAll(deltaTime, cam) end

---@generic T
---@param generic0 userdata
---@param list fun(): T
---@param maxDepth integer | nil
---@param filter fun(arg: T): boolean
---@return fun(): T
function CS.Barotrauma.MapEntity.GetLinkedEntities(generic0, list, maxDepth, filter) end

---@private
---@generic T
---@param generic0 userdata
---@param mapEntity CS.Barotrauma.MapEntity
---@param linkedTargets fun(): T
---@param depth integer
---@param maxDepth integer | nil
---@param filter fun(arg: T): boolean
---@return nil
---@return integer
function CS.Barotrauma.MapEntity.GetLinkedEntitiesRecursive(generic0, mapEntity, linkedTargets, depth, maxDepth, filter) end

---@enum CS.Barotrauma.MapEntityCategory
CS.Barotrauma.MapEntityCategory = {
    None = 0,
    Structure = 1,
    Decorative = 2,
    Machine = 4,
    Medical = 8,
    Weapon = 16,
    Diving = 32,
    Equipment = 64,
    Fuel = 128,
    Electrical = 256,
    Material = 1024,
    Alien = 2048,
    Wrecked = 4096,
    ItemAssembly = 8192,
    Legacy = 16384,
    Misc = 32768,
}

---@class CS.Barotrauma.MapEntityExtensions
CS.Barotrauma.MapEntityExtensions = {}

---@param entity CS.Barotrauma.MapEntity
---@param other CS.Barotrauma.MapEntity
function CS.Barotrauma.MapEntityExtensions.AddLinked(entity, other) end

---@class CS.Barotrauma.MapEntityPrefab: CS.Barotrauma.PrefabWithUintIdentifier
---@field Aliases fun(): string
--- Links defined to identifiers.
---@field AllowedLinks fun(): CS.Barotrauma.Identifier
---@field AllowedUpgrades string
---@field CanSpriteFlipX boolean
---@field CanSpriteFlipY boolean
---@field Category CS.Barotrauma.MapEntityCategory
---@field Description CS.Barotrauma.LocalizedString
---@field HideInEditors boolean
---@field HideInMenus boolean
---@field Linkable boolean
---@field List fun(): CS.Barotrauma.MapEntityPrefab
---@field Name CS.Barotrauma.LocalizedString
---@field OriginalName string
---@field ResizeHorizontal boolean
---@field ResizeVertical boolean
---@field Scale number
---@field Selected CS.Barotrauma.MapEntityPrefab
---@field Sprite CS.Barotrauma.Sprite
---@field SpriteColor CS.Microsoft.Xna.Framework.Color
---@field Subcategory string
---@field Tags fun(): CS.Barotrauma.Identifier
---@field private allowedUpgradeSet fun(): CS.Barotrauma.Identifier
---@field private cachedAllowedUpgrades string
---@field private hideLinkedEntities CS.Barotrauma.Identifier[]
---@field protected placePosition CS.Microsoft.Xna.Framework.Vector2
CS.Barotrauma.MapEntityPrefab = {}

---@protected
---@param rect CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.MapEntityPrefab.CreateInstance(rect) end

--- Find a matching map entity prefab
---@param predicate fun(obj: CS.Barotrauma.MapEntityPrefab): boolean
---@return CS.Barotrauma.MapEntityPrefab
---@overload fun(name: string, identifier: string, showErrorMessages?: boolean): CS.Barotrauma.MapEntityPrefab
---@overload fun(name: string, identifier: CS.Barotrauma.Identifier, showErrorMessages?: boolean): CS.Barotrauma.MapEntityPrefab
function CS.Barotrauma.MapEntityPrefab.Find(predicate) end

---@param identifier CS.Barotrauma.Identifier
---@return CS.Barotrauma.MapEntityPrefab
function CS.Barotrauma.MapEntityPrefab.FindByIdentifier(identifier) end

---@param name string
---@return CS.Barotrauma.MapEntityPrefab
function CS.Barotrauma.MapEntityPrefab.FindByName(name) end

---@return fun(): CS.Barotrauma.Identifier
function CS.Barotrauma.MapEntityPrefab.GetAllowedUpgrades() end

---@return string
function CS.Barotrauma.MapEntityPrefab.GetHullNameTextId() end

---@return string
function CS.Barotrauma.MapEntityPrefab.GetItemNameTextId() end

---@param predicate fun(obj: CS.Barotrauma.MapEntityPrefab): boolean
---@param sync CS.Barotrauma.Rand.RandSync
---@return CS.Barotrauma.MapEntityPrefab
function CS.Barotrauma.MapEntityPrefab.GetRandom(predicate, sync) end

---@return any
function CS.Barotrauma.MapEntityPrefab.GetSelected() end

---@param subcategory string
---@return boolean
function CS.Barotrauma.MapEntityPrefab.HasSubCategory(subcategory) end

---@param target CS.Barotrauma.MapEntityPrefab
---@return boolean
function CS.Barotrauma.MapEntityPrefab.IsLinkAllowed(target) end

---@protected
---@param element CS.Barotrauma.ContentXElement
function CS.Barotrauma.MapEntityPrefab.LoadDescription(element) end

--- Check if the name or any of the aliases of this prefab match the given name.
---@param name string
---@param comparisonType CS.System.StringComparison
---@return boolean
---@overload fun(allowedNames: (fun(): string), comparisonType: CS.System.StringComparison): boolean
function CS.Barotrauma.MapEntityPrefab.NameMatches(name, comparisonType) end

---@param selection any
---@return boolean
function CS.Barotrauma.MapEntityPrefab.SelectPrefab(selection) end

---@param linkedEntity CS.Barotrauma.MapEntity
---@return boolean
function CS.Barotrauma.MapEntityPrefab.ShouldHideLinkedEntity(linkedEntity) end

---@class CS.Barotrauma.MapGenerationParametersFile: CS.Barotrauma.ContentFile
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.MapGenerationParametersFile
CS.Barotrauma.MapGenerationParametersFile = {}

function CS.Barotrauma.MapGenerationParametersFile.LoadFile() end

function CS.Barotrauma.MapGenerationParametersFile.Sort() end

function CS.Barotrauma.MapGenerationParametersFile.UnloadFile() end

---@class CS.Barotrauma.MapGenerationParams: CS.Barotrauma.Prefab
---@field ConnectionIndicatorDisplacementMultiplier number
---@field ConnectionIndicatorIterationMultiplier number
---@field DifficultyZones integer
---@field Height integer
---@field HuntingGroundsDifficultyThreshold number
---@field Instance CS.Barotrauma.MapGenerationParams
---@field LargeLevelConnectionLength number
---@field MaxHuntingGroundsProbability number
---@field MinConnectionDistance number
---@field MinLocationDistance number
---@field Name string
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field SmallLevelConnectionLength number
---@field VoronoiSiteInterval CS.Microsoft.Xna.Framework.Point
---@field VoronoiSiteVariance CS.Microsoft.Xna.Framework.Point
---@field Width integer
---@field GateCount integer[]
---@field RadiationParams CS.Barotrauma.RadiationParams
---@field ShowLevelTypeNames boolean
---@field ShowLocations boolean
---@field ShowOverlay boolean
---@field Params fun(): CS.Barotrauma.MapGenerationParams
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.MapGenerationParametersFile): CS.Barotrauma.MapGenerationParams
CS.Barotrauma.MapGenerationParams = {}

function CS.Barotrauma.MapGenerationParams.Dispose() end

---@class CS.Barotrauma.MapLocationTypeGenerator.LocationTypeCount
---@field AmountToAssign integer
---@field BiomeId CS.Barotrauma.Identifier | nil
---@field DifficultyZone integer | nil
---@overload fun(amountToAssign: integer, difficultyZone: integer): CS.Barotrauma.MapLocationTypeGenerator.LocationTypeCount
---@overload fun(amountToAssign: integer, biomeId: CS.Barotrauma.Identifier): CS.Barotrauma.MapLocationTypeGenerator.LocationTypeCount
CS.Barotrauma.MapLocationTypeGenerator.LocationTypeCount = {}

---@return string
function CS.Barotrauma.MapLocationTypeGenerator.LocationTypeCount.ToDebugString() end

---@class CS.Barotrauma.MathUtils
CS.Barotrauma.MathUtils = {}

---@param angle number
---@return integer
function CS.Barotrauma.MathUtils.AngleToByte(angle) end

--- Returns a position in a curve.
---@param start CS.Microsoft.Xna.Framework.Vector2
---@param control CS.Microsoft.Xna.Framework.Vector2
---@param __end__ CS.Microsoft.Xna.Framework.Vector2
---@param t number
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.Bezier(start, control, __end__, t) end

---@param b integer
---@return number
function CS.Barotrauma.MathUtils.ByteToAngle(b) end

---@param circlePos CS.Microsoft.Xna.Framework.Vector2
---@param radius number
---@param rect CS.Microsoft.Xna.Framework.Rectangle
---@return boolean
function CS.Barotrauma.MathUtils.CircleIntersectsRectangle(circlePos, radius, rect) end

---@param v CS.Microsoft.Xna.Framework.Vector2
---@param length number
---@return CS.Microsoft.Xna.Framework.Vector2
---@overload fun(v: CS.Microsoft.Xna.Framework.Vector3, length: number): CS.Microsoft.Xna.Framework.Vector3
function CS.Barotrauma.MathUtils.ClampLength(v, length) end

---@param rect CS.Microsoft.Xna.Framework.Rectangle
---@param x number
---@param y number
---@return boolean
function CS.Barotrauma.MathUtils.Contains(rect, x, y) end

---@param from number
---@param to number
---@param step number
---@return number
function CS.Barotrauma.MathUtils.CurveAngle(from, to, step) end

---@param vector CS.Microsoft.Xna.Framework.Vector3
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.DiscardZ(vector) end

---@param x1 number
---@param y1 number
---@param x2 number
---@param y2 number
---@return number
function CS.Barotrauma.MathUtils.Distance(x1, y1, x2, y2) end

---@param x1 number
---@param y1 number
---@param x2 number
---@param y2 number
---@return number
---@overload fun(x1: integer, y1: integer, x2: integer, y2: integer): integer
function CS.Barotrauma.MathUtils.DistanceSquared(x1, y1, x2, y2) end

---@param t number
---@return number
function CS.Barotrauma.MathUtils.EaseIn(t) end

---@param t number
---@return number
function CS.Barotrauma.MathUtils.EaseOut(t) end

---@param rect CS.Microsoft.Xna.Framework.Rectangle
---@param amount integer
---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.MathUtils.ExpandRect(rect, amount) end

---@param vector CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.FlipX(vector) end

---@param vector CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
---@overload fun(point: CS.Microsoft.Xna.Framework.Point): CS.Microsoft.Xna.Framework.Point
function CS.Barotrauma.MathUtils.FlipY(vector) end

---@param start CS.Microsoft.Xna.Framework.Vector2
---@param __end__ CS.Microsoft.Xna.Framework.Vector2
---@param iterations integer
---@param offsetAmount number
---@param rng CS.System.Random
---@param bounds CS.Microsoft.Xna.Framework.Rectangle | nil
---@return CS.Microsoft.Xna.Framework.Vector2[][]
function CS.Barotrauma.MathUtils.GenerateJaggedLine(start, __end__, iterations, offsetAmount, rng, bounds) end

---@param a1 CS.Microsoft.Xna.Framework.Vector2
---@param a2 CS.Microsoft.Xna.Framework.Vector2
---@param axisAligned1 CS.Microsoft.Xna.Framework.Vector2
---@param axisAligned2 CS.Microsoft.Xna.Framework.Vector2
---@param isHorizontal boolean
---@return boolean
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.GetAxisAlignedLineIntersection(a1, a2, axisAligned1, axisAligned2, isHorizontal) end

---@param i integer
---@return string
function CS.Barotrauma.MathUtils.GetBytesReadable(i) end

---@param lineA CS.Microsoft.Xna.Framework.Vector2
---@param lineB CS.Microsoft.Xna.Framework.Vector2
---@param point CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.GetClosestPointOnLineSegment(lineA, lineB, point) end

--- Returns the corners of an imaginary rectangle. Unlike the XNA rectangle, this can be rotated with the up parameter.
---@param up CS.Microsoft.Xna.Framework.Vector2
---@param center CS.Microsoft.Xna.Framework.Vector2
---@param size CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2[]
---@overload fun(corners: CS.Microsoft.Xna.Framework.Vector2[], up: CS.Microsoft.Xna.Framework.Vector2, center: CS.Microsoft.Xna.Framework.Vector2, size: CS.Microsoft.Xna.Framework.Vector2): CS.Microsoft.Xna.Framework.Vector2[]
function CS.Barotrauma.MathUtils.GetImaginaryRect(up, center, size) end

---@param circlePos CS.Microsoft.Xna.Framework.Vector2
---@param radius number
---@param point1 CS.Microsoft.Xna.Framework.Vector2
---@param point2 CS.Microsoft.Xna.Framework.Vector2
---@param isLineSegment boolean
---@return integer
---@return CS.Microsoft.Xna.Framework.Vector2 | nil
---@return CS.Microsoft.Xna.Framework.Vector2 | nil
function CS.Barotrauma.MathUtils.GetLineCircleIntersections(circlePos, radius, point1, point2, isLineSegment) end

--- Find where the lines intersect. Use the areLinesInfinite argument to specify whether the lines should be finite segments or inifinite
---@param a1 CS.Microsoft.Xna.Framework.Vector2
---@param a2 CS.Microsoft.Xna.Framework.Vector2
---@param b1 CS.Microsoft.Xna.Framework.Vector2
---@param b2 CS.Microsoft.Xna.Framework.Vector2
---@param areLinesInfinite boolean
---@return boolean
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.GetLineIntersection(a1, a2, b1, b2, areLinesInfinite) end

--- Get the point where the line segment between a1 and a2 intersects the rectangle. Note that the rectangle's y-coordinate is handled so that up is lower and bottom is higher (the way rectangles work by default in XNA).
---@param a1 CS.Microsoft.Xna.Framework.Vector2
---@param a2 CS.Microsoft.Xna.Framework.Vector2
---@param rect CS.Microsoft.Xna.Framework.Rectangle
---@return boolean
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.GetLineRectangleIntersection(a1, a2, rect) end

--- Find where the line segments (i.e. non-infinite lines between the points) intersect
---@param a1 CS.Microsoft.Xna.Framework.Vector2
---@param a2 CS.Microsoft.Xna.Framework.Vector2
---@param b1 CS.Microsoft.Xna.Framework.Vector2
---@param b2 CS.Microsoft.Xna.Framework.Vector2
---@return boolean
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.GetLineSegmentIntersection(a1, a2, b1, b2) end

--- Get the point where the line segment between a1 and a2 intersects the rectangle. Note that the rectangle's y-coordinate is handled so that up is greater and down is lower (the way e.g. MapEntity rects are defined).
---@param a1 CS.Microsoft.Xna.Framework.Vector2
---@param a2 CS.Microsoft.Xna.Framework.Vector2
---@param rect CS.Microsoft.Xna.Framework.Rectangle
---@return boolean
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.GetLineWorldRectangleIntersection(a1, a2, rect) end

--- Returns the angle between the two angles, where the direction matters.
---@param from number
---@param to number
---@return number
function CS.Barotrauma.MathUtils.GetMidAngle(from, to) end

--- Get a point on a circle's circumference
---@param center CS.Microsoft.Xna.Framework.Vector2
---@param radius number
---@param angle number
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.GetPointOnCircumference(center, radius, angle) end

--- Get a specific number of evenly distributed points on a circle's circumference
---@param center CS.Microsoft.Xna.Framework.Vector2
---@param radius number
---@param points integer
---@param firstAngle? number
---@return CS.Microsoft.Xna.Framework.Vector2[]
function CS.Barotrauma.MathUtils.GetPointsOnCircumference(center, radius, points, firstAngle) end

---@param from number
---@param to number
---@return number
function CS.Barotrauma.MathUtils.GetShortestAngle(from, to) end

---@param points CS.Microsoft.Xna.Framework.Vector2[]
---@return CS.Microsoft.Xna.Framework.Vector2[]
function CS.Barotrauma.MathUtils.GiftWrap(points) end

--- Returns a scalar t from a value v between a range from min to max. Clamped between 0 and 1.
---@param min number
---@param max number
---@param v number
---@return number
function CS.Barotrauma.MathUtils.InverseLerp(min, max, v) end

---@param value number
---@return boolean
---@overload fun(vector: CS.Microsoft.Xna.Framework.Vector2): boolean
function CS.Barotrauma.MathUtils.IsValid(value) end

---@param lineA CS.Microsoft.Xna.Framework.Point
---@param lineB CS.Microsoft.Xna.Framework.Point
---@param point CS.Microsoft.Xna.Framework.Point
---@return number
---@overload fun(lineA: CS.Microsoft.Xna.Framework.Vector2, lineB: CS.Microsoft.Xna.Framework.Vector2, point: CS.Microsoft.Xna.Framework.Vector2): number
---@overload fun(line1X: number, line1Y: number, line2X: number, line2Y: number, pointX: number, pointY: number): number
function CS.Barotrauma.MathUtils.LineSegmentToPointDistanceSquared(lineA, lineB, point) end

--- Check whether a line segment from a to b is intersecting with a line segment from c to d
---@param a CS.Microsoft.Xna.Framework.Vector2
---@param b CS.Microsoft.Xna.Framework.Vector2
---@param c CS.Microsoft.Xna.Framework.Vector2
---@param d CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Barotrauma.MathUtils.LineSegmentsIntersect(a, b, c, d) end

---@param lineA CS.Microsoft.Xna.Framework.Vector2
---@param lineB CS.Microsoft.Xna.Framework.Vector2
---@param point CS.Microsoft.Xna.Framework.Vector2
---@return number
function CS.Barotrauma.MathUtils.LineToPointDistance(lineA, lineB, point) end

---@param lineA CS.Microsoft.Xna.Framework.Vector2
---@param lineB CS.Microsoft.Xna.Framework.Vector2
---@param point CS.Microsoft.Xna.Framework.Vector2
---@return number
function CS.Barotrauma.MathUtils.LineToPointDistanceSquared(lineA, lineB, point) end

---@param ... number
---@return number
function CS.Barotrauma.MathUtils.Max(...) end

---@param ... number
---@return number
function CS.Barotrauma.MathUtils.Min(...) end

---@param current number
---@param target number
---@param maxStep number
---@return number
---@overload fun(current: CS.Microsoft.Xna.Framework.Vector2, target: CS.Microsoft.Xna.Framework.Vector2, maxStep: number): CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.MoveTowards(current, target, maxStep) end

--- Float comparison. Note that may still fail in some cases.
---@param a number
---@param b number
---@param epsilon? number
---@return boolean
---@overload fun(a: CS.Microsoft.Xna.Framework.Vector2, b: CS.Microsoft.Xna.Framework.Vector2, epsilon?: number): boolean
function CS.Barotrauma.MathUtils.NearlyEqual(a, b, epsilon) end

---@param portion number
---@param total number
---@return number
function CS.Barotrauma.MathUtils.Percentage(portion, total) end

---@param i integer
---@param n integer
---@return integer
---@overload fun(i: number, n: number): number
function CS.Barotrauma.MathUtils.PositiveModulo(i, n) end

---@param f number
---@param p number
---@return number
function CS.Barotrauma.MathUtils.Pow(f, p) end

---@param f number
---@return number
function CS.Barotrauma.MathUtils.Pow2(f) end

--- Check if a point is inside a rectangle. Unlike the XNA Rectangle, this rectangle might have been rotated. For XNA Rectangles, use the Contains instance method.
---@param corners CS.Microsoft.Xna.Framework.Vector2[]
---@param point CS.Microsoft.Xna.Framework.Vector2
---@return boolean
---@overload fun(c1: CS.Microsoft.Xna.Framework.Vector2, c2: CS.Microsoft.Xna.Framework.Vector2, c3: CS.Microsoft.Xna.Framework.Vector2, c4: CS.Microsoft.Xna.Framework.Vector2, point: CS.Microsoft.Xna.Framework.Vector2): boolean
function CS.Barotrauma.MathUtils.RectangleContainsPoint(corners, point) end

---@param sourceArray CS.Microsoft.Xna.Framework.Vector2[]
---@param newWidth integer
---@param newHeight integer
---@return CS.Microsoft.Xna.Framework.Vector2[]
function CS.Barotrauma.MathUtils.ResizeVector2Array(sourceArray, newWidth, newHeight) end

--- Rotates a point in 2d space around the origin
---@param point CS.Microsoft.Xna.Framework.Vector2
---@param radians number
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.RotatePoint(point, radians) end

--- Rotates a point in 2d space around another point. Modified from: http://www.gamefromscratch.com/post/2012/11/24/GameDev-math-recipes-Rotating-one-point-around-another-point.aspx
---@param point CS.Microsoft.Xna.Framework.Vector2
---@param target CS.Microsoft.Xna.Framework.Vector2
---@param radians number
---@param clockWise? boolean
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.RotatePointAroundTarget(point, target, radians, clockWise) end

--- Returns a unit vector rotated by the given angle in radians, where 0 radians points along the positive X-axis (to the right).
---@param radians number
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.RotatedUnitXRadians(radians) end

--- Returns a unit vector rotated by the given angle in radians, where 0 radians points along the positive Y-axis (up).
---@param radians number
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.RotatedUnitYRadians(radians) end

---@param vector CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
---@overload fun(value: number, div: number): number
function CS.Barotrauma.MathUtils.Round(vector) end

---@param v number
---@return integer
function CS.Barotrauma.MathUtils.RoundToInt(v) end

---@param value number
---@param div number
---@return number
function CS.Barotrauma.MathUtils.RoundTowardsClosest(value, div) end

---@param val integer
---@return integer
function CS.Barotrauma.MathUtils.RoundUpToPowerOfTwo(val) end

--- Simplified copy of Unity's Mathf.SmoothDamp: smoothly eases "current" toward "target" over roughly "smoothTime" seconds. Useful for smoothing a value that changes erratically towards some target, eg. a value jittered by network sync.
---@param current number
---@param target number
---@param velocity number
---@param smoothTime number
---@param deltaTime number
---@return number
---@return number
function CS.Barotrauma.MathUtils.SmoothDamp(current, target, velocity, smoothTime, deltaTime) end

---@param t number
---@return number
---@overload fun(v1: CS.Microsoft.Xna.Framework.Vector2, v2: CS.Microsoft.Xna.Framework.Vector2, amount: number): CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.SmoothStep(t) end

---@param t number
---@return number
function CS.Barotrauma.MathUtils.SmootherStep(t) end

--- solves the angle opposite to side a (parameters: lengths of each side)
---@param a number
---@param b number
---@param c number
---@return number
function CS.Barotrauma.MathUtils.SolveTriangleSSS(a, b, c) end

---@param rects CS.Microsoft.Xna.Framework.Rectangle[]
---@param point CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.SplitRectanglesHorizontal(rects, point) end

---@param rects CS.Microsoft.Xna.Framework.Rectangle[]
---@param point CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.SplitRectanglesVertical(rects, point) end

---@param vector CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Point
function CS.Barotrauma.MathUtils.ToPoint(vector) end

--- Converts the alignment to a vector where -1,-1 is the top-left corner, 0,0 the center and 1,1 bottom-right
---@param alignment CS.Barotrauma.Alignment
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.ToVector2(alignment) end

--- Slightly modified from https://gamedev.stackexchange.com/questions/110229/how-do-i-efficiently-check-if-a-point-is-inside-a-rotated-rectangle
---@param c1 CS.Microsoft.Xna.Framework.Vector2
---@param c2 CS.Microsoft.Xna.Framework.Vector2
---@param c3 CS.Microsoft.Xna.Framework.Vector2
---@param point CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Barotrauma.MathUtils.TriangleContainsPoint(c1, c2, c3, point) end

---@param vertices CS.Microsoft.Xna.Framework.Vector2[]
---@param center CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2[][]
function CS.Barotrauma.MathUtils.TriangulateConvexHull(vertices, center) end

--- Given three points A, B and C, returns 1 if AC is oriented clockwise relative to AB, -1 if AC is oriented counter-clockwise relative to AB, or 0 if A, B and C are collinear.
---@param pointA CS.Microsoft.Xna.Framework.Vector2
---@param pointB CS.Microsoft.Xna.Framework.Vector2
---@param pointC CS.Microsoft.Xna.Framework.Vector2
---@return integer
function CS.Barotrauma.MathUtils.VectorOrientation(pointA, pointB, pointC) end

---@param vector CS.Microsoft.Xna.Framework.Vector2
---@return number
function CS.Barotrauma.MathUtils.VectorToAngle(vector) end

--- wrap the angle between -pi and pi
---@param angle number
---@return number
function CS.Barotrauma.MathUtils.WrapAnglePi(angle) end

--- wrap the angle between 0.0f and 2pi
---@param angle number
---@return number
function CS.Barotrauma.MathUtils.WrapAngleTwoPi(angle) end

---@param vector CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
---@overload fun(point: CS.Microsoft.Xna.Framework.Point): CS.Microsoft.Xna.Framework.Point
function CS.Barotrauma.MathUtils.YX(vector) end

---@class CS.Barotrauma.Md5Hash
---@field ByteRepresentation integer[]
---@field ShortRepresentation string
---@field StringRepresentation string
---@field Blank CS.Barotrauma.Md5Hash
---@field MaxHashLength integer
---@field private stringHashRegex CS.System.Text.RegularExpressions.Regex
---@overload fun(md5Hash: string): CS.Barotrauma.Md5Hash
---@overload fun(bytes: integer[], calculate: boolean): CS.Barotrauma.Md5Hash
CS.Barotrauma.Md5Hash = {}

---@private
---@param byteHash integer[]
---@return string
function CS.Barotrauma.Md5Hash.ByteRepresentationToStringRepresentation(byteHash) end

---@param bytes integer[]
---@return CS.Barotrauma.Md5Hash
function CS.Barotrauma.Md5Hash.BytesAsHash(bytes) end

---@param bytes integer[]
---@return CS.Barotrauma.Md5Hash
function CS.Barotrauma.Md5Hash.CalculateForBytes(bytes) end

---@param path string
---@param options CS.Barotrauma.Md5Hash.StringHashOptions
---@return CS.Barotrauma.Md5Hash
function CS.Barotrauma.Md5Hash.CalculateForFile(path, options) end

---@param str string
---@param options CS.Barotrauma.Md5Hash.StringHashOptions
---@return CS.Barotrauma.Md5Hash
function CS.Barotrauma.Md5Hash.CalculateForString(str, options) end

---@private
---@param bytes integer[]
---@return nil
---@return string
---@return integer[]
function CS.Barotrauma.Md5Hash.CalculateHash(bytes) end

---@param obj any
---@return boolean
function CS.Barotrauma.Md5Hash.Equals(obj) end

---@return integer
function CS.Barotrauma.Md5Hash.GetHashCode() end

---@param fullHash string
---@return string
function CS.Barotrauma.Md5Hash.GetShortHash(fullHash) end

---@param hashes fun(): CS.Barotrauma.Md5Hash
---@return CS.Barotrauma.Md5Hash
function CS.Barotrauma.Md5Hash.MergeHashes(hashes) end

---@private
---@param s string
---@return string
function CS.Barotrauma.Md5Hash.RemoveWhitespace(s) end

---@param hash string
---@return CS.Barotrauma.Md5Hash
function CS.Barotrauma.Md5Hash.StringAsHash(hash) end

---@private
---@param strHash string
---@return integer[]
function CS.Barotrauma.Md5Hash.StringRepresentationToByteRepresentation(strHash) end

---@return string
function CS.Barotrauma.Md5Hash.ToString() end

---@enum CS.Barotrauma.Md5Hash.StringHashOptions
CS.Barotrauma.Md5Hash.StringHashOptions = {
    BytePerfect = 0,
    IgnoreCase = 1,
    IgnoreWhitespace = 2,
}

---@class CS.Barotrauma.MedicalClinic
---@field OnUpdate fun()
---@field PendingHeals CS.Barotrauma.MedicalClinic.NetCrewMember[]
---@field private afflictionSubscribers CS.Barotrauma.MedicalClinic.AfflictionSubscriber[]
---@field private campaign CS.Barotrauma.CampaignMode
--- Characters whose afflictions have changed (processed periodically, refreshing the UI client-side, sending updates to clients server-side
---@field private charactersWithAfflictionChanges fun(): CS.Barotrauma.Character
---@field private processAfflictionChangesTimer number
---@field private rateLimiter CS.Barotrauma.RateLimiter
---@field private ProcessAfflictionChangesInterval number
---@field private RateLimitExpiry integer
---@field private RateLimitMaxRequests integer
---@overload fun(campaign: CS.Barotrauma.CampaignMode): CS.Barotrauma.MedicalClinic
CS.Barotrauma.MedicalClinic = {}

---@private
function CS.Barotrauma.MedicalClinic.AddEverythingToPending() end

---@private
function CS.Barotrauma.MedicalClinic.ClearPendingHeals() end

---@private
---@param price integer
---@return integer
function CS.Barotrauma.MedicalClinic.GetAdjustedPrice(price) end

---@private
---@param health CS.Barotrauma.CharacterHealth
---@return CS.Barotrauma.MedicalClinic.NetAffliction[]
function CS.Barotrauma.MedicalClinic.GetAllAfflictions(health) end

---@return integer
function CS.Barotrauma.MedicalClinic.GetBalance() end

---@return CS.Barotrauma.CharacterInfo[]
function CS.Barotrauma.MedicalClinic.GetCrewCharacters() end

---@return integer
function CS.Barotrauma.MedicalClinic.GetTotalCost() end

---@private
---@param force? boolean
---@param client CS.Barotrauma.Networking.Client
---@return CS.Barotrauma.MedicalClinic.HealRequestResult
function CS.Barotrauma.MedicalClinic.HealAllPending(force, client) end

---@private
---@param crewMember CS.Barotrauma.MedicalClinic.NetCrewMember
function CS.Barotrauma.MedicalClinic.InsertPendingCrewMember(crewMember) end

---@param affliction CS.Barotrauma.Affliction
---@return boolean
function CS.Barotrauma.MedicalClinic.IsHealable(affliction) end

---@private
---@return boolean
function CS.Barotrauma.MedicalClinic.IsOutpostInCombat() end

---@param character CS.Barotrauma.Character
function CS.Barotrauma.MedicalClinic.OnAfflictionCountChanged(character) end

---@private
---@param character CS.Barotrauma.Character
function CS.Barotrauma.MedicalClinic.OnAfflictionCountChangedPrivate(character) end

---@private
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.MedicalClinic.ProcessAddEverything(client) end

---@private
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.MedicalClinic.ProcessClearing(client) end

---@private
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.MedicalClinic.ProcessHealing(client) end

---@private
---@param inc CS.Barotrauma.Networking.IReadMessage
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.MedicalClinic.ProcessNewAddition(inc, client) end

---@private
---@param inc CS.Barotrauma.Networking.IReadMessage
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.MedicalClinic.ProcessNewRemoval(inc, client) end

---@private
---@param inc CS.Barotrauma.Networking.IReadMessage
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.MedicalClinic.ProcessRequestedAfflictions(inc, client) end

---@private
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.MedicalClinic.ProcessRequestedPending(client) end

---@private
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.MedicalClinic.RemoveClientSubscription(client) end

---@private
---@return boolean
function CS.Barotrauma.MedicalClinic.RemoveInvalidPendingHeals() end

---@private
---@param crewMember CS.Barotrauma.MedicalClinic.NetCrewMember
---@param affliction CS.Barotrauma.MedicalClinic.NetAffliction
function CS.Barotrauma.MedicalClinic.RemovePendingAffliction(crewMember, affliction) end

---@param inc CS.Barotrauma.Networking.IReadMessage
---@param sender CS.Barotrauma.Networking.Client
function CS.Barotrauma.MedicalClinic.ServerRead(inc, sender) end

---@private
---@param netStruct CS.Barotrauma.INetSerializableStruct
---@param header CS.Barotrauma.MedicalClinic.NetworkHeader
---@param deliveryMethod CS.Barotrauma.Networking.DeliveryMethod
---@param targetClient CS.Barotrauma.Networking.Client
---@param reponseClient CS.Barotrauma.Networking.Client
function CS.Barotrauma.MedicalClinic.ServerSend(netStruct, header, deliveryMethod, targetClient, reponseClient) end

---@private
---@return CS.Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.MedicalClinic.StartSending() end

---@private
---@param receivedCrewMember CS.Barotrauma.MedicalClinic.NetCrewMember
---@return boolean
---@return CS.Barotrauma.MedicalClinic.NetCrewMember
function CS.Barotrauma.MedicalClinic.TryValidateCrewMember(receivedCrewMember) end

---@param deltaTime number
function CS.Barotrauma.MedicalClinic.Update(deltaTime) end

---@class CS.Barotrauma.MedicalClinic.AfflictionSubscriber
---@field Expiry CS.System.DateTimeOffset
---@field Subscriber CS.Barotrauma.Networking.Client
---@field Target CS.Barotrauma.CharacterInfo
---@overload fun(Subscriber: CS.Barotrauma.Networking.Client, Target: CS.Barotrauma.CharacterInfo, Expiry: CS.System.DateTimeOffset): CS.Barotrauma.MedicalClinic.AfflictionSubscriber
CS.Barotrauma.MedicalClinic.AfflictionSubscriber = {}

---@enum CS.Barotrauma.MedicalClinic.HealRequestResult
CS.Barotrauma.MedicalClinic.HealRequestResult = {
    Unknown = 0,
    Success = 1,
    InsufficientFunds = 2,
    Refused = 3,
}

---@class CS.Barotrauma.MedicalClinic.NetAffliction
---@field Prefab CS.Barotrauma.AfflictionPrefab
---@field Identifier CS.Barotrauma.Identifier
---@field Price integer
---@field Strength integer
---@field VitalityDecrease integer
---@field private cachedPrefab CS.Barotrauma.AfflictionPrefab
---@overload fun(): CS.Barotrauma.MedicalClinic.NetAffliction
CS.Barotrauma.MedicalClinic.NetAffliction = {}

---@param prefab CS.Barotrauma.AfflictionPrefab
---@return boolean
---@overload fun(affliction: CS.Barotrauma.MedicalClinic.NetAffliction): boolean
function CS.Barotrauma.MedicalClinic.NetAffliction.AfflictionEquals(prefab) end

---@param affliction CS.Barotrauma.Affliction
---@param characterHealth CS.Barotrauma.CharacterHealth
function CS.Barotrauma.MedicalClinic.NetAffliction.SetAffliction(affliction, characterHealth) end

---@class CS.Barotrauma.MedicalClinic.NetCrewMember
---@field Afflictions CS.Barotrauma.MedicalClinic.NetAffliction[]
---@field CharacterInfoID integer
---@overload fun(info: CS.Barotrauma.CharacterInfo): CS.Barotrauma.MedicalClinic.NetCrewMember
---@overload fun(info: CS.Barotrauma.CharacterInfo, afflictions: CS.Barotrauma.MedicalClinic.NetAffliction[]): CS.Barotrauma.MedicalClinic.NetCrewMember
CS.Barotrauma.MedicalClinic.NetCrewMember = {}

---@param crewMember CS.Barotrauma.MedicalClinic.NetCrewMember
---@return boolean
function CS.Barotrauma.MedicalClinic.NetCrewMember.CharacterEquals(crewMember) end

---@param crew CS.Barotrauma.CharacterInfo[]
---@return CS.Barotrauma.CharacterInfo
function CS.Barotrauma.MedicalClinic.NetCrewMember.FindCharacterInfo(crew) end

---@enum CS.Barotrauma.MedicalClinic.NetworkHeader
CS.Barotrauma.MedicalClinic.NetworkHeader = {
    REQUEST_AFFLICTIONS = 0,
    AFFLICTION_UPDATE = 1,
    UNSUBSCRIBE_ME = 2,
    REQUEST_PENDING = 3,
    ADD_PENDING = 4,
    REMOVE_PENDING = 5,
    CLEAR_PENDING = 6,
    HEAL_PENDING = 7,
    ADD_EVERYTHING_TO_PENDING = 8,
}

---@class CS.Barotrauma.Memento<T>
---@field Current T
---@field RedoCount integer
---@field UndoCount integer
---@field private redoStack fun(): T
---@field private undoStack fun(): T
---@overload fun(): CS.Barotrauma.Memento<T>
CS.Barotrauma.Memento = {}

---@class CS.Barotrauma.MentalStateManager
---@field Active boolean
---@field CurrentMentalType CS.Barotrauma.MentalStateManager.MentalType
---@field private MentalTypeCount integer
---@field private character CS.Barotrauma.Character
---@field private humanAIController CS.Barotrauma.HumanAIController
---@field private mentalBehaviorTimer number
---@field private mentalStateTimer number
---@field private mentalTypeCount integer
---@field private MentalBehaviorInterval number
---@field private MentalStateInterval number
---@field private MentalTeamChange string
---@overload fun(character: CS.Barotrauma.Character, humanAIController: CS.Barotrauma.HumanAIController): CS.Barotrauma.MentalStateManager
CS.Barotrauma.MentalStateManager = {}

---@param mentalType CS.Barotrauma.MentalStateManager.MentalType
---@return boolean
function CS.Barotrauma.MentalStateManager.CreateCombatBehavior(mentalType) end

---@param mentalType CS.Barotrauma.MentalStateManager.MentalType
function CS.Barotrauma.MentalStateManager.CreateDialogueBehavior(mentalType) end

---@private
---@param affliction CS.Barotrauma.Affliction
---@return CS.Barotrauma.MentalStateManager.MentalType
function CS.Barotrauma.MentalStateManager.GetMentalType(affliction) end

---@param deltaTime number
function CS.Barotrauma.MentalStateManager.Update(deltaTime) end

---@private
function CS.Barotrauma.MentalStateManager.UpdateMentalState() end

---@enum CS.Barotrauma.MentalStateManager.MentalType
CS.Barotrauma.MentalStateManager.MentalType = {
    Normal = 0,
    Confused = 1,
    Afraid = 2,
    Desperate = 3,
    Berserk = 4,
}

---@class CS.Barotrauma.MineralMission: CS.Barotrauma.Mission
---@field Description CS.Barotrauma.LocalizedString
---@field FailureMessage CS.Barotrauma.LocalizedString
---@field Name CS.Barotrauma.LocalizedString
---@field NeutralResultMessage CS.Barotrauma.LocalizedString
---@field SonarLabels fun(): CS.System.ValueTuple<CS.Barotrauma.LocalizedString, CS.Microsoft.Xna.Framework.Vector2>
--- Minerals spawned by the mission. Note that minerals that were already present in the level may have also been used as targets. Each list of items represents a separate cluster of minerals.
---@field SpawnedResources fun(): CS.Barotrauma.Item[]
---@field SuccessMessage CS.Barotrauma.LocalizedString
---@field private caves fun(): CS.Barotrauma.Level.Cave
--- If enabled, the mission is considered completed as soon as enough resources have been collected, regardless of what happens to them afterwards (e.g. deconstructed or stored outside the player sub).
---@field private completeOnCollection boolean
---@field private missionClusterPositions CS.System.ValueTuple<CS.Barotrauma.Identifier, CS.Microsoft.Xna.Framework.Vector2>[]
---@field private positionType CS.Barotrauma.Level.PositionType
---@field private relevantLevelResources table<CS.Barotrauma.Identifier, CS.Barotrauma.Item[]>
---@field private resourceAmounts table<CS.Barotrauma.Identifier, integer>
--- Percentage. Value between 0 and 1.
---@field private resourceHandoverAmount number
---@field private spawnedResources table<CS.Barotrauma.Identifier, CS.Barotrauma.Item[]>
---@field ValidPositionTypes CS.Barotrauma.Level.PositionType[]
---@overload fun(prefab: CS.Barotrauma.MissionPrefab, locations: CS.Barotrauma.Location[], sub: CS.Barotrauma.Submarine): CS.Barotrauma.MineralMission
CS.Barotrauma.MineralMission = {}

---@private
---@param items fun(): CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.MineralMission.AnyAreUncollected(items) end

---@private
function CS.Barotrauma.MineralMission.CalculateMissionClusterPositions() end

---@protected
---@param transitionType CS.Barotrauma.CampaignMode.TransitionType
---@return boolean
function CS.Barotrauma.MineralMission.DetermineCompleted(transitionType) end

---@protected
---@param completed boolean
function CS.Barotrauma.MineralMission.EndMissionSpecific(completed) end

---@private
---@return boolean
function CS.Barotrauma.MineralMission.EnoughHaveBeenCollected() end

---@private
function CS.Barotrauma.MineralMission.FindRelevantLevelResources() end

---@private
---@param item CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.MineralMission.HasBeenCollected(item) end

---@protected
---@param message CS.Barotrauma.LocalizedString
---@param color? boolean
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.MineralMission.ModifyMessage(message, color) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.MineralMission.ServerWriteInitial(msg, c) end

---@protected
---@param level CS.Barotrauma.Level
function CS.Barotrauma.MineralMission.StartMissionSpecific(level) end

---@protected
---@param deltaTime number
function CS.Barotrauma.MineralMission.UpdateMissionSpecific(deltaTime) end

---@class CS.Barotrauma.Mission
---@field AllowRespawning boolean
---@field AllowUndocking boolean
--- Does the mission currently prevent the locations it takes place in from changing their type? See BlockLocationTypeChanges.
---@field BlocksLocationTypeChanges boolean
---@field Completed boolean
---@field Description CS.Barotrauma.LocalizedString
--- The actual, final destination of the mission: may be something else than Locations[1] on multi-level missions (see PathToDestination)
---@field Destination CS.Barotrauma.Location
---@field Difficulty integer | nil
--- Is this mission currently in a state that should disallow AIObjectiveExploreOutside in outpost levels? E.g. to prevent bots from going out fishing when there's monsters or a hostile sub attacking the outpost.
---@field DisallowExploreOutsideOutpost boolean
---@field DisallowLeavingLocation boolean
---@field DisallowSaving boolean
---@field Expired boolean
---@field Failed boolean
--- Shown if the mission has Failed, or if the mission was not completed successfully and FailureMessage is not defined.
---@field FailureMessage CS.Barotrauma.LocalizedString
---@field protected IsClient boolean
---@field Level CS.Barotrauma.Level
---@field Messages CS.Barotrauma.LocalizedString[]
--- Is there more path to the destination remaining after the current level (i.e. is this a multi-level mission that's not yet at the last level?)
---@field MorePathToDestinationRemaining boolean
---@field Name CS.Barotrauma.LocalizedString
---@field NameWithContentPackage CS.Barotrauma.RichString
--- Shown if the mission was neither Completed or Failed. If not defined, the FailureMessage is used if the mission was not completed.
---@field NeutralResultMessage CS.Barotrauma.LocalizedString
--- Why was the outpost considered destroyed? Only relevant in outpost missions with the FailureCondition set to OutpostDestroyed.
---@field OutpostDestroyedReason CS.Barotrauma.Mission.OutpostDestroyedState
--- If set, this mission is treated as a "chain" of missions leading up to the destination location. In practice, when this mission instance completes, an identical mission is placed on the next LocationConnection towards the destination.
---@field PathToDestination CS.Barotrauma.Location[]
---@field ReputationRewards CS.Barotrauma.MissionPrefab.ReputationReward[]
---@field RequiresSpecificWreck boolean
---@field Reward integer
---@field ShowInMenus boolean
---@field SonarIconIdentifier CS.Barotrauma.Identifier
---@field SonarLabels fun(): CS.System.ValueTuple<CS.Barotrauma.LocalizedString, CS.Microsoft.Xna.Framework.Vector2>
---@field State integer
--- Shown if the mission has been Completed.
---@field SuccessMessage CS.Barotrauma.LocalizedString
---@field TimeLimitReached boolean
---@field TimesAttempted integer
---@field WorldStepsSinceUnlocked integer
--- How many world steps until the mission expires (= is removed from the available missions with no other effects). Unlike TimeLimitWorldSteps, the expiry doesn't progress while the mission is available in the players' location or being played. -1 = never expires. Set by ExpireAfter.
---@field WorldStepsUntilExpiry integer
--- The condition that must be met for the mission to fail. Note that not winning is not the same as failing - a mission can also be neither success or failure, in which case it can be reattempted.
---@field FailureCondition CS.Barotrauma.Mission.MissionResultCondition
---@field ForceFailure boolean
---@field ForceRetry boolean
---@field Headers CS.Barotrauma.LocalizedString[]
---@field Locations CS.Barotrauma.Location[]
---@field OnMissionStateChanged fun(obj: CS.Barotrauma.Mission)
--- Where was this mission received from? Affects which faction we give reputation for if the mission is configured to give reputation for the faction that gave the mission. Defaults to Locations[0]
---@field OriginLocation CS.Barotrauma.Location
---@field Prefab CS.Barotrauma.MissionPrefab
---@field protected characterConfig CS.Barotrauma.ContentXElement
---@field protected characterItems table<CS.Barotrauma.Character, CS.Barotrauma.Item[]>
---@field protected characters CS.Barotrauma.Character[]
---@field protected completeCheckDataAction CS.Barotrauma.CheckDataAction
---@field private completed boolean
---@field private delayedTriggerEvents CS.Barotrauma.Mission.DelayedTriggerEvent[]
---@field protected description CS.Barotrauma.LocalizedString
---@field protected descriptionWithoutReward CS.Barotrauma.LocalizedString
---@field protected failed boolean
---@field private failureMessage CS.Barotrauma.LocalizedString
--- The reward that was actually given from completing the mission, taking any talent bonuses into account (some of which may not be possible to determine in advance)
---@field private finalReward integer | nil
---@field private initialOutpostDwellerCount integer | nil
---@field protected level CS.Barotrauma.Level
---@field missionMessageShown boolean
---@field private neutralResultMessage CS.Barotrauma.LocalizedString
--- The percentage of the sub that needs to be flooded for it to be considered destroyed for the purposes of OutpostDestroyed. E.g. a value of 0.8 would mean that the outpost is considered destroyed if more than 80% of it's volume is flooded.
---@field private outpostDestroyedWhenFloodedThreshold number
--- The amount of outpost NPCs left below which the outpost is considered destroyed for the purposes of OutpostDestroyed. E.g. a value of 0.2 would mean that the outpost is considered destroyed if less than 20% of the NPCs are alive.
---@field private outpostDestroyedWhenNPCsBelowThreshold number
---@field private outpostReactor CS.Barotrauma.Item
---@field protected state integer
--- The amount of crew left below which the submarine is considered incapacitated for the purposes of SubmarineIncapacitated. E.g. a value of 0.2 would mean that the sub is considered incapacitated if it's flooded and there's less than 20% of the initial crew alive and on board.
---@field private submarineIncapacitatedWhenCrewBelowThreshold number
--- The percentage of the sub that needs to be flooded for the purposes of SubmarineIncapacitated. E.g. a value of 0.5 would mean that the sub is considered incapacitated if more than 50% of it's volume is flooded and the crew is below submarineIncapacitatedWhenCrewBelowThreshold.
---@field private submarineIncapacitatedWhenSubFloodedThreshold number
---@field private successMessage CS.Barotrauma.LocalizedString
CS.Barotrauma.Mission = {}

---@param levelData CS.Barotrauma.LevelData
function CS.Barotrauma.Mission.AdjustLevelData(levelData) end

---@private
---@param actions fun(): CS.Barotrauma.EventAction
function CS.Barotrauma.Mission.ApplyActions(actions) end

function CS.Barotrauma.Mission.ApplyActionsOnComplete() end

function CS.Barotrauma.Mission.ApplyActionsOnFailure() end

---@private
---@return number
function CS.Barotrauma.Mission.CalculateDifficultyXPMultiplier() end

--- Calculates the final reward after talent bonuses have been applied. Note that this triggers talent effects of the type OnGainMissionMoney, and should only be called once when the mission is completed!
---@private
---@param sub CS.Barotrauma.Submarine
function CS.Barotrauma.Mission.CalculateFinalReward(sub) end

---@protected
---@param change CS.Barotrauma.LocationTypeChange
function CS.Barotrauma.Mission.ChangeLocationType(change) end

---@param attackedCharacter CS.Barotrauma.Character
---@param attacker CS.Barotrauma.Character
---@param attackResult CS.Barotrauma.AttackResult
function CS.Barotrauma.Mission.CharacterAttacked(attackedCharacter, attacker, attackResult) end

function CS.Barotrauma.Mission.CheckDestinationStillValid() end

---@protected
---@param conditionToMeet CS.Barotrauma.Mission.MissionResultCondition
---@param referenceSub CS.Barotrauma.Submarine
---@param characters fun(): CS.Barotrauma.Character
---@return boolean
---@overload fun(conditionToMeet: CS.Barotrauma.Mission.MissionResultCondition, referenceSub: CS.Barotrauma.Submarine, characters: (fun(): CS.Barotrauma.Character)): boolean, CS.Barotrauma.Mission.OutpostDestroyedState
function CS.Barotrauma.Mission.CheckMissionResultCondition(conditionToMeet, referenceSub, characters) end

--- Makes the mission progress towards the next location in the path, if a path to destination has been set. (In practice unlocks an identical mission heading towards the destination)
---@private
function CS.Barotrauma.Mission.ContinuePathTowardsDestination() end

---@protected
---@param humanPrefab CS.Barotrauma.HumanPrefab
---@param characters CS.Barotrauma.Character[]
---@param characterItems table<CS.Barotrauma.Character, CS.Barotrauma.Item[]>
---@param submarine CS.Barotrauma.Submarine
---@param teamType CS.Barotrauma.CharacterTeamType
---@param positionToStayIn CS.Barotrauma.ISpatialEntity
---@param humanPrefabRandSync? CS.Barotrauma.Rand.RandSync
---@return CS.Barotrauma.Character
function CS.Barotrauma.Mission.CreateHuman(humanPrefab, characters, characterItems, submarine, teamType, positionToStayIn, humanPrefabRandSync) end

---@protected
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Mission.DeadOrCaptured(character) end

---@protected
---@param transitionType CS.Barotrauma.CampaignMode.TransitionType
---@return boolean
function CS.Barotrauma.Mission.DetermineCompleted(transitionType) end

---@private
---@param crew fun(): CS.Barotrauma.Character
---@param experienceGain integer
function CS.Barotrauma.Mission.DistributeExperienceToCrew(crew, experienceGain) end

---@param crew fun(): CS.Barotrauma.Character
---@param totalReward integer
---@return integer
function CS.Barotrauma.Mission.DistributeRewardsToCrew(crew, totalReward) end

---@param transitionType CS.Barotrauma.CampaignMode.TransitionType
function CS.Barotrauma.Mission.End(transitionType) end

---@protected
---@param completed boolean
function CS.Barotrauma.Mission.EndMissionSpecific(completed) end

---@protected
---@param element CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.ItemPrefab
function CS.Barotrauma.Mission.FindItemPrefab(element) end

---@private
---@return fun(): CS.Barotrauma.Character
function CS.Barotrauma.Mission.FindOutpostDwellers() end

--- Calculates the base reward, can be overridden for different mission types
---@param sub CS.Barotrauma.Submarine
---@return number
function CS.Barotrauma.Mission.GetBaseReward(sub) end

---@protected
---@param itemPrefab CS.Barotrauma.ItemPrefab
---@param targetSub CS.Barotrauma.Submarine
---@return CS.Microsoft.Xna.Framework.Vector2 | nil
---@return CS.Barotrauma.Submarine
function CS.Barotrauma.Mission.GetCargoSpawnPosition(itemPrefab, targetSub) end

--- Get the final reward, taking talent bonuses into account if the mission has concluded and the talents modified the reward accordingly.
---@param sub CS.Barotrauma.Submarine
---@return integer
function CS.Barotrauma.Mission.GetFinalReward(sub) end

---@protected
---@param element CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.HumanPrefab
function CS.Barotrauma.Mission.GetHumanPrefabFromElement(element) end

---@protected
---@param tags fun(): CS.Barotrauma.Identifier
---@param levelData CS.Barotrauma.LevelData
---@param submarineSelector fun(arg: CS.Barotrauma.SubmarineInfo): boolean
---@param submarineTypeName string
---@return CS.Barotrauma.SubmarineInfo
function CS.Barotrauma.Mission.GetRandomSubmarineByTagsAndDifficulty(tags, levelData, submarineSelector, submarineTypeName) end

---@private
---@param reputationReward CS.Barotrauma.MissionPrefab.ReputationReward
---@param preview boolean
---@return number
function CS.Barotrauma.Mission.GetReputationRewardAmount(reputationReward, preview) end

--- Calculates the available monetary reward, taking into account universal modifiers such as campaign settings.
---@param sub CS.Barotrauma.Submarine
---@return integer
function CS.Barotrauma.Mission.GetReward(sub) end

---@param crew fun(): CS.Barotrauma.Character
---@param rewardDistribution? integer
---@return integer
function CS.Barotrauma.Mission.GetRewardDistibutionSum(crew, rewardDistribution) end

---@param rewardDistribution integer
---@param crew fun(): CS.Barotrauma.Character
---@param reward CS.Barotrauma.Option<integer>
---@return CS.System.ValueTuple<integer, integer, number>
function CS.Barotrauma.Mission.GetRewardShare(rewardDistribution, crew, reward) end

---@private
---@param sub CS.Barotrauma.Submarine
---@return CS.Barotrauma.SpawnAction.SpawnLocationType
function CS.Barotrauma.Mission.GetSpawnLocationTypeFromSubmarineType(sub) end

--- How many world steps until the mission reaches its final destination (e.g. until a transport sub arrives at its destination)? Takes into account the remaining levels on multi-level missions. Null if the mission has no time limit.
---@return integer | nil
function CS.Barotrauma.Mission.GetWorldStepsUntilDestinationReached() end

---@protected
---@param character CS.Barotrauma.Character
---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.Mission.InitCharacter(character, element) end

--- Call to load character elements to be spawned. Has to be implemented (and synced) separately per each mission.
---@protected
---@param submarine CS.Barotrauma.Submarine
function CS.Barotrauma.Mission.InitCharacters(submarine) end

---@private
---@return boolean
---@return CS.Barotrauma.Mission.OutpostDestroyedState
function CS.Barotrauma.Mission.IsOutpostDestroyed() end

---@private
---@param sub CS.Barotrauma.Submarine
---@return boolean
function CS.Barotrauma.Mission.IsSubmarineIncapacitated(sub) end

---@protected
---@param humanPrefab CS.Barotrauma.HumanPrefab
---@param element CS.System.Xml.Linq.XElement
---@param submarine CS.Barotrauma.Submarine
---@return CS.Barotrauma.Character
function CS.Barotrauma.Mission.LoadHuman(humanPrefab, element, submarine) end

---@protected
---@param monsterPrefab CS.Barotrauma.CharacterPrefab
---@param element CS.System.Xml.Linq.XElement
---@param submarine CS.Barotrauma.Submarine
---@return CS.Barotrauma.Character
function CS.Barotrauma.Mission.LoadMonster(monsterPrefab, element, submarine) end

---@param locations CS.Barotrauma.Location[]
---@param seed string
---@param requireCorrectLocationType boolean
---@param missionTypes fun(): CS.Barotrauma.Identifier
---@param isSinglePlayer? boolean
---@param isCampaign? boolean
---@param difficultyLevel number | nil
---@return CS.Barotrauma.Mission
---@overload fun(locations: CS.Barotrauma.Location[], rand: CS.Barotrauma.MTRandom, requireCorrectLocationType: boolean, missionTypes: (fun(): CS.Barotrauma.Identifier), isSinglePlayer?: boolean, isCampaign?: boolean, difficultyLevel: (number | nil)): CS.Barotrauma.Mission
function CS.Barotrauma.Mission.LoadRandom(locations, seed, requireCorrectLocationType, missionTypes, isSinglePlayer, isCampaign, difficultyLevel) end

---@protected
---@param previousState integer
function CS.Barotrauma.Mission.MissionStateChanged(previousState) end

---@protected
---@param message CS.Barotrauma.LocalizedString
---@param color? boolean
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.Mission.ModifyMessage(message, color) end

---@param progressExpiry? boolean
function CS.Barotrauma.Mission.ProgressWorld(progressExpiry) end

---@private
---@param sub CS.Barotrauma.Submarine
function CS.Barotrauma.Mission.RefreshDescriptionAndMessages(sub) end

---@param message CS.Barotrauma.LocalizedString
---@param sub CS.Barotrauma.Submarine
---@param replaceReward? boolean
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.Mission.ReplaceVariablesInMissionMessage(message, sub, replaceReward) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.Mission.ServerWrite(msg) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Mission.ServerWriteInitial(msg, c) end

---@param path fun(): CS.Barotrauma.Location
function CS.Barotrauma.Mission.SetPathToDestination(path) end

---@return boolean
function CS.Barotrauma.Mission.ShouldBeRemovedFromLocation() end

---@protected
---@param missionState integer
function CS.Barotrauma.Mission.ShowMessage(missionState) end

---@private
---@param missionState integer
function CS.Barotrauma.Mission.ShowMessageProjSpecific(missionState) end

---@param level CS.Barotrauma.Level
function CS.Barotrauma.Mission.Start(level) end

---@protected
---@param level CS.Barotrauma.Level
function CS.Barotrauma.Mission.StartMissionSpecific(level) end

---@param structure CS.Barotrauma.Structure
---@param damageAmount number
---@param attacker CS.Barotrauma.Character
function CS.Barotrauma.Mission.StructureDamaged(structure, damageAmount, attacker) end

---@private
---@param trigger CS.Barotrauma.MissionPrefab.TriggerEvent
function CS.Barotrauma.Mission.TriggerEvent(trigger) end

---@private
---@param trigger CS.Barotrauma.MissionPrefab.TriggerEvent
function CS.Barotrauma.Mission.TryTriggerEvent(trigger) end

---@private
---@param state integer
function CS.Barotrauma.Mission.TryTriggerEvents(state) end

---@param deltaTime number
function CS.Barotrauma.Mission.Update(deltaTime) end

---@protected
---@param deltaTime number
function CS.Barotrauma.Mission.UpdateMissionSpecific(deltaTime) end

---@class CS.Barotrauma.Mission.DelayedTriggerEvent
---@field Delay number
---@field TriggerEvent CS.Barotrauma.MissionPrefab.TriggerEvent
---@overload fun(triggerEvent: CS.Barotrauma.MissionPrefab.TriggerEvent, delay: number): CS.Barotrauma.Mission.DelayedTriggerEvent
CS.Barotrauma.Mission.DelayedTriggerEvent = {}

---@enum CS.Barotrauma.Mission.MissionResultCondition
CS.Barotrauma.Mission.MissionResultCondition = {
    CrewEliminated = 0,
    AnyoneFromCrewSurvived = 1,
    Never = 2,
    Always = 3,
    SubmarineIncapacitated = 4,
    SubmarineNotIncapacitated = 5,
    OutpostDestroyed = 6,
}

---@enum CS.Barotrauma.Mission.OutpostDestroyedState
CS.Barotrauma.Mission.OutpostDestroyedState = {
    None = 0,
    ReactorDestroyed = 1,
    TooManyNPCsKilled = 2,
    TooFlooded = 3,
}

---@class CS.Barotrauma.MissionMode: CS.Barotrauma.GameMode
---@field Missions fun(): CS.Barotrauma.Mission
---@field private missions CS.Barotrauma.Mission[]
CS.Barotrauma.MissionMode = {}

function CS.Barotrauma.MissionMode.ShowStartMessage() end

---@protected
---@param missionPrefabs fun(): CS.Barotrauma.MissionPrefab
---@param missionClasses table<CS.Barotrauma.Identifier, CS.System.Type>
---@return fun(): CS.Barotrauma.MissionPrefab
function CS.Barotrauma.MissionMode.ValidateMissionPrefabs(missionPrefabs, missionClasses) end

---@param missionTypes fun(): CS.Barotrauma.Identifier
---@param missionClasses table<CS.Barotrauma.Identifier, CS.System.Type>
---@return fun(): CS.Barotrauma.Identifier
function CS.Barotrauma.MissionMode.ValidateMissionTypes(missionTypes, missionClasses) end

---@class CS.Barotrauma.MissionPrefab: CS.Barotrauma.PrefabWithUintIdentifier
---@field AchievementIdentifier CS.Barotrauma.Identifier
---@field ActionsOnComplete CS.Barotrauma.EventAction[]
--- If set to true, the ActionsOnComplete are only executed if the mission is completed in the campaign mode.
---@field ActionsOnCompleteCampaignOnly boolean
---@field ActionsOnFailure CS.Barotrauma.EventAction[]
--- If set to true, the ActionsOnFailure are only executed if the mission is failed in the campaign mode.
---@field ActionsOnFailureCampaignOnly boolean
--- Flat experience gain when completing the mission. Added on top of the XP gain calculated based on the mission reward.
---@field AdditionalExperienceGain number
--- Can there be multiple instances of this mission in the same level? Use with caution, since most missions aren't designed to work like this. In the vanilla game, used to allow multiple submarines to transport things through the same level - however, only one of the missions in the level spawns a sub, see DisallowSubSpawnWithMissionsOfSameType
---@field AllowMultipleInSameLevel boolean
---@field AllowOtherMissionsInLevel boolean
---@field AllowOutpostNPCs boolean
--- If set, the players can choose which outpost is used for the mission (selected from the outposts that have this tag). Only works in multiplayer.
---@field AllowOutpostSelectionFromTag CS.Barotrauma.Identifier
--- If set, the players can choose a procedurally generated outpost for the mission. Only works in multiplayer, and when AllowOutpostSelectionFromTag is set (if it's not, the outpost is always procedurally generated).
---@field AllowOutpostSelectionProcedurallyGenerated boolean
--- If DisallowMissionsOfSameType is enabled, can another mission of the same type replace this one when attempting to unlock it in the same level. Can be used e.g. to allow special abandoned outpost missions to replace the pre-generated ones.
---@field AllowReplacingWithMissionOfSameType boolean
--- Are other missions allowed to replace in the level (see ReplaceOtherMissionsInLevel)
---@field AllowReplacingWithOtherMissions boolean
---@field AllowRetry boolean
--- The mission can only be received when travelling from a location of the first type to a location of the second type
---@field AllowedConnectionTypes CS.System.ValueTuple<CS.Barotrauma.Identifier, CS.Barotrauma.Identifier>[]
--- If enabled, locations this mission takes place in cannot change their type
---@field BlockLocationTypeChanges boolean
---@field CampaignOnly boolean
---@field Commonness integer
--- If enabled, reaching the TimeLimitWorldSteps completes the mission instead of failing it.
---@field CompleteWhenTimeLimitReached boolean
---@field ConfigElement CS.Barotrauma.ContentXElement
---@field Description CS.Barotrauma.LocalizedString
--- Displayed difficulty (indicator)
---@field Difficulty integer | nil
--- Prevents the player from being able to leave their current location until this mission is completed.
---@field DisallowLeavingLocation boolean
--- When enabled, missions of the same type aren't allowed to trigger in the same level.
---@field DisallowMissionsOfSameType boolean
--- Prevents the player from being able to save until this mission is completed.
---@field DisallowSaving boolean
--- Should the locations along the path be discovered as the mission progresses towards the destination? Only relevant on multi-level missions (see PathToDestination)?
---@field DiscoverPathAsProgressing boolean
---@field ExperienceMultiplier number
--- Shown if the mission has Failed, or if the mission was not completed successfully and FailureMessage is not defined.
---@field FailureMessage CS.Barotrauma.LocalizedString
--- When enabled, taking items from outposts is not considered stealing.
---@field ForceAllowStealing boolean
--- When enabled, outposts are always destructible regardless of the DestructibleOutposts server setting.
---@field ForceDestructibleOutposts boolean
--- When set, the outpost is set to belong to this faction in the mission mode. Maybe necessary in e.g. outpost combat missions to get faction-specific security to spawn.
---@field ForceOutpostFactionInMissionMode CS.Barotrauma.Identifier
---@field ForceOutpostGenerationParameters CS.Barotrauma.Identifier
--- Outpost generation parameters that are forced to be used when the mission is active (includes PvP mode).
---@field ForceOutpostGenerationParametersInMissionMode CS.Barotrauma.Identifier
--- When set, the outpost is set to belong to this team in the mission mode. One possible usage of the field is to make the outpost hostile to the players by setting the team to Team2, or to make them consider your crew the same team by setting the team to Team1 (which will allow you to e.g. freely take items from the outpost).
---@field ForceOutpostTeamInMissionMode CS.Barotrauma.CharacterTeamType | nil
---@field ForceRespawnInsideOutpost boolean
---@field ForceRespawnMode CS.Barotrauma.Networking.RespawnMode | nil
---@field ForceTeam1SpawnInsideSub boolean
---@field ForceTeam2SpawnInsideSub boolean
--- ID cards that should be given to everyone in the mission mode when the mission is active (includes PvP mode).
---@field GiveIdCardTagsToEveryoneInMissionMode CS.Barotrauma.Identifier[]
---@field Headers CS.Barotrauma.LocalizedString[]
--- Missions that aren't shown in menus can't be selected by the player, so they (and side objectives) are always selected automatically when available in a level.
---@field IsSelectedAutomatically boolean
--- Makes the mission not count for the maximum mission limit, and forces it to always be selected when it's available in a level.
---@field IsSideObjective boolean
---@field LoadSubmarines boolean
--- If set, a notification about the mission is displayed in the "news crawl" at the bottom of the campaign map when the mission unlocks.
---@field MapNotificationOnUnlock string
--- The actual maximum difficulty of the level allowed for this mission to trigger.
---@field MaxLevelDifficulty integer
---@field MaxProgressState integer
---@field Messages CS.Barotrauma.LocalizedString[]
--- The actual minimum difficulty of the level allowed for this mission to trigger.
---@field MinLevelDifficulty integer
---@field MissionClass CS.System.Type
---@field MultiplayerOnly boolean
---@field Name CS.Barotrauma.LocalizedString
--- Shown if the mission was neither Completed or Failed. If not defined, the FailureMessage is used if the mission was not completed.
---@field NeutralResultMessage CS.Barotrauma.LocalizedString
---@field ParentPrefab CS.Barotrauma.MissionPrefab
---@field ProgressBarLabel CS.Barotrauma.LocalizedString
--- If enabled, this mission will replace any other missions taking place in the same level, assuming they are allowed to be replaced AllowReplacingWithOtherMissions.
---@field ReplaceOtherMissionsInLevel boolean
---@field ReputationRewards CS.Barotrauma.MissionPrefab.ReputationReward[]
---@field RequireBeaconStation boolean
---@field RequireCave boolean
---@field RequireRuin boolean
---@field RequireThalamusWreck boolean
---@field RequireWreck boolean
--- The destination of the mission must belong to this faction. If None, it must not belong to any faction. If the owner of the destination changes to an invalid faction while the mission is active, the mission is removed.
---@field RequiredDestinationFaction CS.Barotrauma.Identifier
--- The mission can only happen in locations owned by this faction. In the mission mode, the location is forced to be owned by this faction.
---@field RequiredLocationFaction CS.Barotrauma.Identifier
---@field Reward integer
---@field RewardDefinedInXML boolean
--- Should the arrival time (time after which the mission completes/fails) be shown on the campaign map? Only relevant if ShowOnMap is true.
---@field ShowArrivalTime boolean
--- Should the success/failure icon be shown on the mission in the round summary and tab menu? Can be disabled on missions where success/failure is not clear-cut from the player's point of view (e.g. encountering a neutral submarine that continues its journey counts as a failure).
---@field ShowCompletionState boolean
---@field ShowEndMessage CS.Barotrauma.MissionPrefab.CompletionCondition
--- Note: use ShowInMenus to get the state of the mission to be taken into account for missions that are only shown after reaching a certain state.
---@field ShowInMenus boolean
--- If set, the mission will be shown in menus after it reaches this state.
---@field ShowInMenusAfterReachingState integer
--- Should the mission be visible as an icon on the campaign map?
---@field ShowOnMap boolean
---@field ShowProgressBar boolean
---@field ShowProgressInNumbers boolean
---@field ShowSonarLabels boolean
---@field ShowStartMessage boolean
--- Should the start message be shown at the start of the round even if the mission is hidden from menus at that point (see ShowInMenus and ShowInMenusAfterReachingState)? Requires ShowStartMessage to be enabled.
---@field ShowStartMessageWhenHidden boolean
---@field SingleplayerOnly boolean
---@field SonarIconIdentifier CS.Barotrauma.Identifier
---@field SonarLabel CS.Barotrauma.LocalizedString
---@field SpawnBeaconStationInMiddle boolean
--- Shown if the mission has been Completed.
---@field SuccessMessage CS.Barotrauma.LocalizedString
---@field Tags fun(): CS.Barotrauma.Identifier
---@field TextIdentifier CS.Barotrauma.Identifier
--- The mission will automatically fail if it hasn't been completed in this many world steps. World steps are advanced between rounds and roughly correspond to 10 minutes of in-game time. The property is intended for missions that have been unlocked in a level somewhere else on the map. A value of -1 means no time limit. Defaults to -1.
---@field TimeLimitWorldSteps integer
---@field Type CS.Barotrauma.Identifier
--- Show entities belonging to these sub categories when the mission starts
---@field UnhideEntitySubCategories string[]
---@field VariantOf CS.Barotrauma.Identifier
--- The mission can only be received in these location types
---@field AllowedLocationTypes CS.Barotrauma.Identifier[]
--- When should the mission continue towards the destination if it's a multi-level mission (see PathToDestination)?
---@field ContinuePathCondition CS.Barotrauma.MissionPrefab.CompletionCondition
---@field DataRewards CS.System.ValueTuple<CS.Barotrauma.Identifier, any, CS.Barotrauma.SetDataAction.OperationType>[]
---@field LocationTypeChangeOnCompleted CS.Barotrauma.LocationTypeChange
---@field TriggerEvents CS.Barotrauma.MissionPrefab.TriggerEvent[]
---@field private constructor CS.System.Reflection.ConstructorInfo
---@field private originalElement CS.Barotrauma.ContentXElement
--- The keys here are for backwards compatibility, tying the old mission types to the appropriate class. Now the mission class is defined by the name of the mission element, and the type can be any arbitrary string.
---@field CoOpMissionClasses table<CS.Barotrauma.Identifier, CS.System.Type>
---@field HiddenMissionTypes fun(): CS.Barotrauma.Identifier
---@field MaxDifficulty integer
---@field MinDifficulty integer
---@field Prefabs fun(): CS.Barotrauma.MissionPrefab
--- The keys here are for backwards compatibility, tying the old mission types to the appropriate class. Now the mission class is defined by the name of the mission element, and the type can be any arbitrary string.
---@field PvPMissionClasses table<CS.Barotrauma.Identifier, CS.System.Type>
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.MissionsFile): CS.Barotrauma.MissionPrefab
CS.Barotrauma.MissionPrefab = {}

--- Checks mission prefabs for errors. Must be ran after all content has been loaded, because the checks rely on e.g. location types being loaded.
function CS.Barotrauma.MissionPrefab.CheckForErrors() end

function CS.Barotrauma.MissionPrefab.Dispose() end

---@private
---@param element CS.Barotrauma.ContentXElement
---@return CS.System.Type
function CS.Barotrauma.MissionPrefab.FindMissionClass(element) end

---@private
---@param element CS.Barotrauma.ContentXElement
---@param missionClass CS.System.Type
---@return CS.System.Reflection.ConstructorInfo
function CS.Barotrauma.MissionPrefab.FindMissionConstructor(element, missionClass) end

--- Returns all mission types that can be selected in the server lobby, excluding any special, hidden ones like EndMission (the mission at the end of the campaign)
---@return fun(): CS.Barotrauma.Identifier
function CS.Barotrauma.MissionPrefab.GetAllMultiplayerSelectableMissionTypes() end

---@param parent CS.Barotrauma.MissionPrefab
function CS.Barotrauma.MissionPrefab.InheritFrom(parent) end

---@param locations CS.Barotrauma.Location[]
---@param sub CS.Barotrauma.Submarine
---@return CS.Barotrauma.Mission
function CS.Barotrauma.MissionPrefab.Instantiate(locations, sub) end

---@param from CS.Barotrauma.Location
---@param to CS.Barotrauma.Location
---@return boolean
function CS.Barotrauma.MissionPrefab.IsAllowed(from, to) end

--- Inclusive (matching the min an max values is accepted).
---@param difficulty number
---@return boolean
function CS.Barotrauma.MissionPrefab.IsAllowedDifficulty(difficulty) end

---@private
---@param variantOf CS.Barotrauma.MissionPrefab
function CS.Barotrauma.MissionPrefab.ParseConfigElement(variantOf) end

---@return string
function CS.Barotrauma.MissionPrefab.ToString() end

---@enum CS.Barotrauma.MissionPrefab.CompletionCondition
CS.Barotrauma.MissionPrefab.CompletionCondition = {
    Always = 0,
    True = 0,
    Never = 1,
    False = 1,
    OnlyWhenCompleted = 2,
    OnlyWhenFailed = 3,
}

---@class CS.Barotrauma.MissionPrefab.ReputationReward
---@field Amount number
---@field AmountForOpposingFaction number
---@field FactionIdentifier CS.Barotrauma.Identifier
---@overload fun(element: CS.System.Xml.Linq.XElement): CS.Barotrauma.MissionPrefab.ReputationReward
CS.Barotrauma.MissionPrefab.ReputationReward = {}

---@class CS.Barotrauma.MissionPrefab.TriggerEvent
---@field CampaignOnly boolean
---@field Delay number
---@field EventIdentifier CS.Barotrauma.Identifier
---@field EventTag CS.Barotrauma.Identifier
---@field Probability number
---@field State integer
---@overload fun(element: CS.System.Xml.Linq.XElement): CS.Barotrauma.MissionPrefab.TriggerEvent
CS.Barotrauma.MissionPrefab.TriggerEvent = {}

---@class CS.Barotrauma.MissionsFile: CS.Barotrauma.GenericPrefabFile<CS.Barotrauma.MissionPrefab>
---@field protected Prefabs fun(): CS.Barotrauma.MissionPrefab
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.MissionsFile
CS.Barotrauma.MissionsFile = {}

---@protected
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.MissionPrefab
function CS.Barotrauma.MissionsFile.CreatePrefab(element) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.MissionsFile.MatchesPlural(identifier) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.MissionsFile.MatchesSingular(identifier) end

---@class CS.Barotrauma.ModUtils
CS.Barotrauma.ModUtils = {}

---@generic K
---@generic V
---@param generic0 userdata
---@param generic1 userdata
---@param dict table<K, V>
---@param key K
---@param valueFactory fun(): V
---@return V
function CS.Barotrauma.ModUtils.TryGetOrSet(generic0, generic1, dict, key, valueFactory) end

---@class CS.Barotrauma.ModUtils.Client
---@field package ClientList fun(): CS.Barotrauma.Networking.Client
CS.Barotrauma.ModUtils.Client = {}

---@package
---@param player string
---@param reason string
---@param range? boolean
---@param seconds? number
function CS.Barotrauma.ModUtils.Client.BanPlayer(player, reason, range, seconds) end

---@package
---@param client CS.Barotrauma.Networking.Client
---@return string
function CS.Barotrauma.ModUtils.Client.GetSteamId(client) end

---@package
---@param playerName string
function CS.Barotrauma.ModUtils.Client.UnbanPlayer(playerName) end

---@class CS.Barotrauma.ModUtils.Definitions
---@field LuaCsForBarotrauma string
CS.Barotrauma.ModUtils.Definitions = {}

---@class CS.Barotrauma.ModUtils.Environment
---@field IsMainThread boolean
---@field MainThreadId integer
---@field CurrentPlatform CS.Barotrauma.LuaCs.Data.Platform
---@field CurrentTarget CS.Barotrauma.LuaCs.Data.Target
CS.Barotrauma.ModUtils.Environment = {}

---@package
function CS.Barotrauma.ModUtils.Environment.SetCurrentThreadAsMain() end

---@class CS.Barotrauma.ModUtils.Game
CS.Barotrauma.ModUtils.Game = {}

---@return boolean
function CS.Barotrauma.ModUtils.Game.IsRoundInProgress() end

---@class CS.Barotrauma.ModUtils.IO
CS.Barotrauma.ModUtils.IO = {}

---@param filePath string
---@param fileDataFactory fun(): string
---@return CS.Barotrauma.ModUtils.IO.IOActionResultState
---@return string
function CS.Barotrauma.ModUtils.IO.CreateFilePath(filePath, fileDataFactory) end

---@param folder string
---@param pattern string
---@param option CS.System.IO.SearchOption
---@return fun(): string
function CS.Barotrauma.ModUtils.IO.FindAllFilesInDirectory(folder, pattern, option) end

---@param package CS.Barotrauma.ContentPackage
---@return string
function CS.Barotrauma.ModUtils.IO.GetContentPackageDir(package) end

---@param filePath string
---@param fileDataFactory fun(): string
---@param createFile? boolean
---@return CS.Barotrauma.ModUtils.IO.IOActionResultState
---@return string
function CS.Barotrauma.ModUtils.IO.GetOrCreateFileText(filePath, fileDataFactory, createFile) end

---@param filePath string
---@return string
---@overload fun(path: string, fileName: string): string
function CS.Barotrauma.ModUtils.IO.PrepareFilePathString(filePath) end

---@param fileName string
---@return string
function CS.Barotrauma.ModUtils.IO.SanitizeFileName(fileName) end

---@param path string
---@return string
function CS.Barotrauma.ModUtils.IO.SanitizePath(path) end

---@param filePath string
---@param fileText string
---@return CS.Barotrauma.ModUtils.IO.IOActionResultState
function CS.Barotrauma.ModUtils.IO.WriteFileText(filePath, fileText) end

---@generic T
---@param generic0 userdata
---@param filepath string
---@param typeFactory fun(): T
---@param createFile? boolean
---@return boolean
---@return T
function CS.Barotrauma.ModUtils.IO.LoadOrCreateTypeXml(generic0, filepath, typeFactory, createFile) end

---@enum CS.Barotrauma.ModUtils.IO.IOActionResultState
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

---@class CS.Barotrauma.ModUtils.ItemPrefab
CS.Barotrauma.ModUtils.ItemPrefab = {}

---@package
---@param itemNameOrId string
---@return CS.Barotrauma.ItemPrefab
function CS.Barotrauma.ModUtils.ItemPrefab.GetItemPrefab(itemNameOrId) end

---@class CS.Barotrauma.ModUtils.Logging
CS.Barotrauma.ModUtils.Logging = {}

---@param s string
function CS.Barotrauma.ModUtils.Logging.PrintError(s) end

---@param s string
function CS.Barotrauma.ModUtils.Logging.PrintMessage(s) end

---@param s string
function CS.Barotrauma.ModUtils.Logging.PrintWarning(s) end

---@class CS.Barotrauma.ModUtils.Threading
CS.Barotrauma.ModUtils.Threading = {}

---@param var integer
---@return boolean
---@return integer
function CS.Barotrauma.ModUtils.Threading.CheckIfClearAndSetBool(var) end

---@param var integer
---@return boolean
---@return integer
function CS.Barotrauma.ModUtils.Threading.CheckIfSetAndClearBool(var) end

---@param var integer
---@return boolean
---@return integer
function CS.Barotrauma.ModUtils.Threading.GetBool(var) end

---@param var integer
---@param value boolean
---@return nil
---@return integer
function CS.Barotrauma.ModUtils.Threading.SetBool(var, value) end

---@class CS.Barotrauma.MonsterEvent: CS.Barotrauma.Event
---@field DebugDrawPos CS.Microsoft.Xna.Framework.Vector2
---@field Monsters fun(): CS.Barotrauma.Character
---@field SpawnPending boolean
---@field SpawnPos CS.Microsoft.Xna.Framework.Vector2 | nil
--- Maximum amount of monsters to spawn. You can also use "Amount" if you want to spawn a fixed number of monsters.
---@field MaxAmount integer
--- Maximum number of the specific type of monster in the entire level. Can be used to prevent the event from spawning more monsters if there's already enough of that type of monster, e.g. spawned by another event or by a mission.
---@field MaxAmountPerLevel integer
--- Minimum amount of monsters to spawn. You can also use "Amount" if you want to spawn a fixed number of monsters.
---@field MinAmount integer
--- The monsters are spawned at least this distance away from the players and submarines.
---@field SpawnDistance number
--- Where should the monster spawn?
---@field SpawnPosType CS.Barotrauma.Level.PositionType
--- The name of the species to spawn
---@field SpeciesName CS.Barotrauma.Identifier
---@field private chosenPosition CS.Barotrauma.Level.InterestingPosition
--- Delay between spawning the monsters. Only relevant if the event spawns more than one monster.
---@field private delayBetweenSpawns number
---@field private disallowed boolean
---@field private monsters CS.Barotrauma.Character[]
--- Used for offsetting the spawns towards the end position of the level, so that they spawn farther afront the sub than normally. In pixels.
---@field private offset number
---@field private overridePlayDeadProbability number | nil
--- Number seconds before the event resets after all the monsters are dead. Can be used to make the event spawn monsters multiple times.
---@field private resetTime number
---@field private resetTimer number
--- Amount of random variance in the spawn position, in pixels. Can be used to prevent all the monsters from spawning at the exact same position.
---@field private scatter number
---@field private spawnPending boolean
--- If set, the monsters will spawn at a spawnpoint that has this tag. Only relevant for events that spawn monsters in a submarine, beacon station, wreck, outpost or ruin.
---@field private spawnPointTag string
---@field private spawnPos CS.Microsoft.Xna.Framework.Vector2 | nil
---@field private spawnReady boolean
---@overload fun(prefab: CS.Barotrauma.EventPrefab, seed: integer): CS.Barotrauma.MonsterEvent
CS.Barotrauma.MonsterEvent = {}

---@private
---@param affectSubImmediately boolean
function CS.Barotrauma.MonsterEvent.FindSpawnPosition(affectSubImmediately) end

---@private
---@return CS.Barotrauma.Level.InterestingPosition[]
function CS.Barotrauma.MonsterEvent.GetAvailableSpawnPositions() end

---@return string
function CS.Barotrauma.MonsterEvent.GetDebugInfo() end

---@return fun(): CS.Barotrauma.ContentFile
function CS.Barotrauma.MonsterEvent.GetFilesToPreload() end

---@private
---@param submarine CS.Barotrauma.Submarine
---@return number
function CS.Barotrauma.MonsterEvent.GetMinDistanceToSub(submarine) end

---@private
---@param acceptRemoteControlledSubs boolean
---@return CS.Barotrauma.Submarine
function CS.Barotrauma.MonsterEvent.GetReferenceSub(acceptRemoteControlledSubs) end

---@protected
---@param parentSet CS.Barotrauma.EventSet
function CS.Barotrauma.MonsterEvent.InitEventSpecific(parentSet) end

---@return string
function CS.Barotrauma.MonsterEvent.ToString() end

---@param deltaTime number
function CS.Barotrauma.MonsterEvent.Update(deltaTime) end

---@class CS.Barotrauma.MonsterMission: CS.Barotrauma.Mission
---@field DisallowExploreOutsideOutpost boolean
---@field SonarLabels fun(): CS.System.ValueTuple<CS.Barotrauma.LocalizedString, CS.Microsoft.Xna.Framework.Vector2>
---@field private allMonsters CS.Barotrauma.Character[]
---@field private currentWaveIndex integer
---@field private endTimer number
--- If the monsters are not killed, should it be considered to have failed (meaning the mission can't be reattempted unless AllowRetry is true?). Note that confusingly failing is not the same as "not completing the mission", but rather represents failing the mission to the point it can't be by default reattempted any longer.
---@field private failIfMonstersNotKilled boolean
---@field private maxSonarMarkerDistance number
--- Minimum distance from subs to spawn the monsters at, if there are suitable spawn positions that far away. If not set, defaults to 1/3 of the width of the level.
---@field private minDistFromSubs number | nil
---@field private monsterWaves CS.Barotrauma.MonsterMission.MonsterWave[]
--- If set to true, the monsters don't spawn at the same position, but a random suitable spawn position is chosen individually for each monster.
---@field private separateSpawnPositionForEachMonster boolean
---@field private sonarPositions CS.Microsoft.Xna.Framework.Vector2[]
---@field private spawnPosType CS.Barotrauma.Level.PositionType
---@field private spawnPositions CS.Microsoft.Xna.Framework.Vector2[]
--- How many seconds it takes for the monsters to appear at the start of the mission. Not really that relevant in normal levels where the monsters spawn quite far away from the sub, but can matter in outpost levels.
---@field private startDelay number
---@field private startTimer number
---@field private tempSonarPositions CS.Microsoft.Xna.Framework.Vector2[]
---@field private CompletedState integer
---@field private EndDelay number
---@overload fun(prefab: CS.Barotrauma.MissionPrefab, locations: CS.Barotrauma.Location[], sub: CS.Barotrauma.Submarine): CS.Barotrauma.MonsterMission
CS.Barotrauma.MonsterMission = {}

---@protected
---@param transitionType CS.Barotrauma.CampaignMode.TransitionType
---@return boolean
function CS.Barotrauma.MonsterMission.DetermineCompleted(transitionType) end

---@private
---@param monsterWave CS.Barotrauma.MonsterMission.MonsterWave
function CS.Barotrauma.MonsterMission.EnableWave(monsterWave) end

---@protected
---@param completed boolean
function CS.Barotrauma.MonsterMission.EndMissionSpecific(completed) end

---@private
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MonsterMission.GetSpawnPosition() end

---@private
---@param monsters fun(): CS.Barotrauma.Character
function CS.Barotrauma.MonsterMission.InitializeMonsters(monsters) end

---@param enemy CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.MonsterMission.IsEliminated(enemy) end

---@private
---@param element CS.Barotrauma.ContentXElement
---@param defaultForceSpawnAfter number | nil
---@param defaultDelayAfterPreviousWave number | nil
function CS.Barotrauma.MonsterMission.LoadMonsterWave(element, defaultForceSpawnAfter, defaultDelayAfterPreviousWave) end

---@protected
---@param previousState integer
function CS.Barotrauma.MonsterMission.MissionStateChanged(previousState) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.MonsterMission.ServerWriteInitial(msg, c) end

---@protected
---@param level CS.Barotrauma.Level
function CS.Barotrauma.MonsterMission.StartMissionSpecific(level) end

---@protected
---@param deltaTime number
function CS.Barotrauma.MonsterMission.UpdateMissionSpecific(deltaTime) end

---@class CS.Barotrauma.MonsterMission.MonsterWave
---@field DelayAfterPreviousWave number
---@field ForceSpawnAfter number
---@field ForcedSpawnTimer number
---@field MonsterPrefabs CS.System.ValueTuple<CS.Barotrauma.CharacterPrefab, CS.Microsoft.Xna.Framework.Point>[]
---@field Monsters CS.Barotrauma.Character[]
---@field TimerAfterPreviousWave number
---@overload fun(monsterPrefabs: CS.System.ValueTuple<CS.Barotrauma.CharacterPrefab, CS.Microsoft.Xna.Framework.Point>[], forceSpawnAfter: number, delayAfterPreviousWave: number): CS.Barotrauma.MonsterMission.MonsterWave
CS.Barotrauma.MonsterMission.MonsterWave = {}

---@class CS.Barotrauma.MultiPlayerCampaign: CS.Barotrauma.CampaignMode
---@field CampaignID integer
---@field ForceMapUI boolean
---@field GameOver boolean
---@field LastSaveID integer
---@field Paused boolean
---@field PurchasedHullRepairs boolean
---@field PurchasedItemRepairs boolean
---@field PurchasedLostShuttles boolean
---@field RoundID integer
---@field private characterData CS.Barotrauma.CharacterCampaignData[]
---@field private clientCheckTimer number
---@field private discardedCharacters CS.Barotrauma.CharacterCampaignData[]
---@field private forceMapUI boolean
---@field private lastSaveID integer
---@field private lastUpdateID table<CS.Barotrauma.MultiPlayerCampaign.NetFlags, integer>
---@field private purchasedHullRepairs boolean
---@field private purchasedItemRepairs boolean
---@field private purchasedLostShuttles boolean
--- Temporary backup storage for characters that have been overwritten by SaveSingleCharacter, this will be gone once the round ends or the server closes. Currently needed to enable the console command "revive" in ironman mode.
---@field replacedCharacterDataBackup CS.Barotrauma.CharacterCampaignData[]
---@field private savedExperiencePoints CS.Barotrauma.MultiPlayerCampaign.SavedExperiencePoints[]
--- Should the stores at the current location be sent to the clients on the next update?
---@field private storeSyncPending boolean
--- Have the stores at the current location changed since the last save (which is where the clients normally get them from)?
---@field private storesChangedSinceSave boolean
---@field private transactions fun(): CS.Barotrauma.NetWalletTransaction
---@field private walletsToCheck table<integer, CS.Barotrauma.Wallet>
--- How close a player needs to be to an NPC offering a campaign interaction (InteractionType) for the server to accept the changes made through it (such as store purchases). Larger than the default max interaction distance to give legit clients some leeway if their position is a bit off.
---@field MaxCampaignInteractionDistance number
---@field private clientCheckInterval number
---@field private currentCampaignID integer
---@overload fun(settings: CS.Barotrauma.CampaignSettings): CS.Barotrauma.MultiPlayerCampaign
CS.Barotrauma.MultiPlayerCampaign = {}

---@param connectedClients fun(): CS.Barotrauma.Networking.Client
function CS.Barotrauma.MultiPlayerCampaign.AssignClientCharacterInfos(connectedClients) end

---@param info CS.Barotrauma.SubmarineInfo
---@param client CS.Barotrauma.Networking.Client
---@return boolean
function CS.Barotrauma.MultiPlayerCampaign.CanPurchaseSub(info, client) end

---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.MultiPlayerCampaign.ClearSavedExperiencePoints(client) end

function CS.Barotrauma.MultiPlayerCampaign.DecrementAllLastUpdateIds() end

---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.MultiPlayerCampaign.DiscardClientCharacterData(client) end

---@protected
---@param transitionType CS.Barotrauma.CampaignMode.TransitionType
---@param newLevel CS.Barotrauma.LevelData
---@param leavingSub CS.Barotrauma.Submarine
---@param mirror boolean
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.MultiPlayerCampaign.DoLevelTransition(transitionType, newLevel, leavingSub, mirror) end

---@param transitionType? CS.Barotrauma.CampaignMode.TransitionType
function CS.Barotrauma.MultiPlayerCampaign.End(transitionType) end

---@param connectedClients fun(): CS.Barotrauma.Networking.Client
---@return table<CS.Barotrauma.Networking.Client, CS.Barotrauma.Job>
function CS.Barotrauma.MultiPlayerCampaign.GetAssignedJobs(connectedClients) end

---@param client CS.Barotrauma.Networking.Client
---@return integer
function CS.Barotrauma.MultiPlayerCampaign.GetBalance(client) end

---@return CS.Barotrauma.SubmarineInfo[]
function CS.Barotrauma.MultiPlayerCampaign.GetCampaignSubs() end

---@param characterInfo CS.Barotrauma.CharacterInfo
---@return CS.Barotrauma.CharacterCampaignData
function CS.Barotrauma.MultiPlayerCampaign.GetCharacterData(characterInfo) end

---@return string
function CS.Barotrauma.MultiPlayerCampaign.GetCharacterDataPathForLoading() end

---@return string
function CS.Barotrauma.MultiPlayerCampaign.GetCharacterDataPathForSaving() end

---@param loadPath string
---@return string
function CS.Barotrauma.MultiPlayerCampaign.GetCharacterDataSavePath(loadPath) end

---@param client CS.Barotrauma.Networking.Client
---@return CS.Barotrauma.CharacterCampaignData
function CS.Barotrauma.MultiPlayerCampaign.GetClientCharacterData(client) end

---@param flag CS.Barotrauma.MultiPlayerCampaign.NetFlags
---@return integer
function CS.Barotrauma.MultiPlayerCampaign.GetLastUpdateIdForFlag(flag) end

---@param client CS.Barotrauma.Networking.Client
---@return integer
function CS.Barotrauma.MultiPlayerCampaign.GetSavedExperiencePoints(client) end

---@param client CS.Barotrauma.Networking.Client
---@return CS.Barotrauma.Wallet
function CS.Barotrauma.MultiPlayerCampaign.GetWallet(client) end

---@param character CS.Barotrauma.Character
---@param interactionType CS.Barotrauma.CampaignMode.InteractionType
---@param maxDistance? number
---@return boolean
function CS.Barotrauma.MultiPlayerCampaign.HasCampaignInteractionAvailable(character, interactionType, maxDistance) end

function CS.Barotrauma.MultiPlayerCampaign.IncrementAllLastUpdateIds() end

---@param flag CS.Barotrauma.MultiPlayerCampaign.NetFlags
function CS.Barotrauma.MultiPlayerCampaign.IncrementLastUpdateIdForFlag(flag) end

---@private
function CS.Barotrauma.MultiPlayerCampaign.InitProjSpecific() end

---@private
---@param c CS.Barotrauma.Networking.Client
---@param flag CS.Barotrauma.MultiPlayerCampaign.NetFlags
---@return boolean
function CS.Barotrauma.MultiPlayerCampaign.IsFlagRequired(c, flag) end

---@private
---@param client CS.Barotrauma.Networking.Client
---@return boolean
function CS.Barotrauma.MultiPlayerCampaign.IsOwner(client) end

--- Loads the campaign from an XML element. Creates the map if it hasn't been created yet, otherwise updates the state of the map.
---@private
---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.MultiPlayerCampaign.Load(element) end

---@param path CS.Barotrauma.CampaignDataPath
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.MultiPlayerCampaign.LoadCampaign(path, client) end

---@protected
function CS.Barotrauma.MultiPlayerCampaign.LoadInitialLevel() end

---@param element CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.MultiPlayerCampaign
function CS.Barotrauma.MultiPlayerCampaign.LoadNew(element) end

function CS.Barotrauma.MultiPlayerCampaign.MoveDiscardedCharacterBalancesToBank() end

---@param location CS.Barotrauma.Location
function CS.Barotrauma.MultiPlayerCampaign.NotifyStoresChanged(location) end

---@private
---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sender CS.Barotrauma.Networking.Client
---@return table<CS.Barotrauma.Identifier, CS.Barotrauma.PurchasedItem[]>
function CS.Barotrauma.MultiPlayerCampaign.ReadPurchasedItems(msg, sender) end

---@private
---@param msg CS.Barotrauma.Networking.IReadMessage
---@return table<CS.Barotrauma.Identifier, CS.Barotrauma.SoldItem[]>
function CS.Barotrauma.MultiPlayerCampaign.ReadSoldItems(msg) end

---@param character CS.Barotrauma.Character
---@param refreshHealthData boolean
function CS.Barotrauma.MultiPlayerCampaign.RefreshCharacterCampaignData(character, refreshHealthData) end

---@param sender CS.Barotrauma.Networking.Client
function CS.Barotrauma.MultiPlayerCampaign.ResetSalaries(sender) end

---@param client CS.Barotrauma.Networking.Client
---@return CS.Barotrauma.CharacterCampaignData
function CS.Barotrauma.MultiPlayerCampaign.RestoreSingleCharacterFromBackup(client) end

--- Serializes the campaign and character data to XML.
---@param element CS.System.Xml.Linq.XElement
---@param isSavingOnLoading boolean
function CS.Barotrauma.MultiPlayerCampaign.Save(element, isSavingOnLoading) end

---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.MultiPlayerCampaign.SaveExperiencePoints(client) end

function CS.Barotrauma.MultiPlayerCampaign.SavePlayers() end

--- Load the current character save file and add/replace a single character's data with a new version immediately.
---@param newData CS.Barotrauma.CharacterCampaignData
---@param skipBackup? boolean
function CS.Barotrauma.MultiPlayerCampaign.SaveSingleCharacter(newData, skipBackup) end

---@param renamedCrewMember CS.System.ValueTuple<integer, string>
---@param firedCharacter CS.Barotrauma.CharacterInfo
---@param createNotification? boolean
function CS.Barotrauma.MultiPlayerCampaign.SendCrewState(renamedCrewMember, firedCharacter, createNotification) end

---@private
---@param client CS.Barotrauma.Networking.Client
---@param rejectedFlags CS.Barotrauma.MultiPlayerCampaign.NetFlags
function CS.Barotrauma.MultiPlayerCampaign.SendStoreChangesRejected(client, rejectedFlags) end

---@private
---@param clients fun(): CS.Barotrauma.Networking.Client
function CS.Barotrauma.MultiPlayerCampaign.SendStores(clients) end

--- Sends the stores to a client that has just joined the round, if they've changed since the save the client loaded the campaign from.
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.MultiPlayerCampaign.SendStoresIfChangedSinceSave(client) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sender CS.Barotrauma.Networking.Client
function CS.Barotrauma.MultiPlayerCampaign.ServerRead(msg, sender) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sender CS.Barotrauma.Networking.Client
function CS.Barotrauma.MultiPlayerCampaign.ServerReadCrew(msg, sender) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sender CS.Barotrauma.Networking.Client
function CS.Barotrauma.MultiPlayerCampaign.ServerReadMoney(msg, sender) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sender CS.Barotrauma.Networking.Client
function CS.Barotrauma.MultiPlayerCampaign.ServerReadRewardDistribution(msg, sender) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.MultiPlayerCampaign.ServerWrite(msg, c) end

---@param client CS.Barotrauma.Networking.Client
---@return CS.Barotrauma.CharacterCampaignData
function CS.Barotrauma.MultiPlayerCampaign.SetClientCharacterData(client) end

---@param flag CS.Barotrauma.MultiPlayerCampaign.NetFlags
---@param id integer
function CS.Barotrauma.MultiPlayerCampaign.SetLastUpdateIdForFlag(flag, id) end

function CS.Barotrauma.MultiPlayerCampaign.Start() end

function CS.Barotrauma.MultiPlayerCampaign.StartCampaignSetup() end

---@param mapSeed string
---@param settings CS.Barotrauma.CampaignSettings
---@return CS.Barotrauma.MultiPlayerCampaign
function CS.Barotrauma.MultiPlayerCampaign.StartNew(mapSeed, settings) end

---@param savePath string
---@param subPath string
---@param seed string
---@param startingSettings CS.Barotrauma.CampaignSettings
function CS.Barotrauma.MultiPlayerCampaign.StartNewCampaign(savePath, subPath, seed, startingSettings) end

---@protected
---@param client CS.Barotrauma.Networking.Client
---@param price integer
---@return boolean
function CS.Barotrauma.MultiPlayerCampaign.TryDeductFunds(client, price) end

---@private
---@param deltaTime number
function CS.Barotrauma.MultiPlayerCampaign.UpdateClientsToCheck(deltaTime) end

---@protected
---@param deltaTime number
function CS.Barotrauma.MultiPlayerCampaign.UpdateGameModeSpecific(deltaTime) end

---@private
function CS.Barotrauma.MultiPlayerCampaign.UpdateWallets() end

---@private
---@param flag CS.Barotrauma.MultiPlayerCampaign.NetFlags
---@return boolean
function CS.Barotrauma.MultiPlayerCampaign.ValidateFlag(flag) end

---@private
---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param purchasedItems table<CS.Barotrauma.Identifier, CS.Barotrauma.PurchasedItem[]>
---@overload fun(msg: CS.Barotrauma.Networking.IWriteMessage, soldItems: table<CS.Barotrauma.Identifier, CS.Barotrauma.SoldItem[]>)
function CS.Barotrauma.MultiPlayerCampaign.WriteItems(msg, purchasedItems) end

---@enum CS.Barotrauma.MultiPlayerCampaign.NetFlags
CS.Barotrauma.MultiPlayerCampaign.NetFlags = {
    Misc = 1,
    MapAndMissions = 2,
    UpgradeManager = 4,
    SubList = 8,
    ItemsInBuyCrate = 16,
    ItemsInSellFromSubCrate = 32,
    PurchasedItems = 128,
    SoldItems = 256,
    Reputation = 512,
    CharacterInfo = 2048,
}

---@class CS.Barotrauma.MultiPlayerCampaign.SavedExperiencePoints
---@field AccountId CS.Barotrauma.Option<CS.Barotrauma.Networking.AccountId>
---@field Address CS.Barotrauma.Networking.Address
---@field ExperiencePoints integer
---@overload fun(client: CS.Barotrauma.Networking.Client): CS.Barotrauma.MultiPlayerCampaign.SavedExperiencePoints
---@overload fun(element: CS.System.Xml.Linq.XElement): CS.Barotrauma.MultiPlayerCampaign.SavedExperiencePoints
CS.Barotrauma.MultiPlayerCampaign.SavedExperiencePoints = {}

---@class CS.Barotrauma.NPCConversationsFile: CS.Barotrauma.ContentFile
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.NPCConversationsFile
CS.Barotrauma.NPCConversationsFile = {}

function CS.Barotrauma.NPCConversationsFile.LoadFile() end

function CS.Barotrauma.NPCConversationsFile.Sort() end

function CS.Barotrauma.NPCConversationsFile.UnloadFile() end

---@class CS.Barotrauma.NPCPersonalityTrait: CS.Barotrauma.PrefabWithUintIdentifier
---@field Commonness number
---@field AllowedDialogTags string[]
---@field DisplayName CS.Barotrauma.LocalizedString
---@field private commonness number
---@field Traits fun(): CS.Barotrauma.NPCPersonalityTrait
---@overload fun(element: CS.System.Xml.Linq.XElement, file: CS.Barotrauma.NPCPersonalityTraitsFile): CS.Barotrauma.NPCPersonalityTrait
CS.Barotrauma.NPCPersonalityTrait = {}

function CS.Barotrauma.NPCPersonalityTrait.Dispose() end

---@param seed string
---@return CS.Barotrauma.NPCPersonalityTrait
function CS.Barotrauma.NPCPersonalityTrait.GetRandom(seed) end

---@class CS.Barotrauma.NPCPersonalityTraitsFile: CS.Barotrauma.GenericPrefabFile<CS.Barotrauma.NPCPersonalityTrait>
---@field protected Prefabs fun(): CS.Barotrauma.NPCPersonalityTrait
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.NPCPersonalityTraitsFile
CS.Barotrauma.NPCPersonalityTraitsFile = {}

---@protected
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.NPCPersonalityTrait
function CS.Barotrauma.NPCPersonalityTraitsFile.CreatePrefab(element) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.NPCPersonalityTraitsFile.MatchesPlural(identifier) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.NPCPersonalityTraitsFile.MatchesSingular(identifier) end

---@class CS.Barotrauma.NPCSet: CS.Barotrauma.Prefab
---@field Humans CS.Barotrauma.HumanPrefab[]
---@field Sets fun(): CS.Barotrauma.NPCSet
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.NPCSetsFile): CS.Barotrauma.NPCSet
CS.Barotrauma.NPCSet = {}

function CS.Barotrauma.NPCSet.Dispose() end

---@param setIdentifier CS.Barotrauma.Identifier
---@param npcidentifier CS.Barotrauma.Identifier
---@param logError? boolean
---@param contentPackageToLogInError CS.Barotrauma.ContentPackage
---@return CS.Barotrauma.HumanPrefab
---@overload fun(setIdentifier: CS.Barotrauma.Identifier, randSync: CS.Barotrauma.Rand.RandSync, logError?: boolean, contentPackageToLogInError: CS.Barotrauma.ContentPackage): CS.Barotrauma.HumanPrefab
function CS.Barotrauma.NPCSet.Get(setIdentifier, npcidentifier, logError, contentPackageToLogInError) end

---@class CS.Barotrauma.NPCSetsFile: CS.Barotrauma.GenericPrefabFile<CS.Barotrauma.NPCSet>
---@field protected Prefabs fun(): CS.Barotrauma.NPCSet
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.NPCSetsFile
CS.Barotrauma.NPCSetsFile = {}

---@protected
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.NPCSet
function CS.Barotrauma.NPCSetsFile.CreatePrefab(element) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.NPCSetsFile.MatchesPlural(identifier) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.NPCSetsFile.MatchesSingular(identifier) end

---@class CS.Barotrauma.NamedEvent<T>
---@field private events table<CS.Barotrauma.Identifier, fun(obj: T)>
---@overload fun(): CS.Barotrauma.NamedEvent<T>
CS.Barotrauma.NamedEvent = {}

---@class CS.Barotrauma.NestMission: CS.Barotrauma.Mission
---@field SonarLabels fun(): CS.System.ValueTuple<CS.Barotrauma.LocalizedString, CS.Microsoft.Xna.Framework.Vector2>
---@field private approachItemsRadius number
---@field private itemConfig CS.Barotrauma.ContentXElement
---@field private itemSpawnRadius number
---@field private items CS.Barotrauma.Item[]
---@field private monsterPrefabs CS.System.Tuple<CS.Barotrauma.CharacterPrefab, CS.Microsoft.Xna.Framework.Point>[]
---@field private monsterSpawnRadius number
---@field private nestObjectAmount integer
---@field private nestObjectRadius number
---@field private nestPosition CS.Microsoft.Xna.Framework.Vector2
---@field private requireDelivery boolean
---@field private selectedCave CS.Barotrauma.Level.Cave
---@field private spawnPositionType CS.Barotrauma.Level.PositionType
---@field private statusEffectOnApproach table<CS.Barotrauma.Item, CS.Barotrauma.StatusEffect>
---@overload fun(prefab: CS.Barotrauma.MissionPrefab, locations: CS.Barotrauma.Location[], sub: CS.Barotrauma.Submarine): CS.Barotrauma.NestMission
CS.Barotrauma.NestMission = {}

---@private
---@return boolean
function CS.Barotrauma.NestMission.AllItemsDestroyedOrRetrieved() end

---@protected
---@param transitionType CS.Barotrauma.CampaignMode.TransitionType
---@return boolean
function CS.Barotrauma.NestMission.DetermineCompleted(transitionType) end

---@protected
---@param completed boolean
function CS.Barotrauma.NestMission.EndMissionSpecific(completed) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.NestMission.ServerWriteInitial(msg, c) end

---@private
---@param level CS.Barotrauma.Level
---@param cave CS.Barotrauma.Level.Cave
function CS.Barotrauma.NestMission.SpawnNestObjects(level, cave) end

---@protected
---@param level CS.Barotrauma.Level
function CS.Barotrauma.NestMission.StartMissionSpecific(level) end

---@protected
---@param deltaTime number
function CS.Barotrauma.NestMission.UpdateMissionSpecific(deltaTime) end

---@class CS.Barotrauma.NetCharacterInfo
---@field BeardIndex integer
---@field FaceAttachmentIndex integer
---@field FacialHairColor CS.Microsoft.Xna.Framework.Color
---@field HairColor CS.Microsoft.Xna.Framework.Color
---@field HairIndex integer
---@field JobVariants CS.Barotrauma.NetJobVariant[]
---@field MoustacheIndex integer
---@field NewName string
---@field SkinColor CS.Microsoft.Xna.Framework.Color
---@field Tags CS.Barotrauma.Identifier[]
---@overload fun(NewName: string, Tags: CS.Barotrauma.Identifier[], HairIndex: integer, BeardIndex: integer, MoustacheIndex: integer, FaceAttachmentIndex: integer, SkinColor: CS.Microsoft.Xna.Framework.Color, HairColor: CS.Microsoft.Xna.Framework.Color, FacialHairColor: CS.Microsoft.Xna.Framework.Color, JobVariants: CS.Barotrauma.NetJobVariant[]): CS.Barotrauma.NetCharacterInfo
CS.Barotrauma.NetCharacterInfo = {}

---@class CS.Barotrauma.NetCircuitBoxCursorInfo
---@field CharacterID integer
---@field DragStart CS.Barotrauma.Option<CS.Microsoft.Xna.Framework.Vector2>
---@field HeldItem CS.Barotrauma.Option<CS.Barotrauma.Identifier>
---@field RecordedPositions CS.Microsoft.Xna.Framework.Vector2[]
---@overload fun(RecordedPositions: CS.Microsoft.Xna.Framework.Vector2[], DragStart: CS.Barotrauma.Option<CS.Microsoft.Xna.Framework.Vector2>, HeldItem: CS.Barotrauma.Option<CS.Barotrauma.Identifier>, CharacterID?: integer): CS.Barotrauma.NetCircuitBoxCursorInfo
CS.Barotrauma.NetCircuitBoxCursorInfo = {}

---@class CS.Barotrauma.NetDictionary<T, U>
--- The backing array of key-value pairs that gets serialized.
---@field Pairs CS.Barotrauma.NetPair<T, U>[]
---@overload fun(Pairs: CS.Barotrauma.NetPair<T, U>[]): CS.Barotrauma.NetDictionary<T, U>
CS.Barotrauma.NetDictionary = {}

---@class CS.Barotrauma.NetJobVariant
---@field Identifier CS.Barotrauma.Identifier
---@field Variant integer
---@overload fun(Identifier: CS.Barotrauma.Identifier, Variant: integer): CS.Barotrauma.NetJobVariant
CS.Barotrauma.NetJobVariant = {}

---@param jobVariant CS.Barotrauma.JobVariant
---@return CS.Barotrauma.NetJobVariant
function CS.Barotrauma.NetJobVariant.FromJobVariant(jobVariant) end

---@return CS.Barotrauma.JobVariant
function CS.Barotrauma.NetJobVariant.ToJobVariant() end

---@class CS.Barotrauma.NetLimitedString
---@field Value string
---@field Empty CS.Barotrauma.NetLimitedString
---@field MaxLength integer
---@overload fun(value: string): CS.Barotrauma.NetLimitedString
CS.Barotrauma.NetLimitedString = {}

---@return string
function CS.Barotrauma.NetLimitedString.ToString() end

---@class CS.Barotrauma.NetLobbyScreen: CS.Barotrauma.Screen
---@field GameModes CS.Barotrauma.GameModePreset[]
---@field LastUpdateID integer
---@field LevelSeed string
---@field MissionTypes fun(): CS.Barotrauma.Identifier
---@field SelectedEnemySub CS.Barotrauma.SubmarineInfo
---@field SelectedMode CS.Barotrauma.GameModePreset
---@field SelectedModeIdentifier CS.Barotrauma.Identifier
---@field SelectedModeIndex integer
---@field SelectedShuttle CS.Barotrauma.SubmarineInfo
---@field SelectedSub CS.Barotrauma.SubmarineInfo
---@field RadiationEnabled boolean
---@field private lastUpdateID integer
---@field private levelSeed string
---@field private selectedEnemySub CS.Barotrauma.SubmarineInfo
---@field private selectedModeIndex integer
---@field private selectedShuttle CS.Barotrauma.SubmarineInfo
---@field private selectedSub CS.Barotrauma.SubmarineInfo
---@field private subs CS.Barotrauma.SubmarineInfo[]
---@overload fun(): CS.Barotrauma.NetLobbyScreen
CS.Barotrauma.NetLobbyScreen = {}

---@return fun(): CS.Barotrauma.SubmarineInfo
function CS.Barotrauma.NetLobbyScreen.GetSubList() end

function CS.Barotrauma.NetLobbyScreen.RandomizeSettings() end

function CS.Barotrauma.NetLobbyScreen.Select() end

---@param botCount integer
function CS.Barotrauma.NetLobbyScreen.SetBotCount(botCount) end

---@param botSpawnMode CS.Barotrauma.Networking.BotSpawnMode
function CS.Barotrauma.NetLobbyScreen.SetBotSpawnMode(botSpawnMode) end

---@param difficulty number
function CS.Barotrauma.NetLobbyScreen.SetLevelDifficulty(difficulty) end

---@param dangerLevel integer
function CS.Barotrauma.NetLobbyScreen.SetTraitorDangerLevel(dangerLevel) end

---@param probability number
function CS.Barotrauma.NetLobbyScreen.SetTraitorProbability(probability) end

---@param enabled boolean
function CS.Barotrauma.NetLobbyScreen.ToggleCampaignMode(enabled) end

---@class CS.Barotrauma.NetPair<T, U>
---@field First T
---@field Second U
---@overload fun(First: T, Second: U): CS.Barotrauma.NetPair<T, U>
CS.Barotrauma.NetPair = {}

---@class CS.Barotrauma.NetSerializableProperties.IReadWriteBehavior
---@field ReadAction fun(inc: CS.Barotrauma.Networking.IReadMessage, attribute: CS.Barotrauma.NetworkSerialize, bitField: CS.Barotrauma.ReadOnlyBitField): any
---@field WriteAction fun(obj: any, attribute: CS.Barotrauma.NetworkSerialize, msg: CS.Barotrauma.Networking.IWriteMessage, bitField: CS.Barotrauma.WriteOnlyBitField)
CS.Barotrauma.NetSerializableProperties.IReadWriteBehavior = {}

---@alias CS.Barotrauma.NetSerializableProperties.IReadWriteBehavior.ReadDelegate fun(inc: CS.Barotrauma.Networking.IReadMessage, attribute: CS.Barotrauma.NetworkSerialize, bitField: CS.Barotrauma.ReadOnlyBitField): any

---@alias CS.Barotrauma.NetSerializableProperties.IReadWriteBehavior.WriteDelegate fun(obj: any, attribute: CS.Barotrauma.NetworkSerialize, msg: CS.Barotrauma.Networking.IWriteMessage, bitField: CS.Barotrauma.WriteOnlyBitField)

---@class CS.Barotrauma.NetSerializableProperties.ReadWriteBehavior<T>
---@field ReadAction fun(inc: CS.Barotrauma.Networking.IReadMessage, attribute: CS.Barotrauma.NetworkSerialize, bitField: CS.Barotrauma.ReadOnlyBitField): any
---@field ReadActionDirect fun(inc: CS.Barotrauma.Networking.IReadMessage, attribute: CS.Barotrauma.NetworkSerialize, bitField: CS.Barotrauma.ReadOnlyBitField): T
---@field WriteAction fun(obj: any, attribute: CS.Barotrauma.NetworkSerialize, msg: CS.Barotrauma.Networking.IWriteMessage, bitField: CS.Barotrauma.WriteOnlyBitField)
---@field WriteActionDirect fun(obj: T, attribute: CS.Barotrauma.NetworkSerialize, msg: CS.Barotrauma.Networking.IWriteMessage, bitField: CS.Barotrauma.WriteOnlyBitField)
---@overload fun(readAction: (fun(inc: CS.Barotrauma.Networking.IReadMessage, attribute: CS.Barotrauma.NetworkSerialize, bitField: CS.Barotrauma.ReadOnlyBitField): T), writeAction: (fun(obj: T, attribute: CS.Barotrauma.NetworkSerialize, msg: CS.Barotrauma.Networking.IWriteMessage, bitField: CS.Barotrauma.WriteOnlyBitField))): CS.Barotrauma.NetSerializableProperties.ReadWriteBehavior<T>
CS.Barotrauma.NetSerializableProperties.ReadWriteBehavior = {}

---@alias CS.Barotrauma.NetSerializableProperties.ReadWriteBehavior.ReadDelegate<T> fun(inc: CS.Barotrauma.Networking.IReadMessage, attribute: CS.Barotrauma.NetworkSerialize, bitField: CS.Barotrauma.ReadOnlyBitField): T

---@alias CS.Barotrauma.NetSerializableProperties.ReadWriteBehavior.WriteDelegate<T> fun(obj: T, attribute: CS.Barotrauma.NetworkSerialize, msg: CS.Barotrauma.Networking.IWriteMessage, bitField: CS.Barotrauma.WriteOnlyBitField)

--- Represents an update that changed the amount of money or salary of the wallet
---@class CS.Barotrauma.NetWalletTransaction
---@field ChangedData CS.Barotrauma.WalletChangedData
---@field CharacterID CS.Barotrauma.Option<integer>
---@field Info CS.Barotrauma.WalletInfo
---@overload fun(): CS.Barotrauma.NetWalletTransaction
CS.Barotrauma.NetWalletTransaction = {}

--- Marks fields and properties as to be serialized and deserialized by INetSerializableStruct. Also contains settings for some types like maximum and minimum values for numbers to reduce bits used.
---@class CS.Barotrauma.NetworkSerialize: CS.System.Attribute
---@field ArrayMaxSize integer
---@field IncludeColorAlpha boolean
---@field MaxValueFloat number
---@field MaxValueInt integer
---@field MinValueFloat number
---@field MinValueInt integer
---@field NumberOfBits integer
---@field OrderKey integer
---@overload fun(lineNumber?: integer): CS.Barotrauma.NetworkSerialize
CS.Barotrauma.NetworkSerialize = {}

---@class CS.Barotrauma.NonPlayerSubmarineFile: CS.Barotrauma.BaseSubFile
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.NonPlayerSubmarineFile
CS.Barotrauma.NonPlayerSubmarineFile = {}

---@enum CS.Barotrauma.NumberType
CS.Barotrauma.NumberType = {
    Int = 0,
    Float = 1,
}

--- Executes all the child actions when the round ends.
---@class CS.Barotrauma.OnRoundEndAction: CS.Barotrauma.EventAction
---@field private subActions CS.Barotrauma.EventAction.SubactionGroup
---@overload fun(parentEvent: CS.Barotrauma.ScriptedEvent, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.OnRoundEndAction
CS.Barotrauma.OnRoundEndAction = {}

---@param goToLabel string
---@return boolean
---@return string
function CS.Barotrauma.OnRoundEndAction.IsFinished(goToLabel) end

---@param shouldEndConversations? boolean
function CS.Barotrauma.OnRoundEndAction.Reset(shouldEndConversations) end

---@return string
function CS.Barotrauma.OnRoundEndAction.ToDebugString() end

---@param deltaTime number
function CS.Barotrauma.OnRoundEndAction.Update(deltaTime) end

---@class CS.Barotrauma.OneOf<T1, T2, T3>
---@field private value1 CS.Barotrauma.Option<T1>
---@field private value2 CS.Barotrauma.Option<T2>
---@field private value3 CS.Barotrauma.Option<T3>
---@overload fun(value1: CS.Barotrauma.Option<T1>, value2: CS.Barotrauma.Option<T2>, value3: CS.Barotrauma.Option<T3>): CS.Barotrauma.OneOf<T1, T2, T3>
CS.Barotrauma.OneOf = {}

---@private
---@generic T
---@param generic0 userdata
---@param obj T
---@return string
function CS.Barotrauma.OneOf.ObjectToStringWithType(generic0, obj) end

---@class CS.Barotrauma.Option
CS.Barotrauma.Option = {}

---@generic T
---@param generic0 userdata
---@param value T
---@return CS.Barotrauma.Option<T>
function CS.Barotrauma.Option.Some(generic0, value) end

---@deprecated
---@class CS.Barotrauma.Option.UnspecifiedNone
---@overload fun(): userdata
CS.Barotrauma.Option.UnspecifiedNone = {}

---@class CS.Barotrauma.Order
---@field AllOptions CS.Barotrauma.Identifier[]
---@field AppropriateJobs CS.Barotrauma.Identifier[]
---@field AppropriateSkill CS.Barotrauma.Identifier
---@field AssignmentPriority integer
---@field AutoDismiss boolean
---@field CanTypeBeSubclass boolean
---@field Category CS.Barotrauma.OrderCategory | nil
---@field Color CS.Microsoft.Xna.Framework.Color
---@field ColoredWhenControllingGiver boolean
---@field ContextualName CS.Barotrauma.LocalizedString
---@field ControllerTags CS.Barotrauma.Identifier[]
---@field DisplayGiverInTooltip boolean
---@field DrawIconWhenContained boolean
---@field FadeOutTime number
---@field Hidden boolean
---@field HiddenOptions CS.Barotrauma.Identifier[]
---@field Identifier CS.Barotrauma.Identifier
---@field IgnoreAtOutpost boolean
---@field IgnoreAtOwnOutpost boolean
---@field IsCurrentOrder boolean
---@field IsDeconstructOrder boolean
---@field IsDismissal boolean
---@field IsIgnoreOrder boolean
---@field IsReport boolean
---@field ItemComponentType CS.System.Type
---@field MustManuallyAssign boolean
---@field MustSetTarget boolean
---@field Name CS.Barotrauma.LocalizedString
---@field Options CS.Barotrauma.Identifier[]
---@field RequireItems CS.Barotrauma.Identifier[]
---@field SymbolSprite CS.Barotrauma.Sprite
---@field TargetAllCharacters boolean
---@field TargetHull CS.Barotrauma.Hull
---@field TargetItems CS.Barotrauma.Identifier[]
--- Note this property doesn't return the follow target of the Follow objective, as expected!
---@field TargetSpatialEntity CS.Barotrauma.ISpatialEntity
---@field ConnectedController CS.Barotrauma.Items.Components.Controller
---@field ManualPriority integer
---@field Objective CS.Barotrauma.AIObjective
---@field Option CS.Barotrauma.Identifier
---@field OrderGiver CS.Barotrauma.Character
---@field Prefab CS.Barotrauma.OrderPrefab
---@field TargetEntity CS.Barotrauma.Entity
---@field TargetItemComponent CS.Barotrauma.Items.Components.ItemComponent
---@field TargetPosition CS.Barotrauma.OrderTarget
---@field TargetType CS.Barotrauma.Order.OrderTargetType
---@field Type CS.Barotrauma.Order.OrderType
---@field UseController boolean
---@field WallSectionIndex integer | nil
---@field private targetSpatialEntity CS.Barotrauma.ISpatialEntity
---@overload fun(prefab: CS.Barotrauma.OrderPrefab, target: CS.Barotrauma.OrderTarget, orderGiver: CS.Barotrauma.Character): CS.Barotrauma.Order
---@overload fun(prefab: CS.Barotrauma.OrderPrefab, targetEntity: CS.Barotrauma.Entity, targetItem: CS.Barotrauma.Items.Components.ItemComponent, orderGiver: CS.Barotrauma.Character): CS.Barotrauma.Order
---@overload fun(prefab: CS.Barotrauma.OrderPrefab, option: CS.Barotrauma.Identifier, target: CS.Barotrauma.OrderTarget, orderGiver: CS.Barotrauma.Character): CS.Barotrauma.Order
---@overload fun(prefab: CS.Barotrauma.OrderPrefab, wall: CS.Barotrauma.Structure, sectionIndex: (integer | nil), orderGiver: CS.Barotrauma.Character): CS.Barotrauma.Order
---@overload fun(prefab: CS.Barotrauma.OrderPrefab, option: CS.Barotrauma.Identifier, targetEntity: CS.Barotrauma.Entity, targetItem: CS.Barotrauma.Items.Components.ItemComponent, orderGiver: CS.Barotrauma.Character): CS.Barotrauma.Order
---@overload fun(prefab: CS.Barotrauma.OrderPrefab, option: CS.Barotrauma.Identifier, wall: CS.Barotrauma.Structure, sectionIndex: (integer | nil), orderGiver: CS.Barotrauma.Character): CS.Barotrauma.Order
---@overload fun(prefab: CS.Barotrauma.OrderPrefab, option: CS.Barotrauma.Identifier, manualPriority: integer, orderType: CS.Barotrauma.Order.OrderType, aiObjective: CS.Barotrauma.AIObjective, target: CS.Barotrauma.OrderTarget, orderGiver: CS.Barotrauma.Character): CS.Barotrauma.Order
---@overload fun(prefab: CS.Barotrauma.OrderPrefab, option: CS.Barotrauma.Identifier, manualPriority: integer, orderType: CS.Barotrauma.Order.OrderType, aiObjective: CS.Barotrauma.AIObjective, targetEntity: CS.Barotrauma.Entity, targetItem: CS.Barotrauma.Items.Components.ItemComponent, orderGiver: CS.Barotrauma.Character): CS.Barotrauma.Order
---@overload fun(prefab: CS.Barotrauma.OrderPrefab, option: CS.Barotrauma.Identifier, manualPriority: integer, orderType: CS.Barotrauma.Order.OrderType, aiObjective: CS.Barotrauma.AIObjective, wall: CS.Barotrauma.Structure, sectionIndex: (integer | nil), orderGiver: CS.Barotrauma.Character): CS.Barotrauma.Order
---@overload fun(other: CS.Barotrauma.Order, prefab: CS.Barotrauma.OrderPrefab, option: CS.Barotrauma.Identifier, manualPriority: (integer | nil), type: (CS.Barotrauma.Order.OrderType | nil), objective: CS.Barotrauma.AIObjective, targetEntity: CS.Barotrauma.Entity, targetItemComponent: CS.Barotrauma.Items.Components.ItemComponent, connectedController: CS.Barotrauma.Items.Components.Controller, orderGiver: CS.Barotrauma.Character, targetPosition: CS.Barotrauma.OrderTarget, targetType: (CS.Barotrauma.Order.OrderTargetType | nil), wallSectionIndex: (integer | nil), useController: (boolean | nil)): CS.Barotrauma.Order
CS.Barotrauma.Order = {}

---@return CS.Barotrauma.Order
function CS.Barotrauma.Order.Clone() end

---@param targetCharacterName string
---@param targetRoomName string
---@param givingOrderToSelf boolean
---@param orderOption CS.Barotrauma.Identifier
---@param isNewOrder? boolean
---@return string
function CS.Barotrauma.Order.GetChatMessage(targetCharacterName, targetRoomName, givingOrderToSelf, orderOption, isNewOrder) end

--- Used to create the order option for the Dismiss order to know which order it targets
---@param order CS.Barotrauma.Order
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.Order.GetDismissOrderOption(order) end

---@return CS.Barotrauma.Order
function CS.Barotrauma.Order.GetDismissal() end

---@param mustBelongToPlayerSub boolean
---@param interactableFor CS.Barotrauma.Character
---@return CS.Barotrauma.Item[]
---@overload fun(submarine: CS.Barotrauma.Submarine, mustBelongToPlayerSub: boolean, requiredTeam: (CS.Barotrauma.CharacterTeamType | nil), interactableFor: CS.Barotrauma.Character): CS.Barotrauma.Item[]
function CS.Barotrauma.Order.GetMatchingItems(mustBelongToPlayerSub, interactableFor) end

---@param id string
---@return CS.Barotrauma.LocalizedString
---@overload fun(id: CS.Barotrauma.Identifier): CS.Barotrauma.LocalizedString
---@overload fun(index: integer): CS.Barotrauma.LocalizedString
function CS.Barotrauma.Order.GetOptionName(id) end

--- Get the target item component based on the target item type
---@param item CS.Barotrauma.Item
---@return CS.Barotrauma.Items.Components.ItemComponent
function CS.Barotrauma.Order.GetTargetItemComponent(item) end

---@param option CS.Barotrauma.Identifier
---@return CS.Barotrauma.Identifier[]
function CS.Barotrauma.Order.GetTargetItems(option) end

---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Order.HasAppropriateJob(character) end

---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Order.HasPreferredJob(character) end

--- Is the option valid for this order in the current situation (e.g. are we in a level with a start and end to give the "navigateback" or "navigatetodestination" option for the steering order).
---@param option CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.Order.IsOptionValid(option) end

---@param dismissOrderOption CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.Order.MatchesDismissedOrder(dismissOrderOption) end

---@param order CS.Barotrauma.Order
---@return boolean
---@overload fun(orderIdentifier: CS.Barotrauma.Identifier, orderOption: CS.Barotrauma.Identifier): boolean
function CS.Barotrauma.Order.MatchesOrder(order) end

---@return string
function CS.Barotrauma.Order.ToString() end

---@param item CS.Barotrauma.Item
---@return boolean
---@return CS.Barotrauma.Items.Components.ItemComponent
function CS.Barotrauma.Order.TryGetTargetItemComponent(item) end

---@param item CS.Barotrauma.Item
---@param component CS.Barotrauma.Items.Components.ItemComponent
---@return CS.Barotrauma.Order
function CS.Barotrauma.Order.WithItemComponent(item, component) end

---@param newPriority integer
---@return CS.Barotrauma.Order
function CS.Barotrauma.Order.WithManualPriority(newPriority) end

---@param objective CS.Barotrauma.AIObjective
---@return CS.Barotrauma.Order
function CS.Barotrauma.Order.WithObjective(objective) end

---@param option CS.Barotrauma.Identifier
---@return CS.Barotrauma.Order
function CS.Barotrauma.Order.WithOption(option) end

---@param orderGiver CS.Barotrauma.Character
---@return CS.Barotrauma.Order
function CS.Barotrauma.Order.WithOrderGiver(orderGiver) end

---@param entity CS.Barotrauma.Entity
---@return CS.Barotrauma.Order
function CS.Barotrauma.Order.WithTargetEntity(entity) end

---@param targetPosition CS.Barotrauma.OrderTarget
---@return CS.Barotrauma.Order
function CS.Barotrauma.Order.WithTargetPosition(targetPosition) end

---@param spatialEntity CS.Barotrauma.ISpatialEntity
---@return CS.Barotrauma.Order
function CS.Barotrauma.Order.WithTargetSpatialEntity(spatialEntity) end

---@param type CS.Barotrauma.Order.OrderType
---@return CS.Barotrauma.Order
function CS.Barotrauma.Order.WithType(type) end

---@param wall CS.Barotrauma.Structure
---@param sectionIndex integer | nil
---@return CS.Barotrauma.Order
function CS.Barotrauma.Order.WithWallSection(wall, sectionIndex) end

---@enum CS.Barotrauma.Order.OrderTargetType
CS.Barotrauma.Order.OrderTargetType = {
    Entity = 0,
    Position = 1,
    WallSection = 2,
}

---@enum CS.Barotrauma.Order.OrderType
CS.Barotrauma.Order.OrderType = {
    Current = 0,
    Previous = 1,
}

---@enum CS.Barotrauma.OrderCategory
CS.Barotrauma.OrderCategory = {
    Emergency = 0,
    Movement = 1,
    Power = 2,
    Maintenance = 3,
    Operate = 4,
}

---@class CS.Barotrauma.OrderCategoryIcon: CS.Barotrauma.Prefab
---@field Category CS.Barotrauma.OrderCategory
---@field Color CS.Microsoft.Xna.Framework.Color
---@field Sprite CS.Barotrauma.Sprite
---@field OrderCategoryIcons fun(): CS.Barotrauma.OrderCategoryIcon
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.OrdersFile): CS.Barotrauma.OrderCategoryIcon
CS.Barotrauma.OrderCategoryIcon = {}

function CS.Barotrauma.OrderCategoryIcon.Dispose() end

---@class CS.Barotrauma.OrderPrefab: CS.Barotrauma.PrefabWithUintIdentifier
--- Affects how high on the order list the order will be placed (i.e. the manual priority order when it's given) when it's first given. Manually rearranging orders will override this priority.
---@field AssignmentPriority integer
---@field Color CS.Microsoft.Xna.Framework.Color
---@field ColoredWhenControllingGiver boolean
---@field Dismissal CS.Barotrauma.OrderPrefab
---@field DisplayGiverInTooltip boolean
--- Should the order icon be drawn when the order target is inside a container
---@field DrawIconWhenContained boolean
---@field HasOptionSpecificTargetItems boolean
---@field HasOptions boolean
---@field IsDeconstructOrder boolean
---@field IsDismissal boolean
---@field IsIgnoreOrder boolean
---@field IsReport boolean
---@field IsVisibleAsReportButton boolean
---@field TargetType CS.Barotrauma.OrderPrefab.OrderTargetType
---@field WallSectionIndex integer | nil
---@field AllOptions CS.Barotrauma.Identifier[]
--- If defined, the order can only be quick-assigned to characters with these jobs. Or if it's a report, the icon will only be displayed to characters with these jobs.
---@field AppropriateJobs CS.Barotrauma.Identifier[]
---@field AppropriateSkill CS.Barotrauma.Identifier
--- If enabled and this is an Operate order, it will remove Operate orders of the same item from other characters. If this is a Movement order, removes other Movement orders from the character who receives the order.
---@field AutoDismiss boolean
--- Can the order be turned into a non-entity-targeting one if it was originally created with a target entity. Note: if MustSetTarget is true, CanBeGeneralized will always be false.
---@field CanBeGeneralized boolean
---@field CanTypeBeSubclass boolean
---@field Category CS.Barotrauma.OrderCategory | nil
---@field CategoryIdentifier CS.Barotrauma.Identifier
--- Name that can be used with the contextual version of the order
---@field ContextualName CS.Barotrauma.LocalizedString
---@field ControllerTags CS.Barotrauma.Identifier[]
---@field FadeOutTime number
---@field Hidden boolean
---@field HiddenOptions CS.Barotrauma.Identifier[]
--- Should the order be ignored in outposts? Does not apply to outpost NPCs, they can always do objectives in outposts.
---@field IgnoreAtOutpost boolean
--- Should the order be ignored in outposts belonging to the character's own team (e.g. should the player crew be allowed to do the objective in a player outpost)
---@field IgnoreAtOwnOutpost boolean
---@field ItemComponentType CS.System.Type
---@field MustManuallyAssign boolean
---@field MustSetTarget boolean
---@field Name CS.Barotrauma.LocalizedString
---@field OptionNames fun(): CS.System.Collections.Generic.KeyValuePair<CS.Barotrauma.Identifier, CS.Barotrauma.LocalizedString>
---@field OptionSprites table<CS.Barotrauma.Identifier, CS.Barotrauma.Sprite>
---@field private OptionTargetItems table<CS.Barotrauma.Identifier, CS.Barotrauma.Identifier[]>
---@field Options CS.Barotrauma.Identifier[]
--- If defined, the order will be quick-assigned to characters with these jobs before characters with other jobs.
---@field PreferredJobs CS.Barotrauma.Identifier[]
---@field RequireItems CS.Barotrauma.Identifier[]
---@field SymbolSprite CS.Barotrauma.Sprite
---@field TargetAllCharacters boolean
---@field TargetItems CS.Barotrauma.Identifier[]
---@field TraitorModeOnly boolean
---@field UseController boolean
---@field private color CS.Microsoft.Xna.Framework.Color | nil
---@field DismissalIdentifier CS.Barotrauma.Identifier
---@field Prefabs fun(): CS.Barotrauma.OrderPrefab
---@overload fun(orderElement: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.OrdersFile): CS.Barotrauma.OrderPrefab
CS.Barotrauma.OrderPrefab = {}

---@param targetType CS.Barotrauma.OrderPrefab.OrderTargetType
---@param orderGiver CS.Barotrauma.Character
---@return CS.Barotrauma.Order
function CS.Barotrauma.OrderPrefab.CreateInstance(targetType, orderGiver) end

function CS.Barotrauma.OrderPrefab.Dispose() end

---@param targetCharacterName string
---@param targetRoomName string
---@param targetEntity CS.Barotrauma.Entity
---@param givingOrderToSelf boolean
---@param orderOption CS.Barotrauma.Identifier
---@param isNewOrder? boolean
---@return string
function CS.Barotrauma.OrderPrefab.GetChatMessage(targetCharacterName, targetRoomName, targetEntity, givingOrderToSelf, orderOption, isNewOrder) end

--- Used to create the order option for the Dismiss order to know which order it targets
---@param order CS.Barotrauma.Order
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.OrderPrefab.GetDismissOrderOption(order) end

---@param mustBelongToPlayerSub boolean
---@param interactableFor CS.Barotrauma.Character
---@param orderOption CS.Barotrauma.Identifier
---@return CS.Barotrauma.Item[]
---@overload fun(submarine: CS.Barotrauma.Submarine, mustBelongToPlayerSubOrOutpost: boolean, requiredTeam: (CS.Barotrauma.CharacterTeamType | nil), interactableFor: CS.Barotrauma.Character, orderOption: CS.Barotrauma.Identifier): CS.Barotrauma.Item[]
function CS.Barotrauma.OrderPrefab.GetMatchingItems(mustBelongToPlayerSub, interactableFor, orderOption) end

---@param id string
---@return CS.Barotrauma.LocalizedString
---@overload fun(id: CS.Barotrauma.Identifier): CS.Barotrauma.LocalizedString
---@overload fun(index: integer): CS.Barotrauma.LocalizedString
function CS.Barotrauma.OrderPrefab.GetOptionName(id) end

--- Get the target item component based on the target item type
---@param item CS.Barotrauma.Item
---@return CS.Barotrauma.Items.Components.ItemComponent
function CS.Barotrauma.OrderPrefab.GetTargetItemComponent(item) end

---@param option CS.Barotrauma.Identifier
---@return CS.Barotrauma.Identifier[]
function CS.Barotrauma.OrderPrefab.GetTargetItems(option) end

---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.OrderPrefab.HasAppropriateJob(character) end

---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.OrderPrefab.HasPreferredJob(character) end

---@private
---@param character CS.Barotrauma.Character
---@param jobs fun(): CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.OrderPrefab.HasSpecifiedJob(character, jobs) end

---@param item CS.Barotrauma.Item
---@param option CS.Barotrauma.Identifier
---@return boolean
---@overload fun(targetItems: CS.Barotrauma.Identifier[], item: CS.Barotrauma.Item): boolean
function CS.Barotrauma.OrderPrefab.TargetItemsMatchItem(item, option) end

---@param item CS.Barotrauma.Item
---@return boolean
---@return CS.Barotrauma.Items.Components.ItemComponent
function CS.Barotrauma.OrderPrefab.TryGetTargetItemComponent(item) end

---@enum CS.Barotrauma.OrderPrefab.OrderTargetType
CS.Barotrauma.OrderPrefab.OrderTargetType = {
    Entity = 0,
    Position = 1,
    WallSection = 2,
}

---@class CS.Barotrauma.OrderTarget
---@field Hull CS.Barotrauma.Hull
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field SimPosition CS.Microsoft.Xna.Framework.Vector2
---@field Submarine CS.Barotrauma.Submarine
---@field WorldPosition CS.Microsoft.Xna.Framework.Vector2
---@overload fun(position: CS.Microsoft.Xna.Framework.Vector2, hull: CS.Barotrauma.Hull, creatingFromExistingData?: boolean): CS.Barotrauma.OrderTarget
CS.Barotrauma.OrderTarget = {}

---@class CS.Barotrauma.OrdersFile: CS.Barotrauma.ContentFile
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.OrdersFile
CS.Barotrauma.OrdersFile = {}

function CS.Barotrauma.OrdersFile.LoadFile() end

---@param parentElement CS.Barotrauma.ContentXElement
---@param overriding boolean
function CS.Barotrauma.OrdersFile.LoadFromXElement(parentElement, overriding) end

function CS.Barotrauma.OrdersFile.Sort() end

function CS.Barotrauma.OrdersFile.UnloadFile() end

---@class CS.Barotrauma.OtherFile: CS.Barotrauma.HashlessFile
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.OtherFile
CS.Barotrauma.OtherFile = {}

function CS.Barotrauma.OtherFile.LoadFile() end

function CS.Barotrauma.OtherFile.Sort() end

function CS.Barotrauma.OtherFile.UnloadFile() end

---@class CS.Barotrauma.OutpostConfigFile: CS.Barotrauma.GenericPrefabFile<CS.Barotrauma.OutpostGenerationParams>
---@field protected Prefabs fun(): CS.Barotrauma.OutpostGenerationParams
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.OutpostConfigFile
CS.Barotrauma.OutpostConfigFile = {}

---@protected
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.OutpostGenerationParams
function CS.Barotrauma.OutpostConfigFile.CreatePrefab(element) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.OutpostConfigFile.MatchesPlural(identifier) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.OutpostConfigFile.MatchesSingular(identifier) end

--- A candidate for outpost faction assignment.
---@class CS.Barotrauma.OutpostFactionCandidate
--- If true, bypasses weighted selection and uses this result directly. Intended only for total conversion mods and such, doesn't mix well with other overrides (if more than one plugin has this set the choice will be arbitrary).
---@field OverrideCompletely boolean
--- The primary faction. Use null to explicitly assign no faction.
---@field PrimaryFaction CS.Barotrauma.Faction
--- The secondary faction. Use null to explicitly assign no faction.
---@field SecondaryFaction CS.Barotrauma.Faction
--- Relative weight for selection. The base game's default random selection has weight 1. A single plugin contribution with a weight of 1 will give each a 1/2 chance (1 / (1 + 1)).
---@field Weight number
---@overload fun(PrimaryFaction: CS.Barotrauma.Faction, SecondaryFaction: CS.Barotrauma.Faction, Weight?: number, OverrideCompletely?: boolean): CS.Barotrauma.OutpostFactionCandidate
CS.Barotrauma.OutpostFactionCandidate = {}

---@class CS.Barotrauma.OutpostFile: CS.Barotrauma.BaseSubFile
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.OutpostFile
CS.Barotrauma.OutpostFile = {}

---@class CS.Barotrauma.OutpostGenerationParams: CS.Barotrauma.PrefabWithUintIdentifier
---@field AllowStealing boolean
---@field AllowedGameModeIdentifiers fun(): CS.Barotrauma.Identifier
--- Identifiers of the location types this outpost can appear in. If empty, can appear in all types of locations.
---@field AllowedLocationTypes fun(): CS.Barotrauma.Identifier
---@field AlwaysDestructible boolean
---@field AlwaysGenerateHallways boolean
---@field AlwaysRewireable boolean
---@field AlwaysShowStructuresOnSonar boolean
---@field AppendToReachTotalModuleCount boolean
---@field DrawBehindSubs boolean
---@field EnableAITargetForAllStructures boolean
---@field EntranceTag CS.Barotrauma.Identifier
---@field ForceToEndLocationIndex integer
---@field GenerateFullOutpostInsteadOfEntrance boolean
---@field LevelType CS.Barotrauma.LevelData.LevelType | nil
---@field LockUnusedDoors boolean
---@field MaxWaterPercentage number
---@field MinHallwayLength number
---@field MinWaterPercentage number
---@field ModuleCounts fun(): CS.Barotrauma.OutpostGenerationParams.ModuleCount
---@field Name string
---@field OutpostFilePath CS.Barotrauma.ContentPath
---@field OutpostTag CS.Barotrauma.Identifier
---@field PreferredDifficulty integer
---@field RemoveUnusedGaps boolean
---@field ReplaceInRadiation string
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field SpawnCrewInsideOutpost boolean
---@field SpawnNPCs boolean
---@field private StoreIdentifiers fun(): CS.Barotrauma.Identifier
---@field TotalModuleCount integer
--- Events that always automatically trigger in these types of outposts.
---@field TriggerEvents fun(): CS.Barotrauma.Identifier
---@field private allowedGameModeIdentifiers fun(): CS.Barotrauma.Identifier
---@field private allowedLocationTypes fun(): CS.Barotrauma.Identifier
---@field private humanPrefabCollections (fun(): CS.Barotrauma.HumanPrefab)[]
---@field private moduleCounts CS.Barotrauma.OutpostGenerationParams.ModuleCount[]
---@field OutpostParams fun(): CS.Barotrauma.OutpostGenerationParams
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.ContentFile): CS.Barotrauma.OutpostGenerationParams
CS.Barotrauma.OutpostGenerationParams = {}

---@param interactionType CS.Barotrauma.CampaignMode.InteractionType
---@return boolean
function CS.Barotrauma.OutpostGenerationParams.CanHaveCampaignInteraction(interactionType) end

function CS.Barotrauma.OutpostGenerationParams.Dispose() end

---@param faction CS.Barotrauma.FactionPrefab
---@param secondaryFaction CS.Barotrauma.FactionPrefab
---@param sub CS.Barotrauma.Submarine
---@param randSync CS.Barotrauma.Rand.RandSync
---@return fun(): CS.Barotrauma.HumanPrefab
function CS.Barotrauma.OutpostGenerationParams.GetHumanPrefabs(faction, secondaryFaction, sub, randSync) end

---@param moduleFlag CS.Barotrauma.Identifier
---@return integer
function CS.Barotrauma.OutpostGenerationParams.GetModuleCount(moduleFlag) end

---@return fun(): CS.Barotrauma.Identifier
function CS.Barotrauma.OutpostGenerationParams.GetStoreIdentifiers() end

---@param allowedLocationTypes fun(): CS.Barotrauma.Identifier
function CS.Barotrauma.OutpostGenerationParams.SetAllowedLocationTypes(allowedLocationTypes) end

---@param moduleFlag CS.Barotrauma.Identifier
---@param count integer
---@param probability number | nil
---@param minDifficulty number | nil
---@param maxDifficulty number | nil
function CS.Barotrauma.OutpostGenerationParams.SetModuleCount(moduleFlag, count, probability, minDifficulty, maxDifficulty) end

---@return string
function CS.Barotrauma.OutpostGenerationParams.ToString() end

---@class CS.Barotrauma.OutpostGenerationParams.ModuleCount
---@field Count integer
---@field MaxDifficulty number
---@field MinDifficulty number
---@field Name string
---@field Order integer
---@field OutpostSideToAttachTo CS.Barotrauma.OutpostModuleInfo.GapPosition
---@field Probability number
---@field RequireDownwardsVisibility boolean
---@field RequiredFaction CS.Barotrauma.Identifier
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field Identifier CS.Barotrauma.Identifier
---@operator len: integer
---@overload fun(element: CS.Barotrauma.ContentXElement): CS.Barotrauma.OutpostGenerationParams.ModuleCount
---@overload fun(id: CS.Barotrauma.Identifier, count: integer): CS.Barotrauma.OutpostGenerationParams.ModuleCount
CS.Barotrauma.OutpostGenerationParams.ModuleCount = {}

---@return string
function CS.Barotrauma.OutpostGenerationParams.ModuleCount.ToString() end

---@class CS.Barotrauma.OutpostGenerationParams.NpcCollection
---@field Count integer
---@field private entries CS.Barotrauma.OutpostGenerationParams.NpcCollection.Entry[]
---@field [integer] CS.Barotrauma.HumanPrefab
---@operator len: integer
---@overload fun(): fun(): CS.Barotrauma.HumanPrefab
CS.Barotrauma.OutpostGenerationParams.NpcCollection = {}

---@param humanPrefab CS.Barotrauma.HumanPrefab
---@param factionIdentifier CS.Barotrauma.Identifier
---@param factionType CS.Barotrauma.OutpostGenerationParams.NpcCollection.FactionType
---@param spawnPriority integer
---@param contentPackage CS.Barotrauma.ContentPackage
---@overload fun(setIdentifier: CS.Barotrauma.Identifier, npcIdentifier: CS.Barotrauma.Identifier, factionIdentifier: CS.Barotrauma.Identifier, factionType: CS.Barotrauma.OutpostGenerationParams.NpcCollection.FactionType, spawnPriority: integer, contentPackage: CS.Barotrauma.ContentPackage)
function CS.Barotrauma.OutpostGenerationParams.NpcCollection.Add(humanPrefab, factionIdentifier, factionType, spawnPriority, contentPackage) end

---@param faction CS.Barotrauma.FactionPrefab
---@param secondaryFaction CS.Barotrauma.FactionPrefab
---@return fun(): CS.Barotrauma.HumanPrefab
function CS.Barotrauma.OutpostGenerationParams.NpcCollection.GetByFaction(faction, secondaryFaction) end

---@return CS.System.Collections.Generic.IEnumerator<CS.Barotrauma.HumanPrefab>
---@overload fun(): CS.System.Collections.IEnumerator
function CS.Barotrauma.OutpostGenerationParams.NpcCollection.GetEnumerator() end

---@class CS.Barotrauma.OutpostGenerationParams.NpcCollection.Entry
---@field HumanPrefab CS.Barotrauma.HumanPrefab
---@field ContentPackage CS.Barotrauma.ContentPackage
---@field FactionIdentifier CS.Barotrauma.Identifier
---@field FactionType CS.Barotrauma.OutpostGenerationParams.NpcCollection.FactionType
---@field NpcIdentifier CS.Barotrauma.Identifier
---@field SetIdentifier CS.Barotrauma.Identifier
---@field SpawnPriority integer
---@field private humanPrefab CS.Barotrauma.HumanPrefab
---@overload fun(humanPrefab: CS.Barotrauma.HumanPrefab, factionIdentifier: CS.Barotrauma.Identifier, factionType: CS.Barotrauma.OutpostGenerationParams.NpcCollection.FactionType, spawnPriority: integer, contentPackage: CS.Barotrauma.ContentPackage): CS.Barotrauma.OutpostGenerationParams.NpcCollection.Entry
---@overload fun(setIdentifier: CS.Barotrauma.Identifier, npcIdentifier: CS.Barotrauma.Identifier, factionIdentifier: CS.Barotrauma.Identifier, factionType: CS.Barotrauma.OutpostGenerationParams.NpcCollection.FactionType, spawnPriority: integer, contentPackage: CS.Barotrauma.ContentPackage): CS.Barotrauma.OutpostGenerationParams.NpcCollection.Entry
CS.Barotrauma.OutpostGenerationParams.NpcCollection.Entry = {}

---@enum CS.Barotrauma.OutpostGenerationParams.NpcCollection.FactionType
CS.Barotrauma.OutpostGenerationParams.NpcCollection.FactionType = {
    Either = 0,
    Primary = 1,
    Secondary = 2,
}

---@class CS.Barotrauma.OutpostGenerator
---@field private GapPositions CS.Barotrauma.OutpostModuleInfo.GapPosition[]
--- How many times the generator retries generating an outpost with a different seed if it fails to generate a valid outpost with no overlaps.
---@field private MaxOutpostGenerationRetries integer
---@field OverlapToleranceBetweenAdjacentModules number
---@field private usedForceOutpostModule CS.Barotrauma.SubmarineInfo
CS.Barotrauma.OutpostGenerator = {}

---@param placedModules fun(): CS.Barotrauma.PlacedModule
function CS.Barotrauma.OutpostGenerator.AlignLadders(placedModules) end

---@private
---@param modules fun(): CS.Barotrauma.PlacedModule
---@return boolean
---@overload fun(moduleWithHallway: CS.Barotrauma.PlacedModule, modules: (fun(): CS.Barotrauma.PlacedModule), modulesAlreadyInPlace?: boolean): boolean
function CS.Barotrauma.OutpostGenerator.AnyModuleOverlapsWithModuleConnections(modules) end

---@private
---@param currentModule CS.Barotrauma.PlacedModule
---@param gapPosition CS.Barotrauma.OutpostModuleInfo.GapPosition
---@param availableModules CS.Barotrauma.SubmarineInfo[]
---@param pendingModules CS.Barotrauma.OutpostGenerationParams.ModuleCount[]
---@param selectedModules CS.Barotrauma.PlacedModule[]
---@param locationType CS.Barotrauma.LocationType
---@param allowDifferentLocationType boolean
---@param allowIgnoringAllowAttachTo? boolean
---@return CS.Barotrauma.PlacedModule
function CS.Barotrauma.OutpostGenerator.AppendModule(currentModule, gapPosition, availableModules, pendingModules, selectedModules, locationType, allowDifferentLocationType, allowIgnoringAllowAttachTo) end

---@private
---@param currentModule CS.Barotrauma.PlacedModule
---@param availableModules CS.Barotrauma.SubmarineInfo[]
---@param pendingModules CS.Barotrauma.OutpostGenerationParams.ModuleCount[]
---@param selectedModules CS.Barotrauma.PlacedModule[]
---@param locationType CS.Barotrauma.LocationType
---@param tryReplacingCurrentModule? boolean
---@param allowExtendBelowInitialModule? boolean
---@param allowDifferentLocationType? boolean
---@return boolean
function CS.Barotrauma.OutpostGenerator.AppendToModule(currentModule, availableModules, pendingModules, selectedModules, locationType, tryReplacingCurrentModule, allowExtendBelowInitialModule, allowDifferentLocationType) end

---@param outpostCharacters fun(): CS.Barotrauma.Character
function CS.Barotrauma.OutpostGenerator.AssignCommander(outpostCharacters) end

---@private
---@param selectedModules fun(): CS.Barotrauma.PlacedModule
---@param maxMoveAmount number
function CS.Barotrauma.OutpostGenerator.AttemptToFixTurretPlacement(selectedModules, maxMoveAmount) end

---@private
---@param from CS.Barotrauma.OutpostModuleInfo
---@param to CS.Barotrauma.OutpostModuleInfo
---@return boolean
function CS.Barotrauma.OutpostGenerator.CanAttachTo(from, to) end

---@private
---@param generationParams CS.Barotrauma.OutpostGenerationParams
---@return CS.Barotrauma.SubmarineInfo
function CS.Barotrauma.OutpostGenerator.ChooseOutpost(generationParams) end

---@private
---@param sub CS.Barotrauma.Submarine
---@param location CS.Barotrauma.Location
function CS.Barotrauma.OutpostGenerator.EnableFactionSpecificEntities(sub, location) end

---@param modules1 fun(): CS.Barotrauma.PlacedModule
---@param modules2 fun(): CS.Barotrauma.PlacedModule
---@param checkOverlapWithAttachedModule? boolean
---@param modulesAlreadyInPlace? boolean
---@return boolean
---@return CS.Barotrauma.PlacedModule
---@return CS.Barotrauma.PlacedModule
function CS.Barotrauma.OutpostGenerator.FindOverlap(modules1, modules2, checkOverlapWithAttachedModule, modulesAlreadyInPlace) end

---@private
---@param movableModules fun(): CS.Barotrauma.PlacedModule
---@param module1 CS.Barotrauma.PlacedModule
---@param module2 CS.Barotrauma.PlacedModule
---@param allmodules fun(): CS.Barotrauma.PlacedModule
---@param minMoveAmount number
---@param maxMoveAmount integer
---@return boolean
---@return table<CS.Barotrauma.PlacedModule, CS.Microsoft.Xna.Framework.Vector2>
function CS.Barotrauma.OutpostGenerator.FindOverlapSolution(movableModules, module1, module2, allmodules, minMoveAmount, maxMoveAmount) end

---@param generationParams CS.Barotrauma.OutpostGenerationParams
---@param locationType CS.Barotrauma.LocationType
---@param onlyEntrance? boolean
---@param allowInvalidOutpost? boolean
---@return CS.Barotrauma.Submarine
---@overload fun(generationParams: CS.Barotrauma.OutpostGenerationParams, location: CS.Barotrauma.Location, onlyEntrance?: boolean, allowInvalidOutpost?: boolean): CS.Barotrauma.Submarine
---@overload fun(generationParams: CS.Barotrauma.OutpostGenerationParams, locationType: CS.Barotrauma.LocationType, location: CS.Barotrauma.Location, onlyEntrance?: boolean, allowInvalidOutpost?: boolean): CS.Barotrauma.Submarine
function CS.Barotrauma.OutpostGenerator.Generate(generationParams, locationType, onlyEntrance, allowInvalidOutpost) end

---@private
---@param generationParams CS.Barotrauma.OutpostGenerationParams
---@param outpostModuleFiles CS.Barotrauma.OutpostModuleFile[]
---@param sub CS.Barotrauma.Submarine
---@param locationType CS.Barotrauma.LocationType
---@param location CS.Barotrauma.Location
---@param onlyEntrance? boolean
---@param allowInvalidOutpost? boolean
---@return CS.Barotrauma.Submarine
function CS.Barotrauma.OutpostGenerator.GenerateFromModules(generationParams, outpostModuleFiles, sub, locationType, location, onlyEntrance, allowInvalidOutpost) end

---@param sub CS.Barotrauma.Submarine
---@param locationType CS.Barotrauma.LocationType
---@param placedModule CS.Barotrauma.PlacedModule
---@param generationParams CS.Barotrauma.OutpostGenerationParams
---@return CS.Barotrauma.MapEntity[]
function CS.Barotrauma.OutpostGenerator.GenerateHallway(sub, locationType, placedModule, generationParams) end

---@private
---@param sub CS.Barotrauma.Submarine
---@param locationType CS.Barotrauma.LocationType
---@param placedModules fun(): CS.Barotrauma.PlacedModule
---@param availableModules fun(): CS.Barotrauma.SubmarineInfo
---@return CS.Barotrauma.MapEntity[]
function CS.Barotrauma.OutpostGenerator.GenerateHallways(sub, locationType, placedModules, availableModules) end

--- Returns all existing. Used instead of WayPointList because it excludes disabled waypoints, which we need during outpost generation because previously-disabled waypoints may need to be re-enabled as modules are moved and hallways generated or removed.
---@private
---@return fun(): CS.Barotrauma.WayPoint
function CS.Barotrauma.OutpostGenerator.GetAllWaypoints() end

---@private
---@return CS.Barotrauma.OutpostModuleFile[]
function CS.Barotrauma.OutpostGenerator.GetAvailableModuleFiles() end

---@private
---@param generationParams CS.Barotrauma.OutpostGenerationParams
---@param moduleFiles CS.Barotrauma.OutpostModuleFile[]
---@return CS.Barotrauma.SubmarineInfo[]
function CS.Barotrauma.OutpostGenerator.GetAvailableModules(generationParams, moduleFiles) end

--- Returns all the parts of the outpost (the outpost itself, the docking port extension, any droned/elevators etc)
---@param outpost CS.Barotrauma.Submarine
---@return fun(): CS.Barotrauma.Submarine
function CS.Barotrauma.OutpostGenerator.GetConnectedOutpostParts(outpost) end

---@private
---@param sub CS.Barotrauma.Submarine
---@param connectedParts fun(): CS.Barotrauma.Submarine
function CS.Barotrauma.OutpostGenerator.GetConnectedOutpostPartsRecursive(sub, connectedParts) end

---@param entities fun(): CS.Barotrauma.MapEntity
---@param gapPosition CS.Barotrauma.OutpostModuleInfo.GapPosition
---@return CS.Barotrauma.Gap
function CS.Barotrauma.OutpostGenerator.GetGap(entities, gapPosition) end

---@param thisGapPosition CS.Barotrauma.OutpostModuleInfo.GapPosition
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.OutpostGenerator.GetGapDirection(thisGapPosition) end

---@param gap CS.Barotrauma.Gap
---@return CS.Barotrauma.OutpostModuleInfo.GapPosition
function CS.Barotrauma.OutpostGenerator.GetGapPosition(gap) end

---@param thisGapPosition CS.Barotrauma.OutpostModuleInfo.GapPosition
---@return CS.Barotrauma.OutpostModuleInfo.GapPosition
function CS.Barotrauma.OutpostGenerator.GetOpposingGapPosition(thisGapPosition) end

---@param includeTutorialOutposts? boolean
---@return CS.Barotrauma.OutpostFile[]
function CS.Barotrauma.OutpostGenerator.GetOutpostFiles(includeTutorialOutposts) end

---@param includeTutorialOutposts? boolean
---@return CS.Barotrauma.SubmarineInfo[]
function CS.Barotrauma.OutpostGenerator.GetOutpostInfos(includeTutorialOutposts) end

---@private
---@param modules fun(): CS.Barotrauma.SubmarineInfo
---@param moduleFlag CS.Barotrauma.Identifier
---@param locationType CS.Barotrauma.LocationType
---@return CS.Barotrauma.SubmarineInfo
---@overload fun(prevModule: CS.Barotrauma.OutpostModuleInfo, modules: (fun(): CS.Barotrauma.SubmarineInfo), moduleFlag: CS.Barotrauma.Identifier, gapPosition: CS.Barotrauma.OutpostModuleInfo.GapPosition, locationType: CS.Barotrauma.LocationType, allowDifferentLocationType: boolean, allowIgnoringAllowAttachTo: boolean): CS.Barotrauma.SubmarineInfo
function CS.Barotrauma.OutpostGenerator.GetRandomModule(modules, moduleFlag, locationType) end

---@param startModule CS.Barotrauma.PlacedModule
---@param allModules fun(): CS.Barotrauma.PlacedModule
---@param subsequentModules CS.Barotrauma.PlacedModule[]
---@return nil
---@return CS.Barotrauma.PlacedModule[]
function CS.Barotrauma.OutpostGenerator.GetSubsequentModules(startModule, allModules, subsequentModules) end

---@param entities fun(): CS.Barotrauma.MapEntity
---@param removeExistingLinks? boolean
function CS.Barotrauma.OutpostGenerator.LinkOxygenGenerators(entities, removeExistingLinks) end

---@param sub CS.Barotrauma.Submarine
---@param selectedModule CS.Barotrauma.PlacedModule
---@param moduleIndex integer
---@param generationParams CS.Barotrauma.OutpostGenerationParams
---@param idOffset integer
---@param useGapWithRect CS.Microsoft.Xna.Framework.Rectangle | nil
---@param forcePreviousGap CS.Barotrauma.Gap
---@return nil
---@return integer
function CS.Barotrauma.OutpostGenerator.LoadModule(sub, selectedModule, moduleIndex, generationParams, idOffset, useGapWithRect, forcePreviousGap) end

---@param placedModules fun(): CS.Barotrauma.PlacedModule
---@param removeUnusedGaps boolean
function CS.Barotrauma.OutpostGenerator.LockUnusedDoors(placedModules, removeUnusedGaps) end

--- Check if the lowest point of the module is below the lowest point of the initial (docking) module. This shouldn't happen, because it can cause modules to overlap with the docked sub.
---@param module CS.Barotrauma.PlacedModule
---@param initialModule CS.Barotrauma.PlacedModule
---@param modulesAlreadyInPlace? boolean
---@return boolean
function CS.Barotrauma.OutpostGenerator.ModuleBelowInitialModule(module, initialModule, modulesAlreadyInPlace) end

---@param module CS.Barotrauma.PlacedModule
---@param modulesWithHallway fun(): CS.Barotrauma.PlacedModule
---@param modulesAlreadyInPlace? boolean
---@return boolean
function CS.Barotrauma.OutpostGenerator.ModuleOverlapsWithModuleConnections(module, modulesWithHallway, modulesAlreadyInPlace) end

--- Check if the modules overlap, taking their Offsets and MoveOffsets into account
---@param module1 CS.Barotrauma.PlacedModule
---@param module2 CS.Barotrauma.PlacedModule
---@param modulesAlreadyInPlace? boolean
---@return boolean
function CS.Barotrauma.OutpostGenerator.ModulesOverlap(module1, module2, modulesAlreadyInPlace) end

---@private
---@param pendingModules CS.Barotrauma.OutpostGenerationParams.ModuleCount[]
---@param selectedModules CS.Barotrauma.PlacedModule[]
---@param availableModules fun(): CS.Barotrauma.SubmarineInfo
---@param locationType CS.Barotrauma.LocationType
---@param allowDifferentLocationType boolean
function CS.Barotrauma.OutpostGenerator.PlaceModulesToEdges(pendingModules, selectedModules, availableModules, locationType, allowDifferentLocationType) end

---@param sub CS.Barotrauma.Submarine
function CS.Barotrauma.OutpostGenerator.PowerUpOutpost(sub) end

---@private
---@param startWaypoint CS.Barotrauma.WayPoint
---@param endWaypoint CS.Barotrauma.WayPoint
function CS.Barotrauma.OutpostGenerator.RemoveBlockedConnections(startWaypoint, endWaypoint) end

---@private
---@param availableModules fun(): CS.Barotrauma.SubmarineInfo
---@param location CS.Barotrauma.Location
---@param generationParams CS.Barotrauma.OutpostGenerationParams
---@return CS.Barotrauma.OutpostGenerationParams.ModuleCount[]
function CS.Barotrauma.OutpostGenerator.SelectModules(availableModules, location, generationParams) end

---@param outpost CS.Barotrauma.Submarine
---@param allowSelling boolean
function CS.Barotrauma.OutpostGenerator.SetAllowSellingOutpostItems(outpost, allowSelling) end

---@param outpost CS.Barotrauma.Submarine
---@param disableDetaching boolean
function CS.Barotrauma.OutpostGenerator.SetDevicesDetachable(outpost, disableDetaching) end

--- Sets all the items in the outpost to be interactable by the player team (only modifying NonPlayerTeamInteractable - item that are non-interactable in general are kept that way), and removes requirements for ID card tags that the outpost dwellers get from outpost spawnpoints (as these are usually impossible for the player crew to get).
---@param outpost CS.Barotrauma.Submarine
function CS.Barotrauma.OutpostGenerator.SetDevicesPlayerTeamInteractable(outpost) end

---@private
---@param entities fun(): CS.Barotrauma.MapEntity
---@param gap CS.Barotrauma.Gap
---@param disabled boolean
function CS.Barotrauma.OutpostGenerator.SetOverlappingWallsDisabled(entities, gap, disabled) end

---@param outpost CS.Barotrauma.Submarine
---@param isLocked boolean
function CS.Barotrauma.OutpostGenerator.SetWiresLocked(outpost, isLocked) end

---@param location CS.Barotrauma.Location
---@param outpost CS.Barotrauma.Submarine
---@param spawnNPCsEvenIfDisallowedByOutpostGenerationParameters? boolean
function CS.Barotrauma.OutpostGenerator.SpawnNPCs(location, outpost, spawnNPCsEvenIfDisallowedByOutpostGenerationParameters) end

---@class CS.Barotrauma.OutpostModuleFile: CS.Barotrauma.BaseSubFile
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.OutpostModuleFile
CS.Barotrauma.OutpostModuleFile = {}

---@class CS.Barotrauma.OutpostModuleInfo
---@field AllowAttachToModules fun(): CS.Barotrauma.Identifier
---@field AllowedLocationTypes fun(): CS.Barotrauma.Identifier
---@field CanAttachToPrevious CS.Barotrauma.OutpostModuleInfo.GapPosition
---@field Commonness number
---@field GapPositions CS.Barotrauma.OutpostModuleInfo.GapPosition
---@field MaxCount integer
---@field ModuleFlags fun(): CS.Barotrauma.Identifier
---@field Name string
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field private allowAttachToModules fun(): CS.Barotrauma.Identifier
---@field private allowedLocationTypes fun(): CS.Barotrauma.Identifier
---@field private moduleFlags fun(): CS.Barotrauma.Identifier
---@overload fun(submarineInfo: CS.Barotrauma.SubmarineInfo): CS.Barotrauma.OutpostModuleInfo
---@overload fun(original: CS.Barotrauma.OutpostModuleInfo): CS.Barotrauma.OutpostModuleInfo
---@overload fun(submarineInfo: CS.Barotrauma.SubmarineInfo, element: CS.System.Xml.Linq.XElement): CS.Barotrauma.OutpostModuleInfo
CS.Barotrauma.OutpostModuleInfo = {}

---@param sub CS.Barotrauma.Submarine
function CS.Barotrauma.OutpostModuleInfo.DetermineGapPositions(sub) end

---@return boolean
function CS.Barotrauma.OutpostModuleInfo.IsAllowedInAnyLocationType() end

---@param locationType CS.Barotrauma.LocationType
---@param requireLocationTypeSpecific? boolean
---@return boolean
function CS.Barotrauma.OutpostModuleInfo.IsAllowedInLocationType(locationType, requireLocationTypeSpecific) end

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.OutpostModuleInfo.Save(element) end

---@param allowAttachTo fun(): CS.Barotrauma.Identifier
function CS.Barotrauma.OutpostModuleInfo.SetAllowAttachTo(allowAttachTo) end

---@param allowedLocationTypes fun(): CS.Barotrauma.Identifier
function CS.Barotrauma.OutpostModuleInfo.SetAllowedLocationTypes(allowedLocationTypes) end

---@param newFlags fun(): CS.Barotrauma.Identifier
function CS.Barotrauma.OutpostModuleInfo.SetFlags(newFlags) end

---@enum CS.Barotrauma.OutpostModuleInfo.GapPosition
CS.Barotrauma.OutpostModuleInfo.GapPosition = {
    None = 0,
    Right = 1,
    Left = 2,
    Top = 4,
    Bottom = 8,
}

---@deprecated
---@class CS.Barotrauma.Pair<T1, T2>
---@field First T1
---@field Second T2
---@overload fun(first: T1, second: T2): CS.Barotrauma.Pair<T1, T2>
CS.Barotrauma.Pair = {}

---@class CS.Barotrauma.ParticlesFile: CS.Barotrauma.OtherFile
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.ParticlesFile
CS.Barotrauma.ParticlesFile = {}

---@enum CS.Barotrauma.PatdownProbabilityOption
CS.Barotrauma.PatdownProbabilityOption = {
    Off = 0,
    Low = 1,
    Medium = 2,
    High = 3,
}

---@class CS.Barotrauma.PathFinder
---@field ApplyPenaltyToOutsideNodes boolean
---@field InsideSubmarine boolean
---@field GetNodePenalty fun(node: CS.Barotrauma.PathNode, prevNode: CS.Barotrauma.PathNode): number | nil
---@field GetSingleNodePenalty fun(node: CS.Barotrauma.PathNode): number | nil
---@field private isCharacter boolean
---@field private nodes CS.Barotrauma.PathNode[]
---@field private potentialNearbyStartNodes fun(): CS.Barotrauma.PathNode
---@field private sortedNodes CS.Barotrauma.PathNode[]
---@field private startNodeCandidates CS.Barotrauma.PathNode[]
---@overload fun(wayPoints: CS.Barotrauma.WayPoint[], isCharacter: boolean): CS.Barotrauma.PathFinder
CS.Barotrauma.PathFinder = {}

---@private
---@param start CS.Barotrauma.PathNode
---@param __end__ CS.Barotrauma.PathNode
---@param filter fun(arg: CS.Barotrauma.PathNode): boolean
---@param errorMsgStr? string
---@param minGapSize? number
---@param outsideNodePenalty? number
---@return CS.Barotrauma.SteeringPath
---@overload fun(start: CS.Microsoft.Xna.Framework.Vector2, end: CS.Microsoft.Xna.Framework.Vector2, hostSub: CS.Barotrauma.Submarine, errorMsgStr: string, minGapSize?: number, startNodeFilter: (fun(arg: CS.Barotrauma.PathNode): boolean), endNodeFilter: (fun(arg: CS.Barotrauma.PathNode): boolean), nodeFilter: (fun(arg: CS.Barotrauma.PathNode): boolean), checkVisibility?: boolean, outsideNodePenalty?: number, currentStairs: CS.Barotrauma.Structure, currentPath: CS.Barotrauma.SteeringPath, startHull: CS.Barotrauma.Hull): CS.Barotrauma.SteeringPath
function CS.Barotrauma.PathFinder.FindPath(start, __end__, filter, errorMsgStr, minGapSize, outsideNodePenalty) end

---@private
---@param wp CS.Barotrauma.WayPoint
function CS.Barotrauma.PathFinder.WaypointLinksChanged(wp) end

---@class CS.Barotrauma.PathNode
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field F number
---@field G number
---@field H number
---@field Parent CS.Barotrauma.PathNode
---@field TempDistance number
---@field TempPosition CS.Microsoft.Xna.Framework.Vector2
---@field WayPointID integer
---@field Waypoint CS.Barotrauma.WayPoint
---@field private blocked boolean | nil
---@field connections CS.Barotrauma.PathNode[]
---@field state integer
---@overload fun(wayPoint: CS.Barotrauma.WayPoint): CS.Barotrauma.PathNode
CS.Barotrauma.PathNode = {}

---@param wayPoints CS.Barotrauma.WayPoint[]
---@param removeOrphans boolean
---@return CS.Barotrauma.PathNode[]
function CS.Barotrauma.PathNode.GenerateNodes(wayPoints, removeOrphans) end

---@return boolean
function CS.Barotrauma.PathNode.IsBlocked() end

function CS.Barotrauma.PathNode.ResetBlocked() end

---@return string
function CS.Barotrauma.PathNode.ToString() end

---@class CS.Barotrauma.PerformanceCounter
---@field AverageFramesPerSecond number
---@field AverageFramesPerSecondInPastMinute number
---@field CurrentFramesPerSecond number
---@field GetSavedIdentifiers fun(): string
---@field private averageFramesPerSecondBuffer fun(): number
---@field private avgTicksPerFrame table<string, integer>
---@field private elapsedTicks table<string, fun(): integer>
---@field private lastMinuteMark integer
---@field private lastSecondMark integer
---@field private mutex any
---@field private sampleBuffer fun(): number
---@field private tempSavedIdentifiers string[]
---@field private timer CS.System.Diagnostics.Stopwatch
---@field MaximumSamples integer
---@overload fun(): CS.Barotrauma.PerformanceCounter
CS.Barotrauma.PerformanceCounter = {}

---@param identifier string
---@param ticks integer
function CS.Barotrauma.PerformanceCounter.AddElapsedTicks(identifier, ticks) end

---@param identifier string
---@return number
function CS.Barotrauma.PerformanceCounter.GetAverageElapsedMillisecs(identifier) end

---@param deltaTime number
---@return boolean
function CS.Barotrauma.PerformanceCounter.Update(deltaTime) end

---@class CS.Barotrauma.PerformanceCounterService
---@field EnablePerformanceCounter boolean
---@field IsDisposed boolean
---@field private _data table<string, CS.Barotrauma.IPerformanceData[]>
---@overload fun(): CS.Barotrauma.PerformanceCounterService
CS.Barotrauma.PerformanceCounterService = {}

---@param data CS.Barotrauma.IPerformanceData
function CS.Barotrauma.PerformanceCounterService.AddElapsedTicks(data) end

function CS.Barotrauma.PerformanceCounterService.Dispose() end

---@return CS.FluentResults.Result
function CS.Barotrauma.PerformanceCounterService.Reset() end

---@param identifier string
---@param maxSize integer
function CS.Barotrauma.PerformanceCounterService.Trim(identifier, maxSize) end

---@generic T
---@param generic0 userdata
---@param identifier string
---@return T
function CS.Barotrauma.PerformanceCounterService.GetLatestSnapshot(generic0, identifier) end

---@generic T
---@param generic0 userdata
---@param identifier string
---@param length integer
---@return T[]
function CS.Barotrauma.PerformanceCounterService.GetSnapshot(generic0, identifier, length) end

---@class CS.Barotrauma.PerkCollection
---@field Team1Perks CS.Barotrauma.DisembarkPerkPrefab[]
---@field Team2Perks CS.Barotrauma.DisembarkPerkPrefab[]
---@field Empty CS.Barotrauma.PerkCollection
---@overload fun(Team1Perks: CS.Barotrauma.DisembarkPerkPrefab[], Team2Perks: CS.Barotrauma.DisembarkPerkPrefab[]): CS.Barotrauma.PerkCollection
CS.Barotrauma.PerkCollection = {}

---@param team1Characters fun(): CS.Barotrauma.Character
---@param team2Characters fun(): CS.Barotrauma.Character
function CS.Barotrauma.PerkCollection.ApplyAll(team1Characters, team2Characters) end

--- Scripted action that assigns a persistent tag to a character, storing it in the campaign save file so it carries over across campaign rounds. Unlike TagAction, which only marks entities for the duration of the current event, this action writes a long-term tag that can be detected by other events, even if the tag was originally applied elsewhere. To check for a character with a persistent tag, use persistenttag:foobar for the criteria in a TagAction.
---@class CS.Barotrauma.PersistentTagCharacterAction: CS.Barotrauma.EventAction
---@field Identifier CS.Barotrauma.Identifier
---@field Remove boolean
---@field TargetTag CS.Barotrauma.Identifier
---@field private isFinished boolean
---@overload fun(parentEvent: CS.Barotrauma.ScriptedEvent, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.PersistentTagCharacterAction
CS.Barotrauma.PersistentTagCharacterAction = {}

---@param character CS.Barotrauma.Character
---@param tagIdentifier CS.Barotrauma.Identifier
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.PersistentTagCharacterAction.GetMetadataIdentifer(character, tagIdentifier) end

---@param goTo string
---@return boolean
---@return string
function CS.Barotrauma.PersistentTagCharacterAction.IsFinished(goTo) end

---@param shouldEndConversations? boolean
function CS.Barotrauma.PersistentTagCharacterAction.Reset(shouldEndConversations) end

---@private
---@param campaign CS.Barotrauma.CampaignMode
function CS.Barotrauma.PersistentTagCharacterAction.TagCharacters(campaign) end

---@return string
function CS.Barotrauma.PersistentTagCharacterAction.ToDebugString() end

---@param deltaTime number
function CS.Barotrauma.PersistentTagCharacterAction.Update(deltaTime) end

---@class CS.Barotrauma.PetBehavior
---@field AIController CS.Barotrauma.EnemyAIController
---@field Happiness number
---@field HappinessDecreaseRate number
--- At which point is the pet considered "happy" (playing happy sounds and showing the icon)
---@field HappyThreshold number
---@field HideStatusIndicators boolean
--- Value between 0.0 and MaxHunger that measures how hungry the pet is. Note: 0.0 means that the pet is fully fed.
---@field Hunger number
---@field HungerIncreaseRate number
--- At which point is the pet considered "hungry" (playing unhappy sounds and showing the icon)
---@field HungryThreshold number
---@field MaxHappiness number
---@field MaxHunger number
---@field Owner CS.Barotrauma.Character
---@field PlayCooldown number
---@field PlayForce number
---@field PlayTimer number
--- Should the pet lose ownership (and stop following) when the same character interacts with it twice? Unlike with other pets, if another character interacts with the pet, they will become the owner.
---@field ToggleOwner boolean
--- At which point is the pet considered "unhappy" (playing unhappy sounds and showing the icon)
---@field UnhappyThreshold number
---@field private UnstunY number | nil
---@field private foods CS.Barotrauma.PetBehavior.Food[]
---@field private happiness number
---@field private hunger number
---@field private itemsToProduce CS.Barotrauma.PetBehavior.ItemProduction[]
---@overload fun(element: CS.System.Xml.Linq.XElement, aiController: CS.Barotrauma.EnemyAIController): CS.Barotrauma.PetBehavior
CS.Barotrauma.PetBehavior = {}

---@param player CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.PetBehavior.CanPlayWith(player) end

---@return CS.Barotrauma.PetBehavior.StatusIndicatorType
function CS.Barotrauma.PetBehavior.GetCurrentStatusIndicatorType() end

---@return string
function CS.Barotrauma.PetBehavior.GetTagName() end

---@param item CS.Barotrauma.Item
---@return boolean
---@overload fun(character: CS.Barotrauma.Character): boolean
---@overload fun(tags: (fun(): CS.Barotrauma.Identifier)): boolean
---@overload fun(tag: CS.Barotrauma.Identifier): boolean
function CS.Barotrauma.PetBehavior.OnEat(item) end

---@param player CS.Barotrauma.Character
function CS.Barotrauma.PetBehavior.Play(player) end

---@param deltaTime number
function CS.Barotrauma.PetBehavior.Update(deltaTime) end

---@class CS.Barotrauma.PetBehavior.Food
---@field Happiness number
---@field Hunger number
---@field HungerRange CS.Microsoft.Xna.Framework.Vector2
---@field IgnoreContained boolean
---@field Priority number
---@field Tag CS.Barotrauma.Identifier
---@field TargetParams CS.Barotrauma.CharacterParams.TargetParams
---@overload fun(): CS.Barotrauma.PetBehavior.Food
CS.Barotrauma.PetBehavior.Food = {}

---@class CS.Barotrauma.PetBehavior.ItemProduction
---@field HappinessRange CS.Microsoft.Xna.Framework.Vector2
---@field HappinessRate number
---@field HungerRange CS.Microsoft.Xna.Framework.Vector2
---@field HungerRate number
---@field InvHappinessRate number
---@field InvHungerRate number
---@field Items CS.Barotrauma.PetBehavior.ItemProduction.Item[]
---@field Rate number
---@field private timer number
---@field private totalCommonness number
---@overload fun(element: CS.System.Xml.Linq.XElement): CS.Barotrauma.PetBehavior.ItemProduction
CS.Barotrauma.PetBehavior.ItemProduction = {}

---@param pet CS.Barotrauma.PetBehavior
---@param deltaTime number
function CS.Barotrauma.PetBehavior.ItemProduction.Update(pet, deltaTime) end

---@class CS.Barotrauma.PetBehavior.ItemProduction.Item
---@field Commonness number
---@field Prefab CS.Barotrauma.ItemPrefab
---@overload fun(): CS.Barotrauma.PetBehavior.ItemProduction.Item
CS.Barotrauma.PetBehavior.ItemProduction.Item = {}

---@enum CS.Barotrauma.PetBehavior.StatusIndicatorType
CS.Barotrauma.PetBehavior.StatusIndicatorType = {
    None = 0,
    Happy = 1,
    Sad = 2,
    Hungry = 3,
}

---@class CS.Barotrauma.Physics
---@field CollisionAll CS.FarseerPhysics.Dynamics.Category
---@field CollisionCharacter CS.FarseerPhysics.Dynamics.Category
---@field CollisionItem CS.FarseerPhysics.Dynamics.Category
---@field CollisionItemBlocking CS.FarseerPhysics.Dynamics.Category
---@field CollisionLagCompensationBody CS.FarseerPhysics.Dynamics.Category
---@field CollisionLevel CS.FarseerPhysics.Dynamics.Category
---@field CollisionNone CS.FarseerPhysics.Dynamics.Category
---@field CollisionPlatform CS.FarseerPhysics.Dynamics.Category
---@field CollisionProjectile CS.FarseerPhysics.Dynamics.Category
---@field CollisionRepairableWall CS.FarseerPhysics.Dynamics.Category
---@field CollisionStairs CS.FarseerPhysics.Dynamics.Category
---@field CollisionWall CS.FarseerPhysics.Dynamics.Category
---@field DefaultItemCollidesWith CS.FarseerPhysics.Dynamics.Category
---@field DisplayToRealWorldRatio number
---@field DisplayToSimRation number
---@field NeutralDensity number
CS.Barotrauma.Physics = {}

---@param drawPos CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Physics.DrawPosToSimPos(drawPos) end

---@param start CS.Microsoft.Xna.Framework.Vector2
---@param rotationRad number
---@param length number
---@param collidesWith? CS.FarseerPhysics.Dynamics.Category
---@param hitSensors? boolean
---@param allowInsideStart? boolean
---@param ignoredFixtures fun(): CS.FarseerPhysics.Dynamics.Fixture
---@return boolean
---@return CS.Barotrauma.RaycastHit | nil
function CS.Barotrauma.Physics.Raycast(start, rotationRad, length, collidesWith, hitSensors, allowInsideStart, ignoredFixtures) end

---@param simPos CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Physics.SimPosToDrawPos(simPos) end

---@param point CS.Microsoft.Xna.Framework.Vector2
---@param collidesWith? CS.FarseerPhysics.Dynamics.Category
---@param hitSensors? boolean
---@param ignoredFixtures fun(): CS.FarseerPhysics.Dynamics.Fixture
---@return boolean
---@return CS.FarseerPhysics.Dynamics.Fixture
function CS.Barotrauma.Physics.TestPoint(point, collidesWith, hitSensors, ignoredFixtures) end

---@param categoryName string
---@return boolean
---@return CS.FarseerPhysics.Dynamics.Category
function CS.Barotrauma.Physics.TryParseCollisionCategory(categoryName) end

---@class CS.Barotrauma.PhysicsBody
--- List of bodies that are active and non-static
---@field ActiveBodyList fun(): CS.Barotrauma.PhysicsBody
---@field AngularVelocity number
---@field BodyShape CS.Barotrauma.PhysicsBody.Shape
---@field BodyType CS.FarseerPhysics.BodyType
---@field CollidesWith CS.FarseerPhysics.Dynamics.Category
---@field CollisionCategories CS.FarseerPhysics.Dynamics.Category
---@field Density number
---@field Dir number
---@field DrawPosition CS.Microsoft.Xna.Framework.Vector2
--- Offset of the DrawPosition from the Position (i.e. how much the interpolated draw position is offset from the "actual position"). In display units.
---@field DrawPositionOffset CS.Microsoft.Xna.Framework.Vector2
---@field DrawRotation number
--- Determines whether this physics body is enabled. Disabled bodies aren't visible and their physics don't update. (for example, when an item is in an inventory)
---@field Enabled boolean
---@field FarseerBody CS.FarseerPhysics.Dynamics.Body
---@field Friction number
---@field Height number
---@field LastSentPosition CS.Microsoft.Xna.Framework.Vector2
---@field LinearVelocity CS.Microsoft.Xna.Framework.Vector2
---@field List CS.Barotrauma.PhysicsBody[]
---@field Mass number
--- Determines if physics simulation is enabled on this body. The body can still be Enabled (visible), for example when the item is being held by a character.
---@field PhysEnabled boolean
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field PrevPosition CS.Microsoft.Xna.Framework.Vector2
---@field Radius number
---@field Removed boolean
---@field Rotation number
---@field SimPosition CS.Microsoft.Xna.Framework.Vector2
--- Ignore rotation calls for the rest of this and the next update. Automatically disabled after that. Used for temporarily suppressing the SmoothRotate calls to prevent conflicting or unitentionally amplified rotations.
---@field SuppressSmoothRotationCalls boolean
---@field TargetPosition CS.Microsoft.Xna.Framework.Vector2 | nil
---@field TargetRotation number | nil
--- Takes flipping (Dir) into account.
---@field TransformedRotation number
---@field UserData any
---@field Width number
---@field PositionSmoothingFactor number | nil
---@field Submarine CS.Barotrauma.Submarine
---@field private _collidesWith CS.FarseerPhysics.Dynamics.Category
---@field private _collisionCategories CS.FarseerPhysics.Dynamics.Category
---@field private _suppressSmoothRotationCalls boolean
---@field private bodyShape CS.Barotrauma.PhysicsBody.Shape
---@field private density number
---@field private dir number
---@field private drawOffset CS.Microsoft.Xna.Framework.Vector2
---@field private drawPosition CS.Microsoft.Xna.Framework.Vector2
---@field private drawRotation number
---@field private isEnabled boolean
---@field private isPhysEnabled boolean
---@field private lastProcessedNetworkState number
---@field protected prevPosition CS.Microsoft.Xna.Framework.Vector2
---@field protected prevRotation number
---@field private rotationOffset number
---@field private smoothRotationSuppressionCounter integer
---@field protected targetPosition CS.Microsoft.Xna.Framework.Vector2 | nil
---@field protected targetRotation number | nil
---@field DefaultAngularDamping number
---@field MinDensity number
---@field private activeBodyList CS.Barotrauma.PhysicsBody[]
---@field private list CS.Barotrauma.PhysicsBody[]
---@overload fun(farseerBody: CS.FarseerPhysics.Dynamics.Body): CS.Barotrauma.PhysicsBody
---@overload fun(cParams: CS.Barotrauma.RagdollParams.ColliderParams, findNewContacts?: boolean): CS.Barotrauma.PhysicsBody
---@overload fun(lParams: CS.Barotrauma.RagdollParams.LimbParams, findNewContacts?: boolean): CS.Barotrauma.PhysicsBody
---@overload fun(element: CS.System.Xml.Linq.XElement, scale?: number, findNewContacts?: boolean): CS.Barotrauma.PhysicsBody
---@overload fun(colliderParams: CS.Barotrauma.RagdollParams.ColliderParams, position: CS.Microsoft.Xna.Framework.Vector2, findNewContacts?: boolean): CS.Barotrauma.PhysicsBody
---@overload fun(limbParams: CS.Barotrauma.RagdollParams.LimbParams, position: CS.Microsoft.Xna.Framework.Vector2, findNewContacts?: boolean): CS.Barotrauma.PhysicsBody
---@overload fun(element: CS.System.Xml.Linq.XElement, position: CS.Microsoft.Xna.Framework.Vector2, scale?: number, forceDensity: (number | nil), collisionCategory?: CS.FarseerPhysics.Dynamics.Category, collidesWith?: CS.FarseerPhysics.Dynamics.Category, findNewContacts?: boolean): CS.Barotrauma.PhysicsBody
---@overload fun(width: number, height: number, radius: number, density: number, bodyType: CS.FarseerPhysics.BodyType, collisionCategory: CS.FarseerPhysics.Dynamics.Category, collidesWith: CS.FarseerPhysics.Dynamics.Category, findNewContacts?: boolean): CS.Barotrauma.PhysicsBody
CS.Barotrauma.PhysicsBody = {}

---@private
function CS.Barotrauma.PhysicsBody.AddOrRemoveToActiveBodyList() end

---@param force CS.Microsoft.Xna.Framework.Vector2
---@param maxVelocity? number
---@overload fun(force: CS.Microsoft.Xna.Framework.Vector2, point: CS.Microsoft.Xna.Framework.Vector2)
function CS.Barotrauma.PhysicsBody.ApplyForce(force, maxVelocity) end

---@param impulse CS.Microsoft.Xna.Framework.Vector2
---@overload fun(impulse: CS.Microsoft.Xna.Framework.Vector2, maxVelocity: number)
---@overload fun(impulse: CS.Microsoft.Xna.Framework.Vector2, point: CS.Microsoft.Xna.Framework.Vector2)
---@overload fun(impulse: CS.Microsoft.Xna.Framework.Vector2, point: CS.Microsoft.Xna.Framework.Vector2, maxVelocity: number)
function CS.Barotrauma.PhysicsBody.ApplyLinearImpulse(impulse) end

---@param torque number
function CS.Barotrauma.PhysicsBody.ApplyTorque(torque) end

--- Applies buoyancy, drag and angular drag caused by water
---@param buoyancyMultiplier? number
function CS.Barotrauma.PhysicsBody.ApplyWaterForces(buoyancyMultiplier) end

---@private
---@param width number
---@param height number
---@param radius number
---@param density number
---@param bodyType CS.FarseerPhysics.BodyType
---@param collisionCategory CS.FarseerPhysics.Dynamics.Category
---@param collidesWith CS.FarseerPhysics.Dynamics.Category
---@param findNewContacts? boolean
function CS.Barotrauma.PhysicsBody.CreateBody(width, height, radius, density, bodyType, collisionCategory, collidesWith, findNewContacts) end

---@param radius number
---@param width number
---@param height number
---@return CS.Barotrauma.PhysicsBody.Shape
function CS.Barotrauma.PhysicsBody.DefineBodyShape(radius, width, height) end

---@param spritesheetRotation number | nil
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.PhysicsBody.GetLocalFront(spritesheetRotation) end

---@return number
function CS.Barotrauma.PhysicsBody.GetMaxExtent() end

---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.PhysicsBody.GetSize() end

---@param radius number
---@param height number
---@param width number
---@return boolean
function CS.Barotrauma.PhysicsBody.IsValidShape(radius, height, width) end

---@param value number
---@param valueName string
---@param minValue? number
---@param maxValue? number
---@return boolean
---@overload fun(value: CS.Microsoft.Xna.Framework.Vector2, valueName: string, minValue?: number, maxValue?: number): boolean
function CS.Barotrauma.PhysicsBody.IsValidValue(value, valueName, minValue, maxValue) end

---@param simPosition CS.Microsoft.Xna.Framework.Vector2
---@param force number
---@param pullPos CS.Microsoft.Xna.Framework.Vector2 | nil
function CS.Barotrauma.PhysicsBody.MoveToPos(simPosition, force, pullPos) end

---@param lerp? boolean
function CS.Barotrauma.PhysicsBody.MoveToTargetPosition(lerp) end

function CS.Barotrauma.PhysicsBody.Remove() end

function CS.Barotrauma.PhysicsBody.RemoveAll() end

function CS.Barotrauma.PhysicsBody.ResetDynamics() end

---@param v CS.Microsoft.Xna.Framework.Vector2
---@param rotation number
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.PhysicsBody.RotateVector(v, rotation) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.PhysicsBody.ServerWrite(msg) end

---@param simPosition CS.Microsoft.Xna.Framework.Vector2
---@param rotation number
function CS.Barotrauma.PhysicsBody.SetPrevTransform(simPosition, rotation) end

---@param size CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.PhysicsBody.SetSize(size) end

---@param simPosition CS.Microsoft.Xna.Framework.Vector2
---@param rotation number
---@param setPrevTransform? boolean
---@return boolean
function CS.Barotrauma.PhysicsBody.SetTransform(simPosition, rotation, setPrevTransform) end

---@param simPosition CS.Microsoft.Xna.Framework.Vector2
---@param rotation number
---@param setPrevTransform? boolean
---@return boolean
function CS.Barotrauma.PhysicsBody.SetTransformIgnoreContacts(simPosition, rotation, setPrevTransform) end

--- Rotate the body towards the target rotation in the "shortest direction", taking into account the current angular velocity to prevent overshooting.
---@param targetRotation number
---@param force? number
---@param wrapAngle? boolean
function CS.Barotrauma.PhysicsBody.SmoothRotate(targetRotation, force, wrapAngle) end

---@param rotation number
---@return number
---@overload fun(rot: number, dir: number): number
function CS.Barotrauma.PhysicsBody.TransformRotation(rotation) end

function CS.Barotrauma.PhysicsBody.Update() end

---@param interpolate? boolean
function CS.Barotrauma.PhysicsBody.UpdateDrawPosition(interpolate) end

--- Wraps the angle so it has "has the same number of revolutions" as this body, i.e. that the angles are at most 180 degrees apart. For example, if the angle of this body was 720, an angle of 5 would get wrapped to 725.
---@param angle number
---@return number
function CS.Barotrauma.PhysicsBody.WrapAngleToSameNumberOfRevolutions(angle) end

---@generic T
---@param generic0 userdata
---@param positionBuffer T[]
---@return nil
---@return CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
---@return number
---@return number
function CS.Barotrauma.PhysicsBody.CorrectPosition(generic0, positionBuffer) end

---@enum CS.Barotrauma.PhysicsBody.Shape
CS.Barotrauma.PhysicsBody.Shape = {
    Circle = 0,
    Rectangle = 1,
    Capsule = 2,
    HorizontalCapsule = 3,
}

---@class CS.Barotrauma.PlacedModule
---@field Bounds CS.Microsoft.Xna.Framework.Rectangle
--- Currently only used for purchasable modules in the DLC. Defined in xml.
---@field Category CS.Barotrauma.Identifier
---@field EntityIds integer[]
---@field HallwayEntityIds integer[]
---@field HullBounds CS.Microsoft.Xna.Framework.Rectangle
---@field Index integer
---@field Name string
---@field Offset CS.Microsoft.Xna.Framework.Vector2
---@field PositionRelativeToSub CS.Microsoft.Xna.Framework.Vector2
---@field PreviousGap CS.Barotrauma.Gap
---@field PreviousGapId integer
--- Which module is this one attached to
---@field PreviousModule CS.Barotrauma.PlacedModule
---@field PreviousModuleIndex integer
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
--- An temporary offset that's used when moving the outpost modules around during outpost generation
---@field TemporaryMoveOffset CS.Microsoft.Xna.Framework.Vector2
---@field ThisGap CS.Barotrauma.Gap
---@field ThisGapId integer
--- The position of this module's gap that attaches to the previous module
---@field ThisGapPosition CS.Barotrauma.OutpostModuleInfo.GapPosition
---@field UsedGapPositions CS.Barotrauma.OutpostModuleInfo.GapPosition
---@field VisibleEntityBounds CS.Microsoft.Xna.Framework.Rectangle
--- Info of all gaps that exist (or have existed) in the module. Some of these may have been IsDisabled because they ended up being unused (not connected to any module) during outpost generation.
---@field AllGaps CS.Barotrauma.PlacedModule.GapInfo[]
---@field Entities CS.Barotrauma.MapEntity[]
--- Which of the module counts defined in the generation parameters was this module placed to fulfill?
---@field FulfilledModuleCounts fun(): CS.Barotrauma.OutpostGenerationParams.ModuleCount
---@field FulfilledModuleTypes fun(): CS.Barotrauma.Identifier
---@field HallwayEntities CS.Barotrauma.MapEntity[]
--- Info of this outpost module
---@field Info CS.Barotrauma.SubmarineInfo
---@field private previousGap CS.Barotrauma.Gap
---@field private thisGap CS.Barotrauma.Gap
---@overload fun(element: CS.System.Xml.Linq.XElement): CS.Barotrauma.PlacedModule
---@overload fun(moduleIndex: integer, thisModule: CS.Barotrauma.SubmarineInfo, previousModule: CS.Barotrauma.PlacedModule, thisGapPosition: CS.Barotrauma.OutpostModuleInfo.GapPosition): CS.Barotrauma.PlacedModule
CS.Barotrauma.PlacedModule = {}

--- Handles initializing entities in the module (making sure the links between the entities have been created, that doors are linked to gaps, etc). Normally this is done automatically during outpost generation as a part of Gap), but doing it manually may be necessary when the outpost is loaded from XML using some kind of custom outpost saving/loading logic.
function CS.Barotrauma.PlacedModule.InitializeEntities() end

---@param modules fun(): CS.Barotrauma.PlacedModule
---@param entities fun(): CS.Barotrauma.MapEntity
---@param idRemap CS.Barotrauma.IdRemap
function CS.Barotrauma.PlacedModule.InitializeLoadedModules(modules, entities, idRemap) end

--- Does the gap belong to this module?
---@param gap CS.Barotrauma.Gap
---@return boolean
function CS.Barotrauma.PlacedModule.IsGapInThisModule(gap) end

--- Saves information about the placed module into XML. Not used by the vanilla game, but can be used by DLCs or code mods.
---@param parentElement CS.System.Xml.Linq.XElement
function CS.Barotrauma.PlacedModule.Save(parentElement) end

---@return string
function CS.Barotrauma.PlacedModule.ToString() end

---@class CS.Barotrauma.PlacedModule.GapInfo
---@field Gap CS.Barotrauma.Gap
---@field GapId integer
---@field Rect CS.Microsoft.Xna.Framework.Rectangle
---@field private gap CS.Barotrauma.Gap
---@overload fun(element: CS.System.Xml.Linq.XElement): CS.Barotrauma.PlacedModule.GapInfo
---@overload fun(gap: CS.Barotrauma.Gap): CS.Barotrauma.PlacedModule.GapInfo
CS.Barotrauma.PlacedModule.GapInfo = {}

---@param parentElement CS.System.Xml.Linq.XElement
function CS.Barotrauma.PlacedModule.GapInfo.Save(parentElement) end

---@return string
function CS.Barotrauma.PlacedModule.GapInfo.ToString() end

---@enum CS.Barotrauma.PluginApprovalStatus
CS.Barotrauma.PluginApprovalStatus = {
    Unknown = 0,
    Approved = 1,
    New = 2,
    Moved = 3,
    Modified = 4,
}

--- This class contains a collection of different stuff that plugins register that the game should interact with. Gathering them all into one class makes it easier to manage and dispose of them. This way we can prevent unload errors due to the way collectible assemblies work. In short, unloading a collectible assembly is only a suggestion and the .NET runtime will actually unload it after it feels like it's safe to do so. For example if we had a list of objects somewhere in the game and a plugin registered a class that is declared in the collectible assembly and added it to that list, the assembly will not be unloaded since that would put the program in a state where there exists an object with a type that is no longer loaded.
---@class CS.Barotrauma.PluginData
---@field package AllDynamicContentFiles fun(): CS.Barotrauma.ContentFile
---@field package AllDynamicTypes fun(): CS.Barotrauma.ContentFile.TypeInfo
---@field package AdditionalItemComponents table<CS.Barotrauma.Identifier, fun(): CS.Barotrauma.ContentXElement>
---@field ContentPackage CS.Barotrauma.ContentPackage
--- Cached content files which were loaded dynamically, by DynamicallyLoadedFile.
---@field DynamicFiles fun(): CS.Barotrauma.ContentFile
--- Content file types which are dynamically registered at runtime by code mods.
---@field DynamicTypes fun(): CS.Barotrauma.ContentFile.TypeInfo
---@field EntityEventClientReadHandlers table<CS.System.Type, fun(entity: CS.Barotrauma.Networking.INetSerializable, msg: CS.Barotrauma.Networking.IReadMessage, sendingTime: number)>
---@field EntityEventClientWriteHandlers table<CS.System.Type, fun(entity: CS.Barotrauma.Networking.INetSerializable, msg: CS.Barotrauma.Networking.IWriteMessage, extraData: CS.Barotrauma.Networking.NetEntityEvent.IData)>
---@field EntityEventServerReadHandlers table<CS.System.Type, fun(entity: CS.Barotrauma.Networking.INetSerializable, msg: CS.Barotrauma.Networking.IReadMessage, client: CS.Barotrauma.Networking.Client)>
---@field EntityEventServerWriteHandlers table<CS.System.Type, fun(entity: CS.Barotrauma.Networking.INetSerializable, msg: CS.Barotrauma.Networking.IWriteMessage, client: CS.Barotrauma.Networking.Client, extraData: CS.Barotrauma.Networking.NetEntityEvent.IData)>
--- Collection of registered types that can be loaded from XML.
---@field package EventActions fun(): CS.System.Type
---@field Hooks table<CS.System.Type, fun(): fun()>
--- Collection of registered types that can be loaded from XML.
---@field package ItemComponents fun(): CS.System.Type
---@field package NetworkOpcodeRange CS.Barotrauma.Range<integer>
---@field package OnResolutionChangedEvents table<CS.Barotrauma.Identifier, fun()>
---@field OrderObjectiveFactories CS.Barotrauma.Plugins.IOrderObjectiveFactory[]
---@field package RegisteredNetworkHooks table<integer, CS.Barotrauma.PluginData.NetworkHook>
---@field package RegisteredNetworkOpcodeEnum CS.Barotrauma.Option<CS.System.Type>
---@field StatusEffectActions CS.Barotrauma.Plugins.IStatusEffectActionFactory[]
--- Recommend checking out the ConditionalWeakTable documentation, it's a very interesting class. https://docs.microsoft.com/en-us/dotnet/api/system.runtime.compilerservices.conditionalweaktable-2?view=net-6.0
---@field StoredFields fun(): CS.System.Collections.Generic.KeyValuePair<any, CS.Barotrauma.Plugins.ExtraFields>
---@field private pluginAssembly CS.System.Reflection.Assembly
---@field package LoadedPluginData CS.Barotrauma.PluginData[]
---@field package SettingsServices CS.Barotrauma.Plugins.SettingsService[]
---@field private cacheInvalidated boolean
---@field private cachedDelegates table<CS.System.Type, fun(): fun()>
---@overload fun(pluginAssembly: CS.System.Reflection.Assembly, cp: CS.Barotrauma.ContentPackage): CS.Barotrauma.PluginData
CS.Barotrauma.PluginData = {}

---@param inc CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.PluginData.ClientRead(inc) end

---@private
function CS.Barotrauma.PluginData.CreateCache() end

function CS.Barotrauma.PluginData.Dispose() end

---@private
---@param inc CS.Barotrauma.Networking.IReadMessage
---@return boolean
---@return CS.Barotrauma.PluginData
---@return CS.Barotrauma.PluginData.NetworkHook
function CS.Barotrauma.PluginData.NetReadInit(inc) end

---@param contentPackageHash integer
---@param msg CS.Barotrauma.Networking.IReadMessage
---@param entity CS.Barotrauma.Networking.INetSerializable
---@param sendingTime number
function CS.Barotrauma.PluginData.ReadClientEvent(contentPackageHash, msg, entity, sendingTime) end

---@param contentPackageHash integer
---@param msg CS.Barotrauma.Networking.IReadMessage
---@param entity CS.Barotrauma.Networking.INetSerializable
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.PluginData.ReadServerEvent(contentPackageHash, msg, entity, client) end

---@param inc CS.Barotrauma.Networking.IReadMessage
---@param connectedClient CS.Barotrauma.Networking.Client
function CS.Barotrauma.PluginData.ServerRead(inc, connectedClient) end

---@param contentPackageHash integer
---@param tempEventBuffer CS.Barotrauma.Networking.IWriteMessage
---@param netEntityEvent CS.Barotrauma.Networking.NetEntityEvent
---@param recipient CS.Barotrauma.Networking.Client
function CS.Barotrauma.PluginData.WriteEvent(contentPackageHash, tempEventBuffer, netEntityEvent, recipient) end

---@package
---@generic T
---@param generic0 userdata
---@param hook T
function CS.Barotrauma.PluginData.AddHook(generic0, hook) end

---@package
---@generic T
---@param generic0 userdata
---@return fun(): T
function CS.Barotrauma.PluginData.GetHooks(generic0) end

---@package
---@generic T
---@param generic0 userdata
---@param hooks fun(): T
function CS.Barotrauma.PluginData.RemoveAll(generic0, hooks) end

---@package
---@generic T
---@param generic0 userdata
---@param hook T
function CS.Barotrauma.PluginData.RemoveHook(generic0, hook) end

---@private
---@generic T
---@param generic0 userdata
---@param hooks fun(): fun()
function CS.Barotrauma.PluginData.VerifyAllHooksMatch(generic0, hooks) end

---@class CS.Barotrauma.PluginData.NetworkHook
---@field Hook fun()
---@field IsDefault boolean
---@field StructType CS.System.Type
---@overload fun(Hook: (fun()), StructType: CS.System.Type): CS.Barotrauma.PluginData.NetworkHook
CS.Barotrauma.PluginData.NetworkHook = {}

--- Called when adding game mode specific GUI elements to the update list. Can be used to add custom GUI elements to the list.
---@alias CS.Barotrauma.PluginGameModeAddToGUIUpdateListDelegate fun(mode: CS.Barotrauma.GameMode)

--- Called when the game mode is updated. Only called when the game mode is running and not paused.
---@alias CS.Barotrauma.PluginGameModeUpdateDelegate fun(mode: CS.Barotrauma.GameMode, deltaTime: number)

---@class CS.Barotrauma.PluginInfoFile: CS.Barotrauma.ContentFile
---@field AssemblyInfos fun(): CS.Barotrauma.Plugins.PluginAssemblyInfo
---@field CanBeDownloadedFromServer boolean
---@field MainPluginInfo CS.Barotrauma.Plugins.PluginAssemblyInfo
---@field MaxAllowedInstances integer
---@field NotSyncedInMultiplayer boolean
---@field package PromptWarning boolean
---@field ExtraAssemblyInfos CS.Barotrauma.Plugins.PluginAssemblyInfo[]
---@field MainAssemblyInfos CS.Barotrauma.Plugins.PluginAssemblyInfo[]
---@field VerificationResult CS.Barotrauma.Plugins.AssemblyVerificationResult
---@field private isLoaded boolean
---@field private notSyncedInMultiplayer boolean
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.PluginInfoFile
CS.Barotrauma.PluginInfoFile = {}

function CS.Barotrauma.PluginInfoFile.FinalizeLoad() end

function CS.Barotrauma.PluginInfoFile.LoadFile() end

function CS.Barotrauma.PluginInfoFile.Sort() end

function CS.Barotrauma.PluginInfoFile.UnloadFile() end

--- Can be used to modify the conversation flags assigned to a specific NPC, to add support for custom conversations in specific situations.
---@alias CS.Barotrauma.PluginModifyCharacterSpecificNPCConversationFlags fun(character: CS.Barotrauma.Character, flags: CS.Barotrauma.Identifier[])

--- Called after the constructor of the character has ran.
---@alias CS.Barotrauma.PluginOnCharacterCreated fun(character: CS.Barotrauma.Character)

--- Overrides the maximum submarine tier available for a location type. Return a value between 1 and 3 to set the highest available tier, or return -1 to use the default tier selection logic.
---@alias CS.Barotrauma.PluginSelectHighestSubmarineTierAvailable fun(subClass: CS.Barotrauma.SubmarineClass, locationType: CS.Barotrauma.Identifier): integer
