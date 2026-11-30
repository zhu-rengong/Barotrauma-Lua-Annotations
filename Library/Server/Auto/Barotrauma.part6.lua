---@meta

--- Auto-generated from LuaCsForBarotraumaPluginServer
--- Auto-generated from DedicatedServer
--- Auto-generated from BarotraumaCore
--- Namespace: Barotrauma

---@class CS.Barotrauma.PosInfo
---@field AngularVelocity number | nil
---@field LinearVelocity CS.Microsoft.Xna.Framework.Vector2
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field Rotation number | nil
---@field ID integer
---@field Timestamp number
---@overload fun(pos: CS.Microsoft.Xna.Framework.Vector2, rotation: (number | nil), linearVelocity: CS.Microsoft.Xna.Framework.Vector2, angularVelocity: (number | nil), time: number): CS.Barotrauma.PosInfo
---@overload fun(pos: CS.Microsoft.Xna.Framework.Vector2, rotation: (number | nil), linearVelocity: CS.Microsoft.Xna.Framework.Vector2, angularVelocity: (number | nil), ID: integer): CS.Barotrauma.PosInfo
---@overload fun(pos: CS.Microsoft.Xna.Framework.Vector2, rotation: (number | nil), linearVelocity: CS.Microsoft.Xna.Framework.Vector2, angularVelocity: (number | nil), ID: integer, time: number): CS.Barotrauma.PosInfo
CS.Barotrauma.PosInfo = {}

function CS.Barotrauma.PosInfo.TransformInToOutside() end

---@param submarine CS.Barotrauma.Submarine
function CS.Barotrauma.PosInfo.TransformOutToInside(submarine) end

---@param posAmount CS.Microsoft.Xna.Framework.Vector2
---@param rotationAmount number
function CS.Barotrauma.PosInfo.Translate(posAmount, rotationAmount) end

---@class CS.Barotrauma.Prefab
---@field ContentPackage CS.Barotrauma.ContentPackage
---@field FilePath CS.Barotrauma.ContentPath
---@field ContentFile CS.Barotrauma.ContentFile
---@field Identifier CS.Barotrauma.Identifier
---@field Types fun(): CS.System.Type
---@field private potentialCallFromConstructor boolean
CS.Barotrauma.Prefab = {}

---@protected
---@param element CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.Prefab.DetermineIdentifier(element) end

function CS.Barotrauma.Prefab.DisallowCallFromConstructor() end

function CS.Barotrauma.Prefab.Dispose() end

---@class CS.Barotrauma.PrefabCollection<T>
--- AllPrefabs exposes all prefabs instead of just the active ones.
---@field AllPrefabs fun(): CS.System.Collections.Generic.KeyValuePair<CS.Barotrauma.Identifier, fun(): T>
---@field Keys fun(): CS.Barotrauma.Identifier
--- Method to be called when calling Add(T prefab, bool override). If provided, the method is called only if Add succeeds.
---@field private OnAdd fun(arg1: T, arg2: boolean)
--- Method to be called when calling AddOverrideFile(ContentFile file).
---@field private OnAddOverrideFile fun(obj: CS.Barotrauma.ContentFile)
--- Method to be called when calling Remove(T prefab). If provided, the method is called before success or failure can be determined within the body of Remove.
---@field private OnRemove fun(obj: T)
--- Method to be called when calling RemoveOverrideFile(ContentFile file).
---@field private OnRemoveOverrideFile fun(obj: CS.Barotrauma.ContentFile)
--- Method to be called when calling SortAll().
---@field private OnSort fun()
---@field private implementsVariants boolean
--- Collection of content files that override all previous prefabs i.e. anything set to load before these effectively doesn't exist
---@field private overrideFiles fun(): CS.Barotrauma.ContentFile
--- Dictionary containing all prefabs of the same type. Key is the identifier. Value is a list of prefabs that share the same identifier, where the first element is the "base" prefab, i.e. the only prefab that's loaded when override tags are not defined. This first element can be null, if only overrides are defined. The last element of the list is the prefab that is effectively used (hereby called "active prefab")
---@field private prefabs table<CS.Barotrauma.Identifier, fun(): T>
---@field private topMostOverrideFile CS.Barotrauma.ContentFile
---@field [CS.Barotrauma.Identifier] T
---@overload fun(): fun(): T
---@overload fun(onSort: (fun())): fun(): T
---@overload fun(onAdd: (fun(arg1: T, arg2: boolean)), onRemove: (fun(obj: T)), onSort: (fun()), onAddOverrideFile: (fun(obj: CS.Barotrauma.ContentFile)), onRemoveOverrideFile: (fun(obj: CS.Barotrauma.ContentFile))): fun(): T
CS.Barotrauma.PrefabCollection = {}

---@class CS.Barotrauma.PrefabSelector<T>
---@field ActivePrefab T
---@field BasePrefab T
---@field IsEmpty boolean
---@field private activePrefabInternal T
---@field private isEmptyInternal boolean
---@field private basePrefabInternal T
---@field private overrides T[]
---@field private rwl CS.System.Threading.ReaderWriterLockSlim
---@overload fun(): fun(): T
CS.Barotrauma.PrefabSelector = {}

--- Prefab that has a property serves as a deterministic hash of a prefab's identifier. This member is filled automatically by PrefabCollection.Add. Required for GetRandom to work on arbitrary Prefab enumerables, recommended for network synchronization.
---@class CS.Barotrauma.PrefabWithUintIdentifier: CS.Barotrauma.Prefab
---@field UintIdentifier integer
CS.Barotrauma.PrefabWithUintIdentifier = {}

---@class CS.Barotrauma.PreferredContainer
---@field AllowTransfersHere boolean
---@field Amount integer
---@field CampaignOnly boolean
---@field MaxAmount integer
---@field MaxCondition number
---@field MaxLevelDifficulty number
---@field MinAmount integer
---@field MinCondition number
---@field MinLevelDifficulty number
---@field NotCampaign boolean
---@field NotPvP boolean
---@field Primary fun(): CS.Barotrauma.Identifier
---@field Secondary fun(): CS.Barotrauma.Identifier
---@field SpawnProbability number
---@field TransferOnlyOnePerContainer boolean
---@overload fun(element: CS.System.Xml.Linq.XElement): CS.Barotrauma.PreferredContainer
CS.Barotrauma.PreferredContainer = {}

---@class CS.Barotrauma.PriceInfo
--- The cost of item when sold by the store. Higher modifier means the item costs more to buy from the store.
---@field BuyingPriceMultiplier number
---@field CanBeBought boolean
--- Can the item be a Daily Special or a Requested Good
---@field CanBeSpecial boolean
---@field DisplayNonEmpty boolean
--- Is the total number of the item the store can sell limited (see LifetimeAvailable)?
---@field HasLifetimeLimit boolean
--- Total number of the item the store will ever sell (add to the world). The store stocks up to MaxAvailableAmount of the item at a time and restocks it only until it has sold this many in total, after which the item is gone from the store for good. Items sold back to the store do return to its supply. A value of -1 means no limit, which is the default.
---@field LifetimeAvailable integer
--- Maximum number of items available at a given store. Defaults to 20% more than the minimum amount.
---@field MaxAvailableAmount integer
--- Minimum number of items available at a given store
---@field MinAvailableAmount integer
--- The item isn't available in stores unless the level's difficulty is above this value
---@field MinLevelDifficulty integer
--- Minimum reputation needed to buy the item (Key = faction ID, Value = min rep)
---@field MinReputation fun(): CS.System.Collections.Generic.KeyValuePair<CS.Barotrauma.Identifier, number>
---@field Price integer
--- If set, the item is only available in outposts with this faction.
---@field RequiredFaction CS.Barotrauma.Identifier
---@field RequiresUnlock boolean
---@field StoreIdentifier CS.Barotrauma.Identifier
---@field private minReputation table<CS.Barotrauma.Identifier, number>
--- Default maximum amount when no MaxAvailableAmount is defined.
---@field private DefaultMaxAmount integer
--- Default minimum amount when no MinAvailableAmount is defined.
---@field private DefaultMinAmount integer
---@field private NoLifetimeLimit integer
---@overload fun(element: CS.System.Xml.Linq.XElement): CS.Barotrauma.PriceInfo
---@overload fun(price: integer, canBeBought: boolean, minAmount?: integer, maxAmount?: integer, canBeSpecial?: boolean, minLevelDifficulty?: integer, buyingPriceMultiplier?: number, displayNonEmpty?: boolean, requiresUnlock?: boolean, storeIdentifier: string, lifetimeAvailable?: integer): CS.Barotrauma.PriceInfo
CS.Barotrauma.PriceInfo = {}

---@param element CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.PriceInfo[]
---@return CS.Barotrauma.PriceInfo
function CS.Barotrauma.PriceInfo.CreatePriceInfos(element) end

---@private
---@param element CS.System.Xml.Linq.XElement
---@param defaultValue? integer
---@return integer
function CS.Barotrauma.PriceInfo.GetLifetimeAvailable(element, defaultValue) end

---@private
---@param element CS.System.Xml.Linq.XElement
---@param defaultValue integer
---@return integer
function CS.Barotrauma.PriceInfo.GetMaxAmount(element, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@return string
function CS.Barotrauma.PriceInfo.GetMaxAmountString(element) end

---@private
---@param element CS.System.Xml.Linq.XElement
---@param defaultValue integer
---@return integer
function CS.Barotrauma.PriceInfo.GetMinAmount(element, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@return string
function CS.Barotrauma.PriceInfo.GetMinAmountString(element) end

---@param element CS.System.Xml.Linq.XElement
---@param defaultValue? integer
---@return integer
function CS.Barotrauma.PriceInfo.GetMinLevelDifficulty(element, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@param defaultValue? boolean
---@return boolean
function CS.Barotrauma.PriceInfo.GetSold(element, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@param defaultValue? string
---@return string
function CS.Barotrauma.PriceInfo.GetStoreIdentifier(element, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@return boolean
function CS.Barotrauma.PriceInfo.HasMaxAmountDefined(element) end

---@param element CS.System.Xml.Linq.XElement
---@return boolean
function CS.Barotrauma.PriceInfo.HasMinAmountDefined(element) end

---@param element CS.System.Xml.Linq.XElement
---@return boolean
function CS.Barotrauma.PriceInfo.HasSoldDefined(element) end

---@private
---@param priceInfoElement CS.System.Xml.Linq.XElement
function CS.Barotrauma.PriceInfo.LoadReputationRestrictions(priceInfoElement) end

--- Conditionals are used by some in-game mechanics to require one or more conditions to be met for those mechanics to be active. For example, some StatusEffects use Conditionals to only trigger if the affected character is alive.
---@class CS.Barotrauma.PropertyConditional
---@field private ComparisonOperatorIsNotEquals boolean
---@field AttributeName CS.Barotrauma.Identifier
---@field AttributeValue string
---@field AttributeValueAsTags CS.Barotrauma.Identifier[]
---@field ComparisonOperator CS.Barotrauma.PropertyConditional.ComparisonOperatorType
---@field FloatValue number | nil
--- When targeting item components, should we require them all to match the conditional or any (default).
---@field ItemComponentComparison CS.Barotrauma.PropertyConditional.LogicalOperatorType
--- If set to true, the conditionals defined by this element check against the items contained by the target. Only works with items.
---@field TargetContainedItem boolean
--- If set to true, the conditionals defined by this element check against the entity containing the target.
---@field TargetContainer boolean
--- If this and TargetContainer are set to true, the conditionals defined by this element check against the entity containing the target's container. For example, diving suits have a status effect that targets contained oxygen tanks, with a conditional that only passes if the locker containing the suit is powered.
---@field TargetGrandParent boolean
--- If set to the name of one of the target's ItemComponents, the conditionals defined by this element check against the properties of that component. Only works on items.
---@field TargetItemComponent string
--- If set to true, the conditionals defined by this element check against the attacking character instead of the attacked character. Only applies to a character's attacks and targeting parameters.
---@field TargetSelf boolean
---@field Type CS.Barotrauma.PropertyConditional.ConditionType
---@field private cachedHostilityValue CS.Barotrauma.WorldHostilityOption
---@overload fun(attributeName: CS.Barotrauma.Identifier, comparisonOperator: CS.Barotrauma.PropertyConditional.ComparisonOperatorType, attributeValue: string, targetItemComponent: string, itemComponentComparison: CS.Barotrauma.PropertyConditional.LogicalOperatorType, targetSelf: boolean, targetContainer: boolean, targetGrandParent: boolean, targetContainedItem: boolean, conditionType: CS.Barotrauma.PropertyConditional.ConditionType): CS.Barotrauma.PropertyConditional
CS.Barotrauma.PropertyConditional = {}

---@param conditionalTarget CS.Barotrauma.ISerializableEntity
---@param conditionals fun(): CS.Barotrauma.PropertyConditional
---@param logicalOperator CS.Barotrauma.PropertyConditional.LogicalOperatorType
---@return boolean
function CS.Barotrauma.PropertyConditional.CheckConditionals(conditionalTarget, conditionals, logicalOperator) end

---@private
---@param predicate fun(arg: CS.Barotrauma.Identifier): boolean
---@return boolean
function CS.Barotrauma.PropertyConditional.CheckMatchingTags(predicate) end

---@private
---@param target CS.Barotrauma.ISerializableEntity
---@return boolean
function CS.Barotrauma.PropertyConditional.CheckOnlyEquality(target) end

---@param val1 number
---@param val2 number
---@param op CS.Barotrauma.PropertyConditional.ComparisonOperatorType
---@return boolean
function CS.Barotrauma.PropertyConditional.CompareFloat(val1, val2, op) end

---@param str string
---@return CS.System.ValueTuple<CS.Barotrauma.PropertyConditional.ComparisonOperatorType, string>
function CS.Barotrauma.PropertyConditional.ExtractComparisonOperatorFromConditionString(str) end

---@param element CS.Barotrauma.ContentXElement
---@param predicate fun(obj: CS.System.Xml.Linq.XAttribute): boolean
---@return fun(): CS.Barotrauma.PropertyConditional
function CS.Barotrauma.PropertyConditional.FromXElement(element, predicate) end

---@param op string
---@return CS.Barotrauma.PropertyConditional.ComparisonOperatorType
function CS.Barotrauma.PropertyConditional.GetComparisonOperatorType(op) end

---@private
---@param attribute CS.System.Xml.Linq.XAttribute
---@return boolean
function CS.Barotrauma.PropertyConditional.IsValid(attribute) end

---@param element CS.Barotrauma.ContentXElement
---@param defaultOperatorType? CS.Barotrauma.PropertyConditional.LogicalOperatorType
---@return CS.Barotrauma.PropertyConditional.LogicalComparison
function CS.Barotrauma.PropertyConditional.LoadConditionals(element, defaultOperatorType) end

---@param target CS.Barotrauma.ISerializableEntity
---@return boolean
function CS.Barotrauma.PropertyConditional.Matches(target) end

---@private
---@param target CS.Barotrauma.ISerializableEntity
---@return boolean
function CS.Barotrauma.PropertyConditional.MatchesContained(target) end

---@private
---@param target CS.Barotrauma.ISerializableEntity
---@return boolean
function CS.Barotrauma.PropertyConditional.MatchesDirect(target) end

---@private
---@param testedValue number
---@return boolean
function CS.Barotrauma.PropertyConditional.NumberMatchesRequirement(testedValue) end

---@private
---@param target CS.Barotrauma.ISerializableEntity
---@param property CS.Barotrauma.SerializableProperty
---@return boolean
function CS.Barotrauma.PropertyConditional.PropertyMatchesRequirement(target, property) end

---@private
---@param matches integer
---@return boolean
function CS.Barotrauma.PropertyConditional.SufficientTagMatches(matches) end

---@param targetTag CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.PropertyConditional.TargetTagMatchesTagCondition(targetTag) end

---@generic T
---@param generic0 userdata
---@param leftValue T
---@param rightValue T
---@param comparisonOperator CS.Barotrauma.PropertyConditional.ComparisonOperatorType
---@return boolean
function CS.Barotrauma.PropertyConditional.Compare(generic0, leftValue, rightValue, comparisonOperator) end

---@enum CS.Barotrauma.PropertyConditional.ComparisonOperatorType
CS.Barotrauma.PropertyConditional.ComparisonOperatorType = {
    None = 0,
    Equals = 1,
    NotEquals = 2,
    LessThan = 3,
    LessThanEquals = 4,
    GreaterThan = 5,
    GreaterThanEquals = 6,
}

---@enum CS.Barotrauma.PropertyConditional.ConditionType
CS.Barotrauma.PropertyConditional.ConditionType = {
    PropertyValueOrAffliction = 0,
    SkillRequirement = 1,
    Name = 2,
    SpeciesName = 3,
    SpeciesGroup = 4,
    HasTag = 5,
    HasStatusTag = 6,
    HasSpecifierTag = 7,
    EntityType = 8,
    LimbType = 9,
    WorldHostility = 10,
    LevelDifficulty = 11,
}

---@class CS.Barotrauma.PropertyConditional.LogicalComparison
---@field Conditionals CS.Barotrauma.PropertyConditional[]
---@field LogicalOperator CS.Barotrauma.PropertyConditional.LogicalOperatorType
---@overload fun(conditionals: (fun(): CS.Barotrauma.PropertyConditional), logicalOperator: CS.Barotrauma.PropertyConditional.LogicalOperatorType): CS.Barotrauma.PropertyConditional.LogicalComparison
CS.Barotrauma.PropertyConditional.LogicalComparison = {}

---@enum CS.Barotrauma.PropertyConditional.LogicalOperatorType
CS.Barotrauma.PropertyConditional.LogicalOperatorType = {
    And = 0,
    Or = 1,
}

---@class CS.Barotrauma.PropertyReference
---@field OriginalValue any
---@field private Multiplier string
---@field Name CS.Barotrauma.Identifier
---@field private upgrade CS.Barotrauma.Upgrade
---@field private prefixCharacters string[]
---@overload fun(name: CS.Barotrauma.Identifier, multiplier: string, upgrade: CS.Barotrauma.Upgrade): CS.Barotrauma.PropertyReference
CS.Barotrauma.PropertyReference = {}

--- Recursively apply a percentage to a value certain amount of times
---@private
---@param value number
---@param amount number
---@param times integer
---@return number
function CS.Barotrauma.PropertyReference.ApplyPercentage(value, amount, times) end

--- Sets the OriginalValue to a value stored in the save XML element
---@param savedElement CS.System.Xml.Linq.XElement
function CS.Barotrauma.PropertyReference.ApplySavedValue(savedElement) end

--- Calculate the new value of the property
---@param level integer
---@return any
---@overload fun(value: number, level: integer, multiplier: string): number
function CS.Barotrauma.PropertyReference.CalculateUpgrade(level) end

---@private
---@param multiplier string
---@param value number
---@param level integer
---@return number
function CS.Barotrauma.PropertyReference.CalculateUpgradeFloat(multiplier, value, level) end

---@param attributes fun(): CS.System.Xml.Linq.XAttribute
---@param upgrade CS.Barotrauma.Upgrade
---@return CS.Barotrauma.PropertyReference[]
function CS.Barotrauma.PropertyReference.ParseAttributes(attributes, upgrade) end

---@private
---@param multiplier string
---@param originalValue any
---@return number
function CS.Barotrauma.PropertyReference.ParseValue(multiplier, originalValue) end

---@param value any
function CS.Barotrauma.PropertyReference.SetOriginalValue(value) end

---@class CS.Barotrauma.PurchasedItem
--- Should the items be given to the buyer immediately, as opposed to spawning them in the sub the next round?
---@field DeliverImmediately boolean
---@field IsStoreComponentEnabled boolean | nil
---@field ItemPrefab CS.Barotrauma.ItemPrefab
---@field ItemPrefabIdentifier CS.Barotrauma.Identifier
---@field Quantity integer
---@field BuyerCharacterInfoIdentifier integer
---@field Delivered boolean
---@overload fun(itemPrefab: CS.Barotrauma.ItemPrefab, quantity: integer, buyerCharacterInfoId: integer): CS.Barotrauma.PurchasedItem
---@overload fun(itemPrefab: CS.Barotrauma.ItemPrefab, quantity: integer, buyer: CS.Barotrauma.Networking.Client): CS.Barotrauma.PurchasedItem
---@overload fun(itemPrefabId: CS.Barotrauma.Identifier, quantity: integer, buyer: CS.Barotrauma.Networking.Client): CS.Barotrauma.PurchasedItem
CS.Barotrauma.PurchasedItem = {}

---@return string
function CS.Barotrauma.PurchasedItem.ToString() end

--- A record so that swaps have value equality: swaps read from network messages are new instances, and must still compare equal to the ones in PurchasedItemSwaps.
---@class CS.Barotrauma.PurchasedItemSwap
---@field ItemToInstall CS.Barotrauma.ItemPrefab
---@field ItemToRemove CS.Barotrauma.Item
---@overload fun(original: CS.Barotrauma.PurchasedItemSwap): CS.Barotrauma.PurchasedItemSwap
---@overload fun(itemToRemove: CS.Barotrauma.Item, itemToInstall: CS.Barotrauma.ItemPrefab): CS.Barotrauma.PurchasedItemSwap
CS.Barotrauma.PurchasedItemSwap = {}

---@class CS.Barotrauma.PurchasedUpgrade
---@field Category CS.Barotrauma.UpgradeCategory
---@field Level integer
---@field Prefab CS.Barotrauma.UpgradePrefab
---@overload fun(upgradePrefab: CS.Barotrauma.UpgradePrefab, category: CS.Barotrauma.UpgradeCategory, level?: integer): CS.Barotrauma.PurchasedUpgrade
CS.Barotrauma.PurchasedUpgrade = {}

---@return nil
---@return CS.Barotrauma.UpgradePrefab
---@return CS.Barotrauma.UpgradeCategory
---@return integer
function CS.Barotrauma.PurchasedUpgrade.Deconstruct() end

---@class CS.Barotrauma.PvPMode: CS.Barotrauma.MissionMode
---@overload fun(preset: CS.Barotrauma.GameModePreset, missionPrefabs: (fun(): CS.Barotrauma.MissionPrefab)): CS.Barotrauma.PvPMode
---@overload fun(preset: CS.Barotrauma.GameModePreset, missionTypes: (fun(): CS.Barotrauma.Identifier), seed: string): CS.Barotrauma.PvPMode
CS.Barotrauma.PvPMode = {}

---@enum CS.Barotrauma.PvpTeamSelectionMode
CS.Barotrauma.PvpTeamSelectionMode = {
    PlayerPreference = 0,
    PlayerChoice = 1,
}

---@class CS.Barotrauma.Quad2D
---@field A CS.Microsoft.Xna.Framework.Vector2
---@field B CS.Microsoft.Xna.Framework.Vector2
---@field BoundingAxisAlignedRectangle CS.Microsoft.Xna.Framework.RectangleF
---@field C CS.Microsoft.Xna.Framework.Vector2
---@field Centroid CS.Microsoft.Xna.Framework.Vector2
---@field D CS.Microsoft.Xna.Framework.Vector2
---@overload fun(A: CS.Microsoft.Xna.Framework.Vector2, B: CS.Microsoft.Xna.Framework.Vector2, C: CS.Microsoft.Xna.Framework.Vector2, D: CS.Microsoft.Xna.Framework.Vector2): CS.Barotrauma.Quad2D
CS.Barotrauma.Quad2D = {}

---@param point CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Barotrauma.Quad2D.Contains(point) end

---@param rectangle CS.Microsoft.Xna.Framework.RectangleF
---@return CS.Barotrauma.Quad2D
function CS.Barotrauma.Quad2D.FromRectangle(rectangle) end

---@param rectangle CS.Microsoft.Xna.Framework.RectangleF
---@return CS.Barotrauma.Quad2D
function CS.Barotrauma.Quad2D.FromSubmarineRectangle(rectangle) end

---@param other CS.Barotrauma.Quad2D
---@return boolean
function CS.Barotrauma.Quad2D.Intersects(other) end

---@param radians number
---@return CS.Barotrauma.Quad2D
function CS.Barotrauma.Quad2D.Rotated(radians) end

--- parameter 'outputSpan' is a ref struct and cannot be passed from Lua
---@return boolean
function CS.Barotrauma.Quad2D.TryGetEdges() end

---@class CS.Barotrauma.QualityExtensions
CS.Barotrauma.QualityExtensions = {}

---@param quality CS.Barotrauma.Items.Components.Quality
---@param statType CS.Barotrauma.Items.Components.Quality.StatType
---@param value number
function CS.Barotrauma.QualityExtensions.SetValue(quality, statType, value) end

---@class CS.Barotrauma.Radiation
---@field Amount number
---@field Enabled boolean
---@field Name string
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field Map CS.Barotrauma.Map
---@field Params CS.Barotrauma.RadiationParams
---@field private increasedAmount number
---@field private lastIncrease number
---@field private radiationTimer number
---@overload fun(map: CS.Barotrauma.Map, radiationParams: CS.Barotrauma.RadiationParams, element: CS.System.Xml.Linq.XElement): CS.Barotrauma.Radiation
CS.Barotrauma.Radiation = {}

---@param location CS.Barotrauma.Location
---@return number
---@overload fun(pos: CS.Microsoft.Xna.Framework.Vector2): number
---@overload fun(entity: CS.Barotrauma.Entity): number
function CS.Barotrauma.Radiation.DepthInRadiation(location) end

---@param amount number
function CS.Barotrauma.Radiation.IncreaseRadiation(amount) end

--- Advances the progress of the radiation.
---@param steps? number
function CS.Barotrauma.Radiation.OnStep(steps) end

---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.Radiation.Save() end

---@param deltaTime number
function CS.Barotrauma.Radiation.UpdateRadiation(deltaTime) end

---@class CS.Barotrauma.RadiationParams
---@field AnimationSpeed number
---@field BorderAnimationSpeed number
---@field CriticalRadiationThreshold integer
---@field MaxRadiation number
---@field MinimumOutpostAmount integer
---@field Name string
---@field RadiationAreaColor CS.Microsoft.Xna.Framework.Color
---@field RadiationBorderTint CS.Microsoft.Xna.Framework.Color
---@field RadiationDamageAmount number
---@field RadiationDamageDelay number
---@field RadiationEffectMultipliedPerPixelDistance number
---@field RadiationStep number
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field StartingRadiation number
---@overload fun(element: CS.System.Xml.Linq.XElement): CS.Barotrauma.RadiationParams
CS.Barotrauma.RadiationParams = {}

---@class CS.Barotrauma.Ragdoll
--- Controls the sleeping state of this character
---@field BodyInRest boolean
---@field CanEnterSubmarine CS.Barotrauma.CanEnterSubmarine
---@field Character CS.Barotrauma.Character
---@field Collider CS.Barotrauma.PhysicsBody
--- When the character is alive/conscious, the collider drives the character's movement and is used to sync the character's position in MP. When unconscious, the ragdoll controls the movement and the collider just sticks to the main limb.
---@field ColliderControlsMovement boolean
--- In sim units. Joint scale applied.
---@field ColliderHeightFromFloor number
---@field ColliderIndex integer
---@field CurrentHull CS.Barotrauma.Hull
---@field Dir number
---@field Direction CS.Barotrauma.Direction
---@field Draggable boolean
---@field FloorY number
---@field Frozen boolean
--- Number of functional hands the character has, natural or prosthetic, doesn't matter as long as it works as a hand.
---@field FunctionalHandCount integer
---@field HasMultipleLimbsOfSameType boolean
---@field HeadAngle number | nil
---@field HeadInWater boolean
---@field HeadPosition number | nil
---@field IgnorePlatforms boolean
---@field ImpactTolerance number
---@field InWater boolean
---@field Invalid boolean
--- Has someone attached to the character with a rope?
---@field IsDraggedWithRope boolean
---@field IsFlipped boolean
---@field IsFlyingWithItem boolean
--- Is hanging to something with a rope, so that can reel towards it. Currently only possible in water.
---@field IsHangingWithRope boolean
--- Is attached to something with a rope.
---@field IsHoldingToRope boolean
---@field IsStuck boolean
---@field LimbBodies fun(): CS.FarseerPhysics.Dynamics.Body
---@field Limbs CS.Barotrauma.Limb[]
---@field MainLimb CS.Barotrauma.Limb
---@field Mass number
---@field OnGround boolean
---@field RagdollParams CS.Barotrauma.RagdollParams
---@field SimplePhysicsEnabled boolean
---@field TargetMovement CS.Microsoft.Xna.Framework.Vector2
---@field TorsoAngle number | nil
---@field TorsoPosition number | nil
---@field WorldPosition CS.Microsoft.Xna.Framework.Vector2
---@field private BodyInRestDelay number
---@field LimbJoints CS.Barotrauma.LimbJoint[]
---@field Stairs CS.Barotrauma.Structure
---@field TargetDir CS.Barotrauma.Direction
---@field private accessRemovedCharacterErrorShown boolean
--- How long has the ragdoll stayed motionless
---@field private bodyInRestTimer number
---@field protected character CS.Barotrauma.Character
---@field private checkedJoints fun(): CS.Barotrauma.LimbJoint
---@field protected collider CS.Barotrauma.PhysicsBody[]
---@field protected colliderIndex integer
---@field private collisionsDisabled boolean
---@field private connectedLimbs fun(): CS.Barotrauma.Limb
---@field protected currentHull CS.Barotrauma.Hull
---@field protected dir CS.Barotrauma.Direction
---@field protected floorFixture CS.FarseerPhysics.Dynamics.Fixture
---@field protected floorNormal CS.Microsoft.Xna.Framework.Vector2
---@field protected floorY number
---@field private floorYCheckTimer number
---@field private flowForceTolerance number
---@field private flowStunTolerance number
---@field forceNotStanding boolean
---@field forceStanding boolean
---@field private frozen boolean
---@field protected headInWater boolean
---@field private impactQueue fun(): CS.Barotrauma.Ragdoll.Impact
---@field private impactTolerance number | nil
---@field protected inWater boolean
---@field private lastFloorCheckIgnorePlatforms boolean
---@field private lastFloorCheckIgnoreStairs boolean
---@field private lastFloorCheckPos CS.Microsoft.Xna.Framework.Vector2
---@field private lastFlyingTime number
---@field private lastObstacleRayCastTime number
---@field protected levitatingCollider boolean
---@field private limbBodies CS.FarseerPhysics.Dynamics.Body[]
---@field private limbDictionary table<CS.Barotrauma.LimbType, CS.Barotrauma.Limb>
---@field private limbs CS.Barotrauma.Limb[]
---@field movement CS.Microsoft.Xna.Framework.Vector2
---@field protected onGround boolean
---@field protected overrideTargetMovement CS.Microsoft.Xna.Framework.Vector2 | nil
---@field private prevCollisionCategory CS.FarseerPhysics.Dynamics.Category
---@field protected shouldBeDraggedWithRope boolean
---@field protected shouldHangWithRope boolean
---@field protected shouldHoldToRope boolean
---@field private simplePhysicsEnabled boolean
---@field private splashSoundTimer number
---@field protected standOnFloorY number
---@field protected strongestImpact number
---@field protected surfaceY number
---@field protected targetMovement CS.Microsoft.Xna.Framework.Vector2
---@field private validityResets integer
---@field private FloorYStaleTime number
--- When enabled, all characters are forced to stay in the SimplePhysicsEnabled. Useful for debugging.
---@field ForceSimplePhysics boolean
---@field private ImpactDamageMultiplayer number
---@field MAX_SPEED number
--- Maximum damage per impact (0.1 = 10% of the character's maximum health)
---@field private MaxImpactDamage number
---@field private list CS.Barotrauma.Ragdoll[]
CS.Barotrauma.Ragdoll = {}

---@param jointParams CS.Barotrauma.RagdollParams.JointParams
function CS.Barotrauma.Ragdoll.AddJoint(jointParams) end

---@protected
---@param limbParams CS.Barotrauma.RagdollParams.LimbParams
---@overload fun(limb: CS.Barotrauma.Limb)
function CS.Barotrauma.Ragdoll.AddLimb(limbParams) end

---@private
---@param f1 CS.FarseerPhysics.Dynamics.Fixture
---@param f2 CS.FarseerPhysics.Dynamics.Fixture
---@param worldNormal CS.Microsoft.Xna.Framework.Vector2
---@param impactPos CS.Microsoft.Xna.Framework.Vector2
---@param velocity CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Ragdoll.ApplyImpact(f1, f2, worldNormal, impactPos, velocity) end

---@private
---@param deltaTime number
function CS.Barotrauma.Ragdoll.CheckBodyInRest(deltaTime) end

---@protected
function CS.Barotrauma.Ragdoll.CheckDistFromCollider() end

---@private
---@return boolean
---@overload fun(body: CS.Barotrauma.PhysicsBody): boolean
function CS.Barotrauma.Ragdoll.CheckValidity() end

---@protected
function CS.Barotrauma.Ragdoll.CreateColliders() end

---@protected
function CS.Barotrauma.Ragdoll.CreateJoints() end

---@protected
function CS.Barotrauma.Ragdoll.CreateLimbs() end

function CS.Barotrauma.Ragdoll.DragWithRope() end

---@return CS.Barotrauma.Limb
function CS.Barotrauma.Ragdoll.FindHighestLimb() end

---@param worldPosition CS.Microsoft.Xna.Framework.Vector2 | nil
---@param setSubmarine? boolean
---@param setInWater? boolean
function CS.Barotrauma.Ragdoll.FindHull(worldPosition, setSubmarine, setInWater) end

---@return CS.Barotrauma.Limb
function CS.Barotrauma.Ragdoll.FindLowestLimb() end

function CS.Barotrauma.Ragdoll.Flip() end

function CS.Barotrauma.Ragdoll.ForceRefreshFloorY() end

--- Returns the physics bodies of all the limbs and all the colliders of the ragdoll (not just the active collider, e.g. both standing and crouching colliders of humans). Server-side, the limbs' lag-compensated bodies are included too. Useful e.g. for making projectiles and raycasts ignore the character.
---@param includeSeveredLimbs? boolean
---@return fun(): CS.FarseerPhysics.Dynamics.Body
function CS.Barotrauma.Ragdoll.GetAllPhysicsBodies(includeSeveredLimbs) end

---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Ragdoll.GetCenterOfMass() end

---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Ragdoll.GetColliderBottom() end

--- Finds all the limbs connected to the specified limb by unsevered joints. For example, if a character's entire arm was severed, calling this method on the hand would return the hand, forearm and upper arm.
---@param limb CS.Barotrauma.Limb
---@return fun(): CS.Barotrauma.Limb
---@overload fun(connectedLimbs: (fun(): CS.Barotrauma.Limb), checkedJoints: (fun(): CS.Barotrauma.LimbJoint), limb: CS.Barotrauma.Limb, ignoreSeverance?: boolean)
function CS.Barotrauma.Ragdoll.GetConnectedLimbs(limb) end

--- Finds all the limbs connected to the specified limb, that are further away from the main limb. For example, if this was called on the right upper arm, it would return the right hand, forearm and upper arm.
---@param limb CS.Barotrauma.Limb
---@return CS.Barotrauma.Limb[]
function CS.Barotrauma.Ragdoll.GetConnectedLimbsFurtherFromMainLimb(limb) end

---@private
---@param simPosition CS.Microsoft.Xna.Framework.Vector2
---@param ignoreStairs? boolean
---@return number
function CS.Barotrauma.Ragdoll.GetFloorY(simPosition, ignoreStairs) end

---@param impact number
---@param impactTolerance number | nil
---@return number
function CS.Barotrauma.Ragdoll.GetImpactDamage(impact, impactTolerance) end

--- Note that if there are multiple limbs of the same type, only the first (valid) limb is returned.
---@param limbType CS.Barotrauma.LimbType
---@param excludeSevered? boolean
---@param excludeLimbsWithSecondaryType? boolean
---@param useSecondaryType? boolean
---@return CS.Barotrauma.Limb
function CS.Barotrauma.Ragdoll.GetLimb(limbType, excludeSevered, excludeLimbsWithSecondaryType, useSecondaryType) end

---@param mouthLimb CS.Barotrauma.Limb
---@return CS.Microsoft.Xna.Framework.Vector2 | nil
function CS.Barotrauma.Ragdoll.GetMouthPosition(mouthLimb) end

--- Get the position of the surface of water at the position of the character, in display units (taking into account connected hulls above the hull the character is in)
---@return number
function CS.Barotrauma.Ragdoll.GetSurfaceY() end

--- Get the position of the surface of water and the ceiling (= upper edge of the hull) at the position of the character, in display units (taking into account connected hulls above the hull the character is in).
---@private
---@return CS.System.ValueTuple<number, number>
function CS.Barotrauma.Ragdoll.GetWaterSurfaceAndCeilingY() end

function CS.Barotrauma.Ragdoll.HangWithRope() end

--- Returns true if the limb of the given type exists and is not severed.
---@param limbType CS.Barotrauma.LimbType
---@param acceptProsthetics? boolean
---@return boolean
function CS.Barotrauma.Ragdoll.HasFunctionalLimb(limbType, acceptProsthetics) end

--- Returns true if the natural limb of the given type is still intact: present, not severed, and not replaced by a prosthesis.
---@param limbType CS.Barotrauma.LimbType
---@return boolean
function CS.Barotrauma.Ragdoll.HasIntactLimb(limbType) end

---@param limbType CS.Barotrauma.LimbType
---@param duration? number
---@param ignoreCollisions? boolean
function CS.Barotrauma.Ragdoll.HideAndDisable(limbType, duration, ignoreCollisions) end

function CS.Barotrauma.Ragdoll.HoldToRope() end

---@protected
function CS.Barotrauma.Ragdoll.LogAccessedRemovedCharacterError() end

---@param limb CS.Barotrauma.Limb
---@param pos CS.Microsoft.Xna.Framework.Vector2
---@param amount number
---@param pullFromCenter? boolean
function CS.Barotrauma.Ragdoll.MoveLimb(limb, pos, amount, pullFromCenter) end

---@param f1 CS.FarseerPhysics.Dynamics.Fixture
---@param f2 CS.FarseerPhysics.Dynamics.Fixture
---@param contact CS.FarseerPhysics.Dynamics.Contacts.Contact
---@return boolean
function CS.Barotrauma.Ragdoll.OnLimbCollision(f1, f2, contact) end

---@private
function CS.Barotrauma.Ragdoll.PreventOutsideCollision() end

--- Call this to create the ragdoll from the RagdollParams.
---@param ragdollParams CS.Barotrauma.RagdollParams
function CS.Barotrauma.Ragdoll.Recreate(ragdollParams) end

---@private
---@param deltaTime number
---@param ignoreStairs? boolean
function CS.Barotrauma.Ragdoll.RefreshFloorY(deltaTime, ignoreStairs) end

function CS.Barotrauma.Ragdoll.ReleaseStuckLimbs() end

function CS.Barotrauma.Ragdoll.Remove() end

function CS.Barotrauma.Ragdoll.RemoveAll() end

---@param limb CS.Barotrauma.Limb
function CS.Barotrauma.Ragdoll.RemoveLimb(limb) end

--- Resets the current joint values to the serialized joint params.
function CS.Barotrauma.Ragdoll.ResetJoints() end

--- Resets the position of the limb so it's in a neutral position and rotation relative to the joint. For example, setting the forearm to extend out from the elbow joint, midway between the rotation limits of the joint.
---@param joint CS.Barotrauma.LimbJoint
---@param limb CS.Barotrauma.Limb
function CS.Barotrauma.Ragdoll.ResetLimbPositionRelativeToJoint(joint, limb) end

--- Resets the current limb values to the serialized limb params.
function CS.Barotrauma.Ragdoll.ResetLimbs() end

---@param condition fun(arg: CS.Barotrauma.Limb): boolean
function CS.Barotrauma.Ragdoll.ResetPullJoints(condition) end

--- Resets the serializable data to the currently selected ragdoll params. Always loads the xml stored on the disk.
function CS.Barotrauma.Ragdoll.ResetRagdoll() end

function CS.Barotrauma.Ragdoll.RestoreTemporarilyDisabled() end

--- Saves all serializable data in the currently selected ragdoll params. This method should properly handle character flipping.
---@param fileNameWithoutExtension string
function CS.Barotrauma.Ragdoll.SaveRagdoll(fileNameWithoutExtension) end

---@private
function CS.Barotrauma.Ragdoll.SetInitialLimbPositions() end

---@param simPosition CS.Microsoft.Xna.Framework.Vector2
---@param lerp? boolean
---@param ignorePlatforms? boolean
---@param forceMainLimbToCollider? boolean
---@param moveLatchers? boolean
function CS.Barotrauma.Ragdoll.SetPosition(simPosition, lerp, ignorePlatforms, forceMainLimbToCollider, moveLatchers) end

---@param limbJoint CS.Barotrauma.LimbJoint
---@param showHints? boolean
---@param disableSeverEffects? boolean
---@param dropProstheses? boolean
---@return boolean
function CS.Barotrauma.Ragdoll.SeverLimbJoint(limbJoint, showHints, disableSeverEffects, dropProstheses) end

---@protected
function CS.Barotrauma.Ragdoll.StopGettingDraggedWithRope() end

---@protected
function CS.Barotrauma.Ragdoll.StopHangingWithRope() end

---@protected
function CS.Barotrauma.Ragdoll.StopHoldingToRope() end

---@param limb CS.Barotrauma.Limb
function CS.Barotrauma.Ragdoll.SubtractMass(limb) end

---@param moveAmount CS.Microsoft.Xna.Framework.Vector2
---@param velocityChange CS.Microsoft.Xna.Framework.Vector2
---@param detachProjectiles? boolean
function CS.Barotrauma.Ragdoll.Teleport(moveAmount, velocityChange, detachProjectiles) end

---@param index integer
---@return boolean
---@return CS.Barotrauma.PhysicsBody
function CS.Barotrauma.Ragdoll.TryGetCollider(index) end

---@protected
---@param limb CS.Barotrauma.Limb
---@param original CS.Microsoft.Xna.Framework.Vector2
---@param simPosition CS.Microsoft.Xna.Framework.Vector2
---@param rotation number
---@param lerp? boolean
---@param ignorePlatforms? boolean
function CS.Barotrauma.Ragdoll.TrySetLimbPosition(limb, original, simPosition, rotation, lerp, ignorePlatforms) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Ragdoll.UpdateAll(deltaTime, cam) end

---@private
function CS.Barotrauma.Ragdoll.UpdateCollisionCategories() end

---@private
---@param deltaTime number
function CS.Barotrauma.Ragdoll.UpdateHullFlowForces(deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.Ragdoll.UpdateNetPlayerPosition(deltaTime) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Ragdoll.UpdateRagdoll(deltaTime, cam) end

--- Update the logic that needs to run when the ragdoll is what controls the character's movement instead of the collider ColliderControlsMovement (making the collider stick to the ragdoll's main limb).
---@protected
function CS.Barotrauma.Ragdoll.UpdateRagdollControlsMovement() end

---@class CS.Barotrauma.Ragdoll.Impact
---@field F1 CS.FarseerPhysics.Dynamics.Fixture
---@field F2 CS.FarseerPhysics.Dynamics.Fixture
---@field ImpactPos CS.Microsoft.Xna.Framework.Vector2
---@field LocalNormal CS.Microsoft.Xna.Framework.Vector2
---@field Velocity CS.Microsoft.Xna.Framework.Vector2
---@field WorldNormal CS.Microsoft.Xna.Framework.Vector2
---@overload fun(f1: CS.FarseerPhysics.Dynamics.Fixture, f2: CS.FarseerPhysics.Dynamics.Fixture, contact: CS.FarseerPhysics.Dynamics.Contacts.Contact, velocity: CS.Microsoft.Xna.Framework.Vector2): CS.Barotrauma.Ragdoll.Impact
CS.Barotrauma.Ragdoll.Impact = {}

---@class CS.Barotrauma.RagdollParams: CS.Barotrauma.EditableParams
---@field CanEnterSubmarine CS.Barotrauma.CanEnterSubmarine
---@field CanWalk boolean
---@field ColliderHeightFromFloor number
---@field Colliders CS.Barotrauma.RagdollParams.ColliderParams[]
---@field Color CS.Microsoft.Xna.Framework.Color
---@field Draggable boolean
---@field ImpactTolerance number
---@field IsSpritesheetOrientationHorizontal boolean
---@field JointScale number
---@field Joints CS.Barotrauma.RagdollParams.JointParams[]
---@field LimbScale number
---@field Limbs CS.Barotrauma.RagdollParams.LimbParams[]
---@field MainLimb CS.Barotrauma.LimbType
---@field Memento CS.Barotrauma.Memento<CS.Barotrauma.RagdollParams>
--- Multiplies both the position and the size of the source rects. Used for scaling the textures when we cannot/don't want to touch the source rect definitions (e.g. on variants).
---@field SourceRectScale number
---@field SpeciesName CS.Barotrauma.Identifier
---@field SpritesheetOrientation number
---@field Texture string
--- Can be used for scaling the textures without having to readjust the entire ragdoll. Note that we'll still have to readjust the source rects and the colliders sizes, unless we also adjust SourceRectScale. E.g. for upscaling the textures 2x, set TextureScale to 0.5 and SourceRectScale to 2.
---@field TextureScale number
---@field private isVariantScaleApplied boolean
---@field private jointScale number
---@field private limbScale number
---@field MAX_SCALE number
---@field MIN_SCALE number
--- key1: Species name key2: File path value: Ragdoll parameters
---@field private allRagdolls table<CS.Barotrauma.Identifier, table<string, CS.Barotrauma.RagdollParams>>
---@overload fun(): CS.Barotrauma.RagdollParams
CS.Barotrauma.RagdollParams = {}

--- Applies the current properties to the xml definition without saving to file.
function CS.Barotrauma.RagdollParams.Apply() end

function CS.Barotrauma.RagdollParams.ClearCache() end

function CS.Barotrauma.RagdollParams.ClearHistory() end

---@protected
function CS.Barotrauma.RagdollParams.CreateColliders() end

---@protected
function CS.Barotrauma.RagdollParams.CreateJoints() end

---@protected
function CS.Barotrauma.RagdollParams.CreateLimbs() end

---@param element CS.System.Xml.Linq.XElement
---@param alsoChildren? boolean
---@param recursive? boolean
---@return boolean
function CS.Barotrauma.RagdollParams.Deserialize(element, alsoChildren, recursive) end

---@protected
---@return fun(): CS.Barotrauma.RagdollParams.SubParam
function CS.Barotrauma.RagdollParams.GetAllSubParams() end

---@param speciesName CS.Barotrauma.Identifier
---@return string
function CS.Barotrauma.RagdollParams.GetDefaultFile(speciesName) end

---@param speciesName CS.Barotrauma.Identifier
---@return string
function CS.Barotrauma.RagdollParams.GetDefaultFileName(speciesName) end

---@param speciesName CS.Barotrauma.Identifier
---@return string
---@overload fun(root: CS.Barotrauma.ContentXElement, filePath: string): string
function CS.Barotrauma.RagdollParams.GetFolder(speciesName) end

---@protected
---@param file CS.Barotrauma.ContentPath
---@param speciesName CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.RagdollParams.Load(file, speciesName) end

function CS.Barotrauma.RagdollParams.Redo() end

--- Resets the current properties to the xml (stored in memory). Force reload reloads the file from disk.
---@param forceReload? boolean
---@return boolean
function CS.Barotrauma.RagdollParams.Reset(forceReload) end

---@private
---@param source CS.Barotrauma.RagdollParams
function CS.Barotrauma.RagdollParams.RevertTo(source) end

---@param fileNameWithoutExtension string
---@return boolean
function CS.Barotrauma.RagdollParams.Save(fileNameWithoutExtension) end

---@param element CS.System.Xml.Linq.XElement
---@param alsoChildren? boolean
---@param recursive? boolean
---@return boolean
function CS.Barotrauma.RagdollParams.Serialize(element, alsoChildren, recursive) end

function CS.Barotrauma.RagdollParams.StoreSnapshot() end

---@param variantFile CS.System.Xml.Linq.XDocument
function CS.Barotrauma.RagdollParams.TryApplyVariantScale(variantFile) end

function CS.Barotrauma.RagdollParams.Undo() end

---@protected
---@param fullPath CS.Barotrauma.ContentPath
function CS.Barotrauma.RagdollParams.UpdatePath(fullPath) end

--- Creates a default ragdoll for the species using a predefined configuration. Note: Use only to create ragdolls for new characters, because this overrides the old ragdoll!
---@generic T
---@param generic0 userdata
---@param fullPath string
---@param speciesName CS.Barotrauma.Identifier
---@param mainElement CS.System.Xml.Linq.XElement
---@return T
function CS.Barotrauma.RagdollParams.CreateDefault(generic0, fullPath, speciesName, mainElement) end

---@generic T
---@param generic0 userdata
---@param character CS.Barotrauma.Character
---@return T
---@overload fun(generic0: userdata, speciesName: CS.Barotrauma.Identifier, characterParams: CS.Barotrauma.CharacterParams, contentPackage: CS.Barotrauma.ContentPackage): T
---@overload fun(generic0: userdata, speciesName: CS.Barotrauma.Identifier, characterRootElement: CS.System.Xml.Linq.XElement, contentPackage: CS.Barotrauma.ContentPackage): T
function CS.Barotrauma.RagdollParams.GetDefaultRagdollParams(generic0, character) end

---@generic T
---@param generic0 userdata
---@param speciesName CS.Barotrauma.Identifier
---@param ragdollSpecies CS.Barotrauma.Identifier
---@param file CS.Barotrauma.Either<string, CS.Barotrauma.ContentPath>
---@param contentPackage CS.Barotrauma.ContentPackage
---@return T
function CS.Barotrauma.RagdollParams.GetRagdollParams(generic0, speciesName, ragdollSpecies, file, contentPackage) end

---@class CS.Barotrauma.RagdollParams.AttackParams: CS.Barotrauma.RagdollParams.SubParam
---@field Attack CS.Barotrauma.Attack
---@overload fun(element: CS.Barotrauma.ContentXElement, ragdoll: CS.Barotrauma.RagdollParams): CS.Barotrauma.RagdollParams.AttackParams
CS.Barotrauma.RagdollParams.AttackParams = {}

---@return boolean
function CS.Barotrauma.RagdollParams.AttackParams.AddNewAffliction() end

---@param element CS.Barotrauma.ContentXElement
---@param recursive? boolean
---@return boolean
function CS.Barotrauma.RagdollParams.AttackParams.Deserialize(element, recursive) end

---@param affliction CS.System.Xml.Linq.XElement
---@return boolean
function CS.Barotrauma.RagdollParams.AttackParams.RemoveAffliction(affliction) end

function CS.Barotrauma.RagdollParams.AttackParams.Reset() end

---@param element CS.Barotrauma.ContentXElement
---@param recursive? boolean
---@return boolean
function CS.Barotrauma.RagdollParams.AttackParams.Serialize(element, recursive) end

---@class CS.Barotrauma.RagdollParams.ColliderParams: CS.Barotrauma.RagdollParams.SubParam
---@field BodyType CS.FarseerPhysics.BodyType
---@field Height number
---@field Name string
---@field Radius number
---@field Width number
---@field private name string
---@overload fun(element: CS.Barotrauma.ContentXElement, ragdoll: CS.Barotrauma.RagdollParams, name: string): CS.Barotrauma.RagdollParams.ColliderParams
CS.Barotrauma.RagdollParams.ColliderParams = {}

---@class CS.Barotrauma.RagdollParams.DamageModifierParams: CS.Barotrauma.RagdollParams.SubParam
---@field DamageModifier CS.Barotrauma.DamageModifier
---@overload fun(element: CS.Barotrauma.ContentXElement, ragdoll: CS.Barotrauma.RagdollParams): CS.Barotrauma.RagdollParams.DamageModifierParams
CS.Barotrauma.RagdollParams.DamageModifierParams = {}

---@param element CS.Barotrauma.ContentXElement
---@param recursive? boolean
---@return boolean
function CS.Barotrauma.RagdollParams.DamageModifierParams.Deserialize(element, recursive) end

function CS.Barotrauma.RagdollParams.DamageModifierParams.Reset() end

---@param element CS.Barotrauma.ContentXElement
---@param recursive? boolean
---@return boolean
function CS.Barotrauma.RagdollParams.DamageModifierParams.Serialize(element, recursive) end

---@class CS.Barotrauma.RagdollParams.DecorativeSpriteParams: CS.Barotrauma.RagdollParams.SpriteParams
---@overload fun(element: CS.Barotrauma.ContentXElement, ragdoll: CS.Barotrauma.RagdollParams): CS.Barotrauma.RagdollParams.DecorativeSpriteParams
CS.Barotrauma.RagdollParams.DecorativeSpriteParams = {}

---@class CS.Barotrauma.RagdollParams.DeformSpriteParams: CS.Barotrauma.RagdollParams.SpriteParams
---@field Deformation CS.Barotrauma.RagdollParams.DeformationParams
---@overload fun(element: CS.Barotrauma.ContentXElement, ragdoll: CS.Barotrauma.RagdollParams): CS.Barotrauma.RagdollParams.DeformSpriteParams
CS.Barotrauma.RagdollParams.DeformSpriteParams = {}

---@class CS.Barotrauma.RagdollParams.DeformationParams: CS.Barotrauma.RagdollParams.SubParam
---@overload fun(element: CS.Barotrauma.ContentXElement, ragdoll: CS.Barotrauma.RagdollParams): CS.Barotrauma.RagdollParams.DeformationParams
CS.Barotrauma.RagdollParams.DeformationParams = {}

---@class CS.Barotrauma.RagdollParams.JointParams: CS.Barotrauma.RagdollParams.SubParam
---@field BreakSound string
---@field CanBeSevered boolean
---@field CanBeSeveredAlive boolean
---@field ClockWiseRotation boolean
---@field Limb1 integer
---@field Limb1Anchor CS.Microsoft.Xna.Framework.Vector2
---@field Limb2 integer
---@field Limb2Anchor CS.Microsoft.Xna.Framework.Vector2
---@field LimitEnabled boolean
---@field LowerLimit number
---@field Name string
---@field Scale number
---@field SeveranceProbabilityModifier number
---@field Stiffness number
---@field UpperLimit number
---@field WeldJoint boolean
---@field private name string
---@overload fun(element: CS.Barotrauma.ContentXElement, ragdoll: CS.Barotrauma.RagdollParams): CS.Barotrauma.RagdollParams.JointParams
CS.Barotrauma.RagdollParams.JointParams = {}

---@return string
function CS.Barotrauma.RagdollParams.JointParams.GenerateName() end

---@class CS.Barotrauma.RagdollParams.LightSourceParams: CS.Barotrauma.RagdollParams.SubParam
---@field Texture CS.Barotrauma.RagdollParams.LightSourceParams.LightTexture
---@overload fun(element: CS.Barotrauma.ContentXElement, ragdoll: CS.Barotrauma.RagdollParams): CS.Barotrauma.RagdollParams.LightSourceParams
CS.Barotrauma.RagdollParams.LightSourceParams = {}

---@class CS.Barotrauma.RagdollParams.LightSourceParams.LightTexture: CS.Barotrauma.RagdollParams.SubParam
---@field Name string
---@field Origin CS.Microsoft.Xna.Framework.Vector2
---@field Size CS.Microsoft.Xna.Framework.Vector2
---@field Texture string
---@overload fun(element: CS.Barotrauma.ContentXElement, ragdoll: CS.Barotrauma.RagdollParams): CS.Barotrauma.RagdollParams.LightSourceParams.LightTexture
CS.Barotrauma.RagdollParams.LightSourceParams.LightTexture = {}

---@class CS.Barotrauma.RagdollParams.LimbParams: CS.Barotrauma.RagdollParams.SubParam
---@field AngularDamping number
---@field ApplySineMovement boolean
---@field ApplyTailAngle boolean
---@field Attack CS.Barotrauma.RagdollParams.AttackParams
---@field AttackForceMultiplier number
---@field AttackPriority number
---@field BlinkDurationIn number
---@field BlinkDurationOut number
---@field BlinkForce number
---@field BlinkFrequency number
---@field BlinkHoldTime number
---@field BlinkRotationIn number
---@field BlinkRotationOut number
---@field BlinkTextureOffsetIn CS.Microsoft.Xna.Framework.Vector2
---@field BlinkTextureOffsetOut CS.Microsoft.Xna.Framework.Vector2
---@field BlinkTransitionIn CS.Barotrauma.TransitionMode
---@field BlinkTransitionOut CS.Barotrauma.TransitionMode
---@field CanBeSeveredAlive boolean
---@field CanEnterSubmarine boolean
---@field ConstantAngle number
---@field ConstantTorque number
---@field DamageModifiers CS.Barotrauma.RagdollParams.DamageModifierParams[]
---@field Density number
---@field EatImpulse number
---@field EatTorque number
---@field Flip boolean
---@field Friction number
---@field HealthIndex integer
---@field Height number
---@field Hide boolean
---@field ID integer
---@field IgnoreCollisions boolean
---@field IgnoreConstantAngle boolean
---@field InheritHiding CS.Barotrauma.LimbType
---@field InheritLimbDepth CS.Barotrauma.LimbType
---@field IsAmputable boolean
---@field LightSource CS.Barotrauma.RagdollParams.LightSourceParams
---@field MinSeveranceDamage number
---@field MinSeveranceDamageBelowZeroVitality number
---@field MirrorHorizontally boolean
---@field MirrorVertically boolean
---@field MouthPos CS.Microsoft.Xna.Framework.Vector2
---@field Name string
---@field Notes string
---@field OnlyApplyConstantTorqueWhenMoving boolean
---@field OnlyBlinkInWater boolean
---@field PullPos CS.Microsoft.Xna.Framework.Vector2
---@field Radius number
---@field RefJoint integer
---@field Restitution number
---@field Scale number
---@field SecondaryType CS.Barotrauma.LimbType
---@field SeveredFadeOutTime number
---@field SineAmplitudeMultiplier number
---@field SineFrequencyMultiplier number
---@field Sound CS.Barotrauma.RagdollParams.SoundParams
---@field SpriteOrientation number
---@field SteerForce number
---@field StepOffset CS.Microsoft.Xna.Framework.Vector2
---@field Type CS.Barotrauma.LimbType
---@field UseTextureOffsetForBlinking boolean
---@field Width number
---@field damagedSpriteParams CS.Barotrauma.RagdollParams.SpriteParams
---@field decorativeSpriteParams CS.Barotrauma.RagdollParams.DecorativeSpriteParams[]
---@field deformSpriteParams CS.Barotrauma.RagdollParams.DeformSpriteParams
---@field private name string
---@field normalSpriteParams CS.Barotrauma.RagdollParams.SpriteParams
---@overload fun(element: CS.Barotrauma.ContentXElement, ragdoll: CS.Barotrauma.RagdollParams): CS.Barotrauma.RagdollParams.LimbParams
CS.Barotrauma.RagdollParams.LimbParams = {}

---@return boolean
function CS.Barotrauma.RagdollParams.LimbParams.AddAttack() end

---@return boolean
function CS.Barotrauma.RagdollParams.LimbParams.AddDamageModifier() end

---@return boolean
function CS.Barotrauma.RagdollParams.LimbParams.AddLight() end

---@return boolean
function CS.Barotrauma.RagdollParams.LimbParams.AddSound() end

---@return string
function CS.Barotrauma.RagdollParams.LimbParams.GenerateName() end

---@return CS.Barotrauma.RagdollParams.SpriteParams
function CS.Barotrauma.RagdollParams.LimbParams.GetSprite() end

---@return number
function CS.Barotrauma.RagdollParams.LimbParams.GetSpriteOrientation() end

---@return number
function CS.Barotrauma.RagdollParams.LimbParams.GetSpriteOrientationInDegrees() end

---@return boolean
function CS.Barotrauma.RagdollParams.LimbParams.RemoveAttack() end

---@param damageModifier CS.Barotrauma.RagdollParams.DamageModifierParams
---@return boolean
function CS.Barotrauma.RagdollParams.LimbParams.RemoveDamageModifier(damageModifier) end

---@return boolean
function CS.Barotrauma.RagdollParams.LimbParams.RemoveLight() end

---@return boolean
function CS.Barotrauma.RagdollParams.LimbParams.RemoveSound() end

---@protected
---@generic T
---@param generic0 userdata
---@param subParam T
---@param collection T[]
---@return boolean
function CS.Barotrauma.RagdollParams.LimbParams.RemoveSubParam(generic0, subParam, collection) end

---@protected
---@generic T
---@param generic0 userdata
---@param element CS.Barotrauma.ContentXElement
---@param constructor fun(arg1: CS.Barotrauma.ContentXElement, arg2: CS.Barotrauma.RagdollParams): T
---@param collection T[]
---@param filter fun(arg: T[]): boolean
---@return boolean
---@return T
function CS.Barotrauma.RagdollParams.LimbParams.TryAddSubParam(generic0, element, constructor, collection, filter) end

---@class CS.Barotrauma.RagdollParams.SoundParams: CS.Barotrauma.RagdollParams.SubParam
---@field Name string
---@field Tag string
---@field Volume number
---@overload fun(element: CS.Barotrauma.ContentXElement, ragdoll: CS.Barotrauma.RagdollParams): CS.Barotrauma.RagdollParams.SoundParams
CS.Barotrauma.RagdollParams.SoundParams = {}

---@class CS.Barotrauma.RagdollParams.SpriteParams: CS.Barotrauma.RagdollParams.SubParam
---@field Color CS.Microsoft.Xna.Framework.Color
---@field DeadColor CS.Microsoft.Xna.Framework.Color
---@field DeadColorTime number
---@field Depth number
---@field IgnoreTint boolean
---@field Name string
---@field Origin CS.Microsoft.Xna.Framework.Vector2
---@field SourceRect CS.Microsoft.Xna.Framework.Rectangle
---@field Texture string
---@overload fun(element: CS.Barotrauma.ContentXElement, ragdoll: CS.Barotrauma.RagdollParams): CS.Barotrauma.RagdollParams.SpriteParams
CS.Barotrauma.RagdollParams.SpriteParams = {}

---@return string
function CS.Barotrauma.RagdollParams.SpriteParams.GetTexturePath() end

---@class CS.Barotrauma.RagdollParams.SubParam
---@field Element CS.Barotrauma.ContentXElement
---@field Name string
---@field OriginalElement CS.Barotrauma.ContentXElement
---@field Ragdoll CS.Barotrauma.RagdollParams
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field SubParams CS.Barotrauma.RagdollParams.SubParam[]
CS.Barotrauma.RagdollParams.SubParam = {}

---@protected
---@param name string
---@param ... any
---@return CS.Barotrauma.ContentXElement
function CS.Barotrauma.RagdollParams.SubParam.CreateElement(name, ...) end

---@param element CS.Barotrauma.ContentXElement
---@param recursive? boolean
---@return boolean
function CS.Barotrauma.RagdollParams.SubParam.Deserialize(element, recursive) end

---@return string
function CS.Barotrauma.RagdollParams.SubParam.GenerateName() end

function CS.Barotrauma.RagdollParams.SubParam.Reset() end

---@param element CS.Barotrauma.ContentXElement
---@param recursive? boolean
---@return boolean
function CS.Barotrauma.RagdollParams.SubParam.Serialize(element, recursive) end

function CS.Barotrauma.RagdollParams.SubParam.SetCurrentElementAsOriginalElement() end

---@class CS.Barotrauma.Rand
---@field ThreadId integer
---@field private localRandom CS.System.Random
---@field private syncedRandom table<CS.Barotrauma.Rand.RandSync, CS.System.Random>
CS.Barotrauma.Rand = {}

---@private
---@param sync CS.Barotrauma.Rand.RandSync
function CS.Barotrauma.Rand.CheckRandThreadSafety(sync) end

---@param randomAlpha? boolean
---@param sync? CS.Barotrauma.Rand.RandSync
---@return CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.Rand.Color(randomAlpha, sync) end

---@param randSync CS.Barotrauma.Rand.RandSync
---@return CS.System.Random
function CS.Barotrauma.Rand.GetRNG(randSync) end

---@param max integer
---@param sync? CS.Barotrauma.Rand.RandSync
---@return integer
function CS.Barotrauma.Rand.Int(max, sync) end

---@param minimum number
---@param maximum number
---@param sync? CS.Barotrauma.Rand.RandSync
---@return number
---@overload fun(minimum: number, maximum: number, sync?: CS.Barotrauma.Rand.RandSync): number
---@overload fun(minimum: integer, maximum: integer, sync?: CS.Barotrauma.Rand.RandSync): integer
function CS.Barotrauma.Rand.Range(minimum, maximum, sync) end

---@param seed integer
function CS.Barotrauma.Rand.SetLocalRandom(seed) end

---@param seed integer
function CS.Barotrauma.Rand.SetSyncedSeed(seed) end

---@param sync? CS.Barotrauma.Rand.RandSync
---@return number
function CS.Barotrauma.Rand.Value(sync) end

---@param length number
---@param sync? CS.Barotrauma.Rand.RandSync
---@return CS.Microsoft.Xna.Framework.Vector2
---@overload fun(length: number, sync?: CS.Barotrauma.Rand.RandSync): CS.Voronoi2.DoubleVector2
function CS.Barotrauma.Rand.Vector(length, sync) end

---@enum CS.Barotrauma.Rand.RandSync
CS.Barotrauma.Rand.RandSync = {
    Unsynced = 0,
    ServerAndClient = 1,
}

---@class CS.Barotrauma.RandomEventsFile: CS.Barotrauma.ContentFile
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.RandomEventsFile
CS.Barotrauma.RandomEventsFile = {}

function CS.Barotrauma.RandomEventsFile.LoadFile() end

---@param parentElement CS.Barotrauma.ContentXElement
---@param overriding boolean
function CS.Barotrauma.RandomEventsFile.LoadFromXElement(parentElement, overriding) end

function CS.Barotrauma.RandomEventsFile.Sort() end

function CS.Barotrauma.RandomEventsFile.UnloadFile() end

---@class CS.Barotrauma.Range<T>
---@field End T
---@field Start T
---@field private ["end"] T
---@field private start T
---@overload fun(start: T, end: T): CS.Barotrauma.Range<T>
CS.Barotrauma.Range = {}

---@enum CS.Barotrauma.RateLimitAction
CS.Barotrauma.RateLimitAction = {
    Invalid = 0,
    OnLimitReached = 1,
    OnLimitDoubled = 2,
}

---@enum CS.Barotrauma.RateLimitPunishment
CS.Barotrauma.RateLimitPunishment = {
    None = 0,
    Announce = 1,
    Kick = 2,
    Ban = 3,
}

---@class CS.Barotrauma.RateLimiter
---@field private expiredRateLimits fun(): CS.Barotrauma.Networking.Client
---@field private expiryInSeconds integer
---@field private maxRequests integer
---@field private punishments table<CS.Barotrauma.RateLimitAction, CS.Barotrauma.RateLimitPunishment>
---@field private rateLimits table<CS.Barotrauma.Networking.Client, CS.Barotrauma.RateLimiter.RateLimit>
---@field private recentlyAnnouncedOffenders table<CS.Barotrauma.Networking.Client, CS.System.DateTimeOffset>
---@overload fun(maxRequests: integer, expiryInSeconds: integer, ...: CS.System.ValueTuple<CS.Barotrauma.RateLimitAction, CS.Barotrauma.RateLimitPunishment>): CS.Barotrauma.RateLimiter
CS.Barotrauma.RateLimiter = {}

---@private
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.RateLimiter.AnnounceOffender(client) end

---@param client CS.Barotrauma.Networking.Client
---@return boolean
function CS.Barotrauma.RateLimiter.IsExempt(client) end

---@param client CS.Barotrauma.Networking.Client
---@return boolean
function CS.Barotrauma.RateLimiter.IsLimitReached(client) end

---@private
---@param client CS.Barotrauma.Networking.Client
---@param requests integer
function CS.Barotrauma.RateLimiter.ProcessPunishment(client, requests) end

---@class CS.Barotrauma.RateLimiter.RateLimit
---@field Expiry CS.System.DateTimeOffset
---@field RequestAmount integer
---@overload fun(Expiry: CS.System.DateTimeOffset): CS.Barotrauma.RateLimiter.RateLimit
---@overload fun(original: CS.Barotrauma.RateLimiter.RateLimit): CS.Barotrauma.RateLimiter.RateLimit
CS.Barotrauma.RateLimiter.RateLimit = {}

---@class CS.Barotrauma.RawLString: CS.Barotrauma.LocalizedString
---@field Loaded boolean
---@field UsingDefaultLanguageAsFallback boolean
---@operator len: integer
---@overload fun(value: string): CS.Barotrauma.RawLString
CS.Barotrauma.RawLString = {}

---@protected
---@return boolean
function CS.Barotrauma.RawLString.MustRetrieveValue() end

function CS.Barotrauma.RawLString.RetrieveValue() end

--- Hit information for a raycast.
---@class CS.Barotrauma.RaycastHit
--- The distance between the start of the ray and the hit point.
---@field Distance number
--- The fixture that was hit.
---@field Fixture CS.FarseerPhysics.Dynamics.Fixture
--- The normal of the edge that was hit.
---@field Normal CS.Microsoft.Xna.Framework.Vector2
--- The location of the hit.
---@field Point CS.Microsoft.Xna.Framework.Vector2
---@overload fun(Fixture: CS.FarseerPhysics.Dynamics.Fixture, Point: CS.Microsoft.Xna.Framework.Vector2, Normal: CS.Microsoft.Xna.Framework.Vector2, Distance: number): CS.Barotrauma.RaycastHit
CS.Barotrauma.RaycastHit = {}

---@class CS.Barotrauma.ReadOnlyBitField
---@field private buffer integer[]
---@field private index integer
---@field private AmountOfBoolsInByte integer
---@overload fun(inc: CS.Barotrauma.Networking.IReadMessage): CS.Barotrauma.ReadOnlyBitField
CS.Barotrauma.ReadOnlyBitField = {}

---@private
---@param b integer
---@param bitIndex integer
---@return boolean
function CS.Barotrauma.ReadOnlyBitField.IsBitSet(b, bitIndex) end

---@return boolean
function CS.Barotrauma.ReadOnlyBitField.ReadBoolean() end

---@param min number
---@param max number
---@param numberOfBits integer
---@return number
function CS.Barotrauma.ReadOnlyBitField.ReadFloat(min, max, numberOfBits) end

---@param min integer
---@param max integer
---@return integer
function CS.Barotrauma.ReadOnlyBitField.ReadInteger(min, max) end

---@class CS.Barotrauma.ReadyCheck
---@field private ActivePlayers CS.Barotrauma.Networking.Client[]
---@field Clients table<integer, CS.Barotrauma.ReadyStatus>
---@field IsFinished boolean
---@field private endTime CS.System.DateTime
---@field private startTime CS.System.DateTime
---@overload fun(clients: integer[]): CS.Barotrauma.ReadyCheck
---@overload fun(clients: integer[], duration: number): CS.Barotrauma.ReadyCheck
---@overload fun(clients: integer[], startTime: CS.System.DateTime, endTime: CS.System.DateTime): CS.Barotrauma.ReadyCheck
CS.Barotrauma.ReadyCheck = {}

---@private
function CS.Barotrauma.ReadyCheck.EndReadyCheck() end

---@param author string
---@param sender CS.Barotrauma.Networking.Client
function CS.Barotrauma.ReadyCheck.InitializeReadyCheck(author, sender) end

---@param inc CS.Barotrauma.Networking.IReadMessage
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.ReadyCheck.ServerRead(inc, client) end

---@param author string
---@param sender CS.Barotrauma.Networking.Client
function CS.Barotrauma.ReadyCheck.StartReadyCheck(author, sender) end

---@param deltaTime number
function CS.Barotrauma.ReadyCheck.Update(deltaTime) end

---@private
---@param otherClient integer
---@param state CS.Barotrauma.ReadyStatus
function CS.Barotrauma.ReadyCheck.UpdateReadyCheck(otherClient, state) end

---@enum CS.Barotrauma.ReadyStatus
CS.Barotrauma.ReadyStatus = {
    Unanswered = 0,
    Yes = 1,
    No = 2,
}

---@class CS.Barotrauma.RegexReplaceLString: CS.Barotrauma.LocalizedString
---@field Loaded boolean
---@field UsingDefaultLanguageAsFallback boolean
---@field private nestedStr CS.Barotrauma.LocalizedString
---@field private regex CS.System.Text.RegularExpressions.Regex
---@field private replaceStr string
---@operator len: integer
---@overload fun(nestedStr: CS.Barotrauma.LocalizedString, regex: CS.System.Text.RegularExpressions.Regex, replaceStr: string): CS.Barotrauma.RegexReplaceLString
CS.Barotrauma.RegexReplaceLString = {}

function CS.Barotrauma.RegexReplaceLString.RetrieveValue() end

---@class CS.Barotrauma.RegularPackage: CS.Barotrauma.ContentPackage
---@overload fun(doc: CS.System.Xml.Linq.XDocument, path: string): CS.Barotrauma.RegularPackage
CS.Barotrauma.RegularPackage = {}

--- Used by various features to define different kinds of relations between items: for example, which item a character must have equipped to interact with some item in some way, which items can go inside a container, or which kind of item the target of a status effect must have for the effect to execute.
---@class CS.Barotrauma.RelatedItem
--- Are item variants considered valid?
---@field AllowVariants boolean
--- Should broken (0 condition) items be excluded?
---@field ExcludeBroken boolean
--- Should full condition (100%) items be excluded?
---@field ExcludeFullCondition boolean
--- Identifier(s) or tag(s) of the items that are NOT considered valid. Can be used to, for example, exclude some specific items when using tags that apply to multiple items.
---@field ExcludedIdentifiers fun(): CS.Barotrauma.Identifier
--- Identifier(s) or tag(s) of the items that are considered valid.
---@field Identifiers fun(): CS.Barotrauma.Identifier
--- Only valid for the RequiredItems of an ItemComponent. Can be used to ignore the requirement in the submarine editor, making it easier to for example make rewire things that require some special tool to rewire.
---@field IgnoreInEditor boolean
--- Only valid for the RequiredItems of an ItemComponent. Can be used to make the requirement optional, meaning that you don't need to have the item to interact with something, but having it may still affect what the interaction does (such as using a crowbar on a door).
---@field IsOptional boolean
---@field JoinedExcludedIdentifiers string
---@field JoinedIdentifiers string
--- Should an empty inventory (or an empty inventory slot if TargetSlot is set) be considered valid? Can be used to, for example, make an item do something if there's a specific item, or nothing, inside it.
---@field MatchOnEmpty boolean
--- Should only an empty inventory (or an empty inventory slot if TargetSlot is set) be considered valid? Can be used to, for example, make an item do something when there's nothing inside it.
---@field RequireEmpty boolean
---@field private RequireOrMatchOnEmpty boolean
---@field Type CS.Barotrauma.RelatedItem.RelationType
--- Only valid when used in the Containable definitions of an ItemContainer. Should bots be allowed to refill these types of items in the container if the container is something they try to refill?
---@field AllowBotRefills boolean
--- Only valid when used in the Containable definitions of an ItemContainer. Should the character who equipped the item be blamed if the wearer / character who's inventory the item is in dies?
---@field BlameEquipperForDeath boolean
--- The slot type the target must be in when targeting an item contained inside a character's inventory.
---@field CharacterInventorySlotType CS.Barotrauma.InvSlotType
--- Only valid when used in the Containable definitions of an ItemContainer. Only affects when ItemContainer.hideItems is false. Doesn't override the value.
---@field Hide boolean
--- Overrides the position defined in ItemContainer. Only valid when used in the Containable definitions of an ItemContainer.
---@field ItemPos CS.Microsoft.Xna.Framework.Vector2 | nil
--- Only valid for the RequiredItems of an ItemComponent. A message displayed if the required item isn't found (e.g. a notification about lack of ammo or fuel).
---@field Msg CS.Barotrauma.LocalizedString
--- Only valid for the RequiredItems of an ItemComponent. The localization tag of a message displayed if the required item isn't found (e.g. a notification about lack of ammo or fuel).
---@field MsgTag CS.Barotrauma.Identifier
--- Only valid when used in the Containable definitions of an ItemContainer. Can be used to override the rotation of specific items in the container.
---@field Rotation number
--- Only valid when used in the Containable definitions of an ItemContainer. Can be used to force specific items to stay active inside the container (such as flashlights attached to a gun).
---@field SetActive boolean
---@field StatusEffects CS.Barotrauma.StatusEffect[]
--- Index of the slot the target must be in when targeting a Contained item or a character inventory.
---@field TargetSlot integer
---@field private type CS.Barotrauma.RelatedItem.RelationType
---@overload fun(identifiers: CS.Barotrauma.Identifier[], excludedIdentifiers: CS.Barotrauma.Identifier[]): CS.Barotrauma.RelatedItem
---@overload fun(element: CS.Barotrauma.ContentXElement, parentDebugName: string): CS.Barotrauma.RelatedItem
CS.Barotrauma.RelatedItem = {}

---@private
---@param parentItem CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.RelatedItem.CheckContained(parentItem) end

---@param character CS.Barotrauma.Character
---@param parentItem CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.RelatedItem.CheckRequirements(character, parentItem) end

---@param element CS.Barotrauma.ContentXElement
---@param returnEmpty boolean
---@param parentDebugName string
---@return CS.Barotrauma.RelatedItem
function CS.Barotrauma.RelatedItem.Load(element, returnEmpty, parentDebugName) end

---@param item CS.Barotrauma.Item
---@return boolean
---@overload fun(itemPrefab: CS.Barotrauma.ItemPrefab): boolean
function CS.Barotrauma.RelatedItem.MatchesItem(item) end

---@param identifier CS.Barotrauma.Identifier
---@param newIdentifier CS.Barotrauma.Identifier
function CS.Barotrauma.RelatedItem.ReplaceIdentifier(identifier, newIdentifier) end

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.RelatedItem.Save(element) end

---@enum CS.Barotrauma.RelatedItem.RelationType
CS.Barotrauma.RelatedItem.RelationType = {
    None = 0,
    Contained = 1,
    Equipped = 2,
    Picked = 3,
    Container = 4,
    Invalid = 5,
}

---@class CS.Barotrauma.ReplaceLString: CS.Barotrauma.LocalizedString
---@field Loaded boolean
---@field UsingDefaultLanguageAsFallback boolean
---@field private nestedStr CS.Barotrauma.LocalizedString
---@field private replacements table<CS.Barotrauma.LocalizedString, CS.System.ValueTuple<CS.Barotrauma.LocalizedString, CS.Barotrauma.FormatCapitals>>
---@field private stringComparison CS.System.StringComparison
---@operator len: integer
---@overload fun(nStr: CS.Barotrauma.LocalizedString, sc: CS.System.StringComparison, r: (fun(): CS.System.ValueTuple<CS.Barotrauma.LocalizedString, CS.Barotrauma.LocalizedString, CS.Barotrauma.FormatCapitals>)): CS.Barotrauma.ReplaceLString
---@overload fun(nStr: CS.Barotrauma.LocalizedString, sc: CS.System.StringComparison, ...: CS.System.ValueTuple<CS.Barotrauma.LocalizedString, CS.Barotrauma.LocalizedString>): CS.Barotrauma.ReplaceLString
---@overload fun(nStr: CS.Barotrauma.LocalizedString, sc: CS.System.StringComparison, r: (fun(): CS.System.ValueTuple<CS.Barotrauma.Identifier, CS.Barotrauma.LocalizedString, CS.Barotrauma.FormatCapitals>)): CS.Barotrauma.ReplaceLString
---@overload fun(nStr: CS.Barotrauma.LocalizedString, sc: CS.System.StringComparison, ...: CS.System.ValueTuple<CS.Barotrauma.Identifier, CS.Barotrauma.LocalizedString>): CS.Barotrauma.ReplaceLString
CS.Barotrauma.ReplaceLString = {}

---@private
---@param text string
---@param variableTag string
---@param variableValue string
---@return string
function CS.Barotrauma.ReplaceLString.HandleVariableCapitalization(text, variableTag, variableValue) end

function CS.Barotrauma.ReplaceLString.RetrieveValue() end

---@class CS.Barotrauma.Reputation
---@field Identifier CS.Barotrauma.Identifier
---@field InitialReputation integer
---@field MaxReputation integer
---@field Metadata CS.Barotrauma.CampaignMetadata
---@field MinReputation integer
--- Reputation value normalized to the range of 0-1
---@field NormalizedValue number
---@field ReputationAtRoundStart number
---@field Value number
---@field Faction CS.Barotrauma.Faction
---@field Location CS.Barotrauma.Location
---@field OnReputationValueChanged CS.Barotrauma.NamedEvent<CS.Barotrauma.Reputation>
---@field private metaDataIdentifier CS.Barotrauma.Identifier
---@field HostileThreshold number
--- Maximum amount of reputation you can gain by defending another sub against monsters
---@field MaxReputationGainFromDamageToAttackingMonster number
--- Maximum amount of reputation loss you can get from damaging outpost NPCs per round
---@field MaxReputationLossFromNPCDamage number
--- Maximum amount of reputation loss you can get from damaging outpost walls per round
---@field MaxReputationLossFromWallDamage number
---@field MaxReputationLossPerStolenItem number
---@field MinReputationLossPerStolenItem number
---@field MinReputationLossPerUprootedPlant number
---@field OnAnyReputationValueChanged CS.Barotrauma.NamedEvent<CS.Barotrauma.Reputation>
--- Reputation gain from damaging a monster that's attacking someone else's sub (e.g. a friendly sub in a SubmarineEncounterMission
---@field ReputationGainPerDamageToAttackingMonster number
---@field ReputationLossPerNPCDamage number
---@field ReputationLossPerStolenItemPrice number
---@field ReputationLossPerWallDamage number
---@overload fun(metadata: CS.Barotrauma.CampaignMetadata, faction: CS.Barotrauma.Faction, minReputation: integer, maxReputation: integer, initialReputation: integer): CS.Barotrauma.Reputation
---@overload fun(metadata: CS.Barotrauma.CampaignMetadata, location: CS.Barotrauma.Location, identifier: CS.Barotrauma.Identifier, minReputation: integer, maxReputation: integer, initialReputation: integer): CS.Barotrauma.Reputation
---@overload fun(metadata: CS.Barotrauma.CampaignMetadata, faction: CS.Barotrauma.Faction, location: CS.Barotrauma.Location, identifier: CS.Barotrauma.Identifier, minReputation: integer, maxReputation: integer, initialReputation: integer): CS.Barotrauma.Reputation
CS.Barotrauma.Reputation = {}

---@param reputationChange number
---@param maxReputationChangePerRound? number
function CS.Barotrauma.Reputation.AddReputation(reputationChange, maxReputationChangePerRound) end

---@param reputationChange number
---@return number
function CS.Barotrauma.Reputation.GetReputationChangeMultiplier(reputationChange) end

---@return CS.Barotrauma.LocalizedString
---@overload fun(normalizedValue: number): CS.Barotrauma.LocalizedString
function CS.Barotrauma.Reputation.GetReputationName() end

--- Sets the reputation directly to the specified value, ignoring any reputation gain multipliers or per-round reputation change limits.
---@param newReputation number
function CS.Barotrauma.Reputation.SetReputation(newReputation) end

---@class CS.Barotrauma.RequiredByCorePackage: CS.System.Attribute
---@field AlternativeTypes fun(): CS.System.Type
---@overload fun(...: CS.System.Type): CS.Barotrauma.RequiredByCorePackage
CS.Barotrauma.RequiredByCorePackage = {}

---@class CS.Barotrauma.Result
CS.Barotrauma.Result = {}

--- return type 'UnspecifiedFailure`1' is a ref struct and cannot be returned to Lua
---@generic TFailure
---@param generic0 userdata
---@param value TFailure
function CS.Barotrauma.Result.Failure(generic0, value) end

--- return type 'UnspecifiedSuccess`1' is a ref struct and cannot be returned to Lua
---@generic TSuccess
---@param generic0 userdata
---@param value TSuccess
function CS.Barotrauma.Result.Success(generic0, value) end

---@deprecated
---@class CS.Barotrauma.Result.UnspecifiedFailure<TFailure>
---@field package Value TFailure
---@overload fun(value: TFailure): userdata
CS.Barotrauma.Result.UnspecifiedFailure = {}

---@deprecated
---@class CS.Barotrauma.Result.UnspecifiedSuccess<TSuccess>
---@field package Value TSuccess
---@overload fun(value: TSuccess): userdata
CS.Barotrauma.Result.UnspecifiedSuccess = {}

---@class CS.Barotrauma.RichString
---@field Length integer
---@field Loaded boolean
---@field NestedStr CS.Barotrauma.LocalizedString
---@field RichTextData CS.Barotrauma.RichTextData[] | nil
---@field SanitizedValue string
---@field SanitizedString CS.Barotrauma.LocalizedString
---@field protected cachedSanitizedValue string
---@field protected language CS.Barotrauma.LanguageIdentifier
---@field private languageVersion integer
---@field protected loaded boolean
---@field private originalStr CS.Barotrauma.LocalizedString
---@field private postProcess fun(arg: string): string
---@field private shouldParseRichTextData boolean
---@operator len: integer
---@overload fun(nestedStr: CS.Barotrauma.LocalizedString, shouldParseRichTextData: boolean, postProcess: (fun(arg: string): string)): CS.Barotrauma.RichString
CS.Barotrauma.RichString = {}

---@param text CS.Barotrauma.LocalizedString
---@param color CS.Microsoft.Xna.Framework.Color
---@return CS.Barotrauma.RichString
function CS.Barotrauma.RichString.ColorizeText(text, color) end

---@param str string
---@param stringComparison? CS.System.StringComparison
---@return boolean
---@overload fun(chr: string, stringComparison?: CS.System.StringComparison): boolean
function CS.Barotrauma.RichString.Contains(str, stringComparison) end

---@protected
---@return boolean
function CS.Barotrauma.RichString.MustRetrieveValue() end

---@param str CS.Barotrauma.LocalizedString
---@return CS.Barotrauma.RichString
function CS.Barotrauma.RichString.Plain(str) end

---@param from string
---@param to string
---@param stringComparison? CS.System.StringComparison
---@return CS.Barotrauma.RichString
function CS.Barotrauma.RichString.Replace(from, to, stringComparison) end

function CS.Barotrauma.RichString.RetrieveValue() end

---@param str CS.Barotrauma.LocalizedString
---@param postProcess fun(arg: string): string
---@return CS.Barotrauma.RichString
function CS.Barotrauma.RichString.Rich(str, postProcess) end

---@return CS.Barotrauma.RichString
function CS.Barotrauma.RichString.ToLower() end

---@return string
function CS.Barotrauma.RichString.ToString() end

---@return CS.Barotrauma.RichString
function CS.Barotrauma.RichString.ToUpper() end

---@class CS.Barotrauma.RichTextData
---@field Alpha number
---@field Color CS.Microsoft.Xna.Framework.Color | nil
---@field EndIndex integer
---@field Metadata string
---@field StartIndex integer
---@field private attributeSeparator string
---@field private colorDefinition string
---@field private definitionIndicator string
---@field private endDefinition string
---@field private iconDefinition string
---@field private keyValueSeparator string
---@field private metadataDefinition string
---@overload fun(): CS.Barotrauma.RichTextData
CS.Barotrauma.RichTextData = {}

---@param text string
---@return CS.Barotrauma.RichTextData[] | nil
---@return string
function CS.Barotrauma.RichTextData.GetRichTextData(text) end

---@class CS.Barotrauma.RuinConfigFile: CS.Barotrauma.GenericPrefabFile<CS.Barotrauma.RuinGeneration.RuinGenerationParams>
---@field protected Prefabs fun(): CS.Barotrauma.RuinGeneration.RuinGenerationParams
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.RuinConfigFile
CS.Barotrauma.RuinConfigFile = {}

---@protected
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.RuinGeneration.RuinGenerationParams
function CS.Barotrauma.RuinConfigFile.CreatePrefab(element) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.RuinConfigFile.MatchesPlural(identifier) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.RuinConfigFile.MatchesSingular(identifier) end

---@deprecated
---@class CS.Barotrauma.RunConfig
---@field AutoGenerated boolean
---@field Client string
---@field Dependencies CS.Barotrauma.RunConfig.Dependency[]
---@field Server string
---@field UseInternalAssemblyName boolean
---@field UseNonPublicizedAssemblies boolean
---@overload fun(): CS.Barotrauma.RunConfig
---@overload fun(autoGenerated: boolean): CS.Barotrauma.RunConfig
CS.Barotrauma.RunConfig = {}

---@return boolean
function CS.Barotrauma.RunConfig.IsForced() end

---@return boolean
function CS.Barotrauma.RunConfig.IsForcedOrStandard() end

---@return boolean
function CS.Barotrauma.RunConfig.IsStandard() end

---@return CS.Barotrauma.RunConfig
function CS.Barotrauma.RunConfig.Sanitize() end

---@class CS.Barotrauma.RunConfig.Dependency
---@field PackageName string
---@field SteamWorkshopId string
---@overload fun(): CS.Barotrauma.RunConfig.Dependency
CS.Barotrauma.RunConfig.Dependency = {}

---@enum CS.Barotrauma.RunState
CS.Barotrauma.RunState = {
    Unloaded = 0,
    LoadedNoExec = 1,
    Running = 2,
}

---@class CS.Barotrauma.SalvageMission: CS.Barotrauma.Mission
---@field AnyTargetNeedsToBeRetrievedToSub boolean
---@field RequiresSpecificWreck boolean
---@field SonarLabels fun(): CS.System.ValueTuple<CS.Barotrauma.LocalizedString, CS.Microsoft.Xna.Framework.Vector2>
--- Message displayed when all targets have been retrieved.
---@field private allRetrievedMessage CS.Barotrauma.LocalizedString
--- Message displayed when at least one of the targets is retrieved, but the mission is not complete yet.
---@field private partiallyRetrievedMessage CS.Barotrauma.LocalizedString
---@field private pickedUpMessage CS.Barotrauma.LocalizedString
--- What percentage of targets need to be retrieved for the mission to complete (0.0 - 1.0). Defaults to 0.98.
---@field private requiredDeliveryAmount number
---@field private rng CS.Barotrauma.MTRandom
---@field private spawnInfo table<CS.Barotrauma.SalvageMission.Target, CS.Barotrauma.SalvageMission.SpawnInfo>
---@field private targets CS.Barotrauma.SalvageMission.Target[]
---@field private wreckTags CS.Barotrauma.Identifier[]
---@overload fun(prefab: CS.Barotrauma.MissionPrefab, locations: CS.Barotrauma.Location[], sub: CS.Barotrauma.Submarine): CS.Barotrauma.SalvageMission
CS.Barotrauma.SalvageMission = {}

---@param levelData CS.Barotrauma.LevelData
function CS.Barotrauma.SalvageMission.AdjustLevelData(levelData) end

---@protected
---@param transitionType CS.Barotrauma.CampaignMode.TransitionType
---@return boolean
function CS.Barotrauma.SalvageMission.DetermineCompleted(transitionType) end

---@protected
---@param completed boolean
function CS.Barotrauma.SalvageMission.EndMissionSpecific(completed) end

---@private
---@param targetElement CS.Barotrauma.ContentXElement
---@return integer
function CS.Barotrauma.SalvageMission.GetAmount(targetElement) end

---@private
---@param tags CS.Barotrauma.Identifier[]
---@param levelData CS.Barotrauma.LevelData
---@return CS.Barotrauma.SubmarineInfo
function CS.Barotrauma.SalvageMission.GetRandomWreckByTags(tags, levelData) end

---@private
---@param sub CS.Barotrauma.Submarine
---@param spawnPosType CS.Barotrauma.Level.PositionType
---@return boolean
function CS.Barotrauma.SalvageMission.IsValidSubmarine(sub, spawnPosType) end

---@private
---@param element CS.Barotrauma.ContentXElement
---@param parentTarget CS.Barotrauma.SalvageMission.Target
function CS.Barotrauma.SalvageMission.LoadTarget(element, parentTarget) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.SalvageMission.ServerWrite(msg) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.SalvageMission.ServerWriteInitial(msg, c) end

---@protected
---@param level CS.Barotrauma.Level
function CS.Barotrauma.SalvageMission.StartMissionSpecific(level) end

---@protected
---@param deltaTime number
function CS.Barotrauma.SalvageMission.UpdateMissionSpecific(deltaTime) end

---@class CS.Barotrauma.SalvageMission.SpawnInfo
---@field ExecutedEffectIndices CS.System.ValueTuple<integer, integer>[]
---@field OriginalInventoryID integer
---@field OriginalItemContainerIndex integer
---@field OriginalSlotIndex integer
---@field UsedExistingItem boolean
---@overload fun(usedExistingItem: boolean, originalInventoryID: integer, originalItemContainerIndex: integer, originalSlotIndex: integer, executedEffectIndices: CS.System.ValueTuple<integer, integer>[]): CS.Barotrauma.SalvageMission.SpawnInfo
CS.Barotrauma.SalvageMission.SpawnInfo = {}

---@class CS.Barotrauma.SalvageMission.Target
---@field Retrieved boolean
---@field State CS.Barotrauma.SalvageMission.Target.RetrievalState
---@field AllowContinueBeforeRetrieved boolean
---@field ContainerTag CS.Barotrauma.Identifier
---@field ExistingItemTag CS.Barotrauma.Identifier
---@field HideLabelAfterRetrieved boolean
---@field HideLabelWhenFound boolean
---@field HideLabelWhenNotFound boolean
---@field Interacted boolean
---@field Item CS.Barotrauma.Item
---@field ItemPrefab CS.Barotrauma.ItemPrefab
---@field OriginalContainer CS.Barotrauma.Item
---@field ParentTarget CS.Barotrauma.SalvageMission.Target
---@field PlacingInsideParentTargetFailed boolean
---@field PointToSub boolean
---@field RemoveItem boolean
---@field RequireInsideOriginalContainer boolean
---@field RequiredRetrievalState CS.Barotrauma.SalvageMission.Target.RetrievalState
---@field SonarLabel CS.Barotrauma.LocalizedString
---@field SpawnPositionType CS.Barotrauma.Level.PositionType
---@field StatusEffects CS.Barotrauma.StatusEffect[][]
---@field private mission CS.Barotrauma.SalvageMission
---@field private state CS.Barotrauma.SalvageMission.Target.RetrievalState
---@overload fun(element: CS.Barotrauma.ContentXElement, mission: CS.Barotrauma.SalvageMission, parentTarget: CS.Barotrauma.SalvageMission.Target): CS.Barotrauma.SalvageMission.Target
CS.Barotrauma.SalvageMission.Target = {}

---@private
function CS.Barotrauma.SalvageMission.Target.OnTargetPickedUp() end

---@private
function CS.Barotrauma.SalvageMission.Target.OnTargetRetrieved() end

function CS.Barotrauma.SalvageMission.Target.Reset() end

---@enum CS.Barotrauma.SalvageMission.Target.RetrievalState
CS.Barotrauma.SalvageMission.Target.RetrievalState = {
    None = 0,
    Interact = 1,
    PickedUp = 2,
    RetrievedToSub = 3,
}

---@class CS.Barotrauma.SavedStatValue
---@field RemoveOnDeath boolean
---@field StatIdentifier CS.Barotrauma.Identifier
---@field StatValue number
---@overload fun(statIdentifier: CS.Barotrauma.Identifier, value: number, removeOnDeath: boolean): CS.Barotrauma.SavedStatValue
CS.Barotrauma.SavedStatValue = {}

---@class CS.Barotrauma.ScanMission: CS.Barotrauma.Mission
---@field SonarLabels fun(): CS.System.ValueTuple<CS.Barotrauma.LocalizedString, CS.Microsoft.Xna.Framework.Vector2>
---@field private TargetRuin CS.Barotrauma.RuinGeneration.Ruin
---@field private inventorySlotIndices table<CS.Barotrauma.Item, integer>
---@field private itemConfig CS.Barotrauma.ContentXElement
---@field private minTargetDistance number
---@field private newTargetsScanned fun(): CS.Barotrauma.WayPoint
---@field private parentInventoryIDs table<CS.Barotrauma.Item, integer>
---@field private parentItemContainerIndices table<CS.Barotrauma.Item, integer>
---@field private scanTargets table<CS.Barotrauma.WayPoint, boolean>
---@field private scanners CS.Barotrauma.Items.Components.Scanner[]
---@field private startingItems CS.Barotrauma.Item[]
---@field private totalTargetsToScan integer
---@overload fun(prefab: CS.Barotrauma.MissionPrefab, locations: CS.Barotrauma.Location[], sub: CS.Barotrauma.Submarine): CS.Barotrauma.ScanMission
CS.Barotrauma.ScanMission = {}

---@private
---@return boolean
function CS.Barotrauma.ScanMission.AllTargetsScanned() end

---@protected
---@param transitionType CS.Barotrauma.CampaignMode.TransitionType
---@return boolean
function CS.Barotrauma.ScanMission.DetermineCompleted(transitionType) end

---@protected
---@param completed boolean
function CS.Barotrauma.ScanMission.EndMissionSpecific(completed) end

---@private
function CS.Barotrauma.ScanMission.GetScanners() end

---@private
---@param scanner CS.Barotrauma.Items.Components.Scanner
---@param scanStatus CS.System.Collections.Generic.KeyValuePair<CS.Barotrauma.WayPoint, boolean>
---@param scanRadiusSquared number
---@return boolean
function CS.Barotrauma.ScanMission.IsValidScanPosition(scanner, scanStatus, scanRadiusSquared) end

---@private
---@param element CS.System.Xml.Linq.XElement
---@param parent CS.Barotrauma.Item
function CS.Barotrauma.ScanMission.LoadItem(element, parent) end

---@protected
---@param previousState integer
function CS.Barotrauma.ScanMission.MissionStateChanged(previousState) end

---@private
---@param scanner CS.Barotrauma.Items.Components.Scanner
function CS.Barotrauma.ScanMission.OnScanCompleted(scanner) end

---@private
---@param scanner CS.Barotrauma.Items.Components.Scanner
function CS.Barotrauma.ScanMission.OnScanStarted(scanner) end

---@private
function CS.Barotrauma.ScanMission.Reset() end

---@param msg CS.Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.ScanMission.ServerWrite(msg) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.ScanMission.ServerWriteInitial(msg, c) end

---@private
---@param msg CS.Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.ScanMission.ServerWriteScanTargetStatus(msg) end

---@protected
---@param level CS.Barotrauma.Level
function CS.Barotrauma.ScanMission.StartMissionSpecific(level) end

---@protected
---@param deltaTime number
function CS.Barotrauma.ScanMission.UpdateMissionSpecific(deltaTime) end

---@class CS.Barotrauma.Screen
---@field Cam CS.Barotrauma.Camera
---@field IsEditor boolean
---@field Selected CS.Barotrauma.Screen
CS.Barotrauma.Screen = {}

function CS.Barotrauma.Screen.Deselect() end

function CS.Barotrauma.Screen.Select() end

function CS.Barotrauma.Screen.SelectNull() end

---@param deltaTime number
function CS.Barotrauma.Screen.Update(deltaTime) end

---@class CS.Barotrauma.ScriptedEvent: CS.Barotrauma.Event
---@field Actions CS.Barotrauma.EventAction[]
---@field CurrentActionIndex integer
---@field CurrentState CS.Barotrauma.ScriptedEvent.State
---@field protected NonActionChildElementNames fun(): CS.Barotrauma.Identifier
---@field Targets table<CS.Barotrauma.Identifier, CS.Barotrauma.Entity[]>
---@field OnRoundEndAction CS.Barotrauma.OnRoundEndAction
---@field OnStateChanged fun()
---@field RequireBeaconStation boolean
---@field RequiredDestinationFaction CS.Barotrauma.Identifier
---@field private cachedTargets table<CS.Barotrauma.Identifier, CS.Barotrauma.Entity[]>
---@field private currentState CS.Barotrauma.ScriptedEvent.State
--- How many targets were there when they were tagged for the first time? Can be used by some EventActions to check how many entities there are still left (e.g. how much of the initial cargo still exists)
---@field private initialAmounts table<CS.Barotrauma.Identifier, integer>
---@field private invalidateTargetCache boolean
---@field private newEntitySpawned boolean
---@field private prevBotCount integer
---@field private prevControlled CS.Barotrauma.Character
---@field private prevPlayerCount integer
---@field private requiredDestinationTypes CS.Barotrauma.Identifier[]
---@field private targetPredicates table<CS.Barotrauma.Identifier, CS.Barotrauma.ScriptedEvent.TargetPredicate[]>
---@field private nonActionChildElementNames fun(): CS.Barotrauma.Identifier
---@overload fun(prefab: CS.Barotrauma.EventPrefab, seed: integer): CS.Barotrauma.ScriptedEvent
CS.Barotrauma.ScriptedEvent = {}

---@param tag CS.Barotrauma.Identifier
---@param target CS.Barotrauma.Entity
function CS.Barotrauma.ScriptedEvent.AddTarget(tag, target) end

---@param tag CS.Barotrauma.Identifier
---@param entityType CS.Barotrauma.ScriptedEvent.TargetPredicate.EntityType
---@param predicate fun(obj: CS.Barotrauma.Entity): boolean
function CS.Barotrauma.ScriptedEvent.AddTargetPredicate(tag, entityType, predicate) end

---@param entity CS.Barotrauma.Entity
function CS.Barotrauma.ScriptedEvent.EntitySpawned(entity) end

function CS.Barotrauma.ScriptedEvent.Finish() end

--- Finds all actions in the ScriptedEvent using a depth-first search (recursively going through the subactions as well). Returns a list of tuples where the first value is the indentation level (or "how deep in the hierarchy") the action is.
---@return CS.System.ValueTuple<integer, CS.Barotrauma.EventAction>[]
function CS.Barotrauma.ScriptedEvent.GetAllActions() end

---@return string
function CS.Barotrauma.ScriptedEvent.GetDebugInfo() end

---@param tag CS.Barotrauma.Identifier
---@return integer
function CS.Barotrauma.ScriptedEvent.GetInitialTargetCount(tag) end

---@param tag CS.Barotrauma.Identifier
---@return fun(): CS.Barotrauma.Entity
function CS.Barotrauma.ScriptedEvent.GetTargets(tag) end

---@param tag string
---@return string
function CS.Barotrauma.ScriptedEvent.GetTextForReplacementElement(tag) end

---@param originalEntity CS.Barotrauma.Entity
---@param newEntity CS.Barotrauma.Entity
function CS.Barotrauma.ScriptedEvent.InheritTags(originalEntity, newEntity) end

function CS.Barotrauma.ScriptedEvent.InvalidateTargetCache() end

---@return boolean
function CS.Barotrauma.ScriptedEvent.LevelMeetsRequirements() end

---@private
---@return boolean
function CS.Barotrauma.ScriptedEvent.NeedsToRefreshCachedTargets() end

---@param tag CS.Barotrauma.Identifier
function CS.Barotrauma.ScriptedEvent.RemoveTag(tag) end

--- Removes a target added with Entity). NOTE: If the entity also matches the tag through a predicate, waypoint tag or outpost NPC tag, it's still found by Identifier).
---@param tag CS.Barotrauma.Identifier
---@param target CS.Barotrauma.Entity
function CS.Barotrauma.ScriptedEvent.RemoveTarget(tag, target) end

---@param str CS.Barotrauma.LocalizedString
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.ScriptedEvent.ReplaceVariablesInEventText(str) end

---@return string
function CS.Barotrauma.ScriptedEvent.ToString() end

---@param deltaTime number
function CS.Barotrauma.ScriptedEvent.Update(deltaTime) end

---@enum CS.Barotrauma.ScriptedEvent.State
CS.Barotrauma.ScriptedEvent.State = {
    Incomplete = 0,
    Completed = 1,
    Failed = 2,
}

---@class CS.Barotrauma.ScriptedEvent.TargetPredicate
---@field Predicate fun(obj: CS.Barotrauma.Entity): boolean
---@field Type CS.Barotrauma.ScriptedEvent.TargetPredicate.EntityType
---@overload fun(original: CS.Barotrauma.ScriptedEvent.TargetPredicate): CS.Barotrauma.ScriptedEvent.TargetPredicate
---@overload fun(Type: CS.Barotrauma.ScriptedEvent.TargetPredicate.EntityType, Predicate: (fun(obj: CS.Barotrauma.Entity): boolean)): CS.Barotrauma.ScriptedEvent.TargetPredicate
CS.Barotrauma.ScriptedEvent.TargetPredicate = {}

---@enum CS.Barotrauma.ScriptedEvent.TargetPredicate.EntityType
CS.Barotrauma.ScriptedEvent.TargetPredicate.EntityType = {
    Character = 0,
    Hull = 1,
    Item = 2,
    Structure = 3,
    Submarine = 4,
}

--- DateTime wrapper that tries to offer a reliable string representation that's also human-friendly
---@class CS.Barotrauma.SerializableDateTime
---@field LocalNow CS.Barotrauma.SerializableDateTime
---@field Ticks integer
---@field UtcNow CS.Barotrauma.SerializableDateTime
---@field TimeZone CS.Barotrauma.SerializableTimeZone
---@field private value CS.System.DateTime
---@operator add(CS.System.TimeSpan): CS.Barotrauma.SerializableDateTime
---@operator sub(CS.System.TimeSpan): CS.Barotrauma.SerializableDateTime
---@operator sub(CS.Barotrauma.SerializableDateTime): CS.System.TimeSpan
---@overload fun(value: CS.System.DateTime): CS.Barotrauma.SerializableDateTime
---@overload fun(value: CS.System.DateTime, timeZone: CS.Barotrauma.SerializableTimeZone): CS.Barotrauma.SerializableDateTime
CS.Barotrauma.SerializableDateTime = {}

---@param other CS.Barotrauma.SerializableDateTime
---@return integer
function CS.Barotrauma.SerializableDateTime.CompareTo(other) end

---@param other CS.Barotrauma.SerializableDateTime
---@return boolean
---@overload fun(obj: any): boolean
function CS.Barotrauma.SerializableDateTime.Equals(other) end

---@param unixTime integer
---@return CS.Barotrauma.SerializableDateTime
function CS.Barotrauma.SerializableDateTime.FromLocalUnixTime(unixTime) end

---@param unixTime integer
---@return CS.Barotrauma.SerializableDateTime
function CS.Barotrauma.SerializableDateTime.FromUtcUnixTime(unixTime) end

---@return integer
function CS.Barotrauma.SerializableDateTime.GetHashCode() end

---@private
---@param ... CS.System.ValueTuple<integer, string>
---@return string
function CS.Barotrauma.SerializableDateTime.MakeString(...) end

---@param str string
---@return CS.Barotrauma.Option<CS.Barotrauma.SerializableDateTime>
function CS.Barotrauma.SerializableDateTime.Parse(str) end

---@return CS.Barotrauma.SerializableDateTime
function CS.Barotrauma.SerializableDateTime.ToLocal() end

---@return string
function CS.Barotrauma.SerializableDateTime.ToLocalUserString() end

---@return CS.System.DateTime
function CS.Barotrauma.SerializableDateTime.ToLocalValue() end

---@return string
function CS.Barotrauma.SerializableDateTime.ToString() end

---@return integer
function CS.Barotrauma.SerializableDateTime.ToUnixTime() end

---@return CS.Barotrauma.SerializableDateTime
function CS.Barotrauma.SerializableDateTime.ToUtc() end

---@return CS.System.DateTime
function CS.Barotrauma.SerializableDateTime.ToUtcValue() end

---@private
---@param kind CS.System.DateTimeKind
---@return CS.System.DateTime
function CS.Barotrauma.SerializableDateTime.UnixEpoch(kind) end

---@class CS.Barotrauma.SerializableProperty
---@field Attributes CS.System.Attribute[]
---@field Name string
---@field OverridePrefabValues boolean
---@field PropertyInfo CS.System.Reflection.PropertyInfo
---@field PropertyType CS.System.Type
---@field private cachedProperties table<CS.System.Type, table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>>
---@field private supportedTypes table<CS.System.Type, string>
---@overload fun(property: CS.System.Reflection.PropertyInfo): CS.Barotrauma.SerializableProperty
CS.Barotrauma.SerializableProperty = {}

---@param obj any
---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.SerializableProperty.AdditionalDeserializeProperties(obj, element) end

---@param obj any
---@param element CS.System.Xml.Linq.XElement
---@return table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
function CS.Barotrauma.SerializableProperty.DeserializeProperties(obj, element) end

--- Deserializes a single named property on the given object from the XML element if a matching attribute exists, otherwise resets it to the default. Basically a singular version of XElement).
---@param obj any
---@param propertyName string
---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.SerializableProperty.DeserializeProperty(obj, propertyName, element) end

---@param parentObject any
---@return boolean
function CS.Barotrauma.SerializableProperty.GetBoolValue(parentObject) end

---@param parentObject any
---@return number
function CS.Barotrauma.SerializableProperty.GetFloatValue(parentObject) end

---@param obj any
---@return table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
function CS.Barotrauma.SerializableProperty.GetProperties(obj) end

---@param type CS.System.Type
---@return string
function CS.Barotrauma.SerializableProperty.GetSupportedTypeName(type) end

---@param parentObject any
---@return any
function CS.Barotrauma.SerializableProperty.GetValue(parentObject) end

---@private
---@param stringArrayValues string
---@return CS.Barotrauma.Identifier[]
function CS.Barotrauma.SerializableProperty.ParseIdentifierArray(stringArrayValues) end

---@private
---@param stringArrayValues string
---@return string[]
function CS.Barotrauma.SerializableProperty.ParseStringArray(stringArrayValues) end

function CS.Barotrauma.SerializableProperty.PurgeCache() end

---@param obj CS.Barotrauma.ISerializableEntity
---@param element CS.System.Xml.Linq.XElement
---@param saveIfDefault? boolean
---@param ignoreEditable? boolean
function CS.Barotrauma.SerializableProperty.SerializeProperties(obj, element, saveIfDefault, ignoreEditable) end

---@param parentObject any
---@param val any
function CS.Barotrauma.SerializableProperty.SetValue(parentObject, val) end

--- Try getting the values of some commonly used properties directly without reflection
---@private
---@param parentObject any
---@return boolean
---@return boolean
function CS.Barotrauma.SerializableProperty.TryGetBoolValueWithoutReflection(parentObject) end

--- Try getting the values of some commonly used properties directly without reflection
---@private
---@param parentObject any
---@return boolean
---@return number
function CS.Barotrauma.SerializableProperty.TryGetFloatValueWithoutReflection(parentObject) end

--- Try getting the values of some commonly used properties directly without reflection
---@private
---@param parentObject any
---@return boolean
---@return string
function CS.Barotrauma.SerializableProperty.TryGetStringValueWithoutReflection(parentObject) end

--- Try getting the values of some commonly used properties directly without reflection
---@private
---@param parentObject any
---@return any
function CS.Barotrauma.SerializableProperty.TryGetValueWithoutReflection(parentObject) end

--- Try setting the values of some commonly used properties directly without reflection
---@private
---@param parentObject any
---@param value boolean
---@return boolean
function CS.Barotrauma.SerializableProperty.TrySetBoolValueWithoutReflection(parentObject, value) end

--- Try setting the values of some commonly used properties directly without reflection
---@private
---@param parentObject any
---@param value number
---@return boolean
function CS.Barotrauma.SerializableProperty.TrySetFloatValueWithoutReflection(parentObject, value) end

---@param parentObject any
---@param value string
---@return boolean
---@overload fun(parentObject: any, value: any): boolean
---@overload fun(parentObject: any, value: number): boolean
---@overload fun(parentObject: any, value: boolean): boolean
---@overload fun(parentObject: any, value: integer): boolean
function CS.Barotrauma.SerializableProperty.TrySetValue(parentObject, value) end

--- Upgrade the properties of an entity saved with an older version of the game. Properties that should be upgraded are defined using "Upgrade" elements in the config file. for example, would force the scale of the entity to 0.5 if it was saved with a version prior to 0.9.2.0. An upgrade can also target a specific component of an item, either by defining it inside the component: eg. or by naming the component inside the Upgrade element: eg. NOTE (especially for Holdable): Upgrades inside a component are applied while the component is loading, item-level ones only after all the components have loaded. Holdable caches the message and the required items while loading and then restores them when attached, so it has to be upgraded from inside the component.
---@param entity CS.Barotrauma.ISerializableEntity
---@param configElement CS.Barotrauma.ContentXElement
---@param savedVersion CS.System.Version
function CS.Barotrauma.SerializableProperty.UpgradeGameVersion(entity, configElement, savedVersion) end

---@generic T
---@param generic0 userdata
---@return T
function CS.Barotrauma.SerializableProperty.GetAttribute(generic0) end

---@class CS.Barotrauma.SerializableTimeZone
---@field LocalTimeZone CS.Barotrauma.SerializableTimeZone
--- Diff from UTC
---@field Value CS.System.TimeSpan
---@field private hours integer
---@field private minutes integer
---@field private sign string
---@overload fun(value: CS.System.TimeSpan): CS.Barotrauma.SerializableTimeZone
CS.Barotrauma.SerializableTimeZone = {}

---@param dateTime CS.System.DateTime
---@return CS.Barotrauma.SerializableTimeZone
function CS.Barotrauma.SerializableTimeZone.FromDateTime(dateTime) end

---@return integer
function CS.Barotrauma.SerializableTimeZone.GetHashCode() end

---@param str string
---@return CS.Barotrauma.Option<CS.Barotrauma.SerializableTimeZone>
function CS.Barotrauma.SerializableTimeZone.Parse(str) end

---@return string
function CS.Barotrauma.SerializableTimeZone.ToString() end

---@class CS.Barotrauma.ServerExecutableFile: CS.Barotrauma.OtherFile
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.ServerExecutableFile
CS.Barotrauma.ServerExecutableFile = {}

---@param path CS.Barotrauma.ContentPath
---@return CS.Barotrauma.ContentPath
function CS.Barotrauma.ServerExecutableFile.MutateContentPath(path) end

---@class CS.Barotrauma.ServerMsgLString: CS.Barotrauma.LocalizedString
---@field Loaded boolean
---@field UsingDefaultLanguageAsFallback boolean
---@field private loadedSuccessfully CS.Barotrauma.LocalizedString.LoadedSuccessfully
---@field private messageSplit string[]
---@field private serverMessage string
---@field private messageFormatters table<CS.Barotrauma.Identifier, fun(arg: string): string>
---@field private reFormattedMessage CS.System.Text.RegularExpressions.Regex
---@field private reReplacedMessage CS.System.Text.RegularExpressions.Regex
---@field private serverMessageCharacters fun(): string
---@operator len: integer
---@overload fun(serverMsg: string): CS.Barotrauma.ServerMsgLString
CS.Barotrauma.ServerMsgLString = {}

---@private
---@param message string
---@return boolean
function CS.Barotrauma.ServerMsgLString.IsServerMessageWithVariables(message) end

function CS.Barotrauma.ServerMsgLString.RetrieveValue() end

---@enum CS.Barotrauma.SetDataAction.OperationType
CS.Barotrauma.SetDataAction.OperationType = {
    Set = 0,
    Multiply = 1,
    Add = 2,
}

--- Sets the state of the event.
---@class CS.Barotrauma.SetEventStateAction: CS.Barotrauma.EventAction
---@field State CS.Barotrauma.ScriptedEvent.State
---@field TargetTag CS.Barotrauma.Identifier
---@field private isFinished boolean
---@overload fun(parentEvent: CS.Barotrauma.ScriptedEvent, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.SetEventStateAction
CS.Barotrauma.SetEventStateAction = {}

---@param goTo string
---@return boolean
---@return string
function CS.Barotrauma.SetEventStateAction.IsFinished(goTo) end

---@param shouldEndConversations? boolean
function CS.Barotrauma.SetEventStateAction.Reset(shouldEndConversations) end

---@return string
function CS.Barotrauma.SetEventStateAction.ToDebugString() end

---@param deltaTime number
function CS.Barotrauma.SetEventStateAction.Update(deltaTime) end

---@class CS.Barotrauma.ShipCommandManager
---@field CommandedSubmarine CS.Barotrauma.Submarine
---@field Commander CS.Barotrauma.AICharacter
---@field Enabled boolean
---@field NavigationState CS.Barotrauma.ShipCommandManager.NavigationStates
--- Potential enemy submarine.
---@field TargetSubmarines fun(): CS.Barotrauma.Submarine
---@field AllowPatrolling boolean
---@field AllowRamming boolean
---@field private BoardingPodLauncherTag CS.Barotrauma.Identifier
---@field private BoardingPodTag CS.Barotrauma.Identifier
--- How close to a patrol position must the sub be to consider the position reached and to start heading towards the next position.
---@field CloseEnoughToPatrolPosition number
---@field EnemyCharacters CS.Barotrauma.Character[]
--- Positions the ship will navigate through (in order).
---@field PatrolPositions CS.Microsoft.Xna.Framework.Vector2[]
--- Is issuing orders only allowed to characters with an appropriate job (e.g. only engineers operate the reactor, security operates turrets)
---@field RequireJobAppropriateOrders boolean
---@field ShipIssueWorkers CS.Barotrauma.ShipIssueWorker[]
---@field StopObjectivesIfHostilesOnBoard boolean
---@field private activeCharacters CS.Barotrauma.Character[]
---@field private alliedCharacters CS.Barotrauma.Character[]
---@field private attendedIssues CS.Barotrauma.ShipIssueWorker[]
---@field private availableIssues CS.Barotrauma.ShipIssueWorker[]
--- Cooldown during which the crew won't attempt boarding. We start with the cooldown set so the sub doesn't start boarding immediately at the start of the round.
---@field private boardingCooldownTimer number
--- Timer for launching the boarding pod once in position. If launching the pod takes too long for whatever reason (bot can't find a pod or load it into a loader?), the boarding attempt is aborted.
---@field private boardingPodLaunchTimer number
---@field private boardingPodLaunchers CS.Barotrauma.Items.Components.Turret[]
---@field private crew CS.Barotrauma.Character[]
---@field private currentFiringPosition CS.Barotrauma.ShipCommandManager.FiringPosition
---@field private currentPendingBoarders CS.Barotrauma.Character[]
---@field private decisionInterval number
---@field private decisionTimer number
---@field private forceChangeFiringPositionDelay number
---@field private initialAmmoChecked boolean
---@field private navigationInterval number
---@field private navigationState CS.Barotrauma.ShipCommandManager.NavigationStates
---@field private navigationTimer number
---@field private potentialFiringPositions CS.Barotrauma.ShipCommandManager.FiringPosition[]
---@field private previousFiringPositions fun(): CS.Barotrauma.ShipCommandManager.FiringPosition
--- When above zero, the ship won't attempt to ram again (but it will still finish the ongoing ram if any).
---@field private rammingCooldownTimer number
---@field private rammingTarget CS.Barotrauma.Submarine
---@field private refreshFiringPositionsDelay number
---@field private shipGlobalIssues CS.Barotrauma.ShipGlobalIssue[]
---@field private steering CS.Barotrauma.Items.Components.Steering
---@field private targetSubmarines CS.Barotrauma.Submarine[]
---@field private timeSinceLastCommandDecision number
---@field private timeSinceLastNavigation number
---@field private timeUntilRam number
---@field private turrets CS.Barotrauma.Items.Components.Turret[]
---@field private BoardingCooldown number
---@field private CloseEnoughToFiringPosition number
---@field private ForceChangeFiringPositionInterval number
---@field private IssueDevotionBuffer number
---@field private MaxBoardingPodLaunchWaitTime number
---@field MinimumIssueThreshold number
---@field private RamTimerMax number
---@field private RammingCooldown number
---@field private RefreshFiringPositionsInterval number
---@overload fun(commander: CS.Barotrauma.AICharacter): CS.Barotrauma.ShipCommandManager
CS.Barotrauma.ShipCommandManager = {}

--- Can the character keep doing an order they've already been given? Less strict than Character), since the character may be outside (e.g. swimming to repair something) or in a sub connected to the commanded submarine.
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.ShipCommandManager.AbleToContinueOrder(character) end

---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.ShipCommandManager.AbleToTakeOrder(character) end

--- Finds the best available ammo (based on BotPriority) in the sub and loads it into the turrets' loaders. Simplifies things for AI: even though bots can choose the best ammo when reloading an empty loader, they won't attempt to switch the ammo in an already loaded loader - this takes care of that and allows the AI to start with the best ammo without having to first use up the probably-most-basic ammo that the sub spawned with.
---@private
function CS.Barotrauma.ShipCommandManager.ChooseInitialAmmo() end

---@private
---@return CS.Barotrauma.AICharacter
function CS.Barotrauma.ShipCommandManager.ChooseNewCommander() end

---@private
function CS.Barotrauma.ShipCommandManager.DecideAttackBehavior() end

---@private
function CS.Barotrauma.ShipCommandManager.EndBoarding() end

---@private
---@param turrets fun(): CS.Barotrauma.Items.Components.Turret
---@param prioritizeOwnTurretFiringCoverage boolean
function CS.Barotrauma.ShipCommandManager.FindFiringPositions(turrets, prioritizeOwnTurretFiringCoverage) end

---@private
---@return CS.Barotrauma.Submarine
function CS.Barotrauma.ShipCommandManager.GetClosestTargetSubmarine() end

---@param potentialEnemySubmarine fun(): CS.Barotrauma.Submarine
---@param crew fun(): CS.Barotrauma.Character
function CS.Barotrauma.ShipCommandManager.InitializeShipCommandManager(potentialEnemySubmarine, crew) end

---@private
function CS.Barotrauma.ShipCommandManager.InitiateBoarding() end

---@private
---@param turret CS.Barotrauma.Items.Components.Turret
---@param checkRange? boolean
---@return boolean
---@return CS.Barotrauma.Hull
function CS.Barotrauma.ShipCommandManager.IsEnemyHullWithinAimingRange(turret, checkRange) end

---@private
---@param otherTeam CS.Barotrauma.CharacterTeamType
---@return boolean
function CS.Barotrauma.ShipCommandManager.IsFriendlyTeam(otherTeam) end

---@private
---@param range number
---@param distanceSquared number
---@return boolean
function CS.Barotrauma.ShipCommandManager.IsWithinRange(range, distanceSquared) end

---@private
---@param selectedLauncher CS.Barotrauma.Items.Components.Turret
---@param boarder CS.Barotrauma.Character
---@param targetSub CS.Barotrauma.Submarine
function CS.Barotrauma.ShipCommandManager.LaunchBoardingPod(selectedLauncher, boarder, targetSub) end

---@param text string
function CS.Barotrauma.ShipCommandManager.LogDebugMessage(text) end

---@private
function CS.Barotrauma.ShipCommandManager.StartNavigateToBoardingPodFiringPosition() end

--- Makes the crew stop fighting against the target submarines, and just remain at their current position.
function CS.Barotrauma.ShipCommandManager.StopFighting() end

---@private
function CS.Barotrauma.ShipCommandManager.StopRamming() end

---@param structure CS.Barotrauma.MapEntity
---@param damageAmount number
---@param attacker CS.Barotrauma.Character
function CS.Barotrauma.ShipCommandManager.StructureDamaged(structure, damageAmount, attacker) end

---@param character CS.Barotrauma.Character
---@param deltaTime number
function CS.Barotrauma.ShipCommandManager.Update(character, deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.ShipCommandManager.UpdateCommandDecision(deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.ShipCommandManager.UpdateNavigateToBoardingPodFiringPosition(deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.ShipCommandManager.UpdateNavigateToFiringPosition(deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.ShipCommandManager.UpdateNavigation(deltaTime) end

---@private
function CS.Barotrauma.ShipCommandManager.UpdatePatrol() end

---@private
---@param deltaTime number
function CS.Barotrauma.ShipCommandManager.UpdateRamming(deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.ShipCommandManager.UpdateReadyToLaunchBoardingPod(deltaTime) end

---@private
function CS.Barotrauma.ShipCommandManager.UpdateStationary() end

---@class CS.Barotrauma.ShipCommandManager.FiringPosition
---@field EnemyTurretDanger number
---@field Identifier CS.Barotrauma.Identifier
---@field MyTurretCoverage number
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field Priority number
---@overload fun(original: CS.Barotrauma.ShipCommandManager.FiringPosition): CS.Barotrauma.ShipCommandManager.FiringPosition
---@overload fun(Position: CS.Microsoft.Xna.Framework.Vector2, MyTurretCoverage: number, EnemyTurretDanger: number, Identifier: CS.Barotrauma.Identifier): CS.Barotrauma.ShipCommandManager.FiringPosition
CS.Barotrauma.ShipCommandManager.FiringPosition = {}

---@enum CS.Barotrauma.ShipCommandManager.NavigationStates
CS.Barotrauma.ShipCommandManager.NavigationStates = {
    Stationary = 0,
    Patrol = 1,
    Ram = 2,
    NavigateToFiringPosition = 3,
    NavigateToBoardingPodFiringPosition = 4,
    ReadyToLaunchBoardingPod = 5,
}

---@class CS.Barotrauma.ShipGlobalIssue
---@field GlobalImportance number
---@field protected shipCommandManager CS.Barotrauma.ShipCommandManager
CS.Barotrauma.ShipGlobalIssue = {}

function CS.Barotrauma.ShipGlobalIssue.CalculateGlobalIssue() end

---@class CS.Barotrauma.ShipIssueWorker
---@field Active boolean
---@field AllowEasySwitching boolean
---@field protected CommandingCharacter CS.Barotrauma.Character
---@field CurrentOrder CS.Barotrauma.Order
---@field CurrentRedundancy number
---@field Importance number
---@field Option CS.Barotrauma.Identifier
---@field OrderedCharacter CS.Barotrauma.Character
---@field RedundantIssueModifier number
---@field StopIfHostilesOnBoard boolean
---@field SuggestedOrder CS.Barotrauma.Order
---@field TargetItem CS.Barotrauma.Item
---@field TargetItemComponent CS.Barotrauma.Items.Components.ItemComponent
---@field TimeSinceLastAttempt number
---@field private importance number
---@field shipCommandManager CS.Barotrauma.ShipCommandManager
---@field MaxImportance number
---@field MinImportance number
CS.Barotrauma.ShipIssueWorker = {}

---@param hostilesOnBoard boolean
---@return number
function CS.Barotrauma.ShipIssueWorker.CalculateImportance(hostilesOnBoard) end

function CS.Barotrauma.ShipIssueWorker.CalculateImportanceSpecific() end

---@protected
---@return boolean
function CS.Barotrauma.ShipIssueWorker.IsIssueViable() end

---@param timeSinceLastCheck? number
---@return boolean
function CS.Barotrauma.ShipIssueWorker.OrderAttendedTo(timeSinceLastCheck) end

function CS.Barotrauma.ShipIssueWorker.RemoveOrder() end

---@param orderedCharacter CS.Barotrauma.Character
function CS.Barotrauma.ShipIssueWorker.SetOrder(orderedCharacter) end

---@class CS.Barotrauma.SimplePerformanceData
---@field ElapsedTicks integer
---@field Identifier string
---@overload fun(identifier: string, elapsedTicks: integer): CS.Barotrauma.SimplePerformanceData
CS.Barotrauma.SimplePerformanceData = {}

---@class CS.Barotrauma.Skill
--- Description of the skill, shown e.g. as a tooltip on the skill name. Empty if the skill has no description text.
---@field Description CS.Barotrauma.LocalizedString
---@field DisplayName CS.Barotrauma.LocalizedString
--- The highest skill level during the round (before any death penalties were applied)
---@field HighestLevelDuringRound number
---@field Icon CS.Barotrauma.Sprite
---@field IsOutpostSkill boolean
---@field Level number
---@field Identifier CS.Barotrauma.Identifier
---@field PriceMultiplier number
---@field private iconJobId CS.Barotrauma.Identifier
---@field private level number
--- The "normal" maximum skill level. It's possible to go above this with certain talents, see MaximumSkillWithTalents.
---@field DefaultMaximumSkill number
---@overload fun(identifier: CS.Barotrauma.Identifier, level: number): CS.Barotrauma.Skill
---@overload fun(prefab: CS.Barotrauma.SkillPrefab, isPvP: boolean, randSync: CS.Barotrauma.Rand.RandSync): CS.Barotrauma.Skill
CS.Barotrauma.Skill = {}

---@private
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.Skill.GetIconJobId() end

--- Increase the skill level by a value. Handles clamping the level above the maximum. Note that if the skill level is already above maximum (if it for example has been set by console commands), it's allowed to stay at that level, but not to increase further.
---@param value number
---@param canIncreasePastDefaultMaximumSkill boolean
function CS.Barotrauma.Skill.IncreaseSkill(value, canIncreasePastDefaultMaximumSkill) end

--- Performs a skill check and executes either the Success or Failure child actions depending on whether the check succeeds.
---@class CS.Barotrauma.SkillCheckAction: CS.Barotrauma.BinaryOptionAction
---@field ProbabilityBased boolean
---@field RequiredLevel number
---@field RequiredSkill CS.Barotrauma.Identifier
---@field TargetTag CS.Barotrauma.Identifier
---@overload fun(parentEvent: CS.Barotrauma.ScriptedEvent, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.SkillCheckAction
CS.Barotrauma.SkillCheckAction = {}

---@protected
---@return boolean | nil
function CS.Barotrauma.SkillCheckAction.DetermineSuccess() end

---@return string
function CS.Barotrauma.SkillCheckAction.ToDebugString() end

---@class CS.Barotrauma.SkillPrefab
---@field IsPrimarySkill boolean
---@field Identifier CS.Barotrauma.Identifier
--- How much this skill affects characters' hiring cost
---@field PriceMultiplier number
---@field private levelRange CS.Barotrauma.Range<number>
---@field private levelRangePvP CS.Barotrauma.Range<number>
---@overload fun(element: CS.Barotrauma.ContentXElement): CS.Barotrauma.SkillPrefab
CS.Barotrauma.SkillPrefab = {}

---@param isPvP boolean
---@return CS.Barotrauma.Range<number>
function CS.Barotrauma.SkillPrefab.GetLevelRange(isPvP) end

---@class CS.Barotrauma.SkillRequirementHint
---@field Level number
---@field Skill CS.Barotrauma.Identifier
---@field SkillName CS.Barotrauma.LocalizedString
---@overload fun(element: CS.Barotrauma.ContentXElement): CS.Barotrauma.SkillRequirementHint
CS.Barotrauma.SkillRequirementHint = {}

---@param skillLevel integer
---@param levelColorTag string
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.SkillRequirementHint.GetFormattedText(skillLevel, levelColorTag) end

---@class CS.Barotrauma.SkillSettings: CS.Barotrauma.Prefab
---@field AssistantSkillIncreaseMultiplier number
---@field Current CS.Barotrauma.SkillSettings
---@field MaximumSkillWithTalents number
---@field Name string
---@field OutpostSkills CS.Barotrauma.Identifier[]
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field SingleRoundSkillGainMultiplier number
---@field SkillIncreaseExponent number
---@field SkillIncreasePerCprRevive number
---@field SkillIncreasePerFabricatorRequiredSkill number
---@field SkillIncreasePerFriendlyHealed number
---@field SkillIncreasePerHostileDamage number
---@field SkillIncreasePerRepair number
---@field SkillIncreasePerRepairedStructureDamage number
---@field SkillIncreasePerSabotage number
---@field SkillIncreasePerSecondWhenOperatingTurret number
---@field SkillIncreasePerSecondWhenSteering number
---@field private skillIncreasePerCprRevive number
---@field private skillIncreasePerFabricatorRequiredSkill number
---@field private skillIncreasePerFriendlyHealed number
---@field private skillIncreasePerHostileDamage number
---@field private skillIncreasePerRepair number
---@field private skillIncreasePerRepairedStructureDamage number
---@field private skillIncreasePerSabotage number
---@field private skillIncreasePerSecondWhenOperatingTurret number
---@field private skillIncreasePerSecondWhenSteering number
---@field Prefabs fun(): CS.Barotrauma.SkillSettings
---@overload fun(element: CS.System.Xml.Linq.XElement, file: CS.Barotrauma.SkillSettingsFile): CS.Barotrauma.SkillSettings
CS.Barotrauma.SkillSettings = {}

function CS.Barotrauma.SkillSettings.Dispose() end

---@private
---@return number
function CS.Barotrauma.SkillSettings.GetCurrentSkillGainMultiplier() end

---@class CS.Barotrauma.SkillSettingsFile: CS.Barotrauma.ContentFile
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.SkillSettingsFile
CS.Barotrauma.SkillSettingsFile = {}

function CS.Barotrauma.SkillSettingsFile.LoadFile() end

function CS.Barotrauma.SkillSettingsFile.Sort() end

function CS.Barotrauma.SkillSettingsFile.UnloadFile() end

---@class CS.Barotrauma.SlideshowPrefab: CS.Barotrauma.Prefab
---@field Slides CS.Barotrauma.SlideshowPrefab.Slide[]
---@field Prefabs fun(): CS.Barotrauma.SlideshowPrefab
---@overload fun(file: CS.Barotrauma.ContentFile, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.SlideshowPrefab
CS.Barotrauma.SlideshowPrefab = {}

function CS.Barotrauma.SlideshowPrefab.Dispose() end

---@class CS.Barotrauma.SlideshowPrefab.Slide
---@field FadeInDelay number
---@field FadeInDuration number
---@field FadeOutDuration number
---@field Portrait CS.Barotrauma.Sprite
---@field PressAnyKeyDelay number
---@field Text CS.Barotrauma.LocalizedString
---@field TextFadeInDelay number
---@field TextFadeInDuration number
---@overload fun(element: CS.Barotrauma.ContentXElement): CS.Barotrauma.SlideshowPrefab.Slide
CS.Barotrauma.SlideshowPrefab.Slide = {}

---@class CS.Barotrauma.SlideshowsFile: CS.Barotrauma.GenericPrefabFile<CS.Barotrauma.SlideshowPrefab>
---@field protected Prefabs fun(): CS.Barotrauma.SlideshowPrefab
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.SlideshowsFile
CS.Barotrauma.SlideshowsFile = {}

---@protected
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.SlideshowPrefab
function CS.Barotrauma.SlideshowsFile.CreatePrefab(element) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.SlideshowsFile.MatchesPlural(identifier) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.SlideshowsFile.MatchesSingular(identifier) end

---@class CS.Barotrauma.SoldItem
---@field ID integer
---@field ItemPrefab CS.Barotrauma.ItemPrefab
---@field Origin CS.Barotrauma.SoldItem.SellOrigin
---@field Removed boolean
---@field SellerID integer
---@overload fun(itemPrefab: CS.Barotrauma.ItemPrefab, id: integer, removed: boolean, sellerId: integer, origin: CS.Barotrauma.SoldItem.SellOrigin): CS.Barotrauma.SoldItem
CS.Barotrauma.SoldItem = {}

---@param id integer
function CS.Barotrauma.SoldItem.SetItemId(id) end

---@enum CS.Barotrauma.SoldItem.SellOrigin
CS.Barotrauma.SoldItem.SellOrigin = {
    Character = 0,
    Submarine = 1,
}

---@class CS.Barotrauma.SoundsFile: CS.Barotrauma.OtherFile
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.SoundsFile
CS.Barotrauma.SoundsFile = {}

---@enum CS.Barotrauma.SpawnAction.SpawnLocationType
CS.Barotrauma.SpawnAction.SpawnLocationType = {
    Any = 0,
    MainSub = 1,
    Outpost = 2,
    OutsideOutpost = 3,
    MainPath = 4,
    Cave = 5,
    AbyssCave = 6,
    Ruin = 7,
    Wreck = 8,
    BeaconStation = 9,
    NearMainSub = 10,
}

---@enum CS.Barotrauma.SpawnType
CS.Barotrauma.SpawnType = {
    Path = 0,
    Human = 1,
    Enemy = 2,
    Cargo = 4,
    Corpse = 8,
    Submarine = 16,
    ExitPoint = 32,
    Disabled = 64,
}

---@class CS.Barotrauma.SplitLString: CS.Barotrauma.LocalizedString
---@field Loaded boolean
---@field UsingDefaultLanguageAsFallback boolean
---@field private index integer
---@field private loaded boolean
---@field private splitter CS.Barotrauma.LStringSplitter
---@operator len: integer
---@overload fun(splitter: CS.Barotrauma.LStringSplitter, index: integer): CS.Barotrauma.SplitLString
CS.Barotrauma.SplitLString = {}

function CS.Barotrauma.SplitLString.RetrieveValue() end

---@class CS.Barotrauma.Sprite
---@field Compress boolean
---@field Depth number
--- Identifier of the Map Entity so that we can link the sprite to its owner.
---@field EntityIdentifier CS.Barotrauma.Identifier
---@field FilePath CS.Barotrauma.ContentPath
---@field FullPath string
---@field LazyLoad boolean
---@field Name string
--- In pixels
---@field Origin CS.Microsoft.Xna.Framework.Vector2
--- 0 - 1
---@field RelativeOrigin CS.Microsoft.Xna.Framework.Vector2
---@field RelativeSize CS.Microsoft.Xna.Framework.Vector2
--- Reference to the xml element from where the sprite was created. Can be null if the sprite was not defined in xml!
---@field SourceElement CS.Barotrauma.ContentXElement
---@field SourceRect CS.Microsoft.Xna.Framework.Rectangle
---@field private _relativeOrigin CS.Microsoft.Xna.Framework.Vector2
---@field protected depth number
---@field protected offset CS.Microsoft.Xna.Framework.Vector2
---@field protected origin CS.Microsoft.Xna.Framework.Vector2
---@field rotation number
---@field size CS.Microsoft.Xna.Framework.Vector2
---@field private sourceRect CS.Microsoft.Xna.Framework.Rectangle
---@field SpriteElementNames string[]
---@overload fun(newFile: string, newOrigin: CS.Microsoft.Xna.Framework.Vector2): CS.Barotrauma.Sprite
---@overload fun(newFile: string, sourceRectangle: (CS.Microsoft.Xna.Framework.Rectangle | nil), origin: (CS.Microsoft.Xna.Framework.Vector2 | nil), rotation?: number): CS.Barotrauma.Sprite
---@overload fun(element: CS.Barotrauma.ContentXElement, path?: string, file?: string, lazyLoad?: boolean, sourceRectScale?: number): CS.Barotrauma.Sprite
CS.Barotrauma.Sprite = {}

---@protected
function CS.Barotrauma.Sprite.Finalize() end

--- Creates a supposedly unique identifier from the parent element. If the parent element is not found, uses the sprite element. TODO: If there are multiple elements with exactly the same data, the ids will fail. -> Is there a better way to identify the sprites? ALSO TODO: delete :)
---@param sourceElement CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.Sprite.GetIdentifier(sourceElement) end

---@private
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.Sprite.GetLocalizationOverrideElement() end

---@private
---@param newFile string
---@param sourceRectangle CS.Microsoft.Xna.Framework.Rectangle | nil
---@param newOrigin CS.Microsoft.Xna.Framework.Vector2 | nil
---@param newOffset CS.Microsoft.Xna.Framework.Vector2 | nil
---@param newRotation? number
function CS.Barotrauma.Sprite.Init(newFile, sourceRectangle, newOrigin, newOffset, newRotation) end

---@package
---@param spriteParams CS.Barotrauma.RagdollParams.SpriteParams
---@param isFlipped boolean
function CS.Barotrauma.Sprite.LoadParams(spriteParams, isFlipped) end

---@param path? string
---@param file? string
---@return boolean
function CS.Barotrauma.Sprite.ParseTexturePath(path, file) end

--- Works only if there is a name attribute defined for the sprite. For items and structures, the entity id or name is used if the sprite's name attribute is not defined.
function CS.Barotrauma.Sprite.ReloadXML() end

function CS.Barotrauma.Sprite.Remove() end

---@return string
function CS.Barotrauma.Sprite.ToString() end

---@class CS.Barotrauma.SpriteSheet: CS.Barotrauma.Sprite
---@field FrameCount integer
---@field FrameSize CS.Microsoft.Xna.Framework.Point
---@field private emptyFrames integer
---@field private sourceRects CS.Microsoft.Xna.Framework.Rectangle[]
---@overload fun(element: CS.Barotrauma.ContentXElement, path?: string, file?: string): CS.Barotrauma.SpriteSheet
---@overload fun(filePath: string, columnCount: integer, rowCount: integer, origin: CS.Microsoft.Xna.Framework.Vector2, sourceRect: (CS.Microsoft.Xna.Framework.Rectangle | nil)): CS.Barotrauma.SpriteSheet
CS.Barotrauma.SpriteSheet = {}

---@private
---@param columnCount integer
---@param rowCount integer
function CS.Barotrauma.SpriteSheet.Init(columnCount, rowCount) end

---@class CS.Barotrauma.SquareLine
---@field Points CS.Microsoft.Xna.Framework.Vector2[]
---@field Type CS.Barotrauma.SquareLine.LineType
---@overload fun(Points: CS.Microsoft.Xna.Framework.Vector2[], Type: CS.Barotrauma.SquareLine.LineType): CS.Barotrauma.SquareLine
CS.Barotrauma.SquareLine = {}

---@enum CS.Barotrauma.SquareLine.LineType
CS.Barotrauma.SquareLine.LineType = {
    FourPointForwardsLine = 0,
    SixPointBackwardsLine = 1,
}

---@class CS.Barotrauma.StartItem
---@field Amount integer
---@field Item CS.Barotrauma.Identifier
---@field MultiPlayerOnly boolean
---@overload fun(element: CS.System.Xml.Linq.XElement): CS.Barotrauma.StartItem
CS.Barotrauma.StartItem = {}

--- Additive sets of items spawned only at the start of the game.
---@class CS.Barotrauma.StartItemSet: CS.Barotrauma.PrefabWithUintIdentifier
---@field Items CS.Barotrauma.StartItem[]
--- The order in which the sets are displayed in menus
---@field Order integer
---@field Sets fun(): CS.Barotrauma.StartItemSet
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.StartItemsFile): CS.Barotrauma.StartItemSet
CS.Barotrauma.StartItemSet = {}

function CS.Barotrauma.StartItemSet.Dispose() end

---@class CS.Barotrauma.StartItemsFile: CS.Barotrauma.GenericPrefabFile<CS.Barotrauma.StartItemSet>
---@field protected Prefabs fun(): CS.Barotrauma.StartItemSet
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.StartItemsFile
CS.Barotrauma.StartItemsFile = {}

---@protected
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.StartItemSet
function CS.Barotrauma.StartItemsFile.CreatePrefab(element) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.StartItemsFile.MatchesPlural(identifier) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.StartItemsFile.MatchesSingular(identifier) end

---@enum CS.Barotrauma.StartingBalanceAmountOption
CS.Barotrauma.StartingBalanceAmountOption = {
    Low = 0,
    Medium = 1,
    High = 2,
}

--- StatTypes are used to alter several traits of a character. They are mostly used by talents. A lot of StatTypes use a "percentage" value. The way this works is that the value is 0 by default and 1 is added to the value of the stat type to get the final multiplier. For example if the value is set to 0.2 then 1 is added to it making it 1.2 and that is used as a multiplier. This makes it so values between -100% and +100% can be easily represented as -1 and 1 respectively. For example 0.5 would translate to 1.5 for +50% and -0.2 would translate to 0.8 for -20% multiplier.
---@enum CS.Barotrauma.StatTypes
CS.Barotrauma.StatTypes = {
    None = 0,
    ElectricalSkillBonus = 1,
    HelmSkillBonus = 2,
    MechanicalSkillBonus = 3,
    MedicalSkillBonus = 4,
    WeaponsSkillBonus = 5,
    HelmSkillOverride = 6,
    MedicalSkillOverride = 7,
    WeaponsSkillOverride = 8,
    ElectricalSkillOverride = 9,
    MechanicalSkillOverride = 10,
    MaximumHealthMultiplier = 11,
    MovementSpeed = 12,
    WalkingSpeed = 13,
    SwimmingSpeed = 14,
    PropulsionSpeed = 15,
    BuffDurationMultiplier = 16,
    DebuffDurationMultiplier = 17,
    MedicalItemEffectivenessMultiplier = 18,
    FlowResistance = 19,
    AttackMultiplier = 20,
    TeamAttackMultiplier = 21,
    RangedAttackSpeed = 22,
    RangedAttackMultiplier = 23,
    TurretAttackSpeed = 24,
    TurretPowerCostReduction = 25,
    TurretChargeSpeed = 26,
    MeleeAttackSpeed = 27,
    MeleeAttackMultiplier = 28,
    RangedSpreadReduction = 29,
    RepairSpeed = 30,
    MechanicalRepairSpeed = 31,
    ElectricalRepairSpeed = 32,
    DeconstructorSpeedMultiplier = 33,
    RepairToolStructureRepairMultiplier = 34,
    RepairToolStructureDamageMultiplier = 35,
    RepairToolDeattachTimeMultiplier = 36,
    MaxRepairConditionMultiplierMechanical = 37,
    MaxRepairConditionMultiplierElectrical = 38,
    IncreaseFabricationQuality = 39,
    GeneticMaterialRefineBonus = 40,
    GeneticMaterialTaintedProbabilityReductionOnCombine = 41,
    SkillGainSpeed = 42,
    ExtraLevelGain = 43,
    HelmSkillGainSpeed = 44,
    WeaponsSkillGainSpeed = 45,
    MedicalSkillGainSpeed = 46,
    ElectricalSkillGainSpeed = 47,
    MechanicalSkillGainSpeed = 48,
    MedicalItemApplyingMultiplier = 49,
    BuffItemApplyingMultiplier = 50,
    PoisonMultiplier = 51,
    TinkeringDuration = 52,
    TinkeringStrength = 53,
    TinkeringDamage = 54,
    ReputationGainMultiplier = 55,
    ReputationLossMultiplier = 56,
    MissionMoneyGainMultiplier = 57,
    ExperienceGainMultiplier = 58,
    MissionExperienceGainMultiplier = 59,
    ExtraMissionCount = 60,
    ExtraSpecialSalesCount = 61,
    StoreSellMultiplier = 62,
    StoreBuyMultiplierAffiliated = 63,
    StoreBuyMultiplier = 64,
    ShipyardBuyMultiplierAffiliated = 65,
    ShipyardBuyMultiplier = 66,
    MaxAttachableCount = 67,
    ExplosionRadiusMultiplier = 68,
    ExplosionDamageMultiplier = 69,
    FabricationSpeed = 70,
    BallastFloraDamageMultiplier = 71,
    HoldBreathMultiplier = 72,
    Apprenticeship = 73,
    CPRBoost = 74,
    LockedTalents = 75,
    HireCostMultiplier = 76,
    InventoryExtraStackSize = 77,
    SoundRangeMultiplier = 78,
    SightRangeMultiplier = 79,
    DualWieldingPenaltyReduction = 80,
    NaturalMeleeAttackMultiplier = 81,
    NaturalRangedAttackMultiplier = 82,
    AimWobble = 83,
}

--- StatusEffects can be used to execute various kinds of effects: modifying the state of some entity in some way, spawning things, playing sounds, emitting particles, creating fire and explosions, increasing a characters' skill. They are a crucial part of modding Barotrauma: all kinds of custom behaviors of an item or a creature for example are generally created using StatusEffects.
---@class CS.Barotrauma.StatusEffect
---@field Afflictions CS.Barotrauma.Affliction[]
--- Disabled effects will no longer be executed. Used to make oneShot effects only execute once. Also used to disable status effect overrides before the override has been applied.
---@field Disabled boolean
---@field Explosions fun(): CS.Barotrauma.Explosion
---@field HasConditions boolean
--- An offset added to the position of the effect is executed at. Only relevant if the effect does something where position matters, for example emitting particles or explosions, spawning something or playing sounds.
---@field Offset CS.Microsoft.Xna.Framework.Vector2
--- Should Offset be rotated, flipped and scaled based on the entity that this effect is executed by? Currently only supports status effects in items.
---@field OffsetCopiesEntityTransform boolean
--- An random offset (in a random direction) added to the position of the effect is executed at. Only relevant if the effect does something where position matters, for example emitting particles or explosions, spawning something or playing sounds.
---@field RandomOffset number
--- How close to the entity executing the effect the targets must be. Only applicable if targeting NearbyCharacters or NearbyItems.
---@field Range number
---@field SpawnCharacters fun(): CS.Barotrauma.StatusEffect.CharacterSpawnInfo
---@field Tags string
--- Identifier(s), tag(s) or species name(s) of the entity the effect can target. Null if there's no identifiers.
---@field TargetIdentifiers fun(): CS.Barotrauma.Identifier
--- If set to the name of one of the target's ItemComponents, the effect is only applied on that component. Only works on items.
---@field TargetItemComponent CS.Barotrauma.Identifier
--- If set, the effect will only modify particle emitters of the target, defined with this id.
---@field TargetParticleEmitter CS.Barotrauma.Identifier
--- What should this status effect be applied on?
---@field TargetTypes CS.Barotrauma.StatusEffect.TargetType
---@field Type CS.Barotrauma.ActionType
--- Can the StatusEffect be applied when the item applying it is broken?
---@field AllowWhenBroken boolean
---@field AttackMultiplier number
--- Normally using a StatusEffect to heal someone's afflictions gives an amount of medical skill relative to the amount of health the target regained. This can be used to disable that behavior, in case there are items that "heal" someone without being considered medical items or something that should give medical skill.
---@field CanGiveMedicalSkill boolean
--- Only applicable for StatusEffects with a duration or delay. Should the conditional checks only be done when the effect triggers, or for the whole duration it executes / when the delay runs out and the effect executes? In other words, if false, the conditionals are only checked once when the effect triggers, but after that it can keep running for the whole duration, or is guaranteed to execute after the delay.
---@field CheckConditionalAlways boolean
--- How long the effect runs (in seconds). Note that if Stackable is true, there can be multiple instances of the effect running at a time. In other words, if the effect has a duration and executes every frame, you probably want to make it non-stackable or it'll lead to a large number of overlapping effects running at the same time.
---@field Duration number
---@field FireSize number
--- Optional identifier, which can be used for overriding specific status effects. E.g. an ammo box can override some status effects defined for the turret.
---@field Identifier CS.Barotrauma.Identifier
--- The interval at which the effect is executed. The difference between delay and interval is that effects with a delay find the targets, check the conditions, etc immediately when Apply is called, but don't apply the effects until the delay has passed. Effects with an interval check if the interval has passed when Apply is called and apply the effects if it has, otherwise they do nothing. Using this is preferred for performance reasons.
---@field Interval number
--- Is the status effect defined as an override of another status effect? Overriding status effects should be defined for items that can be contained, and they override a specific status effect of the parent (or an item linked to the parent).
---@field IsOverride boolean
--- If enabled, this effect can only execute inside a hull.
---@field OnlyInside boolean
--- If enabled, this effect can only execute outside hulls.
---@field OnlyOutside boolean
--- If enabled, this effect will only affect targets in the same hull. Only works in conjunction with Range.
---@field OnlySameHull boolean
--- If enabled, the effect only executes when the entity receives damage from a player character (a character controlled by a human player). Only valid for characters, and effects of the type OnDamaged.
---@field OnlyWhenDamagedByPlayer boolean
---@field PropertyEffects CS.System.ValueTuple<CS.Barotrauma.Identifier, any>[]
--- Only relevant if Interval is set. If true, the initial interval timer is randomized, meaning it will take 0-Interval seconds for the effect to execute for the first time.
---@field RandomizeInitialInterval boolean
---@field ReduceAffliction CS.System.ValueTuple<CS.Barotrauma.Identifier, number>[]
--- Only valid if the effect is non-stackable and has a duration. If the effect is reapplied while it's already running, should it reset the duration of the existing effect (i.e. keep the existing effect running)?
---@field ResetDurationWhenReapplied boolean
--- How many limbs the status effect can sever when it executes. Relevant for status effects that can target multiple limbs at the same time. If negative, there's no limit. If a SeverLimb element is used on an effect that targets a character without specifying targetLimbs, it attempts to sever any of the character's limbs in a random order.
---@field SeverLimbsCount integer
--- The probability of severing a limb damaged by this status effect. If the effect targets multiple limbs, each limb is severed with this probability until SeverLimbsCount is reached. The effect must either apply afflictions on a limb or use a SeverLimb child element for this property to work. Only valid when targeting characters or limbs.
---@field SeverLimbsProbability number
--- Only valid if the effect has a duration or delay. Can the effect be applied on the same target(s) if the effect is already being applied?
---@field Stackable boolean
--- Makes Contained also target all items within their subcontainers recursively.
---@field TargetContainedRecursively boolean
--- Index of the slot the target must be in. Only valid when targeting a Contained item.
---@field TargetSlot integer
--- Can be used to make the effect unlock a fabrication recipe (or multiple recipes separated by a comma) globally for the entire crew.
---@field UnlockRecipes fun(): CS.Barotrauma.Identifier
---@field private _type CS.Barotrauma.ActionType
--- Tags to add to the targeted item(s) without removing existing tags in that item.
---@field private addTags CS.Barotrauma.Identifier[]
---@field private aiTriggers CS.Barotrauma.StatusEffect.AITrigger[]
--- Can this effect decapitate a living character? Applies to both ways this effect can sever limbs: the damage it deals to the limbs, and any explicit SeverLimb/BreakLimb element. Set with the "allowbeheading" attribute, can be set on both the effect itself or on SeverLimb/BreakLimb. Defaults to true.
---@field private allowBeheading boolean
---@field private animationsToTrigger CS.Barotrauma.StatusEffect.AnimLoadInfo[]
---@field private conditionalLogicalOperator CS.Barotrauma.PropertyConditional.LogicalOperatorType
--- Identifier of a container the character's items should be moved into when the character is removed. Only valid if the effect removes the character.
---@field private containerForItemsOnCharacterRemoval CS.Barotrauma.Identifier
---@field protected currentTargets CS.Barotrauma.ISerializableEntity[]
--- If set to true, the values will not be multiplied by the elapsed time. In other words, the values are treated as an increase per frame, as opposed to an increase per second. Useful for effects that are intended to just run for one frame (e.g. firing a gun, an explosion).
---@field private disableDeltaTime boolean
---@field private dropContainedItems boolean
---@field private dropItem boolean
--- Can be used to tag the target entity/entities as targets in an event.
---@field private eventTargetTags CS.System.ValueTuple<CS.Barotrauma.Identifier, CS.Barotrauma.Identifier>[]
---@field private explosions CS.Barotrauma.Explosion[]
---@field private failedAnimations fun(): CS.System.ValueTuple<CS.Barotrauma.Character, CS.Barotrauma.StatusEffect.AnimLoadInfo>
--- If set to true, the character targeted by this effect's "forcesay" command will be able to say the line even if they can't normally speak.
---@field private forceSayEvenIfCantSpeak boolean
--- If set, the character targeted by this effect will send the corresponding localized text that has the specified identifier in the chat.
---@field private forceSayIdentifier CS.Barotrauma.Identifier
--- If set to true, the character targeted by this effect's "forcesay" command will send their message in the radio.
---@field private forceSayInRadio boolean
--- When enabled, the elements will consider the owner of the inventory this item is in as the user of the status effect.
---@field private getUserFromParentInventory boolean
---@field private giveExperiences integer[]
---@field private giveSkills CS.Barotrauma.StatusEffect.GiveSkill[]
---@field giveTalentInfos CS.Barotrauma.StatusEffect.GiveTalentInfo[]
---@field private hideLimb boolean
---@field private hideLimbTimer number
---@field private intervalTimers table<CS.Barotrauma.Entity, number>
---@field private isOverrideInitialized boolean
--- How long _can_ the event run (in seconds). The difference to duration is that lifetime doesn't force the effect to run for the given amount of time, only restricts how long it can run in total. For example, you could have an effect that makes a projectile emit particles for 1 second when it's active, and not do anything after that.
---@field private lifeTime number
---@field private lifeTimer number
--- Should the affliction strength be directly proportional to the maximum vitality of the character? In other words, when enabled, the strength of the affliction(s) caused by this effect is higher on higher-vitality characters. Can be used to make characters take the same relative amount of damage regardless of their maximum vitality.
---@field private multiplyAfflictionsByMaxVitality boolean
--- Makes the effect only execute once. After it has executed, it'll never execute again (during the same round).
---@field private oneShot boolean
---@field private propertyConditionals CS.Barotrauma.PropertyConditional[]
---@field private randomCondition CS.Microsoft.Xna.Framework.Vector2
--- If enabled, the effect removes all talents from the target and refunds the talent points.
---@field refundTalents boolean
---@field private removeCharacter boolean
---@field private removeItem boolean
--- Tags to remove from the targeted item(s) without affecting other tags in that item. Note that prefab tags cannot be removed.
---@field private removeTags CS.Barotrauma.Identifier[]
--- Which type of afflictions the target must receive for the StatusEffect to be applied. Only valid when the type of the effect is OnDamaged.
---@field private requiredAfflictions fun(): CS.System.ValueTuple<CS.Barotrauma.Identifier, number>
---@field private requiredItems CS.Barotrauma.RelatedItem[]
--- If set to true, the effect will set the properties of the target to the given values, instead of incrementing them by the given value.
---@field private setValue boolean
---@field private severLimb boolean
---@field sourceBody CS.Barotrauma.PhysicsBody
--- If enabled, one of the characters this effect is configured to spawn is selected randomly, as opposed to spawning all of them.
---@field private spawnCharacterRandomly boolean
---@field private spawnCharacters CS.Barotrauma.StatusEffect.CharacterSpawnInfo[]
--- If enabled, one of the items this effect is configured to spawn is selected randomly, as opposed to spawning all of them.
---@field private spawnItemRandomly boolean
---@field private spawnItems CS.Barotrauma.StatusEffect.ItemSpawnInfo[]
---@field private statusEffectActions CS.Barotrauma.Plugins.IStatusEffectAction[]
--- Can be used in conditionals to check if a StatusEffect with a specific tag is currently running. Only relevant for effects with a non-zero duration.
---@field private statusEffectTags fun(): CS.Barotrauma.Identifier
---@field private talentTriggers CS.Barotrauma.Identifier[]
--- Which types of limbs this effect can target? Only valid when targeting characters or limbs.
---@field targetLimbs CS.Barotrauma.LimbType[]
--- If the effect triggers a scripted event, the entity executing this effect is added as a target for the event using the specified tag. For example, a character could have an effect that executes when the character takes damage, and triggers an event that makes said character say something.
---@field private triggeredEventEntityTag CS.Barotrauma.Identifier
--- If the effect triggers a scripted event, the target of this effect is added as a target for the event using the specified tag. For example, an item could have an effect that executes when used on some character, and triggers an event that makes said character say something.
---@field private triggeredEventTargetTag CS.Barotrauma.Identifier
--- If the effect triggers a scripted event, the user of the StatusEffect (= the character who caused it to happen, e.g. a character who used an item) is added as a target for the event using the specified tag. For example, a gun could have an effect that executes when a character uses it, and triggers an event that makes said character say something.
---@field private triggeredEventUserTag CS.Barotrauma.Identifier
--- A list of events triggered by this status effect. The fields triggeredEventTargetTag, triggeredEventEntityTag, triggeredEventUserTag can be used to mark the target of the effect, the entity executing it, or the user as targets for the scripted event.
---@field private triggeredEvents CS.Barotrauma.EventPrefab[]
--- When an item component is defined, the status effect of type "OnUse" requires a specific type of item component to have been used before this effect can be launched.
---@field private useDependedItemComponent CS.Barotrauma.Identifier
--- When an item component is defined, the status effect targets the Character) method of that specific item component, instead of calling the method for the entire item and all its components, as is the default.
---@field private useItemComponent CS.Barotrauma.Identifier
---@field private useItemCount integer
---@field private user CS.Barotrauma.Character
---@field DurationList CS.Barotrauma.DurationListElement[]
---@field private FieldNames fun(): CS.Barotrauma.Identifier
---@field private intervalsToRemove CS.Barotrauma.Entity[]
---@overload fun(element: CS.Barotrauma.ContentXElement, parentDebugName: string): CS.Barotrauma.StatusEffect
CS.Barotrauma.StatusEffect = {}

---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param targets CS.Barotrauma.ISerializableEntity[]
function CS.Barotrauma.StatusEffect.AddNearbyTargets(worldPosition, targets) end

---@param tag CS.Barotrauma.Identifier
function CS.Barotrauma.StatusEffect.AddTag(tag) end

---@protected
---@param deltaTime number
---@param entity CS.Barotrauma.Entity
---@param targets fun(): CS.Barotrauma.ISerializableEntity
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2 | nil
---@overload fun(type: CS.Barotrauma.ActionType, deltaTime: number, entity: CS.Barotrauma.Entity, target: CS.Barotrauma.ISerializableEntity, worldPosition: (CS.Microsoft.Xna.Framework.Vector2 | nil))
---@overload fun(type: CS.Barotrauma.ActionType, deltaTime: number, entity: CS.Barotrauma.Entity, targets: (fun(): CS.Barotrauma.ISerializableEntity), worldPosition: (CS.Microsoft.Xna.Framework.Vector2 | nil))
function CS.Barotrauma.StatusEffect.Apply(deltaTime, entity, targets, worldPosition) end

---@private
---@param target CS.Barotrauma.ISerializableEntity
---@param property CS.Barotrauma.SerializableProperty
---@param value any
---@param deltaTime number
function CS.Barotrauma.StatusEffect.ApplyToProperty(target, property, value, deltaTime) end

---@private
---@param propertyName CS.Barotrauma.Identifier
---@param value any
---@return boolean
---@return number
function CS.Barotrauma.StatusEffect.ChangesItemCondition(propertyName, value) end

---@private
---@param entity CS.Barotrauma.Entity
---@param targetCharacter CS.Barotrauma.Character
---@param deltaTime number
---@return number
function CS.Barotrauma.StatusEffect.GetAfflictionMultiplier(entity, targetCharacter, deltaTime) end

---@private
---@param target CS.Barotrauma.ISerializableEntity
---@return CS.Barotrauma.Character
function CS.Barotrauma.StatusEffect.GetCharacterFromTarget(target) end

--- Returns the first non-removed limb of the character matching targetLimbs, or null if there's none.
---@protected
---@param character CS.Barotrauma.Character
---@return CS.Barotrauma.Limb
function CS.Barotrauma.StatusEffect.GetFirstTargetLimb(character) end

---@private
---@param entity CS.Barotrauma.Entity
---@return CS.Barotrauma.Hull
function CS.Barotrauma.StatusEffect.GetHull(entity) end

---@private
---@param currValue number
---@param newValue number
---@param deltaTime number
---@return number
function CS.Barotrauma.StatusEffect.GetModifiedValue(currValue, newValue, deltaTime) end

---@private
---@param affliction CS.Barotrauma.Affliction
---@param entity CS.Barotrauma.Entity
---@param targetCharacter CS.Barotrauma.Character
---@param deltaTime number
---@param multiplyByMaxVitality boolean
---@return CS.Barotrauma.Affliction
function CS.Barotrauma.StatusEffect.GetMultipliedAffliction(affliction, entity, targetCharacter, deltaTime, multiplyByMaxVitality) end

---@protected
---@param entity CS.Barotrauma.Entity
---@param targets fun(): CS.Barotrauma.ISerializableEntity
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2 | nil
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.StatusEffect.GetPosition(entity, targets, worldPosition) end

---@param attackResult CS.Barotrauma.AttackResult
---@return boolean
function CS.Barotrauma.StatusEffect.HasRequiredAfflictions(attackResult) end

---@param targets fun(): CS.Barotrauma.ISerializableEntity
---@return boolean
---@overload fun(targets: (fun(): CS.Barotrauma.ISerializableEntity), conditionals: (fun(): CS.Barotrauma.PropertyConditional), targetingContainer?: boolean): boolean
function CS.Barotrauma.StatusEffect.HasRequiredConditions(targets) end

---@param entity CS.Barotrauma.Entity
---@return boolean
function CS.Barotrauma.StatusEffect.HasRequiredItems(entity) end

---@param tag CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.StatusEffect.HasTag(tag) end

---@param targetType CS.Barotrauma.StatusEffect.TargetType
---@return boolean
function CS.Barotrauma.StatusEffect.HasTargetType(targetType) end

---@return boolean
function CS.Barotrauma.StatusEffect.IncreasesItemCondition() end

---@param targetStatusEffect CS.Barotrauma.StatusEffect
function CS.Barotrauma.StatusEffect.InitializeOverride(targetStatusEffect) end

---@protected
---@param entity CS.Barotrauma.ISerializableEntity
---@return boolean
---@overload fun(itemComponent: CS.Barotrauma.Items.Components.ItemComponent): boolean
---@overload fun(item: CS.Barotrauma.Item): boolean
---@overload fun(character: CS.Barotrauma.Character): boolean
function CS.Barotrauma.StatusEffect.IsValidTarget(entity) end

---@private
---@param limb CS.Barotrauma.Limb
---@return boolean
function CS.Barotrauma.StatusEffect.IsValidTargetLimb(limb) end

---@param element CS.Barotrauma.ContentXElement
---@param parentDebugName string
---@return CS.Barotrauma.StatusEffect
function CS.Barotrauma.StatusEffect.Load(element, parentDebugName) end

--- Does the item match the conditionals that require some specific item tags? NOTE: returns true if there are no such conditionals.
---@param itemPrefab CS.Barotrauma.ItemPrefab
---@return boolean
function CS.Barotrauma.StatusEffect.MatchesTagConditionals(itemPrefab) end

---@return boolean
function CS.Barotrauma.StatusEffect.ReducesItemCondition() end

--- Register results of the afflictions that the status effect applied on the target (e.g. buffs), giving the user medical skill and indicating the treatment in the UI. The effects of reducing afflictions are handled when going through the ReduceAffliction.
---@private
---@param user CS.Barotrauma.Character
---@param item CS.Barotrauma.Item
---@param limb CS.Barotrauma.Limb
---@param affliction CS.Barotrauma.Affliction
---@param result CS.Barotrauma.AttackResult
function CS.Barotrauma.StatusEffect.RegisterTreatmentResults(user, item, limb, affliction, result) end

---@private
---@param character CS.Barotrauma.Character
function CS.Barotrauma.StatusEffect.RemoveCharacter(character) end

function CS.Barotrauma.StatusEffect.ResetOverride() end

---@param user CS.Barotrauma.Character
function CS.Barotrauma.StatusEffect.SetUser(user) end

--- Indicates that the And operator should short-circuit when a condition is false
---@private
---@param condition boolean
---@return boolean
---@return boolean
function CS.Barotrauma.StatusEffect.ShouldShortCircuitLogicalAndOperator(condition) end

--- Indicates that the Or operator should short-circuit when a condition is true
---@private
---@param condition boolean
---@return boolean
---@return boolean
function CS.Barotrauma.StatusEffect.ShouldShortCircuitLogicalOrOperator(condition) end

---@param entity CS.Barotrauma.Entity
---@param deltaTime number
---@return boolean
function CS.Barotrauma.StatusEffect.ShouldWaitForInterval(entity, deltaTime) end

---@private
---@param chosenItemSpawnInfo CS.Barotrauma.StatusEffect.ItemSpawnInfo
---@param entity CS.Barotrauma.Entity
---@param sourceBody CS.Barotrauma.PhysicsBody
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param targetEntity CS.Barotrauma.Entity
function CS.Barotrauma.StatusEffect.SpawnItem(chosenItemSpawnInfo, entity, sourceBody, position, targetEntity) end

function CS.Barotrauma.StatusEffect.StopAll() end

---@private
---@param target CS.Barotrauma.ISerializableEntity
---@param entity CS.Barotrauma.Entity
function CS.Barotrauma.StatusEffect.TryTriggerAnimation(target, entity) end

---@param deltaTime number
function CS.Barotrauma.StatusEffect.UpdateAll(deltaTime) end

---@class CS.Barotrauma.StatusEffect.AITrigger
---@field AllowToBeOverridden boolean
---@field AllowToOverride boolean
---@field Duration number
---@field IsActive boolean
---@field IsPermanent boolean
---@field IsTriggered boolean
---@field MinDamage number
---@field Name string
---@field Probability number
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field State CS.Barotrauma.AIState
---@field Timer number
---@overload fun(element: CS.System.Xml.Linq.XElement): CS.Barotrauma.StatusEffect.AITrigger
CS.Barotrauma.StatusEffect.AITrigger = {}

function CS.Barotrauma.StatusEffect.AITrigger.Launch() end

function CS.Barotrauma.StatusEffect.AITrigger.Reset() end

---@param deltaTime number
function CS.Barotrauma.StatusEffect.AITrigger.UpdateTimer(deltaTime) end

---@class CS.Barotrauma.StatusEffect.AbilityStatusEffectIdentifier: CS.Barotrauma.Abilities.AbilityObject
---@field EffectIdentifier CS.Barotrauma.Identifier
---@overload fun(effectIdentifier: CS.Barotrauma.Identifier): CS.Barotrauma.StatusEffect.AbilityStatusEffectIdentifier
CS.Barotrauma.StatusEffect.AbilityStatusEffectIdentifier = {}

---@class CS.Barotrauma.StatusEffect.AnimLoadInfo
---@field ExpectedSpeciesNames CS.Barotrauma.Identifier[]
---@field File CS.Barotrauma.Either<string, CS.Barotrauma.ContentPath>
---@field Priority number
---@field Type CS.Barotrauma.AnimationType
---@overload fun(Type: CS.Barotrauma.AnimationType, File: CS.Barotrauma.Either<string, CS.Barotrauma.ContentPath>, Priority: number, ExpectedSpeciesNames: CS.Barotrauma.Identifier[]): CS.Barotrauma.StatusEffect.AnimLoadInfo
CS.Barotrauma.StatusEffect.AnimLoadInfo = {}

---@class CS.Barotrauma.StatusEffect.CharacterSpawnInfo
---@field AfflictionOnSpawn CS.Barotrauma.Identifier
---@field AfflictionStrength integer
---@field Count integer
---@field ForceFriendlyWithGroup CS.Barotrauma.Identifier
---@field InheritEventTags boolean
---@field InheritTeam boolean
---@field Name string
---@field Offset CS.Microsoft.Xna.Framework.Vector2
---@field RemovePreviousCharacter boolean
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field SpeciesName CS.Barotrauma.Identifier
---@field Spread number
---@field Stun integer
---@field TotalMaxCount integer
---@field TransferAfflictions boolean
---@field TransferBuffs boolean
---@field TransferControl boolean
---@field TransferInventory boolean
---@operator len: integer
---@overload fun(element: CS.Barotrauma.ContentXElement, parentDebugName: string): CS.Barotrauma.StatusEffect.CharacterSpawnInfo
CS.Barotrauma.StatusEffect.CharacterSpawnInfo = {}

---@class CS.Barotrauma.StatusEffect.GiveSkill
---@field AlwayShowNotification boolean
---@field Amount number
---@field Proportional boolean
---@field SkillIdentifier CS.Barotrauma.Identifier
---@field TriggerTalents boolean
---@field UseDeltaTime boolean
---@overload fun(element: CS.Barotrauma.ContentXElement, parentDebugName: string): CS.Barotrauma.StatusEffect.GiveSkill
CS.Barotrauma.StatusEffect.GiveSkill = {}

---@class CS.Barotrauma.StatusEffect.GiveTalentInfo
---@field GiveRandom boolean
---@field TalentIdentifiers CS.Barotrauma.Identifier[]
---@overload fun(element: CS.System.Xml.Linq.XElement, _: string): CS.Barotrauma.StatusEffect.GiveTalentInfo
CS.Barotrauma.StatusEffect.GiveTalentInfo = {}

---@class CS.Barotrauma.StatusEffect.ItemSpawnInfo
---@field InheritEventTags boolean
---@field AimSpreadRad number
---@field Condition number
---@field Equip boolean
---@field Impulse number
---@field InheritCondition boolean
---@field ItemPrefab CS.Barotrauma.ItemPrefab
---@field MaxCount integer
---@field MinCount integer
---@field Probability number
---@field RotationRad number
---@field RotationType CS.Barotrauma.StatusEffect.ItemSpawnInfo.SpawnRotationType
---@field SpawnIfCantBeContained boolean
---@field SpawnIfInventoryFull boolean
---@field SpawnIfNotInInventory boolean
---@field SpawnPosition CS.Barotrauma.StatusEffect.ItemSpawnInfo.SpawnPositionType
---@field Spread number
---@overload fun(element: CS.Barotrauma.ContentXElement, parentDebugName: string): CS.Barotrauma.StatusEffect.ItemSpawnInfo
CS.Barotrauma.StatusEffect.ItemSpawnInfo = {}

---@param randSync CS.Barotrauma.Rand.RandSync
---@return integer
function CS.Barotrauma.StatusEffect.ItemSpawnInfo.GetCount(randSync) end

---@enum CS.Barotrauma.StatusEffect.ItemSpawnInfo.SpawnPositionType
CS.Barotrauma.StatusEffect.ItemSpawnInfo.SpawnPositionType = {
    This = 0,
    ThisInventory = 1,
    SameInventory = 2,
    ContainedInventory = 3,
    Target = 4,
}

---@enum CS.Barotrauma.StatusEffect.ItemSpawnInfo.SpawnRotationType
CS.Barotrauma.StatusEffect.ItemSpawnInfo.SpawnRotationType = {
    None = 0,
    This = 1,
    Target = 2,
    Limb = 3,
    MainLimb = 4,
    Collider = 5,
    Random = 6,
}

---@alias CS.Barotrauma.StatusEffect.ShouldShortCircuit fun(condition: boolean, valueToReturn: boolean): boolean

---@enum CS.Barotrauma.StatusEffect.TargetType
CS.Barotrauma.StatusEffect.TargetType = {
    This = 1,
    Parent = 2,
    Character = 4,
    Contained = 8,
    NearbyCharacters = 16,
    NearbyItems = 32,
    UseTarget = 64,
    Hull = 128,
    Limb = 256,
    AllLimbs = 512,
    LastLimb = 1024,
    LinkedEntities = 2048,
    LinkedItemComponent = 4096,
    ParentLinkedItemComponent = 8192,
    Undefined = 16384,
}

--- Executes all the StatusEffects defined as child elements of the action.
---@class CS.Barotrauma.StatusEffectAction: CS.Barotrauma.EventAction
---@field TargetTag CS.Barotrauma.Identifier
---@field private actionIndex integer
---@field private effects CS.Barotrauma.StatusEffect[]
---@field private isFinished boolean
---@overload fun(parentEvent: CS.Barotrauma.ScriptedEvent, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.StatusEffectAction
CS.Barotrauma.StatusEffectAction = {}

---@param goTo string
---@return boolean
---@return string
function CS.Barotrauma.StatusEffectAction.IsFinished(goTo) end

---@param shouldEndConversations? boolean
function CS.Barotrauma.StatusEffectAction.Reset(shouldEndConversations) end

---@private
---@param targets fun(): CS.Barotrauma.Entity
function CS.Barotrauma.StatusEffectAction.ServerWrite(targets) end

---@return string
function CS.Barotrauma.StatusEffectAction.ToDebugString() end

---@param deltaTime number
function CS.Barotrauma.StatusEffectAction.Update(deltaTime) end

---@class CS.Barotrauma.SteamWorkshopId: CS.Barotrauma.ContentPackageId
---@field StringRepresentation string
---@field Value string
---@field private Prefix string
---@overload fun(value: string): CS.Barotrauma.SteamWorkshopId
CS.Barotrauma.SteamWorkshopId = {}

---@param obj any
---@return boolean
function CS.Barotrauma.SteamWorkshopId.Equals(obj) end

---@return integer
function CS.Barotrauma.SteamWorkshopId.GetHashCode() end

---@param s string
---@return CS.Barotrauma.Option<CS.Barotrauma.SteamWorkshopId>
function CS.Barotrauma.SteamWorkshopId.Parse(s) end

---@return string
---@overload fun(id: string): string
function CS.Barotrauma.SteamWorkshopId.ToWorkshopURL() end

---@class CS.Barotrauma.SteeringManager
---@field AvoidDir CS.Microsoft.Xna.Framework.Vector2
---@field AvoidLookAheadPos CS.Microsoft.Xna.Framework.Vector2
---@field AvoidRayCastHitPosition CS.Microsoft.Xna.Framework.Vector2
---@field WanderAngle number
---@field avoidDirStrength number
---@field private avoidRayCastHit boolean
---@field private desiredAvoidDirection CS.Microsoft.Xna.Framework.Vector2
---@field protected host CS.Barotrauma.ISteerable
---@field private lastRayCastTime number
--- Previous known direction the target was seeking towards, used in the avoidance behavior to see which direction we should look for obstacles in
---@field private lastSeekDir CS.Microsoft.Xna.Framework.Vector2 | nil
---@field protected steering CS.Microsoft.Xna.Framework.Vector2
---@field private wanderAngle number
---@field protected CircleDistance number
---@field protected CircleRadius number
---@field protected RayCastInterval number
--- Half-width for "shoulder" raycasts that check if the character's full width can pass (only while swimming). This will help avoid trying to go through too narrow gaps, and hugging too close to a hull and ending up getting stuck on turrets and other protrusions that have no static body.
---@field ShoulderRaycastWidth number
---@overload fun(host: CS.Barotrauma.ISteerable): CS.Barotrauma.SteeringManager
CS.Barotrauma.SteeringManager = {}

---@protected
---@param deltaTime number
---@param lookAheadDistance number
---@param weight number
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.SteeringManager.DoSteeringAvoid(deltaTime, lookAheadDistance, weight) end

---@protected
---@param target CS.Microsoft.Xna.Framework.Vector2
---@param weight number
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.SteeringManager.DoSteeringSeek(target, weight) end

---@protected
---@param weight number
---@param avoidWanderingOutsideLevel boolean
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.SteeringManager.DoSteeringWander(weight, avoidWanderingOutsideLevel) end

---@private
---@param lookAheadDir CS.Microsoft.Xna.Framework.Vector2
---@param maxDistance number
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.SteeringManager.GetDesiredAvoidDirection(lookAheadDir, maxDistance) end

function CS.Barotrauma.SteeringManager.Reset() end

function CS.Barotrauma.SteeringManager.ResetX() end

function CS.Barotrauma.SteeringManager.ResetY() end

--- Steer away from any obstacles in the direction the character is heading in. Can be used to make the character go around obstacles (although not very reliably, as there's no proper pathfinding involved here).
---@param deltaTime number
---@param lookAheadDistance number
---@param weight? number
function CS.Barotrauma.SteeringManager.SteeringAvoid(deltaTime, lookAheadDistance, weight) end

---@param deltaTime number
---@param velocity CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.SteeringManager.SteeringManual(deltaTime, velocity) end

---@param targetSimPos CS.Microsoft.Xna.Framework.Vector2
---@param weight? number
function CS.Barotrauma.SteeringManager.SteeringSeek(targetSimPos, weight) end

---@param weight? number
---@param avoidWanderingOutsideLevel? boolean
function CS.Barotrauma.SteeringManager.SteeringWander(weight, avoidWanderingOutsideLevel) end

---@param speed number
function CS.Barotrauma.SteeringManager.Update(speed) end

---@class CS.Barotrauma.SteeringPath
---@field Cost number
---@field CurrentIndex integer
---@field CurrentNode CS.Barotrauma.WayPoint
---@field Finished boolean
---@field HasOutdoorsNodes boolean
---@field IsAtEndNode boolean
---@field NextNode CS.Barotrauma.WayPoint
---@field Nodes CS.Barotrauma.WayPoint[]
---@field PrevNode CS.Barotrauma.WayPoint
---@field TotalLength number
---@field Unreachable boolean
---@field private currentIndex integer
---@field private nodeDistances number[]
---@field private nodes CS.Barotrauma.WayPoint[]
---@field private totalLength number | nil
---@overload fun(unreachable?: boolean): CS.Barotrauma.SteeringPath
CS.Barotrauma.SteeringPath = {}

---@param node CS.Barotrauma.WayPoint
function CS.Barotrauma.SteeringPath.AddNode(node) end

---@private
function CS.Barotrauma.SteeringPath.CalculateTotalLength() end

---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param minDistance? number
---@return CS.Barotrauma.WayPoint
function CS.Barotrauma.SteeringPath.CheckProgress(worldPosition, minDistance) end

function CS.Barotrauma.SteeringPath.ClearPath() end

---@param startIndex integer | nil
---@param endIndex integer | nil
---@return number
function CS.Barotrauma.SteeringPath.GetLength(startIndex, endIndex) end

function CS.Barotrauma.SteeringPath.SkipToNextNode() end

---@param nodeIndex integer
function CS.Barotrauma.SteeringPath.SkipToNode(nodeIndex) end

---@class CS.Barotrauma.StripRichTagsLString: CS.Barotrauma.LocalizedString
---@field Loaded boolean
---@field UsingDefaultLanguageAsFallback boolean
---@field RichStr CS.Barotrauma.RichString
---@operator len: integer
---@overload fun(richStr: CS.Barotrauma.RichString): CS.Barotrauma.StripRichTagsLString
CS.Barotrauma.StripRichTagsLString = {}

function CS.Barotrauma.StripRichTagsLString.RetrieveValue() end

---@class CS.Barotrauma.Structure: CS.Barotrauma.MapEntity
---@field Bodies CS.FarseerPhysics.Dynamics.Body[]
---@field BodyHeight number
--- Offset of the physics body from the center of the structure. Takes flipping into account.
---@field BodyOffset CS.Microsoft.Xna.Framework.Vector2
--- In radians, takes flipping into account
---@field BodyRotation number
---@field BodyWidth number
---@field CastShadow boolean
---@field ContentPackage CS.Barotrauma.ContentPackage
---@field CrushDepth number
--- Unscaled rect
---@field DefaultRect CS.Microsoft.Xna.Framework.Rectangle
---@field protected DirectionUnit CS.Microsoft.Xna.Framework.Vector2
--- Note that changing the value mid-round will not have an effect: this is only intended for disabling the collisions on a structure in the sub editor.
---@field DisableCollision boolean
---@field DrawBelowWater boolean
---@field DrawDamageEffect boolean
---@field DrawOverWater boolean
---@field DropShadowOffset CS.Microsoft.Xna.Framework.Vector2
---@field HasBody boolean
---@field HasDamage boolean
---@field Health number
---@field Indestructible boolean
---@field IsHorizontal boolean
---@field IsPlatform boolean
---@field MaxHealth number
---@field Name string
---@field NoAITarget boolean
---@field Prefab CS.Barotrauma.StructurePrefab
---@field Rect CS.Microsoft.Xna.Framework.Rectangle
---@field Rotation number
---@field Scale number
---@field ScaleWhenTextureOffsetSet number
---@field SectionCount integer
---@field Sections CS.Barotrauma.WallSection[]
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field SpecialTag string
---@field Sprite CS.Barotrauma.Sprite
---@field SpriteColor CS.Microsoft.Xna.Framework.Color
---@field StairDirection CS.Barotrauma.Direction
---@field Tags fun(): CS.Barotrauma.Identifier
---@field TextureOffset CS.Microsoft.Xna.Framework.Vector2
---@field TextureScale CS.Microsoft.Xna.Framework.Vector2
---@field UseDropShadow boolean
---@field OnHealthChanged fun(attacker: CS.Barotrauma.Character, damage: number)
---@field private bodyDimensions table<CS.FarseerPhysics.Dynamics.Body, CS.Microsoft.Xna.Framework.Vector2>
---@field private crushDepth number
---@field private defaultRect CS.Microsoft.Xna.Framework.Rectangle
---@field private maxHealth number | nil
---@field private scale number
---@field protected spriteColor CS.Microsoft.Xna.Framework.Color
---@field protected textureOffset CS.Microsoft.Xna.Framework.Vector2
---@field protected textureScale CS.Microsoft.Xna.Framework.Vector2
---@field private BigGapThreshold number
--- How open the gap on a fully broken wall section is.
---@field LargeGapOpenness number
---@field private LeakThreshold number
--- How open the gap on a partially broken wall section is at most (when it's below BigGapThreshold, after which it lerps up to LargeGapOpenness).
---@field SmallGapOpenness number
---@field WallList CS.Barotrauma.Structure[]
---@field WallSectionSize integer
---@field private explosionOnBroken CS.Barotrauma.Explosion
---@overload fun(rectangle: CS.Microsoft.Xna.Framework.Rectangle, sp: CS.Barotrauma.StructurePrefab, submarine: CS.Barotrauma.Submarine, id?: integer, element: CS.System.Xml.Linq.XElement): CS.Barotrauma.Structure
CS.Barotrauma.Structure = {}

---@param sectionIndex integer
---@param damage number
---@param attacker CS.Barotrauma.Character
---@param emitParticles? boolean
---@param createWallDamageProjectiles? boolean
---@overload fun(attacker: CS.Barotrauma.Character, worldPosition: CS.Microsoft.Xna.Framework.Vector2, attack: CS.Barotrauma.Attack, impulseDirection: CS.Microsoft.Xna.Framework.Vector2, deltaTime: number, playSound?: boolean): CS.Barotrauma.AttackResult
function CS.Barotrauma.Structure.AddDamage(sectionIndex, damage, attacker, emitParticles, createWallDamageProjectiles) end

---@param upgrade CS.Barotrauma.Upgrade
---@param createNetworkEvent? boolean
---@return boolean
function CS.Barotrauma.Structure.AddUpgrade(upgrade, createNetworkEvent) end

---@return boolean
function CS.Barotrauma.Structure.AllSectionBodiesDisabled() end

---@return CS.Barotrauma.MapEntity
function CS.Barotrauma.Structure.Clone() end

---@private
---@param rect CS.Microsoft.Xna.Framework.Rectangle
---@param createConvexHull boolean
---@return CS.FarseerPhysics.Dynamics.Body
function CS.Barotrauma.Structure.CreateRectBody(rect, createConvexHull) end

---@private
function CS.Barotrauma.Structure.CreateSections() end

---@private
function CS.Barotrauma.Structure.CreateStairBodies() end

---@private
---@param gap CS.Barotrauma.Gap
---@param attacker CS.Barotrauma.Character
---@param createProjectiles boolean
function CS.Barotrauma.Structure.CreateWallDamageExplosion(gap, attacker, createProjectiles) end

---@param name string
---@param identifier CS.Barotrauma.Identifier
---@return CS.Barotrauma.StructurePrefab
function CS.Barotrauma.Structure.FindPrefab(name, identifier) end

---@param displayPos CS.Microsoft.Xna.Framework.Vector2
---@param world? boolean
---@param clamp? boolean
---@return integer
function CS.Barotrauma.Structure.FindSectionIndex(displayPos, world, clamp) end

---@param relativeToSub boolean
---@param force? boolean
function CS.Barotrauma.Structure.FlipX(relativeToSub, force) end

---@param relativeToSub boolean
---@param force? boolean
function CS.Barotrauma.Structure.FlipY(relativeToSub, force) end

---@private
---@param mergedSections CS.Barotrauma.WallSection[]
---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.Structure.GenerateMergedRect(mergedSections) end

--- Checks if there's a structure items can be attached to at the given position and returns it.
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@return CS.Barotrauma.Structure
function CS.Barotrauma.Structure.GetAttachTarget(worldPosition) end

---@param sectionIndex integer
---@return CS.Barotrauma.WallSection
function CS.Barotrauma.Structure.GetSection(sectionIndex) end

---@return CS.Barotrauma.Quad2D
function CS.Barotrauma.Structure.GetTransformedQuad() end

---@param position CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Barotrauma.Structure.IsMouseOn(position) end

---@param element CS.Barotrauma.ContentXElement
---@param submarine CS.Barotrauma.Submarine
---@param idRemap CS.Barotrauma.IdRemap
---@return CS.Barotrauma.Structure
function CS.Barotrauma.Structure.Load(element, submarine, idRemap) end

---@param amount CS.Microsoft.Xna.Framework.Vector2
---@param ignoreContacts? boolean
function CS.Barotrauma.Structure.Move(amount, ignoreContacts) end

---@private
---@param attacker CS.Barotrauma.Character
---@param damageAmount number
function CS.Barotrauma.Structure.OnHealthChangedProjSpecific(attacker, damageAmount) end

function CS.Barotrauma.Structure.OnMapLoaded() end

---@private
---@param f1 CS.FarseerPhysics.Dynamics.Fixture
---@param f2 CS.FarseerPhysics.Dynamics.Fixture
---@param contact CS.FarseerPhysics.Dynamics.Contacts.Contact
---@return boolean
function CS.Barotrauma.Structure.OnWallCollision(f1, f2, contact) end

function CS.Barotrauma.Structure.Remove() end

function CS.Barotrauma.Structure.Reset() end

---@param parentElement CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.Structure.Save(parentElement) end

---@param sectionIndex integer
---@return boolean
function CS.Barotrauma.Structure.SectionBodyDisabled(sectionIndex) end

---@param sectionIndex integer
---@return number
function CS.Barotrauma.Structure.SectionDamage(sectionIndex) end

--- Sections that are leaking have a gap placed on them
---@param sectionIndex integer
---@return boolean
function CS.Barotrauma.Structure.SectionIsLeaking(sectionIndex) end

---@param sectionIndex integer
---@return boolean
function CS.Barotrauma.Structure.SectionIsLeakingFromOutside(sectionIndex) end

---@param sectionIndex integer
---@return integer
function CS.Barotrauma.Structure.SectionLength(sectionIndex) end

---@param sectionIndex integer
---@param world? boolean
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Structure.SectionPosition(sectionIndex, world) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Structure.ServerEventWrite(msg, c, extraData) end

---@param collisionCategory CS.FarseerPhysics.Dynamics.Category
function CS.Barotrauma.Structure.SetCollisionCategory(collisionCategory) end

---@param sectionIndex integer
---@param damage number
---@param attacker CS.Barotrauma.Character
---@param createNetworkEvent? boolean
---@param isNetworkEvent? boolean
---@param createExplosionEffect? boolean
---@param createWallDamageProjectiles? boolean
function CS.Barotrauma.Structure.SetDamage(sectionIndex, damage, attacker, createNetworkEvent, isNetworkEvent, createExplosionEffect, createWallDamageProjectiles) end

---@param disabled boolean
function CS.Barotrauma.Structure.SetDisabled(disabled) end

function CS.Barotrauma.Structure.ShallowRemove() end

---@return string
function CS.Barotrauma.Structure.ToString() end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Structure.Update(deltaTime, cam) end

---@private
function CS.Barotrauma.Structure.UpdateSections() end

---@class CS.Barotrauma.StructureFile: CS.Barotrauma.GenericPrefabFile<CS.Barotrauma.StructurePrefab>
---@field protected Prefabs fun(): CS.Barotrauma.StructurePrefab
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.StructureFile
CS.Barotrauma.StructureFile = {}

---@protected
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.StructurePrefab
function CS.Barotrauma.StructureFile.CreatePrefab(element) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.StructureFile.MatchesPlural(identifier) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.StructureFile.MatchesSingular(identifier) end

---@class CS.Barotrauma.StructurePrefab: CS.Barotrauma.MapEntityPrefab
---@field Aliases fun(): string
---@field AllowAttachItems boolean
---@field AllowRotatingInEditor boolean
---@field AllowedLinks fun(): CS.Barotrauma.Identifier
---@field Body boolean
---@field BodyHeight number
---@field BodyOffset CS.Microsoft.Xna.Framework.Vector2
---@field BodyRotation number
---@field BodyWidth number
---@field CanSpriteFlipX boolean
---@field CanSpriteFlipY boolean
---@field CastShadow boolean
---@field Category CS.Barotrauma.MapEntityCategory
---@field DamageParticle string
---@field DamageSound string
---@field Health number
---@field IndestructibleInOutposts boolean
---@field MinHealth number
---@field Name CS.Barotrauma.LocalizedString
---@field NoAITarget boolean
---@field OriginalName string
---@field Platform boolean
---@field ScaledSize CS.Microsoft.Xna.Framework.Vector2
---@field Size CS.Microsoft.Xna.Framework.Vector2
---@field Sprite CS.Barotrauma.Sprite
---@field StairAngle number
---@field StairDirection CS.Barotrauma.Direction
---@field Tags fun(): CS.Barotrauma.Identifier
---@field TextureScale CS.Microsoft.Xna.Framework.Vector2
---@field BackgroundSprite CS.Barotrauma.Sprite
---@field ConfigElement CS.Barotrauma.ContentXElement
--- If null, the orientation is determined automatically based on the dimensions of the structure instances
---@field IsHorizontal boolean | nil
---@field private health number
---@field protected textureScale CS.Microsoft.Xna.Framework.Vector2
---@field Prefabs fun(): CS.Barotrauma.StructurePrefab
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.StructureFile): CS.Barotrauma.StructurePrefab
CS.Barotrauma.StructurePrefab = {}

---@protected
---@param rect CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.StructurePrefab.CreateInstance(rect) end

---@protected
---@param element CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.StructurePrefab.DetermineIdentifier(element) end

function CS.Barotrauma.StructurePrefab.Dispose() end

---@class CS.Barotrauma.Submarine: CS.Barotrauma.Entity
--- In PvP, the sub of the second player; in sub vs sub missions, the enemy sub.
---@field AnotherMainSub CS.Barotrauma.Submarine
--- Is the sub at the depth where cosmetic effects (e.g. camera shake) start to appear due to the pressure?
---@field AtCosmeticDamageDepth boolean
--- Is the sub at the depth where it starts to take damage to appear due to the pressure?
---@field AtDamageDepth boolean
---@field AtEitherExit boolean
---@field AtEndExit boolean
---@field AtStartExit boolean
--- Extents of the solid items/structures (ones with a physics body) and hulls
---@field Borders CS.Microsoft.Xna.Framework.Rectangle
---@field DockedTo fun(): CS.Barotrauma.Submarine
---@field DrawPosition CS.Microsoft.Xna.Framework.Vector2
---@field ExitPoints fun(): CS.Barotrauma.WayPoint
---@field FlippedX boolean
---@field GodMode boolean
---@field HiddenSubPosition CS.Microsoft.Xna.Framework.Vector2
---@field HullVertices CS.Microsoft.Xna.Framework.Vector2[]
--- Tags that were present in the id cards initially spawning in the sub (e.g. tags of pre-placed id cards in a wreck or abandoned outpost).
---@field IDCardTagsOriginallyInSub fun(): CS.Barotrauma.Identifier
---@field IdOffset integer
---@field ImmuneToBallastFlora boolean
---@field Info CS.Barotrauma.SubmarineInfo
--- Is the submarine above the upper boundary of the level ("outside bounds", where the submarine shouldn't be able to get to normally)? E.g. respawn shuttles are moved above the level when they despawn.
---@field IsAboveLevel boolean
---@field IsRespawnShuttle boolean
---@field LastPickedFixture CS.FarseerPhysics.Dynamics.Fixture
---@field LastPickedFraction number
---@field LastPickedNormal CS.Microsoft.Xna.Framework.Vector2
---@field LastPickedPosition CS.Microsoft.Xna.Framework.Vector2
---@field Loaded CS.Barotrauma.Submarine[]
---@field Loading boolean
--- Note that this can be null in some situations, e.g. editors and missions that don't load a submarine.
---@field MainSub CS.Barotrauma.Submarine
---@field private OutdoorNodes CS.Barotrauma.PathNode[]
---@field PhysicsBody CS.Barotrauma.PhysicsBody
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field RealWorldCrushDepth number
--- How deep down the sub is from the surface of Europa in meters (affected by level type, does not correspond to "actual" coordinate systems)
---@field RealWorldDepth number
--- If enabled, items in this sub that require an id card only accept id cards whose SubmarineSpecificID matches this sub's SubmarineSpecificIDTag, even if the item only requires the generic "idcard" identifier. Not saved, needs to be set at runtime (e.g. by a mission) on both the server and clients.
---@field RequireSubmarineSpecificIdCards boolean
---@field SimPosition CS.Microsoft.Xna.Framework.Vector2
---@field SubBody CS.Barotrauma.SubmarineBody
---@field SubmarineSpecificIDTag integer
---@field TeamID CS.Barotrauma.CharacterTeamType
---@field TurretAI CS.Barotrauma.SubmarineTurretAI
---@field Unloading boolean
---@field Velocity CS.Microsoft.Xna.Framework.Vector2
---@field VisibleEntities fun(): CS.Barotrauma.MapEntity
---@field WorldPosition CS.Microsoft.Xna.Framework.Vector2
---@field WreckAI CS.Barotrauma.WreckAI
--- Can be used by mods to allow selling items or using them as materials for upgrades from subs other than the main sub.
---@field AllowSellingItems boolean
---@field ConnectedDockingPorts table<CS.Barotrauma.Submarine, CS.Barotrauma.Items.Components.DockingPort>
---@field Faction CS.Barotrauma.Identifier
---@field ForcedOutpostModuleWayPoints CS.Barotrauma.WayPoint[]
---@field OutpostModules CS.Barotrauma.PlacedModule[]
---@field ShowSonarMarker boolean
---@field private ballastFloraTimer number
---@field private connectedSubs fun(): CS.Barotrauma.Submarine
---@field private entityGrid CS.Barotrauma.EntityGrid
---@field private exitPoints CS.Barotrauma.WayPoint[]
---@field private flippedX boolean
---@field private idCardTagsOriginallyInSub fun(): CS.Barotrauma.Identifier
---@field private layerPositionModifiers table<CS.Barotrauma.Identifier, CS.Barotrauma.Submarine.LayerPositionModifier>
---@field private networkUpdateTimer number
---@field private obstructedNodes table<CS.Barotrauma.Submarine, fun(): CS.Barotrauma.PathNode>
---@field private outdoorNodes CS.Barotrauma.PathNode[]
---@field private prevPosition CS.Microsoft.Xna.Framework.Vector2
---@field private realWorldCrushDepth number | nil
---@field private subBody CS.Barotrauma.SubmarineBody
---@field private submarineSpecificIDTag integer | nil
---@field private upgradeEventIdentifier CS.Barotrauma.Identifier
---@field GridSize CS.Microsoft.Xna.Framework.Vector2
---@field HiddenSubStartPosition CS.Microsoft.Xna.Framework.Vector2
---@field LockX boolean
---@field LockY boolean
---@field MainSubs CS.Barotrauma.Submarine[]
---@field private bodies CS.FarseerPhysics.Dynamics.Body[]
---@field private bodyDist table<CS.FarseerPhysics.Dynamics.Body, number>
---@field private checkSubmarineBorders fun(): CS.Barotrauma.Submarine
---@field private lastPickedFixture CS.FarseerPhysics.Dynamics.Fixture
---@field private lastPickedFraction number
---@field private lastPickedNormal CS.Microsoft.Xna.Framework.Vector2
---@field private lastPickedPosition CS.Microsoft.Xna.Framework.Vector2
---@field private loaded CS.Barotrauma.Submarine[]
---@field private visibleEntities CS.Barotrauma.MapEntity[]
---@overload fun(info: CS.Barotrauma.SubmarineInfo, showErrorMessages?: boolean, loadEntities: (fun(arg: CS.Barotrauma.Submarine): CS.Barotrauma.MapEntity[]), linkedRemap: CS.Barotrauma.IdRemap): CS.Barotrauma.Submarine
CS.Barotrauma.Submarine = {}

---@param pos CS.Microsoft.Xna.Framework.Vector2
---@param size CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.Submarine.AbsRect(pos, size) end

---@param pos CS.Microsoft.Xna.Framework.Vector2
---@param size CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.RectangleF
function CS.Barotrauma.Submarine.AbsRectF(pos, size) end

---@param force CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Submarine.ApplyForce(force) end

---@param identifier CS.Barotrauma.Identifier
---@param deltaTime number
---@param probability number
function CS.Barotrauma.Submarine.AttemptBallastFloraInfection(identifier, deltaTime, probability) end

---@return integer
function CS.Barotrauma.Submarine.CalculateBasePrice() end

---@param onlyHulls? boolean
---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.Submarine.CalculateDimensions(onlyHulls) end

---@param sub CS.Barotrauma.Submarine
---@param dockedSub CS.Barotrauma.Submarine
---@return CS.Microsoft.Xna.Framework.Vector2 | nil
function CS.Barotrauma.Submarine.CalculateDockOffset(sub, dockedSub) end

---@private
---@param fixture CS.FarseerPhysics.Dynamics.Fixture
---@param ignoredBodies fun(): CS.FarseerPhysics.Dynamics.Body
---@param collisionCategory CS.FarseerPhysics.Dynamics.Category | nil
---@param ignoreSensors? boolean
---@param customPredicate fun(obj: CS.FarseerPhysics.Dynamics.Fixture): boolean
---@return boolean
function CS.Barotrauma.Submarine.CheckFixtureCollision(fixture, ignoredBodies, collisionCategory, ignoreSensors, customPredicate) end

---@return boolean
function CS.Barotrauma.Submarine.CheckFuel() end

---@param rayStart CS.Microsoft.Xna.Framework.Vector2
---@param rayEnd CS.Microsoft.Xna.Framework.Vector2
---@param ignoreLevel? boolean
---@param ignoreSubs? boolean
---@param ignoreSensors? boolean
---@param ignoreDisabledWalls? boolean
---@param ignoreBranches? boolean
---@param blocksVisibilityPredicate fun(obj: CS.FarseerPhysics.Dynamics.Fixture): boolean
---@return CS.FarseerPhysics.Dynamics.Body
function CS.Barotrauma.Submarine.CheckVisibility(rayStart, rayEnd, ignoreLevel, ignoreSubs, ignoreSensors, ignoreDisabledWalls, ignoreBranches, blocksVisibilityPredicate) end

--- Creates an AI that operates all the turrets on a sub, same as Thalamus but only operates the turrets.
---@return boolean
function CS.Barotrauma.Submarine.CreateTurretAI() end

---@return boolean
function CS.Barotrauma.Submarine.CreateWreckAI() end

---@protected
---@param id integer
---@param submarine CS.Barotrauma.Submarine
---@return integer
function CS.Barotrauma.Submarine.DetermineID(id, submarine) end

--- Permanently disables obstructed waypoints obstructed by the level.
---@overload fun(otherSub: CS.Barotrauma.Submarine)
function CS.Barotrauma.Submarine.DisableObstructedWayPoints() end

function CS.Barotrauma.Submarine.DisableWreckAI() end

function CS.Barotrauma.Submarine.Dispose() end

---@param factionIdentifier CS.Barotrauma.Identifier
function CS.Barotrauma.Submarine.EnableFactionSpecificEntities(factionIdentifier) end

function CS.Barotrauma.Submarine.EnableMaintainPosition() end

--- Only affects temporarily disabled waypoints.
---@param otherSub CS.Barotrauma.Submarine
function CS.Barotrauma.Submarine.EnableObstructedWaypoints(otherSub) end

---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param ignoreOutposts? boolean
---@param ignoreOutsideLevel? boolean
---@param ignoreRespawnShuttle? boolean
---@param teamType CS.Barotrauma.CharacterTeamType | nil
---@return CS.Barotrauma.Submarine
function CS.Barotrauma.Submarine.FindClosest(worldPosition, ignoreOutposts, ignoreOutsideLevel, ignoreRespawnShuttle, teamType) end

---@param item CS.Barotrauma.Item
---@param onlyPrimary boolean
---@param checkTransferConditions? boolean
---@param allowConnectedSubs? boolean
---@return CS.Barotrauma.Item
function CS.Barotrauma.Submarine.FindContainerFor(item, onlyPrimary, checkTransferConditions, allowConnectedSubs) end

--- Finds the sub whose world borders contain the position.
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param inflate? number
---@param excludedSub CS.Barotrauma.Submarine
---@return CS.Barotrauma.Submarine
function CS.Barotrauma.Submarine.FindContaining(worldPosition, inflate, excludedSub) end

--- Finds the sub whose borders contain the position. Note that this method uses the "actual" position of the sub outside the level: only use this if the position is in a submarine's local coordinate space!
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param inflate? number
---@param excludedSub CS.Barotrauma.Submarine
---@return CS.Barotrauma.Submarine
function CS.Barotrauma.Submarine.FindContainingInLocalCoordinates(position, inflate, excludedSub) end

---@param spawnPos CS.Microsoft.Xna.Framework.Vector2
---@param submarineSize CS.Microsoft.Xna.Framework.Point | nil
---@param subDockingPortOffset? number
---@param verticalMoveDir? integer
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Submarine.FindSpawnPos(spawnPos, submarineSize, subDockingPortOffset, verticalMoveDir) end

---@param parents CS.Barotrauma.Submarine[]
function CS.Barotrauma.Submarine.FlipX(parents) end

--- Finds the waypoints that belong to this sub but are outside it (= the "circle of waypoints" going around the sub/outpost), and generates path nodes for them. Used for checking when the paths become obstructed by e.g. an outpost the sub is docked to.
function CS.Barotrauma.Submarine.GenerateOutdoorNodes() end

---@param submarineElement CS.System.Xml.Linq.XElement
---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.Submarine.GetBorders(submarineElement) end

---@return CS.System.ValueTuple<CS.Barotrauma.Items.Components.ItemContainer, integer>[]
function CS.Barotrauma.Submarine.GetCargoContainers() end

--- Returns a list of all submarines that are connected to this one via docking ports, including this sub.
---@return fun(): CS.Barotrauma.Submarine
function CS.Barotrauma.Submarine.GetConnectedSubs() end

---@private
---@param subs fun(): CS.Barotrauma.Submarine
function CS.Barotrauma.Submarine.GetConnectedSubsRecursive(subs) end

--- Returns a rect that contains the borders of this sub and all subs docked to it, excluding outposts
---@param allowDifferentTeam? boolean
---@param ignoreOutposts? boolean
---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.Submarine.GetDockedBorders(allowDifferentTeam, ignoreOutposts) end

---@private
---@param allowDifferentTeam boolean
---@param ignoreOutposts? boolean
---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.Submarine.GetDockedBordersRecursive(allowDifferentTeam, ignoreOutposts) end

---@param alsoFromConnectedSubs boolean
---@return CS.Barotrauma.Gap[]
function CS.Barotrauma.Submarine.GetGaps(alsoFromConnectedSubs) end

---@param alsoFromConnectedSubs boolean
---@return CS.Barotrauma.Hull[]
function CS.Barotrauma.Submarine.GetHulls(alsoFromConnectedSubs) end

---@param alsoFromConnectedSubs boolean
---@return CS.Barotrauma.Item[]
function CS.Barotrauma.Submarine.GetItems(alsoFromConnectedSubs) end

---@param layer CS.Barotrauma.Identifier
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Submarine.GetLayerVelocity(layer) end

---@param from CS.Barotrauma.ISpatialEntity
---@param to CS.Barotrauma.ISpatialEntity
---@param targetWorldPos CS.Microsoft.Xna.Framework.Vector2 | nil
---@return CS.Microsoft.Xna.Framework.Vector2
---@overload fun(targetSimPos: CS.Microsoft.Xna.Framework.Vector2, fromSub: CS.Barotrauma.Submarine, toSub: CS.Barotrauma.Submarine): CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Submarine.GetRelativeSimPosition(from, to, targetWorldPos) end

---@param targetWorldPos CS.Microsoft.Xna.Framework.Vector2
---@param fromSub CS.Barotrauma.Submarine
---@param toSub CS.Barotrauma.Submarine
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Submarine.GetRelativeSimPositionFromWorldPosition(targetWorldPos, fromSub, toSub) end

---@param teamPerks CS.Barotrauma.DisembarkPerkPrefab[]
---@return CS.Barotrauma.PerkBehaviors.SubItemSwapPerk[]
function CS.Barotrauma.Submarine.GetSubItemSwapPerksFromTeamPerks(teamPerks) end

---@param alsoFromConnectedSubs boolean
---@return CS.Barotrauma.Structure[]
function CS.Barotrauma.Submarine.GetWalls(alsoFromConnectedSubs) end

---@param alsoFromConnectedSubs boolean
---@return CS.Barotrauma.WayPoint[]
function CS.Barotrauma.Submarine.GetWaypoints(alsoFromConnectedSubs) end

---@private
---@param outpost CS.Barotrauma.Submarine
---@return boolean
function CS.Barotrauma.Submarine.IsAtOutpostExit(outpost) end

--- Returns true if the sub is same as the other, or connected to it via docking ports.
---@param otherSub CS.Barotrauma.Submarine
---@return boolean
function CS.Barotrauma.Submarine.IsConnectedTo(otherSub) end

---@param entity CS.Barotrauma.MapEntity
---@param includingConnectedSubs boolean
---@param allowDifferentTeam? boolean
---@param allowDifferentType? boolean
---@return boolean
function CS.Barotrauma.Submarine.IsEntityFoundOnThisSub(entity, includingConnectedSubs, allowDifferentTeam, allowDifferentType) end

--- Would the entity be written to the XML when this submarine is saved using XElement)?
---@param e CS.Barotrauma.MapEntity
---@return boolean
function CS.Barotrauma.Submarine.IsEntitySavedWithSubmarine(e) end

---@param body CS.FarseerPhysics.Dynamics.Body
---@return number
function CS.Barotrauma.Submarine.LastPickedBodyDist(body) end

---@param layer CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.Submarine.LayerExists(layer) end

---@param layer CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.Submarine.LayerExistsInAnySub(layer) end

---@param info CS.Barotrauma.SubmarineInfo
---@param unloadPrevious boolean
---@param linkedRemap CS.Barotrauma.IdRemap
---@return CS.Barotrauma.Submarine
function CS.Barotrauma.Submarine.Load(info, unloadPrevious, linkedRemap) end

function CS.Barotrauma.Submarine.MakeWreck() end

function CS.Barotrauma.Submarine.NeutralizeBallast() end

---@param rayStart CS.Microsoft.Xna.Framework.Vector2
---@param rayEnd CS.Microsoft.Xna.Framework.Vector2
---@param ignoredBodies fun(): CS.FarseerPhysics.Dynamics.Body
---@param collisionCategory CS.FarseerPhysics.Dynamics.Category | nil
---@param ignoreSensors? boolean
---@param customPredicate fun(obj: CS.FarseerPhysics.Dynamics.Fixture): boolean
---@param allowInsideFixture? boolean
---@return fun(): CS.FarseerPhysics.Dynamics.Body
function CS.Barotrauma.Submarine.PickBodies(rayStart, rayEnd, ignoredBodies, collisionCategory, ignoreSensors, customPredicate, allowInsideFixture) end

---@param rayStart CS.Microsoft.Xna.Framework.Vector2
---@param rayEnd CS.Microsoft.Xna.Framework.Vector2
---@param ignoredBodies fun(): CS.FarseerPhysics.Dynamics.Body
---@param collisionCategory CS.FarseerPhysics.Dynamics.Category | nil
---@param ignoreSensors? boolean
---@param customPredicate fun(obj: CS.FarseerPhysics.Dynamics.Fixture): boolean
---@param allowInsideFixture? boolean
---@return CS.FarseerPhysics.Dynamics.Body
function CS.Barotrauma.Submarine.PickBody(rayStart, rayEnd, ignoredBodies, collisionCategory, ignoreSensors, customPredicate, allowInsideFixture) end

---@param rect CS.Microsoft.Xna.Framework.Rectangle
---@param pos CS.Microsoft.Xna.Framework.Vector2
---@param inclusive? boolean
---@return boolean
function CS.Barotrauma.Submarine.RectContains(rect, pos, inclusive) end

---@param rect1 CS.Microsoft.Xna.Framework.Rectangle
---@param rect2 CS.Microsoft.Xna.Framework.Rectangle
---@param inclusive? boolean
---@return boolean
---@overload fun(rect1: CS.Microsoft.Xna.Framework.RectangleF, rect2: CS.Microsoft.Xna.Framework.RectangleF, inclusive?: boolean): boolean
function CS.Barotrauma.Submarine.RectsOverlap(rect1, rect2, inclusive) end

function CS.Barotrauma.Submarine.RefreshConnectedSubs() end

function CS.Barotrauma.Submarine.RefreshOutdoorNodes() end

function CS.Barotrauma.Submarine.Remove() end

---@param moveAmount CS.Microsoft.Xna.Framework.Vector2
---@param entities fun(): CS.Barotrauma.MapEntity
function CS.Barotrauma.Submarine.RepositionEntities(moveAmount, entities) end

--- Resets the cached crush depth calculated by the RealWorldCrushDepth getter. Call this to force it to be recalculated when it's next accessed.
function CS.Barotrauma.Submarine.ResetCachedCrushDepth() end

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.Submarine.SaveToXElement(element) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Submarine.ServerEventWrite(msg, c, extraData) end

---@param tempBuffer CS.Barotrauma.Networking.ReadWriteMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Submarine.ServerWritePosition(tempBuffer, c) end

---@param realWorldCrushDepth number
function CS.Barotrauma.Submarine.SetCrushDepth(realWorldCrushDepth) end

---@param layer CS.Barotrauma.Identifier
---@param enabled boolean
---@param entities fun(): CS.Barotrauma.MapEntity
---@overload fun(layer: CS.Barotrauma.Identifier, enabled: boolean, shakeAmount?: number, acceleration: CS.Microsoft.Xna.Framework.Vector2, sendNetworkEvent?: boolean)
function CS.Barotrauma.Submarine.SetLayerEnabled(layer, enabled, entities) end

--- Set the team of the outpost and all parts connected to it (e.g. elevators, the docking port extension) to specified value
---@param outpost CS.Barotrauma.Submarine
---@param team CS.Barotrauma.CharacterTeamType
function CS.Barotrauma.Submarine.SetOutpostTeam(outpost, team) end

---@param position CS.Microsoft.Xna.Framework.Vector2
---@param checkd CS.Barotrauma.Submarine[]
---@param forceUndockFromStaticSubmarines? boolean
function CS.Barotrauma.Submarine.SetPosition(position, checkd, forceUndockFromStaticSubmarines) end

---@param position CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Submarine.SetPrevTransform(position) end

---@return string
function CS.Barotrauma.Submarine.ToString() end

---@param amount CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Submarine.Translate(amount) end

---@param filePath string
---@param previewImage CS.System.IO.MemoryStream
---@return boolean
function CS.Barotrauma.Submarine.TrySaveAs(filePath, previewImage) end

function CS.Barotrauma.Submarine.Unload() end

---@param deltaTime number
function CS.Barotrauma.Submarine.Update(deltaTime) end

---@param interpolate? boolean
function CS.Barotrauma.Submarine.UpdateTransform(interpolate) end

---@param position CS.Microsoft.Xna.Framework.Vector2
---@param sub CS.Barotrauma.Submarine
---@param round? boolean
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Submarine.VectorToWorldGrid(position, sub, round) end

---@generic T
---@param generic0 userdata
---@param includingConnectedSubs boolean
---@param list T[]
---@return T[]
---@overload fun(generic0: userdata, includingConnectedSubs: boolean, list: (fun(): T)): fun(): T
function CS.Barotrauma.Submarine.GetEntities(generic0, includingConnectedSubs, list) end

---@class CS.Barotrauma.Submarine.LayerPositionModifier
---@field Acceleration CS.Microsoft.Xna.Framework.Vector2
---@field AppliedOffset CS.Microsoft.Xna.Framework.Point
---@field CachedEntities CS.Barotrauma.MapEntity[]
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field ShakeAmount number
---@field Velocity CS.Microsoft.Xna.Framework.Vector2
---@overload fun(CachedEntities: CS.Barotrauma.MapEntity[], AppliedOffset: CS.Microsoft.Xna.Framework.Point, Position: CS.Microsoft.Xna.Framework.Vector2, ShakeAmount: number, Acceleration: CS.Microsoft.Xna.Framework.Vector2, Velocity: CS.Microsoft.Xna.Framework.Vector2): CS.Barotrauma.Submarine.LayerPositionModifier
CS.Barotrauma.Submarine.LayerPositionModifier = {}

---@class CS.Barotrauma.Submarine.SetLayerEnabledEventData
---@field Acceleration CS.Microsoft.Xna.Framework.Vector2
---@field Enabled boolean
---@field Layer CS.Barotrauma.Identifier
---@field ShakeAmount number
---@overload fun(layer: CS.Barotrauma.Identifier, enabled: boolean, shakeAmount: number, acceleration: CS.Microsoft.Xna.Framework.Vector2): CS.Barotrauma.Submarine.SetLayerEnabledEventData
CS.Barotrauma.Submarine.SetLayerEnabledEventData = {}

---@class CS.Barotrauma.SubmarineBody
--- Extents of the solid items/structures (ones with a physics body) and hulls. Also used as the dimensions of the submarine. Not suitable for culling: see VisibleBorders (client-only) for that.
---@field Borders CS.Microsoft.Xna.Framework.Rectangle
---@field HullVertices CS.Microsoft.Xna.Framework.Vector2[]
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field PositionBuffer CS.Barotrauma.PosInfo[]
---@field Submarine CS.Barotrauma.Submarine
---@field Velocity CS.Microsoft.Xna.Framework.Vector2
---@field Body CS.Barotrauma.PhysicsBody
---@field private damageSoundTimer number
---@field private depthDamageTimer number
---@field private forceUpwardsTimer number
---@field private impactQueue fun(): CS.Barotrauma.SubmarineBody.Impact
---@field private levelContacts CS.FarseerPhysics.Dynamics.Contacts.Contact[]
---@field private positionBuffer CS.Barotrauma.PosInfo[]
---@field private submarine CS.Barotrauma.Submarine
---@field CollidesWith CS.FarseerPhysics.Dynamics.Category
--- Camera shake and sounds start playing 500 meters before crush depth
---@field CosmeticDamageEffectThreshold number
---@field private ForceUpwardsDelay number
---@field private Friction number
---@field private HorizontalDrag number
---@field private ImpactDamageMultiplier number
---@field private MaxCollisionImpact number
---@field private MaxDrag number
---@field private MinCollisionImpact number
---@field private MinImpactLimbMass number
---@field NeutralBallastPercentage number
---@field private Restitution number
---@field private VerticalDrag number
---@overload fun(sub: CS.Barotrauma.Submarine, showErrorMessages?: boolean): CS.Barotrauma.SubmarineBody
CS.Barotrauma.SubmarineBody = {}

---@param force CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.SubmarineBody.ApplyForce(force) end

---@private
---@param impact number
---@param direction CS.Microsoft.Xna.Framework.Vector2
---@param impactPos CS.Microsoft.Xna.Framework.Vector2
---@param applyDamage? boolean
function CS.Barotrauma.SubmarineBody.ApplyImpact(impact, direction, impactPos, applyDamage) end

---@private
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.SubmarineBody.CalculateBuoyancy() end

---@private
---@param contact CS.FarseerPhysics.Dynamics.Contacts.Contact
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.SubmarineBody.CheckCharacterCollision(contact, character) end

--- Moves away any character that is inside the bounding box of the sub (but not inside the sub)
---@private
---@param subTranslation CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.SubmarineBody.DisplaceCharacters(subTranslation) end

function CS.Barotrauma.SubmarineBody.FlipX() end

---@private
---@return CS.Microsoft.Xna.Framework.Vector2[]
function CS.Barotrauma.SubmarineBody.GenerateConvexHull() end

---@private
---@param body CS.Barotrauma.PhysicsBody
---@return fun(): CS.FarseerPhysics.Dynamics.Contacts.Contact
function CS.Barotrauma.SubmarineBody.GetLevelContacts(body) end

---@private
---@param impact CS.Barotrauma.SubmarineBody.Impact
---@param cell CS.Voronoi2.VoronoiCell
function CS.Barotrauma.SubmarineBody.HandleLevelCollision(impact, cell) end

---@private
---@param collision CS.Barotrauma.SubmarineBody.Impact
---@param limb CS.Barotrauma.Limb
function CS.Barotrauma.SubmarineBody.HandleLimbCollision(collision, limb) end

---@private
---@param impact CS.Barotrauma.SubmarineBody.Impact
---@param otherSub CS.Barotrauma.Submarine
function CS.Barotrauma.SubmarineBody.HandleSubCollision(impact, otherSub) end

---@param f1 CS.FarseerPhysics.Dynamics.Fixture
---@param f2 CS.FarseerPhysics.Dynamics.Fixture
---@param contact CS.FarseerPhysics.Dynamics.Contacts.Contact
---@return boolean
function CS.Barotrauma.SubmarineBody.OnCollision(f1, f2, contact) end

function CS.Barotrauma.SubmarineBody.Remove() end

---@param position CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.SubmarineBody.SetPosition(position) end

---@param deltaTime number
function CS.Barotrauma.SubmarineBody.Update(deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.SubmarineBody.UpdateDepthDamage(deltaTime) end

---@class CS.Barotrauma.SubmarineBody.Impact
---@field ImpactPos CS.Microsoft.Xna.Framework.Vector2
---@field Normal CS.Microsoft.Xna.Framework.Vector2
---@field Target CS.FarseerPhysics.Dynamics.Fixture
---@field Velocity CS.Microsoft.Xna.Framework.Vector2
---@overload fun(f1: CS.FarseerPhysics.Dynamics.Fixture, f2: CS.FarseerPhysics.Dynamics.Fixture, contact: CS.FarseerPhysics.Dynamics.Contacts.Contact): CS.Barotrauma.SubmarineBody.Impact
CS.Barotrauma.SubmarineBody.Impact = {}

---@enum CS.Barotrauma.SubmarineClass
CS.Barotrauma.SubmarineClass = {
    Undefined = 0,
    Scout = 1,
    Attack = 2,
    Transport = 3,
}

---@class CS.Barotrauma.SubmarineEncounterMission: CS.Barotrauma.Mission
---@field DisallowExploreOutsideOutpost boolean
--- Names of layers that should be enabled in the mission submarine. Can be used to create e.g. non-faction-specific layers for pirate missions.
---@field EnableLayers fun(): CS.Barotrauma.Identifier
---@field Faction CS.Barotrauma.Identifier
---@field MissionSub CS.Barotrauma.Submarine
---@field MissionSubInfo CS.Barotrauma.SubmarineInfo
---@field SonarLabels fun(): CS.System.ValueTuple<CS.Barotrauma.LocalizedString, CS.Microsoft.Xna.Framework.Vector2>
--- Similar to DisallowMissionsOfSameType, but this doesn't prevent the mission from unlocking in the same level, only from spawning the submarine if a mission of the same type already spawned one (= i.e. can be used to make sure there's only one extra sub in the level).
---@field DisallowSubSpawnWithMissionsOfSameType boolean
---@field EncounterType CS.Barotrauma.EncounterType
--- Makes the submarine start hidden until an event uses UnhideSubmarineEncounterAction
---@field ShouldSubmarineStartHidden boolean
---@field Team CS.Barotrauma.CharacterTeamType
--- The condition that must be met for the mission to succeed.
---@field WinCondition CS.Barotrauma.Mission.MissionResultCondition
---@field private addedMissionDifficultyPerPlayer number
---@field private boardingDuration number
---@field private cargoContainersInSub CS.Barotrauma.Items.Components.ItemContainer[]
---@field private characterTypeConfig CS.Barotrauma.ContentXElement
---@field private currentBoardingState CS.Barotrauma.SubmarineEncounterMission.BoardingState
--- If enabled, the crew will turn hostile if you attempt to board their sub.
---@field private denyBoarding boolean
--- When set, the difficulty of the mission (= the selected sub and enemies) is based on the difficulty of the furthest level the player has explored.
---@field private difficultyBasedOnFurthestExploredLevel boolean
---@field private endTimer number
---@field private factionIdentifier CS.Barotrauma.Identifier
---@field private inSonarRange boolean
---@field private itemConfig CS.Barotrauma.ContentXElement
--- List of items that should infinitely respawn
---@field private itemSpawnsToRepeat CS.System.ValueTuple<CS.Barotrauma.Item, CS.Barotrauma.Items.Components.ItemContainer>[]
---@field private itemsSpawned boolean
---@field private lastSighting CS.Microsoft.Xna.Framework.Vector2 | nil
---@field private levelData CS.Barotrauma.LevelData
---@field private maxForcedDifficulty number
---@field private minForcedDifficulty number
---@field private missionDifficulty number
---@field private patrolPositions CS.Microsoft.Xna.Framework.Vector2[]
---@field private shipCommandManager CS.Barotrauma.ShipCommandManager
---@field private shouldFlipSub boolean
---@field private sonarMarkerBehavior CS.Barotrauma.SubmarineEncounterMission.SonarBehavior
---@field private spawnPos CS.Microsoft.Xna.Framework.Vector2
---@field private spawnedItems CS.System.ValueTuple<CS.Barotrauma.ContentXElement, CS.Barotrauma.ContentXElement, CS.Barotrauma.Item>[]
--- Delay before the submarine crew starts acting (more specifically, delay before ShipCommandManager is enabled and starts giving tasks for the crew).
---@field private startDelay number
---@field private startTimer number
---@field private subCurrentlyHidden boolean
---@field private subSpawnDisallowed boolean
--- Reward defined in the enemy submarine file. Used if the reward is not defined in the XML of the mission.
---@field private submarineBasedReward integer
---@field private submarineSightingUpdateTimer number
--- If enabled, only the NPC crew's ID cards work inside the submarine.
---@field private submarineSpecificIdCards boolean
---@field private submarineTypeConfig CS.Barotrauma.ContentXElement
---@field private submarineWallModifierConfig CS.Barotrauma.ContentXElement
---@field private totalReputationGainFromAttackingMonster number
---@field private waitForClientsTimer number
--- Is the ShipCommandManager waiting to be enabled (due to startDelay, or clients still loading the round in MP)?
---@field private waitingToStart boolean
---@field private CompletedState integer
---@field private EndDelay number
---@field private InitialState integer
---@field private MaxDifficulty number
--- Max time to wait for all clients to finish loading the round in MP before the crew starts acting.
---@field private MaxWaitForClientsToLoad number
---@field private RandomnessModifier number
---@field private ShipRandomnessModifier number
---@field private SubmarineFoundState integer
---@field private SubmarineSightingUpdateFrequency number
---@overload fun(prefab: CS.Barotrauma.MissionPrefab, locations: CS.Barotrauma.Location[], sub: CS.Barotrauma.Submarine): CS.Barotrauma.SubmarineEncounterMission
CS.Barotrauma.SubmarineEncounterMission = {}

---@param attackedCharacter CS.Barotrauma.Character
---@param attacker CS.Barotrauma.Character
---@param attackResult CS.Barotrauma.AttackResult
function CS.Barotrauma.SubmarineEncounterMission.CharacterAttacked(attackedCharacter, attacker, attackResult) end

---@private
---@return nil
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.SubmarineEncounterMission.CreateMissionPositions() end

---@protected
---@param transitionType CS.Barotrauma.CampaignMode.TransitionType
---@return boolean
function CS.Barotrauma.SubmarineEncounterMission.DetermineCompleted(transitionType) end

---@private
---@param item CS.Barotrauma.Item
function CS.Barotrauma.SubmarineEncounterMission.DisallowStealingIfNeeded(item) end

---@protected
---@param completed boolean
function CS.Barotrauma.SubmarineEncounterMission.EndMissionSpecific(completed) end

---@param sub CS.Barotrauma.Submarine
---@return number
function CS.Barotrauma.SubmarineEncounterMission.GetBaseReward(sub) end

---@private
---@param minAmount integer
---@param maxAmount integer
---@param levelDifficulty number
---@param rand CS.System.Random
---@return integer
function CS.Barotrauma.SubmarineEncounterMission.GetDifficultyModifiedAmount(minAmount, maxAmount, levelDifficulty, rand) end

---@private
---@param preferredDifficulty number
---@param levelDifficulty number
---@param randomnessModifier number
---@param rand CS.System.Random
---@return number
function CS.Barotrauma.SubmarineEncounterMission.GetDifficultyModifiedValue(preferredDifficulty, levelDifficulty, randomnessModifier, rand) end

---@private
---@param parentElement CS.System.Xml.Linq.XElement
---@param levelDifficulty number
---@param randomnessModifier number
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.SubmarineEncounterMission.GetRandomDifficultyModifiedElement(parentElement, levelDifficulty, randomnessModifier) end

--- Have all the connected clients finished loading the round?
---@private
---@param deltaTime number
---@return boolean
function CS.Barotrauma.SubmarineEncounterMission.HaveClientsLoaded(deltaTime) end

---@private
function CS.Barotrauma.SubmarineEncounterMission.InitCrew() end

---@private
---@param commander CS.Barotrauma.HumanAIController
function CS.Barotrauma.SubmarineEncounterMission.InitShipCommandManager(commander) end

---@private
function CS.Barotrauma.SubmarineEncounterMission.InitSubmarine() end

---@private
---@param element CS.Barotrauma.ContentXElement
---@param parentElement CS.Barotrauma.ContentXElement
function CS.Barotrauma.SubmarineEncounterMission.LoadItem(element, parentElement) end

---@private
---@param element CS.Barotrauma.ContentXElement
---@param parentElement CS.Barotrauma.ContentXElement
function CS.Barotrauma.SubmarineEncounterMission.LoadItemsRecursive(element, parentElement) end

---@private
---@return CS.Barotrauma.SubmarineInfo
function CS.Barotrauma.SubmarineEncounterMission.LoadSubmarineInfo() end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.SubmarineEncounterMission.ServerWriteInitial(msg, c) end

---@protected
---@param level CS.Barotrauma.Level
function CS.Barotrauma.SubmarineEncounterMission.StartMissionSpecific(level) end

---@param structure CS.Barotrauma.Structure
---@param damageAmount number
---@param attacker CS.Barotrauma.Character
function CS.Barotrauma.SubmarineEncounterMission.StructureDamaged(structure, damageAmount, attacker) end

---@param data CS.Barotrauma.LevelData
---@return boolean
function CS.Barotrauma.SubmarineEncounterMission.TryLoadSubmarine(data) end

function CS.Barotrauma.SubmarineEncounterMission.UnhideSubmarine() end

---@private
---@param deltaTime number
function CS.Barotrauma.SubmarineEncounterMission.UpdateBoardingChecks(deltaTime) end

---@protected
---@param deltaTime number
function CS.Barotrauma.SubmarineEncounterMission.UpdateMissionSpecific(deltaTime) end

---@private
function CS.Barotrauma.SubmarineEncounterMission.UpdateRepeatedItemSpawns() end

---@enum CS.Barotrauma.SubmarineEncounterMission.BoardingState
CS.Barotrauma.SubmarineEncounterMission.BoardingState = {
    None = 0,
    FirstWarningGiven = 1,
    SecondWarningGiven = 2,
    TurnHostile = 3,
}

---@enum CS.Barotrauma.SubmarineEncounterMission.SonarBehavior
CS.Barotrauma.SubmarineEncounterMission.SonarBehavior = {
    Hide = 0,
    Approximate = 1,
    Accurate = 2,
}

---@class CS.Barotrauma.SubmarineFile: CS.Barotrauma.BaseSubFile
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.SubmarineFile
CS.Barotrauma.SubmarineFile = {}

---@class CS.Barotrauma.SubmarineInfo
---@field AISubmarineInfo CS.Barotrauma.AISubmarineInfo
---@field AllowPreviewImage boolean
---@field BeaconStationInfo CS.Barotrauma.BeaconStationInfo
---@field CalculatingHash boolean
---@field CargoCapacity integer
---@field Description CS.Barotrauma.LocalizedString
---@field Dimensions CS.Microsoft.Xna.Framework.Vector2
---@field DisplayName CS.Barotrauma.LocalizedString
--- A random int that gets assigned when saving the sub. Used in mp campaign to verify that sub files match
---@field EqualityCheckVal integer
---@field FilePath string
---@field GameVersion CS.System.Version
---@field GetExtraSubmarineInfo CS.Barotrauma.ExtraSubmarineInfo
---@field InitialSuppliesSpawned boolean
---@field IsAIControlled boolean
---@field IsBeacon boolean
---@field IsCampaignCompatible boolean
---@field IsCampaignCompatibleIgnoreClass boolean
---@field IsFileCorrupted boolean
---@field IsManuallyOutfitted boolean
---@field IsOutpost boolean
---@field IsOutpostModule boolean
---@field IsPlayer boolean
---@field IsRuin boolean
---@field IsWreck boolean
--- Names of layers that get automatically hidden when loading the sub
---@field LayersHiddenByDefault fun(): CS.Barotrauma.Identifier
---@field LeftBehindSubDockingPortOccupied boolean
--- Note: Refreshed for loaded submarines when they are saved, when they are loaded, and on round end. If you need to refresh it, please use Submarine.CheckFuel() method!
---@field LowFuel boolean
---@field MD5Hash CS.Barotrauma.Md5Hash
--- Minimum reputation required for the faction that's selling the sub to buy this submarine.
---@field MinReputationToBuy integer
---@field Name string
---@field NoItems boolean
---@field OutpostGenerationParams CS.Barotrauma.OutpostGenerationParams
---@field OutpostModuleInfo CS.Barotrauma.OutpostModuleInfo
---@field OutpostTags fun(): CS.Barotrauma.Identifier
---@field Price integer
---@field RequiredContentPackagesInstalled boolean
---@field SaveToRemoteStorage boolean
---@field SavedSubmarines fun(): CS.Barotrauma.SubmarineInfo
--- Ruin modules are of type SubmarineType.OutpostModule, until the ruin generator (or the test game mode) sets them as ruins. This is a helper workaround check intended to be used only in the context of the sub editor and the test game mode, where ruins aren't generated.
---@field ShouldBeRuin boolean
--- Identifiers of the factions whose outposts this submarine can be sold in. If empty, can be sold in outposts belonging to any faction.
---@field SoldByFaction fun(): CS.Barotrauma.Identifier
---@field SubmarineElement CS.System.Xml.Linq.XElement
---@field SubmarinePathsWithRemoteStorage fun(): string
---@field SubsLeftBehind boolean
---@field Tags CS.Barotrauma.SubmarineTag
---@field Tier integer
---@field TriggerOutpostMissionEvents fun(): CS.Barotrauma.Identifier
---@field Type CS.Barotrauma.SubmarineType
---@field WreckInfo CS.Barotrauma.WreckInfo
---@field BlockedDockingPortIDs integer[]
---@field IsFromRemoteStorage boolean
---@field LastModifiedTime CS.System.DateTime
--- When enabled, the SubmarineElement until it is accessed.
---@field LazyLoad boolean
---@field LeftBehindDockingPortIDs integer[]
--- NPCs present in the current outpost, grouped by their identifier or tag.
---@field OutpostNPCs table<CS.Barotrauma.Identifier, CS.Barotrauma.Character[]>
---@field RecommendedCrewExperience CS.Barotrauma.SubmarineInfo.CrewExperienceLevel
---@field RecommendedCrewSizeMax integer
---@field RecommendedCrewSizeMin integer
---@field RequiredContentPackages fun(): string
---@field SubmarineClass CS.Barotrauma.SubmarineClass
---@field private hash CS.Barotrauma.Md5Hash
---@field private hashTask CS.System.Threading.Tasks.Task
---@field private requiredContentPackagesInstalled boolean | nil
---@field private soldByFaction fun(): CS.Barotrauma.Identifier
---@field private submarineElement CS.System.Xml.Linq.XElement
---@field private subsLeftBehind boolean | nil
---@field HighestTier integer
---@field MaxDescriptionLength integer
---@field MaxNameLength integer
---@field private savedSubmarines CS.Barotrauma.SubmarineInfo[]
---@overload fun(): CS.Barotrauma.SubmarineInfo
---@overload fun(sub: CS.Barotrauma.Submarine): CS.Barotrauma.SubmarineInfo
---@overload fun(original: CS.Barotrauma.SubmarineInfo): CS.Barotrauma.SubmarineInfo
---@overload fun(filePath: string, hash?: string, element: CS.System.Xml.Linq.XElement, tryLoad?: boolean, lazyLoad?: boolean): CS.Barotrauma.SubmarineInfo
CS.Barotrauma.SubmarineInfo = {}

--- Adds the NPC to the OutpostNPCs dictionary, using the NPC's prefab identifiers and tags and the "outpostnpc" tag as keys.
---@param npc CS.Barotrauma.Character
function CS.Barotrauma.SubmarineInfo.AddOutpostNPC(npc) end

---@param npc CS.Barotrauma.Character
---@param idOrTag CS.Barotrauma.Identifier
function CS.Barotrauma.SubmarineInfo.AddOutpostNPCIdentifierOrTag(npc, idOrTag) end

---@param tag CS.Barotrauma.SubmarineTag
function CS.Barotrauma.SubmarineInfo.AddTag(tag) end

---@param subInfo CS.Barotrauma.SubmarineInfo
function CS.Barotrauma.SubmarineInfo.AddToSavedSubs(subInfo) end

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.SubmarineInfo.CheckSubsLeftBehind(element) end

---@param idOrTag CS.Barotrauma.Identifier
function CS.Barotrauma.SubmarineInfo.ClearOutpostNPCIdentifierOrTag(idOrTag) end

function CS.Barotrauma.SubmarineInfo.Dispose() end

---@return CS.Barotrauma.ContentPackage
function CS.Barotrauma.SubmarineInfo.FindPackage() end

---@param price integer
---@return integer
function CS.Barotrauma.SubmarineInfo.GetDefaultTier(price) end

---@return fun(): CS.Barotrauma.Character
function CS.Barotrauma.SubmarineInfo.GetOutpostNPCs() end

---@param location CS.Barotrauma.Location
---@param characterList fun(): CS.Barotrauma.Character
---@return integer
function CS.Barotrauma.SubmarineInfo.GetPrice(location, characterList) end

---@param tag CS.Barotrauma.SubmarineTag
---@return boolean
function CS.Barotrauma.SubmarineInfo.HasTag(tag) end

---@private
function CS.Barotrauma.SubmarineInfo.Init() end

---@private
function CS.Barotrauma.SubmarineInfo.InvalidateEventTargetCache() end

--- Calculated from SubmarineElement. Can be used when the sub hasn't been loaded and we can't access RealWorldCrushDepth.
---@return boolean
---@return number
function CS.Barotrauma.SubmarineInfo.IsCrushDepthDefinedInStructures() end

---@return boolean
function CS.Barotrauma.SubmarineInfo.IsVanillaSubmarine() end

function CS.Barotrauma.SubmarineInfo.OnNPCsChanged() end

---@param file string
---@return CS.System.Xml.Linq.XDocument
---@overload fun(file: string): CS.System.Xml.Linq.XDocument, CS.System.Exception
function CS.Barotrauma.SubmarineInfo.OpenFile(file) end

---@param filePath string
function CS.Barotrauma.SubmarineInfo.RefreshSavedSub(filePath) end

function CS.Barotrauma.SubmarineInfo.RefreshSavedSubs() end

function CS.Barotrauma.SubmarineInfo.Reload() end

---@param npc CS.Barotrauma.Character
---@param idOrTag CS.Barotrauma.Identifier
function CS.Barotrauma.SubmarineInfo.RemoveOutpostNPCIdentifierOrTag(npc, idOrTag) end

---@param filePath string
function CS.Barotrauma.SubmarineInfo.RemoveSavedSub(filePath) end

---@param tag CS.Barotrauma.SubmarineTag
function CS.Barotrauma.SubmarineInfo.RemoveTag(tag) end

---@param filePath string
---@param previewImage CS.System.IO.MemoryStream
function CS.Barotrauma.SubmarineInfo.SaveAs(filePath, previewImage) end

---@param factionIdentifiers fun(): CS.Barotrauma.Identifier
function CS.Barotrauma.SubmarineInfo.SetSoldByFaction(factionIdentifiers) end

---@param doc CS.System.Xml.Linq.XDocument
function CS.Barotrauma.SubmarineInfo.StartHashDocTask(doc) end

---@param location CS.Barotrauma.Location
---@return boolean
function CS.Barotrauma.SubmarineInfo.SufficientReputationToBuyFrom(location) end

---@return string
function CS.Barotrauma.SubmarineInfo.ToString() end

function CS.Barotrauma.SubmarineInfo.UnloadSubmarineElement() end

---@enum CS.Barotrauma.SubmarineInfo.CrewExperienceLevel
CS.Barotrauma.SubmarineInfo.CrewExperienceLevel = {
    Unknown = 0,
    CrewExperienceLow = 1,
    CrewExperienceMid = 2,
    CrewExperienceHigh = 3,
}

---@enum CS.Barotrauma.SubmarineTag
CS.Barotrauma.SubmarineTag = {
    Shuttle = 1,
    HideInMenus = 2,
}

---@class CS.Barotrauma.SubmarineTurretAI
---@field Submarine CS.Barotrauma.Submarine
---@field FriendlyTag CS.Barotrauma.Identifier
---@field protected turrets CS.Barotrauma.Items.Components.Turret[]
---@overload fun(submarine: CS.Barotrauma.Submarine, friendlyTag: CS.Barotrauma.Identifier): CS.Barotrauma.SubmarineTurretAI
CS.Barotrauma.SubmarineTurretAI = {}

---@protected
function CS.Barotrauma.SubmarineTurretAI.LoadAllTurrets() end

---@protected
---@param turret CS.Barotrauma.Items.Components.Turret
---@param ammoFilter fun(arg: CS.Barotrauma.ItemPrefab): boolean
function CS.Barotrauma.SubmarineTurretAI.LoadTurret(turret, ammoFilter) end

---@protected
---@param deltaTime number
---@param friendlyTag CS.Barotrauma.Identifier
function CS.Barotrauma.SubmarineTurretAI.OperateTurrets(deltaTime, friendlyTag) end

---@param deltaTime number
function CS.Barotrauma.SubmarineTurretAI.Update(deltaTime) end

---@enum CS.Barotrauma.SubmarineType
CS.Barotrauma.SubmarineType = {
    Player = 0,
    Outpost = 1,
    OutpostModule = 2,
    Wreck = 3,
    BeaconStation = 4,
    AIControlled = 5,
    Ruin = 6,
}

---@class CS.Barotrauma.Success<TSuccess, TFailure>: CS.Barotrauma.Result<TSuccess, TFailure>
---@field IsSuccess boolean
---@field Value TSuccess
---@overload fun(value: TSuccess): CS.Barotrauma.Success<TSuccess, TFailure>
CS.Barotrauma.Success = {}

---@class CS.Barotrauma.SwappableItem
---@field BasePrice integer
---@field ParameterOverrides CS.Barotrauma.SwappableItem.ParameterOverride[]
--- Types of submarines this item cannot be installed in through swapping (e.g. blockedsubmarinetypes="Player"). Does not affect items that are already placed in the submarine.
---@field BlockedSubmarineTypes fun(): CS.Barotrauma.SubmarineType
---@field CanBeBought boolean
---@field ConnectedItemsToSwap CS.System.ValueTuple<CS.Barotrauma.Identifier, CS.Barotrauma.Identifier>[]
---@field ReplacementOnUninstall CS.Barotrauma.Identifier
--- When multiple are factions are given, any of them will do. So e.g. requiredfactions="coalition,separatists" would make the item available on both. "None" can be used to make the item available in outposts belonging to no faction.
---@field RequiredFactions fun(): CS.Barotrauma.Identifier
---@field SchematicSprite CS.Barotrauma.Sprite
---@field SpawnWithId string
---@field SwapIdentifier CS.Barotrauma.Identifier
---@field SwapOrigin CS.Microsoft.Xna.Framework.Vector2
---@overload fun(element: CS.Barotrauma.ContentXElement): CS.Barotrauma.SwappableItem
CS.Barotrauma.SwappableItem = {}

---@param location CS.Barotrauma.Location
---@return integer
function CS.Barotrauma.SwappableItem.GetPrice(location) end

---@param requiredSwapIdentifier CS.Barotrauma.Identifier | nil
---@param itemReplacementOnUninstall CS.Barotrauma.Identifier | nil
---@param location CS.Barotrauma.Location
---@return boolean
function CS.Barotrauma.SwappableItem.IsAvailableForSwapping(requiredSwapIdentifier, itemReplacementOnUninstall, location) end

---@private
---@param element CS.Barotrauma.ContentXElement
---@return boolean
---@return CS.Barotrauma.SwappableItem.ParameterOverride
function CS.Barotrauma.SwappableItem.TryParseParameterOverride(element) end
